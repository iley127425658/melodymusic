package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Window;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public class LoginRelayActivity extends Activity {
    private String provider = "qq";
    private boolean launched = false;

    @Override protected void onCreate(Bundle savedInstanceState) {
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        super.onCreate(savedInstanceState);
        try {
            getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        } catch (Throwable ignored) {}
        Intent in = getIntent();
        if (in != null && in.getStringExtra("provider") != null) {
            provider = in.getStringExtra("provider");
        }
        if (savedInstanceState != null) {
            launched = savedInstanceState.getBoolean("launched", false);
        }
        if (!launched) {
            launched = true;
            launchOfficialLogin();
        }
    }

    @Override protected void onSaveInstanceState(Bundle outState) {
        super.onSaveInstanceState(outState);
        outState.putBoolean("launched", launched);
    }

    private void launchOfficialLogin() {
        try {
            Class<?> q14 = Class.forName("q14");
            Method mA = null;
            Method[] ms = q14.getDeclaredMethods();
            for (int i = 0; i < ms.length; i++) {
                Method m = ms[i];
                if ("A".equals(m.getName()) && m.getParameterTypes().length == 3
                        && Context.class.isAssignableFrom(m.getParameterTypes()[0])
                        && m.getParameterTypes()[1] == String.class
                        && m.getParameterTypes()[2] == boolean.class) {
                    mA = m;
                    break;
                }
            }
            if (mA == null) throw new NoSuchMethodException("q14.A");
            mA.setAccessible(true);
            Intent it = (Intent) mA.invoke(null, this, provider, Boolean.FALSE);
            if (it == null) throw new NullPointerException("login intent null");
            startActivityForResult(it, 1001);
        } catch (Throwable t) {
            try { HubEnv.toast("无法打开官方登录页"); } catch (Throwable ignored) {}
            finish();
        }
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        try {
            String cookie = data != null ? data.getStringExtra("cookie") : null;
            if (resultCode == Activity.RESULT_OK && cookie != null && cookie.trim().length() > 0) {
                boolean ok = saveCookie(cookie.trim());
                if (ok) {
                    HubEnv.toast("netease".equals(provider) ? "网易云音乐登录成功" : "QQ 音乐登录成功");
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        public void run() {
                            try {
                                Context app = HubEnv.appContext();
                                Class.forName("aurabuyfix.LoginVault").getMethod("captureNow", Context.class, String.class)
                                    .invoke(null, app, provider);
                            } catch (Throwable ignored) {}
                        }
                    }, 2500L);
                } else {
                    HubEnv.toast("登录信息保存失败，请重试");
                }
            } else {
                HubEnv.toast("未完成登录");
            }
        } catch (Throwable t) {
            HubEnv.toast("登录处理异常");
        }
        finish();
    }

    private boolean saveCookie(String cookie) {
        Context app = HubEnv.appContext();
        if (app == null) return false;
        // 1) Preferred: official ViewModel commit path (x0 = QQ, w0 = netease in host build)
        Object vm = PlayerMode.vm();
        if (vm != null) {
            try {
                Class<?> v50 = Class.forName("v50");
                String mName = "qq".equals(provider) ? "x0" : "w0";
                Method m = v50.getMethod(mName, v50, String.class);
                m.invoke(null, vm, cookie);
                return true;
            } catch (Throwable ignored) {}
        }
        // 2) Fallback: write persistent encrypted po3 store + update runtime field + LoginVault
        try {
            String key = "qq".equals(provider) ? "qqCookie" : "cookie";
            Method wm = app.getClass().getMethod("w");
            Object po3 = wm.invoke(app);
            if (po3 != null) {
                Method em = po3.getClass().getMethod("e", String.class, String.class);
                em.invoke(po3, key, cookie);
            }
            // Try syncing known in-memory String cookie fields on AuraApplication
            Field[] fs = app.getClass().getDeclaredFields();
            for (int i = 0; i < fs.length; i++) {
                Field f = fs[i];
                if (f.getType() == String.class) {
                    String fn = f.getName();
                    if ("qq".equals(provider) && ("N".equals(fn) || "P".equals(fn))) {
                        try { f.setAccessible(true); f.set(app, cookie); } catch (Throwable ignored) {}
                    } else if ("netease".equals(provider) && ("T".equals(fn) || "N".equals(fn))) {
                        try { f.setAccessible(true); f.set(app, cookie); } catch (Throwable ignored) {}
                    }
                }
            }
            SharedPreferences vp = app.getSharedPreferences("aura.login_vault", Context.MODE_PRIVATE);
            vp.edit().putBoolean("qq".equals(provider) ? "ex_qq" : "ex_ne", false).apply();
            try {
                Class.forName("aurabuyfix.LoginVault").getMethod("captureNow", Context.class, String.class)
                    .invoke(null, app, provider);
            } catch (Throwable ignored) {}
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
