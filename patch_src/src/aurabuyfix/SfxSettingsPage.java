package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

/**
 * Injects native-look sound/ambience rows into the host Settings -> Sound Effects
 * (route audio_effects) LazyColumn, sharing the host Ldx1 settings store and native
 * Leo toggle callbacks (audio fade, loudness normalization, anti-clipping).
 */
public final class SfxSettingsPage {
    private SfxSettingsPage() {}

    private interface ItemBody { void run(Object composer); }

    private static Method mCls, mMutableState, mStGet, mStSet;
    private static Method mM0, mSn7I, mH21F, mH21D, mH21C;
    private static Constructor<?> cJ21;
    private static Class<?> clsCd2;

    private static Class<?> leoCls;
    private static Method leoMethodB;
    private static Field leoFieldJ;

    private static Field sFlowField = null;
    private static Method sFlowGetValue = null;
    private static final Map<String, Field> sAx1Fields = new HashMap<String, Field>();
    private static final Map<String, Object> sStates = new HashMap<String, Object>();
    private static final Map<String, Long> sLastToggleMs = new HashMap<String, Long>();
    private static Object sAmbTickState = null;

    private static synchronized void initRefl() throws Exception {
        if (cJ21 != null) return;
        Class<?> cref = Class.forName("aurabuyfix.CRef");
        mCls = cref.getDeclaredMethod("cls", String.class);
        mMutableState = cref.getDeclaredMethod("mutableState", Object.class);
        mStGet = cref.getDeclaredMethod("stGet", Object.class);
        mStSet = cref.getDeclaredMethod("stSet", Object.class, Object.class);
        mCls.setAccessible(true);
        mMutableState.setAccessible(true);
        mStGet.setAccessible(true);
        mStSet.setAccessible(true);

        clsCd2 = cls("cd2");
        Class<?> clsXc2 = cls("xc2");
        Class<?> j21Cls = cls("j21");
        cJ21 = j21Cls.getConstructor(int.class, boolean.class, clsXc2);
        cJ21.setAccessible(true);

        Class<?> rg3 = cls("rg3");
        Method[] rgms = rg3.getDeclaredMethods();
        for (int i = 0; i < rgms.length; i++) {
            Method m = rgms[i];
            Class<?>[] ps = m.getParameterTypes();
            if (m.getName().equals("m0") && Modifier.isStatic(m.getModifiers()) && ps.length == 4
                    && ps[0].getName().equals("rg3") && ps[3] == int.class) {
                mM0 = m;
                mM0.setAccessible(true);
                break;
            }
        }

        Class<?> sn7 = cls("sn7");
        Method[] s7ms = sn7.getDeclaredMethods();
        for (int i = 0; i < s7ms.length; i++) {
            Method m = s7ms[i];
            Class<?>[] ps = m.getParameterTypes();
            if (m.getName().equals("i") && Modifier.isStatic(m.getModifiers()) && ps.length == 3
                    && ps[0].getName().equals("j21") && ps[1].getName().equals("yd2") && ps[2] == int.class) {
                mSn7I = m;
                mSn7I.setAccessible(true);
                break;
            }
        }

        Class<?> h21 = cls("h21");
        Method[] hms = h21.getDeclaredMethods();
        for (int i = 0; i < hms.length; i++) {
            Method m = hms[i];
            Class<?>[] ps = m.getParameterTypes();
            if (!Modifier.isStatic(m.getModifiers()) || ps.length != 8) continue;
            if (ps[0] != String.class || ps[1] != String.class || ps[2] != boolean.class
                    || ps[6] != int.class || ps[7] != int.class) continue;
            if (m.getName().equals("f") && ps[3] == boolean.class && ps[4].getName().equals("nc2")) {
                mH21F = m;
                mH21F.setAccessible(true);
            } else if (m.getName().equals("d") && ps[3].getName().equals("bd2") && ps[4].getName().equals("lc2")) {
                mH21D = m;
                mH21D.setAccessible(true);
            }
        }
        for (int i = 0; i < hms.length; i++) {
            Method m = hms[i];
            Class<?>[] ps = m.getParameterTypes();
            if (m.getName().equals("c") && Modifier.isStatic(m.getModifiers()) && ps.length == 4
                    && ps[0] == String.class && ps[1].getName().equals("cd2") && ps[2].getName().equals("yd2") && ps[3] == int.class) {
                mH21C = m;
                mH21C.setAccessible(true);
                break;
            }
        }

        leoCls = cls("eo");
        leoMethodB = leoCls.getMethod("b", Object.class);
        leoFieldJ = leoCls.getField("j");
    }

    private static Class<?> cls(String name) throws Exception {
        return (Class<?>) mCls.invoke(null, name);
    }

    public static void appendItems(Object scope, final Object dx1Obj) {
        if (scope == null || dx1Obj == null) return;
        try {
            initRefl();
            if (mM0 == null || mSn7I == null || mH21F == null || mH21D == null || clsCd2 == null) return;

            Object itemJ21 = makeJ21(0x5a11001, new ItemBody() {
                public void run(Object composer) {
                    try {
                        renderCard(composer, dx1Obj);
                    } catch (Throwable t) {
                        logErr("sfx_item", t);
                    }
                }
            });
            mM0.invoke(null, scope, "melody_sfx_sound_ambient_card", itemJ21, Integer.valueOf(0));
        } catch (Throwable t) {
            logErr("append", t);
        }
    }

    private static void renderCard(final Object composer, final Object dx1Obj) throws Exception {
        final Object cardContent = makeJ21(0x5a11002, new ItemBody() {
            public void run(Object comp) {
                try {
                    renderRows(comp, dx1Obj);
                } catch (Throwable t) {
                    logErr("card_rows", t);
                }
            }
        });
        if (mH21C != null) {
            CRef.group(composer, 0x5a11003, new CRef.Body() {
                public void run() throws Throwable {
                    mH21C.invoke(null, "声音与氛围", cardContent, composer, Integer.valueOf(0));
                }
            });
        } else {
            CRef.group(composer, 0x5a11003, new CRef.Body() {
                public void run() throws Throwable {
                    mSn7I.invoke(null, cardContent, composer, Integer.valueOf(0));
                }
            });
        }
    }

    private static void renderRows(final Object composer, final Object dx1Obj) throws Exception {
        // 1. Ambient sound entry row (native click row h21.d), opens the warm native bottom panel.
        CRef.group(composer, 0x5a11010, new CRef.Body() {
            public void run() throws Throwable {
                if (sAmbTickState == null) {
                    sAmbTickState = mMutableState.invoke(null, Integer.valueOf(0));
                }
                Object tick = mStGet.invoke(null, sAmbTickState);
                String sub = AmbientSynth.isEnabled()
                        ? ("已开启 · 主音量 " + Math.round(AmbientSynth.masterVolume() * 100) + "%")
                        : "环境声与背景音";
                final Object fTickSt = sAmbTickState;
                Object lc2 = CRef.f0(new CRef.Cb0() {
                    public Object run() throws Throwable {
                        try {
                            AmbientSheet.showDialog(new Runnable() {
                                public void run() {
                                    try {
                                        Object cur = mStGet.invoke(null, fTickSt);
                                        int n = cur instanceof Integer ? ((Integer) cur).intValue() : 0;
                                        mStSet.invoke(null, fTickSt, Integer.valueOf(n + 1));
                                    } catch (Throwable ignored) {}
                                }
                            }, true);
                        } catch (Throwable ignored) {}
                        return CRef.unit();
                    }
                });
                mH21D.invoke(null, "伴听氛围声", sub, Boolean.TRUE, null, lc2, composer, Integer.valueOf(0), Integer.valueOf(12));
            }
        });

        // 2. Host-native sound toggles sharing Ldx1 state + Leo callbacks.
        renderToggle(composer, dx1Obj, "fade", "音频淡入淡出", "播放与暂停时平滑调整音量", "g", 11, 0x5a11011, false);
        renderToggle(composer, dx1Obj, "loud", "歌曲响度统一", "自动平衡不同歌曲的响度，避免切歌时音量忽大忽小", "i", 0, 0x5a11012, false);
        renderToggle(composer, dx1Obj, "clip", "防爆音削波保护", "平滑抑制高响度音轨的真峰值削波与爆音", "k", 1, 0x5a11013, false);
    }

    private static void renderToggle(Object composer, final Object dx1Obj, final String rowId,
                                     final String title, final String summary, final String ax1Field,
                                     final int leoTag, int groupKey, boolean defVal) throws Exception {
        final boolean initialVal = readAx1Bool(dx1Obj, ax1Field, defVal);
        Object st = getOrCreateState(rowId, initialVal);
        final Object fState = st;

        Long lastMsObj = sLastToggleMs.get(rowId);
        long sinceMs = lastMsObj == null ? Long.MAX_VALUE : (System.currentTimeMillis() - lastMsObj.longValue());
        if (sinceMs > 600L) {
            Object curObj = mStGet.invoke(null, fState);
            if (curObj instanceof Boolean && ((Boolean) curObj).booleanValue() != initialVal) {
                mStSet.invoke(null, fState, Boolean.valueOf(initialVal));
            }
        }
        final boolean checked = ((Boolean) mStGet.invoke(null, fState)).booleanValue();

        CRef.group(composer, groupKey, new CRef.Body() {
            public void run() throws Throwable {
                Object onChange = CRef.f1(new CRef.Cb1() {
                    public Object run(Object o) throws Throwable {
                        boolean nv = o instanceof Boolean ? ((Boolean) o).booleanValue() : false;
                        mStSet.invoke(null, fState, Boolean.valueOf(nv));
                        sLastToggleMs.put(rowId, System.currentTimeMillis());
                        try {
                            Object leo = leoCls.getConstructor(int.class).newInstance(Integer.valueOf(leoTag));
                            leoFieldJ.set(leo, dx1Obj);
                            leoMethodB.invoke(leo, Boolean.valueOf(nv));
                        } catch (Throwable t) {
                            mStSet.invoke(null, fState, Boolean.valueOf(!nv));
                            logErr("leo_" + rowId, t);
                        }
                        return CRef.unit();
                    }
                });
                mH21F.invoke(null, title, summary, Boolean.valueOf(checked), Boolean.TRUE, onChange,
                        composer, Integer.valueOf(0), Integer.valueOf(0));
            }
        });
    }

    private static Object getOrCreateState(String key, boolean initVal) throws Exception {
        synchronized (sStates) {
            Object st = sStates.get(key);
            if (st == null) {
                st = mMutableState.invoke(null, Boolean.valueOf(initVal));
                sStates.put(key, st);
            }
            return st;
        }
    }

    private static Object readAx1Value(Object dx1Obj) {
        try {
            if (sFlowObjUsable(dx1Obj)) {
                return sFlowGetValue.invoke(sFlowField.get(dx1Obj));
            }
            Field[] fs = dx1Obj.getClass().getDeclaredFields();
            for (int i = 0; i < fs.length; i++) {
                Field f = fs[i];
                if (f.getType().isPrimitive()) continue;
                f.setAccessible(true);
                Object fv = f.get(dx1Obj);
                if (fv == null || fv instanceof String || fv instanceof Boolean || fv instanceof Number) continue;
                Method[] ms = fv.getClass().getMethods();
                for (int j = 0; j < ms.length; j++) {
                    Method m = ms[j];
                    if (!m.getName().equals("getValue") || m.getParameterTypes().length != 0
                            || m.getReturnType() == void.class) continue;
                    Object val = m.invoke(fv);
                    if (val != null && "ax1".equals(val.getClass().getName())) {
                        sFlowField = f;
                        sFlowGetValue = m;
                        sFlowGetValue.setAccessible(true);
                        return val;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static boolean sFlowObjUsable(Object dx1Obj) {
        try {
            if (sFlowField == null || sFlowGetValue == null) return false;
            sFlowField.setAccessible(true);
            Object fv = sFlowField.get(dx1Obj);
            if (fv == null) return false;
            Object val = sFlowGetValue.invoke(fv);
            return val != null && "ax1".equals(val.getClass().getName());
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean readAx1Bool(Object dx1Obj, String fieldName, boolean defVal) {
        try {
            Object ax1 = readAx1Value(dx1Obj);
            if (ax1 == null) return defVal;
            Field bf = sAx1Fields.get(fieldName);
            if (bf == null) {
                bf = ax1.getClass().getDeclaredField(fieldName);
                bf.setAccessible(true);
                sAx1Fields.put(fieldName, bf);
            }
            return bf.getBoolean(ax1);
        } catch (Throwable t) {
            return defVal;
        }
    }

    private static Object makeJ21(int key, final ItemBody body) throws Exception {
        InvocationHandler h = new InvocationHandler() {
            public Object invoke(Object proxy, Method method, Object[] args) {
                String mn = method.getName();
                if ("d".equals(mn) && args != null && args.length == 3) {
                    Object composer = findComposer(args);
                    if (composer != null) {
                        body.run(composer);
                    }
                    return CRef.unit();
                }
                if ("equals".equals(mn)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                if ("hashCode".equals(mn)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("toString".equals(mn)) return "SfxSettingsPageLambda";
                return CRef.unit();
            }
        };
        Object proxy = Proxy.newProxyInstance(clsCd2.getClassLoader(), new Class<?>[]{clsCd2}, h);
        return cJ21.newInstance(Integer.valueOf(key), Boolean.TRUE, proxy);
    }

    private static Object findComposer(Object[] args) {
        if (args == null) return null;
        for (int i = 0; i < args.length; i++) {
            if (args[i] != null && "yd2".equals(args[i].getClass().getName())) return args[i];
        }
        return args.length > 1 ? args[1] : null;
    }

    private static void logErr(String tag, Throwable t) {
        try {
            Class<?> sg = Class.forName("aurabuyfix.StartupGuard");
            Method m = sg.getMethod("logHookError", String.class, Throwable.class);
            m.invoke(null, "sfx_" + tag, t);
        } catch (Throwable ignored) {}
    }
}
