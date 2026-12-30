package aurabuyfix;

import android.app.Activity;
import android.graphics.drawable.ColorDrawable;
import android.view.Window;

/** Color transition for theme/night-mode switch and theme color change (300ms / 120ms / direct). */
public final class ThemeFade {
    private static int sLastWindowBg = 0;
    private static boolean sInitBg = false;

    private ThemeFade() {}

    public static void hookTheme(Object themeObj) {
        try {
            Activity act = MotionFx.topActivity();
            if (act == null) return;
            int bg = UiScale.pageBg(act);
            if (!sInitBg) {
                sLastWindowBg = bg;
                sInitBg = true;
                return;
            }
            if (bg != sLastWindowBg) {
                int old = sLastWindowBg;
                sLastWindowBg = bg;
                runCrossfade(act, old, bg, MotionFx.dur(250));
            }
        } catch (Throwable ignored) {}
    }

    public static void onNightModeChange(Activity act) {
        try {
            if (act == null || act.isFinishing()) return;
            int bg = UiScale.pageBg(act);
            if (!sInitBg) {
                sLastWindowBg = bg;
                sInitBg = true;
                return;
            }
            if (bg != sLastWindowBg) {
                int old = sLastWindowBg;
                sLastWindowBg = bg;
                runCrossfade(act, old, bg, MotionFx.dur(300));
            }
        } catch (Throwable ignored) {}
    }

    private static void runCrossfade(final Activity act, final int from, final int to, long dur) {
        try {
            final Window w = act.getWindow();
            if (w == null) return;
            if (dur <= 0) {
                w.setBackgroundDrawable(new ColorDrawable(to));
                return;
            }
            final ColorDrawable cd = new ColorDrawable(from);
            w.setBackgroundDrawable(cd);
            android.animation.ValueAnimator a = android.animation.ValueAnimator.ofFloat(0f, 1f);
            a.setDuration(dur);
            a.setInterpolator(MotionFx.EASE_STANDARD);
            a.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(android.animation.ValueAnimator animation) {
                    float f = ((Float) animation.getAnimatedValue()).floatValue();
                    cd.setColor(UiScale.lerpColor(from, to, f));
                }
            });
            a.start();
        } catch (Throwable ignored) {}
    }
}
