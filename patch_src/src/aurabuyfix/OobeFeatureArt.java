package aurabuyfix;

import android.animation.ValueAnimator;
import android.animation.AnimatorListenerAdapter;
import android.animation.Animator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import android.view.animation.LinearInterpolator;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/** Vector looping feature illustrations; runs only for front card when visible & foreground. */
public final class OobeFeatureArt extends View {
    private final int mKind;
    private final int mAccent;
    private final Paint mP = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path mPath = new Path();
    private final RectF mRect = new RectF();
    private ValueAnimator mAnim;
    private boolean mActive = false;
    private long mElapsed = 0L;
    private long mLastTick = 0L;
    private long mActiveSince = 0L;
    private Runnable mGateListener;
    private boolean mListenerAdded = false;

    public OobeFeatureArt(Context context, int kind, int accent) {
        super(context);
        mKind = kind;
        mAccent = accent;
    }

    public void setActive(boolean on) {
        mActive = on;
        if (on) {
            mActiveSince = SystemClock.uptimeMillis() - mElapsed;
            mGateListener = new Runnable() {
                @Override public void run() { syncAnim(); }
            };
            try {
                VisibilityGate.addListener(mGateListener);
                mListenerAdded = true;
            } catch (Throwable ignored) {}
        } else {
            if (mListenerAdded && mGateListener != null) {
                try { VisibilityGate.removeListener(mGateListener); } catch (Throwable ignored) {}
            }
            mListenerAdded = false;
            mGateListener = null;
        }
        syncAnim();
    }

    private void syncAnim() {
        boolean run = mActive && isAttachedToWindow() && getWindowVisibility() == VISIBLE && VisibilityGate.allowAmbientMotion();
        if (run) {
            if (mAnim == null) {
                mAnim = ValueAnimator.ofFloat(0f, 1f);
                mAnim.setDuration(1000L);
                mAnim.setRepeatCount(ValueAnimator.INFINITE);
                mAnim.setInterpolator(new LinearInterpolator());
                mAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override public void onAnimationUpdate(ValueAnimator animation) {
                        long now = SystemClock.uptimeMillis();
                        long d = now - mLastTick;
                        if (d >= 0L && d < 200L) mElapsed += d;
                        mLastTick = now;
                        invalidate();
                    }
                });
            }
            if (!mAnim.isRunning()) {
                mLastTick = SystemClock.uptimeMillis();
                mAnim.start();
            }
        } else {
            if (mAnim != null && mAnim.isRunning()) mAnim.cancel();
            // Still draw a clean static pose
            invalidate();
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        syncAnim();
    }

    @Override protected void onDetachedFromWindow() {
        setActive(false);
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        syncAnim();
    }

    private float dp(float v) { return UiScale.dp(getContext(), v); }

    @Override protected void onDraw(Canvas c) {
        super.onDraw(c);
        int w = getWidth(), h = getHeight();
        if (w <= 0 || h <= 0) return;
        float enterAlpha = 1f, enterScale = 1f;
        if (mKind == 2) {
            long dt = mActive ? (SystemClock.uptimeMillis() - mActiveSince) : 9999L;
            float k = Math.min(1f, dt / 450f);
            enterAlpha = k;
            enterScale = 0.88f + 0.12f * k;
            c.save();
            c.scale(enterScale, enterScale, w * 0.5f, h * 0.45f);
            c.saveLayer(0f, 0f, w, h, enterLayerPaint(enterAlpha));
        }
        if (mKind == 0) drawSplitArt(c, w, h);
        else if (mKind == 1) drawMergeArt(c, w, h);
        else if (mKind == 2) drawRadioArt(c, w, h);
        else drawVizArt(c, w, h);
        if (mKind == 2) {
            c.restore();
            c.restore();
        }
    }

    private Paint sLayerP;
    private Paint enterLayerPaint(float alpha) {
        if (sLayerP == null) { sLayerP = new Paint(); }
        sLayerP.setAlpha((int) (alpha * 255));
        return sLayerP;
    }

    // 1. Vocal separation: divider + white knob, left bars 35% accent, right polyline solid accent, 4s loop 50%<->74%
    private void drawSplitArt(Canvas c, int w, int h) {
        float period = 4000f;
        float t = (mElapsed % (long) period) / period;
        float ease = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * t);
        float pos = 0.50f + 0.24f * ease; // 50% <-> 74%
        float leftPad = dp(22), rightPad = dp(22);
        float usableW = w - leftPad - rightPad;
        float cx = leftPad + usableW * pos;
        float cy = h * 0.48f;
        float maxH = dp(96);

        // Left accompaniment bars: 7 bars in [leftPad, cx - 26dp]
        int accent35 = (mAccent & 0x00FFFFFF) | 0x59000000;
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(accent35);
        int bars = 7;
        float areaEnd = Math.max(leftPad + bars * dp(8), cx - dp(28));
        float span = areaEnd - leftPad;
        for (int i = 0; i < bars; i++) {
            float bx = leftPad + span * (i + 0.5f) / bars;
            float wave = 0.55f + 0.45f * (float) Math.abs(Math.sin(mElapsed / 520.0 + i * 1.1));
            float shrink = 1.0f - 0.42f * ease;
            float bh = maxH * (0.35f + 0.65f * wave) * shrink;
            mRect.set(bx - dp(3), cy - bh * 0.5f, bx + dp(3), cy + bh * 0.5f);
            c.drawRoundRect(mRect, dp(3), dp(3), mP);
        }

        // Right vocal polyline (accent solid, 2.5dp round stroke), amplitude grows with ease
        mP.reset();
        mP.setAntiAlias(true);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(2.5f));
        mP.setStrokeCap(Paint.Cap.ROUND);
        mP.setStrokeJoin(Paint.Join.ROUND);
        mP.setColor(mAccent);
        float xs = cx + dp(26), xe = w - rightPad;
        if (xe > xs + dp(20)) {
            mPath.reset();
            int pts = 28;
            float amp = dp(10) + dp(24) * (0.4f + 0.6f * ease);
            for (int i = 0; i <= pts; i++) {
                float u = i / (float) pts;
                float x = xs + (xe - xs) * u;
                float env = (float) Math.sin(Math.PI * u);
                float y = cy + (float) Math.sin(u * Math.PI * 6.0 + mElapsed / 340.0) * amp * env;
                if (i == 0) mPath.moveTo(x, y); else mPath.lineTo(x, y);
            }
            c.drawPath(mPath, mP);
        }

        // Center vertical divider line 2dp
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(2f));
        mP.setColor(mFlowGray());
        c.drawLine(cx, cy - maxH * 0.58f, cx, cy + maxH * 0.58f, mP);

        // White knob r=16dp with soft layered shadow
        float r = dp(16);
        mP.setStyle(Paint.Style.FILL);
        for (int k = 4; k >= 1; k--) {
            mP.setColor(0x10000000);
            c.drawCircle(cx, cy + dp(k * 1.1f), r + dp(k * 1.6f), mP);
        }
        mP.setColor(Color.WHITE);
        c.drawCircle(cx, cy, r, mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1f));
        mP.setColor(0x22000000);
        c.drawCircle(cx, cy, r, mP);
    }

    private int mFlowGray() {
        boolean dark = (getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        return dark ? 0xFF48484A : 0xFFD1D1D6;
    }

    private void drawMergeArt(Canvas c, int w, int h) {
        float period = 2800f;
        float t = (mElapsed % (long) period) / period;
        float conv;
        if (t < 0.32f) conv = smooth(t / 0.32f);
        else if (t < 0.64f) conv = 1f;
        else conv = 1f - smooth((t - 0.64f) / 0.36f);

        float cx = w * 0.5f, cy = h * 0.46f;
        float[] dx = {-dp(96), dp(96), -dp(92)};
        float[] dy = {-dp(48), -dp(44), dp(56)};
        int[] dotCol = {0xFF31C27C, 0xFFE60026, 0xFF2CA2F9};
        boolean dark = (getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES;

        for (int i = 0; i < 3; i++) {
            c.save();
            float tx = cx + dx[i] * (1f - conv);
            float ty = cy + dy[i] * (1f - conv);
            float sc = 1f - 0.32f * conv;
            c.translate(tx, ty);
            c.scale(sc, sc);
            mP.setAlpha(255);
            drawMiniCard(c, -dp(40), -dp(48), dp(80), dp(96), dotCol[i], dark);
            c.restore();
        }

        // Aggregate center card alpha by conv
        if (conv > 0.02f) {
            c.save();
            mP.setAlpha((int) (255 * Math.min(1f, conv * 1.2f)));
            float cw = dp(150), ch = dp(132);
            drawAggregateCard(c, cx - cw * 0.5f, cy - ch * 0.5f, cw, ch, dark);
            c.restore();
            mP.setAlpha(255);
        }
    }

    private void drawMiniCard(Canvas c, float l, float t, float w, float h, int dot, boolean dark) {
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dark ? 0xFF2C2C2E : Color.WHITE);
        mRect.set(l, t, l + w, t + h);
        c.drawRoundRect(mRect, dp(12), dp(12), mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1f));
        mP.setColor(mFlowGray());
        c.drawRoundRect(mRect, dp(12), dp(12), mP);
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dot);
        c.drawCircle(l + dp(16), t + dp(18), dp(6), mP);
        mP.setColor(dark ? 0xFF3A3A3C : 0xFFE5E5EA);
        c.drawRoundRect(l + dp(12), t + dp(36), l + w - dp(12), t + dp(43), dp(3), dp(3), mP);
        c.drawRoundRect(l + dp(12), t + dp(50), l + w - dp(24), t + dp(56), dp(3), dp(3), mP);
    }

    private void drawAggregateCard(Canvas c, float l, float t, float w, float h, boolean dark) {
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dark ? 0xFF2C2C2E : Color.WHITE);
        mRect.set(l, t, l + w, t + h);
        c.drawRoundRect(mRect, dp(16), dp(16), mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1.2f));
        mP.setColor(0x330071E3);
        c.drawRoundRect(mRect, dp(16), dp(16), mP);
        mP.setStyle(Paint.Style.FILL);
        for (int i = 0; i < 3; i++) {
            float ry = t + dp(14 + i * 28);
            mP.setColor((mAccent & 0x00FFFFFF) | 0x33000000);
            mRect.set(l + dp(14), ry, l + dp(34), ry + dp(20));
            c.drawRoundRect(mRect, dp(5), dp(5), mP);
            mP.setColor(dark ? 0xFF48484A : 0xFFD1D1D6);
            mRect.set(l + dp(42), ry + dp(3), l + dp(112 - i * 10), ry + dp(8));
            c.drawRoundRect(mRect, dp(2.5f), dp(2.5f), mP);
            mP.setColor(dark ? 0xFF38383A : 0xFFE5E5EA);
            mRect.set(l + dp(42), ry + dp(12), l + dp(90), ry + dp(16));
            c.drawRoundRect(mRect, dp(2), dp(2), mP);
        }
        int[] dots = {0xFF31C27C, 0xFFE60026, 0xFF2CA2F9};
        for (int i = 0; i < 3; i++) {
            mP.setColor(dots[i]);
            c.drawCircle(l + dp(18 + i * 16), t + h - dp(14), dp(5), mP);
        }
    }

    // 3. Private radio: vinyl 12s/rev, orange soft glows 3.6s breath, bottom 3 bars, 0.88 entrance scale+fade
    private void drawRadioArt(Canvas c, int w, int h) {
        float cy = h * 0.44f;
        float vx = w * 0.40f;
        long breathMs = mElapsed % 3600L;
        float b1 = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * breathMs / 3600.0);
        float b2 = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * breathMs / 3600.0 + 1.6f);

        // Two soft orange glows on right
        float gx1 = w * 0.72f, gy1 = cy - dp(18);
        float gx2 = w * 0.85f, gy2 = cy + dp(26);
        drawSoftGlow(c, gx1, gy1, dp(44) * (0.86f + 0.22f * b1), 0.20f);
        drawSoftGlow(c, gx2, gy2, dp(32) * (0.86f + 0.22f * b2), 0.18f);

        // Vinyl disc
        c.save();
        c.translate(vx, cy);
        c.rotate(((mElapsed % 12000L) / 12000f) * 360f);
        float r = dp(54);
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(0xFF1C1C1E);
        c.drawCircle(0f, 0f, r, mP);
        mP.setStyle(Paint.Style.STROKE);
        for (int i = 1; i <= 4; i++) {
            mP.setStrokeWidth(dp(0.8f));
            mP.setColor(i % 2 == 0 ? 0xFF343437 : 0xFF28282B);
            c.drawCircle(0f, 0f, r - dp(i * 7), mP);
        }
        // Subtle sheen arc for visible spin
        mP.setColor(0x22FFFFFF);
        mP.setStrokeWidth(dp(3f));
        mRect.set(-r * 0.72f, -r * 0.72f, r * 0.72f, r * 0.72f);
        c.drawArc(mRect, 15f, 42f, false, mP);
        // Center orange label
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(mAccent);
        c.drawCircle(0f, 0f, dp(19), mP);
        mP.setColor(Color.WHITE);
        c.drawCircle(0f, 0f, dp(4.2f), mP);
        c.restore();

        // Bottom 3 rhythm bars
        float bw = dp(26);
        float totalW = bw * 3 + dp(10) * 2;
        float sx = vx - totalW * 0.5f;
        float baseY = h - dp(16);
        for (int i = 0; i < 3; i++) {
            float bh = dp(10) + dp(16) * (0.5f + 0.5f * (float) Math.sin(mElapsed / 280.0 + i * 1.4));
            mP.setStyle(Paint.Style.FILL);
            mP.setColor((mAccent & 0x00FFFFFF) | (i == 1 ? 0xFF000000 : 0xAA000000));
            mRect.set(sx + i * (bw + dp(10)), baseY - bh, sx + i * (bw + dp(10)) + bw, baseY);
            c.drawRoundRect(mRect, dp(6), dp(6), mP);
        }
    }

    private void drawSoftGlow(Canvas c, float cx, float cy, float r, float alphaScale) {
        mP.setStyle(Paint.Style.FILL);
        for (int i = 5; i >= 1; i--) {
            float frac = i / 5f;
            int alpha = (int) (alphaScale * 255 * (1.05f - frac * 0.82f));
            mP.setColor((mAccent & 0x00FFFFFF) | ((alpha & 0xFF) << 24));
            c.drawCircle(cx, cy, r * frac, mP);
        }
    }

    // 4. Six mini visualizers morphing every 1.6s, purple #AF52DE -> #BF5AF2 horizontal gradient
    private void drawVizArt(Canvas c, int w, int h) {
        float pos = mElapsed / 1600f;
        int cur = ((int) Math.floor(pos)) % 6;
        int next = (cur + 1) % 6;
        float frac = pos - (float) Math.floor(pos);
        float blend = frac < 0.72f ? 0f : smooth((frac - 0.72f) / 0.28f);
        float cy = h * 0.48f;
        LinearGradient grad = new LinearGradient(0f, 0f, w, 0f, mAccent, 0xFFBF5AF2, Shader.TileMode.CLAMP);
        if (blend > 0.001f) drawMiniViz(c, next, w, cy, grad, blend);
        drawMiniViz(c, cur, w, cy, grad, 1f - blend);
    }

    private void drawMiniViz(Canvas c, int style, int w, float cy, LinearGradient grad, float alphaScale) {
        int a = (int) (255 * alphaScale);
        if (a <= 2) return;
        mP.setAlpha(a);
        mP.setShader(grad);
        mP.setStyle(Paint.Style.FILL);
        mP.setStrokeCap(Paint.Cap.ROUND);
        mP.setStrokeJoin(Paint.Join.ROUND);
        float cx = w * 0.5f;
        if (style == 0) {
            float bw = dp(14), gap = dp(10);
            float total = bw * 6 + gap * 5;
            float sx = cx - total * 0.5f;
            for (int i = 0; i < 6; i++) {
                float bh = dp(26) + dp(50) * (0.5f + 0.5f * (float) Math.sin(mElapsed / 220.0 + i * 0.9));
                mRect.set(sx + i * (bw + gap), cy - bh * 0.5f, sx + i * (bw + gap) + bw, cy + bh * 0.5f);
                c.drawRoundRect(mRect, dp(7), dp(7), mP);
            }
        } else if (style == 1) {
            float sz = dp(13), gap = dp(7);
            float total = sz * 4 + gap * 3;
            float sx = cx - total * 0.5f, sy = cy - total * 0.5f;
            int tick = (int) (mElapsed / 180L);
            for (int r = 0; r < 4; r++) {
                for (int k = 0; k < 4; k++) {
                    int v = (r * 7 + k * 13 + tick * 3) % 7;
                    mP.setAlpha((int) (a * (v < 3 ? 0.22f : 1f)));
                    mRect.set(sx + k * (sz + gap), sy + r * (sz + gap), sx + k * (sz + gap) + sz, sy + r * (sz + gap) + sz);
                    c.drawRoundRect(mRect, dp(3), dp(3), mP);
                }
            }
        } else if (style == 2) {
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(4f));
            float pulse = (mElapsed % 1600L) / 1600f;
            c.drawCircle(cx, cy, dp(30) + dp(18) * pulse, mP);
            mP.setAlpha((int) (a * (1f - pulse)));
            c.drawCircle(cx, cy, dp(20) + dp(28) * pulse, mP);
            mP.setStrokeWidth(dp(3f));
            c.drawCircle(cx, cy, dp(18) + dp(3) * (float) Math.sin(mElapsed / 300.0), mP);
        } else if (style == 3) {
            c.save();
            c.translate(cx, cy);
            c.rotate(((mElapsed % 1600L) / 1600f) * 360f);
            c.drawCircle(0f, 0f, dp(48), mP);
            mP.setShader(null);
            mP.setColor(0x33FFFFFF);
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(1.2f));
            c.drawCircle(0f, 0f, dp(38), mP);
            mP.setStyle(Paint.Style.FILL);
            mP.setColor(Color.WHITE);
            c.drawCircle(0f, 0f, dp(15), mP);
            mP.setColor(mAccent);
            c.drawCircle(0f, 0f, dp(4), mP);
            c.restore();
            mP.setShader(grad);
        } else if (style == 4) {
            for (int i = 0; i < 12; i++) {
                float u = (i - 5.5f) / 5.5f;
                float x = cx + u * dp(125);
                float y = cy + (float) Math.sin(u * 3.2 - mElapsed / 280.0) * dp(32);
                c.drawCircle(x, y, dp(4.2f + (i % 3)), mP);
            }
        } else {
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(3.5f));
            mPath.reset();
            float xs = cx - dp(120), xe = cx + dp(120);
            for (int i = 0; i <= 40; i++) {
                float u = i / 40f;
                float x = xs + (xe - xs) * u;
                float env = (float) Math.sin(Math.PI * u);
                float y = cy + (float) Math.sin(u * Math.PI * 4.0 - mElapsed / 240.0) * dp(40) * env;
                if (i == 0) mPath.moveTo(x, y); else mPath.lineTo(x, y);
            }
            c.drawPath(mPath, mP);
        }
        mP.setShader(null);
        mP.setAlpha(255);
    }

    private static float smooth(float x) {
        if (x < 0f) x = 0f;
        if (x > 1f) x = 1f;
        return x * x * (3f - 2f * x);
    }
}
