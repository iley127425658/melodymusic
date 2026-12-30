package aurabuyfix;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.net.URLDecoder;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Pattern;
import java.util.zip.Inflater;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Item 15: AI word-by-word lyrics for Chinese / Japanese / English.
 * Borrows real word/syllable axes from catalogues (Kugou KRC + AMLL TTML) and falls back
 * to language-aware word tokenization spread over each sung line's vocal span.
 * Injects directly into MelodyMusic's native lyric line model (default package `iy3`) via
 * reflection, setting j=true + g/h/i arrays so native karaoke rendering, highlight and
 * downstream lyric views all render word highlight natively. Native word-timed songs are
 * never touched.
 */
public final class AiWordLyrics {
    private static final Pattern CREDIT = Pattern.compile(
            "^(?:(?:作\\s*[词詞曲]|[编編]\\s*曲|演\\s*唱|和\\s*[声聲]|混\\s*音|制\\s*作\\s*人|製\\s*作\\s*人|歌\\s*[词詞]\\s*翻\\s*[译譯]|lyrics|music|vocals?|arrangement|producer|translation)\\s*[:：]|(?:written|composed|produced|performed)\\s+by\\b)",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern SECTION_LABEL = Pattern.compile("^\\[[^\\]]+\\]$");
    private static final String SMALL_KANA = "ぁぃぅぇぉゃゅょゎァィゥェォャュョヮヵヶっッ";
    private static final String OPENING_PUNCT = "(（[［{｛<＜「『《〈【〖“‘\"'«‹";
    private static final int CACHE_VERSION = 2;
    private static final int OFFSET_SEARCH_MS = 5000;
    private static final int OFFSET_INLIER_MS = 1200;
    private static final int MATCH_WINDOW_MS = 1500;
    private static final double MIN_SIMILARITY = 0.65;

    private static Constructor ctor;
    private static Field fA, fB, fC, fD, fE, fF, fG, fH, fI, fJ, fK;
    private static volatile boolean modelTried;

    private static final LinkedHashMap<String, List<Object>> memCache =
            new LinkedHashMap<String, List<Object>>(16, 0.75f, true) {
                protected boolean removeEldestEntry(Map.Entry<String, List<Object>> eldest) { return size() > 16; }
            };
    private static final Object bgLock = new Object();
    private static volatile String bgRunningKey;

    private static final class Timing {
        int[] ss, se, ce;
        Timing(int[] s, int[] e, int[] c) { ss = s; se = e; ce = c; }
    }

    private static final class ParsedLine {
        String text;
        int start, end;
        List<Timing> wordsMeta; // unused
        Timing timing;
        ParsedLine(String t, int s, int e) { text = t; start = s; end = e; }
    }

    private AiWordLyrics() {}

    // ---------- Reflective bridge to default-package `iy3` ----------
    private static synchronized boolean ensureModel() {
        if (modelTried) return ctor != null;
        modelTried = true;
        try {
            Class<?> c = Class.forName("iy3");
            ctor = c.getConstructor(String.class, String.class, String.class, int.class, int.class, boolean.class,
                    int[].class, int[].class, int[].class, boolean.class);
            ctor.setAccessible(true);
            fA = c.getDeclaredField("a"); fA.setAccessible(true);
            fB = c.getDeclaredField("b"); fB.setAccessible(true);
            fC = c.getDeclaredField("c"); fC.setAccessible(true);
            fD = c.getDeclaredField("d"); fD.setAccessible(true);
            fE = c.getDeclaredField("e"); fE.setAccessible(true);
            fF = c.getDeclaredField("f"); fF.setAccessible(true);
            fG = c.getDeclaredField("g"); fG.setAccessible(true);
            fH = c.getDeclaredField("h"); fH.setAccessible(true);
            fI = c.getDeclaredField("i"); fI.setAccessible(true);
            fJ = c.getDeclaredField("j"); fJ.setAccessible(true);
            fK = c.getDeclaredField("k"); fK.setAccessible(true);
            return true;
        } catch (Throwable t) {
            ctor = null;
            return false;
        }
    }

    public static String textOf(Object line) {
        try {
            if (!ensureModel() || line == null) return "";
            String s = (String) fA.get(line);
            return s == null ? "" : s;
        } catch (Throwable t) { return ""; }
    }

    public static int startOf(Object line) {
        try { return ensureModel() && line != null ? fD.getInt(line) : 0; } catch (Throwable t) { return 0; }
    }

    private static int endOf(Object line) {
        try { return ensureModel() && line != null ? fE.getInt(line) : 0; } catch (Throwable t) { return 0; }
    }

    private static boolean hasNativeWord(Object line) {
        try {
            if (!ensureModel() || line == null) return false;
            return fJ.getBoolean(line);
        } catch (Throwable t) { return false; }
    }

    public static boolean hasNativeWordTiming(List lines) {
        if (lines == null || lines.isEmpty()) return false;
        int sung = 0, timed = 0;
        for (int i = 0; i < lines.size(); i++) {
            Object l = lines.get(i);
            if (!isSungText(textOf(l))) continue;
            sung++;
            if (hasNativeWord(l)) timed++;
        }
        return sung > 0 && timed * 2 >= sung;
    }

    private static Object withTiming(Object line, Timing t) {
        try {
            if (!ensureModel() || line == null) return line;
            String a = (String) fA.get(line);
            String b = (String) fB.get(line);
            String c = (String) fC.get(line);
            int d = fD.getInt(line), e = fE.getInt(line);
            boolean f = fF.getBoolean(line);
            Object copy = ctor.newInstance(a, b, c, Integer.valueOf(d), Integer.valueOf(e), Boolean.valueOf(f),
                    t.ss, t.se, t.ce, Boolean.TRUE);
            try { fK.set(copy, fK.get(line)); } catch (Throwable ignored) {}
            return copy;
        } catch (Throwable th) { return line; }
    }

    // ---------- Main entry used by smali hooks ----------
    public static List enrich(List lines) {
        try {
            if (lines == null || lines.isEmpty() || !ensureModel()) return lines;
            if (!HubEnv.prefBool("ai_word_lyrics_enabled", true)) return lines;
            if (hasNativeWordTiming(lines)) return lines; // native word timing always wins
            String fp = fingerprint(lines);
            String songKey = songCacheKey(lines);
            List<Object> cached = lookupCache(songKey, fp, lines);
            if (cached != null) return cached;

            // Always produce deterministic word-tokenized timing immediately (no ANR, <3ms).
            List<Timing> base = localTimings(lines);
            List<Object> enriched = applyTimings(lines, base);
            remember(songKey, fp, enriched);

            // If on a worker thread, try real catalogue word axes synchronously within budget.
            boolean onMain = android.os.Looper.getMainLooper() != null
                    && android.os.Looper.myLooper() == android.os.Looper.getMainLooper();
            if (onMain) {
                scheduleBorrow(songKey, fp, lines);
            } else {
                List<Timing> borrowed = borrowFromNetwork(lines);
                if (borrowed != null) {
                    List<Object> upgraded = applyTimings(lines, borrowed);
                    remember(songKey, fp, upgraded);
                    writeDiskAsync(songKey + ":" + fp, songKey, upgraded);
                    return upgraded;
                }
            }
            writeDiskAsync(songKey + ":" + fp, songKey, enriched);
            return enriched;
        } catch (Throwable t) {
            return lines;
        }
    }

    private static List<Timing> localTimings(List lines) {
        List<Timing> out = new ArrayList<Timing>();
        int n = lines.size();
        for (int i = 0; i < n; i++) {
            Object l = lines.get(i);
            String txt = textOf(l);
            if (!isSungText(txt)) { out.add(null); continue; }
            int s = startOf(l);
            int e = endOf(l);
            // Use next sung line start as natural end cap if line end is over-extended
            for (int j = i + 1; j < n; j++) {
                int ns = startOf(lines.get(j));
                if (ns > s) {
                    if (e <= s || e - ns > 800) { int cap = ns - 30; e = cap > s ? cap : ns; }
                    break;
                }
            }
            List<int[]> tokens = tokenizeSpans(txt, detectLanguageForLine(txt));
            out.add(evenTiming(tokens, s, e > s ? e : s + Math.max(800, tokens.size() * 180)));
        }
        return out;
    }
    private static List<Object> applyTimings(List lines, List<Timing> timings) {
        List<Object> out = new ArrayList<Object>(lines.size());
        int n = lines.size();
        for (int i = 0; i < n; i++) {
            Object l = lines.get(i);
            Timing t = (timings != null && i < timings.size()) ? timings.get(i) : null;
            if (t == null || hasNativeWord(l) || !isSungText(textOf(l))) { out.add(l); continue; }
            Integer nextLater = nextStrictlyLaterStart(lines, i);
            int minS = Math.max(0, startOf(l));
            Integer maxE = nextLater != null ? nextLater : (endOf(l) > minS ? Integer.valueOf(endOf(l)) : null);
            Timing clean = sanitizeTiming(t, textOf(l).length(), minS, maxE);
            if (clean == null) out.add(l); else out.add(withTiming(l, clean));
        }
        return out;
    }

    private static void remember(String songKey, String fp, List<Object> val) {
        synchronized (memCache) {
            memCache.put(songKey + ":" + fp, val);
            memCache.put(songKey, val);
        }
    }

    private static List<Object> lookupCache(String songKey, String fp, List lines) {
        synchronized (memCache) {
            List<Object> hit = memCache.get(songKey + ":" + fp);
            if (hit == null) hit = memCache.get(songKey);
            if (hit != null) {
                List<Object> reuse = reuseTimed(lines, hit);
                if (reuse != null) return reuse;
            }
        }
        List<Timing> dts = readDiskTimings(songKey + ":" + fp);
        if (dts != null) {
            List<Object> out = applyTimings(lines, dts);
            remember(songKey, fp, out);
            return out;
        }
        return null;
    }

    private static List<Object> reuseTimed(List lines, List<Object> timed) {
        if (lines == null || timed == null || lines.size() != timed.size()) return null;
        List<Timing> ts = new ArrayList<Timing>(lines.size());
        try {
            for (int i = 0; i < lines.size(); i++) {
                if (!textOf(lines.get(i)).equals(textOf(timed.get(i)))) return null;
                Object tl = timed.get(i);
                if (hasNativeWord(tl)) {
                    ts.add(new Timing(((int[]) fG.get(tl)).clone(), ((int[]) fH.get(tl)).clone(), ((int[]) fI.get(tl)).clone()));
                } else ts.add(null);
            }
        } catch (Throwable t) { return null; }
        return applyTimings(lines, ts);
    }

    private static String songCacheKey(List lines) {
        PlaybackProbe.Track t = PlaybackProbe.current();
        if (t.title.length() > 0) return "song:" + t.title + "|" + t.artist + "|" + (t.durationMs / 1000L);
        return "lyric:" + (lines.isEmpty() ? "0" : textOf(lines.get(0))) + ":" + (lines.isEmpty() ? 0 : startOf(lines.get(0)));
    }

    private static File diskFile(String key) {
        File dir = new File(HubEnv.appContext().getCacheDir(), "ai-word-lyrics");
        if (!dir.isDirectory()) dir.mkdirs();
        return new File(dir, HubEnv.md5Hex(key) + ".json");
    }

    private static void writeDiskAsync(final String k1, final String k2, final List<Object> timed) {
        HubEnv.io().execute(new Runnable() {
            public void run() {
                try { writeDisk(k1, timed); writeDisk(k2, timed); } catch (Throwable ignored) {}
            }
        });
    }

    private static void writeDisk(String key, List<Object> timed) {
        try {
            JSONObject root = new JSONObject();
            root.put("v", CACHE_VERSION);
            root.put("savedAt", System.currentTimeMillis());
            JSONArray arr = new JSONArray();
            for (Object l : timed) {
                JSONObject o = new JSONObject();
                o.put("t", textOf(l));
                o.put("s", startOf(l));
                o.put("e", endOf(l));
                if (hasNativeWord(l)) {
                    o.put("ss", toJson((int[]) fG.get(l)));
                    o.put("se", toJson((int[]) fH.get(l)));
                    o.put("ce", toJson((int[]) fI.get(l)));
                }
                arr.put(o);
            }
            root.put("lines", arr);
            HubEnv.writeFileBytesAtomic(diskFile(key), root.toString().getBytes("UTF-8"));
        } catch (Throwable ignored) {}
    }

    private static JSONArray toJson(int[] a) {
        JSONArray r = new JSONArray();
        for (int v : a) r.put(v);
        return r;
    }

    private static List<Timing> readDiskTimings(String key) {
        try {
            File f = diskFile(key);
            if (!f.isFile()) return null;
            JSONObject root = new JSONObject(new String(HubEnv.readFileBytes(f), "UTF-8"));
            if (root.optInt("v", 1) < CACHE_VERSION) { f.delete(); return null; }
            long age = System.currentTimeMillis() - root.optLong("savedAt", 0L);
            if (age < 0 || age > 30L * 24 * 3600 * 1000) { f.delete(); return null; }
            JSONArray arr = root.getJSONArray("lines");
            List<Timing> ts = new ArrayList<Timing>(arr.length());
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.getJSONObject(i);
                if (!o.has("ss") || !o.has("se") || !o.has("ce")) ts.add(null);
                else ts.add(new Timing(readInts(o.optJSONArray("ss")), readInts(o.optJSONArray("se")), readInts(o.optJSONArray("ce"))));
            }
            return ts;
        } catch (Throwable t) { return null; }
    }

    private static int[] readInts(JSONArray a) {
        if (a == null) return null;
        int[] r = new int[a.length()];
        for (int i = 0; i < r.length; i++) r[i] = a.optInt(i);
        return r;
    }

    // ---------- Fingerprint & language / tokenization (1:1 port of AiWordLyrics.kt) ----------

    public static String fingerprint(List lines) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < lines.size(); i++) sb.append(startOf(lines.get(i))).append('').append(textOf(lines.get(i))).append('');
        return HubEnv.md5Hex(sb.toString());
    }

    public static boolean isSungText(String text) {
        if (text == null) return false;
        String t = text.trim();
        if (t.length() == 0) return false;
        if (CREDIT.matcher(t).find() || SECTION_LABEL.matcher(t).matches()) return false;
        for (int i = 0; i < t.length(); i++) if (Character.isLetterOrDigit(t.charAt(i))) return true;
        return false;
    }

    /** 0=ZH, 1=JA, 2=EN, 3=OTHER */
    public static int detectLanguage(List lines) {
        int kana = 0, han = 0, latin = 0, hangul = 0, other = 0;
        for (int i = 0; i < lines.size(); i++) {
            String s = textOf(lines.get(i));
            if (!isSungText(s)) continue;
            String text = Normalizer.normalize(s, Normalizer.Form.NFKC);
            for (int j = 0; j < text.length(); j++) {
                char ch = text.charAt(j);
                if (!Character.isLetter(ch)) continue;
                if (isKana(ch)) kana++;
                else if (ch >= '一' && ch <= '鿿') han++;
                else if (Character.UnicodeBlock.of(ch) == Character.UnicodeBlock.HANGUL_SYLLABLES) hangul++;
                else if (ch < 0x024F) latin++;
                else other++;
            }
        }
        int letters = kana + han + latin + hangul + other;
        if (letters == 0) return 3;
        if (kana > 0 && kana * 8 >= letters) return 1;
        if (han > latin && han > hangul && han * 2 >= letters) return 0;
        if (latin > han && latin > hangul && latin * 2 >= letters) return 2;
        if (kana > 0) return 1;
        return 3;
    }

    private static int detectLanguageForLine(String txt) {
        if (txt == null || txt.length() == 0) return 3;
        int kana = 0, han = 0, latin = 0;
        for (int i = 0; i < txt.length(); i++) {
            char c = txt.charAt(i);
            if (isKana(c)) kana++;
            else if (c >= '一' && c <= '鿿') han++;
            else if (c < 0x024F && Character.isLetter(c)) latin++;
        }
        if (kana > 0 && kana * 4 >= (kana + han + latin)) return 1;
        if (han >= latin) return 0;
        return latin > 0 ? 2 : 0;
    }

    private static boolean isKana(char c) {
        return (c >= '぀' && c <= 'ゟ') || (c >= '゠' && c <= 'ヿ');
    }

    private static boolean isLatinWordChar(char ch) {
        return (Character.isLetterOrDigit(ch) && ch <= 0x024F) || ch == '\'' || ch == '’';
    }

    private static boolean isAttachPunctuation(char ch) { return !Character.isLetterOrDigit(ch) && !Character.isWhitespace(ch); }

    /** Returns list of {startChar, endChar} spans. */
    private static boolean isOpeningPunct(char ch) {
        return OPENING_PUNCT.indexOf(ch) >= 0;
    }

    private static void appendOpeningTail(List<int[]> out, int start, int end) {
        if (out != null && out.size() > 0) {
            int[] last = out.remove(out.size() - 1);
            out.add(new int[]{last[0], end});
        } else {
            out.add(new int[]{start, end});
        }
    }

    /** Returns list of {startChar, endChar} spans (upstream 1.0.3 tokenization). */
    public static List<int[]> tokenizeSpans(String text, int lang) {
        List<int[]> out = new ArrayList<int[]>();
        if (text == null || text.length() == 0) return out;
        int i = 0, n = text.length();
        if (lang == 2) {
            // English: whitespace-delimited words (upstream behavior)
            while (i < n) {
                while (i < n && Character.isWhitespace(text.charAt(i))) i++;
                if (i >= n) break;
                int st = i;
                while (i < n && !Character.isWhitespace(text.charAt(i))) i++;
                out.add(new int[]{st, i});
            }
            if (out.isEmpty()) out.add(new int[]{0, n});
            return out;
        }
        while (i < n) {
            while (i < n && Character.isWhitespace(text.charAt(i))) i++;
            if (i >= n) break;
            int start = i;
            while (i < n && isOpeningPunct(text.charAt(i))) i++;
            if (i >= n) {
                appendOpeningTail(out, start, i);
                break;
            }
            int cp = text.codePointAt(i);
            char ch = text.charAt(i);
            if (isLatinWordChar(ch)) {
                i += Character.charCount(cp);
                while (i < n && isLatinWordChar(text.charAt(i))) i++;
                while (i < n && isAttachPunctuation(text.charAt(i)) && !isOpeningPunct(text.charAt(i))) i++;
                out.add(new int[]{start, i});
                continue;
            }
            i += Character.charCount(cp);
            if (lang == 1) {
                while (i < n && (SMALL_KANA.indexOf(text.charAt(i)) >= 0 || text.charAt(i) == 'ー'
                        || (isAttachPunctuation(text.charAt(i)) && !isOpeningPunct(text.charAt(i))))) i++;
            } else {
                while (i < n && isAttachPunctuation(text.charAt(i)) && !isOpeningPunct(text.charAt(i))) i++;
            }
            out.add(new int[]{start, i});
        }
        return out;
    }
    private static Timing evenTiming(List<int[]> tokens, int start, int end) {
        int count = Math.max(1, tokens.size());
        long span = Math.max((long) end - (long) start, (long) count);
        int[] ss = new int[count], se = new int[count], ce = new int[count];
        for (int i = 0; i < count; i++) {
            ss[i] = (int) (start + span * i / count);
            se[i] = (int) (start + span * (i + 1) / count);
            ce[i] = i < tokens.size() ? tokens.get(i)[1] : (tokens.isEmpty() ? 0 : tokens.get(tokens.size() - 1)[1]);
        }
        return new Timing(ss, se, ce);
    }
    private static String letters(String s) {
        String n = Normalizer.normalize(s == null ? "" : s, Normalizer.Form.NFKC).toLowerCase(Locale.ROOT);
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < n.length(); i++) {
            char c = n.charAt(i);
            if (Character.isLetterOrDigit(c)) b.append(c);
        }
        return b.toString();
    }

    private static double similarity(String a, String b) {
        if (a == null || b == null || a.length() == 0 || b.length() == 0) return 0.0;
        if (a.equals(b)) return 1.0;
        String shortS = a.length() <= b.length() ? a : b;
        String longS = a.length() <= b.length() ? b : a;
        if (shortS.length() >= 4 && shortS.length() * 2 >= longS.length() && longS.contains(shortS)) {
            return shortS.length() * 1.0 / longS.length() * 0.5 + 0.5;
        }
        if (shortS.length() < 2 || longS.length() < 2) return 0.0;
        Map<String, Integer> aBig = new LinkedHashMap<String, Integer>();
        for (int i = 0; i < a.length() - 1; i++) {
            String g = a.substring(i, i + 2);
            Integer v = aBig.get(g);
            aBig.put(g, Integer.valueOf(v == null ? 1 : v.intValue() + 1));
        }
        int overlap = 0;
        for (int i = 0; i < b.length() - 1; i++) {
            String g = b.substring(i, i + 2);
            Integer left = aBig.get(g);
            if (left != null && left.intValue() > 0) {
                overlap++;
                aBig.put(g, Integer.valueOf(left.intValue() - 1));
            }
        }
        return (2.0 * overlap) / ((a.length() - 1) + (b.length() - 1));
    }

    private static Integer nextStrictlyLaterStart(List lines, int index) {
        if (lines == null || index < 0 || index >= lines.size()) return null;
        int curStart = startOf(lines.get(index));
        for (int i = index + 1; i < lines.size(); i++) {
            Object l = lines.get(i);
            if (!isSungText(textOf(l))) continue;
            int s = startOf(l);
            if (s > curStart) return Integer.valueOf(s);
        }
        return null;
    }

    /** Upstream 1.0.3 sanitizeTiming: monotonic non-overlapping syllables inside [minStartMs, maxEndMs]. */
    private static Timing sanitizeTiming(Timing timing, int textLength, int minStartMs, Integer maxEndMs) {
        try {
            if (timing == null || textLength <= 0) return null;
            int n = Math.min(timing.ss.length, Math.min(timing.se.length, timing.ce.length));
            if (n <= 0) return null;
            List<Integer> rawS = new ArrayList<Integer>(n);
            List<Integer> rawE = new ArrayList<Integer>(n);
            List<Integer> rawC = new ArrayList<Integer>(n);
            int prevChar = 0;
            for (int i = 0; i < n; i++) {
                int cEnd = timing.ce[i];
                if (cEnd < 0) cEnd = 0;
                if (cEnd > textLength) cEnd = textLength;
                if (cEnd <= prevChar) continue;
                int s0 = Math.max(0, timing.ss[i]);
                int e0 = Math.max(timing.se[i], s0 + 1);
                rawS.add(Integer.valueOf(s0));
                rawE.add(Integer.valueOf(e0));
                rawC.add(Integer.valueOf(cEnd));
                prevChar = cEnd;
            }
            if (rawC.isEmpty()) return null;
            rawC.set(rawC.size() - 1, Integer.valueOf(textLength));

            int count = rawS.size();
            int[] starts = new int[count], ends = new int[count], chars = new int[count];
            for (int i = 0; i < count; i++) chars[i] = rawC.get(i).intValue();

            int floorMs = Math.max(0, minStartMs);
            for (int i = 0; i < count; i++) {
                int s = Math.max(rawS.get(i).intValue(), i == 0 ? floorMs : starts[i]);
                int e = Math.max(rawE.get(i).intValue(), s + 1);
                if (i > 0 && s < ends[i - 1]) {
                    if (s > starts[i - 1]) {
                        ends[i - 1] = s;
                        starts[i] = s;
                    } else {
                        starts[i] = ends[i - 1];
                    }
                } else {
                    starts[i] = s;
                }
                ends[i] = Math.max(e, starts[i] + 1);
            }

            if (maxEndMs != null && maxEndMs.intValue() > floorMs && ends[count - 1] > maxEndMs.intValue()) {
                int endLim = maxEndMs.intValue();
                long available = endLim - floorMs;
                if (available >= count) {
                    int oldStart = starts[0];
                    long oldSpan = Math.max(1L, (long) ends[count - 1] - oldStart);
                    for (int i = 0; i < count; i++) {
                        int minPos = i == 0 ? floorMs : ends[i - 1];
                        int maxStart = endLim - (count - i);
                        int mappedStart = (int) (floorMs + (starts[i] - oldStart) * available / oldSpan);
                        int maxStartClamp = Math.max(minPos, maxStart);
                        int ns = mappedStart < minPos ? minPos : (mappedStart > maxStartClamp ? maxStartClamp : mappedStart);
                        int maxEnd = endLim - (count - 1 - i);
                        int mappedEnd = (int) (floorMs + (ends[i] - oldStart) * available / oldSpan);
                        int lowE = ns + 1;
                        int highE = Math.max(lowE, maxEnd);
                        int ne = mappedEnd < lowE ? lowE : (mappedEnd > highE ? highE : mappedEnd);
                        starts[i] = ns;
                        ends[i] = ne;
                    }
                } else {
                    int startBase = Math.max(0, endLim - count);
                    for (int i = 0; i < count; i++) {
                        starts[i] = startBase + i;
                        ends[i] = startBase + i + 1;
                    }
                }
            }
            return new Timing(starts, ends, chars);
        } catch (Throwable t) {
            return null;
        }
    }


    private static boolean sameWords(String a, String b) {
        if (a.equals(b)) return true;
        String shortS = a.length() <= b.length() ? a : b;
        String longS = a.length() <= b.length() ? b : a;
        return shortS.length() >= 4 && shortS.length() * 2 >= longS.length() && longS.contains(shortS);
    }

    /** Borrow word timings from real word-timed catalogue lines into own lines. */
    private static final class BorrowResult {
        final List<Timing> timings;
        final int matched, exact, medianErr;
        BorrowResult(List<Timing> t, int m, int ex, int err) { timings = t; matched = m; exact = ex; medianErr = err; }
    }

    public static List<Timing> borrowWordTiming(List lines, List<ParsedLine> other) {
        BorrowResult r = borrowBestResult(lines, other);
        return r != null ? r.timings : null;
    }

    /** Port of AuraPlayer 1.0.3 borrowWordTimingResult on host iy3 lines + catalogue ParsedLines. */
    private static BorrowResult borrowBestResult(List own, List<ParsedLine> other) {
        if (own == null || other == null || own.isEmpty() || other.isEmpty()) return null;
        int sungCount = 0;
        for (int i = 0; i < own.size(); i++) if (isSungText(textOf(own.get(i)))) sungCount++;
        if (sungCount == 0) return null;

        List<Integer> rawMatches = new ArrayList<Integer>();
        for (int i = 0; i < own.size(); i++) {
            Object line = own.get(i);
            if (!isSungText(textOf(line))) continue;
            String key = letters(textOf(line));
            if (key.length() < 2) continue;
            int lineStart = startOf(line);
            int bestDelta = Integer.MAX_VALUE;
            double bestScore = 0.0;
            for (int j = 0; j < other.size(); j++) {
                ParsedLine c = other.get(j);
                if (c == null || c.timing == null || c.timing.ss.length == 0) continue;
                int delta = c.start - lineStart;
                if (Math.abs(delta) > OFFSET_SEARCH_MS) continue;
                double sim = similarity(key, letters(c.text));
                if (sim < MIN_SIMILARITY) continue;
                if (sim > bestScore + 0.05 || (Math.abs(sim - bestScore) <= 0.05 && Math.abs(delta) < Math.abs(bestDelta))) {
                    bestScore = sim;
                    bestDelta = delta;
                }
            }
            if (bestDelta != Integer.MAX_VALUE) rawMatches.add(Integer.valueOf(bestDelta));
        }
        int minRequired = sungCount == 1 ? 1 : Math.max(2, (sungCount * 2 + 4) / 5);
        if (rawMatches.size() < minRequired) return null;

        int[] arr = new int[rawMatches.size()];
        for (int i = 0; i < arr.length; i++) arr[i] = rawMatches.get(i).intValue();
        java.util.Arrays.sort(arr);
        int initialShift = arr[arr.length / 2];
        List<Integer> inliers = new ArrayList<Integer>();
        for (int v : arr) if (Math.abs(v - initialShift) <= OFFSET_INLIER_MS) inliers.add(Integer.valueOf(v));
        if (inliers.size() < minRequired) return null;
        int shift = inliers.get(inliers.size() / 2).intValue();

        int fallbackLang = detectLanguage(own);
        int minOtherIndex = 0;
        int borrowed = 0, exact = 0;
        List<Integer> errors = new ArrayList<Integer>();
        List<Timing> out = new ArrayList<Timing>(own.size());

        for (int index = 0; index < own.size(); index++) {
            Object line = own.get(index);
            if (hasNativeWord(line) || !isSungText(textOf(line))) { out.add(null); continue; }
            String ownText = textOf(line);
            String ownKey = letters(ownText);
            if (ownKey.length() == 0) { out.add(null); continue; }
            int ownStart = startOf(line), ownEnd = endOf(line);

            int bestIdx = -1;
            double bestRank = Double.NEGATIVE_INFINITY;
            int bestAbsErr = Integer.MAX_VALUE;
            for (int j = minOtherIndex; j < other.size(); j++) {
                ParsedLine cand = other.get(j);
                if (cand == null) continue;
                int absErr = Math.abs((cand.start - shift) - ownStart);
                if (absErr > MATCH_WINDOW_MS) {
                    if (cand.start - shift > ownStart + MATCH_WINDOW_MS) break;
                    continue;
                }
                if (cand.timing == null || cand.timing.ss.length == 0) continue;
                double sim = similarity(ownKey, letters(cand.text));
                if (sim < MIN_SIMILARITY) continue;
                double rank = sim * 1000.0 - absErr * 0.25;
                if (rank > bestRank) {
                    bestRank = rank;
                    bestIdx = j;
                    bestAbsErr = absErr;
                }
            }
            if (bestIdx < 0) { out.add(null); continue; }

            ParsedLine match = other.get(bestIdx);
            Integer maxEndMs = nextStrictlyLaterStart(own, index);
            Timing remapped = remapTiming(ownText, ownStart, ownEnd, match, shift, maxEndMs, fallbackLang);
            if (remapped == null) { out.add(null); continue; }
            minOtherIndex = bestIdx + 1;
            borrowed++;
            if (ownText.equals(match.text)) exact++;
            errors.add(Integer.valueOf(bestAbsErr));
            out.add(remapped);
        }
        if (borrowed * 2 < sungCount) return null;
        int[] eArr = new int[errors.size()];
        for (int i = 0; i < eArr.length; i++) eArr[i] = errors.get(i).intValue();
        java.util.Arrays.sort(eArr);
        int medianErr = eArr.length == 0 ? 0 : eArr[eArr.length / 2];
        return new BorrowResult(out, borrowed, exact, medianErr);
    }
    private static Timing remapTiming(String ownText, int ownStart, int ownEnd, ParsedLine other,
                                      int shift, Integer maxEndMs, int fallbackLang) {
        try {
            Timing t = other.timing;
            if (t == null || t.ss.length == 0) return null;
            int count = Math.min(t.ss.length, Math.min(t.se.length, t.ce.length));
            if (count == 0) return null;
            int[] shiftedStart = new int[count], shiftedEnd = new int[count], baseChars = new int[count];
            for (int i = 0; i < count; i++) {
                shiftedStart[i] = Math.max(0, t.ss[i] - shift);
                shiftedEnd[i] = Math.max(t.se[i] - shift, shiftedStart[i] + 1);
                baseChars[i] = t.ce[i];
            }
            int floorMs = Math.max(0, ownStart);
            int upperBound = maxEndMs != null ? maxEndMs.intValue() : Math.max(ownEnd, shiftedEnd[count - 1]);

            if (ownText.equals(other.text)) {
                int[] cc = new int[count];
                for (int i = 0; i < count; i++) cc[i] = baseChars[i];
                return sanitizeTiming(new Timing(shiftedStart, shiftedEnd, cc), ownText.length(), floorMs,
                        upperBound > floorMs ? Integer.valueOf(upperBound) : null);
            }

            int lineLang = detectLanguageForLine(ownText);
            if (lineLang == 3 || lineLang < 0) lineLang = fallbackLang == 1 ? 1 : (fallbackLang == 2 ? 2 : 0);
            List<int[]> ownTokens = tokenizeSpans(ownText, lineLang);
            if (ownTokens.isEmpty()) return null;

            if (ownTokens.size() == count) {
                int[] ce = new int[count];
                for (int i = 0; i < count; i++) ce[i] = ownTokens.get(i)[1];
                return sanitizeTiming(new Timing(shiftedStart, shiftedEnd, ce), ownText.length(), floorMs,
                        upperBound > floorMs ? Integer.valueOf(upperBound) : null);
            }

            int[] cleanC = new int[count];
            for (int i = 0; i < count; i++) cleanC[i] = baseChars[i];
            Timing cleanSrc = sanitizeTiming(new Timing(shiftedStart, shiftedEnd, cleanC), other.text.length(),
                    floorMs, upperBound > floorMs ? Integer.valueOf(upperBound) : null);
            if (cleanSrc == null) return null;

            double srcLen = Math.max(1, other.text.length());
            double ownLen = Math.max(1, ownText.length());
            int nOwn = ownTokens.size();
            int[] outStart = new int[nOwn], outEnd = new int[nOwn], outChar = new int[nOwn];
            for (int i = 0; i < nOwn; i++) {
                int[] tk = ownTokens.get(i);
                double fStart = tk[0] / ownLen, fEnd = tk[1] / ownLen;
                int tStart = timeAtMs(cleanSrc, srcLen, fStart);
                int tEnd = timeAtMs(cleanSrc, srcLen, fEnd);
                outStart[i] = tStart;
                outEnd[i] = Math.max(tStart + 1, tEnd);
                outChar[i] = tk[1];
            }
            return sanitizeTiming(new Timing(outStart, outEnd, outChar), ownText.length(), floorMs,
                    upperBound > floorMs ? Integer.valueOf(upperBound) : null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static int timeAtMs(Timing cleanSrc, double srcLen, double frac) {
        double f = frac;
        if (f < 0.0) f = 0.0;
        if (f > 1.0) f = 1.0;
        double targetChar = f * srcLen;
        double prevChar = 0.0;
        int last = cleanSrc.ce.length - 1;
        for (int k = 0; k <= last; k++) {
            double cEnd = cleanSrc.ce[k];
            if (targetChar <= cEnd || k == last) {
                double span = cEnd - prevChar;
                if (span < 1.0) span = 1.0;
                double local = (targetChar - prevChar) / span;
                if (local < 0.0) local = 0.0;
                if (local > 1.0) local = 1.0;
                return cleanSrc.ss[k] + (int) ((cleanSrc.se[k] - cleanSrc.ss[k]) * local);
            }
            prevChar = cEnd;
        }
        return cleanSrc.se[last];
    }

    // ---------- Network catalogue borrowing: Kugou KRC + AMLL TTML ----------

    private static void scheduleBorrow(final String songKey, final String fp, final List lines) {
        final String runKey = songKey + ":" + fp;
        synchronized (bgLock) {
            if (runKey.equals(bgRunningKey)) return;
            bgRunningKey = runKey;
        }
        HubEnv.io().execute(new Runnable() {
            public void run() {
                try {
                    List<Timing> borrowed = borrowFromNetwork(lines);
                    if (borrowed != null) {
                        final List<Object> upgraded = applyTimings(lines, borrowed);
                        remember(songKey, fp, upgraded);
                        writeDisk(runKey, upgraded);
                        writeDisk(songKey, upgraded);
                        upgradeVisibleLyrics(upgraded);
                    }
                } catch (Throwable ignored) {
                } finally {
                    synchronized (bgLock) { if (runKey.equals(bgRunningKey)) bgRunningKey = null; }
                }
            }
        });
    }

    
    private static WeakReference hi5Ref;

    static void attachHi5View(Object view) {
        if (view != null) hi5Ref = new WeakReference<Object>(view);
    }

    /** Invoked from hi5.H hook: returns enriched lines while remembering native view and raw lines. */
    public static List onHiSetLines(Object hi5View, List lines) {
        attachHi5View(hi5View);
        List enriched = enrich(lines);
        List forDots = enriched != null ? enriched : lines;
        IntroDots.setLines(forDots);
        return enriched;
    }

    private static void upgradeVisibleLyrics(final List<Object> upgraded) {
        HubEnv.runOnUi(new Runnable() {
            public void run() {
                try {
                    Object view = hi5Ref != null ? hi5Ref.get() : null;
                    if (view == null || !(view instanceof android.view.View)) return;
                    Class<?> c = view.getClass();
                    Field target = null;
                    for (Field f : c.getFields()) {
                        if (f.getType() == List.class) {
                            String n = f.getName();
                            if (n.equals("m") || n.equals("l") || n.equals("k")) {
                                Object v = f.get(view);
                                if (v instanceof List && n.equals("m")) { target = f; break; }
                                if (target == null && v != null) target = f;
                            }
                        }
                    }
                    if (target != null) {
                        target.setAccessible(true);
                        target.set(view, upgraded);
                        IntroDots.setLines(upgraded);
                        try {
                            Method w = c.getDeclaredMethod("w");
                            w.setAccessible(true);
                            w.invoke(view);
                        } catch (Throwable ignored) {}
                        ((android.view.View) view).invalidate();
                    }
                } catch (Throwable ignored) {}
            }
        });
    }
    private static List<Timing> borrowFromNetwork(List lines) {
        if (!HubEnv.prefBool("ai_word_borrow_catalog", true)) return null;
        PlaybackProbe.Track t = PlaybackProbe.current();
        String title = t.title.trim(), artist = t.artist.trim();
        if (title.length() == 0) return null;

        List<List<ParsedLine>> candidates = new ArrayList<List<ParsedLine>>();
        try {
            List<List<ParsedLine>> krcs = fetchKugouCandidates(title, artist, 2);
            candidates.addAll(krcs);
        } catch (Throwable ignored) {}
        try {
            List<String> ids = searchNeteaseIds(title, artist, 2);
            for (String id : ids) {
                List<ParsedLine> ttml = fetchTtml(id);
                if (ttml != null && ttml.size() >= 3) candidates.add(ttml);
            }
        } catch (Throwable ignored) {}

        BorrowResult best = null;
        for (List<ParsedLine> cand : candidates) {
            try {
                BorrowResult r = borrowBestResult(lines, cand);
                if (r == null) continue;
                if (best == null
                        || r.exact > best.exact
                        || (r.exact == best.exact && r.matched > best.matched)
                        || (r.exact == best.exact && r.matched == best.matched && r.medianErr < best.medianErr)) {
                    best = r;
                }
            } catch (Throwable ignored) {}
        }
        return best != null ? best.timings : null;
    }

    private static List<String> searchNeteaseIds(String title, String artist, int maxCount) {
        List<String> out = new ArrayList<String>();
        try {
            String q = java.net.URLEncoder.encode(title + " " + artist, "UTF-8");
            String body = HubEnv.httpGetString("https://music.163.com/api/cloudsearch/pc?s=" + q + "&type=1&limit=6", 3500, "https://music.163.com/", null);
            JSONObject res = new JSONObject(body).optJSONObject("result");
            JSONArray songs = res != null ? res.optJSONArray("songs") : null;
            if (songs == null) return out;
            String wantT = letters(title), wantA = letters(artist);
            // First pass: title-similar matches
            for (int pass = 0; pass < 2 && out.size() < maxCount; pass++) {
                for (int i = 0; i < songs.length() && out.size() < maxCount; i++) {
                    JSONObject s = songs.optJSONObject(i);
                    if (s == null) continue;
                    String st = letters(s.optString("name", ""));
                    boolean tOk = pass == 0 ? (st.equals(wantT) || similarity(st, wantT) >= 0.65) : true;
                    if (!tOk) continue;
                    JSONArray ar = s.optJSONArray("ar");
                    String a0 = ar != null && ar.length() > 0 && ar.optJSONObject(0) != null ? ar.optJSONObject(0).optString("name", "") : "";
                    if (wantA.length() > 0 && pass == 0 && !(letters(a0).indexOf(wantA) >= 0 || wantA.indexOf(letters(a0)) >= 0 || letters(a0).length() == 0)) continue;
                    String id = s.optString("id", "");
                    if (id.length() > 0 && !out.contains(id)) out.add(id);
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static List<List<ParsedLine>> fetchKugouCandidates(String title, String artist, int maxCount) {
        List<List<ParsedLine>> out = new ArrayList<List<ParsedLine>>();
        try {
            String kw = java.net.URLEncoder.encode(title + " " + artist, "UTF-8");
            String search = HubEnv.httpGetString("http://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword=" + kw, 3000, "http://lyrics.kugou.com/", null);
            JSONArray info = new JSONObject(search).optJSONArray("info");
            if (info == null || info.length() == 0) return out;
            String want = letters(title);
            List<JSONObject> ordered = new ArrayList<JSONObject>();
            JSONObject first = null;
            for (int i = 0; i < Math.min(info.length(), 6); i++) {
                JSONObject o = info.optJSONObject(i);
                if (o != null && letters(o.optString("songname", "")).equals(want)) {
                    ordered.add(o);
                    if (first == null) first = o;
                }
            }
            if (ordered.size() == 0) {
                for (int i = 0; i < Math.min(info.length(), 2); i++) {
                    JSONObject o = info.optJSONObject(i);
                    if (o != null) ordered.add(o);
                }
            }
            for (int k = 0; k < ordered.size() && out.size() < maxCount; k++) {
                JSONObject chosen = ordered.get(k);
                String id = chosen.optString("id", ""), key = chosen.optString("accesskey", "");
                if (id.length() == 0 || key.length() == 0) continue;
                try {
                    String dl = HubEnv.httpGetString("http://lyrics.kugou.com/download?ver=1&client=pc&id=" + id + "&accesskey=" + key + "&fmt=krc&charset=utf8", 3000, "http://lyrics.kugou.com/", null);
                    String content = new JSONObject(dl).optString("content", "");
                    if (content.length() == 0) continue;
                    byte[] packed = java.util.Base64.getDecoder().decode(content.replace("\n", ""));
                    String krc = new String(inflate(packed), "GB18030");
                    List<ParsedLine> parsed = parseKrc(krc);
                    if (parsed != null && parsed.size() >= 3) out.add(parsed);
                } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static String searchNeteaseId(String title, String artist) {
        try {
            String q = java.net.URLEncoder.encode(title + " " + artist, "UTF-8");
            String body = HubEnv.httpGetString("https://music.163.com/api/cloudsearch/pc?s=" + q + "&type=1&limit=6", 3500, "https://music.163.com/", null);
            JSONObject res = new JSONObject(body).optJSONObject("result");
            JSONArray songs = res != null ? res.optJSONArray("songs") : null;
            if (songs == null) return "";
            String wantT = letters(title), wantA = letters(artist);
            for (int i = 0; i < songs.length(); i++) {
                JSONObject s = songs.optJSONObject(i);
                if (s == null) continue;
                String st = letters(s.optString("name", ""));
                if (st.equals(wantT) || sameWords(st, wantT)) {
                    if (wantA.length() == 0 || letters(s.optJSONArray("ar") != null && s.optJSONArray("ar").length() > 0
                            ? s.optJSONArray("ar").optJSONObject(0).optString("name", "") : "").indexOf(wantA) >= 0 || i == 0) {
                        return s.optString("id", "");
                    }
                }
            }
            if (songs.length() > 0) return songs.optJSONObject(0).optString("id", "");
        } catch (Throwable ignored) {}
        return "";
    }

    private static List<ParsedLine> fetchTtml(String ncmId) {
        String[] urls = {
                "https://raw.githubusercontent.com/amll-dev/amll-ttml-db/main/ncm-lyrics/" + ncmId + ".ttml",
                "https://cdn.jsdelivr.net/gh/amll-dev/amll-ttml-db@main/ncm-lyrics/" + ncmId + ".ttml",
        };
        for (String u : urls) {
            try {
                String xml = HubEnv.httpGetString(u, 3500, null, null);
                if (xml.length() < 40) continue;
                List<ParsedLine> lines = parseTtml(xml);
                if (lines.size() >= 3) return lines;
            } catch (Throwable ignored) {}
        }
        return new ArrayList<ParsedLine>();
    }

    static List<ParsedLine> parseTtml(String xml) throws Exception {
        List<ParsedLine> out = new ArrayList<ParsedLine>();
        javax.xml.parsers.DocumentBuilderFactory dbf = javax.xml.parsers.DocumentBuilderFactory.newInstance();
        dbf.setNamespaceAware(true);
        dbf.setFeature("http://apache.org/xml/features/nonvalidating/load-external-dtd", false);
        org.w3c.dom.Document doc = dbf.newDocumentBuilder().parse(new java.io.ByteArrayInputStream(xml.getBytes("UTF-8")));
        org.w3c.dom.NodeList ps = doc.getElementsByTagName("*");
        for (int i = 0; i < ps.getLength(); i++) {
            org.w3c.dom.Element el = (org.w3c.dom.Element) ps.item(i);
            String tagName = el.getLocalName() != null ? el.getLocalName() : el.getTagName();
            if (!tagName.equals("p")) continue;
            if (el.getAttribute("begin").length() == 0) continue;
            int lineStart = (int) (parseTimeSec(el.getAttribute("begin")) * 1000.0);
            List<String> words = new ArrayList<String>();
            List<int[]> spans = new ArrayList<int[]>();
            List<Long> wS = new ArrayList<Long>(), wE = new ArrayList<Long>();
            StringBuilder full = new StringBuilder();
            org.w3c.dom.NodeList kids = el.getChildNodes();
            for (int k = 0; k < kids.getLength(); k++) {
                org.w3c.dom.Node kn = kids.item(k);
                if (kn.getNodeType() != org.w3c.dom.Node.ELEMENT_NODE) continue;
                org.w3c.dom.Element ke = (org.w3c.dom.Element) kn;
                String ktag = ke.getTagName();
                if (!ktag.endsWith("span") && !ktag.endsWith("s")) continue;
                String b = ke.getAttribute("begin"), e = ke.getAttribute("end");
                String txt = ke.getTextContent();
                if (b.length() == 0 || txt == null || txt.length() == 0) continue;
                long ws = (long) (parseTimeSec(b) * 1000.0);
                long we = e.length() > 0 ? (long) (parseTimeSec(e) * 1000.0) : ws + 250L;
                int st = full.length();
                full.append(txt);
                int en = full.length();
                spans.add(new int[]{st, en});
                wS.add(Long.valueOf(ws)); wE.add(Long.valueOf(we));
            }
            if (spans.isEmpty()) {
                String all = el.getTextContent();
                if (all != null && all.trim().length() > 0) {
                    String clean = all.trim();
                    long endMs = el.getAttribute("end").length() > 0 ? (long) (parseTimeSec(el.getAttribute("end")) * 1000.0) : lineStart + 2000L;
                    ParsedLine pl = new ParsedLine(clean, lineStart, (int) endMs);
                    pl.timing = evenTiming(tokenizeSpans(clean, detectLanguageForLine(clean)), lineStart, (int) endMs);
                    out.add(pl);
                }
                continue;
            }
            int[] ss = new int[spans.size()], se = new int[spans.size()], ce = new int[spans.size()];
            for (int j = 0; j < spans.size(); j++) { ss[j] = (int) wS.get(j).longValue(); se[j] = (int) wE.get(j).longValue(); ce[j] = spans.get(j)[1]; }
            long endMs = el.getAttribute("end").length() > 0 ? (long) (parseTimeSec(el.getAttribute("end")) * 1000.0) : wE.get(wE.size() - 1);
            ParsedLine pl = new ParsedLine(full.toString(), lineStart, (int) endMs);
            pl.timing = new Timing(ss, se, ce);
            out.add(pl);
        }
        return out;
    }

    private static double parseTimeSec(String s) {
        try {
            if (s.endsWith("ms")) return Double.parseDouble(s.substring(0, s.length() - 2)) / 1000.0;
            if (s.endsWith("s")) s = s.substring(0, s.length() - 1);
            String[] parts = s.split(":");
            double sec = 0;
            for (String p : parts) sec = sec * 60.0 + Double.parseDouble(p);
            return sec;
        } catch (Throwable t) { return 0; }
    }

    private static List<ParsedLine> fetchKugouKrc(String title, String artist) {
        try {
            String kw = java.net.URLEncoder.encode(title + " " + artist, "UTF-8");
            String search = HubEnv.httpGetString("http://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword=" + kw, 3000, "http://lyrics.kugou.com/", null);
            JSONArray info = new JSONObject(search).optJSONArray("info");
            if (info == null || info.length() == 0) return new ArrayList<ParsedLine>();
            String want = letters(title);
            JSONObject chosen = info.optJSONObject(0);
            for (int i = 0; i < Math.min(info.length(), 5); i++) {
                JSONObject o = info.optJSONObject(i);
                if (o != null && letters(o.optString("songname", "")).equals(want)) { chosen = o; break; }
            }
            if (chosen == null) return new ArrayList<ParsedLine>();
            String id = chosen.optString("id", ""), key = chosen.optString("accesskey", "");
            if (id.length() == 0 || key.length() == 0) return new ArrayList<ParsedLine>();
            String dl = HubEnv.httpGetString("http://lyrics.kugou.com/download?ver=1&client=pc&id=" + id + "&accesskey=" + key + "&fmt=krc&charset=utf8", 3000, "http://lyrics.kugou.com/", null);
            String content = new JSONObject(dl).optString("content", "");
            byte[] packed = java.util.Base64.getDecoder().decode(content.replace("\n",""));
            byte[] inflated = inflate(packed);
            String krc = new String(inflated, "GB18030");
            return parseKrc(krc);
        } catch (Throwable t) { return new ArrayList<ParsedLine>(); }
    }

    private static byte[] inflate(byte[] in) throws Exception {
        Inflater inf = new Inflater();
        inf.setInput(in);
        ByteArrayOutputStream bos = new ByteArrayOutputStream(in.length * 8);
        byte[] buf = new byte[4096];
        while (!inf.finished()) {
            int n = inf.inflate(buf);
            if (n == 0) { if (inf.needsInput() || inf.needsDictionary()) break; }
            bos.write(buf, 0, n);
        }
        inf.end();
        return bos.toByteArray();
    }

    static List<ParsedLine> parseKrc(String krc) {
        List<ParsedLine> out = new ArrayList<ParsedLine>();
        String[] rows = krc.split("\r?\n");
        Pattern tag = Pattern.compile("<(\\d+),(\\d+),[^>]*>");
        for (String row : rows) {
            if (!row.startsWith("[")) continue;
            int close = row.indexOf(']');
            if (close <= 1) continue;
            String ts = row.substring(1, close);
            String[] tp = ts.split(":");
            if (tp.length < 3) continue;
            long start = 0L;
            try {
                int m = Integer.parseInt(tp[0]), s = Integer.parseInt(tp[1]), ms = Integer.parseInt(tp[2]);
                start = m * 60000L + s * 1000L + ms;
            } catch (Throwable ignored) { continue; }

            java.util.regex.Matcher m = tag.matcher(row);
            List<String> segs = new ArrayList<String>();
            List<Long> ss = new ArrayList<Long>(), se = new ArrayList<Long>();
            int lastEnd = close + 1;
            while (m.find()) {
                int tsIdx = m.start();
                if (tsIdx > lastEnd) {
                    String mid = row.substring(lastEnd, tsIdx).replaceAll("<[^>]*>", "");
                    if (mid.length() > 0 && se.size() > 0) {
                        segs.set(segs.size() - 1, segs.get(segs.size() - 1) + decodeKrcEscapes(mid));
                    }
                }
                long ws = Long.parseLong(m.group(1)), dur = Long.parseLong(m.group(2));
                int after = m.end();
                int nextOpen = row.indexOf('<', after);
                int newlinePos = row.length();
                int endOfRow = nextOpen >= 0 ? nextOpen : newlinePos;
                String wordTxt = decodeKrcEscapes(row.substring(after, endOfRow).replaceAll("<[^>]*>", ""));
                segs.add(wordTxt);
                ss.add(Long.valueOf(start + ws)); se.add(Long.valueOf(start + ws + dur));
                lastEnd = endOfRow;
            }
            if (segs.isEmpty()) continue;
            StringBuilder full = new StringBuilder();
            int[] sArr = new int[segs.size()], eArr = new int[segs.size()], cArr = new int[segs.size()];
            for (int i = 0; i < segs.size(); i++) {
                sArr[i] = ss.get(i).intValue();
                eArr[i] = se.get(i).intValue();
                full.append(segs.get(i));
                cArr[i] = full.length();
            }
            int endAbs = se.get(se.size() - 1).intValue();
            ParsedLine pl = new ParsedLine(full.toString(), (int) start, Math.max((int) start + 300, endAbs));
            pl.timing = new Timing(sArr, eArr, cArr);
            out.add(pl);
        }
        return out;
    }

    private static String decodeKrcEscapes(String s) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '\\' && i + 4 < s.length()) {
                try {
                    out.append((char) Integer.parseInt(s.substring(i + 1, i + 5), 16));
                    i += 4;
                    continue;
                } catch (Throwable ignored) {}
            }
            out.append(c);
        }
        return out.toString();
    }

    /** Summary line for settings hub. */
    public static String statusSummary() {
        boolean on = HubEnv.prefBool("ai_word_lyrics_enabled", true);
        int cacheCount = 0;
        try {
            File dir = new File(HubEnv.appContext().getCacheDir(), "ai-word-lyrics");
            String[] files = dir.list();
            if (files != null) cacheCount = files.length;
        } catch (Throwable ignored) {}
        PlaybackProbe.Track t = PlaybackProbe.current();
        return (on ? "已开启" : "已关闭") + " · 多源曲库择优借轴+智能防重叠对齐 · 已缓存 " + cacheCount + " 首"
                + (t.title.length() > 0 ? "\n当前： " + t.title : "");
    }
}
