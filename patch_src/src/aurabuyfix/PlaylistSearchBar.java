package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.RectF;
import android.util.Log;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 歌单详情页内搜索框：随列表滚动吸顶 + 按压缩放回弹（docs/歌单搜索框随滚动吸顶与按压缩放方案.md）。
 *
 * 注入点：tk3.k 内搜索框 modifier 链（ql7.r 之后 v38）-> PlaylistSearchBar.wrap(mod)。
 * 每帧驱动：PlaylistLocate 的 Choreographer tick -> PlaylistSearchBar.tick()。
 * 任何反射失败均 fail-open，原样返回传入的 mod。
 */
public final class PlaylistSearchBar {
    private static final String TAG = "PlaylistSearchBar";

    private static final float SCALE_DOWN = 0.96f;
    private static final long MS_PRESS = 120L;
    private static final long MS_RELEASE = 180L;

    // Compose states (lazy)
    private static volatile Object sTransYState = null; // Float (px)
    private static volatile Object sScaleState = null;  // Float

    // Reflection cache
    private static boolean sInited = false;
    private static Method mGlLayer;      // t97.z(kf4, nc2)
    private static Method mOnPos;        // qr5.C(kf4, nc2)
    private static Method mThen;         // kf4.d(kf4)
    private static Method mCk2E;         // ck2.E(F)  translationY
    private static Method mCk2E0;        // ck2.E0(F) scaleX
    private static Method mCk2P;         // ck2.P(F)  scaleY
    private static Method mMatrixToWindow; // nd3.m([F)V
    private static Method mCoordsSize;   // nd3.r()J
    private static Object sGlMod = null;
    private static Object sPosMod = null;

    // Active ctx reflection
    private static Class<?> clsLocate;
    private static Method mLocateCtx;
    private static final Map<String, Field> FIELDS = new HashMap<String, Field>();
    private static final Map<String, Method> METHODS = new HashMap<String, Method>();

    // Scroll tracking
    private static Object sCtxKey = null;
    private static Object sH0Key = null;
    private static float sH0 = 0f;
    private static Object sTracksRef = null;
    private static Set<String> sTrackKeys = null;
    private static float sLastTransY = 0f;
    private static volatile float sBaseTop = 0f;
    private static volatile boolean sBaseTopValid = false;

    // Bar window rect (updated by onGloballyPositioned)
    private static volatile float sRectL = 0f, sRectT = 0f, sRectR = 0f, sRectB = 0f;
    private static volatile boolean sRectValid = false;

    // Press state
    private static ValueAnimator sScaleAnim = null;
    private static boolean sWatching = false;
    private static float sDownX = 0f, sDownY = 0f;
    private static int sTouchSlop = 24;

    // Window.Callback touch observer
    private static WeakReference<Window> sHookedWindow = new WeakReference<Window>(null);
    private static Object sHookProxy = null;

    private PlaylistSearchBar() {}

    // ================= Modifier wrapper =================

    public static Object wrap(Object mod) {
        try {
            if (mod == null) return null;
            ensureInit();
            if (sGlMod == null || sPosMod == null) {
                Object glBlock = CRef.f1(new CRef.Cb1() {
                    @Override
                    public Object run(Object scope) {
                        applyLayer(scope);
                        return null;
                    }
                });
                Object posBlock = CRef.f1(new CRef.Cb1() {
                    @Override
                    public Object run(Object coords) {
                        onPositioned(coords);
                        return null;
                    }
                });
                sGlMod = mGlLayer.invoke(null, CRef.hf4(), glBlock);
                sPosMod = mOnPos.invoke(null, CRef.hf4(), posBlock);
            }
            Object out = mThen.invoke(mod, sGlMod);
            if (out == null) out = mod;
            Object out2 = mThen.invoke(out, sPosMod);
            return out2 != null ? out2 : out;
        } catch (Throwable t) {
            Log.w(TAG, "wrap fail-open", t);
            return mod;
        }
    }

    private static void ensureInit() throws Exception {
        if (sInited) return;
        synchronized (PlaylistSearchBar.class) {
            if (sInited) return;
            ensureStates();
            Class<?> kf4 = Class.forName("kf4");
            Class<?> nc2 = Class.forName("nc2");
            mGlLayer = Class.forName("t97").getMethod("z", kf4, nc2);
            mOnPos = Class.forName("qr5").getMethod("C", kf4, nc2);
            mThen = kf4.getMethod("d", kf4);
            // Public GraphicsLayerScope interface: invoking through the concrete (possibly
            // non-public) Compose impl class silently fails access checks on Android.
            Class<?> ck2 = Class.forName("ck2");
            mCk2E = ck2.getMethod("E", float.class);
            mCk2E0 = ck2.getMethod("E0", float.class);
            mCk2P = ck2.getMethod("P", float.class);
            clsLocate = Class.forName("aurabuyfix.PlaylistLocate");
            mLocateCtx = clsLocate.getMethod("activeCtxObj");
            sInited = true;
        }
    }

    private static void ensureStates() {
        try {
            if (sTransYState == null) {
                synchronized (PlaylistSearchBar.class) {
                    if (sTransYState == null) {
                        sTransYState = CRef.mutableState(Float.valueOf(0f));
                        sScaleState = CRef.mutableState(Float.valueOf(1f));
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "ensureStates", t);
        }
    }

    /** GraphicsLayer block: reads the two Compose states and only writes layer transform. */
    private static void applyLayer(Object scope) {
        try {
            if (scope == null) return;
            float ty = floatOfState(sTransYState, 0f);
            float sc = floatOfState(sScaleState, 1f);
            if (mCk2E != null) mCk2E.invoke(scope, Float.valueOf(ty));
            if (mCk2E0 != null) mCk2E0.invoke(scope, Float.valueOf(sc));
            if (mCk2P != null) mCk2P.invoke(scope, Float.valueOf(sc));
        } catch (Throwable ignored) {}
    }

    private static float floatOfState(Object st, float fallback) {
        try {
            if (st == null) return fallback;
            Object v = CRef.stGet(st);
            return v instanceof Number ? ((Number) v).floatValue() : fallback;
        } catch (Throwable t) {
            return fallback;
        }
    }

    private static void setState(Object st, float v) {
        try {
            if (st != null) CRef.stSet(st, Float.valueOf(v));
        } catch (Throwable ignored) {}
    }

    // ================= Per-frame scroll stick =================

    public static void tick() {
        try {
            Object ctx = activeCtx();
            float target = 0f;
            if (ctx != sCtxKey) {
                sCtxKey = ctx;
                sH0Key = null;
                sH0 = 0f;
                sBaseTopValid = false;
                sBaseTop = 0f;
            }
            if (ctx != null && !isBlocked(ctx)) {
                target = computeTransY(ctx);
            } else {
                sH0Key = null;
                sH0 = 0f;
            }
            if (Math.abs(target - sLastTransY) >= 0.5f) {
                sLastTransY = target;
                setState(sTransYState, target);
            }
        } catch (Throwable t) {
            Log.w(TAG, "tick", t);
        }
    }

    private static Object activeCtx() {
        try {
            if (mLocateCtx == null) {
                clsLocate = Class.forName("aurabuyfix.PlaylistLocate");
                mLocateCtx = clsLocate.getMethod("activeCtxObj");
            }
            Object r = mLocateCtx.invoke(null);
            if (r == null || "void".equals(r)) return null;
            return r;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isBlocked(Object ctx) {
        try {
            Object aw = fld(ctx, "aw");
            Object searchExp = fld(ctx, "searchExp");
            Object searchQ = fld(ctx, "searchQ");
            Object expVal = stateVal(searchExp);
            if (Boolean.TRUE.equals(expVal)) return true;
            Object q = stateVal(searchQ);
            if (q instanceof String && ((String) q).length() > 0) return true;
            if (aw != null) {
                Object a = fld(aw, "U");
                Object b = fld(aw, "V");
                if (Boolean.TRUE.equals(stateVal(b))) return true;
                Object qq = stateVal(a);
                if (qq instanceof String && ((String) qq).length() > 0) return true;
            }
            Object bj = fld(ctx, "bj");
            if (bj != null) {
                Object sel = fld(bj, "i");
                if (Boolean.TRUE.equals(sel)) return true;
                if (sel instanceof Boolean && ((Boolean) sel).booleanValue()) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static Object stateVal(Object st) {
        if (st == null) return null;
        try { return CRef.stGet(st); } catch (Throwable ignored) {}
        try {
            Method m = methodOf(st, "getValue", new Class<?>[0]);
            return m == null ? null : m.invoke(st);
        } catch (Throwable ignored) { return null; }
    }

    @SuppressWarnings("unchecked")
    private static float computeTransY(Object ctx) {
        try {
            Object fh3 = fld(ctx, "fh3");
            if (fh3 == null) return 0f;
            Object info = callNoArg(fh3, "j");
            if (info == null) return 0f;
            Object visObj = fld(info, "n");
            if (!(visObj instanceof List)) return 0f;
            List vis = (List) visObj;
            if (vis.isEmpty()) return 0f;
            int vpStart = intFld(info, "o");

            Set<String> songKeys = trackKeys(ctx);
            if (songKeys == null || songKeys.isEmpty()) return 0f;

            int firstSongIdx = -1;
            for (int i = 0; i < vis.size(); i++) {
                Object w = vis.get(i);
                String k = strFld(w, "j");
                if (k == null || "cloud_song_paging".equals(k)) continue;
                String nk = k.startsWith("rank-") ? k.substring(5) : k;
                if (songKeys.contains(nk)) {
                    firstSongIdx = intFld(w, "a");
                    break;
                }
            }

            int headerBottom = Integer.MIN_VALUE;
            for (int i = 0; i < vis.size(); i++) {
                Object w = vis.get(i);
                String k = strFld(w, "j");
                if ("cloud_song_paging".equals(k)) continue;
                int idx = intFld(w, "a");
                if (firstSongIdx >= 0 && idx >= firstSongIdx) continue;
                int top = intFld(w, "n");
                int sz = sizeOf(w);
                int bottom = top + sz;
                if (bottom > headerBottom) headerBottom = bottom;
            }
            if (headerBottom == Integer.MIN_VALUE) return 0f;

            float h = (float) (headerBottom - vpStart);
            if (sH0Key != fh3) {
                sH0Key = fh3;
                sH0 = 0f;
            }
            if (h > sH0) sH0 = h;
            if (sH0 <= 1f) return 0f;

            // h 本身就是「头部下沿相对列表视口顶的高度」。搜索框原常驻位在列表视口顶，
            // 因此从头部下沿随列表 1:1 上移时，translationY 直接等于 h（clamp 到 0），
            // 不再用窗口绝对坐标 sBaseTop 做基准（量纲不一致会导致 ty 恒为 0、完全不跟随）。
            float ty = h;
            if (ty < 0f) ty = 0f;
            if (ty > sH0) ty = sH0;
            return ty;
        } catch (Throwable t) {
            return 0f;
        }
    }

    @SuppressWarnings("unchecked")
    private static Set<String> trackKeys(Object ctx) {
        try {
            Object bj = fld(ctx, "bj");
            Object tracks = null;
            if (bj != null) {
                Object a = fld(bj, "A");
                if (a instanceof List) tracks = a;
            }
            if (tracks == null) {
                Object aw = fld(ctx, "aw");
                if (aw != null) {
                    String[] names = {"B", "C", "D"};
                    for (int i = 0; i < names.length; i++) {
                        Object r = fld(aw, names[i]);
                        if (r instanceof List && !((List) r).isEmpty()) {
                            tracks = r;
                            break;
                        }
                    }
                }
            }
            if (!(tracks instanceof List)) return null;
            if (tracks == sTracksRef && sTrackKeys != null) return sTrackKeys;
            List tl = (List) tracks;
            Set<String> set = new HashSet<String>(tl.size() * 2 + 1);
            for (int i = 0; i < tl.size(); i++) {
                Object song = tl.get(i);
                Object k = callNoArg(song, "g");
                if (k instanceof String) set.add((String) k);
            }
            sTracksRef = tracks;
            sTrackKeys = set;
            return set;
        } catch (Throwable t) {
            return null;
        }
    }

    private static int sizeOf(Object w) {
        Object r = callNoArg(w, "b");
        return r instanceof Number ? ((Number) r).intValue() : 0;
    }

    // ================= onGloballyPositioned =================

    private static void onPositioned(Object coords) {
        try {
            if (coords == null) return;
            if (mMatrixToWindow == null || mCoordsSize == null) {
                Class<?> iface = Class.forName("nd3");
                mMatrixToWindow = iface.getMethod("m", float[].class);
                mCoordsSize = iface.getMethod("r");
            }
            Object szObj = mCoordsSize.invoke(coords);
            if (!(szObj instanceof Long)) return;
            long packed = ((Long) szObj).longValue();
            float w = (float) (int) (packed >> 32);
            float h = (float) (int) (packed & 0xffffffffL);
            if (w <= 2f || h <= 1f) return;
            float[] m = new float[16];
            m[0] = 1f; m[5] = 1f; m[10] = 1f; m[15] = 1f;
            mMatrixToWindow.invoke(coords, m);
            float x0 = m[12];
            float y0 = m[13];
            float x1 = m[0] * w + m[12];
            float y1 = m[1] * w + m[13];
            float x2 = m[4] * h + m[12];
            float y2 = m[5] * h + m[13];
            float x3 = m[0] * w + m[4] * h + m[12];
            float y3 = m[1] * w + m[5] * h + m[13];
            sRectL = Math.min(Math.min(x0, x1), Math.min(x2, x3));
            sRectR = Math.max(Math.max(x0, x1), Math.max(x2, x3));
            sRectT = Math.min(Math.min(y0, y1), Math.min(y2, y3));
            sRectB = Math.max(Math.max(y0, y1), Math.max(y2, y3));
            sRectValid = (sRectR - sRectL > 4f) && (sRectB - sRectT > 1f);
            // Capture the bar's untranslated sticky baseline (window top) once per playlist.
            if (sRectValid && !sBaseTopValid && Math.abs(sLastTransY) < 0.5f && sRectT > 1f) {
                sBaseTop = sRectT;
                sBaseTopValid = true;
            }
            ensureTouchObserver();
        } catch (Throwable ignored) {}
    }

    // ================= Native touch observer (Window.Callback proxy) =================

    private static void ensureTouchObserver() {
        try {
            Activity act = topActivity();
            if (act == null) return;
            final Window win = act.getWindow();
            if (win == null) return;
            if (sHookedWindow != null && sHookedWindow.get() == win) return;
            final Object orig = win.getCallback();
            if (orig == null) return;
            Class<?> cbIface = Class.forName("android.view.Window$Callback");
            Object proxy = Proxy.newProxyInstance(cbIface.getClassLoader(), new Class<?>[]{cbIface},
                    new InvocationHandler() {
                        @Override
                        public Object invoke(Object p, Method method, Object[] args) throws Throwable {
                            try {
                                if ("dispatchTouchEvent".equals(method.getName()) && args != null
                                        && args.length == 1 && args[0] instanceof MotionEvent) {
                                    observeTouch((MotionEvent) args[0]);
                                }
                            } catch (Throwable ignored) {}
                            try {
                                return method.invoke(orig, args);
                            } catch (InvocationTargetException ite) {
                                throw ite.getCause();
                            }
                        }
                    });
            win.setCallback((Window.Callback) proxy);
            sHookProxy = proxy;
            sHookedWindow = new WeakReference<Window>(win);
            try {
                sTouchSlop = ViewConfiguration.get(act).getScaledTouchSlop();
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            Log.w(TAG, "hookTouch", t);
        }
    }

    private static void observeTouch(MotionEvent ev) {
        try {
            if (!sRectValid) return;
            int action = ev.getActionMasked();
            float x = ev.getX();
            float y = ev.getY();
            float slack = sTouchSlop + 10f;
            boolean inside = x >= sRectL - slack && x <= sRectR + slack
                    && y >= sRectT - slack && y <= sRectB + slack;
            if (action == MotionEvent.ACTION_DOWN) {
                sWatching = false;
                if (inside && isPressAllowed()) {
                    sWatching = true;
                    sDownX = x;
                    sDownY = y;
                    animateScale(SCALE_DOWN, MS_PRESS, false);
                }
            } else if (action == MotionEvent.ACTION_MOVE) {
                if (sWatching) {
                    float dx = x - sDownX;
                    float dy = y - sDownY;
                    float slop2 = (float) sTouchSlop * sTouchSlop;
                    if (!inside || dx * dx + dy * dy > slop2) {
                        sWatching = false;
                        animateScale(1f, MS_RELEASE, true);
                    }
                }
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                if (sWatching) {
                    sWatching = false;
                    animateScale(1f, MS_RELEASE, true);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static boolean isPressAllowed() {
        try {
            Object ctx = activeCtx();
            if (ctx == null) return false;
            return !isBlocked(ctx);
        } catch (Throwable t) {
            return false;
        }
    }

    private static void animateScale(final float target, long durMs, boolean overshoot) {
        try {
            ensureStates();
            final Object st = sScaleState;
            if (st == null) return;
            float cur = floatOfState(st, 1f);
            if (sScaleAnim != null) {
                try { sScaleAnim.cancel(); } catch (Throwable ignored) {}
                sScaleAnim = null;
            }
            ValueAnimator a = ValueAnimator.ofFloat(cur, target);
            a.setDuration(durMs);
            a.setInterpolator(overshoot ? new OvershootInterpolator(1.6f) : new DecelerateInterpolator(1.5f));
            a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator anim) {
                    try {
                        float v = ((Float) anim.getAnimatedValue()).floatValue();
                        setState(st, v);
                    } catch (Throwable ignored) {}
                }
            });
            a.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator anim) {
                    try {
                        if (sScaleAnim == anim) {
                            sScaleAnim = null;
                            setState(st, target);
                        }
                    } catch (Throwable ignored) {}
                }
            });
            sScaleAnim = a;
            a.start();
        } catch (Throwable t) {
            Log.w(TAG, "animateScale", t);
        }
    }

    // ================= Reflection helpers =================

    private static Activity topActivity() {
        try {
            Class<?> c = Class.forName("aurabuyfix.HubEnv");
            Object a = c.getMethod("topActivity").invoke(null);
            return a instanceof Activity ? (Activity) a : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Field fieldOf(Object o, String name) {
        if (o == null) return null;
        Class<?> c = o.getClass();
        String k = c.getName() + "#" + name;
        Field f = FIELDS.get(k);
        if (f != null) return f;
        for (Class<?> x = c; x != null; x = x.getSuperclass()) {
            try {
                f = x.getDeclaredField(name);
                f.setAccessible(true);
                FIELDS.put(k, f);
                return f;
            } catch (Throwable ignored) {}
        }
        return null;
    }

    private static Object fld(Object o, String name) {
        Field f = fieldOf(o, name);
        if (f == null) return null;
        try { return f.get(o); } catch (Throwable t) { return null; }
    }

    private static int intFld(Object o, String name) {
        Object v = fld(o, name);
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }

    private static String strFld(Object o, String name) {
        Object v = fld(o, name);
        return v instanceof String ? (String) v : null;
    }

    private static Method methodOf(Object o, String name, Class<?>... args) {
        if (o == null) return null;
        Class<?> c = o.getClass();
        StringBuilder sb = new StringBuilder(c.getName()).append('#').append(name).append('(');
        for (int i = 0; i < args.length; i++) sb.append(args[i].getName()).append(',');
        String key = sb.append(')').toString();
        Method m = METHODS.get(key);
        if (m != null) return m;
        try {
            m = c.getMethod(name, args);
            m.setAccessible(true);
            METHODS.put(key, m);
            return m;
        } catch (Throwable ignored) {}
        for (Class<?> x = c; x != null; x = x.getSuperclass()) {
            try {
                m = x.getDeclaredMethod(name, args);
                m.setAccessible(true);
                METHODS.put(key, m);
                return m;
            } catch (Throwable ignored) {}
        }
        return null;
    }

    private static Object callNoArg(Object o, String name) {
        try {
            Method m = methodOf(o, name, new Class<?>[0]);
            return m == null ? null : m.invoke(o);
        } catch (Throwable t) {
            return null;
        }
    }
}
