package qnactr.sim;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class TakeoffAltitude {
    static final String UNAVAILABLE = "unavailable";
    private static final Pattern CLEARED_ALTITUDE =
            Pattern.compile("cleared-to-altitude-([0-9]{1,5})-ft-from-atc");

    private TakeoffAltitude() {}

    static String clearedFeet(String token) {
        Matcher match = CLEARED_ALTITUDE.matcher(token);
        if (!match.matches()) {
            return UNAVAILABLE;
        }
        int feet = Integer.parseInt(match.group(1));
        return feet > 0 ? Integer.toString(feet) : UNAVAILABLE;
    }

    static String compareReport(String token, String targetFeet) {
        String reportedFeet = clearedFeet(token);
        if (reportedFeet.equals(UNAVAILABLE)) {
            return "unverified";
        }
        return reportedFeet.equals(targetFeet) ? "confirmed" : "discrepancy";
    }
}
