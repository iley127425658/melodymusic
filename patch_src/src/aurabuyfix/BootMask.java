package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Cold-start letter-ring transition mask.
 *
 * Mounted at the end of MainActivity.onCreate (after setContent) so the mask is part of the
 * very first frame drawn by the app - the old MotionFx.onActivityResumed hook added the mask
 * only after the home page had already been drawn once, which flashed the home page first.
 *
 * - Shown on every cold start: first MainActivity create of a process only, so rotations,
 *   recreations and warm resumes from background never show it again.
 * - Entrance: letters fade in along the ring (stagger 24ms, 120ms each) and the complete ring
 *   is held until MIN_HOLD_MS (400ms) counted from the first drawn frame.
 * - Exit: starts once the hold has elapsed (first frame is by definition already drawn),
 *   fades the whole mask out in 240ms while scaling 1.0 -> 1.03; hard cap MAX_WAIT_MS (700ms)
 *   from mount forces the exit if something delays the first frame.
 * - Letters are laid out by real glyph widths with equal arc gaps (was equal angles).
 */
public final class BootMask {
    private static final AtomicBoolean sShown = new AtomicBoolean(false);

    private static final long MIN_HOLD_MS = 400L;
    private static final long EXIT_MS = 240L;
    private static final long MAX_WAIT_MS = 700L;
    private static final long LITE_FADE_MS = 120L;
    private static final float EXIT_SCALE = 1.03f;
    private static final long STAGGER_MS = 24L;
    private static final long LETTER_FADE_MS = 120L;

    private BootMask() {}

    /** Called once at the end of MainActivity.onCreate, right after setContent. */
    public static void onMainCreate(Activity act) {
        if (act == null) return;
        final int bg;
        try {
            bg = UiScale.pageBg(act);
        } catch (Throwable t) {
            return;
        }
        // Sync the window/decor background to the page color so system splash -> mask -> page agree.
        try {
            act.getWindow().setBackgroundDrawable(new ColorDrawable(bg));
        } catch (Throwable ignored) {}
        try {
            act.getWindow().getDecorView().setBackgroundColor(bg);
        } catch (Throwable ignored) {}
        if (!sShown.compareAndSet(false, true)) return;
        if (MotionFx.isOff()) return;
        try {
            final boolean lite = MotionFx.isLite();
            final ViewGroup decor = (ViewGroup) act.getWindow().getDecorView();
            final MaskView mv = new MaskView(act, lite, bg);
            mv.setFocusable(false);
            decor.addView(mv, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            decor.bringChildToFront(mv);
            mv.start(SystemClock.uptimeMillis());
        } catch (Throwable ignored) {}
    }

    private static final class MaskView extends View implements Runnable {
        private final Paint bgPaint = new Paint();
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final boolean lite;
        private final String word = "MelodyMusic";
        private final Handler handler = new Handler(Looper.getMainLooper());

        private long firstDrawMs = 0L;
        private long exitStartMs = 0L;
        private boolean finished = false;
        private float[] widths;
        private float[] angleDeg;

        private final Runnable exitRunnable = new Runnable() {
            @Override public void run() { beginExit(); }
        };

        private final Runnable finishRunnable = new Runnable() {
            @Override public void run() { finish(); }
        };

        MaskView(Context ctx, boolean lite, int bg) {
            super(ctx);
            this.lite = lite;
            bgPaint.setColor(bg);
            boolean lightBg = (Color.red(bg) * 299 + Color.green(bg) * 587 + Color.blue(bg) * 114) > 128000;
            textPaint.setColor(lightBg ? 0xFF1D1D1F : 0xFFF5F5F7);
            textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setTextSize(UiScale.textPx(ctx, 20f));
        }

        @Override public boolean onTouchEvent(MotionEvent event) {
            return true; // swallow touches while the mask covers the page
        }

        void start(long mountMs) {
            postOnAnimation(this); // frame ticker; entrance is anchored on the first draw
            handler.postDelayed(new Runnable() {
                @Override public void run() { beginExit(); }
            }, MAX_WAIT_MS);
        }

        @Override public void run() {
            if (finished) return;
            invalidate();
            postOnAnimation(this);
        }

        private void beginExit() {
            if (finished || exitStartMs != 0L) return;
            exitStartMs = SystemClock.uptimeMillis();
            handler.postDelayed(finishRunnable, lite ? LITE_FADE_MS : EXIT_MS);
            invalidate();
        }

        private void finish() {
            if (finished) return;
            finished = true;
            handler.removeCallbacksAndMessages(null);
            try {
                ViewGroup parent = (ViewGroup) getParent();
                if (parent != null) parent.removeView(this);
            } catch (Throwable ignored) {}
        }

        @Override protected void onDetachedFromWindow() {
            finished = true;
            handler.removeCallbacksAndMessages(null);
            super.onDetachedFromWindow();
        }

        /** Equal arc gaps: letter 0 stays at the top (-90deg), the rest follow by real glyph widths. */
        private void buildLayout(float radius) {
            final int n = word.length();
            widths = new float[n];
            angleDeg = new float[n];
            float sum = 0f;
            for (int i = 0; i < n; i++) {
                widths[i] = textPaint.measureText(word, i, i + 1);
                sum += widths[i];
            }
            float circumference = (float) (2.0 * Math.PI * radius);
            float gap = (circumference - sum) / n;
            if (gap < 0f) gap = 0f;
            float arc = 0f;
            for (int i = 0; i < n; i++) {
                if (i > 0) arc += widths[i - 1] * 0.5f + gap + widths[i] * 0.5f;
                angleDeg[i] = -90f + (float) Math.toDegrees(arc / radius);
            }
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            final int w = getWidth();
            final int h = getHeight();
            if (w <= 0 || h <= 0) return;
            final long now = SystemClock.uptimeMillis();
            if (firstDrawMs == 0L) {
                firstDrawMs = now; // first frame the mask is actually on screen
                if (exitStartMs == 0L) handler.postDelayed(exitRunnable, MIN_HOLD_MS);
            }
            final long exitDur = lite ? LITE_FADE_MS : EXIT_MS;
            float out = 1f;
            float scale = 1f;
            if (exitStartMs != 0L) {
                float p = (now - exitStartMs) / (float) exitDur;
                if (p < 0f) p = 0f;
                if (p > 1f) p = 1f;
                float e = p * p * (3f - 2f * p); // smoothstep fade
                out = 1f - e;
                if (!lite) scale = 1f + (EXIT_SCALE - 1f) * e;
            }
            if (out <= 0.004f) return;

            final int save = canvas.save();
            if (scale != 1f) canvas.scale(scale, scale, w * 0.5f, h * 0.5f);

            bgPaint.setAlpha(Math.round(255f * out));
            canvas.drawRect(0f, 0f, (float) w, (float) h, bgPaint);

            final float cx = w * 0.5f;
            final float cy = h * 0.46f;
            final float radius = Math.min(w, h) * 0.105f;
            if (widths == null) buildLayout(radius);
            final long enterElapsed = now - firstDrawMs;
            for (int i = 0; i < word.length(); i++) {
                float letterA;
                if (lite) {
                    letterA = 1f;
                } else {
                    float v = (enterElapsed - i * STAGGER_MS) / (float) LETTER_FADE_MS;
                    if (v < 0f) v = 0f;
                    if (v > 1f) v = 1f;
                    letterA = v * v * (3f - 2f * v);
                }
                float a = letterA * out;
                if (a <= 0.004f) continue;
                double rad = Math.toRadians(angleDeg[i]);
                float x = cx + (float) Math.cos(rad) * radius;
                float y = cy + (float) Math.sin(rad) * radius;
                canvas.save();
                canvas.translate(x, y);
                canvas.rotate(angleDeg[i] + 90f);
                textPaint.setAlpha(Math.round(255f * a));
                canvas.drawText(word, i, i + 1, 0f, 0f, textPaint);
                canvas.restore();
            }
            canvas.restoreToCount(save);
        }
    }
}