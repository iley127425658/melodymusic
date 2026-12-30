package aurabuyfix;

import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class StreamTrialOpt {
    private static final long TTL = 15L * 60L * 1000L;
    private static final long NEUTRAL_TTL = 60L * 1000L;
    private static final int MAX_VERDICT = 256;

    private static class Verdict {
        final int code; // 1 good, 2 confirmed invalid/trial, 0 neutral
        final long ts;
        Verdict(int c, long t) { code = c; ts = t; }
    }

    private static final ConcurrentHashMap<String, Verdict> VERDICTS = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Boolean> PROBING = new ConcurrentHashMap<>();
    private static ExecutorService sPool;
    private static Method mShortlistOrig;
    private static Method mHeadParse;

    private StreamTrialOpt() {}

    private static synchronized ExecutorService pool() {
        if (sPool == null) {
            sPool = Executors.newFixedThreadPool(2, new java.util.concurrent.ThreadFactory() {
                @Override public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "aura-swap-probe");
                    t.setDaemon(true);
                    return t;
                }
            });
        }
        return sPool;
    }

    public static List shortlist(List raw) {
        List base = callOrig(raw);
        try {
            if (base == null || base.isEmpty()) return base;
            List out = new ArrayList();
            long now = System.currentTimeMillis();
            int kick = 0;
            for (Object item : base) {
                String[] meta = extractUrlAndDur(item);
                String url = meta[0];
                long durMs = parseLong(meta[1]);
                Verdict v = url != null && url.length() > 0 ? VERDICTS.get(url) : null;
                if (v != null) {
                    long ttl = v.code == 0 ? NEUTRAL_TTL : TTL;
                    if (now - v.ts > ttl) { VERDICTS.remove(url); v = null; }
                }
                if (v != null && v.code == 2) continue;
                out.add(item);
                if (v == null && url != null && url.length() > 0 && kick < 4 && PROBING.putIfAbsent(url, Boolean.TRUE) == null) {
                    kick++;
                    final long dFinal = durMs;
                    final String uFinal = url;
                    try {
                        pool().execute(new Runnable() {
                            @Override public void run() {
                                try { probeOne(uFinal, dFinal); } catch (Throwable ignored) {}
                                finally { PROBING.remove(uFinal); }
                            }
                        });
                    } catch (Throwable ignored) { PROBING.remove(url); }
                }
            }
            return out.isEmpty() ? base : out;
        } catch (Throwable ignored) { return base; }
    }

    private static long parseLong(String s) {
        try { return Long.parseLong(s); } catch (Throwable t) { return 0L; }
    }

    private static Method origMethod() {
        if (mShortlistOrig != null) return mShortlistOrig;
        try {
            mShortlistOrig = Class.forName("aurabuyfix.SmartSwapEngine").getDeclaredMethod("shortlistOrig", List.class);
            mShortlistOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        return mShortlistOrig;
    }

    private static List callOrig(List raw) {
        Method m = origMethod();
        try {
            if (m != null) { Object r = m.invoke(null, raw); if (r instanceof List) return (List) r; }
        } catch (Throwable ignored) {}
        return raw != null ? raw : new ArrayList();
    }

    private static String[] extractUrlAndDur(Object item) {
        if (item == null) return new String[]{"", "0"};
        try {
            Field fc = null;
            try { fc = item.getClass().getField("c"); } catch (Throwable ignored) {
                try { fc = item.getClass().getDeclaredField("c"); fc.setAccessible(true); } catch (Throwable t2) {}
            }
            Object nk = fc != null ? fc.get(item) : null;
            if (nk != null) {
                Field fu = null, fd = null;
                try { fu = nk.getClass().getField("h"); } catch (Throwable ignored) {
                    try { fu = nk.getClass().getDeclaredField("h"); fu.setAccessible(true); } catch (Throwable t2) {}
                }
                try { fd = nk.getClass().getField("g"); } catch (Throwable ignored) {
                    try { fd = nk.getClass().getDeclaredField("g"); fd.setAccessible(true); } catch (Throwable t2) {}
                }
                Object uv = fu != null ? fu.get(nk) : null;
                String u = uv instanceof String ? (String) uv : "";
                if (u != null && u.startsWith("http")) {
                    long d = 0L;
                    if (fd != null) { Object dv = fd.get(nk); if (dv instanceof Number) d = ((Number) dv).longValue(); }
                    if (d > 0 && d < 10000L) d *= 1000L;
                    return new String[]{u, String.valueOf(d)};
                }
            }
        } catch (Throwable ignored) {}
        return new String[]{"", "0"};
    }

    private static void probeOne(String urlStr, long expectedDurMs) {
        HttpURLConnection conn = null;
        try {
            URL u = new URL(urlStr);
            conn = (HttpURLConnection) u.openConnection();
            conn.setConnectTimeout(3000);
            conn.setReadTimeout(3000);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Range", "bytes=0-65535");
            int code = conn.getResponseCode();
            if (code == 404 || code == 410) { putVerdict(urlStr, 2); return; }
            if (code != 200 && code != 206) { putVerdict(urlStr, 0); return; }
            String ct = conn.getContentType();
            long totalBytes = -1L;
            String cr = conn.getHeaderField("Content-Range");
            if (cr != null && cr.indexOf('/') > 0) {
                String tail = cr.substring(cr.indexOf('/') + 1).trim();
                if (!"*".equals(tail)) totalBytes = parseLong(tail);
            }
            if (totalBytes <= 0) totalBytes = conn.getContentLengthLong();

            byte[] buf = new byte[65536];
            int read = 0;
            InputStream in = conn.getInputStream();
            try {
                while (read < buf.length) {
                    int n = in.read(buf, read, buf.length - read);
                    if (n < 0) break;
                    read += n;
                }
            } finally { try { in.close(); } catch (Throwable ignored) {} }
            if (read < 128) { putVerdict(urlStr, 0); return; }
            if (ct != null && ct.toLowerCase(Locale.US).startsWith("text/html") && !looksLikeAudio(buf, read)) {
                putVerdict(urlStr, 2); return;
            }

            boolean trial = false;
            int brKbps = parseMp3Bitrate(buf, read);
            if (brKbps <= 0) {
                try {
                    if (mHeadParse == null) {
                        mHeadParse = Class.forName("aurabuyfix.StreamHeadProbe").getMethod("parse", byte[].class, int.class, long.class);
                        mHeadParse.setAccessible(true);
                    }
                    Object s = mHeadParse.invoke(null, buf, read, totalBytes);
                    String[] p = String.valueOf(s).split("\\|");
                    if (p.length > 1) brKbps = Integer.parseInt(p[1].trim());
                } catch (Throwable ignored) {}
            }
            long estDurMs = (totalBytes > 0 && brKbps > 16) ? (totalBytes * 8L) / brKbps : -1L;
            if (expectedDurMs > 90000L) {
                if (estDurMs > 0 && estDurMs < expectedDurMs * 0.5f && (expectedDurMs - estDurMs) > 60000L) trial = true;
                else if (totalBytes > 0 && totalBytes < 700000L && expectedDurMs > 120000L) trial = true;
            }
            putVerdict(urlStr, trial ? 2 : 1);
        } catch (Throwable ignored) {
            putVerdict(urlStr, 0);
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static void putVerdict(String url, int code) {
        if (VERDICTS.size() > MAX_VERDICT) {
            long now = System.currentTimeMillis();
            for (Map.Entry<String, Verdict> e : VERDICTS.entrySet()) {
                if (now - e.getValue().ts > TTL) VERDICTS.remove(e.getKey());
            }
        }
        VERDICTS.put(url, new Verdict(code, System.currentTimeMillis()));
    }

    private static boolean looksLikeAudio(byte[] b, int len) {
        if (len < 4) return false;
        if (b[0] == 'f' && b[1] == 'L' && b[2] == 'a' && b[3] == 'C') return true;
        if (b[0] == 'I' && b[1] == 'D' && b[2] == '3') return true;
        for (int i = 0; i < Math.min(len - 2, 512); i++) {
            if ((b[i] & 0xFF) == 0xFF && (b[i + 1] & 0xE0) == 0xE0) return true;
        }
        return len >= 12 && b[4] == 'f' && b[5] == 't' && b[6] == 'y' && b[7] == 'p';
    }

    private static int parseMp3Bitrate(byte[] b, int len) {
        int[] kbpsV1L3 = {0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 0};
        int[] kbpsV2L3 = {0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160, 0};
        for (int i = 0; i < Math.min(len - 4, 2048); i++) {
            int h1 = b[i] & 0xFF, h2 = b[i + 1] & 0xFF, h3 = b[i + 2] & 0xFF;
            if (h1 == 0xFF && (h2 & 0xE0) == 0xE0) {
                int ver = (h2 >> 3) & 3, layer = (h2 >> 1) & 3, idx = (h3 >> 4) & 0xF;
                if (layer == 1) {
                    if (ver == 3) return kbpsV1L3[idx];
                    if (ver == 2 || ver == 0) return kbpsV2L3[idx];
                }
            }
        }
        return 0;
    }
}
