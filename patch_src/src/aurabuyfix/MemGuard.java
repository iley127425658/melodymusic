package aurabuyfix;

import android.app.ActivityManager;
import android.content.ComponentCallbacks2;
import android.content.Context;
import android.content.res.Configuration;
import android.os.SystemClock;
import android.util.LruCache;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class MemGuard {
    private static volatile boolean sInit = false;
    private static volatile long sLastManualTrimMs = 0L;
    private static ExecutorService sExecutor = null;

    private MemGuard() {}

    public static void ensureInit() {
        if (sInit) return;
        synchronized (MemGuard.class) {
            if (sInit) return;
            try {
                Context app = HubEnv.appContext();
                if (app == null) return;
                Context ac = app.getApplicationContext();
                if (ac != null) app = ac;
                sExecutor = Executors.newSingleThreadExecutor();
                app.registerComponentCallbacks(new ComponentCallbacks2() {
                    public void onTrimMemory(int level) {
                        final boolean heavy = level >= TRIM_MEMORY_COMPLETE;
                        final boolean mid = level >= TRIM_MEMORY_BACKGROUND;
                        final boolean light = level >= TRIM_MEMORY_UI_HIDDEN;
                        if (light || mid || heavy) {
                            submitTrim(heavy ? 0 : (mid ? 4 : 2));
                        }
                        if (mid) {
                            try { ModelIdleGuard.checkNow(); } catch (Throwable ignored) {}
                        }
                    }
                    public void onLowMemory() {
                        submitTrim(0);
                        try { ModelIdleGuard.checkNow(); } catch (Throwable ignored) {}
                    }
                    public void onConfigurationChanged(Configuration newConfig) {}
                });
                sInit = true;
            } catch (Throwable ignored) {}
        }
    }

    private static void submitTrim(final int divisor) {
        try {
            if (sExecutor != null) {
                sExecutor.execute(new Runnable() {
                    public void run() {
                        try { trimCaches(divisor); } catch (Throwable ignored) {}
                    }
                });
            }
        } catch (Throwable ignored) {}
    }

    private static void trimCaches(int divisor) {
        try { aurabuyfix.BigObjGuard.onLowMemory(); } catch (Throwable t) {}
        List<LruCache> caches = collectCaches();
        for (int i = 0; i < caches.size(); i++) {
            try {
                LruCache c = caches.get(i);
                if (c == null) continue;
                if (divisor <= 0) {
                    c.evictAll();
                } else {
                    int target = c.maxSize() / divisor;
                    c.trimToSize(target);
                }
            } catch (Throwable ignored) {}
        }
    }

    @SuppressWarnings("unchecked")
    public static String[] cacheHolderClasses() {
        return new String[] {
            "aurabuyfix.CoverOverlay", "aurabuyfix.SharedArtCache", "aurabuyfix.ThumbMemOpt"
        };
    }

    private static List<LruCache> collectCaches() {
        List<LruCache> out = new ArrayList<LruCache>();
        String[] classNames = cacheHolderClasses();
        for (int i = 0; i < classNames.length; i++) {
            try {
                Class<?> cls = Class.forName(classNames[i]);
                Field[] fs = cls.getDeclaredFields();
                for (int j = 0; j < fs.length; j++) {
                    try {
                        Field f = fs[j];
                        if (LruCache.class.isAssignableFrom(f.getType())) {
                            if (!java.lang.reflect.Modifier.isStatic(f.getModifiers())) continue;
                            f.setAccessible(true);
                            Object o = f.get(null);
                            if (o instanceof LruCache) out.add((LruCache) o);
                        }
                    } catch (Throwable ignored) {}
                }
                // Also methods returning LruCache with 0 params (e.g. access$xxx)
                Method[] ms = cls.getDeclaredMethods();
                for (int j = 0; j < ms.length; j++) {
                    try {
                        Method m = ms[j];
                        if (LruCache.class.isAssignableFrom(m.getReturnType()) && m.getParameterTypes().length == 0
                                && java.lang.reflect.Modifier.isStatic(m.getModifiers())) {
                            m.setAccessible(true);
                            Object o = m.invoke(null);
                            if (o instanceof LruCache) out.add((LruCache) o);
                        }
                    } catch (Throwable ignored) {}
                }
            } catch (Throwable ignored) {}
        }
        return out;
    }

    // Periodic lightweight check from player recomposition (at most every 2 minutes)
    public static void tickMemoryPressure() {
        long now = SystemClock.uptimeMillis();
        if (now - sLastManualTrimMs < 120_000L) return;
        sLastManualTrimMs = now;
        try {
            Context app = HubEnv.appContext();
            if (app == null) return;
            ActivityManager am = (ActivityManager) app.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
                am.getMemoryInfo(mi);
                if (mi.lowMemory || (mi.availMem > 0 && mi.availMem < 512L * 1024L * 1024L)) {
                    submitTrim(2);
                }
            }
        } catch (Throwable ignored) {}
    }
}
