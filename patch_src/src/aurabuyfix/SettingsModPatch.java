package aurabuyfix;

import android.os.SystemClock;
import android.util.Log;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

public final class SettingsModPatch {
    private static final String TAG = "SettingsModPatch";
    private static volatile boolean sShizukuOnly = false;
    private static volatile Object sHomeNav = null;
    private static volatile Object sHomeSb6 = null;
    private static volatile boolean sHomeBool = false;
    private static volatile Object sSavedHomeNav = null;
    private static Method mSn7I;
    private static Method mN74A0;
    private static Method mJv6A;
    private static Constructor<?> cJ21;
    private static Class<?> clsJ21;
    private static Class<?> clsXc2;
    private static Class<?> clsLc2;
    private static boolean sCardReflTried = false;

    public static Method mH21C;
    public static Method mH21D;
    public static Method mH21F;
    public static Method mDm2E;
    public static Method mRg3M0;
    private static Method mNc2B;
    private static Class<?> clsYd2;
    private static Class<?> clsCd2;
    private static Class<?> clsNc2;
    private static boolean sReflReady = false;

    private static Object sAudioSt;
    private static Object sAudioStOwner = null;
    private static long sLastAudioToggleMs = 0L;
    private static final Map<String, Boolean> sBoolCache = new HashMap<String, Boolean>();

    public interface Cd2Runner {
        void run(Object composerObj);
    }

    private SettingsModPatch() {
    }

    public static void setShizukuOnly(boolean v) {
        sShizukuOnly = v;
    }

    public static boolean isShizukuOnly() {
        return sShizukuOnly;
    }

    public static synchronized void ensureHostRefl() {
        if (sReflReady) return;
        try {
            Class<?> h21 = Class.forName("h21");
            try { mH21C = h21.getMethod("c", String.class, Class.forName("cd2"), Class.forName("yd2"), int.class); } catch (Throwable t) { Log.w(TAG, "h21.c miss", t); }
            try { mH21D = h21.getMethod("d", String.class, String.class, boolean.class, Class.forName("bd2"), Class.forName("lc2"), Class.forName("yd2"), int.class, int.class); } catch (Throwable t) { Log.w(TAG, "h21.d miss", t); }
            try { mH21F = h21.getMethod("f", String.class, String.class, boolean.class, boolean.class, Class.forName("nc2"), Class.forName("yd2"), int.class, int.class); } catch (Throwable t) { Log.w(TAG, "h21.f miss", t); }
            try { mDm2E = Class.forName("dm2").getMethod("e", Class.forName("i35"), Class.forName("nc2"), Class.forName("yd2"), int.class); } catch (Throwable t) { Log.w(TAG, "dm2.e miss", t); }
            try {
                Class<?> rg3 = Class.forName("rg3");
                for (Method m : rg3.getDeclaredMethods()) {
                    if (m.getName().equals("m0") && m.getParameterTypes().length == 4) {
                        Class<?>[] p = m.getParameterTypes();
                        if (p[0].getName().equals("rg3") && p[2].getName().equals("cd2") && p[3] == int.class) {
                            m.setAccessible(true);
                            mRg3M0 = m;
                            break;
                        }
                    }
                }
            } catch (Throwable t) { Log.w(TAG, "rg3.m0 miss", t); }
            try { clsCd2 = Class.forName("cd2"); clsNc2 = Class.forName("nc2"); clsYd2 = Class.forName("yd2"); mNc2B = clsNc2.getMethod("b", Object.class); } catch (Throwable t) { Log.w(TAG, "nc2 miss", t); }
            sReflReady = true;
        } catch (Throwable t) {
            Log.w(TAG, "ensureHostRefl: " + t);
            sReflReady = true;
        }
    }

    public static void callRg3M0(Object scope, Object key, Object content, int flags) {
        ensureHostRefl();
        if (mRg3M0 == null) return;
        try {
            if (Modifier.isStatic(mRg3M0.getModifiers())) {
                mRg3M0.invoke(null, scope, key, content, Integer.valueOf(flags));
            } else {
                mRg3M0.invoke(scope, key, content, Integer.valueOf(flags));
            }
        } catch (Throwable t) {
            Log.w(TAG, "callRg3M0: " + t);
        }
    }

    public static Object makeCd2Proxy(final Cd2Runner runner) {
        ensureHostRefl();
        if (clsCd2 == null || runner == null) return null;
        return Proxy.newProxyInstance(clsCd2.getClassLoader(), new Class<?>[]{clsCd2}, new InvocationHandler() {
            @Override
            public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String mn = method.getName();
                if (mn.equals("hashCode")) return Integer.valueOf(System.identityHashCode(proxy));
                if (mn.equals("equals")) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                if (mn.equals("toString")) return "AuraCd2Lambda";
                if (mn.equals("d") || (args != null && args.length == 3)) {
                    Object comp = null;
                    if (args != null) {
                        for (Object a : args) {
                            if (a != null && clsYd2 != null && clsYd2.isInstance(a)) {
                                comp = a;
                                break;
                            }
                        }
                    }
                    runner.run(comp);
                    return CRef.unit();
                }
                return CRef.unit();
            }
        });
    }

    // rg3.m0 wrappers used by kv2 smali: non-Shizuku items only in original page; Shizuku item only in dedicated route
    public static void m0Kv2Other(Object scope, Object key, Object content, int flags) {
        if (!sShizukuOnly) callRg3M0(scope, key, content, flags);
    }

    public static void m0Shizuku(Object scope, Object key, Object content, int flags) {
        if (sShizukuOnly) callRg3M0(scope, key, content, flags);
    }

    // Drop an entire LazyColumn item (used for info-page "play & performance" card)
    public static void m0Skip(Object scope, Object key, Object content, int flags) {
        // Intentional no-op: item not generated, leaving zero empty group card.
    }

    // ---- Audio page merged switch: 曲风自动匹配 + 智能 EQ ----
    public static void renderMergedAudioSwitch(String title, String summary, boolean checked, boolean x, Object onChange, Object composer, int flags, int mask) {
        ensureHostRefl();
        if (mH21F == null || composer == null || onChange == null) return;
        Object dx1 = null;
        try {
            dx1 = onChange.getClass().getField("j").get(onChange);
        } catch (Throwable t) {
            // scan declared fields for dx1 instance below
        }
        if (dx1 == null) {
            try {
                Class<?> clsDx = Class.forName("dx1");
                for (java.lang.reflect.Field f : onChange.getClass().getDeclaredFields()) {
                    try {
                        if (f.getType().isAssignableFrom(clsDx) || clsDx.isAssignableFrom(f.getType())) {
                            f.setAccessible(true);
                            Object v = f.get(onChange);
                            if (clsDx.isInstance(v)) { dx1 = v; break; }
                        }
                    } catch (Throwable ignoredF) {}
                }
            } catch (Throwable t2) {
                Log.w(TAG, "dx1 scan field: " + t2);
            }
        }
        final Object fDx1 = dx1;
        final Object fOnChange = onChange;
        boolean autoEq = false;
        String preset = "";
        if (dx1 != null) {
            boolean[] st = readAudioEqState(dx1);
            autoEq = st[0];
            Object pObj = readPresetId(dx1);
            preset = pObj == null ? "" : String.valueOf(pObj);
        } else {
            autoEq = checked;
        }
        final boolean curAuto = autoEq;
        final String curPreset = preset;
        boolean mergedOn = autoEq || "smart".equals(preset);

        Object stObj = sAudioSt;
        if (stObj == null || sAudioStOwner != dx1) {
            try {
                stObj = CRef.mutableState(Boolean.valueOf(mergedOn));
                sAudioSt = stObj;
                sAudioStOwner = dx1;
            } catch (Throwable ignored) {
            }
        }
        boolean dispOn = mergedOn;
        if (stObj != null) {
            try {
                if (SystemClock.uptimeMillis() - sLastAudioToggleMs > 800L) {
                    if (!Boolean.valueOf(dispOn).equals(CRef.stGet(stObj))) {
                        CRef.stSet(stObj, Boolean.valueOf(dispOn));
                    }
                }
                dispOn = Boolean.TRUE.equals(CRef.stGet(stObj));
            } catch (Throwable ignored) {
            }
        }

        final Object fStObj = stObj;
        try {
            Object cb = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object arg) {
                    try {
                        boolean targetOn = (arg instanceof Boolean) ? ((Boolean) arg).booleanValue() : !curAuto;
                        if (fOnChange != null && curAuto != targetOn) {
                            mNc2B.invoke(fOnChange, Boolean.valueOf(targetOn));
                        }
                        if (fDx1 != null) {
                            Method g = fDx1.getClass().getMethod("g", String.class);
                            if (targetOn) {
                                g.invoke(fDx1, "smart");
                            } else if ("smart".equals(curPreset)) {
                                g.invoke(fDx1, "reference");
                            }
                        }
                        sLastAudioToggleMs = SystemClock.uptimeMillis();
                        if (fStObj != null) CRef.stSet(fStObj, Boolean.valueOf(targetOn));
                    } catch (Throwable t) {
                        Log.w(TAG, "merged switch cb: " + t);
                    }
                    return CRef.unit();
                }
            });
            String summaryText = (summary != null && summary.length() > 0 && summary.indexOf("智能") >= 0)
                    ? summary
                    : "根据曲风自动匹配音效，并联动智能调音（智能 EQ）";
            mH21F.invoke(null, "曲风自动匹配", summaryText, Boolean.valueOf(dispOn), Boolean.TRUE, cb, composer, Integer.valueOf(flags), Integer.valueOf(mask | 8));
        } catch (Throwable t) {
            Log.w(TAG, "renderMergedAudioSwitch: " + t);
        }
    }

    private static Object stateValueOf(Object st) {
        try {
            return CRef.stGet(st);
        } catch (Throwable ignored) {
        }
        try {
            Method m = st.getClass().getMethod("getValue");
            m.setAccessible(true);
            return m.invoke(st);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean[] readAudioEqState(Object dx1) {
        boolean[] res = new boolean[]{false, false};
        try {
            Object f = dx1.getClass().getField("f").get(dx1);
            Object st = f.getClass().getField("i").get(f);
            Object ax1 = stateValueOf(st);
            if (ax1 != null) {
                res[0] = ax1.getClass().getField("j").getBoolean(ax1);
                res[1] = true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "readAudioEqState: " + t);
        }
        return res;
    }

    private static Object readPresetId(Object dx1) {
        try {
            Object f = dx1.getClass().getField("f").get(dx1);
            Object st = f.getClass().getField("i").get(f);
            Object ax1 = stateValueOf(st);
            if (ax1 != null) {
                Object v = ax1.getClass().getField("a").get(ax1);
                if (v instanceof String) return v;
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    // Navigation through nc2.b(route) (String first, bd6 fallback)
    public static void navigate(Object navObj, String route) {
        ensureHostRefl();
        if (mNc2B == null || route == null) return;
        Object[] cands = new Object[4];
        cands[0] = navObj;
        cands[1] = sHomeNav;
        cands[2] = sSavedHomeNav;
        try {
            cands[3] = Class.forName("aurabuyfix.SettingsNav").getMethod("get").invoke(null, new Object[0]);
        } catch (Throwable ignored) {}
        for (int i = 0; i < cands.length; i++) {
            Object nav = cands[i];
            if (nav == null) continue;
            if (clsNc2 != null && !clsNc2.isInstance(nav)) continue;
            try {
                mNc2B.invoke(nav, new Object[]{route});
                sHomeNav = nav;
                return;
            } catch (Throwable t1) {
                try {
                    Object bd6 = Class.forName("bd6").getConstructor(String.class).newInstance(new Object[]{route});
                    mNc2B.invoke(nav, new Object[]{bd6});
                    sHomeNav = nav;
                    return;
                } catch (Throwable ignored) {
                }
            }
        }
        Log.w(TAG, "navigate failed for route: " + route);
    }

    public static void saveHomeTheme(Object sb6, boolean z) {
        if (sb6 != null) {
            sHomeSb6 = sb6;
            sHomeBool = z;
        }
    }

    public static void saveHomeNav(Object nav) {
        if (nav != null) {
            sSavedHomeNav = nav;
            sHomeNav = nav;
        }
    }

    public static Object getSavedNav() {
        Object n = sHomeNav != null ? sHomeNav : sSavedHomeNav;
        if (n != null) return n;
        try {
            return Class.forName("aurabuyfix.SettingsNav").getMethod("get").invoke(null, new Object[0]);
        } catch (Throwable t) {
            return null;
        }
    }

    // Native settings homepage card row: white t56 card via sn7.i + icon h21.d ("高级", summary=null, mask=6)
    public static void addHomeAdvancedItem(final Object scope, final Object navObj) {
        ensureCardRefl();
        if (scope == null) return;
        if (navObj != null && clsNc2 != null && clsNc2.isInstance(navObj)) saveHomeNav(navObj);
        try {
            final Object rowJ21 = makeJ21Obj(0x6b511021, new ItemBody() {
                @Override public void run(Object comp) {
                    if (comp == null) return;
                    final Object fComp = comp;
                    final Object iconJ21 = buildHomeIcon();
                    final Object lc2 = makeSafeLc2(new CRef.Cb0() {
                        @Override public Object run() {
                            navigate(getSavedNav(), "advanced_settings");
                            return CRef.unit();
                        }
                    });
                    CRef.group(fComp, 0x6b511022, new CRef.Body() {
                        @Override public void run() {
                            try {
                                if (mH21D != null) {
                                    mH21D.invoke(null, new Object[]{"高级", null, Boolean.FALSE, iconJ21, lc2, fComp,
                                            Integer.valueOf(0), Integer.valueOf(6)});
                                }
                            } catch (Throwable t) {
                                Log.w(TAG, "adv home row err: " + t);
                            }
                        }
                    });
                }
            });
            Object itemJ21;
            if (mSn7I != null) {
                itemJ21 = makeJ21Obj(0x6b511020, new ItemBody() {
                    @Override public void run(Object comp) {
                        if (comp == null) return;
                        final Object fComp = comp;
                        CRef.group(fComp, 0x6b511023, new CRef.Body() {
                            @Override public void run() {
                                try {
                                    mSn7I.invoke(null, new Object[]{rowJ21, fComp, Integer.valueOf(0)});
                                } catch (Throwable t) {
                                    Log.w(TAG, "sn7.i card err: " + t);
                                }
                            }
                        });
                    }
                });
            } else {
                itemJ21 = rowJ21;
            }
            callRg3M0(scope, "ab_home_advanced_entry_v2", itemJ21, 0);
        } catch (Throwable t) {
            Log.w(TAG, "addHomeAdvancedItem: " + t);
        }
    }

    private static Object buildHomeIcon() {
        ensureCardRefl();
        try {
            if (mN74A0 == null || mJv6A == null || sHomeSb6 == null) return null;
            Object gear = null;
            try { gear = Class.forName("ql2").getField("a").get(null); } catch (Throwable ignored) {}
            if (gear == null) {
                Class<?> ge7c = Class.forName("ge7");
                Class<?> iv6c = Class.forName("iv6");
                Object iv6 = iv6c.getField("i").get(null);
                gear = ge7c.getConstructor(String.class, iv6c, String.class, int.class, int.class)
                        .newInstance(new Object[]{"Settings", iv6, "bU/(@.Z.YFO^U1>K!Y#l!;!/G~R*W1K+!B5~{\'@?`hZbnr:~&/7)Y#E<ZsK+mD3!*~0!o0#P:%,L8Tjd\';&)&&(kH5G=HDP`H]\'/Q./\'+D]JUPlQ00<b]ug9{\'eJnU_ne]=(d<`:\'(F4T0Un:.f#*_tgp(<s;+9WUEy:pJ7R>&D2XTuRr~k\'B\'?dRgEjc&T@:.&#FJ_:Z-A?PP(%YE,+pRh!}P*\'{Ft,R!Q%(e(!FFq2PMJF>v4?fS;![E(hwa]9C%[b2~.Ip\'%~0!+a;6_cjD[,:oFJ?P)a76%~Y!si:qjroD.IXu~H&k6c|46{Rg38!5@U2!b!9I38-#D(vMJ@pb.z!!VZ^u::W,3v*>_G0:Y*,ZkF.1V~x;)7-pdg1!_!q0h7Pj#;f4lbuVrNQ^|4jX*jb-0c%-myk.d(%yPTzFT4EVA_PiW3#H7k+In[%&J8u0,8jr&~k!p9(<#6)ES&MC2:?(OMmi@55bZQY+v)vVaCr^h7{o1<<?0:y~c&e]:.Nx=%B56sz#8155WZ>m8i32zd8hP)N@cYuk;h52+vx:2!PS>k)/B#f-uykFr8Xx%PI.ksp%B!iygZTcLuM8Xux:NC,s(~I./t-+q9f%m8UJ|&zM0m\'P54#<D6D_2j88us}+wkRFS2KP<S-/6cVZPx#P*!_<_RH7pUo%:?Ghn+IMmi@5zrj#Y+<#wZ^ur~a%.LU^@5!V<S0=GKIWP[1%+71pXhn/>#E-~vYEz&LS^=BA9KYW/Z&F;-0v~=BHiJ}Q5bzQ-*2:ll7Mug8*vk*Fc(|<s>gIR4{W7wQE,~/&Y%q2\'v+l\'I,sl#-E}i@5/pGk?Mqg&!#-OhO%A!eyVZ.bY%j7{oqhCA7b\'Po9_RS2aP<(5MqgX**wiDC(YB?kd->#E-W`dt-8jr#", Integer.valueOf(0), Integer.valueOf(4088)});
            }
            Object xy2 = mJv6A.invoke(null, new Object[]{gear});
            long colJ = 0L;
            try {
                Object v = Class.forName("aurabuyfix.SettingsPalette").getMethod("iconColorJ", long.class)
                        .invoke(null, new Object[]{Long.valueOf(880001L)});
                if (v instanceof Long) colJ = ((Long) v).longValue();
            } catch (Throwable ignored) {}
            return mN74A0.invoke(null, new Object[]{sHomeSb6, Boolean.valueOf(sHomeBool), xy2, Long.valueOf(colJ)});
        } catch (Throwable t) {
            Log.w(TAG, "buildHomeIcon err: " + t);
            return null;
        }
    }

    public interface ItemBody { void run(Object composer); }
    public interface Nc2Body { void run(Object arg) throws Throwable; }

    public static void ensureCardReflPublic() { ensureCardRefl(); }

    private static synchronized void ensureCardRefl() {
        if (sCardReflTried) return;
        sCardReflTried = true;
        ensureHostRefl();
        try {
            clsJ21 = Class.forName("j21");
            clsXc2 = Class.forName("xc2");
            clsLc2 = Class.forName("lc2");
            clsNc2 = Class.forName("nc2");
            clsYd2 = Class.forName("yd2");
            cJ21 = clsJ21.getConstructor(int.class, boolean.class, clsXc2);
            cJ21.setAccessible(true);
            try {
                mSn7I = Class.forName("sn7").getMethod("i", clsJ21, clsYd2, int.class);
                mSn7I.setAccessible(true);
            } catch (Throwable t) { Log.w(TAG, "sn7.i miss: " + t); }
            try {
                Class<?> sb6c = Class.forName("sb6");
                Class<?> xy2c = Class.forName("xy2");
                mN74A0 = Class.forName("n74").getMethod("a0", sb6c, boolean.class, xy2c, long.class);
                mN74A0.setAccessible(true);
                mJv6A = Class.forName("jv6").getMethod("a", Class.forName("ge7"));
                mJv6A.setAccessible(true);
            } catch (Throwable t) { Log.w(TAG, "icon refl miss: " + t); }
        } catch (Throwable t) {
            Log.w(TAG, "ensureCardRefl: " + t);
        }
    }

    public static Object makeSafeNc2(final Nc2Body body) {
        ensureCardRefl();
        if (clsNc2 == null || body == null) return null;
        return Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsNc2}, new InvocationHandler() {
            @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String mn = method.getName();
                if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraSafeNc2";
                if ("b".equals(mn)) {
                    try {
                        body.run(args != null && args.length > 0 ? args[0] : null);
                    } catch (Throwable t) {
                        Log.w(TAG, "safeNc2 body err: " + t);
                    }
                    return CRef.unit();
                }
                return CRef.unit();
            }
        });
    }

    public static Object makeSafeLc2(final CRef.Cb0 cb) {
        ensureCardRefl();
        if (clsLc2 == null || cb == null) return null;
        return Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsLc2}, new InvocationHandler() {
            @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String mn = method.getName();
                if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraSafeLc2";
                if ("a".equals(mn)) {
                    try { cb.run(); } catch (Throwable t) { Log.w(TAG, "safeLc2 cb err: " + t); }
                    return CRef.unit();
                }
                return CRef.unit();
            }
        });
    }

    public static Object makeJ21Obj(final int key, final ItemBody body) {
        ensureCardRefl();
        if (cJ21 == null || body == null) return null;
        try {
            Object cd2Proxy = Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsCd2}, new InvocationHandler() {
                @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                    String mn = method.getName();
                    if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                    if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                    if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraJ21Lambda";
                    if ("d".equals(mn)) {
                        Object composer = null;
                        if (args != null) {
                            for (Object a : args) {
                                if (a != null && clsYd2 != null && clsYd2.isInstance(a)) { composer = a; break; }
                            }
                        }
                        if (composer == null && args != null && args.length > 1) composer = args[1];
                        try { body.run(composer); } catch (Throwable t) { Log.w(TAG, "j21 body err: " + t); }
                        return CRef.unit();
                    }
                    return CRef.unit();
                }
            });
            return cJ21.newInstance(new Object[]{Integer.valueOf(key), Boolean.TRUE, cd2Proxy});
        } catch (Throwable t) {
            Log.w(TAG, "makeJ21Obj err: " + t);
            return null;
        }
    }

    // Shared native h21 row helpers (CRef.group wrapped, safe nc2/lc2 proxies)
    public static void toggleRow(String title, String summary, boolean checked, CRef.Cb1 cb, Object composer) {
        toggleCustom(composer, (title != null ? title.hashCode() : 1) & 0x7fffffff, title, summary, checked, cb);
    }

    public static void toggleCustom(final Object composer, final int key, final String title, final String summary,
                                    final boolean checked, final CRef.Cb1 cb) {
        ensureCardRefl();
        if (mH21F == null || composer == null) return;
        try {
            CRef.group(composer, key, new CRef.Body() {
                @Override public void run() {
                    try {
                        Object nc2 = makeSafeNc2(new Nc2Body() {
                            @Override public void run(Object arg) throws Throwable {
                                cb.run(arg);
                            }
                        });
                        mH21F.invoke(null, new Object[]{title, summary, Boolean.valueOf(checked), Boolean.TRUE, nc2, composer,
                                Integer.valueOf(0), Integer.valueOf(0)});
                    } catch (Throwable t) {
                        Log.w(TAG, "toggleCustom err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "toggleCustom: " + t);
        }
    }

    public static void clickRow(final String title, final String summary, final CRef.Cb0 cb, final Object composer) {
        ensureCardRefl();
        if (mH21D == null || composer == null) return;
        int k = ((title != null ? title.hashCode() : 1) * 31 + (summary != null ? summary.hashCode() : 0)) & 0x7fffffff;
        try {
            CRef.group(composer, k, new CRef.Body() {
                @Override public void run() {
                    try {
                        Object lc2 = makeSafeLc2(cb);
                        mH21D.invoke(null, new Object[]{title, summary, Boolean.TRUE, null, lc2, composer,
                                Integer.valueOf(0), Integer.valueOf(12)});
                    } catch (Throwable t) {
                        Log.w(TAG, "clickRow inner err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "clickRow: " + t);
        }
    }

    public static void groupCard(final String title, final Object contentJ21, final Object composer) {
        ensureCardRefl();
        if (mH21C == null || composer == null || contentJ21 == null) return;
        int gk = (title != null ? title.hashCode() : 1) & 0x7fffffff;
        try {
            CRef.group(composer, gk, new CRef.Body() {
                @Override public void run() {
                    try {
                        mH21C.invoke(null, new Object[]{title, contentJ21, composer, Integer.valueOf(0)});
                    } catch (Throwable t) {
                        Log.w(TAG, "groupCard inner err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "groupCard: " + t);
        }
    }

    public static boolean readBoolPref(String key, boolean defVal) {
        try {
            Class<?> hub = Class.forName("aurabuyfix.HubEnv");
            Method m = findMethod(hub, "prefBool", 2);
            if (m != null) {
                Object v = m.invoke(null, key, Boolean.valueOf(defVal));
                if (v instanceof Boolean) return ((Boolean) v).booleanValue();
            }
        } catch (Throwable ignored) {
        }
        try {
            android.content.SharedPreferences sp = hubPrefs();
            if (sp != null) return sp.getBoolean(key, defVal);
        } catch (Throwable ignored) {
        }
        return defVal;
    }

    public static void writeBoolPref(String key, boolean val) {
        try {
            Class<?> hub = Class.forName("aurabuyfix.HubEnv");
            Method m = findMethod(hub, "putBool", 2);
            if (m != null) {
                m.invoke(null, key, Boolean.valueOf(val));
                return;
            }
        } catch (Throwable ignored) {
        }
        try {
            android.content.SharedPreferences sp = hubPrefs();
            if (sp != null) sp.edit().putBoolean(key, val).apply();
        } catch (Throwable t) {
            Log.w(TAG, "writeBoolPref: " + t);
        }
    }

    public static int readIntPref(String key, int defVal) {
        try {
            Class<?> hub = Class.forName("aurabuyfix.HubEnv");
            Method m = findMethod(hub, "prefInt", 2);
            if (m != null) {
                Object v = m.invoke(null, key, Integer.valueOf(defVal));
                if (v instanceof Number) return ((Number) v).intValue();
            }
        } catch (Throwable ignored) {
        }
        try {
            android.content.SharedPreferences sp = hubPrefs();
            if (sp != null) return sp.getInt(key, defVal);
        } catch (Throwable ignored) {
        }
        return defVal;
    }

    public static void writeIntPref(String key, int val) {
        try {
            Class<?> hub = Class.forName("aurabuyfix.HubEnv");
            Method m = findMethod(hub, "putInt", 2);
            if (m != null) {
                m.invoke(null, key, Integer.valueOf(val));
                return;
            }
        } catch (Throwable ignored) {
        }
        try {
            android.content.SharedPreferences sp = hubPrefs();
            if (sp != null) sp.edit().putInt(key, val).apply();
        } catch (Throwable t) {
            Log.w(TAG, "writeIntPref: " + t);
        }
    }

    private static Method findMethod(Class<?> cls, String name, int params) {
        try {
            for (Method m : cls.getMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == params) {
                    m.setAccessible(true);
                    return m;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static android.content.SharedPreferences hubPrefs() {
        try {
            Class<?> hub = Class.forName("aurabuyfix.HubEnv");
            Method mp = findMethod(hub, "prefs", 0);
            if (mp != null) return (android.content.SharedPreferences) mp.invoke(null);
        } catch (Throwable ignored) {
        }
        return null;
    }
}
