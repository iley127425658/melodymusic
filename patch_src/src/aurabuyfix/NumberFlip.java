package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * M3 动效：数字 3D 翻转（rotationX 0->90->0 + scaleY）与图表覆盖层（饼图扇形扫开+描边后填、柱图描边自底向顶长后填）。
 */
public final class NumberFlip {
    private static final PathInterpolator INTERP = new PathInterpolator(0.20f, 0.78f, 0.25f, 1.0f);
    public static final String[] SLOT_SHORT = {"凌晨", "清晨", "上午", "午后", "傍晚", "夜晚"};

    private NumberFlip() {
    }

    public static void flip(final View v, long delayMs, long durationMs, final int gen) {
        if (v == null) return;
        try {
            v.setCameraDistance(Math.max(800f, v.getHeight() * 10f));
            final Object token = Integer.valueOf(gen);
            v.setTag(0x51F10002, token);
            ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
            va.setStartDelay(Math.max(0L, delayMs));
            va.setDuration(Math.max(240L, durationMs));
            va.setInterpolator(INTERP);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    if (!token.equals(v.getTag(0x51F10002))) return;
                    float t = ((Float) animation.getAnimatedValue()).floatValue();
                    float rot, sy;
                    if (t < 0.5f) {
                        float p = t / 0.5f;
                        rot = p * 90f;
                        sy = 1f - 0.14f * p;
                    } else {
                        float p = (t - 0.5f) / 0.5f;
                        rot = -90f + p * 90f;
                        sy = 0.86f + 0.14f * p;
                    }
                    v.setRotationX(rot);
                    v.setScaleY(sy);
                }
            });
            va.addListener(new AnimatorListenerAdapter() {
                private boolean canceled = false;
                @Override public void onAnimationCancel(Animator animation) {
                    canceled = true;
                }
                @Override public void onAnimationEnd(Animator animation) {
                    if (token.equals(v.getTag(0x51F10002)) || canceled) {
                        v.setRotationX(0f);
                        v.setScaleY(1f);
                    }
                }
            });
            va.start();
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    /**
     * 在饼图/柱图原 View 所在父容器中覆盖自绘层，原 View alpha=0 仅占位。
     */
    private static final int TAG_WRAP_HOST = 0x51F10005;

    public static ChartOverlay installOverlay(final Object ctrl, ViewGroup parent, final View target,
                                              boolean pie, final int[] palette, int accent, int holeColor,
                                              boolean dark, long delayMs, long durationMs) {
        if (parent == null || target == null) return null;
        try {
            // 原位包裹：FrameLayout 保留原 LayoutParams（含 weight），target 与覆盖层均 MATCH_PARENT 叠放
            android.widget.FrameLayout wrap = target.getParent() instanceof android.widget.FrameLayout
                    && Boolean.TRUE.equals(target.getTag(TAG_WRAP_HOST))
                    ? (android.widget.FrameLayout) target.getParent() : null;
            if (wrap == null) {
                ViewGroup curParent = target.getParent() instanceof ViewGroup ? (ViewGroup) target.getParent() : parent;
                final ViewGroup.LayoutParams origLp = target.getLayoutParams();
                final int idx = Math.max(0, curParent.indexOfChild(target));
                final android.widget.FrameLayout newWrap = new android.widget.FrameLayout(target.getContext());
                curParent.removeView(target);
                curParent.addView(newWrap, idx, origLp);
                newWrap.addView(target, new android.widget.FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                target.setTag(TAG_WRAP_HOST, Boolean.TRUE);
                wrap = newWrap;
            }
            final android.widget.FrameLayout fWrap = wrap;
            ChartOverlay ov = null;
            for (int i = 0; i < wrap.getChildCount(); i++) {
                if (wrap.getChildAt(i) instanceof ChartOverlay) { ov = (ChartOverlay) wrap.getChildAt(i); break; }
            }
            if (ov == null) {
                ov = new ChartOverlay(target.getContext(), pie, palette, accent, holeColor, dark);
                wrap.addView(ov, new android.widget.FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                final ChartOverlay fOv = ov;
                target.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                    @Override public void onViewAttachedToWindow(View v) {}
                    @Override public void onViewDetachedFromWindow(View v) {
                        try {
                            fWrap.post(new Runnable() {
                                @Override public void run() {
                                    try {
                                        if (target.getParent() == null && fOv.getParent() == fWrap) fWrap.removeView(fOv);
                                    } catch (Throwable ignored) {}
                                }
                            });
                        } catch (Throwable ignored) {}
                    }
                });
            } else {
                ov.isPie = pie;
                ov.palette = palette;
                ov.accent = accent;
                ov.holeColor = holeColor;
                ov.dark = dark;
            }
            ov.targetRef = target;
            ov.stats = readStats(ctrl);
            ov.laidOut = false;
            target.setAlpha(0f);
            wrap.post(new Runnable() {
                @Override public void run() {
                    try {
                        ViewGroup.LayoutParams tlp = target.getLayoutParams();
                        tlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                        tlp.height = ViewGroup.LayoutParams.MATCH_PARENT;
                        target.setLayoutParams(tlp);
                    } catch (Throwable ignored) {}
                }
            });
            ov.startSweep(delayMs, durationMs);
            return ov;
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
            try { target.setAlpha(1f); } catch (Throwable ignored) {}
            return null;
        }
    }

    private static Object readStats(Object ctrl) {
        if (ctrl == null) return null;
        try {
            Field f = ctrl.getClass().getField("lastStats");
            return f.get(ctrl);
        } catch (Throwable t) {
            try {
                Field f = ctrl.getClass().getDeclaredField("lastStats");
                f.setAccessible(true);
                return f.get(ctrl);
            } catch (Throwable e) { return null; }
        }
    }

    private static int blend(int c1, int c2, float t) {
        float a = ((c1 >>> 24) & 255) + (((c2 >>> 24) & 255) - ((c1 >>> 24) & 255)) * t;
        float r = ((c1 >>> 16) & 255) + (((c2 >>> 16) & 255) - ((c1 >>> 16) & 255)) * t;
        float g = ((c1 >>> 8) & 255) + (((c2 >>> 8) & 255) - ((c1 >>> 8) & 255)) * t;
        float b = (c1 & 255) + ((c2 & 255) - (c1 & 255)) * t;
        return ((int) a << 24) | ((int) r << 16) | ((int) g << 8) | (int) b;
    }

    public static final class ChartOverlay extends View {
        public boolean isPie;
        public int[] palette;
        public int accent, holeColor;
        public boolean dark;
        public Object stats;
        public View targetRef;
        private float progress = 0f;
        private ValueAnimator anim;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();
        private long[] barVals = new long[6];
        private String[] sliceLabels = new String[0];
        private float[] sliceWeights = new float[0];
        private int lastWpW = -1, lastWpH = -1;
        boolean laidOut = false;

        public ChartOverlay(Context ctx, boolean pie, int[] palette, int accent, int holeColor, boolean dark) {
            super(ctx);
            this.isPie = pie;
            this.palette = palette;
            this.accent = accent;
            this.holeColor = holeColor;
            this.dark = dark;
            setWillNotDraw(false);
            setClickable(false);
            setFocusable(false);
        }

        public void layoutOverlayToTarget(View target) {
            if (target == null) return;
            int w = target.getWidth(), h = target.getHeight();
            if (w <= 0 || h <= 0) return;
            int[] tl = new int[2];
            target.getLocationInWindow(tl);
            int[] pl = new int[2];
            if (getParent() instanceof View) ((View) getParent()).getLocationInWindow(pl);
            int l = tl[0] - pl[0], t = tl[1] - pl[1];
            ViewGroup.LayoutParams lp = getLayoutParams();
            if (lp != null) {
                if (lp.width != w || lp.height != h) {
                    lp.width = w; lp.height = h;
                    try { setLayoutParams(lp); } catch (Throwable ignored) {}
                }
            }
            layout(l, t, l + w, t + h);
            lastWpW = w; lastWpH = h;
            laidOut = true;
        }

        public void startSweep(long delayMs, long durationMs) {
            loadData();
            if (anim != null) { anim.cancel(); anim = null; }
            progress = 0f;
            anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setStartDelay(Math.max(0L, delayMs));
            anim.setDuration(durationMs);
            anim.setInterpolator(INTERP);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    progress = ((Float) animation.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            anim.addListener(new AnimatorListenerAdapter() {
                @Override public void onAnimationEnd(Animator animation) {
                    progress = 1f;
                    invalidate();
                }
            });
            anim.start();
            invalidate();
        }

        private void loadData() {
            try {
                Object st = stats;
                if (st == null) return;
                if (isPie) {
                    Field fg = st.getClass().getField("genres");
                    List<?> genres = (List<?>) fg.get(st);
                    List<String> labels = new ArrayList<String>();
                    List<Float> weights = new ArrayList<Float>();
                    if (genres != null) {
                        for (Object o : genres) {
                            if (o instanceof String[]) {
                                String[] sa = (String[]) o;
                                if (sa.length >= 2) {
                                    float w = Float.parseFloat(sa[1]);
                                    if (w > 0f) { labels.add(sa[0]); weights.add(Float.valueOf(w)); }
                                }
                            }
                        }
                    }
                    // 如果 genrePct 非空且 genres 为空，兼容读取
                    sliceLabels = labels.toArray(new String[0]);
                    sliceWeights = new float[weights.size()];
                    for (int i = 0; i < weights.size(); i++) sliceWeights[i] = weights.get(i).floatValue();
                } else {
                    Field fb = st.getClass().getField("slotCounts");
                    Object arr = fb.get(st);
                    if (arr instanceof long[]) {
                        long[] la = (long[]) arr;
                        for (int i = 0; i < 6; i++) barVals[i] = i < la.length ? la[i] : 0L;
                    } else if (arr instanceof int[]) {
                        int[] ia = (int[]) arr;
                        for (int i = 0; i < 6; i++) barVals[i] = i < ia.length ? ia[i] : 0;
                    }
                }
            } catch (Throwable ignored) {}
        }

        @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            if (w != lastWpW || h != lastWpH) loadData();
            lastWpW = w; lastWpH = h;
        }

        @Override public void onDraw(Canvas c) {
            super.onDraw(c);
            if (isPie) drawPie(c);
            else drawBar(c);
        }

        private void drawPie(Canvas c) {
            int n = sliceWeights.length;
            if (n == 0) return;
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float cx = w * 0.5f, cy = h * 0.5f;
            float rOut = Math.min(w, h) * 0.42f;
            if (rOut <= 4f) return;
            float rIn = rOut * 0.56f;

            float sum = 0f;
            for (float wt : sliceWeights) sum += Math.max(0f, wt);
            if (sum <= 0f) return;

            // 1. 描边先扫一圈
            float strokeSweep = 360f * Math.min(1f, progress / 0.45f);
            if (strokeSweep > 1f) {
                p.reset();
                p.setAntiAlias(true);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(rOut - rIn);
                p.setColor(blend(accent, holeColor, 0.35f));
                rf.set(cx - (rOut + rIn) * 0.5f, cy - (rOut + rIn) * 0.5f,
                        cx + (rOut + rIn) * 0.5f, cy + (rOut + rIn) * 0.5f);
                c.drawArc(rf, -90f, strokeSweep, false, p);
            }

            // 2. 扇形扫开填色
            float totalSweep = 360f * Math.min(1f, progress / 0.90f);
            float ang = -90f;
            p.reset();
            p.setAntiAlias(true);
            p.setStyle(Paint.Style.FILL);
            rf.set(cx - rOut, cy - rOut, cx + rOut, cy + rOut);
            for (int i = 0; i < n && totalSweep > 0.2f; i++) {
                float fullA = sliceWeights[i] / sum * 360f;
                float drawA = Math.min(fullA, totalSweep);
                if (drawA > 0f) {
                    int col = palette != null && palette.length > 0 ? palette[i % palette.length] : accent;
                    p.setColor(col);
                    c.drawArc(rf, ang, drawA, true, p);
                    totalSweep -= drawA;
                    ang += fullA;
                } else {
                    break;
                }
            }
            // 3. 中心孔（保持圆环）与分割线
            p.reset();
            p.setAntiAlias(true);
            p.setStyle(Paint.Style.FILL);
            p.setColor(holeColor);
            c.drawCircle(cx, cy, rIn, p);

            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(Math.max(2f, getResources().getDisplayMetrics().density * 1.4f));
            p.setColor(holeColor);
            float a2 = -90f;
            for (int i = 0; i < n; i++) {
                float fullA = sliceWeights[i] / sum * 360f;
                c.drawLine(cx, cy, cx + (float) Math.cos(Math.toRadians(a2)) * (rOut + 2), cy + (float) Math.sin(Math.toRadians(a2)) * (rOut + 2), p);
                a2 += fullA;
            }
        }

        private void drawBar(Canvas c) {
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float dens = getResources().getDisplayMetrics().density;
            float padL = 16 * dens, padR = 16 * dens;
            float labelH = 22 * dens;
            float bottom = h - labelH - 4 * dens;
            float top = 18 * dens;
            if (bottom - top < 20f) return;
            long maxV = 1L;
            for (long v : barVals) if (v > maxV) maxV = v;

            float totalW = w - padL - padR;
            float slotW = totalW / 6f;
            float barW = Math.min(28 * dens, slotW * 0.56f);

            // 底轴线
            p.reset();
            p.setAntiAlias(true);
            p.setStyle(Paint.Style.FILL);
            p.setColor(blend(accent, holeColor, 0.72f));
            c.drawRect(padL, bottom, w - padR, bottom + 1.5f * dens, p);

            float pOutline = Math.min(1f, progress / 0.55f);
            float pFill = Math.max(0f, (progress - 0.22f) / 0.78f);

            for (int i = 0; i < 6; i++) {
                float cx = padL + slotW * (i + 0.5f);
                float targetH = (bottom - top) * ((float) barVals[i] / (float) maxV);
                float minH = barVals[i] > 0 ? 6 * dens : 2 * dens;
                targetH = Math.max(minH, targetH);

                // 描边自底向顶长
                float oh = targetH * pOutline;
                if (oh > 1f) {
                    p.reset();
                    p.setAntiAlias(true);
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(2f * dens);
                    p.setColor(accent);
                    rf.set(cx - barW * 0.5f, bottom - oh, cx + barW * 0.5f, bottom);
                    c.drawRoundRect(rf, 4f * dens, 4f * dens, p);
                }

                // 后填
                float fh = targetH * INTERP.getInterpolation(pFill);
                if (fh > 0.5f) {
                    p.reset();
                    p.setAntiAlias(true);
                    p.setStyle(Paint.Style.FILL);
                    p.setColor(accent);
                    rf.set(cx - barW * 0.5f + dens, bottom - fh, cx + barW * 0.5f - dens, bottom - dens);
                    c.drawRoundRect(rf, 3f * dens, 3f * dens, p);
                    // 重画描边外框让边缘利落
                    if (pOutline > 0.95f) {
                        p.setStyle(Paint.Style.STROKE);
                        p.setStrokeWidth(1.2f * dens);
                        p.setColor(accent);
                        rf.set(cx - barW * 0.5f, bottom - targetH, cx + barW * 0.5f, bottom);
                        c.drawRoundRect(rf, 4f * dens, 4f * dens, p);
                    }
                }

                // 标签与数值
                if (progress > 0.5f) {
                    int alpha = (int) (255 * Math.min(1f, (progress - 0.5f) / 0.4f));
                    p.reset();
                    p.setAntiAlias(true);
                    p.setStyle(Paint.Style.FILL);
                    p.setTextAlign(Paint.Align.CENTER);
                    p.setTextSize(10f * getResources().getDisplayMetrics().scaledDensity);
                    p.setTypeface(Typeface.DEFAULT_BOLD);
                    p.setColor((alpha << 24) | (accent & 0xFFFFFF));
                    if (barVals[i] > 0) c.drawText(String.valueOf(barVals[i]), cx, bottom - targetH - 5 * dens, p);
                    p.setTypeface(Typeface.DEFAULT);
                    p.setTextSize(10f * getResources().getDisplayMetrics().scaledDensity);
                    int textBase = dark ? 0xCCFFFFFF : 0xFF666666;
                    p.setColor((alpha << 24) | (textBase & 0xFFFFFF));
                    c.drawText(SLOT_SHORT[i], cx, h - 5 * dens, p);
                }
            }
        }
    }

    public static void flipSwapText(final TextView tv, final String finalText, long delayMs, long durationMs) {
        if (tv == null) return;
        try {
            tv.setCameraDistance(Math.max(800f, tv.getHeight() * 10f));
            ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
            va.setStartDelay(Math.max(0L, delayMs));
            va.setDuration(Math.max(240L, durationMs));
            va.setInterpolator(INTERP);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                private boolean swapped = false;
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    float t = ((Float) animation.getAnimatedValue()).floatValue();
                    float rot, sy;
                    if (t < 0.5f) {
                        float p = t / 0.5f;
                        rot = p * 90f;
                        sy = 1f - 0.14f * p;
                    } else {
                        if (!swapped) { swapped = true; try { tv.setText(finalText); } catch (Throwable ignored) {} }
                        float p = (t - 0.5f) / 0.5f;
                        rot = -90f + p * 90f;
                        sy = 0.86f + 0.14f * p;
                    }
                    tv.setRotationX(rot);
                    tv.setScaleY(sy);
                }
            });
            va.addListener(new AnimatorListenerAdapter() {
                @Override public void onAnimationCancel(Animator animation) {
                    tv.setRotationX(0f); tv.setScaleY(1f); tv.setText(finalText);
                }
                @Override public void onAnimationEnd(Animator animation) {
                    tv.setRotationX(0f); tv.setScaleY(1f); tv.setText(finalText);
                }
            });
            va.start();
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }
}
