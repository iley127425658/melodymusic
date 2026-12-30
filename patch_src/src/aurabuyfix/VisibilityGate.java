package aurabuyfix;

import android.app.Activity;
import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.view.View;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

public final class VisibilityGate {
    private static volatile boolean sScreenOn = true;
    private static volatile int sStartedActivities = 1;
    private static volatile boolean sAppFg = true;
    private static Application sApp;
    private static boolean sInited = false;
    private static final Rect sRect = new Rect();
    private static final List<WeakReference<Runnable>> sListeners = new ArrayList<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Method mPowerGuardBg;

    private VisibilityGate() {}

    public static void init(Application app) {
        if (app == null) return;
        sApp = app;
        if (sInited) return;
        sInited = true;
        try {
            IntentFilter f = new IntentFilter();
            f.addAction(Intent.ACTION_SCREEN_OFF);
            f.addAction(Intent.ACTION_SCREEN_ON);
            f.addAction(Intent.ACTION_USER_PRESENT);
            app.registerReceiver(new BroadcastReceiver() {
                @Override public void onReceive(Context context, Intent intent) {
                    String a = intent != null ? intent.getAction() : null;
                    if (Intent.ACTION_SCREEN_OFF.equals(a)) sScreenOn = false;
                    else if (Intent.ACTION_SCREEN_ON.equals(a) || Intent.ACTION_USER_PRESENT.equals(a)) sScreenOn = true;
                    notifyListeners();
                }
            }, f);
        } catch (Throwable ignored) {}
        try {
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) {}
                @Override public void onActivityStarted(Activity activity) {
                    sStartedActivities++;
                    sAppFg = true;
                    notifyListeners();
                }
                @Override public void onActivityResumed(Activity activity) {
                    sAppFg = true;
                    sScreenOn = true;
                    notifyListeners();
                }
                @Override public void onActivityPaused(Activity activity) {}
                @Override public void onActivityStopped(Activity activity) {
                    sStartedActivities--;
                    if (sStartedActivities <= 0) { sStartedActivities = 0; sAppFg = false; }
                    notifyListeners();
                }
                @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) {}
                @Override public void onActivityDestroyed(Activity activity) {}
            });
        } catch (Throwable ignored) {}
        try {
            Class<?> pg = Class.forName("aurabuyfix.PowerGuard");
            mPowerGuardBg = pg.getMethod("isBackgroundOrLocked");
            mPowerGuardBg.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static boolean allowAmbientMotion() {
        try {
            if (!sScreenOn) return false;
            if (!sAppFg && sStartedActivities <= 0) return false;
            Context ctx = sApp;
            if (ctx != null) {
                PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
                if (pm != null && !pm.isInteractive()) return false;
            }
            if (mPowerGuardBg != null) {
                Object r = mPowerGuardBg.invoke(null);
                if (r instanceof Boolean && ((Boolean) r).booleanValue()) return false;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static boolean allowForAmbientView(View v) {
        return allowAmbientMotion();
    }

    public static boolean isViewVisible(View v) {
        if (!allowAmbientMotion() || v == null) return false;
        try {
            if (!v.isAttachedToWindow() || !v.isShown() || v.getWindowVisibility() != View.VISIBLE) return false;
            if (v.getAlpha() <= 0.05f) return false;
            synchronized (sRect) {
                return v.getGlobalVisibleRect(sRect) && sRect.width() > 0 && sRect.height() > 0;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static void addListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) { sListeners.add(new WeakReference<>(r)); }
    }

    public static void removeListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) {
            for (int i = sListeners.size() - 1; i >= 0; i--) {
                Runnable x = sListeners.get(i).get();
                if (x == null || x == r) sListeners.remove(i);
            }
        }
    }

    private static void notifyListeners() {
        MAIN.post(new Runnable() {
            @Override public void run() {
                List<Runnable> run = new ArrayList<>();
                synchronized (sListeners) {
                    for (int i = sListeners.size() - 1; i >= 0; i--) {
                        Runnable r = sListeners.get(i).get();
                        if (r == null) sListeners.remove(i);
                        else run.add(r);
                    }
                }
                for (Runnable r : run) {
                    try { r.run(); } catch (Throwable ignored) {}
                }
            }
        });
    }
}
