package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.view.View;
import android.view.Window;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Map;

/** Predictive back follow gesture for native dialogs/panels reusing host backMaximum amplitude. */
public final class NativeBackFx {
    private static Object sDefaultCbObj;
    private static Method mRegister;
    private static Method mUnregister;

    private NativeBackFx() {}

    public static float maxProgressRatio(Context ctx) {
        float val = 0f;
        try {
            SharedPreferences sp = ctx.getApplicationContext().getSharedPreferences("aura.settings", 0);
            Map<String, ?> all = sp.getAll();
            Object o = all.get("backMaximum");
            if (o == null) o = all.get("back_maximum");
            if (o instanceof Number) val = ((Number) o).floatValue();
            else if (o != null) val = Float.parseFloat(String.valueOf(o));
        } catch (Throwable ignored) {}
        if (Float.isNaN(val) || val <= 0f) val = 0.18f;
        if (val > 2f) val = val / 100f;
        if (val > 0.65f) val = 0.65f;
        if (val < 0.05f) val = 0.05f;
        return val;
    }

    public static void attachDialogBack(final Dialog dlg, final View panel) {
        if (dlg == null || panel == null || Build.VERSION.SDK_INT < 33) return;
        try {
            final Window w = dlg.getWindow();
            if (w == null) return;
            final Object disp = w.getClass().getMethod("getOnBackInvokedDispatcher").invoke(w);
            if (disp == null) return;
            Class<?> cbBase = Class.forName("android.window.OnBackInvokedCallback");
            Class<?> cbAnim = null;
            try { cbAnim = Class.forName("android.window.OnBackAnimationCallback"); } catch (Throwable ignored) {}
            final Class<?> proxyIface = (cbAnim != null && Build.VERSION.SDK_INT >= 34) ? cbAnim : cbBase;
            int prio = 1000000;
            try { prio = Class.forName("android.window.OnBackInvokedDispatcher").getField("PRIORITY_DEFAULT").getInt(null); } catch (Throwable ignored) {}
            final int priority = prio;
            final Object dispFinal = disp;
            final boolean[] closed = new boolean[]{false};
            final float[] startProgress = new float[]{0f};
            final Context ctx = panel.getContext();

            final Object[] localProxyRef = new Object[1];
            Runnable closeAction = new Runnable() {
                @Override public void run() {
                    if (closed[0]) return;
                    closed[0] = true;
                    unregister(dispFinal, localProxyRef[0]);
                    MotionDialogShell.closeDialogAnimated(dlg, panel);
                }
            };

            InvocationHandler ih = new InvocationHandler() {
                @Override public Object invoke(Object proxy, Method method, Object[] args) {
                    String n = method.getName();
                    try {
                        if ("equals".equals(n) && args != null && args.length == 1) return proxy == args[0];
                        if ("hashCode".equals(n)) return System.identityHashCode(proxy);
                        if ("toString".equals(n)) return "MotionBackCallback";
                        if ("onBackProgressed".equals(n)) {
                            if (MotionFx.isFull() && Build.VERSION.SDK_INT >= 34 && args != null && args.length > 0 && args[0] != null) {
                                Object ev = args[0];
                                float p = ((Float) ev.getClass().getMethod("getProgress").invoke(ev)).floatValue();
                                startProgress[0] = p;
                                float mp = maxProgressRatio(ctx);
                                panel.animate().cancel();
                                panel.setScaleX(1f - mp * progressScaleFactor(p));
                                panel.setScaleY(1f - mp * progressScaleFactor(p));
                                panel.setAlpha(1f - 0.35f * p);
                                panel.setTranslationX(-mp * p * 160f);
                            }
                            return null;
                        }
                        if ("onBackCancelled".equals(n)) {
                            float dur = MotionFx.dur(180);
                            if (dur <= 0) {
                                panel.setScaleX(1f); panel.setScaleY(1f); panel.setAlpha(1f); panel.setTranslationX(0f);
                            } else {
                                panel.animate().scaleX(1f).scaleY(1f).alpha(1f).translationX(0f)
                                        .setDuration((long) dur).setInterpolator(MotionFx.isFull() ? MotionFx.SPRING_SOFT : MotionFx.EASE_STANDARD).start();
                            }
                            return null;
                        }
                        if ("onBackInvoked".equals(n)) {
                            closeAction.run();
                            return null;
                        }
                    } catch (Throwable ignored) {}
                    return null;
                }
            };
            Object proxy = Proxy.newProxyInstance(proxyIface.getClassLoader(), new Class<?>[]{proxyIface}, ih);
            localProxyRef[0] = proxy;
            register(disp, proxy, priority);

            View decor = w.getDecorView();
            if (decor != null) {
                decor.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                    @Override public void onViewAttachedToWindow(View v) {}
                    @Override public void onViewDetachedFromWindow(View v) {
                        closed[0] = true;
                        unregister(dispFinal, localProxyRef[0]);
                    }
                });
            }
        } catch (Throwable ignored) {}
    }



    private static float progressScaleFactor(float p) {
        return 0.28f * p;
    }

    private static void register(Object disp, Object proxy, int prio) {
        try {
            Method m = disp.getClass().getMethod("registerOnBackInvokedCallback", int.class, Class.forName("android.window.OnBackInvokedCallback"));
            m.invoke(disp, prio, proxy);
        } catch (Throwable ignored) {}
    }

    private static void unregister(Object disp, Object proxy) {
        if (disp == null || proxy == null) return;
        try {
            Method m = disp.getClass().getMethod("unregisterOnBackInvokedCallback", Class.forName("android.window.OnBackInvokedCallback"));
            m.invoke(disp, proxy);
        } catch (Throwable ignored) {}
    }

    /** Generic Activity-level predictive back callback (OOBE flow). */
    public static Object registerActivityCallback(Activity act, Object handlerProxy, int priority) {
        if (act == null || Build.VERSION.SDK_INT < 33 || handlerProxy == null) return null;
        try {
            Object disp = act.getClass().getMethod("getOnBackInvokedDispatcher").invoke(act);
            if (disp == null) disp = act.getWindow().getClass().getMethod("getOnBackInvokedDispatcher").invoke(act.getWindow());
            if (disp == null) return null;
            register(disp, handlerProxy, priority);
            return disp;
        } catch (Throwable ignored) {}
        return null;
    }

    public static void unregisterActivityCallback(Object disp, Object proxy) {
        unregister(disp, proxy);
    }

    public static Class<?> backAnimationCallbackClass() {
        try { return Class.forName("android.window.OnBackAnimationCallback"); } catch (Throwable t) { return null; }
    }

    public static Class<?> backCallbackClass() {
        try { return Class.forName("android.window.OnBackInvokedCallback"); } catch (Throwable t) { return null; }
    }
}
