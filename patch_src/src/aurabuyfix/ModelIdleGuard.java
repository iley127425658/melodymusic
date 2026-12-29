package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

public final class ModelIdleGuard {
    private static final long IDLE_LIMIT_MS = 60_000L;
    private static final AtomicBoolean sStarted = new AtomicBoolean(false);
    private static volatile long sLastBusyMs = System.currentTimeMillis();
    private static volatile long sLastReleaseMs = 0L;
    private static volatile long sLastReloadReqMs = 0L;

    private static Class sCls = null;
    private static Field fEngine = null, fModel = null, fLoading = null, fTarget = null, fLoadFailed = null, fCloseM = null;
    private static Method mPreload = null;
    private static Method mClose = null;

    private ModelIdleGuard() {}

    public static void ensureStarted() {
        if (!sStarted.compareAndSet(false, true)) return;
        try {
            sCls = Class.forName("aurabuyfix.MssSingBridge");
            fEngine = fld("sEngine");
            fModel = fld("sModel");
            fLoading = fld("sLoading");
            fTarget = fld("sTargetEnabled");
            fLoadFailed = fld("sLoadFailed");
            fCloseM = fld("sCloseM");
            mPreload = sCls.getMethod("preloadModelAsync");
            ScheduledExecutorService ex = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() {
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "MssIdleGuard");
                    t.setDaemon(true);
                    t.setPriority(Thread.MIN_PRIORITY);
                    return t;
                }
            });
            ex.scheduleWithFixedDelay(new Runnable() {
                public void run() {
                    try { checkNow(); } catch (Throwable ignored) {}
                }
            }, 10L, 5L, TimeUnit.SECONDS);
        } catch (Throwable ignored) {}
    }

    private static Field fld(String name) {
        try {
            Field f = sCls.getDeclaredField(name);
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            return null;
        }
    }

    public static void checkNow() {
        if (sCls == null || fEngine == null || fLoading == null || fTarget == null) return;
        try {
            boolean loading = fLoading.getBoolean(null);
            boolean target = fTarget.getBoolean(null);
            Object eng = fEngine.get(null);
            long now = System.currentTimeMillis();

            if (loading || target) {
                sLastBusyMs = now;
                if (target) onTargetChanged(true);
                return;
            }
            if (eng == null) {
                sLastBusyMs = now;
                return;
            }

            // Target disabled and model loaded: check idle duration
            if (now - sLastBusyMs >= IDLE_LIMIT_MS) {
                releaseEngineLocked(now);
            }
        } catch (Throwable ignored) {}
    }

    private static void releaseEngineLocked(long now) {
        Object oldEng = null;
        synchronized (sCls) {
            try {
                boolean loading = fLoading.getBoolean(null);
                boolean target = fTarget.getBoolean(null);
                oldEng = fEngine.get(null);
                if (oldEng == null || loading || target) return;
                fEngine.set(null, null);
                if (fModel != null) fModel.set(null, null);
                if (fLoadFailed != null) fLoadFailed.setBoolean(null, false);
            } catch (Throwable t) {
                return;
            }
        }
        // Close native engine outside class lock
        try {
            boolean closed = false;
            if (fCloseM != null) {
                Object mv = fCloseM.get(null);
                if (mv instanceof Method) {
                    try {
                        ((Method) mv).invoke(oldEng);
                        closed = true;
                    } catch (Throwable ignored) {}
                }
            }
            if (!closed) {
                if (mClose == null) mClose = oldEng.getClass().getMethod("close");
                mClose.invoke(oldEng);
            }
        } catch (Throwable ignored) {}
        sLastReleaseMs = now;
        sLastBusyMs = now;
    }

    // Called by a hook on MssSingBridge.tryLoadModel / target enabled paths for immediate reload
    public static void onTargetChanged(boolean target) {
        try {
            if (target) {
                sLastBusyMs = System.currentTimeMillis();
                if (sCls != null && fEngine != null && fLoading != null) {
                    Object eng = fEngine.get(null);
                    boolean loading = fLoading.getBoolean(null);
                    long now = System.currentTimeMillis();
                    if (eng == null && !loading && now - sLastReloadReqMs > 6000L && mPreload != null) {
                        sLastReloadReqMs = now;
                        mPreload.invoke(null);
                    }
                }
            }
        } catch (Throwable ignored) {}
    }
}
