#!/usr/bin/env python3
"""Apply movement timings and stochastic parameters from summary.csv.

Edit observation rows (or replace the CSV with a fresh export) and run this
script again. To add an observation for an uncovered model row, fill in its
mean_s and n. For actions without a human mean, edit model_execution_s.
Finish duration is derived from execution duration plus 0.050 seconds.
Production names may omit the t-e-/t-i- tag. The :N suffix on an action
selects the Nth manual request for that production, in model order.
For parameter rows, edit parameter_value and run the same command.
"""

import argparse
from collections import Counter, defaultdict
import csv
from dataclasses import dataclass
from decimal import Decimal, InvalidOperation
import io
import os
from pathlib import Path
import re
import stat
import tempfile


ROOT = Path(__file__).resolve().parent
MODEL = ROOT / "QN workspace/HMI_1/QN_ACTR_Model_Initialization_HAT.lisp"
DURATIONS = ("preparation", "initiation", "execution", "finish")
FINISH_MARGIN = Decimal("0.050")
REPORT_FIELDS = (
    "lisp_status", "lisp_line", "command", "para_1", "para_2", "para_3", "para_4",
    *(f"model_{duration}_s" for duration in DURATIONS),
    "row_type", "calibration_status", "calibration_source", "timing_changes",
    "parameter_group", "parameter", "parameter_value",
)
TOKENS = re.compile(
    r'(?P<comment>;[^\r\n]*|#\|.*?\|#)|"(?:\\.|[^"\\])*"|[()]|'
    r'[^\s();"\x27]+|\x27',
    re.DOTALL,
)
BUFFER = re.compile(r"[=+!?-][^\s]*[>!]")
PARAMETER_FORMS = re.compile(
    r"^\(sgp(?=\s)(?P<globals>[^)]*)\)"
    r"|^\(spp\s+(?:(?P<production>[^:\s()]+)\s+)?(?P<settings>:[^\r\n)]*)\)",
    re.MULTILINE,
)
PARAMETER_VALUE = re.compile(r"(?P<name>:[\w-]+)\s+(?P<value>[^\s();]+)")
# Each group contains the two productions that compete at the same decision.
SHORTCUT_CHOICES = (
    ("Engine anti-ice to windshield anti-ice",
     "t-e-engine-anti-ice-take-shortcut", "t-e-engine-anti-ice-decline-shortcut"),
    ("Passenger safety to lighting",
     "t-e-pax-safety-take-shortcut", "t-e-pax-safety-decline-shortcut"),
    ("Fire warning test to fire lights",
     "t-e-fire-warn-shortcut-start-engine-fire-lights",
     "t-e-fire-warn-decline-shortcut-engine-fire-lights"),
    ("Pitot-static to engine anti-ice (auto-checked)",
     "t-i-pitot-static-autochecked-continue-engine-anti-ice",
     "t-i-pitot-static-autochecked-decline-engine-anti-ice"),
    ("Pitot-static to engine anti-ice (checked)",
     "t-e-pitot-static-checked-continue-engine-anti-ice",
     "t-e-pitot-static-checked-decline-engine-anti-ice"),
    ("Immediate actions to fuel boost (checked)",
     "t-e-imm-act-items-checked-continue-fuel-boost",
     "t-e-imm-act-items-checked-decline-fuel-boost"),
    ("Fuel boost to bottle (auto-checked)",
     "t-i-fuel-boost-autochecked-continue-illuminated-bottle",
     "t-i-fuel-boost-autochecked-decline-illuminated-bottle"),
    ("Fuel boost to bottle (bottle row displayed)",
     "t-i-fuel-boost-autochecked-bottle-current",
     "t-i-fuel-boost-autochecked-decline-bottle-current"),
    ("Fuel boost to bottle (checked)",
     "t-e-fuel-boost-checked-continue-illuminated-bottle",
     "t-e-fuel-boost-checked-decline-illuminated-bottle"),
    ("Bottle to fire warning test (auto-checked)",
     "t-i-bottle-autochecked-continue-fire-warn-test",
     "t-i-bottle-autochecked-decline-fire-warn-test"),
    ("Bottle to fire warning test (checked)",
     "t-e-bottle-checked-continue-fire-warn-test",
     "t-e-bottle-checked-decline-fire-warn-test"),
    ("Windshield anti-ice to passenger safety (new task)",
     "t-i-windshield-autochecked-new-task-continue-pax-safety",
     "t-i-windshield-autochecked-new-task-decline-pax-safety"),
    ("Windshield anti-ice to passenger safety (new value)",
     "t-i-windshield-autochecked-new-value-continue-pax-safety",
     "t-i-windshield-autochecked-new-value-decline-pax-safety"),
    ("Windshield anti-ice to passenger safety (checked)",
     "t-e-windshield-checked-continue-pax-safety",
     "t-e-windshield-checked-decline-pax-safety"),
    ("Autopilot speed to heading (auto-checked)",
     "t-i-autopilot-spd-autochecked-continue-hdg",
     "t-i-autopilot-spd-autochecked-decline-hdg"),
    ("Autopilot speed to heading (checked)",
     "t-e-autopilot-spd-checked-continue-hdg",
     "t-e-autopilot-spd-checked-decline-hdg"),
    ("Autopilot heading to engage (auto-checked)",
     "t-i-autopilot-hdg-autochecked-continue-engage",
     "t-i-autopilot-hdg-autochecked-decline-engage"),
    ("Autopilot heading to engage (checked)",
     "t-e-autopilot-hdg-checked-continue-engage",
     "t-e-autopilot-hdg-checked-decline-engage"),
)
STOCHASTIC_PARAMETERS = {
    ("t-i-x-7-decide-crosscheck", ":u"): "Crosscheck choice",
    ("t-i-x-7-no-crosscheck", ":u"): "Crosscheck choice",
    ("t-i-x-6-choose-to-attend-tars", ":u"): "Attend or defer TARS",
    ("t-i-x-6-choose-to-defer-tars", ":u"): "Attend or defer TARS",
    ("takeoff-clearance-decode-atc", ":u"): "Decode or defer ATC",
    ("takeoff-clearance-defer-atc", ":u"): "Decode or defer ATC",
    ("sgp", ":egs"): "Noise and learning",
    ("sgp", ":ul"): "Noise and learning",
    ("sgp", ":alpha"): "Noise and learning",
    **{
        (production, ":u"): f"Shortcut: {group}"
        for group, take, decline in SHORTCUT_CHOICES
        for production in (take, decline)
    },
}
TAKEOFF_ATC_ALIASES = {
    f"t-i-tars-takeoff-request-{runway}-{choice}-atc": f"takeoff-clearance-{choice}-atc"
    for runway in ("24r", "24l", "06r")
    for choice in ("decode", "defer")
}


@dataclass
class Action:
    production: str
    index: int
    line: int
    slots: dict

    @property
    def key(self):
        return f"{self.production}:{self.index}"


def manual_actions(source):
    tokens = [token for token in TOKENS.finditer(source) if not token["comment"]]
    actions = {}
    counts = Counter()
    depth = 0
    production = None
    on_rhs = False
    for position, token in enumerate(tokens):
        value = token.group().lower()
        if value == "(":
            if depth == 0:
                production = (
                    tokens[position + 2].group().lower()
                    if tokens[position + 1].group().lower() == "p"
                    else None
                )
                on_rhs = False
            depth += 1
        elif value == ")":
            depth -= 1
        elif depth == 1 and production:
            if value == "==>":
                on_rhs = True
            elif on_rhs and value == "+manual>":
                cursor = position + 1
                slots = {}
                while tokens[cursor].group() not in ("(", ")") and not BUFFER.fullmatch(
                    tokens[cursor].group()
                ):
                    slot = tokens[cursor]
                    next_token = tokens[cursor + 1]
                    cursor += 1
                    if slot.group().lower().startswith("para-") and (
                        "\n" in source[slot.end():next_token.start()]
                        or next_token.group() == ")"
                        or BUFFER.fullmatch(next_token.group())
                    ):
                        continue
                    slots[slot.group().lower()] = next_token
                    cursor += 1
                for duration in DURATIONS:
                    field = f"{duration}-duration"
                    if field not in slots:
                        raise ValueError(f"{production} is missing {field}")
                counts[production] += 1
                line = source.count("\n", 0, slots["isa"].start()) + 1
                action = Action(production, counts[production], line, slots)
                actions[action.key] = action
    if depth or not actions:
        raise ValueError("Expected a balanced Lisp model with manual actions")
    return actions


def read_timing_rows(path):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        reader = csv.DictReader(stream)
        fields = reader.fieldnames or []
        required = {"action", "production", "source_productions", "model_production", "mean_s"}
        if missing := required.difference(fields):
            raise ValueError(f"CSV is missing columns: {', '.join(sorted(missing))}")
        rows = []
        for row in reader:
            if None in row or any(value is None for value in row.values()):
                raise ValueError(f"CSV row {reader.line_num} does not match the header")
            rows.append(row)
        return fields + [field for field in REPORT_FIELDS if field not in fields], rows


def match_timings(rows, actions):
    by_untagged_name = defaultdict(list)
    for action in actions.values():
        untagged = re.sub(r"^t-[ei]-", "", action.production)
        by_untagged_name[f"{untagged}:{action.index}"].append(action.key)

    def lookup(name, index):
        key = f"{name.strip().lower()}:{index}"
        if key in actions:
            return key
        matches = by_untagged_name[key]
        if len(matches) != 1:
            raise ValueError(f"Expected one manual action for {key}, found {len(matches)}")
        return matches[0]

    means = {}
    sources = defaultdict(list)
    observations = []
    csv_values = defaultdict(list)
    for row in rows:
        if row.get("row_type") == "parameter":
            continue
        label = row["action"].strip()
        ordinal = re.search(r":([1-9]\d*)$", label)
        index = int(ordinal[1]) if ordinal else 1
        name = row["model_production"].strip() or row["production"]
        primary = lookup(name, index)
        mean = row["mean_s"].strip()
        count_text = row.get("n", "").strip()
        count = int(count_text) if count_text else None
        if count is not None and count < 0:
            raise ValueError(f"{label} has an invalid observation count")
        has_human_mean = bool(mean) and count != 0
        if row.get("row_type") != "model" or mean:
            observations.append((row, primary))
        if execution := row.get("model_execution_s", "").strip():
            csv_values[primary].append(execution)
        if not has_human_mean:
            if count and not mean:
                raise ValueError(f"{label} has observations but no mean_s")
            continue
        duration = Decimal(mean)
        if not duration.is_finite() or duration < 0:
            raise ValueError(f"{label} has an invalid mean_s")
        keys = {primary}
        for alias in row["source_productions"].split("|"):
            if alias.strip() and alias.strip().lower() != row["production"].strip().lower():
                keys.add(lookup(alias, index))
        for key in keys:
            if key in means and means[key] != duration:
                raise ValueError(f"Conflicting mean_s values for {key}")
            means[key] = duration
            sources[key].append(label or primary)
    overrides = {}
    for key, values in csv_values.items():
        if key in means:
            continue
        durations = [Decimal(value) for value in values]
        if any(not duration.is_finite() or duration < 0 for duration in durations):
            raise ValueError(f"{key} has an invalid model_execution_s")
        if any(duration != durations[0] for duration in durations):
            raise ValueError(f"Conflicting model_execution_s values for {key}")
        overrides[key] = durations[0]
    return observations, means, overrides, sources


def calibrate(source, actions, means, overrides, sources):
    edits = []
    report = {}
    for key, action in actions.items():
        row = {
            "model_production": action.production,
            "lisp_line": action.line,
            "lisp_status": "current",
            "calibration_status": "calibrated" if key in means else "no_human_data",
            "calibration_source": (
                "model_execution_s" if key in overrides else " | ".join(sources.get(key, []))
            ),
        }
        for field in ("name", "para-1", "para-2", "para-3", "para-4"):
            token = action.slots.get(field)
            column = "command" if field == "name" else field.replace("-", "_")
            row[column] = token.group() if token else ""
        changes = []
        target = means.get(key, overrides.get(key))
        execution = action.slots["execution-duration"].group()
        if target is not None:
            execution = format(target, "f")
        finish = format(Decimal(execution) + FINISH_MARGIN, "f")
        for duration in DURATIONS:
            token = action.slots[f"{duration}-duration"]
            before = token.group()
            if duration == "execution":
                after = execution
            elif duration == "finish":
                after = finish
            else:
                after = "0.050"
            if before != after:
                edits.append((token.start(), token.end(), after))
                changes.append(f"{duration}: {before} -> {after}")
            row[f"model_{duration}_s"] = after
        row["timing_changes"] = " | ".join(changes)
        report[key] = row

    for start, end, value in sorted(edits, reverse=True):
        source = source[:start] + value + source[end:]
    return source, report


def calibrate_parameters(source, rows):
    overrides = {}
    for row in rows:
        if row.get("row_type") != "parameter":
            continue
        key = (row["model_production"].strip() or "sgp", row["parameter"].strip())
        if key not in STOCHASTIC_PARAMETERS:
            raise ValueError(f"Parameter is not editable: {row['action']}")
        if key in overrides:
            raise ValueError(f"Duplicate parameter row: {row['action']}")
        overrides[key] = row["parameter_value"].strip()

    edits = []
    report = {}
    seen = set()
    uncommented = re.sub(
        TOKENS,
        lambda token: re.sub(r"[^\r\n]", " ", token.group()) if token["comment"] else token.group(),
        source,
    )
    for form in PARAMETER_FORMS.finditer(uncommented):
        globals_block = form["globals"] is not None
        section = "globals" if globals_block else "settings"
        production = "sgp" if globals_block else form["production"]
        scope = TAKEOFF_ATC_ALIASES.get(production, production)
        for setting in PARAMETER_VALUE.finditer(form[section]):
            name, before = setting["name"], setting["value"]
            key = (scope, name)
            if key not in STOCHASTIC_PARAMETERS:
                continue
            actual = (production, name)
            if actual in seen:
                raise ValueError(f"Multiple model definitions for {production}{name}")
            seen.add(actual)
            action = f"{scope}{name}"
            after = overrides.get(key, before)
            if name == ":ul":
                if after not in {"t", "nil"}:
                    raise ValueError(f"{action} must be t or nil")
            else:
                number = Decimal(after)
                if (not number.is_finite() or (name == ":egs" and number < 0)
                        or (name == ":alpha" and not 0 <= number <= 1)):
                    raise ValueError(f"Invalid value for {action}: {after}")
                after = format(number, "f") if after != before else before
            start = form.start(section) + setting.start("value")
            end = form.start(section) + setting.end("value")
            if before != after:
                edits.append((start, end, after))
            if key in report:
                if Decimal(report[key]["parameter_value"]) != Decimal(after):
                    raise ValueError(f"Runway values differ for {action}. Set a shared CSV value.")
                continue
            report[key] = {
                "action": action,
                "production": scope,
                "model_production": "" if globals_block else scope,
                "lisp_status": "current",
                "lisp_line": source.count("\n", 0, start) + 1,
                "row_type": "parameter",
                "parameter_group": STOCHASTIC_PARAMETERS[key],
                "parameter": name,
                "parameter_value": after,
            }
            if scope != production:
                report[key]["source_productions"] = " | ".join(
                    alias for alias, shared in TAKEOFF_ATC_ALIASES.items() if shared == scope
                )
    expected = set(STOCHASTIC_PARAMETERS) - {(scope, ":u") for scope in TAKEOFF_ATC_ALIASES.values()}
    expected.update((production, ":u") for production in TAKEOFF_ATC_ALIASES)
    if missing := expected - seen:
        raise ValueError(f"Parameters not found in model: {sorted(missing)}")
    for start, end, value in reversed(edits):
        source = source[:start] + value + source[end:]
    return source, [report[key] for key in STOCHASTIC_PARAMETERS], len(edits)


def replace_text(path, content):
    """Replace one file atomically, keeping its existing permissions."""
    mode = stat.S_IMODE(path.stat().st_mode)
    with tempfile.NamedTemporaryFile(
        mode="w", encoding="utf-8", newline="", dir=path.parent, delete=False
    ) as stream:
        temporary = Path(stream.name)
        try:
            stream.write(content)
            stream.close()
            temporary.chmod(mode)
            os.replace(temporary, path)
        finally:
            temporary.unlink(missing_ok=True)


def run(csv_path, model_path):
    with model_path.open(encoding="utf-8", newline="") as stream:
        original = stream.read()
    actions = manual_actions(original)
    fields, rows = read_timing_rows(csv_path)
    observations, means, overrides, sources = match_timings(rows, actions)
    model, report = calibrate(original, actions, means, overrides, sources)
    model, parameters, parameter_changes = calibrate_parameters(model, rows)

    output = io.StringIO(newline="")
    writer = csv.DictWriter(output, fieldnames=fields)
    writer.writeheader()
    for observation, key in observations:
        writer.writerow({**observation, **report[key], "row_type": "observation"})
    primary_keys = {key for _, key in observations}
    for key, action in actions.items():
        if key not in primary_keys:
            writer.writerow({
                **report[key], "row_type": "model", "action": key,
                "production": action.production,
            })
    writer.writerows(parameters)

    if original != model:
        replace_text(model_path, model)
    replace_text(csv_path, output.getvalue())
    changed = sum(bool(row["timing_changes"]) for row in report.values())
    human_changes = sum(bool(report[key]["timing_changes"]) for key in means)
    csv_changes = sum(bool(report[key]["timing_changes"]) for key in overrides)
    print(f"{len(actions)} manual actions: {len(means)} use human means, "
          f"{len(overrides)} use CSV execution values, {changed} actions changed "
          f"({human_changes} with human means, {csv_changes} with CSV values).")
    print(f"{len(parameters)} stochastic parameters: {parameter_changes} changed.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, default=ROOT / "summary.csv")
    parser.add_argument("--model", type=Path, default=MODEL)
    args = parser.parse_args()
    try:
        run(args.csv.resolve(), args.model.resolve())
    except (ValueError, InvalidOperation, OSError) as error:
        parser.exit(1, f"Calibration failed: {error}\n")


if __name__ == "__main__":
    main()
