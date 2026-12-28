package aurabuyfix;

import android.view.View;

/**
 * Press feedback for the vocal/separation capsule.
 * Adds smooth press-scale + alpha feedback and native haptic tick on press.
 */
public final class CapsulePress {
    private CapsulePress() {}

    public static void state(Object viewObj, boolean pressed) {
        try {
            if (!(viewObj instanceof View)) return;
            View v = (View) viewObj;
            try {
                v.setPressed(pressed);
            } catch (Throwable ignored) {}
            try {
                v.animate().cancel();
            } catch (Throwable ignored) {}
            if (pressed) {
                try {
                    HapticFx.tickView(v);
                } catch (Throwable ignored) {}
                try {
                    v.animate().scaleX(0.93f).scaleY(0.93f).alpha(0.88f).setDuration(110L).start();
                } catch (Throwable ignored) {
                    try { v.setScaleX(0.93f); v.setScaleY(0.93f); v.setAlpha(0.88f); } catch (Throwable ignored2) {}
                }
            } else {
                try {
                    v.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(150L).start();
                } catch (Throwable ignored) {
                    try { v.setScaleX(1.0f); v.setScaleY(1.0f); v.setAlpha(1.0f); } catch (Throwable ignored2) {}
                }
            }
        } catch (Throwable ignored) {}
    }
}
