package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.lang.reflect.Method;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Long-lived login session vault for NetEase ("cookie" in aura.session), QQ ("qqCookie" in aura.session)
 * and Kugou ("kugouCookie" in aura.cloud).
 *
 * - Automatic cookie wipes caused by HTTP 301 errors, endpoint resets or API domain switches
 *   (AuraApplication.b()/c() invoked from non-explicit paths) are blocked at b()/c() entry.
 * - Explicit user logouts (fl4 -> b(), yb6 -> c(), kw0 -> E(""), ft0 account removal) call beginExplicit()
 *   first which clears the vault snapshot and sets a short allow-clear window, so manual logout sticks.
 * - Snapshot is stored in an independent plain SharedPreferences ("aura.login_vault") and restored
 *   into po3 / aura.cloud on AuraApplication.onCreate when native storage lost the cookie or Keystore
 *   encryption key failed, before native onCreate loads R/S/Q/P/L fields.
 */
public final class LoginVault {
    private LoginVault() {}

    private static final String VAULT_SP = "aura.login_vault";
    private static volatile long sUntilNe = 0L;
    private static volatile long sUntilQq = 0L;
    private static volatile long sUntilKg = 0L;
    private static volatile ExecutorService sExec = null;

    private static synchronized ExecutorService exec() {
        if (sExec == null) {
            sExec = Executors.newSingleThreadExecutor(new ThreadFactory() {
                @Override
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "login-vault-io");
                    t.setDaemon(true);
                    return t;
                }
            });
        }
        return sExec;
    }

    private static SharedPreferences vault(Context ctx) {
        return ctx.getSharedPreferences(VAULT_SP, Context.MODE_PRIVATE);
    }

    private static SharedPreferences cloud(Context ctx) {
        return ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
    }

    private static long getUntil(String platform) {
        if ("qq".equals(platform)) return sUntilQq;
        if ("kugou".equals(platform)) return sUntilKg;
        return sUntilNe;
    }

    public static void explicitNe() { beginExplicitTag("netease"); }
    public static void explicitQq() { beginExplicitTag("qq"); }
    public static void explicitKg() { beginExplicitTag("kugou"); }

    public static void beginExplicit(String platform) {
        try {
            if (platform == null) return;
            long until = System.currentTimeMillis() + 20000L;
            if ("netease".equals(platform)) {
                sUntilNe = until;
            } else if ("qq".equals(platform)) {
                sUntilQq = until;
            } else if ("kugou".equals(platform)) {
                sUntilKg = until;
            } else {
                return;
            }
        } catch (Throwable ignored) {}
    }

    /** Called from UI-logout call sites via static context-free overload (beginExplicitByTag). */
    public static void beginExplicitTag(String tag) {
        try {
            long now = System.currentTimeMillis();
            SharedPreferences sp = sVaultSpStatic;
            SharedPreferences.Editor ed = sp != null ? sp.edit() : null;
            if ("netease".equals(tag)) {
                sUntilNe = now + 20000L;
                if (ed != null) ed.putBoolean("ex_ne", true).remove("ne_json").apply();
            } else if ("qq".equals(tag)) {
                sUntilQq = now + 20000L;
                if (ed != null) ed.putBoolean("ex_qq", true).remove("qq_json").apply();
            } else if ("kugou".equals(tag)) {
                sUntilKg = now + 20000L;
                if (ed != null) ed.putBoolean("ex_kg", true).remove("kg_cookie").remove("kg_dfid").apply();
            }
        } catch (Throwable ignored) {}
    }

    private static volatile SharedPreferences sVaultSpStatic = null;

    private static void rememberCtx(Object appObj) {
        try {
            if (appObj instanceof Context) {
                sVaultSpStatic = ((Context) appObj).getApplicationContext() != null
                        ? ((Context) appObj).getApplicationContext().getSharedPreferences(VAULT_SP, Context.MODE_PRIVATE)
                        : ((Context) appObj).getSharedPreferences(VAULT_SP, Context.MODE_PRIVATE);
            }
        } catch (Throwable ignored) {
            try {
                if (appObj instanceof Context) sVaultSpStatic = ((Context) appObj).getSharedPreferences(VAULT_SP, Context.MODE_PRIVATE);
            } catch (Throwable ignored2) {}
        }
    }

    public static void beginExplicitOnApp(Object appObj, String platform) {
        rememberCtx(appObj);
        beginExplicitTag(platform);
    }

    public static boolean allowClear(String platform) {
        try {
            return System.currentTimeMillis() < getUntil(platform);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static Object getPo3(Object appObj) throws Exception {
        Method m = appObj.getClass().getMethod("w");
        m.setAccessible(true);
        return m.invoke(appObj);
    }

    private static String po3Read(Object po3, String key) {
        try {
            if (po3 == null) return "";
            Method m = po3.getClass().getMethod("d", String.class);
            m.setAccessible(true);
            Object r = m.invoke(po3, key);
            return r instanceof String ? (String) r : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static void po3Write(Object po3, String key, String value) {
        try {
            if (po3 == null || value == null) return;
            Method m = po3.getClass().getMethod("e", String.class, String.class);
            m.setAccessible(true);
            m.invoke(po3, key, value);
        } catch (Throwable ignored) {}
    }

    private static boolean hasRealCookieJson(String json) {
        if (json == null) return false;
        String s = json.trim();
        if (s.length() < 8) return false;
        try {
            if (s.startsWith("{")) {
                JSONObject o = new JSONObject(s);
                String legacy = o.optString("legacyCookie", "");
                if (legacy != null && legacy.trim().length() >= 8) return true;
                JSONArray arr = o.optJSONArray("accounts");
                if (arr != null) {
                    for (int i = 0; i < arr.length(); i++) {
                        JSONObject item = arr.optJSONObject(i);
                        if (item != null) {
                            String ck = item.optString("cookie", "");
                            if (ck != null && ck.trim().length() >= 8) return true;
                        }
                    }
                }
                return false;
            }
            return true;
        } catch (Throwable ignored) {
            return s.length() >= 16 && s.indexOf('=') > 0;
        }
    }

    public static void onAppCreate(Object appObj) {
        try {
            rememberCtx(appObj);
            if (!(appObj instanceof Context)) return;
            Context ctx = (Context) appObj;
            SharedPreferences v = vault(ctx);
            Object po3 = getPo3(appObj);

            // NetEase: cookie
            try {
                String cur = po3Read(po3, "cookie");
                String saved = v.getString("ne_json", "");
                if (hasRealCookieJson(cur)) {
                    if (!cur.equals(saved) || v.getBoolean("ex_ne", false)) {
                        v.edit().putString("ne_json", cur).putBoolean("ex_ne", false).apply();
                    }
                } else if (hasRealCookieJson(saved) && !v.getBoolean("ex_ne", false)) {
                    po3Write(po3, "cookie", saved);
                }
            } catch (Throwable ignored) {}

            // QQ: qqCookie + qqUin
            try {
                String cur = po3Read(po3, "qqCookie");
                String saved = v.getString("qq_json", "");
                SharedPreferences cp = cloud(ctx);
                if (hasRealCookieJson(cur)) {
                    String uin = cp.getString("qqUin", "");
                    SharedPreferences.Editor ed = v.edit().putString("qq_json", cur).putBoolean("ex_qq", false);
                    if (uin != null && uin.length() > 0) ed.putString("qq_uin", uin);
                    ed.apply();
                } else if (hasRealCookieJson(saved) && !v.getBoolean("ex_qq", false)) {
                    po3Write(po3, "qqCookie", saved);
                    String uinSaved = v.getString("qq_uin", "");
                    if (uinSaved != null && uinSaved.length() > 0 && cp.getString("qqUin", "").length() == 0) {
                        cp.edit().putString("qqUin", uinSaved).apply();
                    }
                }
            } catch (Throwable ignored) {}

            // Kugou: kugouCookie in aura.cloud (strict valid-cookie guard + dfid snapshot + L field sync)
            try {
                SharedPreferences cp = cloud(ctx);
                String cur = cp.getString("kugouCookie", "");
                String saved = v.getString("kg_cookie", "");
                boolean exKg = v.getBoolean("ex_kg", false);
                if (KugouSessionKeeper.hasRealKugouCookie(cur) && !exKg) {
                    SharedPreferences.Editor ed = v.edit().putString("kg_cookie", cur).putBoolean("ex_kg", false);
                    String nick = cp.getString("kugouNickname", "");
                    String av = cp.getString("kugouAvatar", "");
                    if (nick != null && nick.length() > 0) ed.putString("kg_nick", nick);
                    if (av != null && av.length() > 0) ed.putString("kg_avatar", av);
                    String df = KugouSessionKeeper.cookieValue(cur, "dfid");
                    if (df.length() == 0) df = cp.getString("kugouDfid", "");
                    if (df != null && df.length() > 0) ed.putString("kg_dfid", df);
                    ed.apply();
                } else if (!exKg && KugouSessionKeeper.hasRealKugouCookie(saved)) {
                    SharedPreferences.Editor ed = cp.edit().putString("kugouCookie", saved);
                    if (cp.getString("kugouNickname", "").length() == 0) {
                        String nick = v.getString("kg_nick", "");
                        if (nick != null && nick.length() > 0) ed.putString("kugouNickname", nick);
                    }
                    if (cp.getString("kugouAvatar", "").length() == 0) {
                        String av = v.getString("kg_avatar", "");
                        if (av != null && av.length() > 0) ed.putString("kugouAvatar", av);
                    }
                    String savedDf = v.getString("kg_dfid", "");
                    String df = KugouSessionKeeper.cookieValue(saved, "dfid");
                    if (df.length() > 0) ed.putString("kugouDfid", df);
                    else if (savedDf != null && savedDf.length() > 0) ed.putString("kugouDfid", savedDf);
                    ed.apply();
                    try {
                        java.lang.reflect.Field lf = appObj.getClass().getField("L");
                        if (lf.getType() == String.class) lf.set(appObj, saved);
                    } catch (Throwable ignoredField) {}
                }
            } catch (Throwable ignored) {}
            try { KugouSessionKeeper.onAppCreate(appObj); } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    public static void captureNow(Object appObj, final String platform) {
        try {
            rememberCtx(appObj);
            final Context ctx = (appObj instanceof Context) ? (Context) appObj : null;
            if (ctx == null) return;
            doCapture(ctx, platform);
            if ("kugou".equals(platform)) {
                try { KugouSessionKeeper.onCookieChanged(ctx); } catch (Throwable ignored) {}
                exec().execute(new Runnable() {
                    @Override
                    public void run() {
                        try { Thread.sleep(1800L); } catch (Throwable ignored) {}
                        doCapture(ctx, platform);
                    }
                });
            }
        } catch (Throwable ignored) {}
    }

    public static void captureAsync(Object appObj, final String platform) {
        try {
            rememberCtx(appObj);
            final Context ctx = (appObj instanceof Context) ? (Context) appObj : null;
            if (ctx == null) return;
            exec().execute(new Runnable() {
                @Override
                public void run() {
                    doCapture(ctx, platform);
                    try { Thread.sleep(1500L); } catch (Throwable ignored) {}
                    doCapture(ctx, platform);
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void doCapture(Context ctx, String platform) {
        try {
            SharedPreferences v = vault(ctx);
            if ("kugou".equals(platform)) {
                SharedPreferences cp = cloud(ctx);
                String cur = cp.getString("kugouCookie", "");
                if (KugouSessionKeeper.hasRealKugouCookie(cur) && !v.getBoolean("ex_kg", false)) {
                    SharedPreferences.Editor ed = v.edit().putString("kg_cookie", cur).putBoolean("ex_kg", false);
                    String nick = cp.getString("kugouNickname", "");
                    String av = cp.getString("kugouAvatar", "");
                    if (nick != null && nick.length() > 0) ed.putString("kg_nick", nick);
                    if (av != null && av.length() > 0) ed.putString("kg_avatar", av);
                    String df = KugouSessionKeeper.cookieValue(cur, "dfid");
                    if (df.length() == 0) df = cp.getString("kugouDfid", "");
                    if (df != null && df.length() > 0) ed.putString("kg_dfid", df);
                    ed.apply();
                } else if (System.currentTimeMillis() < sUntilKg) {
                    v.edit().remove("kg_cookie").remove("kg_dfid").putBoolean("ex_kg", true).apply();
                }
                return;
            }

            Object po3 = getPo3(ctx);
            String key = "qq".equals(platform) ? "qqCookie" : "cookie";
            String cur = po3Read(po3, key);
            if (hasRealCookieJson(cur)) {
                SharedPreferences.Editor ed = v.edit()
                        .putString("qq".equals(platform) ? "qq_json" : "ne_json", cur)
                        .putBoolean("qq".equals(platform) ? "ex_qq" : "ex_ne", false);
                if ("qq".equals(platform)) {
                    String uin = cloud(ctx).getString("qqUin", "");
                    if (uin != null && uin.length() > 0) ed.putString("qq_uin", uin);
                }
                ed.apply();
            } else {
                boolean inWindow = "qq".equals(platform)
                        ? (System.currentTimeMillis() < sUntilQq)
                        : (System.currentTimeMillis() < sUntilNe);
                if (inWindow) {
                    v.edit().remove("qq".equals(platform) ? "qq_json" : "ne_json")
                            .putBoolean("qq".equals(platform) ? "ex_qq" : "ex_ne", true).apply();
                }
            }
        } catch (Throwable ignored) {}
    }
}
