package aurabuyfix;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Window;
import java.lang.reflect.Method;

/** Track-change background main-color crossfade (300ms / 120ms / direct) on window background. */
public final class AuraBgFade {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static ValueAnimator sAnim;
    private static ColorDrawable sDrawable;
    private static int sCurrentColor = 0;
    private static boolean sHasColor = false;
    private static long sLastRun = 0L;
    private static Method mSharedGet;
    private static Method mPeekReal;

    private AuraBgFade() {}

    public static void onTrackChange(final String artworkUrl) {
        MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    long now = System.currentTimeMillis();
                    if (now - sLastRun < 120L) return;
                    sLastRun = now;
                    Activity act = MotionFx.topActivity();
                    if (act == null || act.isFinishing()) return;
                    int to = resolveColor(artworkUrl);
                    crossfadeWindowBg(act, to, MotionFx.dur(300), true);
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void crossfadeWindowBg(final Activity act, final int toColor, long durationMs, boolean trackPrev) {
        try {
            final Window w = act.getWindow();
            if (w == null) return;
            if (sAnim != null) { sAnim.cancel(); sAnim = null; }
            int from = (trackPrev && sHasColor) ? sCurrentColor : toColor;
            sCurrentColor = toColor;
            sHasColor = true;
            if (durationMs <= 0 || from == toColor) {
                w.setBackgroundDrawable(new ColorDrawable(toColor));
                return;
            }
            if (sDrawable == null) sDrawable = new ColorDrawable(from);
            sDrawable.setColor(from);
            w.setBackgroundDrawable(sDrawable);
            sAnim = ValueAnimator.ofFloat(0f, 1f);
            sAnim.setDuration(durationMs);
            sAnim.setInterpolator(MotionFx.EASE_STANDARD);
            sAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    float f = ((Float) animation.getAnimatedValue()).floatValue();
                    if (sDrawable != null) sDrawable.setColor(UiScale.lerpColor(from, toColor, f));
                }
            });
            sAnim.start();
        } catch (Throwable ignored) {}
    }

    private static int resolveColor(String artworkUrl) {
        int fallback = 0x00000000;
        try {
            ContextHolder ch = null;
            Activity act = MotionFx.topActivity();
            if (act != null) fallback = UiScale.pageBg(act);
            else fallback = 0xFF121212;
        } catch (Throwable ignored) { fallback = 0xFF121212; }
        Bitmap bmp = null;
        try {
            if (mSharedGet == null) {
                mSharedGet = Class.forName("aurabuyfix.SharedArtCache").getMethod("getNativeBitmap", String.class);
            }
            if (artworkUrl != null && artworkUrl.length() > 0) {
                Object o = mSharedGet.invoke(null, artworkUrl);
                if (o instanceof Bitmap) bmp = (Bitmap) o;
            }
        } catch (Throwable ignored) {}
        if (bmp == null) {
            try {
                if (mPeekReal == null) {
                    mPeekReal = Class.forName("aurabuyfix.CoverOverlay").getMethod("peekReal", String.class);
                }
                if (artworkUrl != null && artworkUrl.length() > 0) {
                    Object o = mPeekReal.invoke(null, artworkUrl);
                    if (o instanceof Bitmap) bmp = (Bitmap) o;
                }
            } catch (Throwable ignored) {}
        }
        if (bmp == null || bmp.isRecycled()) return fallback;
        try {
            int w = bmp.getWidth(), h = bmp.getHeight();
            if (w <= 0 || h <= 0) return fallback;
            long rs = 0, gs = 0, bs = 0;
            int n = 0;
            for (int iy = 1; iy <= 6; iy++) {
                for (int ix = 1; ix <= 6; ix++) {
                    int px = bmp.getPixel(Math.min(w - 1, (int) (w * ix / 7f)), Math.min(h - 1, (int) (h * iy / 7f)));
                    rs += Color.red(px); gs += Color.green(px); bs += Color.blue(px);
                    n++;
                }
            }
            if (n == 0) return fallback;
            int r = (int) (rs / n), g = (int) (gs / n), b = (int) (bs / n);
            // Deepen toward dark ambient tone so player text contrast is not harmed
            return Color.rgb((int) (r * 0.32f), (int) (g * 0.32f), (int) (b * 0.32f));
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    private static final class ContextHolder {}
}
