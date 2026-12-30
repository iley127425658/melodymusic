# -*- coding: utf-8 -*-
import io
from pathlib import Path
D = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix")
PATCH = Path(r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo\patch_src\src\aurabuyfix")

s_mem = (PATCH / "MemGuard.java").read_text(encoding="utf-8")
old_m = '''    private static List<LruCache> collectCaches() {
        List<LruCache> out = new ArrayList<LruCache>();
        String[] classNames = new String[] {
            "aurabuyfix.CoverOverlay"
        };'''
assert old_m in s_mem, "MemGuard anchor2 missing"
s_mem = s_mem.replace(old_m, '''    public static String[] cacheHolderClasses() {
        return new String[] {
            "aurabuyfix.CoverOverlay", "aurabuyfix.SharedArtCache", "aurabuyfix.ThumbMemOpt"
        };
    }

    private static List<LruCache> collectCaches() {
        List<LruCache> out = new ArrayList<LruCache>();
        String[] classNames = cacheHolderClasses();''')
# Call BigObjGuard.onLowMemory inside trimCaches after cache loop? safer in onTrimMemory receiver: find trimCaches( calls
s_mem = s_mem.replace("    private static void trimCaches(int divisor) {", "    private static void trimCaches(int divisor) {\n        try { aurabuyfix.BigObjGuard.onLowMemory(); } catch (Throwable t) {}", 1)
with (D / "MemGuard.java").open("w", encoding="utf-8", newline="\n") as f:
    f.write(s_mem)

# Write LyricDiskCache with fixed NEG eviction
import textwrap
files = {}

files["VisibilityGate.java"] = r'''package aurabuyfix;

import android.app.Activity;
import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.view.View;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

public final class VisibilityGate {
    private static volatile boolean sScreenOn = true;
    private static volatile int sStartedActivities = 1;
    private static volatile boolean sAppFg = true;
    private static Application sApp;
    private static boolean sInited = false;
    private static final Rect sRect = new Rect();
    private static final List<WeakReference<Runnable>> sListeners = new ArrayList<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Method mPowerGuardBg;

    private VisibilityGate() {}

    public static void init(Application app) {
        if (app == null) return;
        sApp = app.getApplicationContext();
        if (sInited) return;
        sInited = true;
        try {
            IntentFilter f = new IntentFilter();
            f.addAction(Intent.ACTION_SCREEN_OFF);
            f.addAction(Intent.ACTION_SCREEN_ON);
            f.addAction(Intent.ACTION_USER_PRESENT);
            app.registerReceiver(new BroadcastReceiver() {
                @Override public void onReceive(Context context, Intent intent) {
                    String a = intent != null ? intent.getAction() : null;
                    if (Intent.ACTION_SCREEN_OFF.equals(a)) sScreenOn = false;
                    else if (Intent.ACTION_SCREEN_ON.equals(a) || Intent.ACTION_USER_PRESENT.equals(a)) sScreenOn = true;
                    notifyListeners();
                }
            }, f);
        } catch (Throwable ignored) {}
        try {
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) {}
                @Override public void onActivityStarted(Activity activity) {
                    sStartedActivities++;
                    sAppFg = true;
                    notifyListeners();
                }
                @Override public void onActivityResumed(Activity activity) {
                    sAppFg = true;
                    sScreenOn = true;
                    notifyListeners();
                }
                @Override public void onActivityPaused(Activity activity) {}
                @Override public void onActivityStopped(Activity activity) {
                    sStartedActivities--;
                    if (sStartedActivities <= 0) { sStartedActivities = 0; sAppFg = false; }
                    notifyListeners();
                }
                @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) {}
                @Override public void onActivityDestroyed(Activity activity) {}
            });
        } catch (Throwable ignored) {}
        try {
            Class<?> pg = Class.forName("aurabuyfix.PowerGuard");
            mPowerGuardBg = pg.getMethod("isBackgroundOrLocked");
            mPowerGuardBg.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static boolean allowAmbientMotion() {
        try {
            if (!sScreenOn) return false;
            if (!sAppFg && sStartedActivities <= 0) return false;
            Context ctx = sApp;
            if (ctx != null) {
                PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
                if (pm != null && !pm.isInteractive()) return false;
            }
            if (mPowerGuardBg != null) {
                Object r = mPowerGuardBg.invoke(null);
                if (r instanceof Boolean && ((Boolean) r).booleanValue()) return false;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static boolean allowForAmbientView(View v) {
        return allowAmbientMotion();
    }

    public static boolean isViewVisible(View v) {
        if (!allowAmbientMotion() || v == null) return false;
        try {
            if (!v.isAttachedToWindow() || !v.isShown() || v.getWindowVisibility() != View.VISIBLE) return false;
            if (v.getAlpha() <= 0.05f) return false;
            synchronized (sRect) {
                return v.getGlobalVisibleRect(sRect) && sRect.width() > 0 && sRect.height() > 0;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static void addListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) { sListeners.add(new WeakReference<>(r)); }
    }

    public static void removeListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) {
            for (int i = sListeners.size() - 1; i >= 0; i--) {
                Runnable x = sListeners.get(i).get();
                if (x == null || x == r) sListeners.remove(i);
            }
        }
    }

    private static void notifyListeners() {
        MAIN.post(new Runnable() {
            @Override public void run() {
                List<Runnable> run = new ArrayList<>();
                synchronized (sListeners) {
                    for (int i = sListeners.size() - 1; i >= 0; i--) {
                        Runnable r = sListeners.get(i).get();
                        if (r == null) sListeners.remove(i);
                        else run.add(r);
                    }
                }
                for (Runnable r : run) {
                    try { r.run(); } catch (Throwable ignored) {}
                }
            }
        });
    }
}
'''

files["LyricDiskCache.java"] = r'''package aurabuyfix;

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
'''

files["LyricHttpCache.java"] = r'''package aurabuyfix;

import java.util.LinkedHashMap;
import java.util.Map;

public class LyricHttpCache {
    private static final int MAX_ENTRIES = 64;
    private static final long TTL_MS = 10L * 60L * 1000L;
    private static final Map<String, Object[]> CACHE = new LinkedHashMap<String, Object[]>(64, 0.75f, true) {
        @Override protected boolean removeEldestEntry(Map.Entry<String, Object[]> eldest) {
            return size() > MAX_ENTRIES;
        }
    };

    public static String get(String url) {
        if (url == null || url.length() == 0) return null;
        long now = System.currentTimeMillis();
        synchronized (CACHE) {
            Object[] e = CACHE.get(url);
            if (e != null) {
                long t = ((Long) e[0]).longValue();
                String body = (String) e[1];
                if (body != null && now - t < TTL_MS) return body;
                CACHE.remove(url);
            }
        }
        String disk = LyricDiskCache.get(url);
        if (disk != null && LyricDiskCache.isCacheable(disk)) {
            synchronized (CACHE) { CACHE.put(url, new Object[]{Long.valueOf(now), disk}); }
            LyricDiskCache.clearNeg(url);
            return disk;
        }
        return null;
    }

    public static void put(String url, String body) {
        if (url == null || url.length() == 0) return;
        if (!LyricDiskCache.isCacheable(body)) return;
        synchronized (CACHE) { CACHE.put(url, new Object[]{Long.valueOf(System.currentTimeMillis()), body}); }
        LyricDiskCache.clearNeg(url);
        LyricDiskCache.putAsync(url, body);
    }

    public static void clearAll() {
        synchronized (CACHE) { CACHE.clear(); }
        LyricDiskCache.clearAllAsync();
    }
}
'''

files["LyricFetchOpt.java"] = r'''package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class LyricFetchOpt {
    private static Method mARaw;
    private static Field fBodyA;
    private static Field fCodeB;
    private static boolean inited = false;
    private static Object sNegResult;
    private static boolean sNegInit = false;

    private LyricFetchOpt() {}

    private static void init(Object ci7Obj) {
        if (inited && mARaw != null) return;
        try {
            mARaw = ci7Obj.getClass().getDeclaredMethod("aRaw", String.class);
            mARaw.setAccessible(true);
            inited = true;
        } catch (Throwable ignored) {}
        try {
            Class<?> is2 = Class.forName("is2");
            fBodyA = is2.getField("a");
            try { fCodeB = is2.getField("b"); } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    private static Object negResult() {
        if (!sNegInit) {
            sNegInit = true;
            try { sNegResult = Class.forName("ei7").getField("c").get(null); } catch (Throwable ignored) {}
            if (sNegResult == null) {
                try { sNegResult = Class.forName("is2").getConstructor(String.class, int.class).newInstance("", 0); } catch (Throwable ignored) {}
            }
        }
        return sNegResult;
    }

    public static Object fetch(Object ci7Obj, String url) {
        init(ci7Obj);
        if (ci7Obj == null || url == null) return callRaw(ci7Obj, url);
        boolean memHit = false;
        try { memHit = LyricHttpCache.get(url) != null; } catch (Throwable ignored) {}
        if (!memHit && LyricDiskCache.isNeg(url)) {
            Object neg = negResult();
            if (neg != null) return neg;
        }
        Object res = callRaw(ci7Obj, url);
        if (fBodyA == null && res != null) {
            try { fBodyA = res.getClass().getField("a"); } catch (Throwable ignored) {}
        }
        try {
            String body = null;
            int code = 200;
            if (res != null && fBodyA != null) {
                Object o = fBodyA.get(res);
                body = o instanceof String ? (String) o : null;
                if (fCodeB == null) {
                    try { fCodeB = res.getClass().getField("b"); } catch (Throwable ignored) {}
                }
                if (fCodeB != null) code = fCodeB.getInt(res);
            }
            boolean ok = body != null && body.length() >= 24 && LyricDiskCache.isCacheable(body)
                    && (code == 0 || (code >= 200 && code < 400));
            if (ok) LyricDiskCache.clearNeg(url);
            else LyricDiskCache.markNeg(url);
        } catch (Throwable ignored) {}
        return res;
    }

    private static Object callRaw(Object ci7Obj, String url) {
        try { if (mARaw != null && ci7Obj != null) return mARaw.invoke(ci7Obj, url); } catch (Throwable ignored) {}
        try {
            if (ci7Obj != null) {
                Method m = ci7Obj.getClass().getDeclaredMethod("aRaw", String.class);
                m.setAccessible(true);
                return m.invoke(ci7Obj, url);
            }
        } catch (Throwable ignored) {}
        return negResult();
    }
}
'''

files["LyricCacheRow.java"] = r'''package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.format.Formatter;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class LyricCacheRow {
    private LyricCacheRow() {}

    public static String summary() {
        try {
            Context ctx = MotionFx.appContext();
            long sz = LyricDiskCache.sizeBytes();
            if (ctx != null) return Formatter.formatFileSize(ctx, sz) + " · 点击单独清除";
            return (sz / 1024) + " KB";
        } catch (Throwable ignored) { return "0 KB"; }
    }

    public static void render(Object composer) {
        if (composer == null) return;
        NativeRow.row(composer, 0x5b7d2001, "歌词缓存", summary(), new Runnable() {
            @Override public void run() { try { confirmClear(); } catch (Throwable ignored) {} }
        });
    }

    private static void confirmClear() {
        Activity act = MotionFx.topActivity();
        if (act == null || act.isFinishing()) return;
        final Context ctx = act;
        final Dialog[] holder = new Dialog[1];
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = UiScale.dp(ctx, 20);
        box.setPadding(pad, UiScale.dp(ctx, 4), pad, UiScale.dp(ctx, 12));

        TextView tv = new TextView(ctx);
        tv.setText("当前占用 " + summary() + "\n将同时清空磁盘缓存与内存歌词缓存，不影响歌曲与下载文件。");
        tv.setTextColor(UiScale.isDark(ctx) ? 0xFF98989D : 0xFF6E6E73);
        UiScale.setText(tv, 14f);
        box.addView(tv);

        Button btn = NativeUi.pillBtn(ctx, "清除歌词缓存");
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.topMargin = UiScale.dp(ctx, 20);
        box.addView(btn, blp);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    v.performHapticFeedback(1);
                    LyricHttpCache.clearAll();
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        @Override public void run() {
                            try { android.widget.Toast.makeText(ctx, "歌词缓存已清除", android.widget.Toast.LENGTH_SHORT).show(); } catch (Throwable ignored) {}
                            try { if (holder[0] != null) holder[0].dismiss(); } catch (Throwable ignored) {}
                        }
                    }, 80L);
                } catch (Throwable ignored) {}
            }
        });

        Object d = NativeUi.showLightDialog(ctx, "歌词缓存", box, true, null);
        if (d instanceof Dialog) holder[0] = (Dialog) d;
    }
}
'''

files["PageReqCache.java"] = r'''package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

public final class PageReqCache {
    private static final long POS_TTL = 3L * 60L * 1000L;
    private static final long NEG_TTL = 30L * 1000L;
    private static final int MAX_ENTRIES = 64;

    private static class Entry {
        final org.json.JSONObject json;
        final long time;
        final boolean neg;
        Entry(org.json.JSONObject o, long t, boolean n) { json = o; time = t; neg = n; }
    }

    private static final LinkedHashMap<String, Entry> CACHE = new LinkedHashMap<String, Entry>(32, 0.75f, true);
    private static final ConcurrentHashMap<String, FutureTask<org.json.JSONObject>> INFLIGHT = new ConcurrentHashMap<>();
    private static Method mTOrig;
    private static String sLastFingerprint = "";
    private static long sFpCheckedAt = 0L;

    private PageReqCache() {}

    private static Method origMethod() {
        if (mTOrig != null) return mTOrig;
        try {
            mTOrig = Class.forName("hq4").getDeclaredMethod("TOrig", String.class, Map.class, boolean.class);
            mTOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        return mTOrig;
    }

    private static boolean cacheableEndpoint(String ep) {
        if (ep == null || ep.length() == 0) return false;
        String e = ep.toLowerCase(Locale.US);
        if (e.contains("lyric") || e.contains("user/playlist") || e.contains("likelist") || e.contains("collect")) return false;
        return e.startsWith("recommend/") || e.startsWith("personalized/") || e.startsWith("banner")
                || e.startsWith("homepage/") || e.contains("personal_fm") || e.startsWith("toplist/");
    }

    private static String sortedParams(Map<?, ?> params) {
        if (params == null || params.isEmpty()) return "";
        try {
            Map<String, Object> m = new TreeMap<>();
            for (Map.Entry<?, ?> en : params.entrySet()) m.put(String.valueOf(en.getKey()), en.getValue());
            return m.toString();
        } catch (Throwable ignored) { return String.valueOf(params); }
    }

    private static String fingerprint() {
        long now = System.currentTimeMillis();
        if (now - sFpCheckedAt < 2000L && !sLastFingerprint.isEmpty()) return sLastFingerprint;
        sFpCheckedAt = now;
        StringBuilder sb = new StringBuilder();
        try {
            Context ctx = MotionFx.appContext();
            if (ctx != null) {
                SharedPreferences sp = ctx.getSharedPreferences("aura.settings", 0);
                for (Map.Entry<String, ?> e : sp.getAll().entrySet()) {
                    String k = e.getKey().toLowerCase(Locale.US);
                    if (k.contains("cookie") || k.contains("token") || k.contains("uin") || k.contains("uid")
                            || k.contains("account") || k.contains("login") || k.equals("cloudsource")) {
                        sb.append(e.getKey()).append('=').append(String.valueOf(e.getValue())).append(';');
                    }
                }
            }
        } catch (Throwable ignored) {}
        String raw = sb.toString();
        String fp;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] b = md.digest(raw.getBytes("UTF-8"));
            StringBuilder h = new StringBuilder(16);
            for (int i = 0; i < 8; i++) h.append(String.format(Locale.US, "%02x", b[i] & 0xff));
            fp = h.toString();
        } catch (Throwable t) { fp = String.valueOf(raw.hashCode()); }
        if (!sLastFingerprint.isEmpty() && !sLastFingerprint.equals(fp)) clearAll();
        sLastFingerprint = fp;
        return fp;
    }

    private static boolean isFailure(org.json.JSONObject j) {
        if (j == null || j.length() == 0) return true;
        try {
            if (j.has("code")) {
                int c = j.optInt("code", 200);
                if (c == 0 || (c >= 200 && c < 300)) return false;
                return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static org.json.JSONObject copyOf(org.json.JSONObject j) {
        if (j == null) return null;
        try { return new org.json.JSONObject(j.toString()); } catch (Throwable t) { return j; }
    }

    public static org.json.JSONObject getHq4(final Object repo, final String ep, final Map params, final boolean flag) {
        Method m = origMethod();
        if (!cacheableEndpoint(ep)) return callOrig(m, repo, ep, params, flag);

        String fp = fingerprint();
        String key = ep + "|" + flag + "|" + sortedParams(params) + "|" + fp;
        long now = System.currentTimeMillis();

        synchronized (CACHE) {
            Entry e = CACHE.get(key);
            if (e != null) {
                long ttl = e.neg ? NEG_TTL : POS_TTL;
                if (now - e.time < ttl) return copyOf(e.json);
                CACHE.remove(key);
            }
        }

        FutureTask<org.json.JSONObject> task = new FutureTask<>(new Callable<org.json.JSONObject>() {
            @Override public org.json.JSONObject call() {
                return callOrig(origMethod(), repo, ep, params, flag);
            }
        });
        FutureTask<org.json.JSONObject> existing = INFLIGHT.putIfAbsent(key, task);
        boolean creator = existing == null;
        FutureTask<org.json.JSONObject> use = creator ? task : existing;
        if (creator) task.run();

        org.json.JSONObject result = null;
        try { result = use.get(25L, TimeUnit.SECONDS); } catch (Throwable ignored) { result = new org.json.JSONObject(); }
        finally { if (creator) INFLIGHT.remove(key, task); }

        synchronized (CACHE) {
            while (CACHE.size() >= MAX_ENTRIES) {
                String eldest = CACHE.keySet().iterator().next();
                CACHE.remove(eldest);
            }
            CACHE.put(key, new Entry(copyOf(result), System.currentTimeMillis(), isFailure(result)));
        }
        return result;
    }

    private static org.json.JSONObject callOrig(Method m, Object repo, String ep, Map params, boolean flag) {
        if (m == null || repo == null) return new org.json.JSONObject();
        try {
            Object r = m.invoke(repo, ep, params, flag);
            return r instanceof org.json.JSONObject ? (org.json.JSONObject) r : new org.json.JSONObject();
        } catch (Throwable t) {
            return new org.json.JSONObject();
        }
    }

    public static void onManualRefresh() { synchronized (CACHE) { CACHE.clear(); } }
    public static void clearAll() { synchronized (CACHE) { CACHE.clear(); } INFLIGHT.clear(); }
}
'''

files["StreamTrialOpt.java"] = r'''package aurabuyfix;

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
'''

files["ThumbMemOpt.java"] = r'''package aurabuyfix;

import android.graphics.Bitmap;
import android.util.LruCache;

public final class ThumbMemOpt {
    public static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(computeMaxKb()) {
        @Override protected int sizeOf(String key, Bitmap value) {
            if (value == null || value.isRecycled()) return 0;
            int bytes;
            try { bytes = value.getAllocationByteCount(); } catch (Throwable t) { bytes = value.getWidth() * value.getHeight() * 4; }
            return Math.max(1, (bytes + 1023) / 1024);
        }
    };

    private ThumbMemOpt() {}

    private static int computeMaxKb() {
        long heap = Runtime.getRuntime().maxMemory();
        long lim = Math.min(heap / 8L, 64L * 1024L * 1024L);
        if (lim < 8L * 1024L * 1024L) lim = 8L * 1024L * 1024L;
        return (int) (lim / 1024L);
    }

    public static void putThumb(String key, Bitmap bmp, int maxEdgePx) {
        if (key == null || bmp == null || bmp.isRecycled()) return;
        CACHE.put(key, downsample(bmp, maxEdgePx > 0 ? maxEdgePx : 512));
    }

    public static Bitmap getThumb(String key) {
        Bitmap b = CACHE.get(key);
        return (b != null && !b.isRecycled()) ? b : null;
    }

    public static Bitmap downsample(Bitmap src, int maxEdge) {
        if (src == null || src.isRecycled()) return src;
        int w = src.getWidth(), h = src.getHeight(), m = Math.max(w, h);
        if (m <= maxEdge) return src;
        float scale = maxEdge / (float) m;
        int nw = Math.max(1, Math.round(w * scale)), nh = Math.max(1, Math.round(h * scale));
        try { return Bitmap.createScaledBitmap(src, nw, nh, true); } catch (Throwable t) { return src; }
    }

    public static void clear() { try { CACHE.evictAll(); } catch (Throwable ignored) {} }
}
'''

files["BigObjGuard.java"] = r'''package aurabuyfix;

import android.util.LruCache;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

public final class BigObjGuard {
    private static final int MAX_BYTE_POOL_ITEMS = 12;
    private static final long MAX_BYTE_POOL_BYTES = 12L * 1024L * 1024L;
    private static final int MAX_FLOAT_POOL_ITEMS = 16;
    private static final long MAX_FLOAT_POOL_BYTES = 6L * 1024L * 1024L;

    private static final List<byte[]> BYTE_POOL = new ArrayList<>();
    private static long sByteBytes = 0L;
    private static final List<float[]> FLOAT_POOL = new ArrayList<>();
    private static long sFloatBytes = 0L;

    private static volatile long sLastUse = System.currentTimeMillis();
    private static boolean sInited = false;
    private static Method mModelIdleCheck;

    private BigObjGuard() {}

    public static synchronized void init() {
        if (sInited) return;
        sInited = true;
        try {
            ScheduledExecutorService ex = Executors.newSingleThreadScheduledExecutor(new java.util.concurrent.ThreadFactory() {
                @Override public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "aura-bigobj-guard");
                    t.setDaemon(true);
                    return t;
                }
            });
            ex.scheduleWithFixedDelay(new Runnable() {
                @Override public void run() { try { idleTick(); } catch (Throwable ignored) {} }
            }, 20L, 15L, TimeUnit.SECONDS);
        } catch (Throwable ignored) {}
        try {
            mModelIdleCheck = Class.forName("aurabuyfix.ModelIdleGuard").getDeclaredMethod("checkNow");
            mModelIdleCheck.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static byte[] obtainBytes(int size) {
        touch();
        synchronized (BYTE_POOL) {
            for (int i = BYTE_POOL.size() - 1; i >= 0; i--) {
                byte[] b = BYTE_POOL.get(i);
                if (b.length >= size) { BYTE_POOL.remove(i); sByteBytes -= b.length; return b; }
            }
        }
        return new byte[size];
    }

    public static void recycleBytes(byte[] b) {
        if (b == null || b.length < 16384 || b.length > 4 * 1024 * 1024) return;
        touch();
        synchronized (BYTE_POOL) {
            if (BYTE_POOL.size() >= MAX_BYTE_POOL_ITEMS || sByteBytes + b.length > MAX_BYTE_POOL_BYTES) return;
            BYTE_POOL.add(b); sByteBytes += b.length;
        }
    }

    public static float[] obtainFloats(int size) {
        touch();
        synchronized (FLOAT_POOL) {
            for (int i = FLOAT_POOL.size() - 1; i >= 0; i--) {
                float[] b = FLOAT_POOL.get(i);
                if (b.length >= size) { FLOAT_POOL.remove(i); sFloatBytes -= b.length * 4L; return b; }
            }
        }
        return new float[size];
    }

    public static void recycleFloats(float[] b) {
        if (b == null || b.length < 1024 || b.length > 2 * 1024 * 1024) return;
        touch();
        synchronized (FLOAT_POOL) {
            if (FLOAT_POOL.size() >= MAX_FLOAT_POOL_ITEMS || sFloatBytes + b.length * 4L > MAX_FLOAT_POOL_BYTES) return;
            FLOAT_POOL.add(b); sFloatBytes += b.length * 4L;
        }
    }

    private static void touch() { sLastUse = System.currentTimeMillis(); }

    public static void onLowMemory() {
        touch();
        synchronized (BYTE_POOL) { BYTE_POOL.clear(); sByteBytes = 0L; }
        synchronized (FLOAT_POOL) { FLOAT_POOL.clear(); sFloatBytes = 0L; }
        try { if (mModelIdleCheck != null) mModelIdleCheck.invoke(null); } catch (Throwable ignored) {}
    }

    private static void idleTick() {
        long now = System.currentTimeMillis();
        try { if (mModelIdleCheck != null) mModelIdleCheck.invoke(null); } catch (Throwable ignored) {}
        if (now - sLastUse > 60L * 1000L) {
            synchronized (BYTE_POOL) { BYTE_POOL.clear(); sByteBytes = 0L; }
            synchronized (FLOAT_POOL) { FLOAT_POOL.clear(); sFloatBytes = 0L; }
            sLastUse = now;
        }
    }
}
'''

files["LazyInit.java"] = r'''package aurabuyfix;

import android.app.Application;
import android.os.Handler;
import android.os.Looper;
import android.view.Choreographer;

public final class LazyInit {
    private static boolean sDone = false;
    private LazyInit() {}

    public static void schedule(final Application app) {
        if (app == null || sDone) return;
        sDone = true;
        try {
            Choreographer.getInstance().postFrameCallback(new Choreographer.FrameCallback() {
                @Override public void doFrame(long frameTimeNanos) {
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        @Override public void run() {
                            try { MemGuard.ensureInit(); } catch (Throwable ignored) {}
                            try { LyricDiskCache.enforceLimitsAsync(); } catch (Throwable ignored) {}
                        }
                    }, 1200L);
                }
            });
        } catch (Throwable ignored) {}
    }
}
'''

files["B7Init.java"] = r'''package aurabuyfix;

import android.app.Application;

public final class B7Init {
    private B7Init() {}

    public static void onAppCreate(Application app) {
        if (app == null) return;
        try { MotionFx.init(app); } catch (Throwable ignored) {}
        try { VisibilityGate.init(app); } catch (Throwable ignored) {}
        try { BigObjGuard.init(); } catch (Throwable ignored) {}
        try { LazyInit.schedule(app); } catch (Throwable ignored) {}
    }
}
'''

files["QueueSnap.java"] = r'''package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class QueueSnap {
    private static Object sSnap = null;
    private static Field fCt, fAnchorWall;
    private static Method mCurrentOrig;
    private static Field fPos, fDur, fPlay, fId, fMid, fKey, fIdx, fCnt, fTitle;
    private static boolean sInited = false;

    private QueueSnap() {}

    private static void init() {
        if (sInited) return;
        try {
            Class<?> pp = Class.forName("aurabuyfix.PlaybackProbe");
            fCt = pp.getDeclaredField("cachedTrack"); fCt.setAccessible(true);
            fAnchorWall = pp.getDeclaredField("posAnchorWallMs"); fAnchorWall.setAccessible(true);
            mCurrentOrig = pp.getMethod("currentOriginal"); mCurrentOrig.setAccessible(true);
            Class<?> tc = Class.forName("aurabuyfix.PlaybackProbe$Track");
            fPos = tc.getField("positionMs"); fDur = tc.getField("durationMs"); fPlay = tc.getField("playing");
            fId = tc.getField("id"); fMid = tc.getField("mid"); fKey = tc.getField("key");
            fIdx = tc.getField("index"); fCnt = tc.getField("count"); fTitle = tc.getField("title");
            sInited = true;
        } catch (Throwable ignored) {}
    }

    public static Object current() {
        try {
            init();
            if (!sInited) return mCurrentOrig != null ? mCurrentOrig.invoke(null) : null;
            Object ct = fCt.get(null);
            if (ct == null) return null;
            if (sSnap != null && !sameTrack(sSnap, ct)) sSnap = null;
            if (sSnap == null) {
                sSnap = mCurrentOrig.invoke(null);
            } else {
                updateSnapshotFields(sSnap, ct);
            }
            return sSnap;
        } catch (Throwable t) {
            try { return mCurrentOrig != null ? mCurrentOrig.invoke(null) : null; } catch (Throwable t2) { return null; }
        }
    }

    private static boolean sameTrack(Object a, Object b) throws Exception {
        return eq(fKey.get(a), fKey.get(b)) && eq(fId.get(a), fId.get(b)) && eq(fMid.get(a), fMid.get(b))
                && fDur.getLong(a) == fDur.getLong(b) && fIdx.getInt(a) == fIdx.getInt(b)
                && fCnt.getInt(a) == fCnt.getInt(b) && eq(fTitle.get(a), fTitle.get(b));
    }

    private static boolean eq(Object a, Object b) { return a == b || (a != null && a.equals(b)); }

    private static void updateSnapshotFields(Object dst, Object src) throws Exception {
        long now = System.currentTimeMillis();
        long pos = fPos.getLong(src);
        boolean playing = fPlay.getBoolean(src);
        long anchorWall = fAnchorWall.getLong(null);
        if (playing && anchorWall > 0L) { long d = now - anchorWall; if (d > 0L && d < 15000L) pos += d; }
        long dur = fDur.getLong(src);
        if (dur > 0L && pos > dur) pos = dur;
        pos = Math.max(0L, pos);
        fPos.setLong(dst, pos); fPlay.setBoolean(dst, playing);
        fIdx.setInt(dst, fIdx.getInt(src)); fCnt.setInt(dst, fCnt.getInt(src)); fDur.setLong(dst, dur);
    }
}
'''

files["SettingsCleanPatch.java"] = r'''package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public final class SettingsCleanPatch {
    private static final Set<String> HIDE_IDS = new HashSet<>(Arrays.asList(
        "seamless_animation_enabled", "seamless_dim_fix", "ab_hub_dim", "seamlessAnimationEnabled"
    ));
    private static Method mApplyOrig, mIndexOrig, mToFn3;
    private static boolean inited = false;

    private SettingsCleanPatch() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            Class<?> sd = Class.forName("aurabuyfix.SettingsDedup");
            mApplyOrig = sd.getDeclaredMethod("applyOrig", Object.class); mApplyOrig.setAccessible(true);
            mIndexOrig = sd.getDeclaredMethod("applyIndexOrig", Object.class); mIndexOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            mToFn3 = Class.forName("xx0").getMethod("q", List.class);
            mToFn3.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static Object apply(Object obj) {
        init();
        Object res = null;
        try { if (mApplyOrig != null) res = mApplyOrig.invoke(null, obj); } catch (Throwable ignored) {}
        return filterResult(res);
    }

    public static Object applyIndex(Object obj) {
        init();
        Object res = null;
        try { if (mIndexOrig != null) res = mIndexOrig.invoke(null, obj); } catch (Throwable ignored) {}
        return filterResult(res);
    }

    private static Object filterResult(Object res) {
        try {
            if (!(res instanceof List)) return res;
            List<?> src = (List<?>) res;
            List<Object> filtered = new ArrayList<>();
            boolean removed = false;
            for (Object item : src) {
                if (item == null || shouldHide(item)) { if (item != null) removed = true; continue; }
                filtered.add(item);
            }
            if (!removed) return res;
            if (mToFn3 != null) {
                Object rebuilt = mToFn3.invoke(null, new ArrayList<>(filtered));
                if (rebuilt != null) return rebuilt;
            }
            return res;
        } catch (Throwable ignored) { return res; }
    }

    private static boolean shouldHide(Object item) {
        try {
            String id = null, title = null;
            for (Field f : item.getClass().getFields()) {
                if (f.getType() != String.class) continue;
                Object v = f.get(item);
                String s = v instanceof String ? (String) v : "";
                if (f.getName().equals("a")) id = s;
                if (f.getName().equals("c")) title = s;
            }
            if (id != null && HIDE_IDS.contains(id)) return true;
            if (title != null) {
                String t = title.trim();
                if (t.equals("一镜展开") || t.equals("一镜压暗平滑过渡") || t.equals("一镜压暗平滑")) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }
}
'''

for name, content in files.items():
    with (D / name).open("w", encoding="utf-8", newline="\n") as f:
        f.write(content)
print("Batch 2 core files written:", len(files))

av_src = Path(r"D:\melody_final_work\b6_work\b6_src\aurabuyfix\AuraViz.java").read_text(encoding="utf-8")
anchor_av = """                long now = System.currentTimeMillis();
                float dt = lastFrameMs == 0L ? 0.016f"""
assert anchor_av in av_src, "AuraViz onDraw anchor missing"
av_new = av_src.replace(anchor_av, """                long now = System.currentTimeMillis();
                if (!VisibilityGate.allowForAmbientView(this)) {
                    lastFrameMs = now;
                    if (isAttachedToWindow() && isOnFast()) postInvalidateDelayed(450L);
                    return;
                }
                float dt = lastFrameMs == 0L ? 0.016f""", 1)
with (D / "AuraViz.java").open("w", encoding="utf-8", newline="\n") as f:
    f.write(av_new)

pr_src = Path(r"D:\melody_final_work\b6_work\b6r2_src\aurabuyfix\PrivateRadioCardView.java").read_text(encoding="utf-8")
anchor_pr = "if (this.radioActive && this.playing && this.attached && isShown() && getWindowVisibility() == 0 && getVisibility() == 0) {"
assert anchor_pr in pr_src, "PRC spin condition missing"
pr_new = pr_src.replace(anchor_pr, "if (this.radioActive && this.playing && this.attached && isShown() && getWindowVisibility() == 0 && getVisibility() == 0 && VisibilityGate.isViewVisible(this)) {", 1)
anchor_else = """            } else if (this.spin != null && this.spinStarted && !this.spinPaused) {
                this.spin.pause();
                this.spinPaused = true;
            }"""
assert anchor_else in pr_new, "PRC pause branch missing"
pr_new = pr_new.replace(anchor_else, """            } else if (this.spin != null && this.spinStarted && !this.spinPaused) {
                this.spin.pause();
                this.spinPaused = true;
            }
            if (this.attached && this.spinPaused) {
                try {
                    removeCallbacks(this.gatePollRunnable);
                    postDelayed(this.gatePollRunnable, 600L);
                } catch (Throwable ignored) {}
            }""", 1)
anchor_field = "    private void syncSpin() {"
gate_field = """    private final Runnable gatePollRunnable = new Runnable() {
        @Override public void run() {
            if (attached) syncSpin();
        }
    };
    private final Runnable gateListenerRunnable = new Runnable() {
        @Override public void run() {
            if (attached) post(new Runnable() {
                @Override public void run() { if (attached) syncSpin(); }
            });
        }
    };

    private void syncSpin() {"""
assert anchor_field in pr_new
pr_new = pr_new.replace(anchor_field, gate_field, 1)
old_att = "    @Override protected void onAttachedToWindow() {\n        super.onAttachedToWindow();\n        this.attached = true;\n        syncSpin();"
assert old_att in pr_new
pr_new = pr_new.replace(old_att, "    @Override protected void onAttachedToWindow() {\n        super.onAttachedToWindow();\n        this.attached = true;\n        try { VisibilityGate.addListener(this.gateListenerRunnable); } catch (Throwable ignored) {}\n        syncSpin();", 1)
old_det = "    @Override protected void onDetachedFromWindow() {\n        this.attached = false;"
assert old_det in pr_new
pr_new = pr_new.replace(old_det, "    @Override protected void onDetachedFromWindow() {\n        this.attached = false;\n        try { VisibilityGate.removeListener(this.gateListenerRunnable); removeCallbacks(this.gatePollRunnable); } catch (Throwable ignored) {}", 1)
with (D / "PrivateRadioCardView.java").open("w", encoding="utf-8", newline="\n") as f:
    f.write(pr_new)
print("AuraViz & PrivateRadioCardView patched OK")
