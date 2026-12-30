package aurabuyfix;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentCallbacks2;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** 桌面图标切换：默认（白底浅蓝音符）与深色（深灰黑底同一音符），支持自动跟随系统深色模式。
 *  自动模式仅在应用退到后台且未播放音乐时切换，切换统一使用 DONT_KILL_APP 避免杀进程。 */
public final class IconSwitch {
    private static final String PREFS = "aurabuyfix_icon";
    private static final String KEY_STYLE = "style";
    private static final String STYLE_AUTO = "auto";
    private static final String STYLE_DEFAULT = "default";
    private static final String STYLE_DARK = "dark";
    private static final String COMP_DEFAULT = "btm.m.auraplayer.LauncherDefault";
    private static final String COMP_DARK = "btm.m.auraplayer.LauncherDark";
    private static final long C_TEXT = 0xFF262238L;
    private static final long C_SUB = 0xFF7D7892L;
    private static final long C_HINT = 0xFFA49EB8L;
    private static final long C_STATUS = 0xFF4B465EL;
    private static final long C_CARD = 0xFFFFFFFFL;
    private static final long C_BTN_BG = 0xFFF0EEF6L;
    private static final long C_BORDER = 0xFFE6E2F0L;

    private static volatile Context sApp;
    private static volatile boolean sInited = false;
    private static volatile boolean sInForeground = true;
    private static volatile int sStartedActivities = 0;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private IconSwitch() {}

    public static synchronized void onAppCreate(Application app) {
        try {
            if (sInited) return;
            sInited = true;
            sApp = app.getApplicationContext();
            // 初始视为后台未确认，避免首次冷启动误触发切换
            sInForeground = false;
            app.registerComponentCallbacks(new ComponentCallbacks2() {
                @Override public void onConfigurationChanged(Configuration newConfig) {
                    MAIN.post(new Runnable() {
                        @Override public void run() { evaluate(); }
                    });
                }
                @Override public void onLowMemory() {}
                @Override public void onTrimMemory(int level) {
                    if (level >= ComponentCallbacks2.TRIM_MEMORY_UI_HIDDEN) {
                        sInForeground = false;
                        evaluate();
                    }
                }
            });
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) {}
                @Override public void onActivityStarted(Activity activity) {
                    sStartedActivities++;
                    sInForeground = true;
                }
                @Override public void onActivityResumed(Activity activity) {}
                @Override public void onActivityPaused(Activity activity) {}
                @Override public void onActivityStopped(Activity activity) {
                    sStartedActivities--;
                    if (sStartedActivities < 0) sStartedActivities = 0;
                    sInForeground = sStartedActivities > 0;
                    if (!sInForeground) {
                        MAIN.postDelayed(new Runnable() {
                            @Override public void run() {
                                if (!sInForeground) evaluate();
                            }
                        }, 600L);
                    }
                }
                @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) {}
                @Override public void onActivityDestroyed(Activity activity) {}
            });
        } catch (Throwable ignored) {}
    }

    private static SharedPreferences prefs() {
        return sApp.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static String stylePref() {
        try {
            String s = prefs().getString(KEY_STYLE, STYLE_AUTO);
            if (STYLE_DEFAULT.equals(s) || STYLE_DARK.equals(s)) return s;
        } catch (Throwable ignored) {}
        return STYLE_AUTO;
    }

    private static boolean nightNow() {
        try {
            Configuration cfg = sApp.getResources().getConfiguration();
            return (cfg.uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        } catch (Throwable t) {
            return false;
        }
    }

    private static String desiredStyleFor(String mode) {
        if (STYLE_DEFAULT.equals(mode)) return STYLE_DEFAULT;
        if (STYLE_DARK.equals(mode)) return STYLE_DARK;
        return nightNow() ? STYLE_DARK : STYLE_DEFAULT;
    }

    private static ComponentName comp(boolean dark) {
        return new ComponentName(sApp.getPackageName(), dark ? COMP_DARK : COMP_DEFAULT);
    }

    private static boolean isEnabled(PackageManager pm, ComponentName cn, boolean manifestDefault) {
        int st = pm.getComponentEnabledSetting(cn);
        if (st == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) return true;
        if (st == PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                || st == PackageManager.COMPONENT_ENABLED_STATE_DISABLED_USER
                || st == PackageManager.COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED) return false;
        return manifestDefault;
    }

    private static boolean appliedMatches(String want) {
        PackageManager pm = sApp.getPackageManager();
        boolean wantDark = STYLE_DARK.equals(want);
        return isEnabled(pm, comp(wantDark), !wantDark) && !isEnabled(pm, comp(!wantDark), wantDark);
    }

    private static boolean isMusicPlaying() {
        try {
            AudioManager am = (AudioManager) sApp.getSystemService(Context.AUDIO_SERVICE);
            return am != null && am.isMusicActive();
        } catch (Throwable t) {
            return false;
        }
    }

    private static void evaluate() {
        try {
            String want = desiredStyleFor(stylePref());
            if (appliedMatches(want)) return;
            // 自动切换严格只在应用退到后台且未播放音乐时执行，且走 DONT_KILL_APP
            if (sInForeground || sStartedActivities > 0 || isMusicPlaying()) return;
            apply(want);
        } catch (Throwable ignored) {}
    }

    private static void apply(String want) {
        PackageManager pm = sApp.getPackageManager();
        int flags = PackageManager.DONT_KILL_APP;
        // 先启用目标 alias 再禁用另一个，避免桌面短暂无图标
        if (STYLE_DARK.equals(want)) {
            pm.setComponentEnabledSetting(comp(true), PackageManager.COMPONENT_ENABLED_STATE_ENABLED, flags);
            pm.setComponentEnabledSetting(comp(false), PackageManager.COMPONENT_ENABLED_STATE_DISABLED, flags);
        } else {
            pm.setComponentEnabledSetting(comp(false), PackageManager.COMPONENT_ENABLED_STATE_ENABLED, flags);
            pm.setComponentEnabledSetting(comp(true), PackageManager.COMPONENT_ENABLED_STATE_DISABLED, flags);
        }
        try {
            prefs().edit().putString("applied", want).apply();
        } catch (Throwable ignored) {}
    }

    public static String summary() {
        String s = stylePref();
        if (STYLE_DEFAULT.equals(s)) return "默认";
        if (STYLE_DARK.equals(s)) return "深色";
        return "自动跟随系统";
    }

    public static final class RowClick implements Runnable {
        @Override public void run() {
            try { showChooser(); } catch (Throwable t) { HubEnv.toast("打开桌面图标设置失败"); }
        }
    }

    private static Context dialogCtx() {
        Context c = HubEnv.dialogContext();
        if (c instanceof Activity) return c;
        Activity a = HubEnv.topActivity();
        if (a != null) return a;
        return null;
    }

    private static LinearLayout vertical(Context c) {
        LinearLayout l = new LinearLayout(c);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private static LinearLayout.LayoutParams lpMatch(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w, h);
        lp.setMargins(l, t, r, b);
        return lp;
    }

    private static void showChooser() {
        final Context c = dialogCtx();
        if (c == null) { HubEnv.toast("请回到应用界面后再切换桌面图标"); return; }
        LinearLayout root = vertical(c);
        final String cur = stylePref();

        root.addView(optionRow(c, "自动跟随系统", "按系统深色模式切换，后台且无播放时生效",
                STYLE_AUTO.equals(cur), new OptionClick(STYLE_AUTO)));
        root.addView(optionRow(c, "默认（浅色底）", "白底浅蓝渐变音符，推荐保持桌面一致性",
                STYLE_DEFAULT.equals(cur), new OptionClick(STYLE_DEFAULT)));
        root.addView(optionRow(c, "深色（深灰底）", "深灰黑底同款音符，适配深色桌面壁纸",
                STYLE_DARK.equals(cur), new OptionClick(STYLE_DARK)));

        sChooserDialog = NativeUi.showLightDialog(c, "桌面图标", root, true);
    }

    private static volatile android.app.Dialog sChooserDialog;
    private static volatile android.app.Dialog sConfirmDialog;

    private static View optionRow(final Context c, String title, String sub, boolean selected, View.OnClickListener ol) {
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(0x10); // Gravity.CENTER_VERTICAL
        int pad = NativeUi.dp(c, 14f);
        row.setPadding(pad, NativeUi.dp(c, 12f), pad, NativeUi.dp(c, 12f));
        row.setBackground(NativeUi.boxBg(selected ? (int) C_BTN_BG : (int) C_CARD,
                NativeUi.dp(c, 14f), NativeUi.dp(c, 1f), (int) C_BORDER));

        LinearLayout tv = vertical(c);
        TextView t = NativeUi.text(c, title, 15f, (int) C_TEXT);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        TextView s = NativeUi.text(c, sub, 12.5f, (int) C_SUB);
        LinearLayout.LayoutParams tlp = lpMatch(-1, -2, 0, 0, 0, NativeUi.dp(c, 3f));
        tv.addView(t, tlp);
        tv.addView(s);
        LinearLayout.LayoutParams tvlp = new LinearLayout.LayoutParams(0, -2, 1f);
        row.addView(tv, tvlp);

        TextView mark = NativeUi.text(c, selected ? "●" : "○", 15f, (int) (selected ? C_STATUS : C_HINT));
        row.addView(mark, new LinearLayout.LayoutParams(-2, -2));
        row.setOnClickListener(ol);
        row.setLayoutParams(lpMatch(-1, -2, 0, 0, 0, NativeUi.dp(c, 10f)));
        return row;
    }

    private static final class OptionClick implements View.OnClickListener {
        private final String mode;
        OptionClick(String m) { mode = m; }
        @Override public void onClick(View v) {
            Context c = dialogCtx();
            try { if (sChooserDialog != null) sChooserDialog.dismiss(); } catch (Throwable ignored) {}
            try { prefs().edit().putString(KEY_STYLE, mode).apply(); } catch (Throwable ignored) {}
            final String want = desiredStyleFor(mode);
            if (appliedMatches(want)) {
                HubEnv.toast("已设为" + ("auto".equals(mode) ? "自动跟随系统" : (STYLE_DARK.equals(mode) ? "深色" : "默认")));
                return;
            }
            if (c != null) showConfirm(c, want);
            else apply(want);
        }
    }

    private static void showConfirm(final Context ctx, final String want) {
        sConfirmDialog = NativeUi.showLightDialog(ctx, "切换桌面图标", buildConfirmBody(ctx, want), false);
    }

    private static LinearLayout buildConfirmBody(final Context ctx, final String want) {
        LinearLayout root = vertical(ctx);
        TextView msg = NativeUi.text(ctx, "切换后应用会被重新加载，正在播放的音乐会中断。确认切换？", 14.5f, 0xFF262238);
        msg.setLineSpacing(NativeUi.dp(ctx, 4f), 1.1f);
        root.addView(msg, lpMatch(-1, -2, 0, 0, 0, NativeUi.dp(ctx, 18f)));

        LinearLayout btns = new LinearLayout(ctx);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        btns.setGravity(0x800005 | 0x10);
        Button cancel = NativeUi.pillBtn(ctx, "取消");
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (sConfirmDialog != null) sConfirmDialog.dismiss();
            }
        });
        Button ok = NativeUi.pillBtn(ctx, "确认切换");
        ok.setTypeface(Typeface.DEFAULT_BOLD);
        ok.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    apply(want);
                    if (sConfirmDialog != null) sConfirmDialog.dismiss();
                    HubEnv.toast("已切换桌面图标，桌面可能稍后刷新");
                } catch (Throwable t) {
                    if (sConfirmDialog != null) sConfirmDialog.dismiss();
                    HubEnv.toast("切换失败，请重试");
                }
            }
        });
        btns.addView(cancel, lpMatch(-2, -2, 0, 0, NativeUi.dp(ctx, 10f), 0));
        btns.addView(ok, lpMatch(-2, -2, 0, 0, 0, 0));
        root.addView(btns, lpMatch(-1, -2, 0, 0, 0, 0));
        return root;
    }
}
