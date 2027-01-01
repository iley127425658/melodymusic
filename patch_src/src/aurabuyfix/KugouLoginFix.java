package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Kugou login persistence & explicit-logout flag healer.
 * Root causes fixed:
 * 1) After one explicit logout, aura.login_vault ex_kg stayed true forever; normal re-login via
 *    AuraApplication.E() never cleared ex_kg, so LoginVault refused to back up kg_cookie (and within
 *    20s even deleted kg_cookie), KugouSessionKeeper guardTick bailed out on isExplicitLogout, and
 *    LoginGuard.isLoggedIn("kugou") reported false.
 * 2) AuraApplication.E() persisted kugouCookie with async apply(), which ColorOS background process
 *    kills can lose before flush. Use synchronous commit() for kugouCookie and vault kg_cookie.
 * 3) Cookie string sometimes lacked dfid= while separate writers updated kugouDfid pref / vb3.f;
 *    embed matching dfid into the saved cookie so cookie and dfid never diverge on restore.
 */
public final class KugouLoginFix {
    private KugouLoginFix() {}

    public static String onSave(Object app, String rawCookie) {
        try {
            String c = rawCookie == null ? "" : rawCookie.trim();
            if (!isRealKugouCookie(c)) {
                return c;
            }
            Context ctx = asContext(app);
            if (ctx == null) return c;

            SharedPreferences cloud = ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
            SharedPreferences vault = ctx.getSharedPreferences("aura.login_vault", Context.MODE_PRIVATE);

            String dfid = cookieValue(c, "dfid");
            if (dfid.length() == 0) {
                String cd = cloud.getString("kugouDfid", "");
                if (cd != null && cd.trim().length() > 0) dfid = cd.trim();
            }
            if (dfid.length() == 0) {
                String vd = vault.getString("kg_dfid", "");
                if (vd != null && vd.trim().length() > 0) dfid = vd.trim();
            }

            String full = c;
            if (cookieValue(full, "dfid").length() == 0 && dfid.length() > 0) {
                full = full + "; dfid=" + dfid;
            }

            // 1) Durable write to cloud prefs first (commit, not async apply).
            SharedPreferences.Editor ced = cloud.edit().putString("kugouCookie", full);
            if (dfid.length() > 0) ced.putString("kugouDfid", dfid);
            ced.commit();

            // 2) Back up into vault and clear explicit-logout flag immediately.
            SharedPreferences.Editor ve = vault.edit()
                    .putString("kg_cookie", full)
                    .putBoolean("ex_kg", false);
            if (dfid.length() > 0) ve.putString("kg_dfid", dfid);
            ve.commit();

            clearVaultLogoutWindow();
            setAppFieldL(app, full);
            return full;
        } catch (Throwable t) {
            return rawCookie == null ? "" : rawCookie;
        }
    }

    public static void healOnAppCreate(Object ctxObj) {
        try {
            Context ctx = asContext(ctxObj);
            if (ctx == null) return;
            SharedPreferences cloud = ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
            SharedPreferences vault = ctx.getSharedPreferences("aura.login_vault", Context.MODE_PRIVATE);

            String cc = cloud.getString("kugouCookie", "");
            if (!isRealKugouCookie(cc)) {
                // Manual logout leaves kugouCookie empty and ex_kg=true: never resurrect here.
                return;
            }

            // A real Kugou cookie is present in primary prefs: any leftover ex_kg flag is stale.
            String dfid = cookieValue(cc, "dfid");
            if (dfid.length() == 0) {
                dfid = cloud.getString("kugouDfid", "");
                if (dfid == null) dfid = "";
            }
            if (dfid.length() == 0) {
                String vd = vault.getString("kg_dfid", "");
                if (vd != null) dfid = vd;
            }
            String full = cc.trim();
            if (cookieValue(full, "dfid").length() == 0 && dfid.trim().length() > 0) {
                full = full + "; dfid=" + dfid.trim();
            }

            boolean needVaultFix = vault.getBoolean("ex_kg", false)
                    || !full.equals(vault.getString("kg_cookie", ""));
            if (needVaultFix) {
                SharedPreferences.Editor ve = vault.edit()
                        .putString("kg_cookie", full)
                        .putBoolean("ex_kg", false);
                if (dfid.trim().length() > 0) ve.putString("kg_dfid", dfid.trim());
                ve.commit();
            }
            if (cookieValue(cc, "dfid").length() == 0 && dfid.trim().length() > 0) {
                cloud.edit().putString("kugouCookie", full).putString("kugouDfid", dfid.trim()).commit();
            }
            clearVaultLogoutWindow();
            setAppFieldL(ctxObj, full);
        } catch (Throwable ignored) {
        }
    }

    private static void clearVaultLogoutWindow() {
        try {
            Class<?> vc = Class.forName("aurabuyfix.LoginVault");
            Field f = vc.getDeclaredField("sUntilKg");
            f.setAccessible(true);
            f.setLong(null, 0L);
        } catch (Throwable ignored) {
        }
    }

    private static void setAppFieldL(Object app, String cookie) {
        if (app == null) return;
        try {
            Field f = app.getClass().getField("L");
            if (f.getType() == String.class) {
                Object cur = f.get(app);
                if (!(cookie.equals(cur))) {
                    f.set(app, cookie);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static Context asContext(Object o) {
        if (o instanceof Context) return (Context) o;
        return null;
    }

    public static boolean isRealKugouCookie(String c) {
        try {
            if (c == null) return false;
            String s = c.trim();
            if (s.length() < 12) return false;
            try {
                Class<?> kc = Class.forName("aurabuyfix.KugouSessionKeeper");
                Method m = kc.getMethod("hasRealKugouCookie", String.class);
                Object r = m.invoke(null, s);
                if (r instanceof Boolean) return ((Boolean) r).booleanValue();
            } catch (Throwable ignored) {
            }
            String token = cookieValue(s, "token");
            String uid = cookieValue(s, "userid");
            String kugoo = cookieValue(s, "Kugoo");
            if (token.length() >= 4 && uid.trim().length() > 0) return true;
            return kugoo.length() >= 8;
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static String cookieValue(String cookie, String key) {
        if (cookie == null || key == null) return "";
        String[] parts = cookie.split(";");
        String prefix = key + "=";
        for (int i = 0; i < parts.length; i++) {
            String t = parts[i].trim();
            if (t.startsWith(prefix)) return t.substring(prefix.length()).trim();
        }
        return "";
    }
}
