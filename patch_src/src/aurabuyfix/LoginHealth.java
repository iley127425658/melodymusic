package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/** Login session persistence sampling, scene-based expiry prompt and 20-entry local health log. */
public final class LoginHealth {
    private static final String SP_NAME = "aura.login_health";
    private static final String[] PLATS = {"qq", "kugou", "netease"};
    private static final long[] sLastSignalMs = new long[3];
    private static final long[] sLastPopupMs = new long[3];
    private static volatile boolean sSamplingStarted = false;
    private static volatile int sOpenDialogIdx = -1;

    private LoginHealth() {}

    private static int idxOf(String plat) {
        if ("qq".equals(plat)) return 0;
        if ("kugou".equals(plat)) return 1;
        if ("netease".equals(plat)) return 2;
        return -1;
    }

    private static String dispName(int idx) {
        return idx == 0 ? "QQ 音乐" : (idx == 1 ? "酷狗概念版" : "网易云音乐");
    }

    private static SharedPreferences sp() {
        Context c = HubEnv.appContext();
        return c == null ? null : c.getSharedPreferences(SP_NAME, Context.MODE_PRIVATE);
    }

    public static boolean isLoggedInSafe(String plat) {
        try {
            Method m = Class.forName("aurabuyfix.LoginGuard").getMethod("isLoggedIn", String.class);
            Object r = m.invoke(null, plat);
            return r instanceof Boolean && ((Boolean) r).booleanValue();
        } catch (Throwable t) { return false; }
    }

    public static void startSampling() {
        if (sSamplingStarted) return;
        synchronized (LoginHealth.class) {
            if (sSamplingStarted) return;
            sSamplingStarted = true;
        }
        try {
            ScheduledExecutorService ex = Executors.newSingleThreadScheduledExecutor(new java.util.concurrent.ThreadFactory() {
                @Override public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "LoginHealthSampler");
                    t.setDaemon(true);
                    return t;
                }
            });
            ex.scheduleWithFixedDelay(new Runnable() {
                @Override public void run() { sampleAll(); }
            }, 5, 40, TimeUnit.SECONDS);
        } catch (Throwable ignored) {}
    }

    private static void sampleAll() {
        try {
            SharedPreferences p = sp();
            if (p == null) return;
            long now = System.currentTimeMillis();
            SharedPreferences.Editor ed = p.edit();
            boolean dirty = false;
            for (int i = 0; i < PLATS.length; i++) {
                boolean ok = isLoggedInSafe(PLATS[i]);
                if (ok) {
                    ed.putLong("last_ok_" + PLATS[i], now);
                    ed.putBoolean("expired_" + PLATS[i], false);
                    dirty = true;
                }
            }
            if (dirty) ed.apply();
        } catch (Throwable ignored) {}
    }

    public static void noteAuthRequiredKey(String key) {
        try {
            if (key == null) return;
            if (key.contains("qq")) handleSignal(0, "歌单数据校验");
            else if (key.contains("netease") || key.equals("login_required")) handleSignal(2, "歌单数据校验");
        } catch (Throwable ignored) {}
    }

    public static void onLoginRequiredText(String text) {
        try {
            if (text == null) return;
            String t = text;
            if (t.contains("酷狗") || t.toLowerCase().contains("kugou")) handleSignal(1, "酷狗歌单页提示登录");
            else if (t.contains("网易") || t.toLowerCase().contains("netease")) handleSignal(2, "网易云歌单页提示登录");
            else if (t.contains("QQ") || t.contains("qq")) handleSignal(0, "QQ 音乐页面提示登录");
        } catch (Throwable ignored) {}
    }

    private static void handleSignal(final int idx, final String scene) {
        try {
            long now = System.currentTimeMillis();
            synchronized (sLastSignalMs) {
                if (now - sLastSignalMs[idx] < 6000L) return;
                sLastSignalMs[idx] = now;
            }
            sampleAll();
            // Re-check cached local cookie state first to avoid false positives.
            boolean logged = isLoggedInSafe(PLATS[idx]);
            SharedPreferences p = sp();
            if (logged) {
                if (p != null) p.edit().putBoolean("expired_" + PLATS[idx], false).apply();
                return;
            }
            appendLog(idx, scene + " · 未检测到有效登录态");
            if (p != null) p.edit().putBoolean("expired_" + PLATS[idx], true).apply();
            long lastOk = p == null ? 0L : p.getLong("last_ok_" + PLATS[idx], 0L);
            long dismissUntil = p == null ? 0L : p.getLong("dismiss_until_" + PLATS[idx], 0L);
            // Only prompt users who actually had a session before (not pure tourists).
            if (lastOk <= 0L) return;
            if (now < dismissUntil || now - sLastPopupMs[idx] < 90_000L) return;
            sLastPopupMs[idx] = now;
            final Context ctx = HubEnv.dialogContext();
            if (ctx == null) return;
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override public void run() {
                    showExpireDialog(ctx, idx, false);
                }
            });
        } catch (Throwable ignored) {}
    }

    public static void showExpireDialog(final Context ctx, final int idx, boolean forceTest) {
        try {
            if (!forceTest && sOpenDialogIdx == idx) return;
            final Dialog[] holder = new Dialog[1];
            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);

            TextView body = NativeUi.text(ctx, dispName(idx) + " 的登录状态已失效。\n\n"
                    + "在线歌曲仍可正常播放；查看我的歌单、收藏或云端同步前，请重新完成登录。", 14f, NativeUi.C_TEXT);
            root.addView(body);

            LinearLayout btns = new LinearLayout(ctx);
            btns.setOrientation(LinearLayout.HORIZONTAL);
            Button bRelogin = NativeUi.pillBtn(ctx, "重新登录");
            Button bOk = NativeUi.pillBtn(ctx, "知道了");
            bRelogin.setBackground(NativeUi.boxBg(NativeUi.C_CARD, NativeUi.dp(ctx, 20), NativeUi.dp(ctx, 1), NativeUi.C_BORDER));
            bRelogin.setTypeface(null, 1);

            LinearLayout.LayoutParams l1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            l1.topMargin = NativeUi.dp(ctx, 16);
            l1.rightMargin = NativeUi.dp(ctx, 6);
            btns.addView(bRelogin, l1);
            LinearLayout.LayoutParams l2 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            l2.topMargin = NativeUi.dp(ctx, 16);
            l2.leftMargin = NativeUi.dp(ctx, 6);
            btns.addView(bOk, l2);
            root.addView(btns);

            sOpenDialogIdx = idx;
            sLastPopupMs[idx] = System.currentTimeMillis();
            Dialog d = NativeUi.showLightDialog(ctx, "登录状态提醒", root, false, new Runnable() {
                @Override public void run() { sOpenDialogIdx = -1; }
            });
            holder[0] = d;
            bRelogin.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try { if (holder[0] != null) holder[0].dismiss(); } catch (Throwable ignored) {}
                    reloginDirect(ctx, idx);
                }
            });
            bOk.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    SharedPreferences p = sp();
                    if (p != null) p.edit().putLong("dismiss_until_" + PLATS[idx], System.currentTimeMillis() + 90_000L).apply();
                    try { if (holder[0] != null) holder[0].dismiss(); } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable t) {
            sOpenDialogIdx = -1;
        }
    }

    public static void reloginDirect(Context ctx, int idx) {
        try {
            Context target = ctx != null ? ctx : HubEnv.dialogContext();
            if (target == null) target = HubEnv.appContext();
            String plat = PLATS[idx < 0 || idx > 2 ? 0 : idx];
            if (idx == 1) {
                try {
                    Class<?> lg = Class.forName("aurabuyfix.LoginGuard");
                    Method m = lg.getDeclaredMethod("showKugouDialog", android.content.Context.class);
                    m.setAccessible(true);
                    m.invoke(null, target);
                    return;
                } catch (Throwable ignored) {}
            }
            if (idx != 1) {
                try {
                    Class<?> relay = Class.forName("aurabuyfix.LoginRelayActivity");
                    Intent it = new Intent(target, relay);
                    it.putExtra("provider", plat);
                    it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    target.startActivity(it);
                    return;
                } catch (Throwable ignored) {}
            }
            // Fallback to the three-platform login panel.
            Method pm = Class.forName("aurabuyfix.LoginGuard").getMethod("showPanel", android.content.Context.class);
            pm.invoke(null, target);
        } catch (Throwable t) {
            HubEnv.toast("打开登录页失败，请稍后再试");
        }
    }

    private static void appendLog(int idx, String reason) {
        try {
            SharedPreferences p = sp();
            if (p == null) return;
            String old = p.getString("log", "");
            String stamp = new SimpleDateFormat("MM-dd HH:mm", Locale.getDefault()).format(new Date());
            String line = stamp + "  " + dispName(idx) + "  " + reason;
            StringBuilder sb = new StringBuilder(line);
            int count = 1;
            String[] lines = old.split("\\n");
            for (String l : lines) {
                if (l.trim().length() == 0) continue;
                if (count >= 20) break;
                sb.append("\n").append(l);
                count++;
            }
            p.edit().putString("log", sb.toString()).apply();
        } catch (Throwable ignored) {}
    }

    public static void showHealthPanel() {
        Context c = HubEnv.dialogContext();
        if (c == null) c = HubEnv.appContext();
        if (c == null) return;
        showHealthPanel(c);
    }

    public static void showHealthPanel(final Context c) {
        if (c == null) return;
        try {
            sampleAll();
            final LinearLayout root = new LinearLayout(c);
            root.setOrientation(LinearLayout.VERTICAL);
            TextView summary = NativeUi.text(c, buildHealthText(), 13.5f, NativeUi.C_TEXT);
            root.addView(summary);

            LinearLayout row1 = new LinearLayout(c);
            row1.setOrientation(LinearLayout.HORIZONTAL);
            Button bPanel = NativeUi.pillBtn(c, "三平台登录状态");
            Button bClear = NativeUi.pillBtn(c, "清空记录");
            bPanel.setBackground(NativeUi.boxBg(NativeUi.C_CARD, NativeUi.dp(c, 20), NativeUi.dp(c, 1), NativeUi.C_BORDER));
            LinearLayout.LayoutParams a = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            a.topMargin = NativeUi.dp(c, 14); a.rightMargin = NativeUi.dp(c, 6);
            row1.addView(bPanel, a);
            LinearLayout.LayoutParams b = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            b.topMargin = NativeUi.dp(c, 14); b.leftMargin = NativeUi.dp(c, 6);
            row1.addView(bClear, b);
            root.addView(row1);

            Button bTest = NativeUi.pillBtn(c, "测试登录失效提醒（QQ 音乐）");
            LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tl.topMargin = NativeUi.dp(c, 10);
            root.addView(bTest, tl);

            final Dialog[] holder = new Dialog[1];
            Dialog d = NativeUi.showLightDialog(c, "登录健康与异常记录", root, true, new Runnable() {
                @Override public void run() {}
            });
            holder[0] = d;
            bPanel.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try {
                        Method pm = Class.forName("aurabuyfix.LoginGuard").getMethod("showPanel", android.content.Context.class);
                        pm.invoke(null, c);
                    } catch (Throwable ignored) { HubEnv.toast("打开登录面板失败"); }
                }
            });
            bClear.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    SharedPreferences p = sp();
                    if (p != null) p.edit().putString("log", "").apply();
                    summary.setText(buildHealthText());
                }
            });
            bTest.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try { if (holder[0] != null) holder[0].dismiss(); } catch (Throwable ignored) {}
                    Context dlg = HubEnv.dialogContext();
                    showExpireDialog(dlg != null ? dlg : c, 0, true);
                }
            });
        } catch (Throwable ignored) {}
    }

    private static String buildHealthText() {
        StringBuilder sb = new StringBuilder("三平台登录健康状态：\n");
        SharedPreferences p = sp();
        SimpleDateFormat sdf = new SimpleDateFormat("MM-dd HH:mm:ss", Locale.getDefault());
        for (int i = 0; i < PLATS.length; i++) {
            boolean ok = isLoggedInSafe(PLATS[i]);
            long lastOk = p == null ? 0L : p.getLong("last_ok_" + PLATS[i], 0L);
            boolean exp = p != null && p.getBoolean("expired_" + PLATS[i], false);
            sb.append("\n· ").append(dispName(i)).append("：")
              .append(ok ? "当前已登录" : (exp ? "状态异常" : "未登录"))
              .append("\n  最近有效时间：")
              .append(lastOk > 0L ? sdf.format(new Date(lastOk)) : "暂无记录");
        }
        String log = p == null ? "" : p.getString("log", "");
        sb.append("\n\n异常记录（最近 20 条）：\n");
        sb.append(log == null || log.length() == 0 ? "暂无异常记录（后台每 40 秒采样一次有效时间，不上传任何登录信息）" : log);
        return sb.toString();
    }
}
