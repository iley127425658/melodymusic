package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Font-only scaling for self-developed native Views (pages and dialogs).
 * Reads SharedPreferences("aura.settings"): uiScalePreset (PERCENT_50..150 / CUSTOM)
 * and customUiScalePercentHundredths (int, 10000 = 1.0x).
 * Spacing, corner radius and icons are intentionally NOT scaled here.
 * No sComposeFontScale is applied.
 */
public final class UiTextScale {
    public static final int TITLE = 0;
    public static final int BODY = 1;
    public static final int SMALL = 2;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile Context sAppCtx;
    private static volatile boolean sInited = false;
    private static volatile float sScale = 1.0f;

    private static final Map<View, Boolean> sWatched = Collections.synchronizedMap(new WeakHashMap<View, Boolean>());
    private static final Map<TextView, float[]> sTextBase = Collections.synchronizedMap(new WeakHashMap<TextView, float[]>());
    private static final Map<ViewGroup, Boolean> sHierarchy = Collections.synchronizedMap(new WeakHashMap<ViewGroup, Boolean>());

    private static Object sPrefsListener = null;

    private UiTextScale() {}

    private static void ensureInit(Context ctx) {
        if (sInited) {
            if (sAppCtx == null && ctx != null) {
                try { sAppCtx = ctx.getApplicationContext(); } catch (Throwable ignored) {}
            }
            return;
        }
        synchronized (UiTextScale.class) {
            if (sInited) return;
            Context c = ctx != null ? ctx.getApplicationContext() : null;
            if (c == null) {
                try {
                    Class<?> at = Class.forName("android.app.ActivityThread");
                    Method m = at.getDeclaredMethod("currentApplication");
                    m.setAccessible(true);
                    Object app = m.invoke(null);
                    if (app instanceof Context) c = ((Context) app).getApplicationContext();
                } catch (Throwable ignored) {}
            }
            if (c == null) return; // retry next time with a real context
            sAppCtx = c;
            try {
                final SharedPreferences prefs = c.getSharedPreferences("aura.settings", 0);
                sScale = readScale(prefs);
                // Keep a strong reference so SharedPreferences' weak listener set cannot GC us.
                final SharedPreferences.OnSharedPreferenceChangeListener lis =
                        new SharedPreferences.OnSharedPreferenceChangeListener() {
                            @Override
                            public void onSharedPreferenceChanged(SharedPreferences p, String key) {
                                if (key == null || "uiScalePreset".equals(key) || "customUiScalePercentHundredths".equals(key)) {
                                    try { sScale = readScale(prefs); } catch (Throwable ignored) {}
                                    MAIN.post(new Runnable() {
                                        @Override public void run() { applyAllWatched(); }
                                    });
                                }
                            }
                        };
                prefs.registerOnSharedPreferenceChangeListener(lis);
                sPrefsListener = lis;
            } catch (Throwable ignored) {}
            sInited = true;
        }
    }

    private static float readScale(SharedPreferences prefs) {
        float val = 1.0f;
        try {
            String preset = prefs.getString("uiScalePreset", "PERCENT_100");
            if (preset != null) {
                preset = preset.trim();
                if ("CUSTOM".equals(preset)) {
                    int h = prefs.getInt("customUiScalePercentHundredths", 10000);
                    val = h / 10000f;
                } else if (preset.startsWith("PERCENT_")) {
                    String num = preset.substring(8).trim();
                    val = Float.parseFloat(num) / 100f;
                } else if ("100".equals(preset)) {
                    val = 1.0f;
                }
            }
        } catch (Throwable ignored) {
            val = 1.0f;
        }
        if (Float.isNaN(val) || Float.isInfinite(val) || val < 0.4f || val > 2.0f) val = 1.0f;
        return val;
    }

    public static float scale(Context ctx) {
        ensureInit(ctx);
        return sScale;
    }

    public static float scaleCurrent() {
        return scale(sAppCtx);
    }

    public static int tierFor(float baseSp) {
        if (baseSp >= 16f) return TITLE;
        if (baseSp >= 11f) return BODY;
        return SMALL;
    }

    private static float floorFor(int tier) {
        return tier == TITLE ? 10f : (tier == BODY ? 11f : 9f);
    }

    private static float applyFloor(float spVal, int tier) {
        float fl = floorFor(tier);
        return spVal < fl ? fl : spVal;
    }

    /** basePx is an unscaled pixel size (already multiplied by density); returns scaled pixel size. */
    public static float px(Context ctx, float basePx, int tier) {
        float density = density(ctx);
        float baseDp = density > 0.5f ? basePx / density : basePx;
        float s = scale(ctx);
        float scaledDp = baseDp * s;
        if (Math.abs(s - 1.0f) > 0.001f) scaledDp = applyFloor(scaledDp, tier);
        return scaledDp * density;
    }

    /** Returns scaled SP value (caller sets via COMPLEX_UNIT_SP). */
    public static float sp(Context ctx, float baseSp, int tier) {
        float s = scale(ctx);
        float v = baseSp * s;
        if (Math.abs(s - 1.0f) > 0.001f) v = applyFloor(v, tier);
        return v;
    }

    private static float density(Context c) {
        try {
            if (c != null) return c.getResources().getDisplayMetrics().density;
        } catch (Throwable ignored) {}
        try { return android.content.res.Resources.getSystem().getDisplayMetrics().density; }
        catch (Throwable ignored) { return 2.75f; }
    }

    /** Smali/Java hook: idempotently scale all current and future TextViews under root. */
    public static void watch(Object rootObj) {
        if (!(rootObj instanceof View)) return;
        final View root = (View) rootObj;
        ensureInit(root.getContext());
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(new Runnable() {
                @Override public void run() { watch(root); }
            });
            return;
        }
        try {
            sWatched.put(root, Boolean.TRUE);
            applyTree(root);
        } catch (Throwable ignored) {}
    }

    private static void applyAllWatched() {
        ArrayList<View> snapshot = new ArrayList<View>();
        synchronized (sWatched) {
            for (Map.Entry<View, Boolean> e : sWatched.entrySet()) {
                View v = e.getKey();
                if (v != null) snapshot.add(v);
            }
        }
        for (View root : snapshot) {
            try { applyTree(root); } catch (Throwable ignored) {}
        }
    }

    private static void applyTree(View v) {
        if (v == null) return;
        if (v instanceof TextView) {
            scaleTextView((TextView) v);
        } else if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            attachHierarchyListener(vg);
            int n = vg.getChildCount();
            for (int i = 0; i < n; i++) {
                try { applyTree(vg.getChildAt(i)); } catch (Throwable ignored) {}
            }
        }
    }

    private static void scaleTextView(TextView tv) {
        Context ctx = tv.getContext();
        float density = density(ctx);
        float fontScale = 1.0f;
        try {
            fontScale = ctx.getResources().getConfiguration().fontScale;
            if (fontScale <= 0.1f) fontScale = 1.0f;
        } catch (Throwable ignored) {}
        float scaledDensity = density * fontScale;

        float[] entry = sTextBase.get(tv);
        float curPx = tv.getTextSize();
        if (entry == null || entry[1] < 0f || Math.abs(curPx - entry[1]) > 0.5f) {
            float baseSp = curPx / scaledDensity;
            if (baseSp <= 0.1f) baseSp = 14f;
            entry = new float[]{baseSp, -1f};
            sTextBase.put(tv, entry);
        }
        float s = scale(ctx);
        float targetSp = entry[0] * s;
        if (Math.abs(s - 1.0f) > 0.001f) targetSp = applyFloor(targetSp, tierFor(entry[0]));
        float targetPx = targetSp * scaledDensity;
        if (Math.abs(curPx - targetPx) > 0.05f) {
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, targetSp);
        }
        entry[1] = tv.getTextSize();
    }

    private static void attachHierarchyListener(final ViewGroup vg) {
        if (sHierarchy.containsKey(vg)) return;
        sHierarchy.put(vg, Boolean.TRUE);
        try {
            vg.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
                @Override
                public void onChildViewAdded(View parent, final View child) {
                    if (child == null) return;
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            try { applyTree(child); } catch (Throwable ignored) {}
                        }
                    });
                }

                @Override
                public void onChildViewRemoved(View parent, View child) {}
            });
        } catch (Throwable ignored) {}
    }
}
