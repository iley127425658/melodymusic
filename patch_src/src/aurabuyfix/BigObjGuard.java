package aurabuyfix;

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
