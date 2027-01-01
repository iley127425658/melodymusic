package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Locale;

/** Standalone replacement scorer for smart source swap (decoupled from SmartSwapEngine). */
public final class SwapScore2 {
    private static int sLogs = 0;
    private static volatile Method sDiag;

    private static void diag(String msg) {
        try { android.util.Log.i("SwapScore2", "SWAPSCORE " + msg); } catch (Throwable ignored) { }
        try {
            Method m = sDiag;
            if (m == null) {
                Class<?> c = Class.forName("s95");
                m = c.getMethod("b", String.class, String.class);
                sDiag = m;
            }
            m.invoke(null, "SWAPSCORE", msg);
        } catch (Throwable ignored) { }
    }

    private static Object get(Object o, String name) {
        try { Field f = o.getClass().getField(name); return f.get(o); } catch (Throwable t) { return null; }
    }

    /** Strip HTML highlight tags / entities that kugou & netease search results carry (e.g. &lt;em&gt;). */
    public static String stripHtml(String s) {
        if (s == null) return null;
        try {
            if (s.indexOf('<') >= 0 || s.indexOf('&') >= 0) {
                String x = s.replaceAll("<[^>]*>", "");
                x = x.replace("&nbsp;", " ").replace("&amp;", "&")
                     .replace("&lt;", "<").replace("&gt;", ">")
                     .replace("&quot;", "\"").replace("&#39;", "'");
                return x.trim();
            }
        } catch (Throwable ignored) { }
        return s.trim();
    }

    private static String str(Object o) {
        if (o == null) return "";
        if (o instanceof CharSequence) return stripHtml(((CharSequence) o).toString());
        return "";
    }
    private static long lng(Object o) {
        if (o instanceof Number) return ((Number) o).longValue();
        return 0L;
    }
    private static String norm(String s) {
        if (s == null) return "";
        String x = stripHtml(s).toLowerCase(Locale.ROOT);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);
            if (Character.isLetterOrDigit(c)) sb.append(c);
        }
        return sb.toString();
    }
    private static String baseTitle(String s) {
        if (s == null) return "";
        String x = stripHtml(s);
        StringBuilder sb = new StringBuilder();
        int depth = 0;
        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);
            if (c == '(' || c == '（' || c == '[' || c == '【') { depth++; continue; }
            if (c == ')' || c == '）' || c == ']' || c == '】') { if (depth > 0) depth--; continue; }
            if (depth == 0) sb.append(c);
        }
        String r = sb.toString().trim();
        return norm(r.isEmpty() ? x : r);
    }
    private static boolean hasAny(String s, String... keys) {
        if (s == null) return false;
        for (String k : keys) if (s.contains(k)) return true;
        return false;
    }
    private static double overlap(String a, String b) {
        if (a.isEmpty() || b.isEmpty()) return 0;
        if (a.equals(b)) return 1;
        if (a.contains(b) || b.contains(a)) return Math.min(a.length(), b.length()) / (double) Math.max(a.length(), b.length());
        String shorter = a.length() <= b.length() ? a : b;
        String longer = shorter == a ? b : a;
        int hit = 0;
        for (int i = 0; i + 1 < shorter.length(); i++) {
            String bg = shorter.substring(i, i + 2);
            if (longer.contains(bg)) hit++;
        }
        return hit / (double) Math.max(1, shorter.length() - 1);
    }
    private static String[] artists(String s) {
        if (s == null) return new String[0];
        return s.split("[/,、&;；\\|]+");
    }

    public static int rank(Object orig, String host, Object cand) {
        try {
            if (orig == null || cand == null) { diag("null orig=" + (orig != null) + " cand=" + (cand != null)); return -1; }
            String oTitle = str(get(orig, "a"));
            String oArtist = str(get(orig, "b"));
            String oAlbum = str(get(orig, "c"));
            long oDur = lng(get(orig, "h"));
            String cTitle = str(get(cand, "b"));
            String cArtist = str(get(cand, "c"));
            String cAlbum = str(get(cand, "d"));
            long cDur = lng(get(cand, "g"));
            String cUrl = str(get(cand, "h"));
            if (cTitle.isEmpty()) {
                if (sLogs < 14) { sLogs++; diag("host=" + host + " skip:emptyTitle rawCand=" + String.valueOf(get(cand, "b"))); }
                return -1;
            }
            String lowerAll = (cTitle + " " + cAlbum).toLowerCase(Locale.ROOT);
            String origAll = (oTitle + " " + oAlbum).toLowerCase(Locale.ROOT);
            String reject = null;
            if (hasAny(lowerAll, "伴奏", "instrumental", "纯音乐", "kala") && !hasAny(origAll, "伴奏", "instrumental", "纯音乐", "kala")) reject = "instr";
            else if (hasAny(lowerAll, "dj版", "dj ") && !hasAny(origAll, "dj版", "dj ")) reject = "dj";
            else if (hasAny(lowerAll, "翻唱", "cover") && !hasAny(origAll, "翻唱", "cover")) reject = "cover";
            boolean cLive = hasAny(lowerAll, "live", "现场", "演唱会");
            boolean oLive = hasAny(origAll, "live", "现场", "演唱会");
            if (reject == null && cLive != oLive) reject = "liveMismatch";
            String ot = baseTitle(oTitle);
            String ct = baseTitle(cTitle);
            double sim = overlap(ot, ct);
            if (reject == null && sim < 0.5) reject = "titleSim";
            if (reject != null) {
                if (sLogs < 14) {
                    sLogs++;
                    diag("host=" + host + " reject=" + reject + " oT='" + oTitle + "' cT='" + cTitle + "' oA='" + oArtist + "' cA='" + cArtist + "' sim=" + fmt(sim));
                }
                return -1;
            }
            int score;
            if (sim >= 0.999) score = 135;
            else if (sim >= 0.75) score = 85;
            else score = 60;
            // artist matching (tolerant: mismatch only penalizes like upstream)
            String[] oas = artists(oArtist);
            String cArtistN = norm(cArtist);
            String oArtistN = norm(oArtist);
            int artistScore = 0;
            int tokens = 0;
            for (String a : oas) {
                String an = norm(a);
                if (an.length() == 0) continue;
                tokens++;
                if (cArtistN.contains(an)) artistScore += 60;
                else if (an.length() >= 2 && overlap(an, cArtistN) >= 0.75) artistScore += 45;
            }
            if (tokens == 0 && cArtistN.length() > 0 && oArtistN.length() > 0 && overlap(oArtistN, cArtistN) > 0) {
                artistScore = 50;
            } else if (artistScore > 0 && tokens > 1) {
                artistScore = 60 + Math.min(20, artistScore - 60);
            }
            int aBonus = 0;
            if (artistScore > 0) aBonus = Math.min(65, artistScore);
            else aBonus = -25;
            score += aBonus;
            if (oDur > 0 && cDur > 0) {
                long diff = Math.abs(oDur - cDur);
                if (diff <= 2500) score += 30;
                else if (diff <= 8000) score += 18;
                else if (diff <= 15000) score += 8;
                else if (diff > 25000) score -= 25;
            }
            if (cUrl.length() > 0) score += 5;
            if (sLogs < 14) {
                sLogs++;
                diag("host=" + host + " oT='" + oTitle + "' oA='" + oArtist + "' oD=" + oDur
                        + " cT='" + cTitle + "' cA='" + cArtist + "' cD=" + cDur
                        + " sim=" + fmt(sim) + " a=" + aBonus + " score=" + score + " url=" + (cUrl.length() > 0));
            }
            return score;
        } catch (Throwable t) {
            if (sLogs < 14) { sLogs++; diag("rank err " + t); }
            return -1;
        }
    }
    private static String fmt(double d) {
        return String.format(Locale.ROOT, "%.2f", d);
    }
}
