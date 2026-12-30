package aurabuyfix;

import android.app.ActivityManager;
import android.content.Context;
import android.os.PowerManager;
import java.lang.reflect.Method;
import java.util.List;

/**
 * A10: adaptive background power & memory sensing.
 * Drives dynamic-cover pause (MotionGuard.alphaFactor -> 0) and gyroscope parallax gating (sn6).
 */
public final class PowerGuard {
    private static volatile long sLastCheckMs = 0L;
    private static volatile boolean sForeground = true;
    private static volatile boolean sInteractive = true;
    private static volatile boolean sLastDynCoverState = true;

    private PowerGuard() {}

    public static boolean enabled() {
        try { return HubEnv.prefBool("bg_power_adapt_enabled", true); } catch (Throwable t) { return true; }
    }

    private static void refreshIfNeeded() {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - sLastCheckMs < 400L) return;
        sLastCheckMs = now;
        boolean fg = true;
        boolean inter = true;
        try {
            Context ctx = HubEnv.appContext();
            if (ctx != null) {
                PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
                if (pm != null) inter = pm.isInteractive();
                ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
                if (am != null) {
                    List<ActivityManager.RunningAppProcessInfo> list = am.getRunningAppProcesses();
                    if (list != null) {
                        int myPid = android.os.Process.myPid();
                        for (ActivityManager.RunningAppProcessInfo info : list) {
                            if (info.pid == myPid) {
                                int imp = info.importance;
                                fg = (imp <= ActivityManager.RunningAppProcessInfo.IMPORTANCE_VISIBLE);
                                break;
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        sForeground = fg;
        sInteractive = inter;
    }

    public static boolean isBackgroundOrLocked() {
        refreshIfNeeded();
        return !sForeground || !sInteractive;
    }

    /** Used inside MotionGuard.alphaFactor: false when dynamic cover video should pause. */
    public static boolean allowDynamicCover() {
        boolean allow = !(enabled() && isBackgroundOrLocked());
        if (allow != sLastDynCoverState) {
            sLastDynCoverState = allow;
            try {
                Method m = Class.forName("aurabuyfix.MotionGuard").getDeclaredMethod("bumpState");
                m.setAccessible(true);
                m.invoke(null);
            } catch (Throwable ignored) {}
        }
        return allow;
    }

    /** Used inside sn6.onSensorChanged: false when gyroscope sampling should be skipped. */
    public static boolean allowGyroscope() {
        return !(enabled() && isBackgroundOrLocked());
    }
}
