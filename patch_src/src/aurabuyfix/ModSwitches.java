package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Method;

/**
 * Runtime switches added in mod23_23, persisted in aura.settings.
 * Also owns Compose snapshot states used by the settings rows so toggles
 * update the UI immediately.
 */
public final class ModSwitches {
    private static final String PREFS = "aura.settings";
    private static final String KEY_HIDE_HOME_CARD = "hide_home_user_card";
    private static final String KEY_AUTO_RESUME = "auto_resume_on_start";

    private static volatile Context sCtx;
    private static Object sHideState;
    private static Object sResumeState;

    private ModSwitches() {
    }

    public static void ensureContext(Context ctx) {
        if (sCtx == null && ctx != null) {
            try {
                Context app = ctx.getApplicationContext();
                sCtx = app != null ? app : ctx;
            } catch (Throwable ignored) {
            }
        }
    }

    private static Context ctx() {
        if (sCtx != null) return sCtx;
        try {
            Context c = StartupGuard.context();
            if (c != null) {
                sCtx = c;
                return c;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static SharedPreferences prefs() {
        Context c = ctx();
        if (c == null) return null;
        try {
            return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean readState(Object st, boolean fallback) {
        if (st == null) return fallback;
        try {
            java.lang.reflect.Method g = st.getClass().getMethod("getValue");
            Object v = g.invoke(st);
            if (v instanceof Boolean) return ((Boolean) v).booleanValue();
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    public static boolean isHideHomeCard() {
        SharedPreferences p = prefs();
        boolean fallback = false;
        if (p != null) {
            try {
                fallback = p.getBoolean(KEY_HIDE_HOME_CARD, false);
            } catch (Throwable t) {
                fallback = false;
            }
        }
        return readState(sHideState, fallback);
    }

    public static void setHideHomeCard(boolean v) {
        SharedPreferences p = prefs();
        if (p != null) {
            try {
                p.edit().putBoolean(KEY_HIDE_HOME_CARD, v).apply();
            } catch (Throwable ignored) {
            }
        }
    }

    public static boolean isAutoResume() {
        SharedPreferences p = prefs();
        boolean fallback = true;
        if (p != null) {
            try {
                fallback = p.getBoolean(KEY_AUTO_RESUME, true);
            } catch (Throwable t) {
                fallback = true;
            }
        }
        return readState(sResumeState, fallback);
    }

    public static void setAutoResume(boolean v) {
        SharedPreferences p = prefs();
        if (p != null) {
            try {
                p.edit().putBoolean(KEY_AUTO_RESUME, v).apply();
            } catch (Throwable ignored) {
            }
        }
    }

    private static synchronized void initStates() {
        if (sHideState != null && sResumeState != null) return;
        try {
            Class<?> xl2 = Class.forName("xl2");
            Method z = xl2.getMethod("Z", Object.class);
            if (sHideState == null) {
                sHideState = z.invoke(null, Boolean.valueOf(isHideHomeCard()));
            }
            if (sResumeState == null) {
                sResumeState = z.invoke(null, Boolean.valueOf(isAutoResume()));
            }
        } catch (Throwable ignored) {
        }
    }

    /** Returns a Compose snapshot state (b55) holding the hide-home-card switch. */
    public static Object hideState() {
        initStates();
        return sHideState;
    }

    /** Returns a Compose snapshot state (b55) holding the auto-resume switch. */
    public static Object resumeState() {
        initStates();
        return sResumeState;
    }
}