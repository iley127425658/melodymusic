package aurabuyfix;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;

public final class AdvancedSettingsPage {
    private static final String TAG = "AdvSettings";
    private static volatile Object sNav = null;

    private static final String[] DUR_LABELS = new String[]{"短", "标准", "长"};
    private static final String[] STR_LABELS = new String[]{"柔和", "鲜明"};

    private AdvancedSettingsPage() {
    }

    public static void renderMain(Object navObj, Object composerObj) {
        renderMain(navObj, composerObj, null);
    }

    /**
     * Entry point from aw.smali (route "advanced_settings").
     * Renders a native grouped-settings page (styled like the app's settings subpages) inside the
     * host page content slot via Compose AndroidView.
     */
    public static void renderMain(Object navObj, Object composerObj, Object padObj) {
        renderMain(navObj, padObj, null, composerObj);
    }

    public static void renderMain(final Object navObj, Object padObj, final Object onBackLc2, Object composerObj) {
        try {
            SettingsModPatch.ensureHostRefl();
            SettingsModPatch.setShizukuOnly(false);
        } catch (Throwable ignored) {}
        if (navObj != null) {
            sNav = navObj;
            try { SettingsModPatch.saveHomeNav(navObj); } catch (Throwable ignored) {}
        } else {
            try {
                Object saved = SettingsModPatch.getSavedNav();
                if (saved != null) sNav = saved;
            } catch (Throwable ignored) {}
        }
        if (composerObj == null) return;
        final Object comp = composerObj;
        try {
            CRef.group(comp, 0x6b510099, new CRef.Body() {
                @Override public void run() {
                    renderNativeView(comp, padObj);
                }
            });
        } catch (Throwable t) {
            Log.e(TAG, "renderMain err", t);
        }
    }

    // Legacy signatures kept in case any smali still references them.
    public static void renderShizukuRoute(Object composerObj) {
        renderMain(sNav, composerObj, null);
    }

    public static void renderShizukuRoute(Object composerObj, Object padObj) {
        renderMain(sNav, composerObj, padObj);
    }

    private static void renderNativeView(final Object comp, final Object padObj) {
        try {
            Object factory = CRef.f1(new CRef.Cb1() {
                @Override public Object run(Object ctxObj) {
                    try {
                        View v = buildPageView(ctxObj, padObj);
                        if (v != null) return v;
                    } catch (Throwable t) {
                        Log.w(TAG, "buildPageView err: " + t);
                    }
                    try {
                        if (ctxObj instanceof Context) return new View((Context) ctxObj);
                    } catch (Throwable ignored) {}
                    return null;
                }
            });
            Object updater = CRef.f1(new CRef.Cb1() {
                @Override public Object run(Object obj) {
                    return CRef.unit();
                }
            });
            CRef.androidView(factory, CRef.fillMaxS(1f), updater, comp, 0);
        } catch (Throwable t) {
            Log.w(TAG, "renderNativeView err: " + t);
        }
    }

    // ---------------- Native page builder ----------------

    private static final class Palette {
        int bg, card, title, sub, group, chev, blue, knob, trackOff;
    }

    private static Palette palette(boolean dark) {
        Palette p = new Palette();
        if (dark) {
            p.bg = 0xFF000000;
            p.card = 0xFF1C1C1E;
            p.title = 0xFFF5F5F7;
            p.sub = 0xFF98989F;
            p.group = 0xFF8D8D96;
            p.chev = 0xFF6E6E73;
            p.blue = 0xFF3482FF;
            p.knob = 0xFFFFFFFF;
            p.trackOff = 0xFF3A3A3C;
        } else {
            p.bg = 0xFFF3F3F7;
            p.card = 0xFFFFFFFF;
            p.title = 0xFF111111;
            p.sub = 0xFF626262;
            p.group = 0xFF8A8EA5;
            p.chev = 0xFF959595;
            p.blue = 0xFF3482FF;
            p.knob = 0xFFFFFFFF;
            p.trackOff = 0xFFE8E8E8;
        }
        return p;
    }

    private static int dp(float density, float v) {
        return Math.round(density * v);
    }

    private static int dp(Context ctx, float v) {
        return dp(ctx.getResources().getDisplayMetrics().density, v);
    }

    private static int dpCtx(Context ctx, float v) {
        return dp(ctx, v);
    }

    private static Activity findActivity(Context c) {
        int guard = 0;
        while (c != null && guard++ < 16) {
            if (c instanceof Activity) return (Activity) c;
            if (!(c instanceof android.content.ContextWrapper)) return null;
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    private static View buildPageView(Object ctxObj, Object padObj) {
        if (!(ctxObj instanceof Context)) return null;
        Context rawCtx = (Context) ctxObj;
        Activity act = findActivity(rawCtx);
        if (act == null) {
            try { act = (Activity) Class.forName("aurabuyfix.HubEnv").getMethod("topActivity").invoke(null, new Object[0]); } catch (Throwable ignored) {}
        }
        final Context ctx = act != null ? (Context) act : rawCtx;
        final float d = ctx.getResources().getDisplayMetrics().density;
        boolean dark = false;
        try {
            dark = (ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                    == Configuration.UI_MODE_NIGHT_YES;
        } catch (Throwable ignored) {}
        final Palette c = palette(dark);

        ScrollView sv = new ScrollView(ctx);
        sv.setFillViewport(true);
        sv.setBackgroundColor(c.bg);
        sv.setVerticalScrollBarEnabled(false);
        sv.setClipToPadding(false);
        sv.setPadding(0, dp(d, 2f), 0, dp(d, 28f));
        applyContentPadding(sv, ctx, padObj);

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        sv.addView(root, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---- 性能与功耗 ----
        addGroupTitle(root, ctx, c, "性能与功耗", 6f);
        LinearLayout perfCard = addCard(root, ctx, c);
        addToggleRow(perfCard, ctx, c, "强制高刷新率",
                "开启后优先使用设备最高刷新率，立即应用到当前窗口",
                SettingsModPatch.readBoolPref("high_refresh_rate_enabled", true),
                new NativeSwitch.OnChange() {
                    @Override public void onChanged(boolean v) {
                        SettingsModPatch.writeBoolPref("high_refresh_rate_enabled", v);
                        applyHighRefresh(v);
                    }
                });
        addToggleRow(perfCard, ctx, c, "后台功耗与内存自适应",
                "切到后台或锁屏时暂停动态封面与陀螺仪采样，智能收拢封面缓存",
                SettingsModPatch.readBoolPref("bg_power_adapt_enabled", true),
                new NativeSwitch.OnChange() {
                    @Override public void onChanged(boolean v) {
                        SettingsModPatch.writeBoolPref("bg_power_adapt_enabled", v);
                    }
                });

        // ---- 混音 ----
        addGroupTitle(root, ctx, c, "混音", 18f);
        LinearLayout mixCard = addCard(root, ctx, c);
        addToggleRow(mixCard, ctx, c, "智能混音",
                "统一开关智能混音增强、响度保护与交叉淡化",
                mixMergedOn(),
                new NativeSwitch.OnChange() {
                    @Override public void onChanged(boolean v) {
                        SettingsModPatch.writeBoolPref("auramix_v3_enabled", v);
                        SettingsModPatch.writeBoolPref("auramix_v3_gain", v);
                        SettingsModPatch.writeBoolPref("mix_xfade_enabled", v);
                    }
                });
        final LinearLayout[] mixRowRef = new LinearLayout[1];
        mixRowRef[0] = addClickRow(mixCard, ctx, c, "混音参数", mixSummaryText(),
                new Runnable() {
                    @Override public void run() {
                        showMixDialog(null, new Runnable() {
                            @Override public void run() {
                                refreshMixSummary(mixRowRef[0]);
                            }
                        });
                    }
                });

        // ---- 诊断与调试 ----
        addGroupTitle(root, ctx, c, "诊断与调试", 18f);
        LinearLayout diagCard = addCard(root, ctx, c);
        addClickRow(diagCard, ctx, c, "Shizuku 限制绕过（可选）", "Shizuku 权限与绕过模式设置",
                navRunnable("advanced_shizuku_settings"));
        addClickRow(diagCard, ctx, c, "性能统计", "查看帧率、全局卡顿、音频、内存与温控数据",
                navRunnable("performance_monitor"));
        addClickRow(diagCard, ctx, c, "崩溃日志", "查看与导出应用崩溃日志",
                navRunnable("crash_logs"));
        addClickRow(diagCard, ctx, c, "诊断与导出", "诊断信息查看与设置导入导出",
                navRunnable("diagnostics"));
        addClickRow(diagCard, ctx, c, "复制 OOBE 诊断日志", "复制 OOBE 生命周期追踪与崩溃栈到剪贴板",
                copyOobeDiagRunnable(ctx));

        FrameLayout box = new FrameLayout(ctx);
        box.setBackgroundColor(c.bg);
        box.setLayoutParams(new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        box.addView(sv, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return box;
    }


    private static void applyContentPadding(View sv, Context ctx, Object padObj) {
        float topDp = 158f;
        float bottomDp = 108f;
        try {
            if (padObj != null) {
                try {
                    java.lang.reflect.Method md = padObj.getClass().getMethod("d");
                    md.setAccessible(true);
                    Object tv = md.invoke(padObj);
                    if (tv instanceof Number) {
                        float f = ((Number) tv).floatValue();
                        if (f > topDp && f <= 400f) topDp = f;
                    }
                } catch (Throwable t1) {
                    Log.w(TAG, "pad top reflect fail: " + t1);
                }
                try {
                    java.lang.reflect.Method ma = padObj.getClass().getMethod("a");
                    ma.setAccessible(true);
                    Object bv = ma.invoke(padObj);
                    if (bv instanceof Number) {
                        float f = ((Number) bv).floatValue();
                        if (f >= 24f && f <= 360f) bottomDp = f;
                    }
                } catch (Throwable t2) {
                    Log.w(TAG, "pad bottom reflect fail: " + t2);
                }
            }
        } catch (Throwable ignored) {}
        int topPx = dp(ctx, topDp) + dp(ctx, 6f);
        int bottomPx = Math.max(dp(ctx, bottomDp), dp(ctx, 88f));
        Log.i(TAG, "applyContentPadding topDp=" + topDp + " bottomDp=" + bottomDp + " topPx=" + topPx);
        sv.setPadding(0, topPx, 0, bottomPx);
    }


    private static Runnable copyOobeDiagRunnable(final Context ctx) {
        return new Runnable() {
            @Override public void run() {
                try { OobeCrashShield.copyToClipboard(ctx); } catch (Throwable t) { Log.w(TAG, "copyOobeDiag err", t); }
            }
        };
    }

    private static void applyHighRefresh(boolean v) {
        try {
            Class.forName("aurabuyfix.HighRefreshRate").getMethod("setEnabled", boolean.class)
                    .invoke(null, new Object[]{Boolean.valueOf(v)});
            return;
        } catch (Throwable t) {
            Log.w(TAG, "HighRefreshRate.setEnabled failed, fallback", t);
        }
        try {
            SettingsModPatch.writeBoolPref("high_refresh_rate_enabled", v);
            Object actObj = Class.forName("aurabuyfix.HubEnv").getMethod("topActivity").invoke(null, new Object[0]);
            if (actObj instanceof Activity) {
                Class.forName("aurabuyfix.HighRefreshRate").getMethod("applyTo", Activity.class)
                        .invoke(null, new Object[]{actObj});
            }
        } catch (Throwable t) {
            Log.w(TAG, "applyHighRefresh fallback err", t);
        }
    }

    private static boolean mixMergedOn() {
        try {
            return SettingsModPatch.readBoolPref("auramix_v3_enabled", true)
                    && SettingsModPatch.readBoolPref("auramix_v3_gain", true)
                    && SettingsModPatch.readBoolPref("mix_xfade_enabled", true);
        } catch (Throwable t) {
            return true;
        }
    }

    private static String mixSummaryText() {
        int durIdx = 1;
        int strIdx = 0;
        try {
            durIdx = SettingsModPatch.readIntPref("mix_xfade_duration", 1);
            strIdx = SettingsModPatch.readIntPref("mix_xfade_strength", 0);
        } catch (Throwable ignored) {}
        if (durIdx < 0 || durIdx >= DUR_LABELS.length) durIdx = 1;
        if (strIdx < 0 || strIdx >= STR_LABELS.length) strIdx = 0;
        return DUR_LABELS[durIdx] + " · " + STR_LABELS[strIdx];
    }

    private static Runnable navRunnable(final String route) {
        return new Runnable() {
            @Override public void run() {
                try {
                    Object nav = sNav != null ? sNav : SettingsModPatch.getSavedNav();
                    SettingsModPatch.navigate(nav, route);
                } catch (Throwable t) {
                    Log.w(TAG, "nav " + route + " err: " + t);
                }
            }
        };
    }

    private static void addGroupTitle(LinearLayout root, Context ctx, Palette c, String text, float topDp) {
        float d = ctx.getResources().getDisplayMetrics().density;
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        tv.setTextColor(c.group);
        tv.setIncludeFontPadding(false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = dp(d, 22f);
        lp.rightMargin = dp(d, 16f);
        lp.topMargin = dp(d, topDp);
        lp.bottomMargin = dp(d, 8f);
        root.addView(tv, lp);
    }

    private static LinearLayout addCard(LinearLayout root, Context ctx, Palette c) {
        float d = ctx.getResources().getDisplayMetrics().density;
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(c.card);
        gd.setCornerRadius(d * 16f);
        card.setBackground(gd);
        try { card.setClipToOutline(true); } catch (Throwable ignored) {}
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = dp(d, 16f);
        lp.rightMargin = dp(d, 16f);
        root.addView(card, lp);
        return card;
    }

    private static LinearLayout makeTexts(Context ctx, Palette c, String title, String sub) {
        float d = ctx.getResources().getDisplayMetrics().density;
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        TextView tv = new TextView(ctx);
        tv.setText(title);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        tv.setTextColor(c.title);
        tv.setIncludeFontPadding(false);
        col.addView(tv, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (sub != null && sub.length() > 0) {
            TextView sv = new TextView(ctx);
            sv.setText(sub);
            sv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            sv.setTextColor(c.sub);
            sv.setIncludeFontPadding(false);
            sv.setLineSpacing(dp(d, 3f), 1f);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(d, 4f);
            col.addView(sv, slp);
        }
        return col;
    }

    private static void applyRowBg(View row, Context ctx) {
        try {
            TypedValue tv = new TypedValue();
            if (ctx.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)) {
                row.setBackgroundResource(tv.resourceId);
            }
        } catch (Throwable ignored) {}
    }

    private static void addToggleRow(LinearLayout card, Context ctx, Palette c, String title, String sub,
                                     boolean checked, final NativeSwitch.OnChange onChange) {
        final float d = ctx.getResources().getDisplayMetrics().density;
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(d, 16f), dp(d, 12f), dp(d, 16f), dp(d, 12f));
        applyRowBg(row, ctx);
        LinearLayout texts = makeTexts(ctx, c, title, sub);
        row.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final NativeSwitch sw = new NativeSwitch(ctx, d, c.blue, c.trackOff, c.knob, checked);
        sw.setOnChange(onChange);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(dp(d, 50f), dp(d, 28f));
        slp.leftMargin = dp(d, 12f);
        row.addView(sw, slp);
        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                sw.toggle();
            }
        });
        card.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private static LinearLayout addClickRow(LinearLayout card, Context ctx, Palette c, String title, String sub,
                                            final Runnable action) {
        final float d = ctx.getResources().getDisplayMetrics().density;
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(d, 16f), dp(d, 12f), dp(d, 14f), dp(d, 12f));
        applyRowBg(row, ctx);
        LinearLayout texts = makeTexts(ctx, c, title, sub);
        row.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView chev = new TextView(ctx);
        chev.setText("›");
        chev.setTextSize(TypedValue.COMPLEX_UNIT_SP, 24f);
        chev.setTextColor(c.chev);
        chev.setIncludeFontPadding(false);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.leftMargin = dp(d, 8f);
        row.addView(chev, clp);
        if (action != null) {
            row.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try { action.run(); } catch (Throwable ignored) {}
                }
            });
        }
        card.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return row;
    }

    private static void refreshMixSummary(LinearLayout row) {
        try {
            if (row == null) return;
            View texts = row.getChildAt(0);
            if (texts instanceof LinearLayout && ((LinearLayout) texts).getChildCount() > 1) {
                View sv = ((LinearLayout) texts).getChildAt(1);
                if (sv instanceof TextView) ((TextView) sv).setText(mixSummaryText());
            }
        } catch (Throwable ignored) {}
    }

    /** Lightweight rounded switch matching the app's Material3 settings toggles. */
    private static final class NativeSwitch extends View {
        interface OnChange {
            void onChanged(boolean checked);
        }

        private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint knobPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final float d;
        private final int colOn;
        private final int colOff;
        private final int colKnob;
        private boolean checked;
        private float t;
        private ValueAnimator anim;
        private OnChange onChange;

        NativeSwitch(Context ctx, float density, int on, int off, int knob, boolean checked) {
            super(ctx);
            this.d = density;
            this.colOn = on;
            this.colOff = off;
            this.colKnob = knob;
            this.checked = checked;
            this.t = checked ? 1f : 0f;
            setClickable(true);
        }

        void setOnChange(OnChange cb) {
            this.onChange = cb;
        }

        void toggle() {
            performClick();
            setCheckedInternal(!this.checked);
            if (this.onChange != null) {
                try { this.onChange.onChanged(this.checked); } catch (Throwable ignored) {}
            }
        }

        private void setCheckedInternal(boolean v) {
            if (this.checked == v) return;
            this.checked = v;
            animateTo(v ? 1f : 0f);
        }

        private void animateTo(float target) {
            try {
                if (this.anim != null) this.anim.cancel();
                ValueAnimator a = ValueAnimator.ofFloat(this.t, target);
                a.setDuration(170L);
                a.setInterpolator(new android.view.animation.DecelerateInterpolator());
                a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override public void onAnimationUpdate(ValueAnimator an) {
                        Object v = an.getAnimatedValue();
                        if (v instanceof Float) NativeSwitch.this.t = ((Float) v).floatValue();
                        NativeSwitch.this.invalidate();
                    }
                });
                this.anim = a;
                a.start();
            } catch (Throwable th) {
                this.t = target;
                invalidate();
            }
        }

        @Override protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(Math.round(this.d * 50f), Math.round(this.d * 28f));
        }

        @Override protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f) return;
            float r = h / 2f;
            this.trackPaint.setStyle(Paint.Style.FILL);
            this.trackPaint.setColor(blend(this.colOff, this.colOn, this.t));
            this.rect.set(0f, 0f, w, h);
            canvas.drawRoundRect(this.rect, r, r, this.trackPaint);
            float kr = r - this.d * 2f;
            float kx = r + (w - 2f * r) * this.t;
            this.knobPaint.setStyle(Paint.Style.FILL);
            this.knobPaint.setColor(this.colKnob);
            canvas.drawCircle(kx, r, kr, this.knobPaint);
        }

        private static int blend(int a, int b, float f) {
            if (f <= 0f) return a;
            if (f >= 1f) return b;
            int ar = (a >> 16) & 0xff, ag = (a >> 8) & 0xff, ab = a & 0xff;
            int br = (b >> 16) & 0xff, bg = (b >> 8) & 0xff, bb = b & 0xff;
            int rr = Math.round(ar + (br - ar) * f);
            int gg = Math.round(ag + (bg - ag) * f);
            int bl = Math.round(ab + (bb - ab) * f);
            return 0xFF000000 | (rr << 16) | (gg << 8) | bl;
        }

        @Override public boolean onTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) return true;
            if (action == MotionEvent.ACTION_UP) {
                if (e.getX() >= 0f && e.getX() <= getWidth() && e.getY() >= 0f && e.getY() <= getHeight()) {
                    toggle();
                }
                return true;
            }
            if (action == MotionEvent.ACTION_CANCEL) return true;
            return super.onTouchEvent(e);
        }

        @Override public boolean performClick() {
            super.performClick();
            return true;
        }
    }

    // ---------------- Mix dialog (native light style) ----------------

    private static void showMixDialog(Object ignored) {
        showMixDialog(ignored, null);
    }

    private static void showMixDialog(Object ignored, final Runnable onDismiss) {
        Context ctx = null;
        try {
            Object act = Class.forName("aurabuyfix.HubEnv").getMethod("topActivity").invoke(null, new Object[0]);
            if (isUsableActivity(act)) ctx = (Context) act;
        } catch (Throwable ignored1) {}
        if (ctx == null && ignored instanceof Context) ctx = (Context) ignored;
        if (ctx == null) {
            try {
                Object dc = Class.forName("aurabuyfix.HubEnv").getMethod("dialogContext").invoke(null, new Object[0]);
                if (dc instanceof Context) ctx = (Context) dc;
            } catch (Throwable ignored2) {}
        }
        if (ctx == null) {
            Log.w(TAG, "showMixDialog: no context");
            return;
        }

        final Context fCtx = ctx;
        final int durCurInit = clampIndex(SettingsModPatch.readIntPref("mix_xfade_duration", 1), DUR_LABELS.length, 1);
        final int strCurInit = clampIndex(SettingsModPatch.readIntPref("mix_xfade_strength", 0), STR_LABELS.length, 0);
        final int[] durSel = new int[]{durCurInit};
        final int[] strSel = new int[]{strCurInit};

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // Group 1 card: 混音过渡时长
        LinearLayout cardDur = buildOptionCard(ctx, root, "混音过渡时长", 0f);
        LinearLayout rowDur = buildPillRow(ctx, cardDur);
        final TextView[] durPills = new TextView[DUR_LABELS.length];
        for (int i = 0; i < DUR_LABELS.length; i++) {
            final int idx = i;
            TextView tv = buildOptionPill(ctx, DUR_LABELS[i], rowDur, i < DUR_LABELS.length - 1);
            tv.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    durSel[0] = idx;
                    try { SettingsModPatch.writeIntPref("mix_xfade_duration", idx); } catch (Throwable ignored) {}
                    stylePills(durPills, durSel[0]);
                }
            });
            durPills[i] = tv;
        }
        stylePills(durPills, durSel[0]);

        // Group 2 card: 混音淡化强度
        LinearLayout cardStr = buildOptionCard(ctx, root, "混音淡化强度", 12f);
        LinearLayout rowStr = buildPillRow(ctx, cardStr);
        final TextView[] strPills = new TextView[STR_LABELS.length];
        for (int i = 0; i < STR_LABELS.length; i++) {
            final int idx = i;
            TextView tv = buildOptionPill(ctx, STR_LABELS[i], rowStr, i < STR_LABELS.length - 1);
            tv.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    strSel[0] = idx;
                    try { SettingsModPatch.writeIntPref("mix_xfade_strength", idx); } catch (Throwable ignored) {}
                    stylePills(strPills, strSel[0]);
                }
            });
            strPills[i] = tv;
        }
        stylePills(strPills, strSel[0]);

        // Bottom hint row with neutral pill "完成" button (native light pill, dark text, no theme green/blue)
        LinearLayout foot = new LinearLayout(ctx);
        foot.setOrientation(LinearLayout.HORIZONTAL);
        foot.setGravity(Gravity.CENTER_VERTICAL | Gravity.RIGHT);
        TextView done = new TextView(ctx);
        done.setText("完成");
        done.setTextSize(14.5f);
        done.setGravity(Gravity.CENTER);
        done.setTypeface(Typeface.DEFAULT_BOLD);
        done.setTextColor(0xFF262238);
        GradientDrawable doneBg = new GradientDrawable();
        doneBg.setColor(0xFFF0EEF6);
        doneBg.setCornerRadius(dpCtx(ctx, 20f));
        done.setBackground(doneBg);
        done.setClickable(true);
        final Dialog[] dlgRef = new Dialog[1];
        done.setOnTouchListener(new View.OnTouchListener() {
            @Override public boolean onTouch(View v, MotionEvent e) {
                int a = e.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) v.setAlpha(0.78f);
                else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) v.setAlpha(1f);
                return false;
            }
        });
        done.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {

                try { if (dlgRef[0] != null) dlgRef[0].dismiss(); } catch (Throwable ignored) {}
            }
        });
        LinearLayout.LayoutParams doneLp = new LinearLayout.LayoutParams(dpCtx(ctx, 84f), dpCtx(ctx, 38f));
        doneLp.topMargin = dpCtx(ctx, 16f);
        foot.addView(done, doneLp);
        root.addView(foot, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        Runnable dismissCb = new Runnable() {
            @Override public void run() {
                if (onDismiss != null) {
                    try { onDismiss.run(); } catch (Throwable ignored) {}
                }
            }
        };
        android.app.Dialog shown = null;
        try {
            shown = MotionDialogShell.show5(fCtx, "混音参数", root, false, dismissCb);
        } catch (Throwable t) {
            Log.w(TAG, "MotionDialogShell.show5 failed, fallback: " + t);
            shown = null;
        }
        if (shown == null) {
            shown = showFallbackLightDialog(fCtx, "混音参数", root, dismissCb);
        }
        dlgRef[0] = shown;
    }

    private static boolean isUsableActivity(Object o) {
        try {
            if (!(o instanceof Activity)) return false;
            Activity a = (Activity) o;
            if (a.isFinishing() || a.isDestroyed()) return false;
            if (a.getWindow() == null) return false;
            View dv = a.getWindow().getDecorView();
            return dv != null && dv.isAttachedToWindow() && dv.getWindowToken() != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static int clampIndex(int v, int len, int def) {
        return (v >= 0 && v < len) ? v : def;
    }

    private static LinearLayout buildOptionCard(Context ctx, LinearLayout parent, String label, float topDp) {
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dpCtx(ctx, 14f), dpCtx(ctx, 12f), dpCtx(ctx, 14f), dpCtx(ctx, 14f));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFFFFFFFF);
        bg.setCornerRadius(dpCtx(ctx, 16f));
        bg.setStroke(Math.max(1, dpCtx(ctx, 1f)), 0xFFE6E2F0);
        card.setBackground(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dpCtx(ctx, topDp);
        parent.addView(card, lp);

        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextSize(12.5f);
        tv.setTextColor(0xFF7D7892);
        card.addView(tv);
        return card;
    }

    private static LinearLayout buildPillRow(Context ctx, LinearLayout card) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dpCtx(ctx, 10f);
        card.addView(row, lp);
        return row;
    }

    private static TextView buildOptionPill(Context ctx, String text, LinearLayout row, boolean marginEnd) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(14.5f);
        tv.setGravity(Gravity.CENTER);
        tv.setClickable(true);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dpCtx(ctx, 40f), 1f);
        if (marginEnd) lp.rightMargin = dpCtx(ctx, 8f);
        row.addView(tv, lp);
        return tv;
    }

    private static void stylePills(TextView[] pills, int selectedIdx) {
        if (pills == null) return;
        Context ctx = pills.length > 0 && pills[0] != null ? pills[0].getContext() : null;
        for (int i = 0; i < pills.length; i++) {
            TextView tv = pills[i];
            if (tv == null) continue;
            boolean sel = (i == selectedIdx);
            tv.setTextColor(sel ? 0xFF262238 : 0xFF7D7892);
            tv.setTypeface(sel ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dpCtx(ctx, 20f));
            if (sel) {
                bg.setColor(0xFFF0EEF6);
                bg.setStroke(Math.max(1, dpCtx(ctx, 1.5f)), 0xFF262238);
            } else {
                bg.setColor(0xFFFFFFFF);
                bg.setStroke(Math.max(1, dpCtx(ctx, 1f)), 0xFFE6E2F0);
            }
            tv.setBackground(bg);
        }
    }

    private static android.app.Dialog showFallbackLightDialog(Context ctx, String title, LinearLayout content, Runnable onDismiss) {
        try {
            final android.app.Dialog dlg = new android.app.Dialog(ctx);
            dlg.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
            dlg.setCancelable(true);
            dlg.setCanceledOnTouchOutside(true);
            LinearLayout wrap = new LinearLayout(ctx);
            wrap.setOrientation(LinearLayout.VERTICAL);
            wrap.setPadding(dpCtx(ctx, 20f), dpCtx(ctx, 18f), dpCtx(ctx, 20f), dpCtx(ctx, 18f));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xFFFBF9FF);
            bg.setCornerRadius(dpCtx(ctx, 26f));
            wrap.setBackground(bg);
            TextView tvTitle = new TextView(ctx);
            tvTitle.setText(title);
            tvTitle.setTextSize(17.5f);
            tvTitle.setTypeface(Typeface.DEFAULT_BOLD);
            tvTitle.setTextColor(0xFF262238);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tlp.bottomMargin = dpCtx(ctx, 10f);
            wrap.addView(tvTitle, tlp);
            wrap.addView(content, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            dlg.setContentView(wrap);
            if (onDismiss != null) {
                dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
                    @Override public void onDismiss(DialogInterface dialog) {
                        try { onDismiss.run(); } catch (Throwable ignored) {}
                    }
                });
            }
            android.view.Window w = dlg.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
            }
            dlg.show();
            if (w != null) {
                int sw = ctx.getResources().getDisplayMetrics().widthPixels;
                w.setLayout(Math.min(dpCtx(ctx, 356f), sw - dpCtx(ctx, 36f)), ViewGroup.LayoutParams.WRAP_CONTENT);
                try { w.setDimAmount(0.32f); w.addFlags(2); } catch (Throwable ignored) {}
            }
            return dlg;
        } catch (Throwable t) {
            Log.e(TAG, "showFallbackLightDialog failed", t);
            return null;
        }
    }
}