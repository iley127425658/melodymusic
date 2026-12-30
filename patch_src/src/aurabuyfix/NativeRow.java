package aurabuyfix;

import java.lang.reflect.Method;

/** Renders one native settings row through host h21.d inside CRef.group. */
public final class NativeRow {
    private static Method mH21D;
    private static Method mCF0;
    private static boolean inited = false;

    private NativeRow() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            Class<?> ubc = Class.forName("aurabuyfix.UpstreamHubClean");
            try {
                java.lang.reflect.Method ir = ubc.getDeclaredMethod("initRefl");
                ir.setAccessible(true);
                ir.invoke(null);
            } catch (Throwable ignored) {}
            java.lang.reflect.Field f = ubc.getDeclaredField("mH21D");
            f.setAccessible(true);
            Object fm = f.get(null);
            if (fm instanceof Method) mH21D = (Method) fm;
        } catch (Throwable ignored) {}
        if (mH21D == null) {
            try {
                for (Method m : Class.forName("h21").getDeclaredMethods()) {
                    Class<?>[] p = m.getParameterTypes();
                    if (m.getName().equals("d") && p.length == 8 && p[0] == String.class && p[1] == String.class
                            && p[2] == boolean.class && p[6] == int.class && p[7] == int.class) {
                        m.setAccessible(true);
                        mH21D = m;
                        break;
                    }
                }
            } catch (Throwable ignored) {}
        }
        try {
            mCF0 = Class.forName("aurabuyfix.CRef").getDeclaredMethod("f0", Class.forName("aurabuyfix.CRef$Cb0"));
            mCF0.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static void row(final Object composer, final int key, final String title, final String summary, final Runnable onClick) {
        if (composer == null) return;
        init();
        if (mH21D == null) return;
        try {
            CRef.group(composer, key, new CRef.Body() {
                @Override public void run() {
                    try {
                        Object lc2cb = mCF0 != null ? mCF0.invoke(null, new CRef.Cb0() {
                            @Override public Object run() {
                                try { if (onClick != null) onClick.run(); } catch (Throwable ignored) {}
                                try { return CRef.unit(); } catch (Throwable t) { return null; }
                            }
                        }) : null;
                        mH21D.invoke(null, title, summary, Boolean.TRUE, null, lc2cb, composer, Integer.valueOf(0), Integer.valueOf(12));
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }
}
