package aurabuyfix;

import java.lang.reflect.Method;

/** Behavior mapping for seamless expansion, dim smoothing and Tab transition specs. */
public final class MotionSeamless {
    private static Method mAllowPushOrig;
    private static Method mExpandOrig;
    private static Method mDimOrig;
    private static Method mFavOrig;
    private static Method mFavFallback;
    private static boolean inited = false;

    private MotionSeamless() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            mAllowPushOrig = Class.forName("aurabuyfix.SeamlessPlus").getDeclaredMethod("allowPushOrig", String.class, boolean.class, boolean.class, boolean.class);
            mAllowPushOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            mExpandOrig = Class.forName("aurabuyfix.SeamlessPlus").getDeclaredMethod("expandScopeOrig", String.class, boolean.class);
            mExpandOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            mDimOrig = Class.forName("aurabuyfix.VisualFixes").getDeclaredMethod("seamlessDimOrig", float.class, float.class);
            mDimOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            Class<?> f = Class.forName("aurabuyfix.FavTabMotion");
            mFavOrig = f.getDeclaredMethod("favTabTransitionSpecOrig");
            mFavOrig.setAccessible(true);
            mFavFallback = f.getDeclaredMethod("nativeFallback");
            mFavFallback.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    public static boolean allowPush(String route, boolean origEnabled, boolean b2, boolean b3) {
        init();
        try {
            if (MotionFx.effectiveLevel() >= 1) {
                // Lite falls back to host normal short transition (SeamlessPlus handles normal path); Off direct switch.
                return false;
            }
            if (mAllowPushOrig != null) {
                return ((Boolean) mAllowPushOrig.invoke(null, route, origEnabled, b2, b3)).booleanValue();
            }
        } catch (Throwable ignored) {}
        return origEnabled && !MotionFx.isOff();
    }

    public static boolean expandScope(String route, boolean origFlag) {
        init();
        try {
            if (MotionFx.effectiveLevel() >= 1) return false;
            if (mExpandOrig != null) return ((Boolean) mExpandOrig.invoke(null, route, origFlag)).booleanValue();
        } catch (Throwable ignored) {}
        return origFlag && !MotionFx.isOff();
    }

    public static float seamlessDim(float p0, float p1) {
        init();
        if (MotionFx.effectiveLevel() >= 1) {
            return clamp01(p1) * clamp01(p0);
        }
        try {
            if (mDimOrig != null) return ((Float) mDimOrig.invoke(null, p0, p1)).floatValue();
        } catch (Throwable ignored) {}
        return clamp01(p1) * clamp01(p0);
    }

    public static Object favTabSpec() {
        init();
        try {
            if (MotionFx.isFull() || mFavFallback == null) {
                if (mFavOrig != null) return mFavOrig.invoke(null);
            } else {
                return mFavFallback.invoke(null);
            }
        } catch (Throwable ignored) {}
        try { if (mFavOrig != null) return mFavOrig.invoke(null); } catch (Throwable ignored) {}
        return null;
    }
}
