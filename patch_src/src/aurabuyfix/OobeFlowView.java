package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Outline;
import android.view.animation.PathInterpolator;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/** Full-screen native OOBE host container: page transitions, system bars, predictive back & shared UI helpers. */
public class OobeFlowView extends FrameLayout {
    public static final int ACCENT = 0xFF0071E3;
    public static final int ACCENT_DARK = 0xFF0A84FF;
    public static final PathInterpolator EASE_EMPH = new PathInterpolator(0.32f, 0.72f, 0f, 1f);
    public static final OvershootInterpolator SPRING = new OvershootInterpolator(0.9f);

    private Object mModel;
    private Object mOnFinished;
    private View mCurrentPage;
    private int mBuiltStep = -1;
    private String mBuiltLang = "";
    private boolean mBuiltDark = false;
    private final Handler mHandler = new Handler(Looper.getMainLooper());

    private Object mBackDisp;
    private Object mBackProxy;
    private Class<?> mBackCbCls;
    private float mBackBaseTx = 0f;

    public OobeFlowView(Context context) {
        super(context);
        setClickable(true);
        setFocusable(true);
        applyBg();
        applySystemBars();
    }

    public void bind(Object model, Object onFinished) {
        mModel = model;
        mOnFinished = onFinished;
        syncThemeAndStep();
    }

    public boolean dark() {
        int mode = getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES;
    }

    public int pageBg() { return dark() ? Color.BLACK : 0xFFF2F2F7; }
    public int cleanBg() { return dark() ? Color.BLACK : Color.WHITE; }
    public int cardBg() { return dark() ? 0xFF1C1C1E : Color.WHITE; }
    public int textPrimary() { return dark() ? Color.WHITE : 0xFF1C1C1E; }
    public int textSecondary() { return dark() ? 0xFF98989D : 0xFF6E6E73; }
    public int accent() { return dark() ? ACCENT_DARK : ACCENT; }
    public int dividerColor() { return dark() ? 0xFF38383A : 0xFFD1D1D6; }

    public void applyBg() {
        setBackgroundColor(mBuiltStep == OobeKit.STEP_LEGAL || mBuiltStep == 0 || mBuiltStep == 3 || mBuiltStep == 4 ? cleanBg() : pageBg());
        applySystemBars();
    }


public void syncThemeAndStep() { try { syncThemeAndStepReal(); } catch (Throwable t) { OobeCrashShield.recordOnly(getContext(), t); } }

    public void syncThemeAndStepReal() {
        boolean d = dark();
        String l = OobeStrings.lang();
        if (mCurrentPage == null || mBuiltStep != OobeKit.step || mBuiltDark != d || !l.equals(mBuiltLang)) {
            rebuildImmediate();
        }
        applySystemBars();
    }

    public void refreshCurrentPage() {
        rebuildImmediate();
    }

private void rebuildImmediate() { try { rebuildImmediateReal(); } catch (Throwable t) { OobeCrashShield.recordOnly(getContext(), t); } }

    private void rebuildImmediateReal() {
        if (mCurrentPage != null) {
            removeView(mCurrentPage);
        }
        mBuiltStep = OobeKit.step;
        mBuiltLang = OobeStrings.lang();
        mBuiltDark = dark();
        mCurrentPage = buildPage(mBuiltStep);
        addView(mCurrentPage, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        applyBg();
        applySystemBars();
    }

    private View buildPage(int s) {
        if (s == OobeKit.STEP_WELCOME) return new OobeWelcomePage(this);
        if (s == OobeKit.STEP_PREP) return new OobePrepPage(this);
        if (s == OobeKit.STEP_AGREEMENTS) return new OobeAgreementsPage(this, false);
        if (s == OobeKit.STEP_LEGAL) return new OobeAgreementsPage(this, true);
        if (s == OobeKit.STEP_FEATURES) return new OobeFeaturesPage(this);
        if (s == OobeKit.STEP_COMPLETE) return buildComplete();
        return new OobeWelcomePage(this);
    }

    private View buildComplete() {
        FrameLayout root = new FrameLayout(getContext());
        root.setBackgroundColor(cleanBg());
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(dp(24), 0, dp(24), 0);
        TextView t1 = new TextView(getContext());
        t1.setText(OobeStrings.t("complete_title"));
        t1.setTextSize(34f);
        t1.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t1.setTextColor(textPrimary());
        t1.setGravity(Gravity.CENTER);
        box.addView(t1);

        LinearLayout t2Row = new LinearLayout(getContext());
        t2Row.setOrientation(LinearLayout.VERTICAL);
        t2Row.setGravity(Gravity.CENTER_HORIZONTAL);
        TextView t2 = new TextView(getContext());
        t2.setText(OobeStrings.t("complete_welcome"));
        t2.setTextSize(34f);
        t2.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t2.setTextColor(textPrimary());
        t2.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams l2 = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        l2.topMargin = dp(18);
        t2Row.addView(t2, l2);

        TextView brand = new TextView(getContext());
        brand.setText(OobeStrings.t("brand"));
        brand.setTextSize(44f);
        brand.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        brand.setTextColor(accent());
        brand.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams lb = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        lb.topMargin = dp(4);
        t2Row.addView(brand, lb);
        box.addView(t2Row);

        FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER_HORIZONTAL);
        blp.topMargin = (int) (getResources().getDisplayMetrics().heightPixels * 0.30f);
        blp.leftMargin = dp(24);
        blp.rightMargin = dp(24);
        addViewAtTop(box, root, blp);
        // replace child position using layout params on box inside root
        root.removeView(box);
        root.addView(box, blp);

        ButtonViewHolder bh = pillButton(getContext(), OobeStrings.t("start"), new View.OnClickListener() {
            @Override public void onClick(View v) {
                complete(OobeFlowView.this);
            }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = dp(24);
        flp.rightMargin = dp(24);
        flp.bottomMargin = dp(52);
        root.addView(bh.root, flp);

        final OobeConfetti confetti = new OobeConfetti(getContext());
        root.addView(confetti, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        confetti.post(new Runnable() {
            @Override public void run() { confetti.start(); }
        });
        return root;
    }

    private void addViewAtTop(View child, ViewGroup parent, LayoutParams lp) {
        parent.addView(child, lp);
    }

    public void go(int newStep) {
        OobeCrashShield.trace(getContext(), "OobeFlowView.go step " + OobeKit.step + " -> " + newStep, false);
        int oldStep = OobeKit.step;
        if (oldStep == newStep) return;
        OobeKit.step = newStep;
        final View oldPage = mCurrentPage;
        mBuiltStep = newStep;
        mBuiltLang = OobeStrings.lang();
        mBuiltDark = dark();
        final View newPage = buildPage(newStep);
        addView(newPage, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        mCurrentPage = newPage;
        applyBg();

        boolean forward = OobeKit.rankOf(newStep) > OobeKit.rankOf(oldStep);
        float w = getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels;

        if (MotionFx.isOff() || isAnimScaleZero()) {
            if (oldPage != null) removeView(oldPage);
            newPage.setAlpha(1f);
            newPage.setTranslationX(0f);
            newPage.setScaleX(1f);
            newPage.setScaleY(1f);
            return;
        }
        if (MotionFx.isLite()) {
            newPage.setAlpha(0f);
            newPage.animate().alpha(1f).setDuration(120L).setListener(null).start();
            if (oldPage != null) {
                oldPage.animate().alpha(0f).setDuration(120L).setListener(new AnimatorListenerAdapter() {
                    @Override public void onAnimationEnd(Animator animation) {
                        try { removeView(oldPage); } catch (Throwable ignored) {}
                    }
                }).start();
            }
            return;
        }

        long dur = forward ? 460L : 380L;
        newPage.setPivotX(w * 0.5f);
        newPage.setPivotY(getHeight() * 0.5f);
        if (oldPage != null) {
            oldPage.setPivotX(w * 0.5f);
            oldPage.setPivotY(getHeight() * 0.5f);
            oldPage.animate().cancel();
        }

        newPage.setAlpha(0f);
        newPage.setTranslationX(forward ? w / 7f : -w / 7f);
        newPage.setScaleX(0.985f);
        newPage.setScaleY(0.985f);
        newPage.animate().alpha(1f).translationX(0f).scaleX(1f).scaleY(1f)
                .setDuration(dur).setInterpolator(EASE_EMPH).setListener(null).start();
        if (oldPage != null) {
            oldPage.animate().alpha(0f)
                    .translationX(forward ? -w / 3f : w / 3f)
                    .scaleX(0.975f).scaleY(0.975f)
                    .setDuration(dur).setInterpolator(EASE_EMPH)
                    .setListener(new AnimatorListenerAdapter() {
                        @Override public void onAnimationEnd(Animator animation) {
                            try { removeView(oldPage); } catch (Throwable ignored) {}
                        }
                    }).start();
        }
    }

    public void back() {
        OobeCrashShield.trace(getContext(), "OobeFlowView.back() step=" + OobeKit.step, true);
        int s = OobeKit.step;
        if (s == OobeKit.STEP_LEGAL) go(OobeKit.STEP_AGREEMENTS);
        else if (s == OobeKit.STEP_AGREEMENTS) go(OobeKit.STEP_PREP);
        else if (s == OobeKit.STEP_PREP) go(OobeKit.STEP_WELCOME);
        else if (s == OobeKit.STEP_FEATURES) go(OobeKit.STEP_AGREEMENTS);
        else if (s == OobeKit.STEP_COMPLETE) go(OobeKit.STEP_FEATURES);
        else {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a != null) {
                try { a.finish(); } catch (Throwable ignored) {}
            }
        }
    }

    private static boolean isAnimScaleZero() {
        try {
            Context c = MotionFx.appContext();
            float sc = android.provider.Settings.Global.getFloat(c.getContentResolver(), "animator_duration_scale", 1f);
            return sc == 0f;
        } catch (Throwable t) { return false; }
    }

    public static Activity findActivity(Context ctx) {
        while (ctx instanceof ContextWrapper) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return null;
    }

    public int dp(float v) { return UiScale.dp(getContext(), v); }

    // ---------------- Shared UI helpers ----------------

    public static class ButtonViewHolder {
        public final TextView root;
        ButtonViewHolder(TextView t) { root = t; }
    }

    public static ButtonViewHolder pillButton(Context ctx, String label, View.OnClickListener click) {
        final TextView btn = new TextView(ctx);
        btn.setText(label);
        btn.setTextSize(17f);
        btn.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        btn.setGravity(Gravity.CENTER);
        btn.setTextColor(Color.WHITE);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(UiScale.dp(ctx, 27));
        bg.setColor(0xFF0071E3);
        btn.setBackground(bg);
        btn.setMinHeight(UiScale.dp(ctx, 54));
        btn.setPadding(UiScale.dp(ctx, 24), UiScale.dp(ctx, 15), UiScale.dp(ctx, 24), UiScale.dp(ctx, 15));
        btn.setOnTouchListener(new MotionTouchScale());
        if (click != null) btn.setOnClickListener(click);
        return new ButtonViewHolder(btn);
    }

    public static void stylePill(TextView btn, boolean enabled, boolean darkMode) {
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(btn.getResources().getDisplayMetrics().density * 27f);
        if (enabled) {
            bg.setColor(darkMode ? ACCENT_DARK : ACCENT);
            btn.setTextColor(Color.WHITE);
        } else {
            bg.setColor(darkMode ? 0xFF2C2C2E : 0xFFE5E5EA);
            btn.setTextColor(0xFF8E8E93);
        }
        btn.setBackground(bg);
    }

    private static class MotionTouchScale implements View.OnTouchListener {
        @Override public boolean onTouch(View v, android.view.MotionEvent e) {
            int a = e.getActionMasked();
            if (a == android.view.MotionEvent.ACTION_DOWN) {
                v.performHapticFeedback(1);
                v.animate().cancel();
                v.animate().scaleX(0.97f).scaleY(0.97f).alpha(0.9f).setDuration(200L).setInterpolator(EASE_EMPH).start();
            } else if (a == android.view.MotionEvent.ACTION_UP || a == android.view.MotionEvent.ACTION_CANCEL) {
                v.animate().cancel();
                v.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(200L).setInterpolator(SPRING).start();
            }
            return false;
        }
    }

    public View topBar(String backLabel, final boolean showBack, String centerTitle) {
        FrameLayout bar = new FrameLayout(getContext());
        bar.setPadding(dp(16), dp(44), dp(16), dp(6));
        if (showBack) {
            LinearLayout backRow = new LinearLayout(getContext());
            backRow.setOrientation(LinearLayout.HORIZONTAL);
            backRow.setGravity(Gravity.CENTER_VERTICAL);
            TextView arrow = new TextView(getContext());
            arrow.setText("‹");
            arrow.setTextSize(30f);
            arrow.setTextColor(accent());
            backRow.addView(arrow);
            TextView lbl = new TextView(getContext());
            lbl.setText(backLabel);
            lbl.setTextSize(17f);
            lbl.setTextColor(accent());
            lbl.setPadding(dp(2), 0, dp(8), 0);
            backRow.addView(lbl);
            backRow.setContentDescription(OobeStrings.t("back"));
            backRow.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { back(); }
            });
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.START | Gravity.CENTER_VERTICAL);
            bar.addView(backRow, lp);
        }
        if (centerTitle != null) {
            TextView ct = new TextView(getContext());
            ct.setText(centerTitle);
            ct.setTextSize(17f);
            ct.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            ct.setTextColor(textPrimary());
            ct.setGravity(Gravity.CENTER);
            bar.addView(ct, new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER));
        }
        return bar;
    }

    public static TextView bigTitle(Context ctx, String text, boolean darkMode, int gravity) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(34f);
        t.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t.setTextColor(darkMode ? Color.WHITE : 0xFF1C1C1E);
        t.setGravity(gravity);
        return t;
    }

    public LinearLayout groupCard() {
        LinearLayout card = new LinearLayout(getContext());
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(20));
        bg.setColor(cardBg());
        card.setBackground(bg);
        card.setClipToOutline(true);
        card.setOutlineProvider(new ViewOutlineProvider() {
            @Override public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), dp(20));
            }
        });
        return card;
    }

    public View settingRow(String title, String subtitle, String value, boolean clickable, View.OnClickListener onClick, boolean showDivider) {
        FrameLayout row = new FrameLayout(getContext());
        int pad = dp(18);
        row.setPadding(pad, dp(14), pad, dp(14));
        LinearLayout left = new LinearLayout(getContext());
        left.setOrientation(LinearLayout.VERTICAL);
        TextView tvTitle = new TextView(getContext());
        tvTitle.setText(title);
        tvTitle.setTextSize(16.5f);
        tvTitle.setTextColor(textPrimary());
        left.addView(tvTitle);
        if (subtitle != null && subtitle.length() > 0) {
            TextView tvSub = new TextView(getContext());
            tvSub.setText(subtitle);
            tvSub.setTextSize(13f);
            tvSub.setTextColor(textSecondary());
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(3);
            left.addView(tvSub, slp);
        }
        row.addView(left, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER_VERTICAL));
        // Reserve right side via rightGravity sub-layout
        LinearLayout right = new LinearLayout(getContext());
        right.setOrientation(LinearLayout.HORIZONTAL);
        right.setGravity(Gravity.CENTER_VERTICAL);
        if (value != null && value.length() > 0) {
            TextView tvVal = new TextView(getContext());
            tvVal.setText(value);
            tvVal.setTextSize(14.5f);
            tvVal.setTextColor(textSecondary());
            tvVal.setMaxWidth(dp(210));
            right.addView(tvVal);
        }
        if (clickable) {
            TextView chev = new TextView(getContext());
            chev.setText(" ›");
            chev.setTextSize(20f);
            chev.setTextColor(textSecondary());
            right.addView(chev);
        }
        FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.END | Gravity.CENTER_VERTICAL);
        row.addView(right, rlp);
        left.setPadding(0, 0, dp(value != null && value.length() > 0 ? 80 : 30), 0);
        if (clickable && onClick != null) {
            row.setOnClickListener(onClick);
        }
        if (showDivider) {
            View line = new View(getContext());
            line.setBackgroundColor(dividerColor());
            FrameLayout.LayoutParams llp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, 1, Gravity.BOTTOM);
            llp.leftMargin = pad;
            row.addView(line, llp);
        }
        return row;
    }

    public void animateIn(View v, long delayMs, float dyDp) {
        if (MotionFx.isOff() || isAnimScaleZero()) {
            v.setAlpha(1f); v.setTranslationY(0f); return;
        }
        float dy = MotionFx.isLite() ? 0f : dp(dyDp);
        v.setAlpha(0f);
        v.setTranslationY(dy);
        v.animate().alpha(1f).translationY(0f).setDuration(MotionFx.isLite() ? 120L : 420L)
                .setStartDelay(delayMs).setInterpolator(new DecelerateInterpolator()).start();
    }

    /** Custom bottom ActionSheet with rounded corners (not system default dialog style). */
    public static void actionSheet(final Context ctx, final String title, final String[] items, final int selected, final OnPick onPick) {
        final Dialog dlg = new Dialog(ctx);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(ctx, 14), dp(ctx, 12), dp(ctx, 14), dp(ctx, 22));
        boolean dark = (ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;

        if (title != null) {
            TextView tv = new TextView(ctx);
            tv.setText(title);
            tv.setTextSize(13f);
            tv.setGravity(Gravity.CENTER);
            tv.setTextColor(dark ? 0xFF98989D : 0xFF6E6E73);
            tv.setPadding(0, dp(ctx, 4), 0, dp(ctx, 10));
            root.addView(tv);
        }

        LinearLayout group = new LinearLayout(ctx);
        group.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable gb = new GradientDrawable();
        gb.setCornerRadius(dp(ctx, 20));
        gb.setColor(dark ? 0xFF1C1C1E : Color.WHITE);
        group.setBackground(gb);
        group.setClipToOutline(true);

        for (int i = 0; i < items.length; i++) {
            final int idx = i;
            LinearLayout row = new LinearLayout(ctx);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(ctx, 20), 0, dp(ctx, 20), 0);
            TextView t = new TextView(ctx);
            t.setText(items[i]);
            t.setTextSize(16.5f);
            t.setTextColor(dark ? Color.WHITE : 0xFF1C1C1E);
            row.addView(t, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
            if (i == selected) {
                TextView check = new TextView(ctx);
                check.setText("✓");
                check.setTextSize(18f);
                check.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                check.setTextColor(dark ? ACCENT_DARK : ACCENT);
                row.addView(check);
            }
            row.setMinimumHeight(dp(ctx, 52));
            row.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try { dlg.dismiss(); } catch (Throwable ignored) {}
                    if (onPick != null) onPick.onPick(idx);
                }
            });
            group.addView(row, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(ctx, 52)));
            if (i < items.length - 1) {
                View line = new View(ctx);
                line.setBackgroundColor(dark ? 0xFF38383A : 0xFFE5E5EA);
                LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 1);
                llp.leftMargin = dp(ctx, 20);
                group.addView(line, llp);
            }
        }
        root.addView(group);

        LinearLayout cancelGroup = new LinearLayout(ctx);
        cancelGroup.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable cb = new GradientDrawable();
        cb.setCornerRadius(dp(ctx, 20));
        cb.setColor(dark ? 0xFF1C1C1E : Color.WHITE);
        cancelGroup.setBackground(cb);
        TextView cancel = new TextView(ctx);
        cancel.setText(OobeStrings.t("back").equals("返回") ? "取消" : (OobeStrings.lang().equals("en") ? "Cancel" : "キャンセル"));
        cancel.setTextSize(17f);
        cancel.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        cancel.setTextColor(dark ? ACCENT_DARK : ACCENT);
        cancel.setGravity(Gravity.CENTER);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        cancelGroup.addView(cancel, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(ctx, 54)));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        clp.topMargin = dp(ctx, 10);
        root.addView(cancelGroup, clp);

        dlg.setContentView(root);
        Window w = dlg.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            w.setGravity(Gravity.BOTTOM);
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        try {
            w.getDecorView().setPadding(0, 0, 0, 0);
        } catch (Throwable ignored) {}
        dlg.show();
        if (w != null) {
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            w.setWindowAnimations(android.R.style.Animation_InputMethod);
        }
        if (dark) {
            try { root.setBackgroundColor(dark ? 0xFF000000 : 0xFFF2F2F7); } catch (Throwable ignored) {}
        } else {
            root.setBackgroundColor(0xFFF2F2F7);
        }
    }

    public interface OnPick { void onPick(int idx); }

    private void complete(Object view) {
        OobeKit.complete(view);
    }

    public void applySystemBars() {
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null) return;
            Window w = a.getWindow();
            w.setStatusBarColor(android.graphics.Color.TRANSPARENT);
            if (android.os.Build.VERSION.SDK_INT >= 30 && w.getInsetsController() != null) {
                int mask = 8 | 16;
                w.getInsetsController().setSystemBarsAppearance(dark() ? 0 : mask, mask);
                w.getInsetsController().show(android.view.WindowInsets.Type.statusBars());
            }
        } catch (Throwable ignored) {}
    }

    // ---------------- Predictive back via Proxy (no API 33/34 class loading on old OS) ----------------

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        OobeCrashShield.trace(getContext(), "flow onAttachedToWindow", false); try { OobeCrashShield.onEnter(getContext()); } catch (Throwable ignored) {}
        applySystemBars();
        try {
            mHandler.postDelayed(new Runnable() { @Override public void run() { applySystemBars(); } }, 180L);
            mHandler.postDelayed(new Runnable() { @Override public void run() { applySystemBars(); } }, 650L);
        } catch (Throwable ignored) {}
        registerBackCallback();
        syncThemeAndStep();
    }

    @Override protected void onDetachedFromWindow() {
        OobeCrashShield.trace(getContext(), "flow onDetachedFromWindow", true);
        unregisterBackCallback();
        super.onDetachedFromWindow();
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        OobeCrashShield.trace(getContext(), "flow onWindowFocusChanged hasFocus=" + hasFocus, false);
        if (hasFocus) applySystemBars();
    }
    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        OobeCrashShield.trace(getContext(), "flow onWindowVisibilityChanged visibility=" + visibility, false);
    }


    private void registerBackCallback() {
        if (Build.VERSION.SDK_INT < 33 || mBackProxy != null) return;
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null) return;
            Window w = a.getWindow();
            Object disp = w.getClass().getMethod("getOnBackInvokedDispatcher").invoke(w);
            final Class<?> cbCls = Class.forName("android.window.OnBackInvokedCallback");
            final float wPx = getResources().getDisplayMetrics().widthPixels;
            InvocationHandler ih = new InvocationHandler() {
                @Override public Object invoke(Object proxy, Method method, Object[] args) {
                    String name = method.getName();
                    try {
                        if ("onBackInvoked".equals(name)) {
                            OobeFlowView.this.back();
                        } else if ("onBackStarted".equals(name)) {
                            mBackBaseTx = 0f;
                            OobeFlowView.this.animate().cancel();
                        } else if ("onBackProgressed".equals(name) && args != null && args.length > 0) {
                            float p = 0.5f;
                            Object ev = args[0];
                            try {
                                Object pr = ev.getClass().getMethod("getProgress").invoke(ev);
                                if (pr instanceof Float) p = ((Float) pr).floatValue();
                            } catch (Throwable ignored) {}
                            OobeFlowView.this.setTranslationX(p * wPx * 0.16f);
                            OobeFlowView.this.setScaleX(1f - p * 0.035f);
                            OobeFlowView.this.setScaleY(1f - p * 0.035f);
                            OobeFlowView.this.setAlpha(1f - p * 0.12f);
                        } else if ("onBackCancelled".equals(name)) {
                            OobeFlowView.this.animate().translationX(0f).scaleX(1f).scaleY(1f).alpha(1f)
                                    .setDuration(180L).setInterpolator(EASE_EMPH).start();
                        }
                    } catch (Throwable ignored) {}
                    return null;
                }
            };
            if (Build.VERSION.SDK_INT >= 34) {
                try {
                    Class<?> animCls = Class.forName("android.window.OnBackAnimationCallback");
                    mBackProxy = Proxy.newProxyInstance(animCls.getClassLoader(), new Class<?>[]{animCls}, ih);
                    mBackCbCls = animCls;
                } catch (Throwable t) {
                    mBackProxy = Proxy.newProxyInstance(cbCls.getClassLoader(), new Class<?>[]{cbCls}, ih);
                    mBackCbCls = cbCls;
                }
            } else {
                mBackProxy = Proxy.newProxyInstance(cbCls.getClassLoader(), new Class<?>[]{cbCls}, ih);
                mBackCbCls = cbCls;
            }
            int priority = 2000000;
            try {
                Class<?> dispCls = Class.forName("android.window.OnBackInvokedDispatcher");
                priority = dispCls.getField("PRIORITY_OVERLAY").getInt(null);
                Method reg = dispCls.getMethod("registerOnBackInvokedCallback", int.class, cbCls);
                reg.invoke(disp, priority, mBackProxy);
            } catch (Throwable t2) {
                disp.getClass().getMethod("registerOnBackInvokedCallback", int.class, cbCls).invoke(disp, priority, mBackProxy);
            }
            mBackDisp = disp;
        } catch (Throwable t) {
            mBackDisp = null;
            mBackProxy = null;
        }
    }

    private void unregisterBackCallback() {
        if (mBackDisp != null && mBackProxy != null && mBackCbCls != null) {
            try {
                mBackDisp.getClass().getMethod("unregisterOnBackInvokedCallback", mBackCbCls).invoke(mBackDisp, mBackProxy);
            } catch (Throwable ignored) {}
        }
        mBackDisp = null;
        mBackProxy = null;
        mBackCbCls = null;
        setTranslationX(0f);
        setScaleX(1f);
        setScaleY(1f);
        setAlpha(1f);
    }

    private static int dp(Context c, float v) { return UiScale.dp(c, v); }
}
