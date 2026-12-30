package aurabuyfix;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
/* loaded from: D:\melody_final_work\b6_work\hb_anim_w\hb.dex */
public final class HeartbeatMore {
    private static Object sIm2;
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static volatile long sLastTriggerAt = 0;
    private static volatile boolean sAppendNext = false;
    private static int sLastSeenSize = -1;
    private static int sNoGrowthCount = 0;
    private static final Runnable RUN = new Runnable() { // from class: aurabuyfix.HeartbeatMore.1
        @Override // java.lang.Runnable
        public void run() {
            Object obj;
            synchronized (HeartbeatMore.class) {
                obj = HeartbeatMore.sIm2;
            }
            if (obj != null) {
                HeartbeatMore.trigger(obj);
            }
        }
    };

    private HeartbeatMore() {
    }

    public static void onBottom(Object obj, Object obj2) {
        if (obj == null) {
            return;
        }
        try {
            synchronized (HeartbeatMore.class) {
                sIm2 = obj;
            }
            Handler handler = HANDLER;
            Runnable runnable = RUN;
            handler.removeCallbacks(runnable);
            handler.postDelayed(runnable, 300L);
        } catch (Throwable th) {
        }
    }

    public static synchronized boolean consumeAppend() {
        boolean z;
        synchronized (HeartbeatMore.class) {
            z = sAppendNext;
            sAppendNext = false;
        }
        return z;
    }

    public static synchronized void onListReplaced() {
        synchronized (HeartbeatMore.class) {
            sNoGrowthCount = 0;
            sLastSeenSize = -1;
            sLastTriggerAt = SystemClock.uptimeMillis();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void trigger(Object obj) {
        try {
            long uptimeMillis = SystemClock.uptimeMillis();
            synchronized (HeartbeatMore.class) {
                if (uptimeMillis - sLastTriggerAt < 1600) {
                    return;
                }
                Field field = obj.getClass().getField("a");
                Field field2 = obj.getClass().getField("b");
                Field field3 = obj.getClass().getField("c");
                Field field4 = obj.getClass().getField("d");
                Object obj2 = field.get(obj);
                Object obj3 = field2.get(obj);
                Object obj4 = field3.get(obj);
                Object obj5 = field4.get(obj);
                if (obj2 == null || obj3 == null || obj5 == null || Boolean.TRUE.equals(obj3.getClass().getMethod("getValue", new Class[0]).invoke(obj3, new Object[0]))) {
                    return;
                }
                if (obj4 == null || !Boolean.TRUE.equals(obj4.getClass().getMethod("getValue", new Class[0]).invoke(obj4, new Object[0]))) {
                    Object invoke = obj2.getClass().getMethod("getValue", new Class[0]).invoke(obj2, new Object[0]);
                    if ((invoke instanceof List) && !((List) invoke).isEmpty()) {
                        int size = ((List) invoke).size();
                        synchronized (HeartbeatMore.class) {
                            if (size != sLastSeenSize) {
                                sLastSeenSize = size;
                                sNoGrowthCount = 0;
                            }
                            if (sNoGrowthCount >= 4) {
                                return;
                            }
                            Object invoke2 = obj5.getClass().getMethod("h", new Class[0]).invoke(obj5, new Object[0]);
                            if (invoke2 instanceof Integer) {
                                int intValue = ((Integer) invoke2).intValue();
                                Method method = obj5.getClass().getMethod("i", Integer.TYPE);
                                synchronized (HeartbeatMore.class) {
                                    sLastTriggerAt = uptimeMillis;
                                    sNoGrowthCount++;
                                    sAppendNext = true;
                                }
                                method.invoke(obj5, Integer.valueOf(intValue + 1));
                            }
                        }
                    }
                }
            }
        } catch (Throwable th) {
        }
    }
}
