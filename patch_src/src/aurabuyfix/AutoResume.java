package aurabuyfix;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Auto-resume last playback queue on cold app launch (mod23_23).
 * Waits for PlaybackService to restore the queue, then invokes z22.V(true)
 * on the main thread. Controlled by the "auto_resume_on_start" switch.
 */
public final class AutoResume {
    private static final String QUEUE_PREFS = "aura.playback.queue";
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static volatile boolean sStarted = false;

    private AutoResume() {
    }

    public static void onMainCreate(Context ctx) {
        try {
            ModSwitches.ensureContext(ctx);
            if (sStarted) return;
            if (!ModSwitches.isAutoResume()) return;
            Context c = ctx;
            if (c != null) {
                try {
                    Context app = c.getApplicationContext();
                    if (app != null) c = app;
                } catch (Throwable ignored) {
                }
            }
            if (c == null) return;
            int count = 0;
            try {
                count = c.getSharedPreferences(QUEUE_PREFS, Context.MODE_PRIVATE).getInt("count", 0);
            } catch (Throwable ignored) {
            }
            if (count <= 0) return;
            sStarted = true;
            HANDLER.postDelayed(new Attempt(0), 1000L);
        } catch (Throwable ignored) {
        }
    }

    private static Method findMethod(Class<?> cls, String name, Class<?>... sig) {
        Class<?> cur = cls;
        while (cur != null) {
            try {
                Method m = cur.getDeclaredMethod(name, sig);
                m.setAccessible(true);
                return m;
            } catch (Throwable ignored) {
                cur = cur.getSuperclass();
            }
            if (cur == null) break;
        }
        try {
            return cls.getMethod(name, sig);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Field findField(Class<?> cls, String name) {
        Class<?> cur = cls;
        while (cur != null) {
            try {
                Field f = cur.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (Throwable ignored) {
                cur = cur.getSuperclass();
            }
            if (cur == null) break;
        }
        return null;
    }

    private static final class Attempt implements Runnable {
        private final int tries;

        Attempt(int t) {
            tries = t;
        }

        @Override
        public void run() {
            try {
                if (ModSwitches.isAutoResume()) {
                    Class<?> psCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
                    Field h0F = findField(psCls, "H0");
                    Object svc = h0F != null ? h0F.get(null) : null;
                    if (svc != null) {
                        Field uF = findField(psCls, "u");
                        Field sF = findField(psCls, "S");
                        Object u = uF != null ? uF.get(svc) : null;
                        Object z = sF != null ? sF.get(svc) : null;
                        if (u != null && z != null) {
                            Method p0 = findMethod(u.getClass(), "P0", new Class<?>[0]);
                            int n = 0;
                            if (p0 != null) {
                                Object r = p0.invoke(u, new Object[0]);
                                if (r instanceof Integer) n = ((Integer) r).intValue();
                            }
                            if (n > 0) {
                                Field hF = findField(z.getClass(), "h");
                                Object playing = hF != null ? hF.get(z) : null;
                                if (!Boolean.TRUE.equals(playing)) {
                                    Method v = findMethod(z.getClass(), "V", boolean.class);
                                    if (v != null) {
                                        v.invoke(z, Boolean.TRUE);
                                    }
                                }
                                return;
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
            if (tries < 24) {
                HANDLER.postDelayed(new Attempt(tries + 1), 500L);
            }
        }
    }
}