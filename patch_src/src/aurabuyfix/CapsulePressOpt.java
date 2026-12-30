package aurabuyfix;

import android.view.View;

/** Unified press animation for CapsulePress and NativeGlassView. */
public final class CapsulePressOpt {
    private CapsulePressOpt() {}

    public static void state(Object viewObj, boolean down) {
        if (viewObj instanceof View) apply((View) viewObj, down, false);
    }

    public static void nativeGlass(View view, boolean down) {
        if (view != null) apply(view, down, true);
    }

    private static void apply(View v, boolean down, boolean glass) {
        try {
            v.animate().cancel();
            int lv = MotionFx.effectiveLevel();
            if (lv == 2) {
                v.setScaleX(1f); v.setScaleY(1f); v.setAlpha(1f);
                return;
            }
            if (lv == 1) {
                float a = down ? 0.86f : 1.0f;
                v.animate().alpha(a).setDuration(120).setInterpolator(MotionFx.EASE_STANDARD).start();
                return;
            }
            if (down) {
                float s = glass ? 0.96f : 0.96f;
                v.animate().scaleX(s).scaleY(s).alpha(0.95f).setDuration(110).setInterpolator(MotionFx.EASE_STANDARD).start();
            } else {
                v.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(160).setInterpolator(MotionFx.SPRING_SOFT).start();
            }
        } catch (Throwable ignored) {}
    }
}
