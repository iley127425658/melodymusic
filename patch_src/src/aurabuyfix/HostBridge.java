package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Shared reflection-only bridge to host classes (no compile-time dependency on host smali).
 */
public final class HostBridge {
    public static final Handler MAIN = new Handler(Looper.getMainLooper());
    public static final ExecutorService IO = Executors.newCachedThreadPool(new ThreadFactory() {
        @Override public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "abc-io");
            t.setDaemon(true);
            return t;
        }
    });

    private static Context sAppCtx;
    private static Class<?> sPrCls;
    private static Method sMNeApi, sMNeW, sMQqApi, sMkgApi, sMkugouSearch, sMCallSuspend, sMWrapNk6;
    private static Object sNeWInst;
    private static Method sQQO;
    private static Object sQQHttpObj;
    private static Method sMTitleOf, sMArtistOf, sMArtworkOf;

    private HostBridge() {}

    public static void setAppContext(Context ctx) {
        if (ctx != null) sAppCtx = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
    }

    public static Context appContext() { return sAppCtx; }

    public static void ui(Runnable r) {
        if (r == null) return;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            try { r.run(); } catch (Throwable ignored) {}
        } else {
            MAIN.post(r);
        }
    }

    public static void toast(final String msg) {
        if (msg == null || msg.length() == 0) return;
        ui(new Runnable() {
            @Override public void run() {
                try {
                    Context c = sAppCtx;
                    if (c != null) Toast.makeText(c, msg, Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {}
            }
        });
    }

    public static Class<?> cls(String name) {
        try { return Class.forName(name); } catch (Throwable t) { return null; }
    }

    public static Field findField(Class<?> c, String name) {
        Class<?> cur = c;
        while (cur != null) {
            try { return cur.getDeclaredField(name); } catch (Throwable ignored) {}
            cur = cur.getSuperclass();
        }
        return null;
    }

    public static Object fld(Object o, String name) {
        if (o == null || name == null) return null;
        try {
            Field f = findField(o.getClass(), name);
            if (f == null) return null;
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable t) { return null; }
    }

    public static void setFld(Object o, String name, Object val) {
        if (o == null) return;
        try {
            Field f = findField(o.getClass(), name);
            if (f != null) { f.setAccessible(true); f.set(o, val); }
        } catch (Throwable ignored) {}
    }

    public static Object staticFld(String className, String fieldName) {
        try {
            Class<?> c = Class.forName(className);
            Field f = findField(c, fieldName);
            if (f == null) return null;
            f.setAccessible(true);
            return f.get(null);
        } catch (Throwable t) { return null; }
    }

    public static Method findMethod(Class<?> c, String name, int paramCount) {
        if (c == null) return null;
        for (Method m : c.getMethods()) {
            if (m.getName().equals(name) && m.getParameterTypes().length == paramCount) return m;
        }
        Class<?> cur = c;
        while (cur != null) {
            for (Method m : cur.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == paramCount) return m;
            }
            cur = cur.getSuperclass();
        }
        return null;
    }

    public static Object callNoArg(Object o, String name) {
        if (o == null) return null;
        try {
            Method m = findMethod(o.getClass(), name, 0);
            if (m == null) return null;
            m.setAccessible(true);
            return m.invoke(o, new Object[0]);
        } catch (Throwable t) { return null; }
    }

    public static Object callStaticOn(String className, String mname, Object[] args, Class<?>[] types) {
        try {
            Class<?> c = Class.forName(className);
            Method m = c.getDeclaredMethod(mname, types);
            m.setAccessible(true);
            return m.invoke(null, args != null ? args : new Object[0]);
        } catch (Throwable t) {
            return null;
        }
    }

    public static int intVal(Object o, int def) {
        if (o instanceof Number) return ((Number) o).intValue();
        try { return Integer.parseInt(String.valueOf(o)); } catch (Throwable t) { return def; }
    }

    public static long longVal(Object o, long def) {
        if (o instanceof Number) return ((Number) o).longValue();
        try { return Long.parseLong(String.valueOf(o).trim()); } catch (Throwable t) { return def; }
    }

    public static String strVal(Object o) { return o == null ? "" : String.valueOf(o); }

    // ---------------- PrivateRadio static helpers via reflection ----------------

    private static Class<?> prClass() {
        if (sPrCls == null) sPrCls = cls("aurabuyfix.PrivateRadio");
        return sPrCls;
    }

    private static Object prStatic0(Method cached, String name) throws Exception {
        if (cached != null) return cached.invoke(null, new Object[0]);
        Method m = prClass().getDeclaredMethod(name);
        m.setAccessible(true);
        return m.invoke(null, new Object[0]);
    }

    public static Object neApi() throws Exception {
        try { return prStatic0(null, "neApi"); } catch (Throwable t) {}
        Object app = appObj();
        if (app != null) {
            for (Field f : app.getClass().getFields()) {
                if ("hq4".equals(f.getType().getName())) return f.get(app);
            }
        }
        return null;
    }

    public static Method neW() throws Exception {
        if (sMNeW == null) sMNeW = neApi().getClass().getMethod("W", String.class, Map.class, boolean.class);
        return sMNeW;
    }

    public static Object qqApi() throws Exception {
        try { return prStatic0(null, "qqApi"); } catch (Throwable t) {}
        Object app = appObj();
        if (app != null) {
            for (Field f : app.getClass().getFields()) {
                if ("sq5".equals(f.getType().getName())) return f.get(app);
            }
        }
        return null;
    }

    public static Object qqHttp() throws Exception {
        if (sQQHttpObj != null) return sQQHttpObj;
        Object qa = qqApi();
        if (qa != null) {
            for (Field f : qa.getClass().getFields()) {
                if ("vc0".equals(f.getType().getName())) { sQQHttpObj = f.get(qa); return sQQHttpObj; }
            }
            for (Field f : qa.getClass().getDeclaredFields()) {
                if ("vc0".equals(f.getType().getName())) { f.setAccessible(true); sQQHttpObj = f.get(qa); return sQQHttpObj; }
            }
        }
        return null;
    }

    public static Method qqHttpO() throws Exception {
        if (sQQO == null) {
            Object qh = qqHttp();
            if (qh == null) throw new IllegalStateException("qqHttp missing");
            for (Method m : qh.getClass().getMethods()) {
                if (m.getName().equals("o") && m.getParameterTypes().length == 2 && m.getParameterTypes()[0] == Map.class) {
                    sQQO = m; break;
                }
            }
        }
        return sQQO;
    }

    public static Object kgApi() throws Exception {
        Object app = appObj();
        if (app != null) {
            try {
                Object r = app.getClass().getMethod("n").invoke(app);
                if (r != null) return r;
            } catch (Throwable ignored) {}
            for (Field f : app.getClass().getFields()) {
                if ("vb3".equals(f.getType().getName())) return f.get(app);
            }
        }
        return null;
    }

    private static Object appObj() {
        try {
            Object r = Class.forName("aurabuyfix.PrivateRadio").getDeclaredMethod("appObj").invoke(null, new Object[0]);
            if (r != null) return r;
        } catch (Throwable ignored) {}
        if (sAppCtx != null) return sAppCtx.getApplicationContext() != null ? sAppCtx.getApplicationContext() : sAppCtx;
        return null;
    }

    /** Convert host wrapper / SongRef / raw converted object to nk6. */
    public static Object nk6FromAny(Object o) {
        if (o == null) return null;
        try {
            if (o.getClass().getName().equals("nk6")) return o;
            Object inner = fld(o, "nk6");
            if (inner != null && inner.getClass().getName().equals("nk6")) return inner;
            Object r = callNoArg(o, "c");
            if (r != null && r.getClass().getName().equals("nk6")) return r;
        } catch (Throwable ignored) {}
        return null;
    }

    public static List<Object> nk6ListFromObject(Object res, String platformHint) {
        List<Object> out = new ArrayList<Object>();
        if (res == null) return out;
        try {
            if (res instanceof Collection) {
                for (Object o : (Collection<?>) res) {
                    Object nk = nk6FromAny(o);
                    if (nk != null) out.add(nk);
                }
            }
            // If raw unconverted objects, try PrivateRadio.wrapNk6Collection(Object, String)
            if (out.isEmpty() && res instanceof Collection && ((Collection<?>) res).size() > 0) {
                Class<?> pcls = prClass();
                if (pcls != null) {
                    for (Method m : pcls.getDeclaredMethods()) {
                        if (m.getName().equals("wrapNk6Collection") && m.getParameterTypes().length == 2) {
                            m.setAccessible(true);
                            Object wrapped = m.invoke(null, new Object[]{res, platformHint == null ? "" : platformHint});
                            if (wrapped instanceof Collection) {
                                for (Object o : (Collection<?>) wrapped) {
                                    Object nk = nk6FromAny(o);
                                    if (nk != null) out.add(nk);
                                }
                            }
                            break;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    /** Convert a NetEase songs JSONArray via hq4.C(JSONArray). */
    public static List<Object> neJsonArrayToNk6(Object neApiObj, Object jsonArray) {
        List<Object> out = new ArrayList<Object>();
        if (neApiObj == null || jsonArray == null) return out;
        try {
            Method m = neApiObj.getClass().getMethod("C", org.json.JSONArray.class);
            Object coll = m.invoke(neApiObj, new Object[]{jsonArray});
            if (coll instanceof Collection) {
                for (Object o : (Collection<?>) coll) {
                    Object nk = nk6FromAny(o);
                    if (nk != null) out.add(nk);
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    /** Convert a QQ song JSONArray via sq5.q(JSONArray). */
    public static List<Object> qqJsonArrayToNk6(Object qqApiObj, Object jsonArray) {
        List<Object> out = new ArrayList<Object>();
        if (qqApiObj == null || jsonArray == null) return out;
        try {
            Method m = qqApiObj.getClass().getMethod("q", org.json.JSONArray.class);
            Object coll = m.invoke(qqApiObj, new Object[]{jsonArray});
            if (coll instanceof Collection) {
                for (Object o : (Collection<?>) coll) {
                    Object nk = nk6FromAny(o);
                    if (nk != null) out.add(nk);
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    public static Object callSuspend(Method suspendMethod, Object receiver, Object[] plainArgs, long timeoutMs) throws Exception {
        try {
            Method m = prClass().getDeclaredMethod("callSuspendBlocking", Method.class, Object.class, Object[].class, long.class);
            m.setAccessible(true);
            return m.invoke(null, new Object[]{suspendMethod, receiver, plainArgs, Long.valueOf(timeoutMs)});
        } catch (Throwable t) {
            return null;
        }
    }

    public static String songTitle(Object nk6) {
        try {
            if (sMTitleOf == null) {
                Class<?> fc = Class.forName("aurabuyfix.FavLib");
                sMTitleOf = fc.getMethod("titleOf", Object.class);
                sMArtistOf = fc.getMethod("artistOf", Object.class);
            }
            Object r = sMTitleOf.invoke(null, new Object[]{nk6});
            return strVal(r).trim();
        } catch (Throwable t) {
            return strVal(fld(nk6, "n")).trim();
        }
    }

    public static String songArtist(Object nk6) {
        try {
            if (sMArtistOf == null) {
                Class<?> fc = Class.forName("aurabuyfix.FavLib");
                sMArtistOf = fc.getMethod("artistOf", Object.class);
            }
            Object r = sMArtistOf.invoke(null, new Object[]{nk6});
            return strVal(r).trim();
        } catch (Throwable t) { return ""; }
    }

    public static String songCover(Object nk6) {
        try {
            if (sMArtworkOf == null) {
                Class<?> fc = Class.forName("aurabuyfix.FavLib");
                sMArtworkOf = fc.getMethod("artworkOf", Object.class);
            }
            Object r = sMArtworkOf.invoke(null, new Object[]{nk6});
            String s = strVal(r).trim();
            if (!s.isEmpty()) return s;
        } catch (Throwable ignored) {}
        return strVal(fld(nk6, "i")).trim();
    }

    /** nk6 duration field g (long; seconds if small, ms if large). */
    public static long songDurMs(Object nk6) {
        Object v = fld(nk6, "g");
        long d = longVal(v, 0L);
        if (d > 0 && d < 10000L) return d * 1000L;
        return d;
    }

    // ---------------- v50 / nav ----------------

    public static Object getV50() {
        try {
            Object v = staticFld("aurabuyfix.LikePl", "sV50");
            if (v != null) return v;
        } catch (Throwable ignored) {}
        try {
            Object v = callStaticOn("aurabuyfix.PlayerMode", "vm", new Object[0], new Class[0]);
            if (v != null) return v;
        } catch (Throwable ignored) {}
        Object ctx = playlistLocateActiveCtx();
        if (ctx != null) {
            Object m = fld(ctx, "model");
            if (m != null) return m;
        }
        return null;
    }

    private static Object unwrapWeak(Object o) {
        if (o instanceof WeakReference) return ((WeakReference<?>) o).get();
        return o;
    }

    public static Object getNav() {
        try {
            Object n = unwrapWeak(staticFld("aurabuyfix.FavNav", "sNavRef"));
            if (n != null) return n;
        } catch (Throwable ignored) {}
        try {
            Object n = unwrapWeak(staticFld("aurabuyfix.LikePl", "sNavObj"));
            if (n != null) return n;
        } catch (Throwable ignored) {}
        return null;
    }

    public static String currentTopRoute() {
        try {
            Object pages = staticFld("aurabuyfix.PlaylistLocate", "sPages");
            if (pages instanceof List && !((List<?>) pages).isEmpty()) {
                Object last = ((List<?>) pages).get(((List<?>) pages).size() - 1);
                if (last instanceof String) return (String) last;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static boolean navigate(String route) {
        if (route == null || route.length() == 0) return false;
        Object nav = getNav();
        if (nav == null) return false;
        try {
            Method best = null;
            for (Method m : nav.getClass().getMethods()) {
                if (m.getName().equals("b") && m.getParameterTypes().length == 1) {
                    Class<?> pt = m.getParameterTypes()[0];
                    if (pt == Object.class || pt == String.class || pt.isAssignableFrom(route.getClass())) {
                        if (best == null || pt != Object.class) best = m;
                    }
                }
            }
            if (best == null) best = Class.forName("nc2").getMethod("b", Object.class);
            best.setAccessible(true);
            best.invoke(nav, new Object[]{route});
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Open cloud playlist via host native v50.l3 + session route b(). Must run on main thread. */
    public static boolean openCloudPlaylist(long id, String title, int count, String cover, String platform, String extraH) {
        if (Looper.myLooper() != Looper.getMainLooper()) return false;
        try {
            Object v50 = getV50();
            if (v50 == null) return false;
            Class<?> ww0Cls = Class.forName("ww0");
            Object ww0 = ww0Cls.getConstructor(long.class, String.class, int.class, String.class, int.class, long.class, String.class, String.class)
                    .newInstance(Long.valueOf(id), title != null ? title : "", Integer.valueOf(count),
                            cover != null ? cover : "", Integer.valueOf(0), Long.valueOf(0L),
                            platform != null ? platform : "qq", extraH != null ? extraH : "");

            Object h2 = fld(v50, "h2");
            Long before = null;
            try { Object b = callNoArg(h2, "h"); if (b instanceof Long) before = (Long) b; } catch (Throwable ignored) {}

            Method l3 = findMethod(v50.getClass(), "l3", 1);
            if (l3 == null) return false;
            l3.invoke(v50, new Object[]{ww0});

            Long after = null;
            try { Object a = callNoArg(h2, "h"); if (a instanceof Long) after = (Long) a; } catch (Throwable ignored) {}

            if (after != null) {
                String target = "collection:" + after;
                String cur = currentTopRoute();
                if (after.longValue() != (before != null ? before.longValue() : Long.MIN_VALUE) || !target.equals(cur)) {
                    return navigate(target);
                }
                return true;
            }
            return false;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Open album detail via prefilled xw0 + M3 (LikePlNativeOpener recipe), no auto-play. */
    public static boolean openAlbumPrefilled(long numericId, String title, String artist, String cover, String platform, List<Object> songs) {
        if (Looper.myLooper() != Looper.getMainLooper() || songs == null || songs.isEmpty()) return false;
        try {
            Object v50 = getV50();
            if (v50 == null) return false;

            Class<?> ww0Cls = Class.forName("ww0");
            Class<?> xw0Cls = Class.forName("xw0");
            Class<?> xi4Cls = Class.forName("xi4");

            Object ww0 = ww0Cls.getConstructor(long.class, String.class, int.class, String.class, int.class, long.class, String.class, String.class)
                    .newInstance(Long.valueOf(numericId), title != null ? title : "", Integer.valueOf(songs.size()),
                            cover != null ? cover : "", Integer.valueOf(0), Long.valueOf(0L),
                            platform != null ? platform : "qq", "");

            ConstructorHolder ch = new ConstructorHolder();
            ch.xw0 = xw0Cls.getConstructor(ww0Cls, String.class, String.class).newInstance(ww0, "", "");
            Object xw0 = ch.xw0;

            // xw0.q(List) sets backing list
            Method q = findMethod(xw0Cls, "q", 1);
            if (q != null) q.invoke(xw0, new Object[]{songs});

            setStateField(xw0, "j", songs);
            Method rM = findMethod(xw0Cls, "r", 1);
            if (rM != null) rM.invoke(xw0, new Object[]{Integer.valueOf(songs.size())});

            // m(false) turns off native J2 playlist fetch; also force state m/e false
            Method mM = findMethod(xw0Cls, "m", 1);
            if (mM != null) mM.invoke(xw0, new Object[]{Boolean.FALSE});
            setStateField(xw0, "m", Boolean.FALSE);
            setStateField(xw0, "e", Boolean.FALSE);

            String keyId = String.valueOf(numericId);
            String key = "album:" + keyId + ":" + (platform != null ? platform : "qq");
            Object xi4 = xi4Cls.getConstructor(String.class, String.class, String.class, List.class, String.class)
                    .newInstance(key, title != null ? title : "", artist != null ? artist : "", songs, cover != null ? cover : "");

            Object h2 = fld(v50, "h2");
            Long before = null;
            try { Object b = callNoArg(h2, "h"); if (b instanceof Long) before = (Long) b; } catch (Throwable ignored) {}

            Method m3 = v50.getClass().getMethod("M3", xi4Cls, xw0Cls);
            if (m3 == null) return false;
            m3.invoke(v50, new Object[]{xi4, xw0});

            Long after = null;
            try { Object a = callNoArg(h2, "h"); if (a instanceof Long) after = (Long) a; } catch (Throwable ignored) {}

            if (after != null) {
                String target = "collection:" + after;
                String cur = currentTopRoute();
                if (after.longValue() != (before != null ? before.longValue() : Long.MIN_VALUE) || !target.equals(cur)) {
                    return navigate(target);
                }
                return true;
            }
            return false;
        } catch (Throwable t) {
            return false;
        }
    }

    private static class ConstructorHolder { Object xw0; }

    private static void setStateField(Object target, String fieldName, Object value) {
        try {
            Object st = fld(target, fieldName);
            if (st != null) {
                for (Method m : st.getClass().getMethods()) {
                    if (m.getName().equals("setValue") && m.getParameterTypes().length == 1) {
                        m.invoke(st, new Object[]{value});
                        return;
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    public static boolean playSongsNow(List<Object> songs, int index) {
        if (songs == null || songs.isEmpty()) return false;
        if (Looper.myLooper() != Looper.getMainLooper()) return false;
        try {
            Object v50 = getV50();
            if (v50 == null) return false;
            // Exit private radio if active (idempotent)
            try {
                Method ex = prClass().getMethod("onExternalPlayStart", Object.class, Object.class);
                ex.invoke(null, new Object[]{v50, songs});
            } catch (Throwable ignored) {}
            Method c3 = findMethod(v50.getClass(), "C3", 3);
            if (c3 == null) return false;
            c3.invoke(v50, new Object[]{songs, Integer.valueOf(index), null});
            return true;
        } catch (Throwable t) {
            Throwable cause = t instanceof InvocationTargetException && t.getCause() != null ? t.getCause() : t;
            android.util.Log.w("MelodyABC", "playSongsNow failed: " + cause);
            return false;
        }
    }

    public static boolean expandPlayerPage(Activity act) {
        if (act == null || Looper.myLooper() != Looper.getMainLooper()) return false;
        try {
            Field fb = act.getClass().getField("B");
            Object ly = fb.get(act);
            if (ly == null) return false;
            Method h = ly.getClass().getMethod("h");
            Object hv = h.invoke(ly, new Object[0]);
            int hi = hv instanceof Number ? ((Number) hv).intValue() : 0;
            Method iM = ly.getClass().getMethod("i", int.class);
            iM.invoke(ly, new Object[]{Integer.valueOf(hi + 1)});
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    public static Object playlistLocateActiveCtx() {
        try {
            Class<?> pl = Class.forName("aurabuyfix.PlaylistLocate");
            Method m = pl.getDeclaredMethod("activeCtx");
            m.setAccessible(true);
            return m.invoke(null, new Object[0]);
        } catch (Throwable t) { return null; }
    }

    public static Object playlistLocateCall(String name, Object... args) {
        try {
            Class<?> pl = Class.forName("aurabuyfix.PlaylistLocate");
            for (Method m : pl.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == (args == null ? 0 : args.length)) {
                    m.setAccessible(true);
                    return m.invoke(null, args != null ? args : new Object[0]);
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static boolean isBootMaskVisible(Activity act) {
        try {
            if (act == null || act.getWindow() == null || act.getWindow().getDecorView() == null) return false;
            android.view.View root = act.getWindow().getDecorView();
            return containsBootMask(root);
        } catch (Throwable t) { return false; }
    }

    private static boolean containsBootMask(android.view.View v) {
        if (v == null) return false;
        try {
            if (v.getVisibility() == android.view.View.VISIBLE && v.getClass().getName().contains("BootMask")) {
                Object fin = fld(v, "finished");
                if (!Boolean.TRUE.equals(fin)) return true;
            }
            if (v instanceof android.view.ViewGroup) {
                android.view.ViewGroup g = (android.view.ViewGroup) v;
                for (int i = 0; i < g.getChildCount(); i++) {
                    if (containsBootMask(g.getChildAt(i))) return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    public static float uiScale() {
        try {
            Object r = callStaticOn("aurabuyfix.UiTextScale", "scaleCurrent", new Object[0], new Class[0]);
            if (r instanceof Float && (Float) r > 0.5f && (Float) r < 3f) return (Float) r;
        } catch (Throwable ignored) {}
        return 1f;
    }

    public static boolean isDarkTheme(Context ctx) {
        try {
            Object r = callStaticOn("aurabuyfix.DesignTokens", "isDark", new Object[]{ctx}, new Class<?>[]{Context.class});
            if (r instanceof Boolean) return (Boolean) r;
        } catch (Throwable ignored) {}
        try {
            // Host usually follows custom theme state; check Theme prefs from existing radio card preference
            Object t = callStaticOn("aurabuyfix.HubEnv", "isDark", new Object[0], new Class[0]);
            if (t instanceof Boolean) return (Boolean) t;
        } catch (Throwable ignored) {}
        if (ctx != null) {
            int mode = ctx.getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK;
            return mode == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        }
        return false;
    }

    public static String normalizeTitle(String s) {
        if (s == null) return "";
        String t = s.toLowerCase(java.util.Locale.ROOT);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < t.length(); i++) {
            char c = t.charAt(i);
            if (Character.isLetterOrDigit(c)) sb.append(c);
        }
        return sb.toString();
    }
}
