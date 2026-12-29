package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.json.JSONArray;
import org.json.JSONObject;

public final class LoginGuard {
    private LoginGuard() {}

    private static final int C_BG = 0xFFF3E8DF;
    private static final int C_CARD = 0xFFE8DED5;
    private static final int C_TEXT = 0xFF241F1E;
    private static final int C_SUB = 0xFF7A716B;
    private static final int C_DIV = 0xFFE4DAD1;
    private static final int C_WARN = 0xFF9A5A2C;

    public static boolean isLoggedIn(String platform) {
        try {
            Context app = HubEnv.appContext();
            if (app == null) return false;
            SharedPreferences vault = app.getSharedPreferences("aura.login_vault", Context.MODE_PRIVATE);
            if ("qq".equals(platform)) {
                if (vault.getBoolean("ex_qq", false)) return false;
                String s = readPo3String(app, "qqCookie");
                return hasRealCookie(s);
            } else if ("netease".equals(platform)) {
                if (vault.getBoolean("ex_ne", false)) return false;
                String s = readPo3String(app, "cookie");
                return hasRealCookie(s);
            } else if ("kugou".equals(platform)) {
                if (vault.getBoolean("ex_kg", false)) return false;
                SharedPreferences cl = app.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
                String c = cl.getString("kugouCookie", "");
                return c != null && c.trim().length() >= 8;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static String readPo3String(Context app, String key) {
        try {
            Method wm = app.getClass().getMethod("w");
            Object po3 = wm.invoke(app);
            if (po3 == null) return null;
            Method dm = po3.getClass().getMethod("d", String.class);
            Object r = dm.invoke(po3, key);
            return r != null ? String.valueOf(r) : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean hasRealCookie(String s) {
        if (s == null) return false;
        String t = s.trim();
        if (t.length() < 8) return false;
        if (t.startsWith("{")) {
            try {
                JSONObject jo = new JSONObject(t);
                String legacy = jo.optString("legacyCookie", "");
                if (legacy != null && legacy.trim().length() >= 8) return true;
                JSONArray arr = jo.optJSONArray("accounts");
                if (arr != null) {
                    for (int i = 0; i < arr.length(); i++) {
                        JSONObject a = arr.optJSONObject(i);
                        if (a != null) {
                            String c = a.optString("cookie", "");
                            if (c != null && c.trim().length() >= 8) return true;
                        }
                    }
                }
                return false;
            } catch (Throwable e) {
                return true;
            }
        }
        return !"null".equalsIgnoreCase(t) && !"{}".equals(t);
    }

    public static String summaryLine() {
        return "QQ " + (isLoggedIn("qq") ? "已登录" : "未登录")
            + " · 酷狗 " + (isLoggedIn("kugou") ? "已登录" : "未登录")
            + " · 网易云 " + (isLoggedIn("netease") ? "已登录" : "未登录");
    }

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private static TextView tv(Context c, String s, float sp, int color, boolean bold) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        return t;
    }

    private static GradientDrawable bg(int color, float radiusDp, Context c) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(c, radiusDp));
        return g;
    }

    public static void showPanel(final Runnable onClose) {
        try {
            if (Looper.myLooper() != Looper.getMainLooper()) {
                HubEnv.runOnUi(new Runnable() { public void run() { showPanel(onClose); } });
                return;
            }
            final Context ctx = HubEnv.dialogContext();
            if (ctx == null) return;

            final Dialog dlg = new Dialog(ctx, android.R.style.Theme_Dialog);
            dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dlg.setCancelable(true);
            dlg.setCanceledOnTouchOutside(true);

            LinearLayout outer = new LinearLayout(ctx);
            outer.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable sheetBg = new GradientDrawable();
            sheetBg.setColor(C_BG);
            float r = dp(ctx, 28);
            sheetBg.setCornerRadii(new float[] {r, r, r, r, 0, 0, 0, 0});
            outer.setBackground(sheetBg);
            outer.setPadding(dp(ctx, 24), dp(ctx, 10), dp(ctx, 24), dp(ctx, 22));

            LinearLayout hw = new LinearLayout(ctx);
            hw.setGravity(Gravity.CENTER_HORIZONTAL);
            View handle = new View(ctx);
            handle.setBackground(bg(0xFFD2C7BE, 2, ctx));
            hw.addView(handle, new LinearLayout.LayoutParams(dp(ctx, 38), dp(ctx, 4)));
            LinearLayout.LayoutParams hwLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hwLp.setMargins(0, dp(ctx, 2), 0, dp(ctx, 14));
            outer.addView(hw, hwLp);

            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = tv(ctx, "三平台登录状态", 20f, C_TEXT, true);
            head.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView x = tv(ctx, "✕", 19f, C_SUB, false);
            x.setGravity(Gravity.CENTER);
            x.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { dlg.dismiss(); } });
            head.addView(x, new LinearLayout.LayoutParams(dp(ctx, 34), dp(ctx, 34)));
            outer.addView(head);

            TextView sub = tv(ctx, "自动保持登录已开启；出现凭据失效时可直接在此重登", 13f, C_SUB, false);
            sub.setPadding(0, dp(ctx, 4), 0, dp(ctx, 12));
            outer.addView(sub);

            LinearLayout rowsBox = new LinearLayout(ctx);
            rowsBox.setOrientation(LinearLayout.VERTICAL);
            outer.addView(rowsBox);

            addPlatRow(ctx, rowsBox, "qq", "QQ 音乐", dlg, false);
            addDivider(ctx, rowsBox);
            addPlatRow(ctx, rowsBox, "kugou", "酷狗概念版", dlg, false);
            addDivider(ctx, rowsBox);
            addPlatRow(ctx, rowsBox, "netease", "网易云音乐", dlg, false);

            TextView done = tv(ctx, "完成", 15f, C_TEXT, true);
            done.setGravity(Gravity.CENTER);
            done.setBackground(bg(C_CARD, 23, ctx));
            done.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { dlg.dismiss(); } });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 46));
            dlp.setMargins(0, dp(ctx, 20), 0, 0);
            outer.addView(done, dlp);

            dlg.setContentView(outer);
            dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                public void onDismiss(android.content.DialogInterface d) {
                    if (onClose != null) { try { onClose.run(); } catch (Throwable ignored) {} }
                }
            });
            dlg.show();
            try {
                Window w = dlg.getWindow();
                if (w != null) {
                    w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                    w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
                    WindowManager.LayoutParams lp = w.getAttributes();
                    lp.gravity = Gravity.BOTTOM;
                    lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    lp.dimAmount = 0.38f;
                    w.setAttributes(lp);
                    w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                }
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            try { HubEnv.toast("无法打开登录状态面板"); } catch (Throwable ignored) {}
        }
    }

    private static void addDivider(Context ctx, LinearLayout box) {
        View d = new View(ctx);
        d.setBackgroundColor(C_DIV);
        box.addView(d, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 1)));
    }

    private static void addPlatRow(final Context ctx, LinearLayout box, final String provider, String name,
                                   final Dialog dlg, boolean compact) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(dp(ctx, 62));
        row.setPadding(0, dp(ctx, 6), 0, dp(ctx, 6));

        LinearLayout left = new LinearLayout(ctx);
        left.setOrientation(LinearLayout.VERTICAL);
        TextView t = tv(ctx, name, 15.5f, C_TEXT, false);
        final TextView st = tv(ctx, "", 13f, C_SUB, false);
        st.setPadding(0, dp(ctx, 3), 0, 0);
        left.addView(t);
        left.addView(st);
        fillStatus(ctx, st, provider);

        row.addView(left, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView btn = tv(ctx, isLoggedIn(provider) ? "重登" : "登录", 13f, C_TEXT, true);
        btn.setGravity(Gravity.CENTER);
        btn.setBackground(bg(C_CARD, 18, ctx));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(ctx, 64), dp(ctx, 36));
        row.addView(btn, blp);
        box.addView(row);

        btn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    if ("qq".equals(provider) || "netease".equals(provider)) {
                        Intent it = new Intent(ctx, LoginRelayActivity.class);
                        it.putExtra("provider", provider);
                        it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                        ctx.startActivity(it);
                        dlg.dismiss();
                    } else {
                        dlg.dismiss();
                        showKugouDialog(ctx, onKugouSavedRefresh());
                    }
                } catch (Throwable e) {
                    try { HubEnv.toast("无法启动登录页"); } catch (Throwable ignored) {}
                }
            }
        });
    }

    private static Runnable onKugouSavedRefresh() {
        return new Runnable() {
            public void run() {
                HubEnv.postDelayedUi(new Runnable() {
                    public void run() { showPanel(null); }
                }, 250L);
            }
        };
    }

    private static void fillStatus(Context ctx, TextView st, String platform) {
        try {
            boolean ok = isLoggedIn(platform);
            if ("kugou".equals(platform)) {
                SharedPreferences cl = ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
                String nick = cl.getString("kugouNickname", "");
                if (ok) st.setText("已登录" + (nick != null && nick.length() > 0 ? " · " + nick : ""));
                else st.setText("未登录 · 凭据缺失或已退出");
            } else if ("qq".equals(platform)) {
                SharedPreferences cl = ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
                String uin = cl.getString("qqUin", "");
                if (ok) st.setText("已登录" + (uin != null && uin.length() > 0 ? " · UIN " + uin : ""));
                else st.setText("未登录 · 点击右侧按钮重新登录");
            } else {
                st.setText(ok ? "已登录 · 本地凭据正常" : "未登录 · 点击右侧按钮重新登录");
            }
        } catch (Throwable t) {
            st.setText("状态读取异常");
        }
    }

    public static void showKugouDialog(final Context ctx, final Runnable after) {
        try {
            LinearLayout outer = new LinearLayout(ctx);
            outer.setOrientation(LinearLayout.VERTICAL);
            outer.setBackground(bg(0xFFF7F0E9, 26, ctx));
            outer.setPadding(dp(ctx, 22), dp(ctx, 20), dp(ctx, 22), dp(ctx, 18));

            final Dialog dlg = new Dialog(ctx, android.R.style.Theme_Dialog);
            dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);

            TextView title = tv(ctx, "酷狗概念版登录", 18f, C_TEXT, true);
            outer.addView(title);

            TextView hint = tv(ctx, "粘贴酷狗 Cookie（含 token）即可立即生效；可在浏览器登录酷狗网页版后复制请求中的 Cookie。", 12.5f, C_SUB, false);
            hint.setPadding(0, dp(ctx, 8), 0, dp(ctx, 12));
            hint.setLineSpacing(dp(ctx, 3), 1f);
            outer.addView(hint);

            final EditText et = new EditText(ctx);
            et.setTextSize(13f);
            et.setTextColor(C_TEXT);
            et.setHintTextColor(0xFFA89E96);
            et.setHint("粘贴 Cookie");
            et.setMinLines(4);
            et.setMaxLines(8);
            et.setGravity(Gravity.TOP);
            et.setBackground(bg(0xFFFFFFFF, 12, ctx));
            et.setPadding(dp(ctx, 12), dp(ctx, 10), dp(ctx, 12), dp(ctx, 10));
            try {
                SharedPreferences cl = ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
                String cur = cl.getString("kugouCookie", "");
                if (cur != null) et.setText(cur);
            } catch (Throwable ignored) {}
            outer.addView(et);

            LinearLayout btnRow = new LinearLayout(ctx);
            btnRow.setOrientation(LinearLayout.HORIZONTAL);
            TextView cancel = tv(ctx, "取消", 14f, C_TEXT, true);
            cancel.setGravity(Gravity.CENTER);
            cancel.setBackground(bg(C_CARD, 20, ctx));
            btnRow.addView(cancel, new LinearLayout.LayoutParams(0, dp(ctx, 40), 1f));
            TextView ok = tv(ctx, "保存", 14f, C_TEXT, true);
            ok.setGravity(Gravity.CENTER);
            ok.setBackground(bg(C_CARD, 20, ctx));
            LinearLayout.LayoutParams olp = new LinearLayout.LayoutParams(0, dp(ctx, 40), 1f);
            olp.setMargins(dp(ctx, 10), 0, 0, 0);
            btnRow.addView(ok, olp);
            LinearLayout.LayoutParams brLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            brLp.setMargins(0, dp(ctx, 14), 0, 0);
            outer.addView(btnRow, brLp);

            cancel.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { dlg.dismiss(); } });
            ok.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    String c = et.getText() != null ? et.getText().toString().trim() : "";
                    if (c.length() < 8) {
                        HubEnv.toast("Cookie 内容太短，请检查是否粘贴完整");
                        return;
                    }
                    try {
                        Context app = HubEnv.appContext();
                        Method mE = app.getClass().getMethod("E", String.class);
                        mE.invoke(app, c);
                        // Clear explicit logout marker so playback uses new cookie
                        SharedPreferences vp = app.getSharedPreferences("aura.login_vault", Context.MODE_PRIVATE);
                        vp.edit().putBoolean("ex_kg", false).apply();
                        // capture into vault
                        try {
                            Class.forName("aurabuyfix.LoginVault").getMethod("captureNow", Context.class, String.class)
                                .invoke(null, app, "kugou");
                        } catch (Throwable ignored) {}
                        HubEnv.toast("酷狗登录凭据已更新");
                        dlg.dismiss();
                        if (after != null) after.run();
                    } catch (Throwable e) {
                        // Fallback write to aura.cloud
                        try {
                            ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE)
                                .edit().putString("kugouCookie", c).putBoolean("kugou_logged_in", true).apply();
                            HubEnv.toast("已保存酷狗 Cookie，重启应用后生效");
                            dlg.dismiss();
                            if (after != null) after.run();
                        } catch (Throwable e2) { HubEnv.toast("保存失败"); }
                    }
                }
            });

            dlg.setContentView(outer);
            dlg.show();
            try {
                Window w = dlg.getWindow();
                if (w != null) {
                    w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                    DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
                    int width = Math.min(dp(ctx, 356), dm.widthPixels - dp(ctx, 36));
                    w.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
                    w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
                }
            } catch (Throwable ignored) {}
        } catch (Throwable t) { HubEnv.toast("无法打开酷狗登录窗口"); }
    }
}
