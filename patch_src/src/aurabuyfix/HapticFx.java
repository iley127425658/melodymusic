package aurabuyfix;

import android.content.Context;
import android.os.Build;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.View;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * Unified haptic feedback for playback page action buttons, control rows and resident capsules.
 * Uses View.performHapticFeedback when a View is available (respects system settings) and falls back
 * to a throttled predefined Vibrator effect via ActivityThread's application context.
 * Lambda callbacks are wrapped via JDK dynamic Proxy without any compile-time obfuscated types.
 */
public final class HapticFx {
    private HapticFx() {}

    private static volatile long sLastHapticMs = 0L;
    private static volatile Object sVibrator = null;
    private static volatile boolean sVibratorInit = false;

    public static void tickView(Object viewObj) {
        try {
            long now = System.currentTimeMillis();
            synchronized (HapticFx.class) {
                if (now - sLastHapticMs < 40L) return;
                sLastHapticMs = now;
            }
            boolean ok = false;
            if (viewObj instanceof View) {
                try {
                    ok = ((View) viewObj).performHapticFeedback(1);
                } catch (Throwable ignored) {}
            }
            if (!ok) doVibrate();
        } catch (Throwable ignored) {}
    }

    public static void tick() {
        try {
            long now = System.currentTimeMillis();
            synchronized (HapticFx.class) {
                if (now - sLastHapticMs < 40L) return;
                sLastHapticMs = now;
            }
            doVibrate();
        } catch (Throwable ignored) {}
    }

    private static void doVibrate() {
        try {
            Vibrator vib = null;
            if (sVibrator instanceof Vibrator) {
                vib = (Vibrator) sVibrator;
            } else if (!sVibratorInit) {
                sVibratorInit = true;
                try {
                    Class<?> at = Class.forName("android.app.ActivityThread");
                    Object app = at.getMethod("currentApplication").invoke(null);
                    if (app instanceof Context) {
                        Object svc = ((Context) app).getSystemService(Context.VIBRATOR_SERVICE);
                        if (svc instanceof Vibrator) {
                            vib = (Vibrator) svc;
                            sVibrator = vib;
                        }
                    }
                } catch (Throwable ignored) {}
            }
            if (vib == null) return;
            try {
                if (Build.VERSION.SDK_INT >= 26) {
                    vib.vibrate(VibrationEffect.createPredefined(VibrationEffect.EFFECT_TICK));
                } else {
                    vib.vibrate(10L);
                }
            } catch (Throwable ignored) {
                try { vib.vibrate(10L); } catch (Throwable ignored2) {}
            }
        } catch (Throwable ignored) {}
    }

    public static Object wrap(Object obj) {
        try {
            if (obj == null) return null;
            Class<?> cls = obj.getClass();
            if (Proxy.isProxyClass(cls)) return obj;
            final Class<?>[] ifaces = cls.getInterfaces();
            if (ifaces == null || ifaces.length == 0) return obj;
            boolean anyAbstract = false;
            for (Class<?> it : ifaces) {
                if (it != null && it.getDeclaredMethods().length > 0) { anyAbstract = true; break; }
            }
            if (!anyAbstract) return obj;
            return Proxy.newProxyInstance(cls.getClassLoader(), ifaces, new InvocationHandler() {
                @Override
                public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                    Class<?> dc = method.getDeclaringClass();
                    if (dc == Object.class) {
                        String name = method.getName();
                        try {
                            if ("equals".equals(name)) return (proxy == (args != null && args.length > 0 ? args[0] : null));
                            if ("hashCode".equals(name)) return System.identityHashCode(proxy);
                            if ("toString".equals(name)) return "HapticLambda";
                        } catch (Throwable ignored) {}
                    }
                    tick();
                    try {
                        return method.invoke(obj, args);
                    } catch (InvocationTargetException e) {
                        Throwable c = e.getCause();
                        throw (c != null ? c : e);
                    }
                }
            });
        } catch (Throwable ignored) {
            return obj;
        }
    }
}
