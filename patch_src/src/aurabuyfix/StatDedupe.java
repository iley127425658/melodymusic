package aurabuyfix;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 听歌统计歌名/歌手/专辑归一化与去重键计算（全音源统一口径）。
 */
public final class StatDedupe {
    private static final Pattern BRACKETS = Pattern.compile("\\([^()]*\\)|\\[[^\\[\\]]*\\]");
    private static final Pattern SPACES = Pattern.compile("\\s+");
    private static final Pattern REMOVABLE_INNER = Pattern.compile(
            "(?i)^\\s*(?:伴奏|纯音乐|无伴奏|器乐|instrumental|off[-\\s]?vocal|off vocal|karaoke|backing track|"
                    + "remaster(?:ed)?(?:\\s+\\d{4})?|原版|原曲|原声版|录音室版|普通版|标准版|完整版|正版|无损版)\\s*$");
    private static final Pattern LIVE_INNER = Pattern.compile("(?i).*(?:live|现场|演唱会|concert|live版).*");
    private static final Pattern SPLIT_ARTISTS = Pattern.compile(
            "(?i)\\s*(?:/|、|，|,|;|；|&|＆|\\+|＋|×|\\bfeat\\.\\s*|\\bft\\.\\s*|\\bwith\\s+)\\s*");

    private StatDedupe() {
    }

    public static String normBasic(String s) {
        if (s == null) return "";
        String t = Normalizer.normalize(s, Normalizer.Form.NFKC).toLowerCase(Locale.US).trim();
        return SPACES.matcher(t).replaceAll(" ");
    }

    public static boolean isLive(String title) {
        if (title == null) return false;
        String s = Normalizer.normalize(title, Normalizer.Form.NFKC);
        Matcher m = BRACKETS.matcher(s);
        while (m.find()) {
            String seg = m.group();
            String inner = seg.substring(1, seg.length() - 1);
            if (LIVE_INNER.matcher(inner).matches()) return true;
        }
        return false;
    }

    public static String normTitle(String raw) {
        String t = normBasic(raw);
        if (t.isEmpty()) return t;
        // 先保护 Live 括号块，剥离伴奏/纯音乐/Instrumental/Remaster/原版等非 Live 后缀
        final String[] holders = new String[16];
        final int[] hCount = new int[]{0};
        Matcher m = BRACKETS.matcher(t);
        StringBuffer sb = new StringBuffer();
        while (m.find()) {
            String seg = m.group();
            String inner = seg.substring(1, seg.length() - 1);
            String rep;
            if (LIVE_INNER.matcher(inner).matches()) {
                int idx = Math.min(hCount[0], holders.length - 1);
                if (idx < holders.length && holders[idx] == null && hCount[0] < holders.length) {
                    holders[hCount[0]] = seg;
                    rep = "\u0002" + (hCount[0]) + "\u0002";
                    hCount[0]++;
                } else {
                    rep = " " + seg + " ";
                }
            } else if (REMOVABLE_INNER.matcher(inner).matches()) {
                rep = " ";
            } else {
                rep = " " + seg + " ";
            }
            m.appendReplacement(sb, Matcher.quoteReplacement(rep));
        }
        m.appendTail(sb);
        String out = sb.toString();
        for (int i = 0; i < hCount[0] && i < holders.length; i++) {
            out = out.replace("\u0002" + i + "\u0002", holders[i]);
        }
        out = out.replaceAll("(?i)\\s*[-–—]\\s*(?:伴奏|纯音乐|instrumental|off vocal|remaster(?:ed)?)$", "");
        out = out.replaceAll("\\s+", " ").trim();
        out = out.replaceAll("^[\\-–—\\s]+|[\\-–—\\s]+$", "").trim();
        return out.isEmpty() ? t.trim() : out;
    }

    public static List<String> splitArtists(String raw) {
        List<String> out = new ArrayList<String>();
        if (raw == null) return out;
        String s = Normalizer.normalize(raw, Normalizer.Form.NFKC).trim();
        if (s.isEmpty()) return out;
        // 分隔符两侧的非空白特征（避免把英文单词内部切碎）：先按 feat./ft./with 前后需空格保护
        String prep = s.replaceAll("(?i)(?<=[a-zA-Z0-9])(feat\\.|ft\\.|with)\\s+", " / $1 ");
        String[] parts = SPLIT_ARTISTS.split(prep, -1);
        Map<String, String> dedup = new LinkedHashMap<String, String>();
        for (String p : parts) {
            String clean = p.trim().replaceAll("^(?:feat\\.|ft\\.|with)\\s*", "").trim();
            if (clean.isEmpty()) continue;
            String n = normBasic(clean);
            if (n.isEmpty() || !dedup.containsKey(n)) dedup.put(n, clean);
        }
        for (String v : dedup.values()) out.add(v);
        if (out.isEmpty() && !s.isEmpty()) out.add(s);
        return out;
    }

    public static String normArtistKey(String artist) {
        List<String> list = splitArtists(artist);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append('/');
            sb.append(normBasic(list.get(i)));
        }
        return sb.toString();
    }

    public static String songKey(String title, String artist) {
        String nt = normTitle(title);
        if (nt.isEmpty()) nt = normBasic(title);
        boolean live = isLive(title);
        return nt + "#" + normArtistKey(artist) + (live ? "#live" : "");
    }

    public static String normAlbumKey(String album) {
        String a = normBasic(album);
        return a.replaceAll("(?i)\\s*\\((?:deluxe|expanded|remaster(?:ed)?)\\)$", "").trim();
    }
}
