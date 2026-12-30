package aurabuyfix;

import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class AdvAboutSwap {
    private static final String TAG = "AdvAboutSwap";

    private AdvAboutSwap() {}

    /** Used inside tc6 where the original about icon object is already built: prefer advanced/home icon, fallback original. */
    public static Object advIconOr(Object fallbackIcon) {
        try {
            Method m = SettingsModPatch.class.getDeclaredMethod("buildHomeIcon");
            m.setAccessible(true);
            Object icon = m.invoke(null, new Object[0]);
            if (icon != null) return icon;
        } catch (Throwable t) {
            Log.w(TAG, "advIconOr err: " + t);
        }
        return fallbackIcon;
    }

    /** Click handler object (lc2) for in-place advanced row. */
    public static Object advClick(final Object nav) {
        try {
            CRef.Cb0 cb = new CRef.Cb0() {
                @Override public Object run() throws Throwable {
                    try { SettingsModPatch.navigate(nav, "advanced_settings"); } catch (Throwable t) { Log.w(TAG, "nav adv err", t); }
                    return CRef.unit();
                }
            };
            return SettingsModPatch.makeSafeLc2(cb);
        } catch (Throwable t) {
            Log.w(TAG, "advClick err: " + t);
            return null;
        }
    }

    /** Appends bottom standalone card item "关于" at the original advanced-entry position. */
    public static void addAboutHomeItem(final Object lazyScope, final Object nav) {
        try {
            if (lazyScope == null) return;
            try { SettingsModPatch.ensureCardReflPublic(); } catch (Throwable ignored) {}
            final Method mH21D = SettingsModPatch.mH21D;
            if (mH21D == null) { Log.w(TAG, "mH21D is null"); return; }

            final Object sb6 = getHomeSb6();
            final Object iconObj = buildAboutIcon(sb6);
            final Object clickLc2 = SettingsModPatch.makeSafeLc2(new CRef.Cb0() {
                @Override public Object run() throws Throwable {
                    try { SettingsModPatch.navigate(nav, "about"); } catch (Throwable t) { Log.w(TAG, "nav about err", t); }
                    return CRef.unit();
                }
            });

            final Object rowJ21 = SettingsModPatch.makeJ21Obj(0x6b612021, new SettingsModPatch.ItemBody() {
                @Override public void run(final Object comp) {
                    try {
                        CRef.group(comp, 0x6b612022, new CRef.Body() {
                            @Override public void run() throws Throwable {
                                mH21D.invoke(null, new Object[]{"关于", null, Boolean.FALSE, iconObj, clickLc2, comp, Integer.valueOf(0), Integer.valueOf(6)});
                            }
                        });
                    } catch (Throwable t) {
                        Log.w(TAG, "render about row err: " + t);
                    }
                }
            });

            Object finalItem = rowJ21;
            Field fm = SettingsModPatch.class.getDeclaredField("mSn7I");
            fm.setAccessible(true);
            final Method mSn7I = (Method) fm.get(null);
            if (mSn7I != null) {
                final Object rowRef = rowJ21;
                finalItem = SettingsModPatch.makeJ21Obj(0x6b612020, new SettingsModPatch.ItemBody() {
                    @Override public void run(final Object comp) {
                        try {
                            CRef.group(comp, 0x6b612023, new CRef.Body() {
                                @Override public void run() throws Throwable {
                                    mSn7I.invoke(null, new Object[]{rowRef, comp, Integer.valueOf(0)});
                                }
                            });
                        } catch (Throwable t) {
                            Log.w(TAG, "wrap about card err: " + t);
                        }
                    }
                });
            }
            SettingsModPatch.callRg3M0(lazyScope, "ab_home_about_entry", finalItem, 0);
        } catch (Throwable t) {
            Log.w(TAG, "addAboutHomeItem err", t);
        }
    }

    private static Object getHomeSb6() {
        try {
            Field f = SettingsModPatch.class.getDeclaredField("sHomeSb6");
            f.setAccessible(true);
            Object o = f.get(null);
            if (o != null) return o;
        } catch (Throwable ignored) {}
        return null;
    }

    private static Object buildAboutIcon(Object sb6) {
        try {
            Object ge7 = Class.forName("nm2").getMethod("V").invoke(null, new Object[0]);
            if (ge7 == null) throw new IllegalStateException("ge7 null");
            Class<?> xy2Cls = Class.forName("xy2");
            Object xy2 = Class.forName("jv6").getMethod("a", Class.forName("ge7")).invoke(null, ge7);
            Class<?> n74Cls = Class.forName("n74");
            Method target = null;
            for (Method m : n74Cls.getDeclaredMethods()) {
                if (!m.getName().equals("a0")) continue;
                Class<?>[] pt = m.getParameterTypes();
                if (pt.length == 4 && pt[1] == boolean.class && pt[2] == xy2Cls && pt[3] == long.class) { target = m; break; }
            }
            if (target != null && sb6 != null) {
                target.setAccessible(true);
                Object res = target.invoke(null, new Object[]{sb6, Boolean.TRUE, xy2, Long.valueOf(-0x73635400000000L)});
                if (res != null) return res;
            }
        } catch (Throwable t) {
            Log.w(TAG, "buildAboutIcon fallback: " + t);
        }
        return advIconOr(null);
    }
}
