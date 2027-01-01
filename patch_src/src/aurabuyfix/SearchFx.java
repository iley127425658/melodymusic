package aurabuyfix;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RenderEffect;
import android.graphics.Rect;
import android.graphics.RuntimeShader;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.Log;
import android.util.LruCache;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.PixelCopy;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.app.Activity;

import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

public final class SearchFx {
    private SearchFx() {}

    // ---------------- Constants & caches ----------------
    private static final int ACCENT_BLUE = Color.rgb(0, 113, 227);
    private static final String SNIP_NONE = "\u0001";
    private static final long MAX_TODO = 0L;

    private static volatile Handler sMain = null;
    private static volatile ExecutorService sLyricPool = null;
    private static volatile ExecutorService sCoverPool = null;

    private static final ConcurrentHashMap<String, Object> sBj4ByKey = new ConcurrentHashMap<String, Object>();
    private static final Map<Object, Object> sMq2ToBj4 = Collections.synchronizedMap(new IdentityHashMap<Object, Object>());
    private static final Map<Object, String> sPlatformByBj4 = Collections.synchronizedMap(new IdentityHashMap<Object, String>());
    private static final ConcurrentHashMap<String, String> sSnippetCache = new ConcurrentHashMap<String, String>();
    private static final Set<String> sSnippetInFlight = Collections.synchronizedSet(new HashSet<String>());
    private static final LruCache<String, Bitmap> sCoverCache = new LruCache<String, Bitmap>(48);
    private static final Set<String> sCoverInFlight = Collections.synchronizedSet(new HashSet<String>());

    // Compose state handles (created lazily)
    private static volatile Object sLyricModeState = null;     // Boolean
    private static volatile Object sVisibleCountState = null;  // Integer
    private static volatile Object sAnimElapsedState = null;   // Float (ms elapsed for first-batch stagger)

    private static volatile boolean sLyricMode = false;
    private static volatile boolean sBatchHasRenderedRows = false;
    private static volatile int sLastRealSize = 0;
    private static volatile int sLastDisplayedSize = 0;
    private static volatile int sPlainVisibleCount = 5;
    private static volatile String sCurrentQuery = "";
    private static volatile String sLastProcessedQueryKey = "";
    private static volatile boolean sLastProcessedLyricFlag = false;
    private static volatile Object sNativeLoadMoreLc2 = null;
    private static volatile boolean sNativeLoadInFlight = false;
    private static volatile long sLastAdvanceMs = 0L;
    private static volatile int sLastAutoFooterVc = -1;
    private static volatile WeakReference<Object> sModelRef = new WeakReference<Object>(null);
    private static volatile WeakReference<Context> sLastCtxRef = new WeakReference<Context>(null);
    private static volatile WeakReference<View> sSheetViewRef = new WeakReference<View>(null);
    private static volatile long sLastHandleDetachMs = 0L;
    private static volatile int sBatchGen = 1;
    private static volatile int sStaggerAssignedGen = -1;
    private static volatile Object sSheetFracState = null; // Float: sheet height fraction (K2 ime grow)
    private static volatile ValueAnimator sSheetFracAnim = null;
    private static volatile boolean sImeVisible = false;
    private static volatile WeakReference<Object> sVp2Ref = new WeakReference<Object>(null);
    private static volatile Object sSheetRootRef = null;
    private static volatile Object sSheetRootFor = null;
    // One-shot expand entry animation + sheet open state
    private static volatile Object sSheetEnterState = null; // Float 0..1
    private static volatile ValueAnimator sSheetEnterAnim = null;
    private static volatile Object sSheetDragState = null; // Float px: finger-follow drag offset
    private static volatile ValueAnimator sSheetDragAnim = null;
    private static volatile boolean sSheetOpen = false;
    private static final long ANIM_DURATION_MS = 240L;
    private static final long ANIM_DISMISS_MS = 200L;
    private static final android.view.animation.Interpolator ANIM_EASE = new PathInterpolator(0.2f, 0f, 0f, 1f);
    private static volatile float sScreenW = 0f;
    private static volatile float sScreenH = 0f;
    // Bottom inset band fill overlay (matches sheet glass color)
    private static volatile View sBandFillView = null;
    private static volatile boolean sBandColorSampled = false;
    private static volatile int sSampledBandColor = 0xFFB2B2B8;
    private static volatile WeakReference<Window> sWindowRef = new WeakReference<Window>(null);
    private static volatile Runnable sBandSamplerTask = null;
    private static volatile View sRootBgView = null;
    private static volatile Drawable sSavedRootBg = null;
    private static volatile boolean sRootBgSaved = false;
    private static volatile boolean sSavedNavColorValid = false;
    private static volatile int sSavedNavColor = 0;
    private static volatile View sPreDrawRoot = null;
    private static volatile ViewTreeObserver.OnPreDrawListener sBandPreDrawListener = null;
    private static volatile boolean sSavedLightNavValid = false;
    private static volatile boolean sSavedLightNavAppearance = false;
    private static volatile Runnable sPendingCloseTask = null;
    private static volatile long sLastBandSampleMs = 0L;
    private static volatile int sLastAppliedBandColor = 0;
    private static volatile boolean sLightNavDisabled = false;
    private static volatile boolean sBandPanelWindowAdded = false;
    // Public GraphicsLayerScope interface (ck2) methods: never reflect through non-public impl classes
    private static Method mCk2E, mCk2E0, mCk2P, mCk2O0, mCk2q0;

    private static final Map<String, Long> sRowDelayMs = new ConcurrentHashMap<String, Long>();
    private static final Set<String> sPlayedRowAnim = Collections.synchronizedSet(new HashSet<String>());

    // Theme ARGB cache updated on processResults & toggles
    private static volatile int sMainTextColor = 0xFF1C1C1E;
    private static volatile int sSubTextColor = 0xFF6E6E73;
    private static volatile long sSurfaceColorJ = 0L;
    private static volatile boolean sSurfaceColorKnown = false;

    // Cached reflection objects
    private static Class<?> clsJ21, clsYd2, clsKf4, clsF5, clsSa0, clsRg3, clsCd2, clsNc2, clsC66, clsN81, clsN71Lil2;
    private static Method mJ21D, mJ21G, mBoxA, mFillW, mFillH, mFillSize, mRound4, mRound1, mClip, mBg, mPad4, mGlLayer, mRg3M0;
    private static Method mToArgb, mComposerK;
    private static Field fXzLocal, fBj4KeyM;
    private static boolean sHostReflInit = false;

    // State setters helper (never called directly during composition)
    private static Handler mainH() {
        Handler h = sMain;
        if (h == null) {
            synchronized (SearchFx.class) {
                h = sMain;
                if (h == null) {
                    h = new Handler(Looper.getMainLooper());
                    sMain = h;
                }
            }
        }
        return h;
    }

    private static ExecutorService lyricPool() {
        ExecutorService p = sLyricPool;
        if (p == null) {
            synchronized (SearchFx.class) {
                p = sLyricPool;
                if (p == null) {
                    p = Executors.newFixedThreadPool(3, new ThreadFactory() {
                        @Override
                        public Thread newThread(Runnable r) {
                            Thread t = new Thread(r, "mm-lyric-fetch");
                            t.setDaemon(true);
                            return t;
                        }
                    });
                    sLyricPool = p;
                }
            }
        }
        return p;
    }

    private static ExecutorService coverPool() {
        ExecutorService p = sCoverPool;
        if (p == null) {
            synchronized (SearchFx.class) {
                p = sCoverPool;
                if (p == null) {
                    p = Executors.newFixedThreadPool(2, new ThreadFactory() {
                        @Override
                        public Thread newThread(Runnable r) {
                            Thread t = new Thread(r, "mm-cover-fetch");
                            t.setDaemon(true);
                            return t;
                        }
                    });
                    sCoverPool = p;
                }
            }
        }
        return p;
    }

    private static Object getLyricStateObj() {
        Object st = sLyricModeState;
        if (st == null) {
            try {
                st = CRef.mutableState(Boolean.valueOf(sLyricMode));
                sLyricModeState = st;
            } catch (Throwable ignored) {}
        }
        return st;
    }

    private static Object getVisibleCountStateObj() {
        Object st = sVisibleCountState;
        if (st == null) {
            try {
                st = CRef.mutableState(Integer.valueOf(5));
                sVisibleCountState = st;
            } catch (Throwable ignored) {}
        }
        return st;
    }

    private static Object getAnimElapsedStateObj() {
        Object st = sAnimElapsedState;
        if (st == null) {
            try {
                st = CRef.mutableState(Float.valueOf(1000f));
                sAnimElapsedState = st;
            } catch (Throwable ignored) {}
        }
        return st;
    }

    private static int currentVisibleCount() {
        try {
            Object st = getVisibleCountStateObj();
            if (st != null) {
                Object v = CRef.stGet(st);
                if (v instanceof Number) {
                    int n = ((Number) v).intValue();
                    sPlainVisibleCount = n;
                    return n;
                }
            }
        } catch (Throwable ignored) {}
        return sPlainVisibleCount;
    }

    private static void setVisibleCountAsync(final int n) {
        mainH().post(new Runnable() {
            @Override
            public void run() {
                try {
                    Object st = getVisibleCountStateObj();
                    if (st != null) CRef.stSet(st, Integer.valueOf(n));
                    sPlainVisibleCount = n;
                } catch (Throwable ignored) {}
            }
        });
    }

    private static void setLyricModeNow(boolean on) {
        sLyricMode = on;
        mainH().post(new Runnable() {
            @Override
            public void run() {
                try {
                    Object st = getLyricStateObj();
                    if (st != null) CRef.stSet(st, Boolean.valueOf(sLyricMode));
                } catch (Throwable ignored) {}
            }
        });
    }

    public static boolean isLyricMode() {
        return sLyricMode;
    }

    public static boolean isLyricModeState() {
        try {
            Object st = getLyricStateObj();
            if (st != null) {
                Object v = CRef.stGet(st);
                if (v instanceof Boolean) {
                    boolean b = ((Boolean) v).booleanValue();
                    sLyricMode = b;
                    return b;
                }
            }
        } catch (Throwable ignored) {}
        return sLyricMode;
    }

    public static boolean showCategoryChips(boolean orig) {
        try {
            // Keep native category tabs visible even when the lyrics category is selected.
            return orig;
        } catch (Throwable t) {
            return orig;
        }
    }

    public static boolean shouldEmitSuggestions() {
        return false;
    }

    public static boolean shouldEmitMessage() {
        try {
            return sCurrentQuery != null && sCurrentQuery.trim().length() > 0;
        } catch (Throwable t) {
            return true;
        }
    }

    public static boolean shouldShowInitialSkeleton(boolean z5) {
        try {
            if (!z5) return false;
            if (sBatchHasRenderedRows) return false;
            return true;
        } catch (Throwable t) {
            return z5;
        }
    }

    public static boolean effectiveLoadingFlag(boolean origP1) {
        try {
            return origP1 && !sBatchHasRenderedRows && sLastRealSize <= 0;
        } catch (Throwable t) {
            return origP1;
        }
    }

    public static boolean loadMoreKeepRows(boolean z5) {
        try {
            return z5 && sLastRealSize > 0;
        } catch (Throwable t) {
            return z5;
        }
    }

    // ---------------- Host reflection helpers ----------------
    private static synchronized void initHostRefl() throws Exception {
        if (sHostReflInit) return;
        clsJ21 = Class.forName("j21");
        clsYd2 = Class.forName("yd2");
        clsKf4 = Class.forName("kf4");
        clsF5 = Class.forName("f5");
        clsCd2 = Class.forName("cd2");
        clsNc2 = Class.forName("nc2");
        clsRg3 = Class.forName("rg3");
        mJ21D = null;
        try {
            mJ21D = clsJ21.getMethod("d", Object.class, Object.class, Object.class);
        } catch (Throwable ignored) {}
        try {
            mJ21G = clsJ21.getMethod("g", Object.class, clsYd2, int.class);
        } catch (Throwable ignored) {}
        mBoxA = Class.forName("d9").getMethod("a", clsKf4, clsF5, clsJ21, clsYd2, int.class, int.class);
        mFillW = Class.forName("bh6").getMethod("g", clsKf4, float.class);
        mFillH = Class.forName("bh6").getMethod("c", clsKf4, float.class);
        mFillSize = Class.forName("bh6").getMethod("e", clsKf4, float.class);
        mRound4 = Class.forName("u06").getMethod("c", float.class, float.class, float.class, float.class);
        mClip = Class.forName("qr5").getMethod("l", clsKf4, Class.forName("qd6"));
        mBg = Class.forName("ql7").getMethod("r", clsKf4, long.class, Class.forName("qd6"));
        mPad4 = Class.forName("ql7").getMethod("c0", clsKf4, float.class, float.class, float.class, float.class);
        mGlLayer = Class.forName("t97").getMethod("z", clsKf4, clsNc2);
        Class<?> ck2 = Class.forName("ck2");
        mCk2E = ck2.getMethod("E", float.class);
        mCk2E0 = ck2.getMethod("E0", float.class);
        mCk2P = ck2.getMethod("P", float.class);
        mCk2O0 = ck2.getMethod("O0", float.class);
        mCk2q0 = ck2.getMethod("q0", float.class);
        mRg3M0 = clsRg3.getMethod("m0", clsRg3, Object.class, clsCd2, int.class);
        mToArgb = Class.forName("v45").getMethod("a0", long.class);
        mComposerK = null;
        fXzLocal = Class.forName("yz0").getField("a");
        sHostReflInit = true;
    }

    private interface Cd2Fn {
        Object call(Object a, Object b, Object c);
    }

    private static Object newCd2Proxy(final Cd2Fn fn) throws Exception {
        Class<?> cd2Cls = Class.forName("cd2");
        return Proxy.newProxyInstance(cd2Cls.getClassLoader(), new Class<?>[]{cd2Cls}, new InvocationHandler() {
            @Override
            public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String n = method.getName();
                try {
                    if ("d".equals(n) && args != null && args.length == 3) {
                        return fn.call(args[0], args[1], args[2]);
                    }
                    if ("equals".equals(n)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                    if ("hashCode".equals(n)) return Integer.valueOf(System.identityHashCode(proxy));
                    if ("toString".equals(n)) return "SearchFxContent";
                } catch (Throwable ignored) {}
                return CRef.unit();
            }
        });
    }

    private static Object newJ21(int key, Cd2Fn fn) throws Exception {
        initHostRefl();
        Object proxy = newCd2Proxy(fn);
        return clsJ21.getConstructor(int.class, boolean.class, Class.forName("xc2"))
                .newInstance(Integer.valueOf(key), Boolean.TRUE, proxy);
    }

    private static Field fE5j = null;

    private static Object alignTopStart() {
        try {
            if (fE5j == null) fE5j = Class.forName("e5").getField("j");
            return fE5j.get(null);
        } catch (Throwable t) {
            logErr("alignTopStart", t);
            return null;
        }
    }

    private static void emitBox(Object mod, Object align, Object contentJ21, Object composer) {
        try {
            initHostRefl();
            Object al = align != null ? align : alignTopStart();
            // flags 0: keep explicit alignment (never substitute defaults)
            mBoxA.invoke(null, new Object[]{mod, al, contentJ21, composer, Integer.valueOf(0), Integer.valueOf(0)});
        } catch (Throwable t) {
            logErr("emitBox", t);
        }
    }

    private static Object fillMaxWMod(float f) {
        try { return mFillW.invoke(null, CRef.hf4(), Float.valueOf(f)); } catch (Throwable t) { return CRef.hf4(); }
    }

    private static Object themeLocal(Object composer) {
        try {
            Class<?> so5 = Class.forName("so5");
            return composer.getClass().getMethod("k", so5).invoke(composer, fXzLocal.get(null));
        } catch (Throwable t) {
            return null;
        }
    }

    private static long themePackedLong(Object xz, String[] names, long fallback) {
        if (xz != null) {
            for (int i = 0; i < names.length; i++) {
                try {
                    Object o = xz.getClass().getMethod(names[i]).invoke(xz);
                    if (o instanceof Long) return ((Long) o).longValue();
                } catch (Throwable ignored) {}
            }
        }
        return fallback;
    }

    private static int toArgb(long packedColor, int fallback) {
        try {
            Object o = mToArgb.invoke(null, Long.valueOf(packedColor));
            if (o instanceof Integer) return ((Integer) o).intValue();
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static void refreshThemeColors(Object composer) {
        try {
            initHostRefl();
            Object xz = themeLocal(composer);
            if (xz != null) {
                long surfJ = themePackedLong(xz, new String[]{"J", "z", "I"}, 0L);
                int surfA = toArgb(surfJ, 0xFFFFFFFF);
                if (Color.alpha(surfA) > 0) {
                    sSurfaceColorJ = surfJ;
                    sSurfaceColorKnown = true;
                }
                sMainTextColor = toArgb(themePackedLong(xz, new String[]{"u", "A"}, 0L), sMainTextColor);
                sSubTextColor = toArgb(themePackedLong(xz, new String[]{"y"}, 0L), sSubTextColor);
            }
        } catch (Throwable ignored) {}
    }

    private static void adaptFallbackColors(Context ctx) {
        try {
            if (ctx == null) return;
            int night = ctx.getResources().getConfiguration().uiMode & 0x30;
            if (night == 0x20) {
                sMainTextColor = 0xFFF2F2F7;
                sSubTextColor = 0xFF98989F;
            } else {
                sMainTextColor = 0xFF1C1C1E;
                sSubTextColor = 0xFF6E6E73;
            }
        } catch (Throwable ignored) {}
    }

    private static Object safeField(Object obj, String name) {
        if (obj == null) return null;
        try {
            return obj.getClass().getField(name).get(obj);
        } catch (Throwable ignored) {}
        try {
            Field f = obj.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(obj);
        } catch (Throwable ignored) {}
        return null;
    }

    private static String strField(Object obj, String name) {
        Object o = safeField(obj, name);
        return o instanceof String ? (String) o : null;
    }

    // ---------------- Subtitle & platform pill ----------------
    public static String cleanSubtitle(Object sObj) {
        if (!(sObj instanceof String)) return null;
        String s = (String) sObj;
        if (s.length() == 0) return s;
        try {
            String out = s.trim();
            for (int guard = 0; guard < 4; guard++) {
                boolean changed = false;
                String[] prefixes = {"QQ音乐", "网易云音乐", "酷狗音乐", "网易云", "酷狗", "QQ"};
                for (int i = 0; i < prefixes.length; i++) {
                    String p = prefixes[i];
                    if (out.startsWith(p)) {
                        String rest = out.substring(p.length());
                        String rt = rest.trim();
                        if (rt.startsWith("·") || rt.startsWith("•") || rt.startsWith("丨")) {
                            out = rt.substring(1).trim();
                            changed = true;
                            break;
                        } else if (rt.length() == 0) {
                            out = "";
                            changed = true;
                            break;
                        }
                    }
                }
                if (!changed) break;
            }
            return out;
        } catch (Throwable t) {
            return s;
        }
    }

    private static String detectPlatformForMq2(Object mq2) {
        try {
            Object bj4 = mq2 != null ? sMq2ToBj4.get(mq2) : null;
            if (bj4 != null) {
                String p = sPlatformByBj4.get(bj4);
                if (p != null) return p;
            }
            String rawSub = mq2 != null ? strField(mq2, "c") : null;
            if (rawSub != null) {
                String t = rawSub.trim();
                if (t.startsWith("QQ音乐") || t.startsWith("QQ")) return "qq";
                if (t.startsWith("网易云")) return "netease";
                if (t.startsWith("酷狗")) return "kugou";
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static void recordPlatform(Object bj4Item, String platform) {
        try {
            if (bj4Item != null && platform != null) {
                sPlatformByBj4.put(bj4Item, platform);
                if (sPlatformByBj4.size() > 900) {
                    // IdentityHashMap cleanup opportunistically
                    synchronized (sPlatformByBj4) {
                        if (sPlatformByBj4.size() > 1200) sPlatformByBj4.clear();
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    public static void emitPlatformPill(final Object composerObj, final Object mq2) {
        try {
            final String platform = detectPlatformForMq2(mq2);
            if (platform == null) return;
            CRef.group(composerObj, 0x51A70011, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx != null) sLastCtxRef = new WeakReference<Context>(ctx);
                            PlatformPillView v = ctx != null ? new PlatformPillView(ctx) : null;
                            if (v != null) v.platform = platform;
                            return v;
                        }
                    }), CRef.hf4(), CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            if (obj instanceof PlatformPillView) {
                                ((PlatformPillView) obj).setPlatform(platform);
                            }
                            return null;
                        }
                    }), composerObj, 0);
                }
            });
        } catch (Throwable ignored) {}
    }

    static final class PlatformPillView extends View {
        String platform;
        private final Paint pillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dotPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        PlatformPillView(Context ctx) {
            super(ctx);
            pillPaint.setColor(Color.argb(48, 0, 0, 0));
            setWillNotDraw(false);
        }

        void setPlatform(String p) {
            if ((p == null && platform == null) || (p != null && p.equals(platform))) return;
            platform = p;
            requestLayout();
            invalidate();
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            if (platform == null || platform.length() == 0) {
                setMeasuredDimension(0, 0);
                return;
            }
            setMeasuredDimension(dp(20), dp(20));
        }

        private int dp(int v) {
            return Math.round(getResources().getDisplayMetrics().density * v);
        }

        @Override
        protected void onDraw(Canvas c) {
            if (platform == null || platform.length() == 0) return;
            int dotColor;
            if ("qq".equals(platform)) dotColor = Color.rgb(0x31, 0xC2, 0x7C);
            else if ("kugou".equals(platform)) dotColor = Color.rgb(0x21, 0x96, 0xF3);
            else dotColor = Color.rgb(0xEC, 0x41, 0x41);

            float pw = dp(16), ph = dp(12);
            float cy = getHeight() / 2f;
            rect.set(0f, cy - ph / 2f, pw, cy + ph / 2f);
            c.drawRoundRect(rect, ph / 2f, ph / 2f, pillPaint);
            dotPaint.setColor(dotColor);
            c.drawCircle(pw / 2f, cy, dp(7) / 2f, dotPaint);
        }
    }

    // ---------------- Results pipeline: slicing, pairing, state ----------------
    public static List processResults(Object listObj, Object modelObj, Object composerObj) {
        ArrayList<Object> out = new ArrayList<Object>();
        try {
            if (modelObj != null) sModelRef = new WeakReference<Object>(modelObj);
            if (composerObj != null) refreshThemeColors(composerObj);

            String q = readModelQuery(modelObj);
            if (q == null) q = sCurrentQuery != null ? sCurrentQuery : "";
            boolean lyric = isLyricModeState();

            sCurrentQuery = q;
            String catTag = "";
            if (listObj instanceof List && ((List<?>) listObj).size() > 0) {
                Object first = ((List<?>) listObj).get(0);
                String dt = strField(first, "d");
                if (dt != null) catTag = dt;
            }
            String qKey = q + "|" + lyric + "|" + catTag;

            // Pair mq2 -> raw bj4 from model state v2
            List<Object> rawBj4 = readModelBj4List(modelObj);
            Map<String, Object> byKey = new HashMap<String, Object>();
            if (rawBj4 != null) {
                for (int i = 0; i < rawBj4.size(); i++) {
                    Object b = rawBj4.get(i);
                    if (b == null) continue;
                    String k = bj4Key(b);
                    if (k != null) {
                        byKey.put(k, b);
                        sBj4ByKey.put(k, b);
                    }
                }
            }

            Object loadMoreLc2 = null;
            if (listObj instanceof List) {
                List<?> in = (List<?>) listObj;
                for (int i = 0; i < in.size(); i++) {
                    Object mq2 = in.get(i);
                    if (mq2 == null) continue;
                    String key = strField(mq2, "a");
                    if ("more".equals(key) || "load_more".equals(key)) {
                        Object lc = safeField(mq2, "h");
                        if (lc == null) lc = safeField(mq2, "g");
                        if (lc != null) loadMoreLc2 = lc;
                        continue; // strip native more pseudo-row; our footer handles paging
                    }
                    // Keep non-row category/header intervals out of lyric custom row confusion? Keep native order, only slice rows.
                    out.add(mq2);
                    if (key != null && byKey.containsKey(key)) {
                        sMq2ToBj4.put(mq2, byKey.get(key));
                    } else if (key != null && sBj4ByKey.containsKey(key)) {
                        sMq2ToBj4.put(mq2, sBj4ByKey.get(key));
                    }
                }
            }

            if (loadMoreLc2 != null) sNativeLoadMoreLc2 = loadMoreLc2;

            boolean queryOrModeChanged = !qKey.equals(sLastProcessedQueryKey);
            if (queryOrModeChanged) {
                sLastProcessedQueryKey = qKey;
                sLastProcessedLyricFlag = lyric;
                sBatchGen++;
                sBatchHasRenderedRows = false;
                sRowDelayMs.clear();
                sLastAutoFooterVc = -1;
                sNativeLoadInFlight = false;
                setVisibleCountAsync(5);
            } else if (lyric != sLastProcessedLyricFlag) {
                sLastProcessedLyricFlag = lyric;
            }

            int realSize = out.size();
            sLastRealSize = realSize;
            if (realSize == 0) {
                sNativeLoadInFlight = false;
            } else {
                sBatchHasRenderedRows = true;
            }

            int vc = currentVisibleCount();
            // Subscribe composition to visibleCount state so footer bumps trigger recomposition here.
            Object vcState = getVisibleCountStateObj();
            if (vcState != null) {
                try {
                    Object sv = CRef.stGet(vcState);
                    if (sv instanceof Number) vc = ((Number) sv).intValue();
                } catch (Throwable ignored) {}
            }
            sPlainVisibleCount = vc;

            // Assign first 6 row stagger once per fresh batch (never on snippet or loadMore updates).
            if (realSize > 0 && sStaggerAssignedGen != sBatchGen) {
                sStaggerAssignedGen = sBatchGen;
                sRowDelayMs.clear();
                int lim = Math.min(6, realSize);
                for (int i = 0; i < lim; i++) {
                    String rk = strField(out.get(i), "a");
                    if (rk == null) rk = "idx" + i;
                    sRowDelayMs.put(rk, Long.valueOf(i * 35L));
                }
                mainH().post(new Runnable() {
                    @Override
                    public void run() {
                        try { startBatchStaggerAnimator(); } catch (Throwable ignored) {}
                    }
                });
            }

            int showCount = Math.min(vc, realSize);
            if (showCount < 0) showCount = 0;
            for (int i = 0; i < showCount; i++) {
                out.get(i); // keep loop explicit
            }
            List<Object> shown = new ArrayList<Object>(out.subList(0, showCount));
            sLastDisplayedSize = shown.size();

            ensureCloudForcedAsync(modelObj);
            return shown;
        } catch (Throwable t) {
            if (listObj instanceof List) return (List) listObj;
            return out;
        }
    }

    private static void startBatchStaggerAnimator() {
        try {
            Object st = getAnimElapsedStateObj();
            if (st == null) return;
            CRef.stSet(st, Float.valueOf(0f));
            ValueAnimator va = ValueAnimator.ofFloat(0f, 420f);
            va.setDuration(420L);
            va.setInterpolator(new DecelerateInterpolator(0.5f));
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    try {
                        float v = ((Float) animation.getAnimatedValue()).floatValue();
                        Object st2 = getAnimElapsedStateObj();
                        if (st2 != null) CRef.stSet(st2, Float.valueOf(v));
                    } catch (Throwable ignored) {}
                }
            });
            va.start();
        } catch (Throwable ignored) {}
    }

    private static String readModelQuery(Object model) {
        if (model == null) return sCurrentQuery;
        try {
            Object o = model.getClass().getMethod("d2").invoke(model);
            if (o instanceof String) return (String) o;
        } catch (Throwable ignored) {}
        return sCurrentQuery;
    }

    private static List<Object> readModelBj4List(Object model) {
        try {
            if (model == null) return null;
            Object st = safeField(model, "v2");
            if (st == null) return null;
            Object val = CRef.stGet(st);
            if (val instanceof List) return (List<Object>) val;
        } catch (Throwable ignored) {}
        return null;
    }

    private static String bj4Key(Object bj4) {
        try {
            Object o = bj4.getClass().getMethod("a").invoke(bj4);
            if (o instanceof String) return (String) o;
        } catch (Throwable ignored) {}
        Object f = safeField(bj4, "a");
        return f != null ? String.valueOf(f) : null;
    }

    public static void onSearchDispatched(Object model, String query, boolean lyricMode, boolean firstPage) {
        try {
            if (model != null) sModelRef = new WeakReference<Object>(model);
            if (query != null) sCurrentQuery = query;
            if (lyricMode != sLyricMode) setLyricModeNow(lyricMode);
            if (firstPage) {
                sBatchGen++;
                sBatchHasRenderedRows = false;
                sRowDelayMs.clear();
                sLastAutoFooterVc = -1;
                sNativeLoadInFlight = false;
                setVisibleCountAsync(5);
                ensureCloudForcedAsync(model);
            }
        } catch (Throwable ignored) {}
    }

    private static void ensureCloudForcedAsync(final Object model) {
        if (model == null) return;
        mainH().post(new Runnable() {
            @Override
            public void run() {
                try {
                    Object st = safeField(model, "t2");
                    if (st != null) {
                        Object cur = CRef.stGet(st);
                        if (!Boolean.TRUE.equals(cur)) CRef.stSet(st, Boolean.TRUE);
                    }
                } catch (Throwable ignored) {}
            }
        });
    }

    // ---------------- Stagger modifier for normal rows (no touch/view hack) ----------------
    public static Object applyRowAnimMod(Object modObj, Object mq2) {
        try {
            if (modObj == null || mq2 == null) return modObj;
            Long delayObj = sRowDelayMs.get(strField(mq2, "a"));
            if (delayObj == null) return modObj;
            Object st = getAnimElapsedStateObj();
            float elapsed = 1000f;
            if (st != null) {
                Object o = CRef.stGet(st); // composable snapshot read -> recompose while animating
                if (o instanceof Number) elapsed = ((Number) o).floatValue();
            }
            long delay = delayObj.longValue();
            float p = (elapsed - delay) / 210f;
            if (p <= 0f) {
                return buildLayerMod(modObj, 0f, dpStatic(8f));
            } else if (p >= 1f) {
                return modObj; // finished -> plain original modifier, no permanent overhead
            } else {
                float ease = 1f - (1f - p) * (1f - p);
                float alpha = Math.min(1f, ease);
                float ty = (1f - ease) * dpStatic(8f);
                return buildLayerMod(modObj, alpha, ty);
            }
        } catch (Throwable t) {
            return modObj;
        }
    }

    private static float sDensityCache = 3.0f;
    private static float dpStatic(float dp) {
        return sDensityCache * dp;
    }

    private static Object buildLayerMod(Object modObj, final float alpha, final float tyPx) {
        try {
            initHostRefl();
            Object block = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object obj) throws Throwable {
                    if (obj == null) return null;
                    try { initHostRefl(); } catch (Throwable ignored) {}
                    try {
                        if (mCk2q0 != null) mCk2q0.invoke(obj, Float.valueOf(alpha));
                    } catch (Throwable ignored) {}
                    try {
                        if (mCk2E != null) mCk2E.invoke(obj, Float.valueOf(tyPx));
                    } catch (Throwable ignored) {}
                    return null;
                }
            });
            return mGlLayer.invoke(null, modObj, block);
        } catch (Throwable t) {
            return modObj;
        }
    }

    // ---------------- Footer pagination ----------------
    private static volatile Object sFooterJ21 = null;

    public static void emitFooterIfNeeded(Object rg3Obj) {
        try {
            if (rg3Obj == null || sLastDisplayedSize <= 0) return;
            initHostRefl();
            Object j21 = sFooterJ21;
            if (j21 == null) {
                synchronized (SearchFx.class) {
                    j21 = sFooterJ21;
                    if (j21 == null) {
                        j21 = newJ21(0x5F10AA11, new Cd2Fn() {
                            @Override
                            public Object call(Object a, Object b, Object c) {
                                Object comp = findComposer(a, b, c);
                                emitFooterContent(comp);
                                return CRef.unit();
                            }
                        });
                        sFooterJ21 = j21;
                    }
                }
            }
            if (j21 != null) {
                mRg3M0.invoke(null, new Object[]{rg3Obj, "sfx_footer", extractCd2Lambda(j21), Integer.valueOf(2)});
            }
        } catch (Throwable ignored) {}
    }

    private static Object extractCd2Lambda(Object j21Obj) {
        try {
            Object k = safeField(j21Obj, "k");
            return k != null ? k : j21Obj;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Object findComposer(Object... args) {
        try {
            initHostRefl();
            if (args != null) {
                for (int i = 0; i < args.length; i++) {
                    if (args[i] != null && clsYd2.isInstance(args[i])) return args[i];
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static void emitFooterContent(final Object composerObj) {
        if (composerObj == null) return;
        try {
            CRef.group(composerObj, 0x5F10AA12, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx != null) {
                                sLastCtxRef = new WeakReference<Context>(ctx);
                                sDensityCache = ctx.getResources().getDisplayMetrics().density;
                            }
                            FooterView v = ctx != null ? new FooterView(ctx) : null;
                            if (v != null) {
                                v.subColor = sSubTextColor;
                                v.vcSnapshot = currentVisibleCount();
                            }
                            return v;
                        }
                    }), CRef.fillMaxW(1f), CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            if (obj instanceof FooterView) {
                                FooterView v = (FooterView) obj;
                                v.subColor = sSubTextColor;
                                v.updateState(currentVisibleCount(), sLastRealSize);
                            }
                            return null;
                        }
                    }), composerObj, 0);
                }
            });
        } catch (Throwable ignored) {}
    }

    static final class FooterView extends View {
        int subColor = 0xFF6E6E73;
        int vcSnapshot = 5;
        private final Paint tp = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final ViewTreeObserver.OnScrollChangedListener scrollListener = new ViewTreeObserver.OnScrollChangedListener() {
            @Override
            public void onScrollChanged() {
                tryAutoTrigger();
            }
        };
        private boolean scrollHooked = false;

        FooterView(Context ctx) {
            super(ctx);
            tp.setTextSize(sp(11.5f));
            tp.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
        }

        private float sp(float v) {
            return getResources().getDisplayMetrics().scaledDensity * v;
        }

        private int dp(int v) {
            return Math.round(getResources().getDisplayMetrics().density * v);
        }

        void updateState(int vc, int realSize) {
            if (vc != vcSnapshot) {
                vcSnapshot = vc;
            }
            tryAutoTrigger();
            invalidate();
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getMode(wSpec) == MeasureSpec.UNSPECIFIED ? dp(300) : MeasureSpec.getSize(wSpec);
            setMeasuredDimension(w, dp(40));
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            try {
                if (!scrollHooked && getViewTreeObserver() != null && getViewTreeObserver().isAlive()) {
                    getViewTreeObserver().addOnScrollChangedListener(scrollListener);
                    scrollHooked = true;
                }
            } catch (Throwable ignored) {}
            tryAutoTrigger();
        }

        @Override
        protected void onDetachedFromWindow() {
            try {
                if (scrollHooked && getViewTreeObserver() != null && getViewTreeObserver().isAlive()) {
                    getViewTreeObserver().removeOnScrollChangedListener(scrollListener);
                }
            } catch (Throwable ignored) {}
            scrollHooked = false;
            super.onDetachedFromWindow();
        }

        @Override
        protected void onWindowVisibilityChanged(int visibility) {
            super.onWindowVisibilityChanged(visibility);
            if (visibility == VISIBLE) tryAutoTrigger();
        }

        private void tryAutoTrigger() {
            final int vc = vcSnapshot;
            if (sLastAutoFooterVc == vc) return;
            if (sLastRealSize <= 0) return;
            Rect r = new Rect();
            boolean vis = getLocalVisibleRect(r);
            if (!vis || r.height() < getHeight() * 0.45f) return;
            sLastAutoFooterVc = vc;
            advanceBatch(false);
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            if (event.getAction() == MotionEvent.ACTION_UP) {
                performClick();
                int vc = vcSnapshot;
                sLastAutoFooterVc = vc;
                advanceBatch(true);
            }
            return true;
        }

        @Override
        public boolean performClick() {
            super.performClick();
            return true;
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            float cx = getWidth() / 2f;
            float cy = getHeight() * 0.55f;
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColor(subColor);
            p.setAlpha(150);
            p.setTextSize(sp(11.5f));
            p.setTextAlign(Paint.Align.CENTER);
            c.drawText("上滑加载更多", cx, cy, p);
        }
    }

    private static void advanceBatch(boolean manual) {
        long now = SystemClock.uptimeMillis();
        if (now - sLastAdvanceMs < (manual ? 260L : 550L)) return;
        sLastAdvanceMs = now;

        int vc = currentVisibleCount();
        int realSize = sLastRealSize;
        boolean bufferExhausted = (vc >= realSize);
        setVisibleCountAsync(vc + 10);

        if (bufferExhausted && !sNativeLoadInFlight) {
            final Object lc2 = sNativeLoadMoreLc2;
            if (lc2 != null) {
                sNativeLoadInFlight = true;
                mainH().post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            CRef.invokeLc2(lc2);
                        } catch (Throwable ignored) {}
                    }
                });
                mainH().postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        sNativeLoadInFlight = false;
                    }
                }, 1600L);
            }
        }
    }

    // ---------------- Sheet opaque background & IME grow (K2) helpers ----------------
    private static void ensureSheetFracState() {
        try {
            if (sSheetFracState == null) {
                synchronized (SearchFx.class) {
                    if (sSheetFracState == null) {
                        Object st = CRef.mutableState(Float.valueOf(sImeVisible ? 0.94f : 0.6667f));
                        sSheetFracState = st;
                    }
                }
            }
            if (sSheetEnterState == null) {
                synchronized (SearchFx.class) {
                    if (sSheetEnterState == null) {
                        sSheetEnterState = CRef.mutableState(Float.valueOf(0f));
                    }
                }
            }
            if (sSheetDragState == null) {
                synchronized (SearchFx.class) {
                    if (sSheetDragState == null) {
                        sSheetDragState = CRef.mutableState(Float.valueOf(0f));
                    }
                }
            }
        } catch (Throwable t) { logErr("ensureSheetFracState", t); }
    }

    private static void setEnterState(float v) {
        try {
            Object st = sSheetEnterState;
            if (st != null) CRef.stSet(st, Float.valueOf(v));
        } catch (Throwable ignored) {}
    }

    private static void setSheetDragPx(float px) {
        try {
            Object st = sSheetDragState;
            if (st != null) CRef.stSet(st, Float.valueOf(px));
        } catch (Throwable ignored) {}
    }

    private static void animateSheetDragTo(final float target, long durationMs) {
        animateSheetDragTo(target, durationMs, null);
    }

    private static void animateSheetDragTo(final float target, long durationMs, final Runnable endAction) {
        try {
            ensureSheetFracState();
            final Object st = sSheetDragState;
            if (st == null) return;
            Object curObj = CRef.stGet(st);
            float cur = curObj instanceof Number ? ((Number) curObj).floatValue() : 0f;
            if (sSheetDragAnim != null) {
                try { sSheetDragAnim.cancel(); } catch (Throwable ignored) {}
                sSheetDragAnim = null;
            }
            if (Math.abs(cur - target) < 0.5f) {
                CRef.stSet(st, Float.valueOf(target));
                if (endAction != null) {
                    try { endAction.run(); } catch (Throwable ignored) {}
                }
                return;
            }
            final ValueAnimator anim = ValueAnimator.ofFloat(cur, target);
            anim.setDuration(durationMs);
            anim.setInterpolator(ANIM_EASE);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    try {
                        CRef.stSet(st, Float.valueOf(((Float) a.getAnimatedValue()).floatValue()));
                    } catch (Throwable ignored) {}
                }
            });
            final boolean[] cancelled = new boolean[]{false};
            anim.addListener(new android.animation.AnimatorListenerAdapter() {
                @Override
                public void onAnimationCancel(android.animation.Animator a) {
                    cancelled[0] = true;
                }

                @Override
                public void onAnimationEnd(android.animation.Animator a) {
                    if (sSheetDragAnim == a) {
                        sSheetDragAnim = null;
                        try { CRef.stSet(st, Float.valueOf(target)); } catch (Throwable ignored) {}
                        if (!cancelled[0] && endAction != null) {
                            try { endAction.run(); } catch (Throwable ignored) {}
                        }
                    }
                }
            });
            sSheetDragAnim = anim;
            anim.start();
        } catch (Throwable t) { logErr("animateSheetDragTo", t); }
    }

    private static void cancelSheetDrag() {
        try {
            if (sSheetDragAnim != null) {
                try { sSheetDragAnim.cancel(); } catch (Throwable ignored) {}
                sSheetDragAnim = null;
            }
            setSheetDragPx(0f);
        } catch (Throwable ignored) {}
    }

    private static void startSheetEnterAnim() {
        try {
            ensureSheetFracState();
            if (sSheetEnterState == null) return;
            if (sSheetEnterAnim != null) {
                try { sSheetEnterAnim.cancel(); } catch (Throwable ignored) {}
                sSheetEnterAnim = null;
            }
            setEnterState(0f);
            final ValueAnimator anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setDuration(ANIM_DURATION_MS);
            anim.setInterpolator(ANIM_EASE);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    try {
                        setEnterState(((Float) a.getAnimatedValue()).floatValue());
                    } catch (Throwable ignored) {}
                }
            });
            anim.addListener(new android.animation.AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(android.animation.Animator a) {
                    if (sSheetEnterAnim == a) {
                        sSheetEnterAnim = null;
                        setEnterState(1f);
                    }
                }
            });
            sSheetEnterAnim = anim;
            anim.start();
            logInfo("sheetEnter", "start");
        } catch (Throwable t) { logErr("startSheetEnterAnim", t); }
    }

    /** One-shot expand from the home bottom-right search circle into the final sheet bounds. */
    public static Object applySheetEnterLayer(Object modObj) {
        try {
            initHostRefl();
            final Object st = sSheetEnterState;
            if (st == null || modObj == null) return modObj;
            Object block = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object scope) throws Throwable {
                    if (scope == null) return null;
                    try {
                        initHostRefl();
                        float p = 1f;
                        try {
                            Object v = CRef.stGet(st);
                            if (v instanceof Number) p = ((Number) v).floatValue();
                        } catch (Throwable ignored) {}
                        if (p < 0f) p = 0f;
                        if (p > 1f) p = 1f;
                        float inv = 1f - p;
                        float w = sScreenW > 1f ? sScreenW : 1080f;
                        float h = sScreenH > 1f ? sScreenH : 2400f;
                        float d = sDensityCache > 0f ? sDensityCache : 3f;
                        float it = 1f - p;
                        // Unified bottom-sheet rise: subtle lift + slight scale-in from bottom edge
                        float scale = 0.95f + 0.05f * p;
                        float tx = 0f;
                        float ty = 22f * d * it;
                        float alpha = p < 0.4f ? (p / 0.4f) : 1f;
                        // Finger-follow drag offset (px, downward positive)
                        float dragPx = 0f;
                        Object dst = sSheetDragState;
                        if (dst != null) {
                            Object dv = CRef.stGet(dst);
                            if (dv instanceof Number) dragPx = ((Number) dv).floatValue();
                        }
                        if (dragPx > 0f) {
                            ty += dragPx;
                            alpha *= Math.max(0.55f, 1f - dragPx / (h > 1f ? h * 0.45f : 900f) * 0.45f);
                        }
                        if (mCk2O0 != null) mCk2O0.invoke(scope, Float.valueOf(tx));
                        if (mCk2E != null) mCk2E.invoke(scope, Float.valueOf(ty));
                        if (mCk2E0 != null) mCk2E0.invoke(scope, Float.valueOf(scale));
                        if (mCk2P != null) mCk2P.invoke(scope, Float.valueOf(scale));
                        if (mCk2q0 != null) mCk2q0.invoke(scope, Float.valueOf(alpha));
                    } catch (Throwable ignored) {}
                    return null;
                }
            });
            Object r = mGlLayer.invoke(null, modObj, block);
            return r != null ? r : modObj;
        } catch (Throwable t) {
            logErr("applySheetEnterLayer", t);
            return modObj;
        }
    }

    /** Directly snap the sheet fraction (no animation). Called when a fresh sheet view attaches. */
    private static void snapSheetFrac(float target) {
        try {
            if (sSheetFracAnim != null) {
                try { sSheetFracAnim.cancel(); } catch (Throwable ignored) {}
                sSheetFracAnim = null;
            }
            Object st = sSheetFracState;
            if (st == null) return;
            Object cur = CRef.stGet(st);
            if (!(cur instanceof Number) || Math.abs(((Number) cur).floatValue() - target) > 0.001f) {
                CRef.stSet(st, Float.valueOf(target));
            }
        } catch (Throwable t) { logErr("snapSheetFrac", t); }
    }

    /** Smoothly animate the sheet fraction so keyboard open/close never snaps the sheet in one frame. */
    private static void animateSheetFrac(final float target, long durationMs) {
        try {
            final Object st = sSheetFracState;
            if (st == null) return;
            Object curObj = CRef.stGet(st);
            float cur = curObj instanceof Number ? ((Number) curObj).floatValue() : 0.6667f;
            if (Math.abs(cur - target) < 0.0005f) return;
            if (sSheetFracAnim != null) {
                try { sSheetFracAnim.cancel(); } catch (Throwable ignored) {}
                sSheetFracAnim = null;
            }
            final ValueAnimator anim = ValueAnimator.ofFloat(cur, target);
            anim.setDuration(durationMs);
            anim.setInterpolator(ANIM_EASE);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    try {
                        float v = ((Float) a.getAnimatedValue()).floatValue();
                        CRef.stSet(st, Float.valueOf(v));
                    } catch (Throwable ignored) {}
                }
            });
            anim.addListener(new android.animation.AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(android.animation.Animator a) {
                    try {
                        if (sSheetFracAnim == a) {
                            sSheetFracAnim = null;
                            CRef.stSet(st, Float.valueOf(target));
                        }
                    } catch (Throwable ignored) {}
                }
            });
            sSheetFracAnim = anim;
            anim.start();
        } catch (Throwable t) { logErr("animateSheetFrac", t); }
    }

    private static void onImeVisibilityChanged(final boolean visible) {
        try {
            if (sImeVisible == visible) return;
            sImeVisible = visible;
            logInfo("ime", "visible=" + visible);
            final Object st = sSheetFracState;
            mainH().post(new Runnable() {
                @Override
                public void run() {
                    try {
                        View fill = sBandFillView;
                        if (fill != null) fill.setVisibility(visible ? View.GONE : View.VISIBLE);
                    } catch (Throwable ignored) {}
                    try {
                        if (st != null) {
                            float target = visible ? 0.94f : 0.6667f;
                            animateSheetFrac(target, ANIM_DURATION_MS);
                        }
                    } catch (Throwable t) { logErr("ime.stSet", t); }
                }
            });
        } catch (Throwable t) { logErr("onImeVisibilityChanged", t); }
    }

    private static void applyOpaqueOrig(Object origJ21) {
        try {
            Object vp2 = sVp2Ref.get();
            if (vp2 == null) vp2 = extractVp2(origJ21);
            if (vp2 == null) return;
            // kill backdrop blur radius
            try {
                Field ft = vp2.getClass().getDeclaredField("t");
                ft.setAccessible(true);
                ft.setFloat(vp2, 0f);
            } catch (Throwable t) { logErr("opq.t", t); }
            if (sSurfaceColorKnown) {
                long target = sSurfaceColorJ;
                try {
                    Field fo = vp2.getClass().getDeclaredField("o");
                    fo.setAccessible(true);
                    fo.setLong(vp2, target);
                } catch (Throwable t) { logErr("opq.o", t); }
                try {
                    Object st = safeField(vp2, "k");
                    if (st != null) {
                        Class<?> sc = st.getClass();
                        while (sc != null && sc != Object.class) {
                            for (Field f : sc.getDeclaredFields()) {
                                if (f.getType() == long.class) {
                                    try { f.setAccessible(true); f.setLong(st, target); } catch (Throwable ignored) {}
                                }
                            }
                            sc = sc.getSuperclass();
                        }
                    }
                } catch (Throwable t) { logErr("opq.k", t); }
            }
            // full-screen bg settings: blur=0%, opacity=100%, darken=0%
            try {
                Object g = safeField(vp2, "F");
                if (g != null) {
                    setIntFieldQuiet(g, "s", 0);
                    setIntFieldQuiet(g, "t", 100);
                    setIntFieldQuiet(g, "u", 0);
                }
            } catch (Throwable t) { logErr("opq.g66", t); }
            logInfo("applyOpaque", "done surfKnown=" + sSurfaceColorKnown + " surfJ=" + sSurfaceColorJ);
        } catch (Throwable t) { logErr("applyOpaqueOrig", t); }
    }

    private static void setIntFieldQuiet(Object obj, String name, int val) {
        try {
            Field f = obj.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.setInt(obj, val);
        } catch (Throwable ignored) {}
    }

    private static Object extractVp2(Object origJ21) {
        try {
            if (origJ21 == null) return null;
            Object xc2 = safeField(origJ21, "k");
            if (xc2 == null) return null;
            if (xc2.getClass().getName().contains("vp2")) {
                sVp2Ref = new WeakReference<Object>(xc2);
                logInfo("extractVp2", "direct " + xc2.getClass().getName());
                return xc2;
            }
            Object handler = xc2;
            if (Proxy.isProxyClass(xc2.getClass())) handler = Proxy.getInvocationHandler(xc2);
            if (handler == null) return null;
            Class<?> c = handler.getClass();
            while (c != null && c != Object.class) {
                for (Field f : c.getDeclaredFields()) {
                    try {
                        f.setAccessible(true);
                        Object v = f.get(handler);
                        if (v != null && v.getClass().getName().contains("vp2")) {
                            sVp2Ref = new WeakReference<Object>(v);
                            logInfo("extractVp2", "found " + v.getClass().getName());
                            return v;
                        }
                    } catch (Throwable ignored) {}
                }
                c = c.getSuperclass();
            }
            logInfo("extractVp2", "not found handler=" + handler.getClass().getName());
        } catch (Throwable t) { logErr("extractVp2", t); }
        return null;
    }

    private static Object offsetXYMod(Object mod, float xPx, float yPx) {
        try {
            Class<?> kf = clsKf4 != null ? clsKf4 : Class.forName("kf4");
            Method m = Class.forName("v45").getMethod("S", kf, float.class, float.class);
            return m.invoke(null, mod, Float.valueOf(xPx), Float.valueOf(yPx));
        } catch (Throwable t) {
            logErr("offsetXYMod", t);
            return mod;
        }
    }

    static final class BackArrowView extends View {
        int mainColor = 0xFF1C1C1E;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private float downX, downY;

        BackArrowView(Context ctx) {
            super(ctx);
            setWillNotDraw(false);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
            setClickable(true);
        }

        private float dp(float v) {
            return getResources().getDisplayMetrics().density * v;
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(Math.round(dp(40)), Math.round(dp(40)));
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            p.setColor(mainColor);
            p.setStrokeWidth(dp(2.2f));
            float cx = getWidth() / 2f, cy = getHeight() / 2f;
            float len = dp(8f), head = dp(5.5f);
            c.drawLine(cx + len, cy, cx - len, cy, p);
            c.drawLine(cx - len, cy, cx - len + head, cy - head, p);
            c.drawLine(cx - len, cy, cx - len + head, cy + head, p);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                downX = e.getX(); downY = e.getY();
                animate().alpha(0.55f).setDuration(80L).start();
                return true;
            } else if (a == MotionEvent.ACTION_UP) {
                animate().alpha(1f).setDuration(140L).start();
                if (Math.abs(e.getX() - downX) < dp(16) && Math.abs(e.getY() - downY) < dp(16)) performClick();
                return true;
            } else if (a == MotionEvent.ACTION_CANCEL) {
                animate().alpha(1f).setDuration(120L).start();
                return true;
            }
            return true;
        }

        @Override
        public boolean performClick() {
            super.performClick();
            closeSearchGlobal();
            return true;
        }
    }

    // ---------------- Sheet host wrapper (2/3 screen bottom sheet + handle + scrim) ----------------
    public static void logErr(String tag, Throwable t) {
        try { Log.e("SearchFx", tag, t); } catch (Throwable ignored) {}
    }

    public static void logInfo(String tag, String msg) {
        try { Log.i("SearchFx", tag + ": " + msg); } catch (Throwable ignored) {}
    }

    public static Object wrapSheetHost(final Object origJ21) {
        try {
            if (origJ21 == null) return origJ21;
            initHostRefl();
            logInfo("wrapSheetHost", "init ok, mJ21D=" + (mJ21D != null) + " mJ21G=" + (mJ21G != null) + " origCls=" + origJ21.getClass().getName());
            return newJ21(0x5A7B0001, new Cd2Fn() {
                @Override
                public Object call(Object scope, Object composer, Object flagsObj) {
                    if (composer == null) { logInfo("wrapSheetHost", "composer null"); return CRef.unit(); }
                    try {
                        int fl = flagsObj instanceof Number ? ((Number) flagsObj).intValue() : 0;
                        emitSheetContent(origJ21, scope, composer, fl);
                    } catch (Throwable t) { logErr("wrapSheetHost.call", t); }
                    return CRef.unit();
                }
            });
        } catch (Throwable t) {
            logErr("wrapSheetHost.outer", t);
            return origJ21;
        }
    }

    private static void emitSheetContent(final Object origJ21, final Object scope, final Object composer, final int fl) {
        try {
            initHostRefl();
            refreshThemeColors(composer);
            ensureSheetFracState();
            // Restore previous frosted-glass look: no applyOpaqueOrig() here.
            // Never reset enter alpha inside composition: doing so during close/recompose snaps the sheet
            // to scale 0.12 / alpha 0 for a frame and exposes a bright background flash.
            try {
                Context c0 = sLastCtxRef != null ? sLastCtxRef.get() : null;
                if (c0 != null) {
                    sDensityCache = c0.getResources().getDisplayMetrics().density;
                    sScreenW = c0.getResources().getDisplayMetrics().widthPixels;
                    sScreenH = c0.getResources().getDisplayMetrics().heightPixels;
                }
            } catch (Throwable ignored) {}
            logInfo("emitSheetContent", "enter fl=" + fl);
            CRef.group(composer, 0x5A7B1101, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    Object mod = CRef.hf4();
                    try { mod = mFillW.invoke(null, mod, Float.valueOf(1f)); } catch (Throwable t) { logErr("sheet.fillW", t); }
                    float frac = 0.6667f;
                    try {
                        Object st = sSheetFracState;
                        if (st != null) {
                            Object fv = CRef.stGet(st);
                            if (fv instanceof Number) frac = ((Number) fv).floatValue();
                        }
                    } catch (Throwable t) { logErr("sheet.frac", t); }
                    try { mod = mFillH.invoke(null, mod, Float.valueOf(frac)); } catch (Throwable t) { logErr("sheet.fillH", t); }
                    Object shape = null;
                    try { shape = mRound4.invoke(null, Float.valueOf(24f), Float.valueOf(24f), Float.valueOf(0f), Float.valueOf(0f)); } catch (Throwable t) { logErr("sheet.round4", t); }
                    // Apply enter transform BEFORE clip/background so the sheet's own
                    // background scales/fades together with its content (no white slab flash).
                    try { mod = applySheetEnterLayer(mod); } catch (Throwable t) { logErr("sheet.enterLayer", t); }
                    try { mod = mClip.invoke(null, mod, shape); } catch (Throwable t) { logErr("sheet.clip", t); }
                    // Never paint an opaque/solid surface color slab behind the glass sheet:
                    // it flashes white during enter/exit animations before/after the glass layer.
                    // Keep only clip + content glass so there is no white background in the animation.
                    // Consume taps inside sheet so outer scrim click never fires for inner taps.
                    try {
                        mod = CRef.clickMod(mod, new CRef.Cb0() {
                            @Override
                            public Object run() throws Throwable {
                                return null;
                            }
                        });
                    } catch (Throwable t) { logErr("sheet.clickMod", t); }

                    Object rootContent = sSheetRootRef;
                    if (rootContent == null || sSheetRootFor != origJ21) {
                        rootContent = newJ21(0x5A7B1102, new Cd2Fn() {
                            @Override
                            public Object call(Object a, Object b, Object c) {
                                Object comp = (b != null && clsYd2 != null && clsYd2.isInstance(b)) ? b : composer;
                                try {
                                    emitSheetInnerContent(origJ21, a, comp, fl);
                                } catch (Throwable t) { logErr("sheet.rootContent", t); }
                                return CRef.unit();
                            }
                        });
                        sSheetRootFor = origJ21;
                        sSheetRootRef = rootContent;
                    }
                    logInfo("emitSheetContent", "emitBox outer, mod=" + mod);
                    emitBox(mod, null, rootContent, composer);
                    logInfo("emitSheetContent", "emitBox outer done");
                }
            });
        } catch (Throwable t) { logErr("emitSheetContent.outer", t); }
    }

    private static void emitSheetInnerContent(final Object origJ21, final Object scope, final Object composer, final int fl) {
        try {
            initHostRefl();
            logInfo("emitSheetInnerContent", "enter composerCls=" + (composer != null ? composer.getClass().getName() : "null"));
            CRef.group(composer, 0x5A7B1103, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    // 1) Padded full-area box holding original vp2 content (pushed down 20dp below handle strip)
                    Object innerMod = CRef.hf4();
                    try { innerMod = mFillSize.invoke(null, innerMod, Float.valueOf(1f)); } catch (Throwable t) { logErr("inner.fillSize", t); }
                    try { innerMod = mPad4.invoke(null, innerMod, Float.valueOf(0f), Float.valueOf(20f), Float.valueOf(0f), Float.valueOf(0f)); } catch (Throwable t) { logErr("inner.pad4", t); }
                    // Shift content up ~48dp so the title sits closer to the handle strip (less blank gap).
                    try { innerMod = buildLayerMod(innerMod, 1f, -48f * sDensityCache); } catch (Throwable t) { logErr("inner.shift", t); }

                    Object fwdJ21 = newJ21(0x5A7B1104, new Cd2Fn() {
                        @Override
                        public Object call(Object a, Object b, Object c) {
                            try {
                                Object comp = b != null && (clsYd2 == null || clsYd2.isInstance(b)) ? b : composer;
                                int fInt = c instanceof Number ? ((Number) c).intValue() : fl;
                                if (mJ21D != null) {
                                    mJ21D.invoke(origJ21, new Object[]{a, comp, Integer.valueOf(fInt)});
                                } else if (mJ21G != null) {
                                    mJ21G.invoke(origJ21, new Object[]{a, comp, Integer.valueOf(fInt)});
                                } else {
                                    logInfo("fwdJ21", "no j21 invoke method");
                                }
                                logInfo("fwdJ21", "orig invoked ok");
                            } catch (Throwable t) { logErr("fwdJ21", t); }
                            return CRef.unit();
                        }
                    });
                    logInfo("emitSheetInnerContent", "emitBox inner");
                    emitBox(innerMod, null, fwdJ21, composer);
                    logInfo("emitSheetInnerContent", "emitBox inner done");

                    // 2) Top 20dp handle strip (full width, centered pill drawn inside strip)
                    try {
                        CRef.androidView(CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object obj) throws Throwable {
                                Context ctx = obj instanceof Context ? (Context) obj : null;
                                if (ctx != null) {
                                    sLastCtxRef = new WeakReference<Context>(ctx);
                                    sDensityCache = ctx.getResources().getDisplayMetrics().density;
                                }
                                HandleBarView v = ctx != null ? new HandleBarView(ctx) : null;
                                if (v != null) v.subColor = sSubTextColor;
                                return v;
                            }
                        }), CRef.fillMaxW(1f), CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object obj) throws Throwable {
                                if (obj instanceof HandleBarView) {
                                    ((HandleBarView) obj).setSubColor(sSubTextColor);
                                }
                                return null;
                            }
                        }), composer, 0);
                        logInfo("emitSheetInnerContent", "androidView handle done");
                    } catch (Throwable t) { logErr("inner.androidView", t); }
                }
            });
        } catch (Throwable t) { logErr("emitSheetInnerContent.outer", t); }
    }

    public static Object whiteBgMod(Object mod) {
        try {
            if (mod == null) return null;
            Class<?> kf = clsKf4 != null ? clsKf4 : Class.forName("kf4");
            Class<?> qd6 = Class.forName("qd6");
            Object shape = Class.forName("u06").getField("a").get(null);
            Method m = Class.forName("ql7").getMethod("r", kf, long.class, qd6);
            Object r = m.invoke(null, mod, Long.valueOf(0xFFFFFFFFL), shape);
            logInfo("whiteBgMod", "ok " + r);
            return r != null ? r : mod;
        } catch (Throwable t) {
            logErr("whiteBgMod", t);
            return mod;
        }
    }

    /** Make the search input capsule fill the parent width so no blank slot remains after removing X. */
    public static Object fillWidthMod(Object modObj) {
        try {
            initHostRefl();
            if (modObj == null) return modObj;
            try {
                if (mPad4 != null) {
                    float padPx = dpStatic(16.5f);
                    Object padded = mPad4.invoke(null, modObj, Float.valueOf(padPx), Float.valueOf(0f), Float.valueOf(padPx), Float.valueOf(0f));
                    if (padded != null) modObj = padded;
                }
            } catch (Throwable t) { logErr("fillWidthMod.pad", t); }
            if (mFillW == null) return modObj;
            Object r = mFillW.invoke(null, modObj, Float.valueOf(1f));
            return r != null ? r : modObj;
        } catch (Throwable t) {
            logErr("fillWidthMod", t);
            return modObj;
        }
    }

    private static volatile Method mColorWithAlpha = null;

    /** Match the sheet frosted tint to the page/bottom-bar base color (#F3F3F7, 243,243,247). */
    public static long frostedTintColor(Object composer, long origColor, float alphaScale) {
        try {
            Context ctx = sLastCtxRef != null ? sLastCtxRef.get() : null;
            if (ctx != null) {
                int mode = ctx.getResources().getConfiguration().uiMode & 0x30;
                if (mode == 0x20) return origColor;
            }
            float alpha = 0.80f;
            long al = ((long) Math.round(alpha * 255f)) & 0xffL;
            return (al << 56) | 0x00F3F3F700000000L;
        } catch (Throwable t) {
            logErr("frostedTintColor", t);
            return origColor;
        }
    }

    private static RuntimeShader[] sBlurSh = null;
    private static RenderEffect sBlurChain = null;
    private static float sBlurLastR = -1f;
    private static float sBlurLastTop = -1f;
    private static float sBlurLastBottom = -1f;
    private static float sBlurLastW = -1f;
    private static float sBlurLastH = -1f;

    private static final String BLUR_H_SRC =
        "uniform shader content;\n" +
        "uniform float2 uSize;\n" +
        "uniform float uStep;\n" +
        "uniform float uTop;\n" +
        "uniform float uFeather;\n" +
        "uniform float uBottom;\n" +
        "uniform float uFade;\n" +
        "half4 tap(float2 c, float dx) {\n" +
        "    return content.eval(clamp(c + float2(dx, 0.0), float2(0.5), uSize - 0.5));\n" +
        "}\n" +
        "half4 main(float2 c) {\n" +
        "    if (c.y >= uBottom) return half4(243.0 / 255.0, 243.0 / 255.0, 247.0 / 255.0, 1.0);\n" +
        "    float2 cc = clamp(c, float2(0.5), uSize - 0.5);\n" +
        "    float t = smoothstep(uTop, uTop + uFeather, c.y);\n" +
        "    if (t <= 0.001) return content.eval(cc);\n" +
        "    float st = uStep;\n" +
        "    float4 b = float4(tap(c, 0.0)) * 0.2042\n" +
        "        + float4(tap(c, st) + tap(c, -st)) * 0.1802\n" +
        "        + float4(tap(c, st * 2.0) + tap(c, -st * 2.0)) * 0.1238\n" +
        "        + float4(tap(c, st * 3.0) + tap(c, -st * 3.0)) * 0.0663\n" +
        "        + float4(tap(c, st * 4.0) + tap(c, -st * 4.0)) * 0.0276;\n" +
        "    float4 outv = mix(float4(content.eval(cc)), b, t);\n" +
        "    float t2 = smoothstep(uBottom - uFade, uBottom, c.y);\n" +
        "    outv = mix(outv, float4(243.0 / 255.0, 243.0 / 255.0, 247.0 / 255.0, 1.0), t2);\n" +
        "    return half4(outv);\n" +
        "}\n";

    private static final String BLUR_V_SRC =
        "uniform shader content;\n" +
        "uniform float2 uSize;\n" +
        "uniform float uStep;\n" +
        "uniform float uTop;\n" +
        "uniform float uFeather;\n" +
        "uniform float uBottom;\n" +
        "uniform float uFade;\n" +
        "half4 tap(float2 c, float dy) {\n" +
        "    return content.eval(clamp(c + float2(0.0, dy), float2(0.5), uSize - 0.5));\n" +
        "}\n" +
        "half4 main(float2 c) {\n" +
        "    if (c.y >= uBottom) return half4(243.0 / 255.0, 243.0 / 255.0, 247.0 / 255.0, 1.0);\n" +
        "    float2 cc = clamp(c, float2(0.5), uSize - 0.5);\n" +
        "    float t = smoothstep(uTop, uTop + uFeather, c.y);\n" +
        "    if (t <= 0.001) return content.eval(cc);\n" +
        "    float st = uStep;\n" +
        "    float4 b = float4(tap(c, 0.0)) * 0.2042\n" +
        "        + float4(tap(c, st) + tap(c, -st)) * 0.1802\n" +
        "        + float4(tap(c, st * 2.0) + tap(c, -st * 2.0)) * 0.1238\n" +
        "        + float4(tap(c, st * 3.0) + tap(c, -st * 3.0)) * 0.0663\n" +
        "        + float4(tap(c, st * 4.0) + tap(c, -st * 4.0)) * 0.0276;\n" +
        "    float4 outv = mix(float4(content.eval(cc)), b, t);\n" +
        "    float t2 = smoothstep(uBottom - uFade, uBottom, c.y);\n" +
        "    outv = mix(outv, float4(243.0 / 255.0, 243.0 / 255.0, 247.0 / 255.0, 1.0), t2);\n" +
        "    return half4(outv);\n" +
        "}\n";

    /** Home-page backdrop blur for the search sheet: sharp above the sheet top, smooth 4-pass blur below it, flat #F3F3F7 under the sheet bottom. */
    public static RenderEffect searchBackdropBlur(float radiusPx) {
        try {
            if (radiusPx < 0.01f) return null;
            if (Build.VERSION.SDK_INT < 33) {
                return null;
            }
            android.util.DisplayMetrics dm = android.content.res.Resources.getSystem().getDisplayMetrics();
            float w = dm.widthPixels;
            float h = dm.heightPixels;
            if (w < 1f || h < 1f) return null;
            float top = Math.round(h * 0.6f);
            float sizeW = w;
            float sizeH = h;
            float density = dm.density > 0f ? dm.density : 3f;
            float navBottom = 0f;
            try {
                Context ctx = sLastCtxRef != null ? sLastCtxRef.get() : null;
                if (ctx != null && Build.VERSION.SDK_INT >= 30) {
                    WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
                    if (wm != null) {
                        Rect rb = wm.getMaximumWindowMetrics().getBounds();
                        if (rb.width() > sizeW) sizeW = rb.width();
                        if (rb.height() > sizeH) sizeH = rb.height();
                        WindowInsets wi = wm.getCurrentWindowMetrics().getWindowInsets();
                        if (wi != null) {
                            navBottom = wi.getInsets(WindowInsets.Type.navigationBars()).bottom;
                        }
                    }
                }
            } catch (Throwable ignored) {}
            if (navBottom <= 0f) {
                navBottom = Math.round(48f * density);
            }
            float bottom = sizeH - navBottom - 28f * density;
            if (bottom <= top + 160f) bottom = Math.min(sizeH, top + 160f);
            if (bottom > sizeH) bottom = sizeH;
            float fade = Math.max(36f, Math.min(bottom - top, bottom * 0.045f));
            float rr = Math.round(radiusPx * 2f) / 2f;
            if (sBlurChain != null && sBlurSh != null
                    && Math.abs(rr - sBlurLastR) < 0.01f
                    && Math.abs(top - sBlurLastTop) < 0.01f
                    && Math.abs(bottom - sBlurLastBottom) < 0.5f
                    && Math.abs(sizeW - sBlurLastW) < 0.5f
                    && Math.abs(sizeH - sBlurLastH) < 0.5f) {
                return sBlurChain;
            }
            float step = Math.max(1f, rr / 6f);
            float feather = Math.max(14f, rr * 0.5f);
            if (sBlurSh == null) {
                sBlurSh = new RuntimeShader[4];
                sBlurSh[0] = new RuntimeShader(BLUR_H_SRC);
                sBlurSh[1] = new RuntimeShader(BLUR_V_SRC);
                sBlurSh[2] = new RuntimeShader(BLUR_H_SRC);
                sBlurSh[3] = new RuntimeShader(BLUR_V_SRC);
            }
            for (int i = 0; i < 4; i++) {
                RuntimeShader rs = sBlurSh[i];
                rs.setFloatUniform("uSize", sizeW, sizeH);
                rs.setFloatUniform("uStep", step);
                rs.setFloatUniform("uTop", top);
                rs.setFloatUniform("uFeather", feather);
                rs.setFloatUniform("uBottom", bottom);
                rs.setFloatUniform("uFade", fade);
            }
            RenderEffect e0 = RenderEffect.createRuntimeShaderEffect(sBlurSh[0], "content");
            RenderEffect e1 = RenderEffect.createChainEffect(RenderEffect.createRuntimeShaderEffect(sBlurSh[1], "content"), e0);
            RenderEffect e2 = RenderEffect.createChainEffect(RenderEffect.createRuntimeShaderEffect(sBlurSh[2], "content"), e1);
            sBlurChain = RenderEffect.createChainEffect(RenderEffect.createRuntimeShaderEffect(sBlurSh[3], "content"), e2);
            sBlurLastR = rr;
            sBlurLastTop = top;
            sBlurLastBottom = bottom;
            sBlurLastW = sizeW;
            sBlurLastH = sizeH;
            return sBlurChain;
        } catch (Throwable t) {
            logErr("searchBackdropBlur", t);
            return null;
        }
    }

    public static Object wrapScrimMod(Object modObj) {
        try {
            if (modObj == null) return null;
            return CRef.clickMod(modObj, new CRef.Cb0() {
                @Override
                public Object run() throws Throwable {
                    closeSearchGlobal();
                    return null;
                }
            });
        } catch (Throwable t) {
            return modObj;
        }
    }

    private static void closeSearchGlobal() {
        mainH().post(new Runnable() {
            @Override
            public void run() {
                try {
                    View v = sSheetViewRef.get();
                    Context ctx = v != null ? v.getContext() : sLastCtxRef.get();
                    Activity act = unwrapActivity(ctx);
                    if (act == null) return;
                    boolean handled = false;
                    try {
                        Object disp = act.getClass().getMethod("getOnBackPressedDispatcher").invoke(act);
                        if (disp != null) {
                            disp.getClass().getMethod("onBackPressed").invoke(disp);
                            handled = true;
                        }
                    } catch (Throwable ignored) {}
                    if (!handled) {
                        try {
                            act.getClass().getMethod("onBackPressed").invoke(act);
                        } catch (Throwable ignored) {}
                    }
                } catch (Throwable ignored) {}
            }
        });
    }

    private static Activity unwrapActivity(Context ctx) {
        Context c = ctx;
        for (int i = 0; i < 8 && c != null; i++) {
            if (c instanceof Activity) return (Activity) c;
            if (c instanceof ContextWrapper) c = ((ContextWrapper) c).getBaseContext();
            else break;
        }
        return null;
    }

    static final class HandleBarView extends View {
        int subColor = 0xFF6E6E73;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private float downY = 0f;
        private float downRawY = 0f;
        private float dragDp = 0f;
        private ViewTreeObserver.OnGlobalLayoutListener imeLayoutListener = null;
        private WeakReference<View> imeRootRef = null;

        HandleBarView(Context ctx) {
            super(ctx);
            setWillNotDraw(false);
            paint.setStyle(Paint.Style.FILL);
        }

        void setSubColor(int c) {
            subColor = c;
            invalidate();
        }

        private int dp(int v) {
            return Math.round(getResources().getDisplayMetrics().density * v);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getMode(wSpec) == MeasureSpec.UNSPECIFIED ? dp(300) : MeasureSpec.getSize(wSpec);
            setMeasuredDimension(w, dp(20));
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            if (sPendingCloseTask != null) {
                try { mainH().removeCallbacks(sPendingCloseTask); } catch (Throwable ignored) {}
                sPendingCloseTask = null;
            }
            sSheetViewRef = new WeakReference<View>(this);
            sSheetOpen = true;
            try {
                sDensityCache = getResources().getDisplayMetrics().density;
                sScreenW = getResources().getDisplayMetrics().widthPixels;
                sScreenH = getResources().getDisplayMetrics().heightPixels;
            } catch (Throwable ignored) {}
            long now = SystemClock.uptimeMillis();
            if (now - sLastHandleDetachMs > 650L) {
                resetSessionDefaults();
            }
            // Fresh sheet: always start collapsed (2/3) so the IME grow animates smoothly from 0.6667.
            sImeVisible = false;
            mainH().post(new Runnable() {
                @Override
                public void run() { snapSheetFrac(0.6667f); }
            });
            // One-shot expand entry animation (matches app's seamless page open feel)
            mainH().post(new Runnable() {
                @Override
                public void run() { startSheetEnterAnim(); }
            });
            // Match system navigation bar color to the sheet glass (never theme white surface!).
            // Contrast enforcement is disabled so SystemUI never adds a white contrast strip over it.
            try {
                Activity act = unwrapActivity(getContext());
                if (act != null && act.getWindow() != null) {
                    Window w = act.getWindow();
                    sWindowRef = new WeakReference<Window>(w);
                    if (!sSavedNavColorValid) {
                        try {
                            sSavedNavColor = w.getNavigationBarColor();
                            sSavedNavColorValid = true;
                        } catch (Throwable ignored) {}
                    }
                    int initCol = sBandColorSampled ? sSampledBandColor : (isNightMode(getContext()) ? 0xFF262628 : 0xFFB2B2B8);
                    // natural nav bar blur color left untouched
                }
            } catch (Throwable t) { logErr("handle.navBar", t); }
            cancelSheetDrag();
            try {
                final View root = getRootView();
                if (root != null && imeLayoutListener == null) {
                    imeLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
                        @Override
                        public void onGlobalLayout() {
                            try {
                                if (root == null) return;
                                int realH = getResources().getDisplayMetrics().heightPixels;
                                int rootH = root.getHeight();
                                Rect r = new Rect();
                                root.getWindowVisibleDisplayFrame(r);
                                int visH = Math.max(0, r.bottom - r.top);
                                int gap = Math.max(realH - rootH, rootH - visH);
                                boolean ime = realH > 0 && gap > realH * 0.15f;
                                onImeVisibilityChanged(ime);
                            } catch (Throwable ignored) {}
                        }
                    };
                    root.getViewTreeObserver().addOnGlobalLayoutListener(imeLayoutListener);
                    imeRootRef = new WeakReference<View>(root);
                }
            } catch (Throwable t) { logErr("handle.imeListen", t); }
        }

        @Override
        protected void onDetachedFromWindow() {
            sLastHandleDetachMs = SystemClock.uptimeMillis();
            try {
                final View self = this;
                if (sPendingCloseTask != null) mainH().removeCallbacks(sPendingCloseTask);
                sPendingCloseTask = new Runnable() {
                    @Override
                    public void run() {
                        View sv = sSheetViewRef != null ? sSheetViewRef.get() : null;
                        if (sv == self && (sv.getWindowToken() == null || sv.getParent() == null)) {
                            sSheetOpen = false;
                            if (sSheetEnterAnim != null) {
                                try { sSheetEnterAnim.cancel(); } catch (Throwable ignored) {}
                                sSheetEnterAnim = null;
                            }
                            cancelSheetDrag();
                            detachBottomBandFill();
                        }
                    }
                };
                mainH().postDelayed(sPendingCloseTask, 160L);
            } catch (Throwable ignored) {}
            try {
                View root = imeRootRef != null ? imeRootRef.get() : null;
                if (root != null && imeLayoutListener != null) {
                    root.getViewTreeObserver().removeOnGlobalLayoutListener(imeLayoutListener);
                }
            } catch (Throwable ignored) {}
            imeLayoutListener = null;
            imeRootRef = null;
            super.onDetachedFromWindow();
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            float cx = getWidth() / 2f;
            float cy = getHeight() / 2f;
            float halfW = dp(18) + dragDp * 0.25f;
            float halfH = dp(2);
            paint.setColor(subColor);
            paint.setAlpha(95);
            c.drawRoundRect(cx - halfW, cy - halfH, cx + halfW, cy + halfH, halfH, halfH, paint);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                downY = e.getY();
                downRawY = e.getRawY();
                dragDp = 0f;
                if (sSheetDragAnim != null) {
                    try { sSheetDragAnim.cancel(); } catch (Throwable ignored) {}
                    sSheetDragAnim = null;
                }
                getParent().requestDisallowInterceptTouchEvent(true);
                return true;
            } else if (a == MotionEvent.ACTION_MOVE) {
                float dy = e.getRawY() - downRawY;
                float d = getResources().getDisplayMetrics().density;
                if (dy > dp(4)) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                    float offset = Math.max(0f, dy - dp(4));
                    float maxOffset = (sScreenH > 1f ? sScreenH : 2400f) * 0.45f;
                    if (offset > maxOffset) offset = maxOffset;
                    setSheetDragPx(offset);
                    dragDp = Math.min(40f, offset / d);
                    invalidate();
                }
                return true;
            } else if (a == MotionEvent.ACTION_UP) {
                float totalDy = e.getRawY() - downRawY;
                dragDp = 0f;
                invalidate();
                if (totalDy > dp(72)) {
                    float maxOff = (sScreenH > 1f ? sScreenH : 2400f) * 0.45f;
                    float curOff = totalDy - dp(4);
                    if (curOff < 0f) curOff = 0f;
                    if (curOff > maxOff) curOff = maxOff;
                    float targetOff = Math.min(maxOff, curOff + maxOff * 0.4f);
                    animateSheetDragTo(targetOff, ANIM_DISMISS_MS, new Runnable() {
                        @Override
                        public void run() { closeSearchGlobal(); }
                    });
                } else {
                    animateSheetDragTo(0f, ANIM_DURATION_MS);
                }
                return true;
            } else if (a == MotionEvent.ACTION_CANCEL) {
                dragDp = 0f;
                invalidate();
                animateSheetDragTo(0f, ANIM_DURATION_MS);
                return true;
            }
            return super.onTouchEvent(e);
        }
    }

    // ---------------- Bottom inset band fill (removes stray white strip below sheet) ----------------
    static final class BandFillView extends View {
        BandFillView(Context ctx) {
            super(ctx);
            setClickable(false);
            setFocusable(false);
            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            return false;
        }
    }

    private static boolean isNightMode(Context ctx) {
        try {
            if (ctx != null) {
                int mode = ctx.getResources().getConfiguration().uiMode & 0x30;
                return mode == 0x20;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static int medianRowColor(int[] px) {
        if (px == null || px.length == 0) return 0xFFF7F7F7;
        int n = px.length;
        int[] r = new int[n];
        int[] g = new int[n];
        int[] b = new int[n];
        for (int i = 0; i < n; i++) {
            int c = px[i];
            r[i] = (c >> 16) & 0xFF;
            g[i] = (c >> 8) & 0xFF;
            b[i] = c & 0xFF;
        }
        Arrays.sort(r);
        Arrays.sort(g);
        Arrays.sort(b);
        return Color.rgb(r[n / 2], g[n / 2], b[n / 2]);
    }

    private static void applyBandColor(int c) {
        try {
            sSampledBandColor = c;
            sBandColorSampled = true;
            applyBandColorInternal(c);
        } catch (Throwable ignored) {}
    }

    private static void applyBandColorInternal(int c) {
        try {
            View fill = sBandFillView;
            if (fill != null && sLastAppliedBandColor != c) {
                fill.setBackgroundColor(c);
            }
            Window w = sWindowRef != null ? sWindowRef.get() : null;
            if (w == null) {
                View sv = sSheetViewRef != null ? sSheetViewRef.get() : null;
                Activity act = sv != null ? unwrapActivity(sv.getContext()) : null;
                if (act != null) w = act.getWindow();
            }
            if (w != null) ensureRootBg(w.getDecorView(), c);
            if (sLastAppliedBandColor != c) {
                sLastAppliedBandColor = c;
                applyWindowBgColor(c);
                applyNavColorToWindow(c);
            }
        } catch (Throwable ignored) {}
    }

    private static void applyWindowBgColor(int c) {
        try {
            Window w = sWindowRef != null ? sWindowRef.get() : null;
            if (w == null) {
                View sv = sSheetViewRef != null ? sSheetViewRef.get() : null;
                Activity act = sv != null ? unwrapActivity(sv.getContext()) : null;
                if (act != null) w = act.getWindow();
                if (w != null) sWindowRef = new WeakReference<Window>(w);
            }
            if (w == null) return;
            if (!sLightNavDisabled) {
                try {
                    android.view.WindowInsetsController ic = w.getInsetsController();
                    if (ic != null) {
                        if (!sSavedLightNavValid) {
                            Context ctx = w.getContext();
                            sSavedLightNavAppearance = ctx != null && !isNightMode(ctx);
                            sSavedLightNavValid = true;
                        }
                        ic.setSystemBarsAppearance(0, android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS);
                        sLightNavDisabled = true;
                    }
                } catch (Throwable ignored) {}
            }
        } catch (Throwable t) { logErr("applyWindowBgColor", t); }
    }

    private static void restoreWindowBackdrop() {
        try {
            Window w = sWindowRef != null ? sWindowRef.get() : null;
            if (w != null && sLightNavDisabled) {
                try {
                    android.view.WindowInsetsController ic = w.getInsetsController();
                    if (ic != null) {
                        int flags = (sSavedLightNavValid && sSavedLightNavAppearance)
                                ? android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS : 0;
                        ic.setSystemBarsAppearance(flags, android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS);
                    }
                } catch (Throwable ignored) {}
            }
            if (w != null && sSavedNavColorValid) {
                w.setNavigationBarColor(sSavedNavColor);
                try { w.getClass().getMethod("setNavigationBarDividerColor", int.class).invoke(w, Integer.valueOf(sSavedNavColor)); } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
        sLightNavDisabled = false;
        sSavedLightNavValid = false;
        sSavedNavColorValid = false;
        sLastAppliedBandColor = 0;
        sBandColorSampled = false;
    }

    private static void applyNavColorToWindow(int c) {
        try {
            Window w = sWindowRef != null ? sWindowRef.get() : null;
            if (w == null) {
                View sv = sSheetViewRef != null ? sSheetViewRef.get() : null;
                Activity act = sv != null ? unwrapActivity(sv.getContext()) : null;
                if (act != null) {
                    w = act.getWindow();
                    if (w != null) sWindowRef = new WeakReference<Window>(w);
                }
            }
            if (w != null) {
                if (!sSavedNavColorValid) {
                    try {
                        sSavedNavColor = w.getNavigationBarColor();
                        sSavedNavColorValid = true;
                    } catch (Throwable ignored) {}
                }
                w.setNavigationBarColor(c);
                try { w.getClass().getMethod("setNavigationBarDividerColor", int.class).invoke(w, Integer.valueOf(c)); } catch (Throwable ignored) {}
                try { w.setNavigationBarContrastEnforced(false); } catch (Throwable ignored) {}
            }
        } catch (Throwable t) { logErr("applyNavColor", t); }
    }

    private static void startBandSamplerLoop() {
        if (true) return;
        try {
            mainH().removeCallbacks(getBandSamplerTask());
            mainH().postDelayed(getBandSamplerTask(), 400L);
        } catch (Throwable ignored) {}
    }

    private static Runnable getBandSamplerTask() {
        Runnable r = sBandSamplerTask;
        if (r == null) {
            r = new Runnable() {
                @Override
                public void run() {
                    try {
                        View sv = sSheetViewRef != null ? sSheetViewRef.get() : null;
                        if (sSheetOpen && sv != null && sv.getParent() != null) {
                            attachBottomBandFill();
                            mainH().postDelayed(getBandSamplerTask(), 800L);
                        } else if (sSheetOpen) {
                            mainH().postDelayed(getBandSamplerTask(), 500L);
                        } else {
                            cleanupBandOverlayNow();
                        }
                    } catch (Throwable ignored) {}
                }
            };
            sBandSamplerTask = r;
        }
        return r;
    }

    private static void restoreRootBg() {
        try {
            View root = sRootBgView;
            if (root != null && sRootBgSaved) {
                root.setBackground(sSavedRootBg);
            }
        } catch (Throwable ignored) {}
        sRootBgView = null;
        sSavedRootBg = null;
        sRootBgSaved = false;
        sLastRootBgColor = 0;
    }

    private static int[] computeBandRectOnActivityDecor(View actDecor) {
        // Returns [topYInActDecor, stripHeight]; covers from sheet bottom seam down to DecorView bottom.
        int topY = 0;
        int bottomY = actDecor.getHeight();
        int navB = 0, sysB = 0;
        try {
            WindowInsets wi = actDecor.getRootWindowInsets();
            if (wi != null) {
                navB = wi.getInsets(WindowInsets.Type.navigationBars()).bottom;
                sysB = wi.getInsets(WindowInsets.Type.systemBars()).bottom;
            }
        } catch (Throwable ignored) {}
        try {
            View content = actDecor.findViewById(android.R.id.content);
            if (content != null && content.getHeight() > 0) {
                int[] dloc = new int[2];
                int[] cloc = new int[2];
                actDecor.getLocationInWindow(dloc);
                content.getLocationInWindow(cloc);
                int cb = (cloc[1] - dloc[1]) + content.getHeight();
                if (cb > 0 && cb < bottomY) topY = cb;
            }
        } catch (Throwable ignored) {}
        if (topY <= 0) {
            int insetB = Math.max(navB, sysB);
            if (insetB <= 0) insetB = Math.round((sDensityCache > 0f ? sDensityCache : 3f) * 48f);
            topY = bottomY - insetB;
        }
        int h = bottomY - topY;
        if (h < Math.max(navB, sysB)) h = Math.max(navB, sysB);
        if (h < 16) h = 16;
        return new int[]{topY, h};
    }

    private static boolean isRealImeVisible(View root) {
        try {
            WindowInsets wi = root.getRootWindowInsets();
            return wi != null && wi.isVisible(WindowInsets.Type.ime());
        } catch (Throwable ignored) {
            return sImeVisible;
        }
    }

    private static void removeBandFillNow() {
        try {
            View fill = sBandFillView;
            sBandFillView = null;
            if (fill != null) {
                if (sBandPanelWindowAdded) {
                    try {
                        Context ctx = fill.getContext();
                        Activity act = unwrapActivity(ctx);
                        WindowManager wm = act != null ? act.getWindowManager() : null;
                        if (wm != null) wm.removeView(fill);
                    } catch (Throwable ignored) {}
                } else if (fill.getParent() instanceof ViewGroup) {
                    ((ViewGroup) fill.getParent()).removeView(fill);
                }
            }
        } catch (Throwable ignored) {}
        sBandPanelWindowAdded = false;
    }

    private static void ensurePreDrawKeeper(View root) {
        try {
            if (root == null) return;
            if (sBandPreDrawListener != null && sPreDrawRoot == root) return;
            detachPreDrawKeeper();
            sBandPreDrawListener = new ViewTreeObserver.OnPreDrawListener() {
                @Override
                public boolean onPreDraw() {
                    try {
                        if (!sSheetOpen) return true;
                        attachBottomBandFill();
                    } catch (Throwable ignored) {}
                    return true;
                }
            };
            sPreDrawRoot = root;
            root.getViewTreeObserver().addOnPreDrawListener(sBandPreDrawListener);
        } catch (Throwable ignored) {}
    }

    private static void detachPreDrawKeeper() {
        try {
            View root = sPreDrawRoot;
            ViewTreeObserver.OnPreDrawListener l = sBandPreDrawListener;
            if (root != null && l != null && root.getViewTreeObserver().isAlive()) {
                root.getViewTreeObserver().removeOnPreDrawListener(l);
            }
        } catch (Throwable ignored) {}
        sPreDrawRoot = null;
        sBandPreDrawListener = null;
    }

    private static void attachBottomBandFill() {
        if (true) return;
        try {
            if (!sSheetOpen) return;
            View sv = sSheetViewRef.get();
            if (sv == null || sv.getParent() == null) return;
            Activity act = unwrapActivity(sv.getContext());
            if (act == null) return;
            Window actWin = act.getWindow();
            if (actWin == null) return;
            sWindowRef = new WeakReference<Window>(actWin);
            View actDecorObj = actWin.getDecorView();
            if (!(actDecorObj instanceof ViewGroup)) return;
            ViewGroup actDecor = (ViewGroup) actDecorObj;
            if (actDecor.getHeight() <= 0 || actDecor.getWidth() <= 0) return;

            int[] rect = computeBandRectOnActivityDecor(actDecor);
            int topYInDecor = rect[0];
            int stripH = rect[1];

            ensurePreDrawKeeper(actDecor);

            View rootDecor = actDecor;
            boolean imeVis = isRealImeVisible(rootDecor);

            View fill = sBandFillView;
            if (sBandPanelWindowAdded && fill != null) {
                // Panel window already added: just update params/color.
                try {
                    int[] dloc = new int[2];
                    actDecor.getLocationInWindow(dloc);
                    WindowManager wm = act.getWindowManager();
                    WindowManager.LayoutParams lp = (WindowManager.LayoutParams) fill.getLayoutParams();
                    int targetY = dloc[1] + topYInDecor;
                    if (lp.y != targetY || lp.height != stripH || lp.width != actDecor.getWidth()) {
                        lp.y = targetY;
                        lp.height = stripH;
                        lp.width = actDecor.getWidth();
                        wm.updateViewLayout(fill, lp);
                    }
                    int vis = imeVis ? View.GONE : View.VISIBLE;
                    if (fill.getVisibility() != vis) fill.setVisibility(vis);
                    int col = sBandColorSampled ? sSampledBandColor : fallbackBandColor(act.getApplicationContext());
                    applyBandColorInternal(col);
                    sampleBandColorFromSheet(sv.getRootView(), rootDecor, topYInDecor, stripH);
                    return;
                } catch (Throwable t) {
                    removeBandFillNow();
                }
            }

            if (fill != null && fill.getParent() != null) {
                removeBandFillNow();
                fill = null;
            }

            int fillColor = sBandColorSampled ? sSampledBandColor : fallbackBandColor(act.getApplicationContext());
            BandFillView created = new BandFillView(act);
            created.setBackgroundColor(fillColor);
            created.setAlpha(1f);
            sLastAppliedBandColor = fillColor;

            boolean addedPanel = false;
            try {
                WindowManager wm = act.getWindowManager();
                WindowManager.LayoutParams lp = new WindowManager.LayoutParams();
                lp.type = WindowManager.LayoutParams.TYPE_APPLICATION_PANEL;
                lp.token = actDecor.getWindowToken();
                lp.format = android.graphics.PixelFormat.RGBA_8888;
                lp.gravity = Gravity.TOP | Gravity.LEFT;
                int[] dloc = new int[2];
                actDecor.getLocationInWindow(dloc);
                lp.x = 0;
                lp.y = dloc[1] + topYInDecor;
                lp.width = actDecor.getWidth();
                lp.height = stripH;
                lp.dimAmount = 0f;
                lp.flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                        | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
                try { lp.setFitInsetsTypes(0); } catch (Throwable ignored) {}
                created.setVisibility(imeVis ? View.GONE : View.VISIBLE);
                wm.addView(created, lp);
                sBandPanelWindowAdded = true;
                addedPanel = true;
            } catch (Throwable t) {
                logErr("bandPanel.add", t);
                sBandPanelWindowAdded = false;
                try { if (created.getParent() instanceof ViewGroup) ((ViewGroup) created.getParent()).removeView(created); } catch (Throwable ignored) {}
            }

            if (!addedPanel) {
                // Fallback: add directly into Activity DecorView with TOP margin and highest Z.
                try {
                    FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, stripH, Gravity.TOP);
                    flp.topMargin = topYInDecor;
                    created.setZ(100000f);
                    created.setVisibility(imeVis ? View.GONE : View.VISIBLE);
                    actDecor.addView(created, flp);
                    created.bringToFront();
                } catch (Throwable t) {
                    logErr("bandDecor.add", t);
                    return;
                }
            }

            sBandFillView = created;
            applyBandColorInternal(fillColor);
            sampleBandColorFromSheet(sv.getRootView(), actDecor, topYInDecor, stripH);
        } catch (Throwable t) { logErr("attachBottomBandFill", t); }
    }

    private static int fallbackBandColor(Context ctx) {
        try {
            if (sSurfaceColorKnown) {
                int base = toArgb(sSurfaceColorJ, 0xFFFFFFFF);
                // Blend surface tint over typical backdrop tone to approximate sheet body grey.
                int bA = isNightMode(ctx) ? 38 : 235;
                float a = 0.58f;
                int r = Math.round(Color.red(base) * a + bA * (1f - a));
                int g = Math.round(Color.green(base) * a + bA * (1f - a));
                int b = Math.round(Color.blue(base) * a + bA * (1f - a));
                return Color.rgb(r, g, b);
            }
        } catch (Throwable ignored) {}
        return isNightMode(ctx) ? 0xFF3A3A3E : 0xFFA6A6AC;
    }

    private static volatile int sLastRootBgColor = 0;

    private static void ensureRootBg(View root, int color) {
        try {
            if (root == null) return;
            if (sRootBgView != root || sLastRootBgColor != color) {
                if (sRootBgView != root) {
                    restoreRootBg();
                    sRootBgView = root;
                    sSavedRootBg = root.getBackground();
                    sRootBgSaved = true;
                }
                sLastRootBgColor = color;
                root.setBackgroundColor(color);
            }
        } catch (Throwable ignored) {}
    }

    private static volatile long sLastSheetSampleMs = 0L;

    private static void sampleBandColorFromSheet(final View sheetRoot, final View actDecor, final int topYInDecor, final int stripH) {
        try {
            if (sheetRoot == null || sheetRoot.getHeight() <= 0 || sheetRoot.getWidth() <= 0) return;
            long now = SystemClock.uptimeMillis();
            if (now - sLastSheetSampleMs < 500L) return;
            sLastSheetSampleMs = now;

            float d = sDensityCache > 0f ? sDensityCache : 3f;
            // Seam position in window/screen coordinates:
            int[] aloc = new int[2];
            actDecor.getLocationInWindow(aloc);
            int seamInWindow = aloc[1] + topYInDecor;

            int[] rloc = new int[2];
            sheetRoot.getLocationInWindow(rloc);
            int localSeam = seamInWindow - rloc[1];
            int localMax = sheetRoot.getHeight();
            if (localSeam > localMax - 8) localSeam = localMax - 8;
            int bandH = Math.max(12, Math.round(d * 14f));
            int y0 = localSeam - Math.round(d * 8f) - bandH;
            if (y0 < 0) y0 = Math.max(0, localSeam - bandH - 4);
            if (y0 + bandH > localMax) y0 = Math.max(0, localMax - bandH);
            if (y0 + bandH <= 0 || bandH <= 0) return;

            final int rw = sheetRoot.getWidth();
            final int finalY0 = y0;
            final int finalBH = bandH;
            try {
                Bitmap bmp = Bitmap.createBitmap(rw, bandH, Bitmap.Config.ARGB_8888);
                Canvas cv = new Canvas(bmp);
                cv.translate(0f, -finalY0);
                sheetRoot.draw(cv);
                // Sample pixels away from horizontal edges (0.15W..0.85W) to avoid curved/edge scrims.
                int sx0 = (int) (rw * 0.15f);
                int sx1 = (int) (rw * 0.85f);
                int span = Math.max(1, sx1 - sx0);
                int[] row = new int[rw];
                int count = span * bandH;
                int[] rr = new int[count], gg = new int[count], bb = new int[count];
                int n = 0;
                for (int y = 0; y < bandH; y++) {
                    bmp.getPixels(row, 0, rw, 0, y, rw, 1);
                    for (int x = sx0; x < sx1; x++) {
                        int c = row[x];
                        if (Color.alpha(c) < 200) continue;
                        if (n >= count) break;
                        rr[n] = (c >> 16) & 0xFF;
                        gg[n] = (c >> 8) & 0xFF;
                        bb[n] = c & 0xFF;
                        n++;
                    }
                }
                bmp.recycle();
                if (n > 8) {
                    // Sort only filled prefix.
                    int[] sr = Arrays.copyOf(rr, n), sg = Arrays.copyOf(gg, n), sb = Arrays.copyOf(bb, n);
                    Arrays.sort(sr);
                    Arrays.sort(sg);
                    Arrays.sort(sb);
                    int col = Color.rgb(sr[n / 2], sg[n / 2], sb[n / 2]);
                    sSampledBandColor = col;
                    sBandColorSampled = true;
                    applyBandColor(col);
                }
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    private static void cleanupBandOverlayNow() {
        try {
            if (sBandSamplerTask != null) mainH().removeCallbacks(sBandSamplerTask);
            detachPreDrawKeeper();
            removeBandFillNow();
            restoreRootBg();
            restoreWindowBackdrop();
        } catch (Throwable ignored) {}
    }

    private static void detachBottomBandFill() {
        try {
            detachPreDrawKeeper();
            mainH().postDelayed(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (!sSheetOpen) cleanupBandOverlayNow();
                    } catch (Throwable ignored) {}
                }
            }, 420L);
        } catch (Throwable ignored) {}
    }

    private static void resetSessionDefaults() {
        try {
            sLyricMode = false;
            Object ls = getLyricStateObj();
            if (ls != null) CRef.stSet(ls, Boolean.FALSE);
            sCurrentQuery = "";
            sLastProcessedQueryKey = "";
            sBatchHasRenderedRows = false;
            sBatchGen++;
            sRowDelayMs.clear();
            sLastAutoFooterVc = -1;
            cancelSheetDrag();
            setVisibleCountAsync(5);
            Object model = sModelRef.get();
            if (model != null) ensureCloudForcedAsync(model);
        } catch (Throwable ignored) {}
    }

    // ---------------- Lyric mode toggle button (Close1 left, 32dp) ----------------
    public static void emitLyricToggle(final Object composerObj) {
        emitLyricToggleAt(composerObj, Float.NaN);
    }

    // anchorDp: x offset (dp) of the right-side clear icon; toggle is drawn 36dp to its left.
    public static void emitLyricToggleAt(final Object composerObj, final float anchorDp) {
        // Lyrics search now lives in the native category tab row; keep the in-pill icon disabled.
        if (true) return;
        try {
            if (composerObj == null) return;
            refreshThemeColors(composerObj);
            final boolean on = isLyricModeState();
            logInfo("emitLyricToggleAt", "anchorDp=" + anchorDp);
            CRef.group(composerObj, 0x51C70001, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    Object toggleMod = CRef.hf4();
                    try {
                        // anchorDp here is actually an animated scale (v52+v27), never a coordinate.
                        // Shift the 32dp icon into the pill (left of the trailing clear button) in real px.
                        float d = sDensityCache > 0f ? sDensityCache : 3f;
                        float xPx = -52f * d;
                        Object xmod = offsetXMod(toggleMod, xPx);
                        if (xmod != null) toggleMod = xmod;
                    } catch (Throwable t) { logErr("lyricToggle.offset", t); }
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx != null) {
                                sLastCtxRef = new WeakReference<Context>(ctx);
                                sDensityCache = ctx.getResources().getDisplayMetrics().density;
                            }
                            LyricToggleView v = ctx != null ? new LyricToggleView(ctx) : null;
                            if (v != null) {
                                v.mainColor = sMainTextColor;
                                v.subColor = sSubTextColor;
                                v.setOnImmediate(on);
                            }
                            return v;
                        }
                    }), toggleMod, CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            if (obj instanceof LyricToggleView) {
                                LyricToggleView v = (LyricToggleView) obj;
                                v.mainColor = sMainTextColor;
                                v.subColor = sSubTextColor;
                                v.setOnAnimated(on);
                            }
                            return null;
                        }
                    }), composerObj, 0);
                }
            });
        } catch (Throwable t) { logErr("emitLyricToggleAt", t); }
    }

    private static Object offsetXMod(Object mod, float px) {
        try {
            Class<?> kf = clsKf4 != null ? clsKf4 : Class.forName("kf4");
            Method m = Class.forName("v45").getMethod("S", kf, float.class, float.class);
            return m.invoke(null, mod, Float.valueOf(px), Float.valueOf(0f));
        } catch (Throwable t) {
            logErr("offsetXMod", t);
            return null;
        }
    }

    static final class LyricToggleView extends View {
        int mainColor = 0xFF1C1C1E;
        int subColor = 0xFF6E6E73;
        private boolean on = false;
        private float onFrac = 0f;
        private ValueAnimator colorAnim = null;
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private float downX, downY;

        LyricToggleView(Context ctx) {
            super(ctx);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeCap(Paint.Cap.ROUND);
            stroke.setStrokeJoin(Paint.Join.ROUND);
            setClickable(true);
        }

        private float dp(float v) {
            return getResources().getDisplayMetrics().density * v;
        }

        void setOnImmediate(boolean v) {
            on = v;
            onFrac = v ? 1f : 0f;
            if (colorAnim != null) colorAnim.cancel();
            invalidate();
        }

        void setOnAnimated(boolean v) {
            if (on == v) return;
            on = v;
            if (colorAnim != null) colorAnim.cancel();
            colorAnim = ValueAnimator.ofFloat(onFrac, v ? 1f : 0f);
            colorAnim.setDuration(200L);
            colorAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    onFrac = ((Float) animation.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            colorAnim.start();
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(Math.round(dp(32)), Math.round(dp(32)));
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            // Only show the lyric-search toggle while the search sheet is actually open (never on home button).
            if (!sSheetOpen) return;
            int iconCol = (Integer) new ArgbEvaluator().evaluate(onFrac, subColor, ACCENT_BLUE);
            float cx = getWidth() / 2f;
            float cy = getHeight() / 2f;

            if (onFrac > 0.01f) {
                fillP.setColor(ACCENT_BLUE);
                fillP.setAlpha((int) (26 * onFrac));
                c.drawCircle(cx, cy, dp(15) * (0.85f + 0.15f * onFrac), fillP);
            }

            stroke.setColor(iconCol);
            stroke.setStrokeWidth(dp(2));
            // Rounded lyric card outline (text bubble / card)
            float bw = dp(16), bh = dp(17);
            rect.set(cx - bw / 2f, cy - bh / 2f, cx + bw / 2f, cy + bh / 2f);
            c.drawRoundRect(rect, dp(4), dp(4), stroke);

            // Two lyric text bars inside
            float lx1 = cx - bw / 2f + dp(3.5f);
            float lx2 = cx + bw / 2f - dp(3.5f);
            c.drawLine(lx1, cy - dp(2.5f), lx2, cy - dp(2.5f), stroke);
            c.drawLine(lx1, cy + dp(2.5f), cx + dp(1.5f), cy + dp(2.5f), stroke);

            if (onFrac > 0.01f) {
                fillP.setColor(ACCENT_BLUE);
                fillP.setAlpha((int) (255 * onFrac));
                c.drawCircle(cx + bw / 2f, cy - bh / 2f, dp(3.2f), fillP);
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            if (!sSheetOpen) return false;
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                downX = e.getX();
                downY = e.getY();
                animate().alpha(0.65f).setDuration(80L).start();
                return true;
            } else if (a == MotionEvent.ACTION_UP) {
                animate().alpha(1f).setDuration(140L).start();
                if (Math.abs(e.getX() - downX) < dp(12) && Math.abs(e.getY() - downY) < dp(12)) {
                    performClick();
                }
                return true;
            } else if (a == MotionEvent.ACTION_CANCEL) {
                animate().alpha(1f).setDuration(120L).start();
                return true;
            }
            return true;
        }

        @Override
        public boolean performClick() {
            super.performClick();
            if (!sSheetOpen) return false;
            toggleLyricModeAndResearch();
            return true;
        }
    }

    private static void toggleLyricModeAndResearch() {
        try {
            final boolean newOn = !sLyricMode;
            setLyricModeNow(newOn);
            sBatchGen++;
            sBatchHasRenderedRows = false;
            sCurrentQuery = sCurrentQuery != null ? sCurrentQuery : "";
            sLastProcessedQueryKey = ""; // force visibleCount reset & fresh batch state on next processResults
            sRowDelayMs.clear();
            setVisibleCountAsync(5);

            final Object model = sModelRef.get();
            mainH().post(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (model != null) {
                            // Clear native results list so old non-lyric rows do not flash in lyric mode.
                            try {
                                Object st = safeField(model, "v2");
                                if (st != null) {
                                    Object cur = CRef.stGet(st);
                                    if (cur instanceof List && ((List) cur).size() > 0) {
                                        CRef.stSet(st, new ArrayList<Object>());
                                    }
                                }
                            } catch (Throwable ignored) {}
                            ensureCloudForcedAsync(model);
                            model.getClass().getMethod("J5").invoke(model);
                        }
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    // ---------------- Lyric result row (2 lines max, platform-free, tag-free, chevron-free) ----------------
    public static void emitLyricRow(final Object mq2, final Object lc2, final Object composerObj) {
        try {
            if (mq2 == null || composerObj == null) return;
            refreshThemeColors(composerObj);
            final String rowKey = strField(mq2, "a");
            final String title = nz(strField(mq2, "b"));
            String subRaw = nz(strField(mq2, "c"));
            final String artist = cleanArtist(subRaw);
            final String cover = strField(mq2, "e");
            final Object bj4 = sMq2ToBj4.get(mq2);
            final String bj4Cover = bj4 != null && strField(bj4, "e") != null ? strField(bj4, "e") : cover;
            final String query = sCurrentQuery != null ? sCurrentQuery : readModelQuery(sModelRef.get());
            final Object onClickObj = lc2 != null ? lc2 : safeField(mq2, "h");

            final String ckey = query + "\n" + (rowKey != null ? rowKey : title);
            final String cachedSnip = sSnippetCache.get(ckey);
            final String initSnip = (cachedSnip != null && !SNIP_NONE.equals(cachedSnip)) ? cachedSnip : null;

            CRef.group(composerObj, 0x51A70022, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx != null) {
                                sLastCtxRef = new WeakReference<Context>(ctx);
                                sDensityCache = ctx.getResources().getDisplayMetrics().density;
                            }
                            if (ctx == null) return null;
                            LyricRowView v = new LyricRowView(ctx);
                            v.mainColor = sMainTextColor;
                            v.subColor = sSubTextColor;
                            v.bind(title, artist, initSnip, bj4Cover, onClickObj, rowKey, ckey);
                            return v;
                        }
                    }), CRef.fillMaxW(1f), CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            if (obj instanceof LyricRowView) {
                                LyricRowView v = (LyricRowView) obj;
                                v.mainColor = sMainTextColor;
                                v.subColor = sSubTextColor;
                                String sn = sSnippetCache.get(ckey);
                                String sNow = (sn != null && !SNIP_NONE.equals(sn)) ? sn : null;
                                if (sNow == null && sn == null) {
                                    v.setSnippetDirect(null, false);
                                    v.bind(title, artist, null, bj4Cover, onClickObj, rowKey, ckey);
                                    requestSnippetAsync(ckey, mq2, query, sModelRef.get(), bj4, title, artist, v);
                                } else {
                                    v.bind(title, artist, sNow, bj4Cover, onClickObj, rowKey, ckey);
                                }
                            }
                            return null;
                        }
                    }), composerObj, 0);
                }
            });
        } catch (Throwable ignored) {}
    }

    private static String nz(String s) {
        return s == null ? "" : s;
    }

    private static String cleanArtist(String sub) {
        String s = cleanSubtitle(sub);
        if (s == null) return "";
        // Strip trailing " - 专辑" album part if present so first line stays compact "歌手" (or keep singer-album if short)
        int idx = s.indexOf(" - ");
        if (idx > 0 && idx < 24) {
            String head = s.substring(0, idx).trim();
            if (head.length() > 0) return head;
        }
        return s.trim();
    }

    private static void requestSnippetAsync(final String ckey, final Object mq2, final String query,
                                            final Object model, final Object bj4, final String title, final String artist,
                                            LyricRowView view) {
        if (query == null || query.trim().length() == 0) return;
        String already = sSnippetCache.get(ckey);
        if (already != null) {
            if (!SNIP_NONE.equals(already)) view.setSnippetDirect(already, true);
            return;
        }
        synchronized (sSnippetInFlight) {
            if (sSnippetInFlight.contains(ckey)) {
                view.waitingCkey = ckey;
                return;
            }
            sSnippetInFlight.add(ckey);
        }
        final WeakReference<LyricRowView> vref = new WeakReference<LyricRowView>(view);
        final WeakReference<Object> mref = new WeakReference<Object>(model);
        final String mq2Key = strField(mq2, "a");
        final Object fbBj4 = bj4;
        final String fTitle = title, fArtist = artist, fQuery = query;
        view.waitingCkey = ckey;

        lyricPool().execute(new Runnable() {
            @Override
            public void run() {
                String snip = null;
                try {
                    snip = computeSnippet(mref.get(), mq2Key, fbBj4, fQuery, fTitle, fArtist);
                } catch (Throwable ignored) {}
                sSnippetCache.put(ckey, snip != null && snip.length() > 0 ? snip : SNIP_NONE);
                if (sSnippetCache.size() > 600) {
                    // simple trim: keep newest arbitrary subset
                    Set<String> keep = new HashSet<String>();
                    int i = 0;
                    for (String k : sSnippetCache.keySet()) {
                        keep.add(k);
                        if (++i >= 300) break;
                    }
                    for (String k : new ArrayList<String>(sSnippetCache.keySet())) {
                        if (!keep.contains(k)) sSnippetCache.remove(k);
                    }
                }
                synchronized (sSnippetInFlight) {
                    sSnippetInFlight.remove(ckey);
                }
                final String fSnip = snip != null && snip.length() > 0 ? snip : null;
                mainH().post(new Runnable() {
                    @Override
                    public void run() {
                        LyricRowView v = vref.get();
                        if (v != null && ckey.equals(v.waitingCkey) && ckey.equals(v.snipCacheKey)) {
                            v.setSnippetDirect(fSnip, fSnip != null);
                        }
                    }
                });
            }
        });
    }

    private static String computeSnippet(Object model, String mq2Key, Object bj4Fallback, String query,
                                         String title, String artist) {
        try {
            Object bj4 = bj4Fallback;
            if (bj4 == null && model != null) {
                List<Object> list = readModelBj4List(model);
                if (list != null) {
                    for (int i = 0; i < list.size(); i++) {
                        Object b = list.get(i);
                        if (b != null && mq2Key != null && mq2Key.equals(bj4Key(b))) {
                            bj4 = b;
                            break;
                        }
                    }
                }
            }
            if (bj4 == null && mq2Key != null) bj4 = sBj4ByKey.get(mq2Key);
            if (bj4 == null || model == null) return null;
            Object song = safeField(bj4, "f");
            if (song == null) return null;

            Object app = safeField(model, "b");
            if (app == null) {
                for (Field f : model.getClass().getFields()) {
                    if (f.getType().getName().contains("AuraApplication")) {
                        app = f.get(model);
                        if (app != null) break;
                    }
                }
            }
            if (app == null) return null;
            Object e24 = null;
            try { e24 = app.getClass().getMethod("q").invoke(app); } catch (Throwable ignored) {}
            if (e24 == null) e24 = safeField(app, "v");
            if (e24 == null) return null;

            Class<?> nk6Cls = Class.forName("nk6");
            List<Object> rawLines = new ArrayList<Object>();
            try {
                Object r = e24.getClass().getMethod("e", nk6Cls, boolean.class).invoke(e24, song, Boolean.TRUE);
                appendRawLines(rawLines, r);
            } catch (Throwable ignored) {}
            if (rawLines.size() == 0) {
                try {
                    Object r = e24.getClass().getMethod("m", nk6Cls).invoke(e24, song);
                    appendRawLines(rawLines, r);
                } catch (Throwable ignored) {}
            }

            // Online fallback via pt field 'e' -> .a() -> li0 -> E(J, String, String)
            if (rawLines.size() == 0) {
                Object ptObj = safeField(e24, "e");
                if (ptObj != null) {
                    try {
                        Object li0 = ptObj.getClass().getMethod("a").invoke(ptObj);
                        if (li0 != null) {
                            Method mE = null;
                            try {
                                mE = li0.getClass().getMethod("E", long.class, String.class, String.class);
                            } catch (Throwable t1) {
                                for (Method m : li0.getClass().getMethods()) {
                                    if ("E".equals(m.getName()) && m.getParameterTypes().length == 3) {
                                        mE = m;
                                        break;
                                    }
                                }
                            }
                            if (mE != null) {
                                long songG = 0L;
                                Object gv = safeField(song, "g");
                                if (gv instanceof Number) songG = ((Number) gv).longValue();
                                String tB = strField(song, "b");
                                String cC = strField(song, "c");
                                Object r = mE.invoke(li0, new Object[]{Long.valueOf(songG), tB != null ? tB : title, cC != null ? cC : artist});
                                appendRawLines(rawLines, r);
                            }
                        }
                    } catch (Throwable ignored) {}
                }
            }

            List<String> clean = new ArrayList<String>();
            for (int i = 0; i < rawLines.size(); i++) {
                String s = cleanLrcLine(String.valueOf(rawLines.get(i)));
                if (s != null && s.length() > 0) clean.add(s);
            }
            if (clean.size() == 0) return null;
            return pickWindow(clean, query);
        } catch (Throwable t) {
            return null;
        }
    }

    private static void appendRawLines(List<Object> dst, Object r) {
        if (!(r instanceof List)) return;
        List<?> l = (List<?>) r;
        for (int i = 0; i < l.size(); i++) {
            Object it = l.get(i);
            if (it == null) continue;
            Object a = safeField(it, "a");
            if (a instanceof String) dst.add(a);
            else if (it instanceof String) dst.add(it);
        }
    }

    private static String cleanLrcLine(String raw) {
        if (raw == null) return null;
        String s = raw.trim();
        if (s.length() == 0) return null;
        // Strip all [mm:ss.xx] timestamps
        s = s.replaceAll("\\[\\d{1,3}:\\d{1,2}(?:[\\.\\:][0-9]{1,3})?\\]", "").trim();
        if (s.startsWith("[") && s.matches("\\[[a-zA-Z#]+:.*\\]")) return null;
        if (s.startsWith("[") && s.endsWith("]") && s.length() < 30) return null;
        return s.length() == 0 ? null : s;
    }

    private static String pickWindow(List<String> lines, String query) {
        String q = query != null ? query.trim() : "";
        if (q.length() == 0) return null;
        String qLow = q.toLowerCase(Locale.ROOT);

        for (int i = 0; i < lines.size(); i++) {
            String line = lines.get(i);
            String ll = line.toLowerCase(Locale.ROOT);
            int idx = ll.indexOf(qLow);
            if (idx >= 0) {
                int start = Math.max(0, idx - 8);
                int end = Math.min(line.length(), idx + q.length() + 8);
                if (end - start > 46) end = start + 46;
                return (start > 0 ? "…" : "") + line.substring(start, end) + (end < line.length() ? "…" : "");
            }
        }

        String[] tokens = q.split("[\\s\\p{Punct}，。！？、；：“”‘’（）【】]+");
        List<String> kws = new ArrayList<String>();
        for (int i = 0; i < tokens.length; i++) {
            if (tokens[i] != null && tokens[i].trim().length() > 0) kws.add(tokens[i].trim().toLowerCase(Locale.ROOT));
        }
        if (kws.size() == 0) kws.add(qLow);

        String bestLine = null;
        int bestScore = 0;
        int bestCenter = 0;
        for (int i = 0; i < lines.size(); i++) {
            String line = lines.get(i);
            String ll = line.toLowerCase(Locale.ROOT);
            int score = 0;
            int earliest = Integer.MAX_VALUE;
            int centerLen = 8;
            for (int k = 0; k < kws.size(); k++) {
                String kw = kws.get(k);
                int idx = ll.indexOf(kw);
                if (idx >= 0) {
                    score++;
                    if (idx < earliest) {
                        earliest = idx;
                        centerLen = kw.length();
                    }
                }
            }
            if (score > bestScore) {
                bestScore = score;
                bestLine = line;
                bestCenter = earliest == Integer.MAX_VALUE ? 0 : earliest;
                if (bestCenter > 200) bestCenter = bestCenter; // no-op keep
            }
        }
        if (bestLine == null || bestScore <= 0) return null;
        int centerIdx = bestLine.toLowerCase(Locale.ROOT).indexOf(kws.get(0));
        if (centerIdx < 0) centerIdx = bestCenter;
        int start = Math.max(0, centerIdx - 8);
        int end = Math.min(bestLine.length(), centerIdx + Math.max(8, q.length()) + 8);
        if (end - start > 46) end = start + 46;
        return (start > 0 ? "…" : "") + bestLine.substring(start, end) + (end < bestLine.length() ? "…" : "");
    }

    static final class LyricRowView extends View {
        String title = "", artist = "", snippet = null, coverUrl = null, rowKey = null, snipCacheKey = null, waitingCkey = null;
        Object lc2Click = null;
        int mainColor = 0xFF1C1C1E, subColor = 0xFF6E6E73;
        float snippetAlpha = 0f;
        int curHeightPx = -1;
        private final TextPaint tpTitle = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final TextPaint tpArtist = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final TextPaint tpSnip = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final Paint coverPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint basePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private float downX, downY;
        private boolean touchMoved = false;
        private ValueAnimator hAnim = null;

        LyricRowView(Context ctx) {
            super(ctx);
            tpTitle.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            tpTitle.setTextSize(sp(15.5f));
            tpArtist.setTextSize(sp(13f));
            tpSnip.setTextSize(sp(12.5f));
            basePaint.setStyle(Paint.Style.FILL);
            setClickable(true);
        }

        private float sp(float v) { return getResources().getDisplayMetrics().scaledDensity * v; }
        private int dp(int v) { return Math.round(getResources().getDisplayMetrics().density * v); }

        void bind(String t, String a, String sn, String cov, Object lc, String rk, String ckey) {
            this.title = t != null ? t : "";
            this.artist = a != null ? a : "";
            this.coverUrl = cov;
            this.lc2Click = lc;
            this.rowKey = rk;
            this.snipCacheKey = ckey;
            this.waitingCkey = ckey;
            setSnippetDirect(sn, sn != null && sn.length() > 0);
            loadCoverIfNeeded(cov);
            invalidate();
        }

        void setSnippetDirect(String sn, boolean animateIn) {
            String clean = (sn != null && sn.trim().length() > 0) ? sn.trim() : null;
            boolean changed = !((snippet == null && clean == null) || (snippet != null && snippet.equals(clean)));
            this.snippet = clean;
            if (clean != null) {
                if (animateIn && changed) {
                    animateSnippetAlpha();
                } else {
                    snippetAlpha = 1f;
                }
            } else {
                snippetAlpha = 0f;
            }
            if (clean != null || !hasSnippetBeforeHeight()) {
                // height follows snippet presence
            }
            animateHeightTo();
            invalidate();
        }

        private boolean hasSnippetBeforeHeight() {
            return snippet != null && snippet.length() > 0;
        }

        private void animateSnippetAlpha() {
            ValueAnimator va = ValueAnimator.ofFloat(snippetAlpha, 1f);
            va.setDuration(220L);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    snippetAlpha = ((Float) animation.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            va.start();
        }

        private void animateHeightTo() {
            final int target = targetHeightPx();
            if (curHeightPx < 0) {
                curHeightPx = target;
                return;
            }
            if (curHeightPx == target) return;
            if (hAnim != null) hAnim.cancel();
            hAnim = ValueAnimator.ofInt(curHeightPx, target);
            hAnim.setDuration(190L);
            hAnim.setInterpolator(new DecelerateInterpolator());
            hAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    curHeightPx = ((Integer) animation.getAnimatedValue()).intValue();
                    requestLayout();
                    invalidate();
                }
            });
            hAnim.start();
        }

        private int targetHeightPx() {
            boolean two = snippet != null && snippet.length() > 0;
            return dp(two ? 74 : 54);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getMode(wSpec) == MeasureSpec.UNSPECIFIED ? dp(360) : MeasureSpec.getSize(wSpec);
            int target = targetHeightPx();
            if (curHeightPx < 0) curHeightPx = target;
            setMeasuredDimension(w, curHeightPx);
        }

        private void drawCover(Canvas c, float left, float top, float size) {
            r.set(left, top, left + size, top + size);
            Bitmap bmp = coverUrl != null ? sCoverCache.get(coverUrl) : null;
            if (bmp != null && !bmp.isRecycled()) {
                BitmapShader bs = new BitmapShader(bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                Matrix m = new Matrix();
                float scale = size / (float) Math.min(bmp.getWidth(), bmp.getHeight());
                float dx = left - (bmp.getWidth() * scale - size) / 2f;
                float dy = top - (bmp.getHeight() * scale - size) / 2f;
                m.postScale(scale, scale);
                m.postTranslate(dx, dy);
                bs.setLocalMatrix(m);
                coverPaint.setShader(bs);
                c.drawRoundRect(r, dp(8), dp(8), coverPaint);
                coverPaint.setShader(null);
            } else {
                int cr = Color.red(mainColor), cg = Color.green(mainColor), cb = Color.blue(mainColor);
                basePaint.setColor(Color.rgb(cr, cg, cb));
                basePaint.setAlpha(16);
                c.drawRoundRect(r, dp(8), dp(8), basePaint);
            }
        }

        private void loadCoverIfNeeded(final String url) {
            if (url == null || url.length() == 0 || sCoverCache.get(url) != null) return;
            synchronized (sCoverInFlight) {
                if (sCoverInFlight.contains(url)) return;
                sCoverInFlight.add(url);
            }
            final WeakReference<LyricRowView> self = new WeakReference<LyricRowView>(this);
            coverPool().execute(new Runnable() {
                @Override
                public void run() {
                    Bitmap bmp = null;
                    HttpURLConnection conn = null;
                    InputStream in = null;
                    try {
                        URL u = new URL(url);
                        conn = (HttpURLConnection) u.openConnection();
                        conn.setConnectTimeout(6000);
                        conn.setReadTimeout(6000);
                        conn.setInstanceFollowRedirects(true);
                        conn.connect();
                        in = conn.getInputStream();
                        bmp = BitmapFactory.decodeStream(in);
                    } catch (Throwable ignored) {
                    } finally {
                        try { if (in != null) in.close(); } catch (Throwable ignored) {}
                        try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
                    }
                    if (bmp != null) sCoverCache.put(url, bmp);
                    synchronized (sCoverInFlight) { sCoverInFlight.remove(url); }
                    final Bitmap fb = bmp;
                    mainH().post(new Runnable() {
                        @Override
                        public void run() {
                            LyricRowView v = self.get();
                            if (v != null && fb != null && url.equals(v.coverUrl)) v.invalidate();
                        }
                    });
                }
            });
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            int w = getWidth();
            int h = getHeight();
            float padL = dp(14);
            float covSize = dp(42);
            float covTop = (h - covSize) / 2f;
            drawCover(c, padL, covTop, covSize);

            float textLeft = padL + covSize + dp(12);
            float availW = w - textLeft - dp(14);
            if (availW < dp(40)) return;

            boolean two = snippet != null && snippet.length() > 0;
            tpTitle.setColor(mainColor);
            tpArtist.setColor(subColor);
            tpSnip.setColor(subColor);

            float line1Base = two ? dp(28) : (h / 2f - (tpTitle.getFontMetrics().ascent + tpTitle.getFontMetrics().descent) / 2f);
            float gap = dp(6);

            float artistW = TextUtils.ellipsize(artist, tpArtist, availW * 0.5f, TextUtils.TruncateAt.END).length() > 0
                    ? tpArtist.measureText((String) TextUtils.ellipsize(artist, tpArtist, availW * 0.5f, TextUtils.TruncateAt.END))
                    : 0f;
            CharSequence aEll = artist.length() > 0 ? TextUtils.ellipsize(artist, tpArtist, availW * 0.5f, TextUtils.TruncateAt.END) : "";
            artistW = tpArtist.measureText(aEll.toString());

            float maxTitleW = availW - (artistW > 0 ? artistW + gap : 0f);
            CharSequence tEll = TextUtils.ellipsize(title, tpTitle, Math.max(dp(40), maxTitleW), TextUtils.TruncateAt.END);
            float tW = tpTitle.measureText(tEll.toString());
            c.drawText(tEll.toString(), textLeft, line1Base, tpTitle);
            if (aEll.length() > 0) {
                c.drawText(aEll.toString(), textLeft + tW + gap, line1Base, tpArtist);
            }

            if (two) {
                tpSnip.setAlpha((int) (255 * Math.max(0f, Math.min(1f, snippetAlpha))));
                CharSequence sEll = TextUtils.ellipsize(snippet, tpSnip, availW, TextUtils.TruncateAt.END);
                c.drawText(sEll.toString(), textLeft, dp(50), tpSnip);
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                downX = e.getX();
                downY = e.getY();
                touchMoved = false;
                animate().alpha(0.72f).setDuration(90L).start();
                return true;
            } else if (a == MotionEvent.ACTION_MOVE) {
                if (Math.abs(e.getX() - downX) > dp(10) || Math.abs(e.getY() - downY) > dp(10)) {
                    if (!touchMoved) {
                        touchMoved = true;
                        animate().alpha(1f).setDuration(120L).start();
                    }
                }
                return true;
            } else if (a == MotionEvent.ACTION_UP) {
                animate().alpha(1f).setDuration(150L).start();
                if (!touchMoved) performClick();
                return true;
            } else if (a == MotionEvent.ACTION_CANCEL) {
                touchMoved = true;
                animate().alpha(1f).setDuration(120L).start();
                return true;
            }
            return super.onTouchEvent(e);
        }

        @Override
        public boolean performClick() {
            super.performClick();
            Object lc = lc2Click;
            if (lc != null) {
                try {
                    CRef.invokeLc2(lc);
                } catch (Throwable ignored) {}
            }
            return true;
        }
    }

    // ---------------- Skeleton (5 skeleton rows, heartbeat-style neutral pulse) ----------------
    private static volatile Object sSkeletonJ21 = null;

    public static Object skeletonJ21() {
        try {
            Object j = sSkeletonJ21;
            if (j == null) {
                synchronized (SearchFx.class) {
                    j = sSkeletonJ21;
                    if (j == null) {
                        j = newJ21(0x5E110001, new Cd2Fn() {
                            @Override
                            public Object call(Object a, Object b, Object c) {
                                Object comp = findComposer(a, b, c);
                                if (comp != null) {
                                    try {
                                        refreshThemeColors(comp);
                                        CRef.group(comp, 0x5E110002, new CRef.Body() {
                                            @Override
                                            public void run() throws Throwable {
                                                CRef.androidView(CRef.f1(new CRef.Cb1() {
                                                    @Override
                                                    public Object run(Object obj) throws Throwable {
                                                        Context ctx = obj instanceof Context ? (Context) obj : null;
                                                        if (ctx != null) sDensityCache = ctx.getResources().getDisplayMetrics().density;
                                                        SkeletonView v = ctx != null ? new SkeletonView(ctx) : null;
                                                        if (v != null) v.baseColor = sMainTextColor;
                                                        return v;
                                                    }
                                                }), CRef.fillMaxW(1f), CRef.f1(new CRef.Cb1() {
                                                    @Override
                                                    public Object run(Object obj) throws Throwable {
                                                        if (obj instanceof SkeletonView) ((SkeletonView) obj).baseColor = sMainTextColor;
                                                        return null;
                                                    }
                                                }), comp, 0);
                                            }
                                        });
                                    } catch (Throwable ignored) {}
                                }
                                return CRef.unit();
                            }
                        });
                        sSkeletonJ21 = j;
                    }
                }
            }
            return j;
        } catch (Throwable t) {
            return null;
        }
    }

    static final class SkeletonView extends View {
        int baseColor = 0xFF1C1C1E;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private float sweep = 0f;
        private ValueAnimator anim = null;

        SkeletonView(Context ctx) {
            super(ctx);
        }

        private int dp(int v) { return Math.round(getResources().getDisplayMetrics().density * v); }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getMode(wSpec) == MeasureSpec.UNSPECIFIED ? dp(360) : MeasureSpec.getSize(wSpec);
            setMeasuredDimension(w, dp(5 * 68 + 16));
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            startAnim();
        }

        @Override
        protected void onDetachedFromWindow() {
            stopAnim();
            super.onDetachedFromWindow();
        }

        private void startAnim() {
            if (anim != null) return;
            anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setDuration(1350L);
            anim.setRepeatCount(ValueAnimator.INFINITE);
            anim.setInterpolator(new android.view.animation.LinearInterpolator());
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    sweep = ((Float) animation.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            anim.start();
        }

        private void stopAnim() {
            if (anim != null) {
                anim.cancel();
                anim = null;
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            int w = getWidth();
            if (w <= 0) return;
            int cr = Color.red(baseColor), cg = Color.green(baseColor), cb = Color.blue(baseColor);

            float bandW = w * 0.55f;
            float pos = -bandW + (w + 2 * bandW) * sweep;
            LinearGradient lg = new LinearGradient(pos - bandW * 0.5f, 0, pos + bandW * 0.5f, 0,
                    new int[]{Color.argb(0, cr, cg, cb), Color.argb(26, cr, cg, cb), Color.argb(0, cr, cg, cb)},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);

            for (int i = 0; i < 5; i++) {
                float rowTop = dp(10) + i * dp(68);
                float left = dp(14);
                float cov = dp(44);

                r.set(left, rowTop, left + cov, rowTop + cov);
                paint.setShader(null);
                paint.setColor(Color.argb(14, cr, cg, cb));
                c.drawRoundRect(r, dp(10), dp(10), paint);
                paint.setShader(lg);
                paint.setColor(Color.WHITE);
                c.drawRoundRect(r, dp(10), dp(10), paint);

                float tx = left + cov + dp(12);
                float maxTw = w - tx - dp(18);
                if (maxTw > dp(40)) {
                    float tw1 = maxTw * (i % 2 == 0 ? 0.54f : 0.66f);
                    float tw2 = maxTw * (i % 2 == 0 ? 0.32f : 0.42f);
                    paint.setShader(null);
                    paint.setColor(Color.argb(16, cr, cg, cb));
                    r.set(tx, rowTop + dp(7), tx + tw1, rowTop + dp(19));
                    c.drawRoundRect(r, dp(6), dp(6), paint);
                    r.set(tx, rowTop + dp(27), tx + tw2, rowTop + dp(37));
                    c.drawRoundRect(r, dp(5), dp(5), paint);

                    paint.setShader(lg);
                    paint.setColor(Color.WHITE);
                    r.set(tx, rowTop + dp(7), tx + tw1, rowTop + dp(19));
                    c.drawRoundRect(r, dp(6), dp(6), paint);
                    r.set(tx, rowTop + dp(27), tx + tw2, rowTop + dp(37));
                    c.drawRoundRect(r, dp(5), dp(5), paint);
                    paint.setShader(null);
                }
            }
        }
    }

    // ---------------- Empty state (heartbeat ECG graphic + clean text) ----------------
    public static void emitEmptyState(final Object jfOrF66, final Object composerObj) {
        try {
            if (composerObj == null) return;
            refreshThemeColors(composerObj);
            final boolean lyric = isLyricModeState();
            String title = "没有找到匹配的音乐";
            String sub = "";
            if (lyric) {
                title = "没找到包含这句歌词的歌曲";
                sub = "试试贴着歌词原文输入一段";
            } else {
                Object f66 = jfOrF66;
                Object innerJ = safeField(jfOrF66, "j");
                if (innerJ != null && strField(innerJ, "a") != null) f66 = innerJ;
                String a = strField(f66, "a");
                if (a != null && a.trim().length() > 0) title = a.trim();
            }
            final String fTitle = title, fSub = sub;
            CRef.group(composerObj, 0x5E220001, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx != null) sDensityCache = ctx.getResources().getDisplayMetrics().density;
                            EmptyHeartView v = ctx != null ? new EmptyHeartView(ctx) : null;
                            if (v != null) v.configure(fTitle, fSub, sMainTextColor, sSubTextColor);
                            return v;
                        }
                    }), CRef.fillMaxW(1f), CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) throws Throwable {
                            if (obj instanceof EmptyHeartView) {
                                ((EmptyHeartView) obj).configure(fTitle, fSub, sMainTextColor, sSubTextColor);
                            }
                            return null;
                        }
                    }), composerObj, 0);
                }
            });
        } catch (Throwable ignored) {}
    }

    static final class EmptyHeartView extends View {
        String title = "", sub = "";
        int mainC = 0xFF1C1C1E, subC = 0xFF6E6E73;
        private final Paint linePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint heartPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final TextPaint tp1 = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final TextPaint tp2 = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private float pulse = 0f;
        private ValueAnimator anim = null;

        EmptyHeartView(Context ctx) {
            super(ctx);
            linePaint.setStyle(Paint.Style.STROKE);
            linePaint.setStrokeCap(Paint.Cap.ROUND);
            linePaint.setStrokeJoin(Paint.Join.ROUND);
            heartPaint.setStyle(Paint.Style.STROKE);
            heartPaint.setStrokeCap(Paint.Cap.ROUND);
            tp1.setTextAlign(Paint.Align.CENTER);
            tp2.setTextAlign(Paint.Align.CENTER);
            tp1.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        }

        void configure(String t, String s, int mC, int sC) {
            title = t != null ? t : "";
            sub = s != null ? s : "";
            mainC = mC;
            subC = sC;
            tp1.setTextSize(sp(15.5f));
            tp2.setTextSize(sp(12.5f));
            invalidate();
        }

        private float sp(float v) { return getResources().getDisplayMetrics().scaledDensity * v; }
        private float dp(float v) { return getResources().getDisplayMetrics().density * v; }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getMode(wSpec) == MeasureSpec.UNSPECIFIED ? Math.round(dp(360)) : MeasureSpec.getSize(wSpec);
            setMeasuredDimension(w, Math.round(dp(sub.length() > 0 ? 205 : 180)));
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            if (anim == null) {
                anim = ValueAnimator.ofFloat(0f, 1f);
                anim.setDuration(1800L);
                anim.setRepeatCount(ValueAnimator.INFINITE);
                anim.setRepeatMode(ValueAnimator.REVERSE);
                anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override
                    public void onAnimationUpdate(ValueAnimator animation) {
                        pulse = ((Float) animation.getAnimatedValue()).floatValue();
                        invalidate();
                    }
                });
                anim.start();
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            if (anim != null) {
                anim.cancel();
                anim = null;
            }
            super.onDetachedFromWindow();
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            float cx = getWidth() / 2f;
            float cy = dp(62);
            float s = dp(22);

            // Minimal heart outline path
            path.reset();
            path.moveTo(cx, cy + s * 0.78f);
            path.cubicTo(cx - s * 1.25f, cy + s * 0.05f, cx - s * 1.1f, cy - s * 0.85f, cx - s * 0.45f, cy - s * 0.85f);
            path.cubicTo(cx - s * 0.15f, cy - s * 0.85f, cx, cy - s * 0.6f, cx, cy - s * 0.5f);
            path.cubicTo(cx, cy - s * 0.6f, cx + s * 0.15f, cy - s * 0.85f, cx + s * 0.45f, cy - s * 0.85f);
            path.cubicTo(cx + s * 1.1f, cy - s * 0.85f, cx + s * 1.25f, cy + s * 0.05f, cx, cy + s * 0.78f);

            heartPaint.setColor(subC);
            heartPaint.setAlpha((int) (95 + 45 * pulse));
            heartPaint.setStrokeWidth(dp(2));
            c.drawPath(path, heartPaint);

            // ECG heartbeat pulse polyline across center
            linePaint.setColor(mainC);
            linePaint.setAlpha(220);
            linePaint.setStrokeWidth(dp(2.2f));
            path.reset();
            path.moveTo(cx - s * 1.18f, cy + dp(1));
            path.lineTo(cx - s * 0.55f, cy + dp(1));
            path.lineTo(cx - s * 0.36f, cy - dp(6));
            path.lineTo(cx - s * 0.10f, cy + dp(10));
            path.lineTo(cx + s * 0.12f, cy - dp(14));
            path.lineTo(cx + s * 0.32f, cy + dp(5));
            path.lineTo(cx + s * 0.48f, cy + dp(1));
            path.lineTo(cx + s * 1.18f, cy + dp(1));
            c.drawPath(path, linePaint);

            tp1.setColor(mainC);
            float textY = cy + dp(58);
            c.drawText(TextUtils.ellipsize(title, tp1, getWidth() * 0.88f, TextUtils.TruncateAt.END).toString(), cx, textY, tp1);
            if (sub.length() > 0) {
                tp2.setColor(subC);
                c.drawText(TextUtils.ellipsize(sub, tp2, getWidth() * 0.88f, TextUtils.TruncateAt.END).toString(), cx, textY + dp(25), tp2);
            }
        }
    }
}
