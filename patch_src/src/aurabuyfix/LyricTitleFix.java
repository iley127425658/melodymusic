package aurabuyfix;

import java.util.regex.Pattern;

/**
 * Keeps the original (possibly foreign-language) song title for lyric search queries
 * instead of replacing the main title with bracketed romanization/subtitle segments.
 * Only strips trailing feat./ft. credit suffixes and normalizes whitespace.
 */
public final class LyricTitleFix {
    private LyricTitleFix() {}

    private static final Pattern FEAT_TAIL = Pattern.compile(
            "(?i)\\s*[\\(（\\[]\\s*(feat\\.?|ft\\.?|featuring)\\b[^\\)）\\]]*[\\)）\\]]\\s*$");
    private static final Pattern MULTI_SPACE = Pattern.compile("\\s{2,}");

    private static String clean(String s) {
        if (s == null) return "";
        String r = s.trim();
        if (r.isEmpty()) return r;
        try {
            r = FEAT_TAIL.matcher(r).replaceFirst("");
        } catch (Throwable ignored) {}
        try {
            r = MULTI_SPACE.matcher(r).replaceAll(" ");
        } catch (Throwable ignored) {}
        return r.trim();
    }

    public static String pickTitleFromHolder(Object f74Holder, String candidate) {
        try {
            if (f74Holder != null) {
                java.lang.reflect.Field f = f74Holder.getClass().getField("c");
                f.setAccessible(true);
                Object v = f.get(f74Holder);
                if (v instanceof String) return pickTitle((String) v, candidate);
            }
        } catch (Throwable ignored) {}
        return pickTitle(null, candidate);
    }

    public static String pickTitle(String orig, String candidate) {
        try {
            String a = clean(orig);
            if (!a.isEmpty()) return a;
            String b = clean(candidate);
            if (!b.isEmpty()) return b;
            if (orig != null && !orig.trim().isEmpty()) return orig.trim();
            if (candidate != null) return candidate;
            return "";
        } catch (Throwable ignored) {
            return orig != null ? orig : (candidate != null ? candidate : "");
        }
    }
}
