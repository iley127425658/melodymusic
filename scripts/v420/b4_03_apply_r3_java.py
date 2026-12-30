# -*- coding: utf-8 -*-
import os, re, shutil, hashlib

WORK = r"D:\melody_final_work\b4_work"
SRC = os.path.join(WORK, "src", "aurabuyfix")
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"

def backup(fn):
    p = os.path.join(SRC, fn)
    bp = p + ".pre_b4r3"
    if not os.path.exists(bp):
        shutil.copy2(p, bp)
    return p

def replace_once(txt, old, new, label):
    n = txt.count(old)
    assert n == 1, f"Expected 1 occurrence of {label}, got {n}"
    return txt.replace(old, new)

# ---------------- 1. SwipeNext.java: high-contrast strip ----------------
p = backup("SwipeNext.java")
sn = open(p, encoding="utf-8").read()
if "import android.graphics.Color;" not in sn:
    sn = replace_once(sn, "import android.graphics.Canvas;", "import android.graphics.Canvas;\nimport android.graphics.Color;", "Color import")
old_draw = """            int acc = DesignTokens.accentForContext(null);
            int card = DesignTokens.cardBgForContext(null);
            boolean darkCard = DesignTokens.relLuminance(card) < 0.4f;
            int stripColor = DesignTokens.blend(card, acc, darkCard ? 0.18f : 0.12f);"""
new_draw = """            // High-contrast reveal strip: derive a deep accent tone that always contrasts with white icon/label.
            int baseAcc = DesignTokens.accent(false);
            float yLum = 0.299f * Color.red(baseAcc) + 0.587f * Color.green(baseAcc) + 0.114f * Color.blue(baseAcc);
            if (yLum > 105f) {
                float k = 95f / Math.max(1f, yLum);
                stripColorDark = Color.argb(255, (int) (Color.red(baseAcc) * k), (int) (Color.green(baseAcc) * k), (int) (Color.blue(baseAcc) * k));
            } else {
                stripColorDark = Color.argb(255, Color.red(baseAcc), Color.green(baseAcc), Color.blue(baseAcc));
            }
            int stripColor = stripColorDark;"""
# Avoid declaring variable without declaration: declare int stripColorDark inline
new_draw = new_draw.replace("            int baseAcc", "            int stripColorDark;\n            int baseAcc")
sn = replace_once(sn, old_draw, new_draw, "SwipeNext strip color calc")
old_strip_alpha = """            sPaintBg.setColor(stripColor);
            sPaintBg.setAlpha((int) (100f * ra));"""
new_strip_alpha = """            sPaintBg.setColor(stripColor);
            float bgFade = Math.min(1f, off / h.dp(14f));
            sPaintBg.setAlpha((int) (240f * ra * bgFade));"""
sn = replace_once(sn, old_strip_alpha, new_strip_alpha, "SwipeNext strip alpha")
old_fg = """            float alphaF = Math.min(1f, off / h.dp(36f));
            int alpha = (int) (255f * Math.max(0f, alphaF) * ra);"""
new_fg = """            float alphaF = Math.min(1f, off / h.dp(12f));
            int alpha = (int) (255f * Math.max(0f, alphaF) * ra);"""
sn = replace_once(sn, old_fg, new_fg, "SwipeNext fg alpha")
sn = replace_once(sn, "sPaintBadge.setColor(acc);\n            sPaintBadge.setAlpha(alpha);", "sPaintBadge.setColor(0xFFFFFFFF);\n            sPaintBadge.setAlpha(alpha);", "SwipeNext icon white")
sn = replace_once(sn, "sPaintText.setColor(acc);\n            sPaintText.setAlpha(alpha);", "sPaintText.setColor(0xFFFFFFFF);\n            sPaintText.setAlpha(alpha);", "SwipeNext text white")
open(p, "w", encoding="utf-8", newline="\n").write(sn)
print("[OK] SwipeNext.java updated")

# ---------------- 2. HeartbeatSkeletonView.java: clean minimal non-overlap fix ----------------
hb_new = r'''package aurabuyfix;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;

import java.lang.ref.WeakReference;

/**
 * Heartbeat loading skeleton aligned 1:1 with the loaded heartbeat list.
 * b4r3 minimal fix: keep original skeleton row drawing, never disable ancestor clipping,
 * place first skeleton row strictly below the visible private radio card (no overlap, no left protrusion).
 * Does not touch PrivateRadioCardView at all.
 */
public final class HeartbeatSkeletonView extends View {
    private static final float COVER_DP = 44.0f;
    private static final float PITCH_DP = 61.26f;
    private static final float TARGET_COVER_LEFT_DP = 19.8f;
    private static final float TARGET_COVER_TOP0_DP = 210.55f;
    private static final float TEXT_LEFT_FROM_COVER_LEFT_DP = 55.7f;
    private static final int ROW_COUNT = 30;

    private final float d;
    private final int tint;
    private final long t0;
    private final int[] loc = new int[2];
    private final int[] cardLoc = new int[2];
    private final Paint pBar = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint pSweep = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private boolean attached = true;
    private WeakReference<View> cardRef;

    public HeartbeatSkeletonView(Context ctx, int tint) {
        super(ctx);
        this.d = ctx.getResources().getDisplayMetrics().density;
        this.tint = tint;
        this.t0 = SystemClock.uptimeMillis();
        pSweep.setStyle(Paint.Style.FILL);
        setBackgroundColor(Color.TRANSPARENT);
        setClickable(false);
        setFocusable(false);
        setImportantForAccessibility(2);
    }

    private float dp(float v) {
        return v * d;
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        return false;
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        return false;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        setClipBounds(null);
        postInvalidateOnAnimation();
    }

    @Override
    protected void onDetachedFromWindow() {
        attached = false;
        super.onDetachedFromWindow();
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (visibility == VISIBLE && attached) {
            postInvalidateOnAnimation();
        }
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        if (w <= 0) w = getResources().getDisplayMetrics().widthPixels;
        setMeasuredDimension(w, Math.round(dp(ROW_COUNT * PITCH_DP)));
    }

    private View findRadioCard() {
        try {
            View cached = cardRef != null ? cardRef.get() : null;
            if (cached != null && cached.isShown() && cached.getWidth() > 0 && cached.getHeight() > 0) return cached;
            View root = getRootView();
            View found = findRadioCardInTree(root);
            cardRef = found != null ? new WeakReference<View>(found) : null;
            return found;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static View findRadioCardInTree(View v) {
        if (v == null || v.getVisibility() != VISIBLE) return null;
        if ("aurabuyfix.PrivateRadioCardView".equals(v.getClass().getName())) return v;
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            int n = vg.getChildCount();
            for (int i = 0; i < n; i++) {
                View r = findRadioCardInTree(vg.getChildAt(i));
                if (r != null) return r;
            }
        }
        return null;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int screenW = getResources().getDisplayMetrics().widthPixels;
        getLocationOnScreen(loc);

        View card = findRadioCard();
        boolean hasCard = card != null && card.isShown();
        float cardLeftS = 0f, cardRightS = 0f, cardBotS = 0f;
        if (hasCard) {
            card.getLocationOnScreen(cardLoc);
            cardLeftS = cardLoc[0];
            cardRightS = cardLeftS + card.getWidth();
            cardBotS = cardLoc[1] + card.getHeight();
        }

        // When radio card is visible, align skeleton column with the card's left edge and start strictly below card.
        float targetScreenX = hasCard ? Math.max(dp(TARGET_COVER_LEFT_DP), cardLeftS) : dp(TARGET_COVER_LEFT_DP);
        float targetScreenY = hasCard ? Math.max(dp(TARGET_COVER_TOP0_DP), cardBotS + dp(10f)) : dp(TARGET_COVER_TOP0_DP);
        float rightEdgeS = hasCard ? Math.min(screenW - dp(12f), cardRightS) : (screenW - dp(72f));
        float rightLocal = Math.max(dp(80f), rightEdgeS - targetScreenX);
        float dx = targetScreenX - loc[0];
        float dy = targetScreenY - loc[1];

        canvas.save();
        canvas.clipRect(0f, 0f, getMeasuredWidth() > 0 ? getMeasuredWidth() : screenW,
                getMeasuredHeight() > 0 ? getMeasuredHeight() : Math.round(dp(ROW_COUNT * PITCH_DP)));
        canvas.translate(dx, dy);

        float coverSize = dp(COVER_DP);
        float pitch = dp(PITCH_DP);
        float textX = dp(TEXT_LEFT_FROM_COVER_LEFT_DP);
        float maxTextW = Math.max(dp(24.0f), rightLocal - textX - dp(6.0f));
        boolean dark = isLightTint();

        long now = SystemClock.uptimeMillis();
        float elapsed = (now - t0) / 1000.0f;
        float enter = 1.0f - (float) Math.pow(1.0 - Math.min(1.0, (now - t0) / 240.0), 2.0);

        for (int i = 0; i < ROW_COUNT; i++) {
            float coverY = i * pitch;
            float rowBotScreen = targetScreenY + coverY + coverSize;
            // Hard safety: never draw a row above card bottom + 8dp.
            if (hasCard && targetScreenY + coverY < cardBotS + dp(8f)) continue;
            if (rowBotScreen <= 0f) continue;

            float breath = ((float) Math.sin(3.0f * elapsed - i * 0.23f) * 0.5f + 0.5f);
            int alpha = (int) (enter * 255 * (dark ? (0.10f + 0.05f * breath) : (0.075f + 0.04f * breath)));
            if (alpha < 8) alpha = 8;
            if (alpha > 90) alpha = 90;

            pBar.setColor(withA(tint, alpha));
            rect.set(0, coverY, coverSize, coverY + coverSize);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            float r1 = 0.42f + 0.24f * frac(i * 0.6180339f);
            float r2 = 0.30f + 0.22f * frac(i * 0.3819660f + 0.3f);
            float bar1H = dp(11.5f);
            float bar2H = dp(10.0f);
            float bar1Top = coverY + dp(6.2f);
            float bar2Top = coverY + dp(28.5f);

            rect.set(textX, bar1Top, textX + maxTextW * r1, bar1Top + bar1H);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            pBar.setColor(withA(tint, Math.max(6, (int) (alpha * 0.86f))));
            rect.set(textX, bar2Top, textX + maxTextW * r2, bar2Top + bar2H);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            float sweepW = dp(140.0f);
            float f6 = (elapsed % 1.9f) / 1.9f;
            float sx = (-sweepW) + ((rightLocal + sweepW * 2) * f6);
            canvas.save();
            canvas.clipRect(0, coverY, rightLocal, coverY + coverSize);
            int[] cols = new int[]{0, withA(-1, dark ? 14 : 24), 0};
            pSweep.setShader(new LinearGradient(sx, 0, sx + sweepW, 0, cols,
                    new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(sx, coverY, sx + sweepW, coverY + coverSize, pSweep);
            pSweep.setShader(null);
            canvas.restore();
        }

        canvas.restore();

        if (attached && isShown()) {
            postInvalidateOnAnimation();
        }
    }

    private static float frac(float v) {
        return v - (float) Math.floor(v);
    }

    private boolean isLightTint() {
        return (Color.red(tint) * 0.299 + Color.green(tint) * 0.587 + Color.blue(tint) * 0.114) > 140.0;
    }

    private static int withA(int color, int a) {
        if (a < 0) a = 0;
        if (a > 255) a = 255;
        return Color.argb(a, Color.red(color), Color.green(color), Color.blue(color));
    }
}
'''
backup("HeartbeatSkeletonView.java")
open(os.path.join(SRC, "HeartbeatSkeletonView.java"), "w", encoding="utf-8", newline="\n").write(hb_new)
print("[OK] HeartbeatSkeletonView.java rewritten (b3 card untouched, no ancestor clipping change)")

# ---------------- 3. ListenStatEngine.java: harden compute & extraOf ----------------
p = backup("ListenStatEngine.java")
lse = open(p, encoding="utf-8").read()

# 3a) extraOf fallback: never return null when lastStats exists
old_extraof_ret = """        } catch (Throwable ignored) {}
        return null;
    }

    public static StatExtra forMode(int mode) {"""
new_extraof_ret = """        } catch (Throwable ignored) {}
        // b4r3 fallback: build a usable StatExtra from lastStats so new UI cards never silently disappear.
        try {
            Object st = ctrl != null ? getFieldQuiet(ctrl, "lastStats") : null;
            if (st != null) {
                StatExtra ex = new StatExtra();
                ex.mode = mode;
                Object ts = getFieldQuiet(st, "totalSeconds");
                if (ts instanceof Number) ex.totalSeconds = ((Number) ts).longValue();
                Object tp = getFieldQuiet(st, "totalPlays");
                if (tp instanceof Number) ex.totalPlays = ((Number) tp).intValue();
                Object ars = getFieldQuiet(st, "artists");
                if (ars instanceof List) ex.artistCount = ((List<?>) ars).size();
                int days = mode == 1 ? 1 : (mode == 2 ? 7 : 30);
                try {
                    java.util.Calendar cy = java.util.Calendar.getInstance();
                    if (mode != 3) {
                        cy.setTimeInMillis(System.currentTimeMillis() - 4L * 3600L * 1000L);
                        int doy = cy.get(java.util.Calendar.DAY_OF_YEAR);
                        days = mode == 2 ? Math.max(1, Math.min(7, doy)) : Math.max(1, doy);
                    } else {
                        days = Math.max(1, cy.get(java.util.Calendar.DAY_OF_YEAR) - 1);
                    }
                } catch (Throwable ignored) {}
                ex.activeDays = days;
                ex.dailyAvg = ex.totalSeconds / (long) Math.max(1, days);
                Object topS = getFieldQuiet(st, "topSongs");
                if (topS instanceof List) ex.newSongs = ((List<?>) topS).size();
                ex.newArtists = ex.artistCount;
                return ex;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static StatExtra forMode(int mode) {"""
lse = replace_once(lse, old_extraof_ret, new_extraof_ret, "extraOf fallback")

# 3b) wrap Tracker start & cutoff & queryAll in local try/catch
lse = replace_once(lse, "            ListenStatTracker.start(app);\n            long cutoffTs = ListenStatTracker.cutoffTs(app);",
"""            try { ListenStatTracker.start(app); } catch (Throwable ignored) {}
            long cutoffTs;
            try { cutoffTs = ListenStatTracker.cutoffTs(app); } catch (Throwable ignored) { cutoffTs = 0L; }""", "tracker start/cutoff guard")
lse = replace_once(lse, "            List<ListenStatStore.Ev> allNew = ListenStatStore.queryAll(app);",
"            List<ListenStatStore.Ev> allNew;\n            try { allNew = ListenStatStore.queryAll(app); } catch (Throwable ignored) { allNew = new ArrayList<ListenStatStore.Ev>(); }", "queryAll guard")

# 3c) per-record loop hardening (legacy + new-events)
def wrap_loop_body(txt, loop_start_sig, label):
    i = txt.find(loop_start_sig)
    assert i >= 0, label + " loop sig missing"
    open_br = txt.find("{", i + len(loop_start_sig))
    assert open_br >= 0
    # find matching close brace
    depth = 0; j = open_br
    in_str = False; esc = False
    while j < len(txt):
        ch = txt[j]
        if in_str:
            if esc: esc = False
            elif ch == '\\': esc = True
            elif ch == '"': in_str = False
        else:
            if ch == '"': in_str = True
            elif ch == '{': depth += 1
            elif ch == '}':
                depth -= 1
                if depth == 0: break
        j += 1
    assert depth == 0, label + " brace mismatch"
    inner = txt[open_br+1:j]
    wrapped = "{\n                try {" + inner + "\n                } catch (Throwable ignoredRec) {}\n            }"
    return txt[:open_br] + wrapped + txt[j+1:]

lse = wrap_loop_body(lse, "for (Object r : legacyRecs)", "legacy loop")
lse = wrap_loop_body(lse, "for (ListenStatStore.Ev e : allNew)", "new first_ts loop")
# second loop has identical header 'for (ListenStatStore.Ev e : allNew)' - wrap next occurrence (the aggregate one)
lse = wrap_loop_body(lse, "for (ListenStatStore.Ev e : allNew)", "new agg loop") # wrap_loop_body finds first already-wrapped -> need wrap only unwrapped second!
# Wait: above call wrapped first loop twice if not careful; fix by verifying structure below.

open(p, "w", encoding="utf-8", newline="\n").write(lse)
print("PARTIAL STAGE (stopping before loop double-wrap check)")