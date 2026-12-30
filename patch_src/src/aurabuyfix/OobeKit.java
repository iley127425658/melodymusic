package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/** Entry bridge for host c05.j OOBE composition; state, completion idempotency & host setting writes. */
public final class OobeKit {
    public static final int STEP_WELCOME = 0;
    public static final int STEP_PREP = 1;
    public static final int STEP_AGREEMENTS = 2;
    public static final int STEP_FEATURES = 3;
    public static final int STEP_COMPLETE = 4;
    public static final int STEP_LEGAL = 5;

    public static volatile int step = 0;
    public static volatile int legalDoc = 0;
    public static volatile int cardIndex = 0;
    public static volatile boolean agreed = false;

    private static final AtomicBoolean sCompleted = new AtomicBoolean(false);
    private static volatile Object sModel;
    private static volatile Object sOnFinished;
    private static volatile OobeFlowView sFlowView;
    private static volatile boolean sSessionMounted = false;

    private OobeKit() {}

public static void render(final Object model, final Object onFinished, final Object composer, int changed) {
        sModel = model;
        sOnFinished = onFinished;
        if (!sSessionMounted) {
            try { sCompleted.set(false); } catch (Throwable ignored) {}
        }
        CRef.group(composer, 0x5b71c001, new CRef.Body() {
            @Override public void run() {
                try {
                    OobeCrashShield.onEnter(null);
                } catch (Throwable ignored) {}
                try {
                    Object factory = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object ctxObj) {
                            Context ctx = ctxObj instanceof Context ? (Context) ctxObj : MotionFx.topActivity();
                            if (ctx == null) ctx = modelContext(model);
                            final View anchor = new View(ctx);
                            anchor.setAlpha(0f);
                            OobeCrashShield.trace(ctx, "slot anchor created", false);
                            anchor.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                                @Override public void onViewAttachedToWindow(View v) {
                                    try { OobeCrashShield.trace(v.getContext(), "slot anchor attached -> mountOverlay", false); } catch (Throwable ignored) {}
                                    mountOverlay(v.getContext());
                                }
                                @Override public void onViewDetachedFromWindow(View v) {
                                    try { OobeCrashShield.trace(v.getContext(), "slot anchor detached -> unmountOverlay", false); } catch (Throwable ignored) {}
                                    unmountOverlay(v.getContext());
                                }
                            });
                            mountOverlay(ctx);
                            return anchor;
                        }
                    });
                    Object update = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object viewObj) {
                            try {
                                if (viewObj instanceof View) {
                                    mountOverlay(((View) viewObj).getContext());
                                }
                                return CRef.unit();
                            } catch (Throwable t) { return CRef.unit(); }
                        }
                    });
                    Object sizeMod = CRef.fillMaxS(1.0f);
                    CRef.androidView(factory, sizeMod, update, composer, 0);
                } catch (Throwable t) {
                    OobeCrashShield.trace(null, "render slot err " + t, true);
                }
            }
        });
    }

    private static synchronized void mountOverlay(final Context ctxHint) {
        try {
            Context base = ctxHint != null ? ctxHint : MotionFx.appContext();
            Activity act = findActivityFrom(base);
            if (act == null) act = MotionFx.topActivity();
            if (act == null) {
                OobeCrashShield.trace(base, "mountOverlay no activity yet", false);
                return;
            }
            sSessionMounted = true;
            OobeCrashShield.onEnter(act);
            if (sFlowView != null && sFlowView.getParent() != null) {
                return;
            }
            final Activity fAct = act;
            final Object mdl = sModel;
            final Object cb = sOnFinished;
            android.os.Handler mainH = new android.os.Handler(android.os.Looper.getMainLooper());
            mainH.post(new Runnable() {
                @Override public void run() {
                    try {
                        if (sFlowView != null && sFlowView.getParent() != null) return;
                        ViewGroup root = fAct.getWindow().getDecorView().findViewById(android.R.id.content);
                        if (root == null) root = (ViewGroup) fAct.getWindow().getDecorView();
                        OobeFlowView v = new OobeFlowView(fAct);
                        sFlowView = v;
                        v.bind(mdl, cb);
                        root.addView(v, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                        OobeCrashShield.trace(fAct, "overlay added on content root children=" + root.getChildCount(), false);
                    } catch (Throwable t) {
                        OobeCrashShield.trace(fAct, "overlay post mount err " + t, true);
                    }
                }
            });
        } catch (Throwable t) {
            OobeCrashShield.trace(ctxHint, "mountOverlay err " + t, true);
        }
    }

    public static synchronized void unmountOverlay(Context ctx) {
        OobeCrashShield.trace(ctx, "unmountOverlay step=" + step, false);
        try {
            if (sFlowView != null) {
                if (sFlowView.getParent() instanceof ViewGroup) {
                    ((ViewGroup) sFlowView.getParent()).removeView(sFlowView);
                }
                sFlowView = null;
            }
        } catch (Throwable ignored) {}
        sSessionMounted = false;
        OobeCrashShield.onExit();
    }

    private static Activity findActivityFrom(Context c) {
        int guard = 0;
        while (c != null && guard++ < 16) {
            if (c instanceof Activity) return (Activity) c;
            if (!(c instanceof android.content.ContextWrapper)) return null;
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    private static Context modelContext(Object m) { return MotionFx.appContext(); }

public static void complete(Object viewContext) {
        if (!sCompleted.compareAndSet(false, true)) return;
        OobeCrashShield.trace(null, "OobeKit.complete called", false);
        try { unmountOverlay(viewContext instanceof Context ? (Context) viewContext : MotionFx.appContext()); } catch (Throwable ignored) {}
        try {
            Object cb = sOnFinished;
            if (cb == null) return;
            try {
                Method m = Class.forName("lc2").getMethod("a");
                m.invoke(cb);
            } catch (Throwable t1) {
                try {
                    Method m2 = cb.getClass().getMethod("a");
                    m2.setAccessible(true);
                    m2.invoke(cb);
                } catch (Throwable t2) {
                    OobeCrashShield.trace(null, "complete callback err " + t2, true);
                }
            }
        } catch (Throwable t) {
            OobeCrashShield.trace(null, "complete err " + t, true);
        }
    }

    public static void setLanguage(String lang) {
        if (!"zh".equals(lang) && !"en".equals(lang) && !"ja".equals(lang)) lang = "zh";
        Context ctx = MotionFx.appContext();
        if (ctx == null) ctx = MotionFx.topActivity();
        try {
            ctx.getSharedPreferences("aura.settings", 0).edit().putString("language", lang).commit();
        } catch (Throwable ignored) {}
        pushOhFromPrefs(ctx);
        // Update runtime language state & JSON dictionaries (ew2.a/b/c)
        try {
            Class<?> ew2 = Class.forName("ew2");
            Object fa = ew2.getField("a").get(null);
            Object lb = fa.getClass().getMethod("getValue").invoke(fa);
            ensureLangJson(ctx, "en");
            ensureLangJson(ctx, "ja");
            fa.getClass().getMethod("setValue", Object.class).invoke(fa, lang);
        } catch (Throwable ignored) {}
    }

    private static void ensureLangJson(Context ctx, String lang) {
        try {
            Class<?> ew2 = Class.forName("ew2");
            Field target = ew2.getField("en".equals(lang) ? "b" : "c");
            Object holder = target.get(null);
            Method getV = holder.getClass().getMethod("getValue");
            Object cur = getV.invoke(holder);
            if (cur instanceof JSONObject && ((JSONObject) cur).length() > 0) return;
            JSONObject root = readAssetJson(ctx, "languages/" + lang + ".json");
            if (root == null) return;
            JSONObject strings = root.optJSONObject("strings");
            if (strings == null) strings = root;
            holder.getClass().getMethod("setValue", Object.class).invoke(holder, strings);
        } catch (Throwable ignored) {}
    }

    private static JSONObject readAssetJson(Context ctx, String name) {
        try {
            InputStream in = ctx.getAssets().open(name);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
            in.close();
            return new JSONObject(new String(out.toByteArray(), Charset.forName("UTF-8")));
        } catch (Throwable t) { return null; }
    }

    public static String getCloudSource() {
        try {
            Context ctx = MotionFx.appContext();
            String s = ctx.getSharedPreferences("aura.settings", 0).getString("cloudSource", "all");
            if ("netease".equals(s) || "qq".equals(s) || "kugou".equals(s) || "all".equals(s)) return s;
        } catch (Throwable ignored) {}
        return "all";
    }

    public static void setCloudSource(String src) {
        Context ctx = MotionFx.appContext();
        if (ctx == null) ctx = MotionFx.topActivity();
        try {
            ctx.getSharedPreferences("aura.settings", 0).edit()
                    .putString("cloudSource", src)
                    .putString("cloudSearchSource", src)
                    .commit();
        } catch (Throwable ignored) {}
        pushOhFromPrefs(ctx);
    }

    private static void pushOhFromPrefs(Context ctx) {
        if (ctx == null) return;
        try {
            Method mo = Class.forName("fj7").getMethod("o", Context.class);
            mo.setAccessible(true);
            Object newOh = mo.invoke(null, ctx);
            // Apply into AuraApplication.x() Laz field l (b55 MutableState<oh>)
            Object app = null;
            try { app = MotionFx.appContext(); } catch (Throwable ignored) {}
            Method mx = app.getClass().getMethod("x");
            Object laz = mx.invoke(app);
            Field fl = laz.getClass().getField("l");
            Object holder = fl.get(laz);
            holder.getClass().getMethod("setValue", Object.class).invoke(holder, newOh);
            try {
                Method mp = Class.forName("fj7").getMethod("p", Context.class);
                mp.invoke(null, ctx);
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    public static String readLegal(Context ctx, int doc, String lang) {
        String file = doc == 0 ? "user_agreement.txt" : (doc == 1 ? "disclaimer.txt" : "privacy.txt");
        String text = readAssetText(ctx, "legal/" + lang + "/" + file);
        if (text == null && !"zh".equals(lang)) text = readAssetText(ctx, "legal/zh/" + file);
        if (text == null) text = "";
        return text.replace("AliveSmusic", "MelodyMusic").replace("ALIVESMUSIC", "MELODYMUSIC");
    }

    private static String readAssetText(Context ctx, String path) {
        try {
            InputStream in = ctx.getAssets().open(path);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
            in.close();
            return new String(out.toByteArray(), Charset.forName("UTF-8"));
        } catch (Throwable t) { return null; }
    }

    public static int rankOf(int s) {
        switch (s) {
            case STEP_WELCOME: return 0;
            case STEP_PREP: return 1;
            case STEP_AGREEMENTS: return 2;
            case STEP_LEGAL: return 3;
            case STEP_FEATURES: return 4;
            case STEP_COMPLETE: return 5;
            default: return s;
        }
    }
}

