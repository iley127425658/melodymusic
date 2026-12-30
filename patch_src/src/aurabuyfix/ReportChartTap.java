package aurabuyfix;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * M2 图表点击明细浮层：饼图扇区 / 时段柱点击弹出名称/次数/时长/占比小卡，点外关闭，不碰原 View 绘制。
 */
public final class ReportChartTap {
    private static final int TAG_PIE_TOUCH = 0x51F20001;
    private static final int TAG_BAR_TOUCH = 0x51F20002;
    private static View sPopupLayer;

    private ReportChartTap() {
    }

    public static void attach(final Object ctrl, ViewGroup root, ViewGroup content) {
        try {
            // 饼图
            View pie = findViewByClass(content, "aurabuyfix.ReportUi$GenrePieView");
            if (pie == null) pie = findViewByClass(root, "aurabuyfix.ReportUi$GenrePieView");
            if (pie != null && pie.getTag(TAG_PIE_TOUCH) == null) {
                pie.setTag(TAG_PIE_TOUCH, Boolean.TRUE);
                pie.setClickable(true);
                pie.setOnTouchListener(new View.OnTouchListener() {
                    @Override public boolean onTouch(View v, MotionEvent ev) {
                        return handlePieTouch(v, ev, ctrl, content, root);
                    }
                });
            }
            // 柱图
            View bar = findFieldView(ctrl, "rhythmView");
            if (bar == null) bar = findViewByClass(content, "aurabuyfix.ReportUi$RhythmChartView");
            if (bar != null && bar.getTag(TAG_BAR_TOUCH) == null) {
                bar.setTag(TAG_BAR_TOUCH, Boolean.TRUE);
                bar.setClickable(true);
                bar.setOnTouchListener(new View.OnTouchListener() {
                    @Override public boolean onTouch(View v, MotionEvent ev) {
                        return handleBarTouch(v, ev, ctrl, content, root);
                    }
                });
            }
            // 覆盖层也要能响应（若覆盖层处于最上层）
            attachToOverlayNear(pie, TAG_PIE_TOUCH, true, ctrl, content, root);
            attachToOverlayNear(bar, TAG_BAR_TOUCH, false, ctrl, content, root);
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static void attachToOverlayNear(View orig, int tagKey, final boolean isPie, final Object ctrl,
                                            final ViewGroup content, final ViewGroup root) {
        if (orig == null || !(orig.getParent() instanceof ViewGroup)) return;
        ViewGroup p = (ViewGroup) orig.getParent();
        for (int i = 0; i < p.getChildCount(); i++) {
            View ov = p.getChildAt(i);
            if (ov instanceof NumberFlip.ChartOverlay && ov.getTag(tagKey) == null) {
                ov.setTag(tagKey, Boolean.TRUE);
                ov.setClickable(true);
                ov.setOnTouchListener(new View.OnTouchListener() {
                    @Override public boolean onTouch(View v, MotionEvent ev) {
                        return isPie ? handlePieTouch(orig, ev, ctrl, content, root)
                                : handleBarTouch(orig, ev, ctrl, content, root);
                    }
                });
            }
        }
    }

    public static void dismiss() {
        try {
            if (sPopupLayer != null && sPopupLayer.getParent() instanceof ViewGroup) {
                ((ViewGroup) sPopupLayer.getParent()).removeView(sPopupLayer);
            }
            sPopupLayer = null;
        } catch (Throwable ignored) {}
    }

    private static boolean handlePieTouch(View v, MotionEvent ev, Object ctrl, ViewGroup content, ViewGroup root) {
        try {
            if (ev.getAction() != MotionEvent.ACTION_UP) return false;
            ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
            Object st = getStats(ctrl);
            List<?> genres = null;
            try { if (st != null) genres = (List<?>) st.getClass().getField("genres").get(st); } catch (Throwable ignored) {}
            if (genres == null || genres.isEmpty()) return false;
            float w = v.getWidth(), h = v.getHeight();
            float dx = ev.getX() - w * 0.5f, dy = ev.getY() - h * 0.5f;
            double dist = Math.hypot(dx, dy);
            float minR = Math.min(w, h) * 0.21f, maxR = Math.min(w, h) * 0.47f;
            // 点在圆环范围内或卡片区域均尝试就近扇区响应
            if (dist < minR * 0.45 || dist > maxR * 1.3) { dismiss(); return false; }

            float total = 0f;
            int n = genres.size();
            for (Object o : genres) {
                if (o instanceof String[]) {
                    String[] sa = (String[]) o;
                    if (sa.length >= 2) total += parseF(sa[1]);
                }
            }
            if (total <= 0f) return false;
            float deg = (float) (Math.toDegrees(Math.atan2(dy, dx)) + 360.0 + 90.0) % 360f;
            float cur = 0f;
            int hit = -1;
            for (int i = 0; i < n; i++) {
                Object o = genres.get(i);
                if (!(o instanceof String[])) continue;
                String[] sa = (String[]) o;
                float wgt = sa.length >= 2 ? parseF(sa[1]) / total * 360f : 0f;
                if (deg >= cur && deg <= cur + wgt) { hit = i; break; }
                cur += wgt;
            }
            if (hit < 0) hit = n - 1;
            String[] sa = (String[]) genres.get(hit);
            String name = sa.length > 0 ? sa[0] : "";
            String pct = sa.length > 1 ? sa[1] + "%" : "—";
            String count = "—", dur = "—";
            if (ex != null && hit < ex.genreDetail.size()) {
                String[] gd = ex.genreDetail.get(hit);
                if (gd.length >= 3) {
                    count = gd[1] + " 次";
                    dur = durZh(parseL(gd[2]));
                }
            } else {
                Object plays = st.getClass().getField("totalPlays").get(st);
                if (plays instanceof Number) count = Math.round(((Number) plays).intValue() * parseF(pct) / 100f) + " 次";
            }
            showCard(v, root, ev.getRawX(), ev.getRawY(), name, count, dur, pct, isDark(ctrl));
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean handleBarTouch(View v, MotionEvent ev, Object ctrl, ViewGroup content, ViewGroup root) {
        try {
            if (ev.getAction() != MotionEvent.ACTION_UP) return false;
            float w = v.getWidth();
            float pad = dp(v.getContext(), 16f);
            float plotW = w - pad * 2f;
            if (plotW <= 10f) return false;
            int idx = (int) ((ev.getX() - pad) / (plotW / 6f));
            if (idx < 0 || idx >= 6) { dismiss(); return false; }

            String name = ListenStatEngine.SlotMeta.NAMES[idx] + " " + ListenStatEngine.SlotMeta.RANGES[idx];
            String count = "0 次", dur = "—", pct = "0%";
            Object st = getStats(ctrl);
            if (st != null) {
                long[] slots = null;
                Object arr = st.getClass().getField("slotCounts").get(st);
                if (arr instanceof long[]) slots = (long[]) arr;
                else if (arr instanceof int[]) {
                    int[] ia = (int[]) arr;
                    slots = new long[6];
                    for (int i = 0; i < 6; i++) if (i < ia.length) slots[i] = ia[i];
                }
                int totalPlays = ((Number) st.getClass().getField("totalPlays").get(st)).intValue();
                if (slots != null && idx < slots.length) {
                    count = slots[idx] + " 次";
                    pct = totalPlays > 0 ? Math.round(slots[idx] * 100f / totalPlays) + "%" : "0%";
                }
            }
            ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
            if (ex != null && idx < ex.slotDetail.size()) {
                long[] sd = ex.slotDetail.get(idx);
                count = sd[0] + " 次";
                dur = sd[1] > 0 ? durZh(sd[1]) : "—";
                int tp = ex.totalPlays > 0 ? ex.totalPlays : 1;
                pct = Math.round(sd[0] * 100f / tp) + "%";
            }
            showCard(v, root, ev.getRawX(), ev.getRawY(), name, count, dur, pct, isDark(ctrl));
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void showCard(View anchor, ViewGroup root, float rawX, float rawY,
                                 String title, String count, String dur, String pct, boolean dark) {
        try {
            dismiss();
            ViewGroup top = root;
            View cur = root;
            while (cur.getParent() instanceof ViewGroup) {
                ViewGroup p = (ViewGroup) cur.getParent();
                top = p;
                cur = p;
                if (p.getWidth() > 0 && p.getHeight() > 0 && p.getChildCount() <= 8 && !(p instanceof android.widget.LinearLayout)) break;
            }
            Context ctx = root.getContext();
            FrameLayout layer = new FrameLayout(ctx);
            ViewGroup.LayoutParams lp = new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            if (top instanceof FrameLayout) {
                top.addView(layer, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            } else {
                top.addView(layer, lp);
            }
            sPopupLayer = layer;
            layer.setBackgroundColor(Color.TRANSPARENT);
            layer.setOnTouchListener(new View.OnTouchListener() {
                @Override public boolean onTouch(View v, MotionEvent event) {
                    if (event.getAction() == MotionEvent.ACTION_UP) dismiss();
                    return true;
                }
            });

            TapCard card = new TapCard(ctx, title, count, dur, pct, dark);
            int cw = (int) dp(ctx, 200f), ch = (int) dp(ctx, 122f);
            int[] loc = new int[2];
            top.getLocationOnScreen(loc);
            int localX = (int) (rawX - loc[0]);
            int localY = (int) (rawY - loc[1]);
            int left = Math.max(12, Math.min(localX - cw / 2, top.getWidth() - cw - 12));
            int topY = Math.max(12, Math.min(localY - ch - 24, top.getHeight() - ch - 12));
            if (topY < 12) topY = 12;

            FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(cw, ch);
            clp.leftMargin = left;
            clp.topMargin = topY;
            layer.addView(card, clp);
            card.setAlpha(0f);
            card.setScaleX(0.9f);
            card.setScaleY(0.9f);
            card.animate().alpha(1f).scaleX(1f).scaleY(1f).setDuration(180L).start();

            final View token = layer;
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override public void run() {
                    if (sPopupLayer == token) dismiss();
                }
            }, 4800L);
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static final class TapCard extends View {
        private final String title, count, dur, pct;
        private final boolean dark;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        TapCard(Context ctx, String title, String count, String dur, String pct, boolean dark) {
            super(ctx);
            this.title = title != null ? title : "";
            this.count = count != null ? count : "—";
            this.dur = dur != null ? dur : "—";
            this.pct = pct != null ? pct : "—";
            this.dark = dark;
            setElevation(12f * getResources().getDisplayMetrics().density);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(dark ? 0xF2262630 : 0xF8FFFFFF);
            bg.setCornerRadius(14 * getResources().getDisplayMetrics().density);
            bg.setStroke(Math.max(1, Math.round(getResources().getDisplayMetrics().density)), dark ? 0x33FFFFFF : 0x1A000000);
            setBackground(bg);
        }

        @Override protected void onDraw(Canvas c) {
            super.onDraw(c);
            float d = getResources().getDisplayMetrics().density;
            int main = dark ? 0xFFF2F2F5 : 0xFF1F1F24;
            int sub = dark ? 0xFFB8B8C4 : 0xFF5E5E68;
            p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextSize(14 * d);
            p.setColor(main);
            String t = title.length() > 16 ? title.substring(0, 15) + "…" : title;
            c.drawText(t, 14 * d, 24 * d, p);
            p.setTypeface(Typeface.DEFAULT);
            p.setTextSize(12.5f * d);
            p.setColor(sub);
            c.drawText("播放次数：" + count, 14 * d, 50 * d, p);
            c.drawText("听音时长：" + dur, 14 * d, 74 * d, p);
            c.drawText("占比：" + pct, 14 * d, 98 * d, p);
        }
    }

    private static View findFieldView(Object ctrl, String fieldName) {
        try {
            if (ctrl == null) return null;
            Field f = ctrl.getClass().getField(fieldName);
            Object o = f.get(ctrl);
            return o instanceof View ? (View) o : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static View findViewByClass(ViewGroup root, String className) {
        if (root == null) return null;
        for (int i = 0; i < root.getChildCount(); i++) {
            View ch = root.getChildAt(i);
            if (ch == null) continue;
            if (ch.getClass().getName().equals(className)) return ch;
            if (ch instanceof ViewGroup) {
                View r = findViewByClass((ViewGroup) ch, className);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static Object getStats(Object ctrl) {
        try {
            Object o = ctrl.getClass().getField("lastStats").get(ctrl);
            if (o != null) return o;
        } catch (Throwable ignored) {}
        try { Field f = ctrl.getClass().getDeclaredField("lastStats"); f.setAccessible(true); return f.get(ctrl); }
        catch (Throwable t) { return null; }
    }

    private static Field findField(Class<?> cls, String n) {
        try { return cls.getField(n); } catch (Throwable t) { return null; }
    }

    private static boolean isDark(Object ctrl) {
        try { Object v = ctrl.getClass().getField("dark").get(ctrl); return v instanceof Boolean && (Boolean) v; }
        catch (Throwable t) { return false; }
    }

    private static float parseF(String s) { try { return Float.parseFloat(s); } catch (Throwable t) { return 0f; } }
    private static long parseL(String s) { try { return Long.parseLong(s); } catch (Throwable t) { return 0L; } }

    private static String durZh(long sec) {
        if (sec < 60) return sec + " 秒";
        long h = sec / 3600L, m = (sec % 3600L) / 60L;
        if (h > 0) return h + " 小时 " + m + " 分";
        return m + " 分钟";
    }

    private static float dp(Context c, float v) { return v * c.getResources().getDisplayMetrics().density; }
}
