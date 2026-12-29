package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

import java.lang.reflect.Method;

/** Toggle state for vocal/instrumental separation. */
public final class AuraToggles {
    private static final String TAG = "AuraToggles";
    private static final String PREFS = "aura_feature_toggles";
    private static final String K_SING = "aura_sing_separation";
    private static volatile boolean sInited = false;
    private static volatile boolean sSingVal = true;
    private static volatile Object sSingState = null;
    private static volatile Method mMk = null;
    private static volatile Method mGet = null;
    private static volatile Method mSet = null;

    private AuraToggles() {}

    private static Context ctx() {
        try { return HubEnv.appContext(); } catch (Throwable t) { return null; }
    }

    private static SharedPreferences prefs() {
        try {
            Context c = ctx();
            return c == null ? null : c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        } catch (Throwable t) { return null; }
    }

    private static void ensureInit() {
        if (sInited) return;
        synchronized (AuraToggles.class) {
            if (sInited) return;
            SharedPreferences p = prefs();
            sSingVal = p != null ? p.getBoolean(K_SING, true) : true;
            sInited = true;
        }
    }

    private static synchronized Object ensureState() {
        if (sSingState != null) return sSingState;
        ensureInit();
        try {
            Class<?> c = Class.forName("xl2");
            if (mMk == null) mMk = c.getMethod("Z", Object.class);
            Object st = mMk.invoke(null, Boolean.valueOf(sSingVal));
            sSingState = st;
            return st;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean readSing() {
        Object st = ensureState();
        if (st != null) {
            try {
                if (mGet == null) mGet = st.getClass().getMethod("getValue");
                Object v = mGet.invoke(st);
                if (v instanceof Boolean) return ((Boolean) v).booleanValue();
            } catch (Throwable ignored) {}
        }
        ensureInit();
        return sSingVal;
    }

    private static void writeSing(boolean v) {
        sSingVal = v;
        Object st = ensureState();
        if (st != null) {
            try {
                if (mSet == null) mSet = st.getClass().getMethod("setValue", Object.class);
                mSet.invoke(st, Boolean.valueOf(v));
            } catch (Throwable ignored) {}
        }
    }

    public static boolean isSingEnabled() {
        try { return readSing(); } catch (Throwable t) { return true; }
    }

    public static boolean isSingEnabledFast() {
        try {
            ensureInit();
            return sSingVal;
        } catch (Throwable t) { return true; }
    }

    public static void onToggle(int which, Object obj, Object composer) {
        try {
            ensureInit();
            boolean cur = readSing();
            boolean next;
            if (obj instanceof Boolean) next = ((Boolean) obj).booleanValue();
            else next = !cur;
            SharedPreferences p = prefs();
            if (p != null) p.edit().putBoolean(K_SING, next).commit();
            writeSing(next);
            try {
                Class.forName("aurabuyfix.MssSingBridge").getMethod("onMasterToggle", boolean.class).invoke(null, Boolean.valueOf(next));
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            Log.w(TAG, "onToggle err: " + t);
        }
    }
}
