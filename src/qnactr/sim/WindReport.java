package qnactr.sim;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The true direction and speed displayed in the TARS wind popup. */
record WindReport(int direction, int speed) {
    private static final Pattern INPUT =
            Pattern.compile("wind-([0-9]{1,3})-degrees-at-([0-9]{1,3})-knots");

    static WindReport parse(String input) {
        Matcher match = INPUT.matcher(input);
        if (!match.matches()) {
            return null;
        }
        int direction = Integer.parseInt(match.group(1));
        return direction <= 360 ? new WindReport(direction % 360, Integer.parseInt(match.group(2))) : null;
    }

    static String compare(String input, String observedDirection, String observedSpeed,
                          String magneticToTrueOffset) {
        WindReport report = parse(input);
        if (report == null) {
            return "unverified";
        }
        try {
            int direction = Integer.parseInt(observedDirection);
            int speed = Integer.parseInt(observedSpeed);
            int offset = Integer.parseInt(magneticToTrueOffset);
            if (direction < 0 || direction > 360 || speed < 0) {
                return "unverified";
            }
            int trueDirection = Math.floorMod(direction + offset, 360);
            return report.direction == trueDirection && report.speed == speed
                    ? "confirmed" : "discrepancy";
        } catch (NumberFormatException ignored) {
            return "unverified";
        }
    }
}
