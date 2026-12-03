package qnactr.sim;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Compares the heading and altitude in an encoded TARS readback with ATC. */
final class PanpanReadback {
    private static final Pattern READBACK = Pattern.compile(
            "(?:^|-)turn(?:ing)?-(left|right)-heading-([a-z0-9-]+?)-"
            + "(descend|climb)(?:ing)?-to-([a-z0-9-]+?)(?=-feet|-expect-|-c-poly|$)");
    private static final Pattern HEADING = Pattern.compile("turn-(left|right)-heading-(\\d{1,3})");
    private static final Pattern ALTITUDE = Pattern.compile("(descend|climb)-to-(\\d{1,5})-feet");

    private PanpanReadback() {}

    static String compare(String readback, String heading, String altitude) {
        Matcher received = READBACK.matcher(readback);
        Matcher expectedHeading = HEADING.matcher(heading);
        Matcher expectedAltitude = ALTITUDE.matcher(altitude);
        if (!received.find() || !expectedHeading.matches() || !expectedAltitude.matches()) {
            return "nil";
        }

        int headingValue = number(received.group(2));
        int altitudeValue = number(received.group(4));
        if (headingValue < 0 || headingValue > 360 || altitudeValue < 0) {
            return "nil";
        }
        return received.group(1).equals(expectedHeading.group(1))
                && headingValue % 360 == Integer.parseInt(expectedHeading.group(2)) % 360
                && received.group(3).equals(expectedAltitude.group(1))
                && altitudeValue == Integer.parseInt(expectedAltitude.group(2))
                ? "confirmed" : "discrepancy";
    }

    private static int number(String encoded) {
        int multiplier = encoded.endsWith("-thousand") ? 1000 : 1;
        String digits = multiplier == 1000 ? encoded.substring(0, encoded.length() - 9) : encoded;
        int number = 0;
        for (String token : digits.split("-")) {
            if (token.matches("[0-9]{1,5}")) {
                for (int i = 0; i < token.length(); i++) {
                    number = number * 10 + token.charAt(i) - '0';
                    if (number > 99999) return -1;
                }
                continue;
            }
            int digit = switch (token) {
                case "zero", "oh" -> 0;
                case "one" -> 1;
                case "two" -> 2;
                case "three", "tree" -> 3;
                case "four", "fower" -> 4;
                case "five", "fife" -> 5;
                case "six" -> 6;
                case "seven" -> 7;
                case "eight" -> 8;
                case "nine", "niner" -> 9;
                default -> -1;
            };
            if (digit < 0) return -1;
            number = number * 10 + digit;
            if (number > 99999) return -1;
        }
        return number * multiplier;
    }
}
