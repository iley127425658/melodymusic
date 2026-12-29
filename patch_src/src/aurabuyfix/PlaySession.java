package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Playback session progress persistence and manual-pause vs background-reclaim aware auto resume. */
public final class PlaySession {
    private static volatile boolean sStarted = false;
    private static volatile boolean sInternalResume = false;
    private static Handler sHandler;
    private static long sLastPosMs = -1L;
    private static long sLastPosWall = 0L;
    private static Context sApp;

    private PlaySession() {}

    private static SharedPreferences sp(Context c) {
        Context ctx = c != null ? c : sApp;
        return ctx == null ? null : ctx.getSharedPreferences("aura.playback.queue", Context.MODE_PRIVATE);
    }

    private static Object getY12() {
        try {
            Class<?> ps = Class.forName("btm.m.auraplayer.playback.PlaybackService");
            Field hf = ps.getDeclaredField("H0"); hf.setAccessible(true);
            Object svc = hf.get(null);
            if (svc == null) return null;
            Field uf = svc.getClass().getDeclaredField("u"); uf.setAccessible(true);
            return uf.get(svc);
        } catch (Throwable t) { return null; }
    }

    private static Object getZ22(Object y12) {
        try {
            Field f = y12.getClass().getDeclaredField("S");
            f.setAccessible(true);
            Object r = f.get(y12);
            if (r != null) return r;
        } catch (Throwable ignored) {}
        return null;
    }

    public static void notePlayCommand(boolean play) {
        try {
            if (sInternalResume) return;
            SharedPreferences p = sp(null);
            if (p == null) return;
            SharedPreferences.Editor ed = p.edit();
            ed.putBoolean("ps_paused_by_user", !play);
            if (!play) {
                long pos = readPosMs();
                if (pos >= 0) ed.putLong("ps_pos_ms", pos);
            }
            ed.putLong("ps_cmd_wall", System.currentTimeMillis()).apply();
        } catch (Throwable ignored) {}
    }

    private static long readPosMs() {
        try {
            Object y12 = getY12();
            if (y12 == null) return -1L;
            Object r = y12.getClass().getMethod("K0").invoke(y12);
            return r instanceof Long ? ((Long) r).longValue() : -1L;
        } catch (Throwable t) { return -1L; }
    }

    private static int queueCount() {
        try {
            Object y12 = getY12();
            if (y12 == null) return 0;
            Object r = y12.getClass().getMethod("P0").invoke(y12);
            return r instanceof Integer ? ((Integer) r).intValue() : 0;
        } catch (Throwable t) { return 0; }
    }

    private static void tickSavePosition() {
        try {
            SharedPreferences p = sp(null);
            if (p == null) return;
            int n = queueCount();
            if (n <= 0) return;
            long pos = readPosMs();
            Object y12 = getY12();
            Object curIdxObj = y12.getClass().getMethod("n0").invoke(y12);
            int idx = curIdxObj instanceof Integer ? ((Integer) curIdxObj).intValue() : 0;
            SharedPreferences.Editor ed = p.edit();
            if (pos >= 0) ed.putLong("ps_pos_ms", pos);
            ed.putInt("ps_index", idx).putInt("count", n).putLong("ps_save_wall", System.currentTimeMillis());
            ed.apply();
        } catch (Throwable ignored) {}
    }

    public static void start(final Context ctx) {
        try {
            if (ctx != null) sApp = ctx.getApplicationContext();
            LoginHealth.startSampling();
            if (sStarted) return;
            sStarted = true;
            sHandler = new Handler(Looper.getMainLooper());
            sHandler.postDelayed(new Runnable() {
                @Override public void run() {
                    tickSavePosition();
                    if (sHandler != null) sHandler.postDelayed(this, 4000L);
                }
            }, 4000L);
        } catch (Throwable ignored) {}
    }

    private static boolean autoResumeEnabled() {
        try {
            Method m = Class.forName("aurabuyfix.ModSwitches").getMethod("isAutoResume");
            Object r = m.invoke(null);
            return r instanceof Boolean && ((Boolean) r).booleanValue();
        } catch (Throwable t) {
            try { return HubEnv.prefBool("auto_resume_on_start", false); } catch (Throwable e) { return false; }
        }
    }

    public static void onColdStart(final Context ctx) {
        start(ctx);
        final SharedPreferences p = sp(ctx);
        if (p == null) return;
        final long savedPos = p.getLong("ps_pos_ms", 0L);
        final int savedIdx = p.getInt("ps_index", 0);
        final boolean pausedByUser = p.getBoolean("ps_paused_by_user", false);
        final boolean shouldPlay = autoResumeEnabled() && !pausedByUser;

        if (!shouldPlay && savedPos <= 0L) return;

        // Poll until queue is restored (up to ~5s), then optionally seek position and resume.
        sHandler.postDelayed(new Runnable() {
            private int attempt = 0;
            @Override public void run() {
                attempt++;
                try {
                    int n = queueCount();
                    if (n > 0) {
                        Object y12 = getY12();
                        Object curIdxObj = y12.getClass().getMethod("n0").invoke(y12);
                        int curIdx = curIdxObj instanceof Integer ? ((Integer) curIdxObj).intValue() : 0;
                        int targetIdx = (savedIdx >= 0 && savedIdx < n) ? savedIdx : curIdx;
                        Object durObj = y12.getClass().getMethod("getDuration").invoke(y12);
                        long dur = durObj instanceof Long ? ((Long) durObj).longValue() : 0L;
                        if (savedPos > 1000L && (dur <= 0L || savedPos < dur - 1500L)) {
                            try {
                                y12.getClass().getMethod("q", int.class, long.class)
                                        .invoke(y12, Integer.valueOf(targetIdx), Long.valueOf(savedPos));
                            } catch (Throwable ignored) {}
                        }
                        if (shouldPlay) {
                            sInternalResume = true;
                            try {
                                Object z22 = getZ22(y12);
                                if (z22 != null) z22.getClass().getMethod("V", boolean.class).invoke(z22, Boolean.TRUE);
                            } finally { sInternalResume = false; }
                            p.edit().putBoolean("ps_paused_by_user", false).apply();
                        }
                        return;
                    }
                } catch (Throwable ignored) {}
                if (attempt < 10 && sHandler != null) sHandler.postDelayed(this, 500L);
            }
        }, 500L);
    }
}
