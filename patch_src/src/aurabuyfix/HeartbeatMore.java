package aurabuyfix;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/** Heartbeat page infinite-load trigger (append mode only when triggered here). */
public final class HeartbeatMore {
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static volatile long sLastTriggerAt = 0L;
    private static volatile boolean sAppendNext = false;
    private static Object sIm2;
    private static int sLastSeenSize = -1;
    private static int sNoGrowthCount = 0;

    private static final Runnable RUN = new Runnable() {
        @Override
        public void run() {
            Object cur;
            synchronized (HeartbeatMore.class) {
                cur = sIm2;
            }
            if (cur != null) trigger(cur);
        }
    };

    private HeartbeatMore() {
    }

    public static void onBottom(Object im2, Object composer) {
        if (im2 == null) return;
        try {
            synchronized (HeartbeatMore.class) {
                sIm2 = im2;
            }
            HANDLER.removeCallbacks(RUN);
            HANDLER.postDelayed(RUN, 300L);
        } catch (Throwable ignored) {
        }
    }

    public static synchronized boolean consumeAppend() {
        boolean v = sAppendNext;
        sAppendNext = false;
        return v;
    }

    public static synchronized void onListReplaced() {
        sNoGrowthCount = 0;
        sLastSeenSize = -1;
        sLastTriggerAt = SystemClock.uptimeMillis();
    }

    private static void trigger(Object im2) {
        try {
            long now = SystemClock.uptimeMillis();
            synchronized (HeartbeatMore.class) {
                if (now - sLastTriggerAt < 1600L) return;
            }
            Field aF = im2.getClass().getField("a");
            Field bF = im2.getClass().getField("b");
            Field cF = im2.getClass().getField("c");
            Field dF = im2.getClass().getField("d");
            Object aState = aF.get(im2);
            Object bState = bF.get(im2);
            Object cState = cF.get(im2);
            Object dState = dF.get(im2);
            if (aState == null || bState == null || dState == null) return;

            Object loading = bState.getClass().getMethod("getValue").invoke(bState);
            if (Boolean.TRUE.equals(loading)) return;

            if (cState != null) {
                Object empty = cState.getClass().getMethod("getValue").invoke(cState);
                if (Boolean.TRUE.equals(empty)) return;
            }

            Object list = aState.getClass().getMethod("getValue").invoke(aState);
            if (!(list instanceof List) || ((List<?>) list).isEmpty()) return;
            int sz = ((List<?>) list).size();

            synchronized (HeartbeatMore.class) {
                if (sz != sLastSeenSize) {
                    sLastSeenSize = sz;
                    sNoGrowthCount = 0;
                }
                if (sNoGrowthCount >= 4) return;
            }

            Method hM = dState.getClass().getMethod("h");
            Object curObj = hM.invoke(dState);
            if (!(curObj instanceof Integer)) return;
            int cur = ((Integer) curObj).intValue();
            Method iM = dState.getClass().getMethod("i", int.class);
            synchronized (HeartbeatMore.class) {
                sLastTriggerAt = now;
                sNoGrowthCount++;
                sAppendNext = true;
            }
            try {
                iM.invoke(dState, Integer.valueOf(cur + 1));
            } catch (Throwable t) {
                synchronized (HeartbeatMore.class) {
                    sAppendNext = false;
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
