package aurabuyfix;

import java.lang.reflect.Method;

/** List entrance gate: full delegates to original ArtFx; lite/off skip slide and stagger. */
public final class ArtFxOpt {
    private static Method mFull;
    private static boolean inited = false;

    private ArtFxOpt() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            mFull = Class.forName("aurabuyfix.ArtFx").getMethod("staggerRowFull", Object.class, Object.class, Object.class);
            mFull.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static Object staggerRow(Object modifier, Object p1, Object p2) {
        init();
        if (MotionFx.isFull()) {
            try {
                if (mFull != null) return mFull.invoke(null, modifier, p1, p2);
            } catch (Throwable ignored) {}
        }
        return modifier;
    }
}
