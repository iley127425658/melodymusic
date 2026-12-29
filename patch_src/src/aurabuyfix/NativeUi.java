package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Shared native light dialog UI helper matching HubDialogs tokens. */
public final class NativeUi {
    public static final int C_BG = 0xFFFBF9FF;
    public static final int C_CARD = 0xFFFFFFFF;
    public static final int C_TEXT = 0xFF262238;
    public static final int C_SUB = 0xFF7D7892;
    public static final int C_STATUS = 0xFF4B465E;
    public static final int C_HINT = 0xFFA49EB8;
    public static final int C_BTN_BG = 0xFFF0EEF6;
    public static final int C_BORDER = 0xFFE6E2F0;

    private NativeUi() {}

    public static int dp(Context c, float v) {
        if (c == null) return (int) (v * 3f);
        return (int) (TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, c.getResources().getDisplayMetrics()) + 0.5f);
    }

    public static GradientDrawable bg(int color, float radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(radiusPx);
        return d;
    }

    public static GradientDrawable boxBg(int color, float radiusPx, int strokePx, int strokeColor) {
        GradientDrawable d = bg(color, radiusPx);
        if (strokePx > 0) d.setStroke(strokePx, strokeColor);
        return d;
    }

    public static TextView text(Context c, String s, float sp, int color) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setLineSpacing(0f, 1.22f);
        return t;
    }

    public static Button pillBtn(Context c, String s) {
        Button b = new Button(c, null, 0);
        b.setText(s);
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        b.setTextColor(C_TEXT);
        b.setAllCaps(false);
        b.setSingleLine(true);
        b.setGravity(Gravity.CENTER);
        b.setMinHeight(0);
        b.setMinWidth(0);
        b.setMinimumHeight(0);
        b.setPadding(dp(c, 14), dp(c, 9), dp(c, 14), dp(c, 9));
        b.setBackground(bg(C_BTN_BG, dp(c, 20)));
        if (Build.VERSION.SDK_INT >= 21) b.setStateListAnimator(null);
        b.setClickable(true);
        return b;
    }

    public static Dialog showLightDialog(Context ctx, String title, LinearLayout root, boolean scroll) {
        return showLightDialog(ctx, title, root, scroll, null);
    }

    public static Dialog showLightDialog(Context ctx, String title, LinearLayout root, boolean scroll, final Runnable onDismiss) {
        if (ctx == null && root != null) ctx = root.getContext();
        if (ctx == null) return null;
        final Dialog d = new Dialog(ctx);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        d.setCancelable(true);
        d.setCanceledOnTouchOutside(true);

        final LinearLayout outer = new LinearLayout(ctx);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setPadding(dp(ctx, 18), dp(ctx, 16), dp(ctx, 18), dp(ctx, 18));
        outer.setBackground(bg(C_BG, dp(ctx, 26)));

        LinearLayout head = new LinearLayout(ctx);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        TextView tv = text(ctx, title, 17.5f, C_TEXT);
        tv.setTypeface(null, 1);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        head.addView(tv, tlp);

        TextView close = text(ctx, "\u2715", 18f, C_SUB);
        close.setGravity(Gravity.CENTER);
        close.setClickable(true);
        close.setBackground(bg(C_BTN_BG, dp(ctx, 18)));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(ctx, 32), dp(ctx, 32));
        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { try { d.dismiss(); } catch (Throwable ignored) {} }
        });
        head.addView(close, clp);
        outer.addView(head);

        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.bottomMargin = dp(ctx, 10);
        head.setLayoutParams(hlp);

        if (root != null) {
            if (scroll) {
                MaxHScrollView sv = new MaxHScrollView(ctx, dp(ctx, 480));
                sv.setFillViewport(false);
                sv.addView(root);
                outer.addView(sv, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            } else {
                outer.addView(root, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }

        d.setContentView(outer);
        Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }
        if (onDismiss != null) {
            d.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                @Override public void onDismiss(android.content.DialogInterface di) {
                    try { onDismiss.run(); } catch (Throwable ignored) {}
                }
            });
        }
        d.show();
        if (w != null) {
            int sw = ctx.getResources().getDisplayMetrics().widthPixels;
            int target = Math.min(dp(ctx, 356), sw - dp(ctx, 36));
            if (target < dp(ctx, 260)) target = sw - dp(ctx, 24);
            WindowManager.LayoutParams lp = w.getAttributes();
            lp.width = target;
            lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            lp.gravity = Gravity.CENTER;
            w.setAttributes(lp);
            try {
                w.setDimAmount(0.32f);
                w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            } catch (Throwable ignored) {}
        }
        return d;
    }

    private static final class MaxHScrollView extends ScrollView {
        private final int mMaxH;
        MaxHScrollView(Context c, int maxH) { super(c); this.mMaxH = maxH; }
        @Override protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            super.onMeasure(widthMeasureSpec, MeasureSpec.makeMeasureSpec(mMaxH, MeasureSpec.AT_MOST));
        }
    }
}
