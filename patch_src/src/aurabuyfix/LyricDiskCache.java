package aurabuyfix;

import android.content.Context;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class LyricDiskCache {
    private static final Charset UTF8 = Charset.forName("UTF-8");
    private static final long MAX_BYTES = 50L * 1024L * 1024L;
    private static final int MAX_FILES = 2000;
    private static final long NEG_TTL = 10L * 60L * 1000L;
    private static final int NEG_MAX = 128;

    private static final ExecutorService IO = Executors.newSingleThreadExecutor(new java.util.concurrent.ThreadFactory() {
        @Override public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "aura-lyric-disk");
            t.setDaemon(true);
            return t;
        }
    });

    private static final LinkedHashMap<String, Long> NEG = new LinkedHashMap<String, Long>(64, 0.75f, true);
    private static File sDir;
    private static long sLastEnforce = 0L;
    private static int sWritesSinceEnforce = 0;

    private LyricDiskCache() {}

    private static synchronized File dir() {
        if (sDir != null) return sDir;
        Context ctx = MotionFx.appContext();
        if (ctx == null) return null;
        sDir = new File(ctx.getFilesDir(), "aura_lyric_cache");
        return sDir;
    }

    public static String normalizeKey(String rawKey) {
        if (rawKey == null) return "";
        String s = rawKey.trim();
        int q = s.indexOf('?');
        if (q < 0) return s;
        String base = s.substring(0, q);
        String qs = s.substring(q + 1);
        String[] parts = qs.split("&");
        StringBuilder sb = new StringBuilder(base);
        for (String p : parts) {
            if (p == null || p.length() == 0) continue;
            int eq = p.indexOf('=');
            String k = (eq > 0 ? p.substring(0, eq) : p).toLowerCase(Locale.US);
            if (k.equals("timestamp") || k.equals("ts") || k.equals("time") || k.equals("t")
                    || k.equals("_") || k.equals("sign") || k.equals("sig")
                    || k.equals("rand") || k.equals("random") || k.equals("r") || k.equals("nocache")) {
                continue;
            }
            sb.append(sb.indexOf("?") >= 0 ? "&" : "?").append(p);
        }
        return sb.toString();
    }

    private static String sha256Hex(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] b = md.digest(s.getBytes(UTF8));
            StringBuilder sb = new StringBuilder(b.length * 2);
            for (byte x : b) sb.append(String.format(Locale.US, "%02x", x & 0xff));
            return sb.toString();
        } catch (Throwable t) {
            return String.valueOf(s.hashCode());
        }
    }

    private static File fileFor(String rawKey) {
        File d = dir();
        if (d == null) return null;
        return new File(d, sha256Hex(normalizeKey(rawKey)) + ".txt");
    }

    private static String cleanLine(String s) {
        return s.replace('\n', ' ').replace('\r', ' ').replace('\t', ' ');
    }

    public static boolean isCacheable(String body) {
        if (body == null) return false;
        String t = body.trim();
        int len = t.length();
        if (len < 24 || len > 2 * 1024 * 1024) return false;
        if (t.charAt(0) == '<') return false;
        if (len < 800) {
            String low = t.toLowerCase(Locale.US);
            if (low.contains("无歌词") || low.contains("暂无歌词") || low.contains("没有歌词")
                    || low.contains("nolyric") || low.contains("no lyric") || low.contains("lyric_not_found")) {
                return false;
            }
        }
        return true;
    }

    public static String get(String rawKey) {
        try {
            if (rawKey == null || rawKey.length() == 0) return null;
            File f = fileFor(rawKey);
            if (f == null || !f.exists() || f.length() < 10 || f.length() > 4 * 1024 * 1024) return null;
            String norm = normalizeKey(rawKey);
            BufferedReader br = null;
            String body;
            try {
                br = new BufferedReader(new InputStreamReader(new FileInputStream(f), UTF8), 8192);
                String first = br.readLine();
                if (first == null || first.length() > 6000) return null;
                int tab = first.lastIndexOf('\t');
                String keyPart = tab > 0 ? first.substring(0, tab) : first;
                if (!keyPart.equals(norm) && !keyPart.equals(cleanLine(rawKey))) {
                    return null;
                }
                StringBuilder sb = new StringBuilder((int) Math.min(f.length(), 2 * 1024 * 1024));
                char[] buf = new char[8192];
                int n;
                while ((n = br.read(buf)) != -1) {
                    sb.append(buf, 0, n);
                    if (sb.length() > 2 * 1024 * 1024) break;
                }
                body = sb.toString();
            } finally {
                if (br != null) try { br.close(); } catch (Throwable ignored) {}
            }
            if (!isCacheable(body)) return null;
            f.setLastModified(System.currentTimeMillis());
            return body;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void putAsync(final String rawKey, final String body) {
        if (!isCacheable(body)) return;
        IO.execute(new Runnable() {
            @Override public void run() {
                try {
                    File f = fileFor(rawKey);
                    if (f == null) return;
                    File d = f.getParentFile();
                    if (d != null && !d.exists()) d.mkdirs();
                    long now = System.currentTimeMillis();
                    File tmp = new File(f.getAbsolutePath() + ".tmp");
                    FileOutputStream fos = new FileOutputStream(tmp);
                    try {
                        OutputStreamWriter w = new OutputStreamWriter(fos, UTF8);
                        w.write(normalizeKey(rawKey) + "\t" + now + "\n");
                        w.write(body);
                        w.flush();
                        fos.getFD().sync();
                    } finally {
                        fos.close();
                    }
                    if (!tmp.renameTo(f)) {
                        try {
                            if (f.exists()) f.delete();
                            tmp.renameTo(f);
                        } catch (Throwable ignored) {}
                    }
                    f.setLastModified(now);
                    maybeEnforce(now);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static void maybeEnforce(long now) {
        sWritesSinceEnforce++;
        if (now - sLastEnforce < 20000L && sWritesSinceEnforce < 12) return;
        sLastEnforce = now;
        sWritesSinceEnforce = 0;
        enforceLimitsNow();
    }

    public static void enforceLimitsAsync() {
        IO.execute(new Runnable() {
            @Override public void run() {
                try { enforceLimitsNow(); } catch (Throwable ignored) {}
            }
        });
    }

    private static void enforceLimitsNow() {
        try {
            File d = dir();
            if (d == null || !d.isDirectory()) return;
            File[] all = d.listFiles();
            if (all == null) return;
            List<File> files = new ArrayList<>();
            long total = 0L;
            long now = System.currentTimeMillis();
            for (File f : all) {
                String name = f.getName();
                if (name.endsWith(".tmp")) {
                    if (now - f.lastModified() > 10L * 60L * 1000L) f.delete();
                    continue;
                }
                if (!name.endsWith(".txt")) continue;
                files.add(f);
                total += f.length();
            }
            if (files.size() <= MAX_FILES && total <= MAX_BYTES) return;
            File[] arr = files.toArray(new File[0]);
            Arrays.sort(arr, new Comparator<File>() {
                @Override public int compare(File a, File b) {
                    long la = a.lastModified(), lb = b.lastModified();
                    return la < lb ? -1 : (la > lb ? 1 : 0);
                }
            });
            int count = arr.length;
            long bytes = total;
            int idx = 0;
            long targetBytes = (MAX_BYTES * 9L) / 10L;
            int targetCount = (MAX_FILES * 98) / 100;
            while (idx < arr.length && (count > targetCount || bytes > targetBytes)) {
                File victim = arr[idx++];
                long len = victim.length();
                if (victim.delete()) { count--; bytes -= len; }
            }
        } catch (Throwable ignored) {}
    }

    public static long sizeBytes() {
        try {
            File d = dir();
            if (d == null || !d.isDirectory()) return 0L;
            File[] all = d.listFiles();
            if (all == null) return 0L;
            long s = 0L;
            for (File f : all) { if (f.getName().endsWith(".txt")) s += f.length(); }
            return s;
        } catch (Throwable ignored) { return 0L; }
    }

    public static void clearAllAsync() {
        synchronized (NEG) { NEG.clear(); }
        IO.execute(new Runnable() {
            @Override public void run() {
                try {
                    File d = dir();
                    if (d == null || !d.isDirectory()) return;
                    File[] all = d.listFiles();
                    if (all != null) { for (File f : all) { if (f.isFile()) f.delete(); } }
                } catch (Throwable ignored) {}
            }
        });
    }

    public static boolean isNeg(String rawKey) {
        if (rawKey == null) return false;
        String key = normalizeKey(rawKey);
        synchronized (NEG) {
            Long t = NEG.get(key);
            if (t == null) return false;
            if (System.currentTimeMillis() - t.longValue() > NEG_TTL) { NEG.remove(key); return false; }
            return true;
        }
    }

    public static void markNeg(String rawKey) {
        if (rawKey == null) return;
        synchronized (NEG) {
            NEG.put(normalizeKey(rawKey), System.currentTimeMillis());
            while (NEG.size() > NEG_MAX) {
                Iterator<Map.Entry<String, Long>> it = NEG.entrySet().iterator();
                if (it.hasNext()) { it.next(); it.remove(); } else break;
            }
        }
    }

    public static void clearNeg(String rawKey) {
        if (rawKey == null) return;
        synchronized (NEG) { NEG.remove(normalizeKey(rawKey)); }
    }
}
