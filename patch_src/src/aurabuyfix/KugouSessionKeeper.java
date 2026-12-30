package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Kugou session hardening:
 * 1) Unlatch vb3.l() permanent local-node failure latch (field e) with a 15s cooldown.
 * 2) Keep strict valid-cookie check & align persisted/in-memory dfid with cookie-bound dfid.
 * 3) Heal S4 / w3 login UI state and refresh profile via b4(true) after cold start or manual paste,
 *    strictly respecting explicit user logout (ex_kg in vault and sUntilKg window).
 */
public final class KugouSessionKeeper {
    private static final String VAULT_SP = "aura.login_vault";
    private static final long NODE_RETRY_COOLDOWN_MS = 15000L;
    private static final long LOOP_PERIOD_MS = 45000L;

    private static volatile long sLastNodeResetAt = 0L;
    private static volatile long sLastB4At = 0L;
    private static volatile long sLastLoopGuardMs = 0L;
    private static volatile boolean sLoopStarted = false;
    private static volatile boolean sNodeWarmed = false;
    private static volatile WeakAppRef sAppRef = new WeakAppRef(null);

    private static ExecutorService sExec;

    private static final class WeakAppRef {
        private final java.lang.ref.WeakReference<Object> ref;
        WeakAppRef(Object o) { ref = new java.lang.ref.WeakReference<Object>(o); }
        Object get() { return ref.get(); }
    }

    static {
        sExec = Executors.newSingleThreadExecutor(new ThreadFactory() {
            @Override public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "kg-session-keeper");
                t.setDaemon(true);
                return t;
            }
        });
    }

    private KugouSessionKeeper() {}

    private static Context appCtx(Object hint) {
        if (hint instanceof Context) return (Context) hint;
        Object ref = sAppRef.get();
        if (ref instanceof Context) return (Context) ref;
        try {
            Object app = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            if (app instanceof Context) return (Context) app;
        } catch (Throwable ignored) {}
        return null;
    }

    private static SharedPreferences vault(Context ctx) {
        return ctx.getSharedPreferences(VAULT_SP, Context.MODE_PRIVATE);
    }

    private static SharedPreferences cloud(Context ctx) {
        return ctx.getSharedPreferences("aura.cloud", Context.MODE_PRIVATE);
    }

    private static boolean isExplicitLogout(Context ctx) {
        try {
            if (ctx == null) return false;
            if (vault(ctx).getBoolean("ex_kg", false)) return true;
            if (LoginVault.allowClear("kugou")) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    private static Map<String, String> parseCookiePairs(String s) {
        Map<String, String> m = new HashMap<String, String>();
        if (s == null) return m;
        String[] parts = s.split(";");
        for (String p : parts) {
            if (p == null) continue;
            int eq = p.indexOf('=');
            if (eq <= 0) continue;
            String k = p.substring(0, eq).trim();
            String v = p.substring(eq + 1).trim();
            if (k.length() > 0 && !m.containsKey(k)) m.put(k, v);
        }
        return m;
    }

    private static boolean okToken(String t) {
        return t != null && t.trim().length() >= 4 && !"null".equalsIgnoreCase(t.trim()) && !"undefined".equalsIgnoreCase(t.trim());
    }

    private static boolean okUid(String u) {
        if (u == null) return false;
        String v = u.trim();
        return v.length() > 0 && !"0".equals(v) && !"-1".equals(v) && !"null".equalsIgnoreCase(v);
    }

    /** Strict check preventing fragment cookies (missing token/userid) from polluting the vault. */
    public static boolean hasRealKugouCookie(String s) {
        try {
            if (s == null) return false;
            String t = s.trim();
            if (t.length() < 16) return false;
            Map<String, String> kv = parseCookiePairs(t);
            if (okToken(kv.get("token")) && okUid(kv.get("userid"))) return true;
            String kg = kv.get("Kugoo");
            String kgid = kv.get("KugooID");
            if (kg != null && kg.trim().length() >= 8 && (okUid(kgid) || okUid(kv.get("userid")))) return true;
            return false;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static String cookieValue(String s, String key) {
        try { String v = parseCookiePairs(s).get(key); return v != null ? v.trim() : ""; } catch (Throwable ignored) { return ""; }
    }

    /** Hook called at entry of vb3.l() on worker threads. */
    public static void onServerStartCheck(final Object vb3Obj) {
        try {
            if (vb3Obj == null) return;
            Field ef = fieldByName(vb3Obj.getClass(), "e");
            if (ef == null || ef.getType() != boolean.class) return;
            ef.setAccessible(true);
            boolean failed = ef.getBoolean(vb3Obj);
            if (!failed) return;
            long now = System.currentTimeMillis();
            if (now - sLastNodeResetAt < NODE_RETRY_COOLDOWN_MS) return;
            sLastNodeResetAt = now;
            ef.setBoolean(vb3Obj, false);
        } catch (Throwable ignored) {}
    }

    public static void onAppCreate(final Object appObj) {
        try {
            if (appObj != null) sAppRef = new WeakAppRef(appObj);
            Context ctx = appCtx(appObj);
            if (ctx != null) {
                sExec.execute(new Runnable() {
                    @Override public void run() {
                        try { Thread.sleep(2200L); } catch (Throwable ignored) {}
                        guardTick(true);
                    }
                });
            }
            startLoopIfNeeded();
        } catch (Throwable ignored) {}
    }

    public static void onCookieChanged(final Object appObj) {
        try {
            if (appObj != null) sAppRef = new WeakAppRef(appObj);
            sExec.execute(new Runnable() {
                @Override public void run() {
                    try { Thread.sleep(350L); } catch (Throwable ignored) {}
                    Context ctx = appCtx(appObj);
                    if (ctx == null || isExplicitLogout(ctx)) return;
                    String cookie = cloud(ctx).getString("kugouCookie", "");
                    if (hasRealKugouCookie(cookie)) {
                        alignDfid(ctx, cloud(ctx), cookie);
                        ensureUiLoginState(true);
                    }
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void startLoopIfNeeded() {
        synchronized (KugouSessionKeeper.class) {
            if (sLoopStarted) return;
            sLoopStarted = true;
        }
        Thread t = new Thread(new Runnable() {
            @Override public void run() {
                while (true) {
                    try { Thread.sleep(LOOP_PERIOD_MS); } catch (Throwable ignored) {}
                    try { guardTick(false); } catch (Throwable ignored) {}
                }
            }
        }, "kg-session-loop");
        t.setDaemon(true);
        t.start();
    }

    private static void guardTick(boolean forceWarm) {
        Context ctx = appCtx(null);
        if (ctx == null || isExplicitLogout(ctx)) return;
        final SharedPreferences cp = cloud(ctx);
        String cookie = cp.getString("kugouCookie", "");
        if (!hasRealKugouCookie(cookie)) {
            // Fallback restore from vault snapshot if native prefs lost a valid cookie
            try {
                SharedPreferences v = vault(ctx);
                String saved = v.getString("kg_cookie", "");
                if (!v.getBoolean("ex_kg", false) && hasRealKugouCookie(saved)) {
                    SharedPreferences.Editor ed = cp.edit().putString("kugouCookie", saved);
                    String df = saved.contains("dfid=") ? cookieValue(saved, "dfid") : v.getString("kg_dfid", "");
                    if (df != null && df.length() > 0) ed.putString("kugouDfid", df);
                    ed.apply();
                    setAppCookieField(ctx, saved);
                    cookie = saved;
                } else {
                    return;
                }
            } catch (Throwable ignored) {
                return;
            }
        }
        setAppCookieField(ctx, cookie);
        long now = System.currentTimeMillis();
        if (now - sLastLoopGuardMs < 5000L && !forceWarm) return;
        sLastLoopGuardMs = now;
        if (forceWarm || now % 2L == 0L) alignDfid(ctx, cp, cookie);

        if (!sNodeWarmed) {
            sNodeWarmed = true;
            try {
                Object kg = getKgApi(ctx);
                if (kg != null) {
                    Method lm = kg.getClass().getMethod("l");
                    lm.invoke(kg); // warm local node service once per process
                }
            } catch (Throwable ignored) {}
        }
        ensureUiLoginState(false);
    }

    private static void setAppCookieField(Object app, String cookie) {
        try {
            if (cookie == null || cookie.length() == 0) return;
            Field lf = app.getClass().getField("L");
            if (lf.getType() == String.class) {
                Object cur = lf.get(app);
                if (!(cur instanceof String) || ((String) cur).trim().length() == 0) lf.set(app, cookie);
            }
        } catch (Throwable ignored) {}
    }

    private static void alignDfid(Context ctx, SharedPreferences cp, String cookie) {
        try {
            String cDfid = cookieValue(cookie, "dfid");
            String savedDfid = cp.getString("kugouDfid", "");
            Object kg = getKgApi(ctx);
            Field fField = kg != null ? fieldByName(kg.getClass(), "f") : null;
            String memDfid = "";
            if (fField != null && fField.getType() == String.class) {
                fField.setAccessible(true);
                Object mv = fField.get(kg);
                if (mv instanceof String) memDfid = (String) mv;
            }
            String target = (cDfid != null && cDfid.length() > 0) ? cDfid
                    : ((savedDfid != null && savedDfid.length() > 0) ? savedDfid : memDfid);
            if (target != null && target.length() > 0) {
                if (!target.equals(savedDfid)) {
                    cp.edit().putString("kugouDfid", target).apply();
                }
                if (fField != null && fField.getType() == String.class && !target.equals(memDfid)) {
                    fField.setAccessible(true);
                    fField.set(kg, target);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static Object getKgApi(Context ctx) {
        try {
            Object app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            try {
                Method m = app.getClass().getMethod("n");
                Object r = m.invoke(app);
                if (r != null) return r;
            } catch (Throwable ignored) {}
            for (Field f : app.getClass().getFields()) {
                if ("vb3".equals(f.getType().getSimpleName()) && f.getType().getName().equals("vb3")) return f.get(app);
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static Field fieldByName(Class<?> cls, String name) {
        try { return cls.getField(name); } catch (Throwable ignored) {}
        try { return cls.getDeclaredField(name); } catch (Throwable ignored) {}
        return null;
    }

    private static void ensureUiLoginState(final boolean forceRefresh) {
        final Context ctx = appCtx(null);
        if (ctx == null) return;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override public void run() {
                try {
                    if (isExplicitLogout(ctx)) return;
                    String cookie = cloud(ctx).getString("kugouCookie", "");
                    if (!hasRealKugouCookie(cookie)) return;
                    Object model = modelInstance();
                    if (model == null) return;

                    // 1) S4 boolean login StateFlow -> true
                    try {
                        Field sf = model.getClass().getField("S4");
                        Object flow = sf.get(model);
                        setFlowValue(flow, Boolean.TRUE);
                    } catch (Throwable ignored) {}

                    // 2) w3 profile StateFlow seed when null
                    boolean w3WasNull = true;
                    try {
                        Field wf = model.getClass().getField("w3");
                        Object flow = wf.get(model);
                        Object cur = getFlowValue(flow);
                        w3WasNull = (cur == null);
                        if (cur == null) {
                            Map<String, String> kv = parseCookiePairs(cookie);
                            long uid = 0L;
                            String us = kv.get("userid");
                            if (us != null) { try { uid = Long.parseLong(us.trim()); } catch (Throwable ignored) {} }
                            if (uid <= 0L) {
                                String ks = kv.get("KugooID");
                                if (ks != null) { try { uid = Long.parseLong(ks.trim()); } catch (Throwable ignored) {} }
                            }
                            SharedPreferences cp = cloud(ctx);
                            String nick = cp.getString("kugouNickname", "");
                            if (nick == null || nick.length() == 0) nick = "酷狗用户";
                            String av = cp.getString("kugouAvatar", "");
                            if (av == null) av = "";
                            Class<?> cMq = Class.forName("mq0");
                            Object mq = cMq.getConstructor(long.class, String.class, String.class).newInstance(Long.valueOf(uid), nick, av);
                            setFlowValue(flow, mq);
                        }
                    } catch (Throwable ignored) {}

                    // 3) Throttled b4(true) profile refresh
                    long now = System.currentTimeMillis();
                    long minGap = forceRefresh ? 20000L : 90000L;
                    if ((forceRefresh || w3WasNull || now - sLastB4At >= 180000L) && now - sLastB4At >= minGap) {
                        sLastB4At = now;
                        try {
                            Method m = model.getClass().getMethod("b4", boolean.class);
                            m.invoke(model, Boolean.TRUE);
                        } catch (Throwable ignored) {}
                    }
                } catch (Throwable ignored) {}
            }
        });
    }

    private static Object modelInstance() {
        try {
            Class<?> pm = Class.forName("aurabuyfix.PlayerMode");
            Method m = pm.getMethod("vm");
            return m.invoke(null);
        } catch (Throwable ignored) {}
        return null;
    }

    private static void setFlowValue(Object flow, Object val) throws Exception {
        if (flow == null) return;
        Method m = flow.getClass().getMethod("setValue", Object.class);
        m.setAccessible(true);
        m.invoke(flow, val);
    }

    private static Object getFlowValue(Object flow) {
        try {
            if (flow == null) return null;
            Method m = flow.getClass().getMethod("getValue");
            m.setAccessible(true);
            return m.invoke(flow);
        } catch (Throwable ignored) { return null; }
    }
}
