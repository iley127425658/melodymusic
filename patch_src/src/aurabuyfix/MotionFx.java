package aurabuyfix;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.view.View;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/** Motion strength tiers (0 full, 1 lite, 2 off) and unified motion tokens. */
public final class MotionFx {
    public static final int DUR_FAST = 120;
    public static final int DUR_SHORT = 180;
    public static final int DUR_MID = 250;
    public static final int DUR_LONG = 300;
    public static final int DUR_STAGGER = 65;

    public static final Interpolator EASE_STANDARD = new PathInterpolator(0.4f, 0f, 0.2f, 1f);
    public static final Interpolator EASE_EMPHASIZED = new PathInterpolator(0.32f, 0.72f, 0f, 1f);
    public static final Interpolator SPRING_SOFT = new Interpolator() {
        private final double zeta = 0.88;
        private final double wn = 19.5;
        private final double wd = wn * Math.sqrt(1.0 - zeta * zeta);
        private final double endVal = resp(0.24);
        private double resp(double t) {
            return 1.0 - Math.exp(-zeta * wn * t) * (Math.cos(wd * t) + (zeta * wn / wd) * Math.sin(wd * t));
        }
        @Override public float getInterpolation(float input) {
            if (input <= 0f) return 0f;
            if (input >= 1f) return 1f;
            return (float) (resp(input * 0.24) / endVal);
        }
    };

    private static final String PREF = "aurabuyfix_motion";
    private static final List<WeakReference<Runnable>> sListeners = new ArrayList<>();
    private static final WeakHashMap<View, Boolean> sPressBound = new WeakHashMap<>();
    private static final Handler sMain = new Handler(Looper.getMainLooper());
    private static Application sApp;
    private static boolean sInited = false;
    private static boolean sPowerSave = false;
    private static WeakReference<Activity> sTopActivity = new WeakReference<>(null);

    private MotionFx() {}

    public static void init(Application app) {
        if (app == null) return;
        sApp = app;
        SharedPreferences p = app.getSharedPreferences(PREF, 0);
        sPowerSave = isPowerSave(app);
        if (sInited) return;
        sInited = true;
        try {
            IntentFilter f = new IntentFilter("android.os.action.POWER_SAVE_MODE_CHANGED");
            app.registerReceiver(new BroadcastReceiver() {
                @Override public void onReceive(Context context, Intent intent) {
                    sPowerSave = isPowerSave(app);
                    notifyChanged();
                }
            }, f);
        } catch (Throwable ignored) {}
        try {
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) {}
                @Override public void onActivityStarted(Activity activity) {}
                @Override public void onActivityResumed(final Activity activity) {
                    sTopActivity = new WeakReference<>(activity);
                    try {
                        View decor = activity.getWindow().getDecorView();
                        decor.post(new Runnable() {
                            @Override public void run() {
                                try { ScrollFeel.attachActivity(activity); } catch (Throwable ignored) {}
                            }
                        });
                    } catch (Throwable ignored) {}
                }
                @Override public void onActivityPaused(Activity activity) {}
                @Override public void onActivityStopped(Activity activity) {}
                @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) {}
                @Override public void onActivityDestroyed(Activity activity) {}
            });
        } catch (Throwable ignored) {}
        try {
            app.registerComponentCallbacks(new android.content.ComponentCallbacks() {
                @Override public void onConfigurationChanged(android.content.res.Configuration newConfig) {
                    try { Activity a = sTopActivity.get(); if (a != null) ThemeFade.onNightModeChange(a); } catch (Throwable ignored) {}
                }
                @Override public void onLowMemory() {}
            });
        } catch (Throwable ignored) {}
        notifyChanged();
    }

    private static boolean isPowerSave(Context ctx) {
        try {
            PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
            return pm != null && pm.isPowerSaveMode();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static Activity topActivity() {
        try { return sTopActivity.get(); } catch (Throwable ignored) { return null; }
    }

    public static Context appContext() {
        try { if (sApp != null) return sApp.getApplicationContext(); } catch (Throwable ignored) {}
        Activity a = topActivity();
        return a != null ? a.getApplicationContext() : null;
    }

    public static int level() {
        try {
            Context c = appContext();
            if (c != null) return c.getSharedPreferences(PREF, 0).getInt("level", 0);
        } catch (Throwable ignored) {}
        return 0;
    }

    public static int effectiveLevel() {
        int l = level();
        if (l < 0 || l > 2) l = 0;
        Context c = appContext();
        if (c != null && isPowerSave(c)) return Math.max(l, 1);
        return l;
    }

    public static boolean isFull() { return effectiveLevel() == 0; }
    public static boolean isLite() { return effectiveLevel() == 1; }
    public static boolean isOff() { return effectiveLevel() == 2; }

    public static int dur(int baseMs) {
        if (isOff()) return 0;
        if (isLite()) return Math.min(baseMs, 120);
        return baseMs;
    }

    public static boolean animationsEnabled(Context ctx) {
        return !isOff();
    }

    public static void setLevel(int lv) {
        try {
            Context c = appContext();
            if (c != null) c.getSharedPreferences(PREF, 0).edit().putInt("level", lv).apply();
        } catch (Throwable ignored) {}
        notifyChanged();
    }

    public static void addListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) {
            sListeners.add(new WeakReference<>(r));
        }
    }

    public static void removeListener(Runnable r) {
        if (r == null) return;
        synchronized (sListeners) {
            for (int i = sListeners.size() - 1; i >= 0; i--) {
                Runnable rr = sListeners.get(i).get();
                if (rr == null || rr == r) sListeners.remove(i);
            }
        }
    }

    public static void notifyChanged() {
        sMain.post(new Runnable() {
            @Override public void run() {
                List<WeakReference<Runnable>> snapshot;
                synchronized (sListeners) {
                    snapshot = new ArrayList<>(sListeners);
                    for (int i = sListeners.size() - 1; i >= 0; i--) {
                        if (sListeners.get(i).get() == null) sListeners.remove(i);
                    }
                }
                for (WeakReference<Runnable> ref : snapshot) {
                    try {
                        Runnable r = ref.get();
                        if (r != null) r.run();
                    } catch (Throwable ignored) {}
                }
            }
        });
    }

    /** Press feedback matching MotionFx tiers. Touch listener returns false so clicks still fire. */
    private static final class MotionPress implements android.view.View.OnTouchListener {
        private final float targetScale;
        MotionPress(float s) { this.targetScale = s > 0.5f && s < 1.0f ? s : 0.96f; }
        @Override public boolean onTouch(View view, android.view.MotionEvent event) {
            int a = event.getActionMasked();
            if (a == android.view.MotionEvent.ACTION_DOWN) {
                int lv = effectiveLevel();
                try { view.performHapticFeedback(1); } catch (Throwable ignored) {}
                view.animate().cancel();
                if (lv == 2) {
                    view.setScaleX(1f); view.setScaleY(1f); view.setAlpha(1f);
                } else if (lv == 1) {
                    view.animate().alpha(0.86f).setDuration(120).setInterpolator(EASE_STANDARD).start();
                } else {
                    view.animate().scaleX(targetScale).scaleY(targetScale).setDuration(120).setInterpolator(EASE_STANDARD).start();
                }
            } else if (a == android.view.MotionEvent.ACTION_UP || a == android.view.MotionEvent.ACTION_CANCEL) {
                int lv = effectiveLevel();
                view.animate().cancel();
                if (lv == 2) {
                    view.setScaleX(1f); view.setScaleY(1f); view.setAlpha(1f);
                } else if (lv == 1) {
                    view.animate().alpha(1f).setDuration(120).setInterpolator(EASE_STANDARD).start();
                } else {
                    view.animate().scaleX(1f).scaleY(1f).setDuration(180).setInterpolator(SPRING_SOFT).start();
                }
            }
            return false;
        }
    }

    public static void press(View v, float scale) {
        if (v == null) return;
        try { v.setOnTouchListener(new MotionPress(scale)); } catch (Throwable ignored) {}
    }

    public static void cancelAllOn(View v) {
        try {
            if (v != null) { v.animate().cancel(); v.setScaleX(1f); v.setScaleY(1f); v.setAlpha(1f); }
        } catch (Throwable ignored) {}
    }
}
