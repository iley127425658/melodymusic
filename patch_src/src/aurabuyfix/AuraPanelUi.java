package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Arrays;
import java.util.List;
import java.util.Set;

/**
 * Renders custom settings panels using the App's OWN native Compose settings composables:
 * - Section container: h21.c(String title, cd2 content, yd2 composer, int flags)
 * - Switch row:        h21.f(String title, String summary, boolean checked, boolean enabled, nc2 onChange, yd2 composer, int flags, int mask)
 * - Option row:        pf2.d(String title, List options, int index, kf4 mod, boolean p4, b70 local, boolean p6, Set, nc2 onSelect, yd2 composer, int flags, int mask)
 * Because it calls the exact same composables as native pages (rl / n24), fonts, dividers,
 * card containers, themed switches and option selectors match 100% and need no custom dialogs.
 * Every entry point catches Throwable internally and never lets exceptions escape into Compose runtime.
 */
public final class AuraPanelUi {
    private static Object sUnit = null;

    private static Method mH21c = null;
    private static Method mH21f = null;
    private static Method mPf2d = null;
    private static Method mComposerK = null;
    private static Object sB70Local = null;
    private static Constructor<?> ctorJ21 = null;
    private static boolean sReflTried = false;

    public interface SwitchCb {
        void onChange(boolean checked);
    }

    public interface ChoiceCb {
        void onChoice(int index);
    }

    public interface RowContent {
        void render(Object composer) throws Throwable;
    }

    private AuraPanelUi() {
    }

    private static synchronized void ensureRefl() throws Throwable {
        if (sReflTried) return;
        sReflTried = true;
        Class<?> clsYd2 = CRef.cls("yd2");
        Class<?> clsCd2 = CRef.cls("cd2");
        Class<?> clsNc2 = CRef.cls("nc2");
        Class<?> clsKf4 = CRef.cls("kf4");
        ctorJ21 = CRef.cls("j21").getConstructor(Integer.TYPE, Boolean.TYPE, CRef.cls("xc2"));

        mH21c = CRef.cls("h21").getMethod("c", String.class, clsCd2, clsYd2, Integer.TYPE);
        mH21c.setAccessible(true);

        mH21f = CRef.cls("h21").getMethod("f", String.class, String.class,
                Boolean.TYPE, Boolean.TYPE, clsNc2, clsYd2, Integer.TYPE, Integer.TYPE);
        mH21f.setAccessible(true);

        mPf2d = CRef.cls("pf2").getMethod("d", String.class, List.class, Integer.TYPE,
                clsKf4, Boolean.TYPE, CRef.cls("b70"), Boolean.TYPE, Set.class,
                clsNc2, clsYd2, Integer.TYPE, Integer.TYPE);
        mPf2d.setAccessible(true);

        mComposerK = clsYd2.getMethod("k", CRef.cls("so5"));
        mComposerK.setAccessible(true);
        sB70Local = CRef.cls("h21").getField("a").get(null);
    }

    private static Object safeUnit() {
        try {
            if (sUnit == null) sUnit = CRef.unit();
        } catch (Throwable ignored) {
        }
        return sUnit;
    }

    private static Object newJ21(int key, Object cd2Proxy) throws Throwable {
        ensureRefl();
        return ctorJ21.newInstance(Integer.valueOf(key), Boolean.TRUE, cd2Proxy);
    }

    private static Object cd2Proxy(final RowContent content) {
        return Proxy.newProxyInstance(
                CRef.class.getClassLoader(),
                new Class<?>[]{tryCls("cd2")},
                new InvocationHandler() {
                    @Override
                    public Object invoke(Object proxy, Method method, Object[] args) {
                        try {
                            String name = method.getName();
                            if ("equals".equals(name) && method.getParameterTypes().length == 1) {
                                return Boolean.valueOf(proxy == (args == null || args.length == 0 ? null : args[0]));
                            }
                            if ("hashCode".equals(name) && method.getParameterTypes().length == 0) {
                                return Integer.valueOf(System.identityHashCode(proxy));
                            }
                            if ("toString".equals(name) && method.getParameterTypes().length == 0) {
                                return "AuraPanelSectionContent";
                            }
                            if ("d".equals(name) && args != null && args.length == 3 && args[1] != null) {
                                content.render(args[1]);
                            }
                        } catch (Throwable t) {
                            StartupGuard.logHookError(t);
                        }
                        return safeUnit();
                    }
                });
    }

    private static Class<?> tryCls(String n) {
        try {
            return CRef.cls(n);
        } catch (Throwable t) {
            throw new RuntimeException(t);
        }
    }

    /**
     * Creates a LazyColumn item (j21) rendering one native settings group card (h21.c).
     */
    public static Object makeSectionItem(final int itemKey, final String title, final RowContent content) {
        try {
            ensureRefl();
            final int innerKey = itemKey ^ 0x13579bdf;
            final Object[] innerJ21Holder = new Object[1];
            final Object innerCd2 = cd2Proxy(new RowContent() {
                @Override
                public void render(Object composer) throws Throwable {
                    if (content != null) content.render(composer);
                }
            });

            Object outerProxy = Proxy.newProxyInstance(
                    CRef.class.getClassLoader(),
                    new Class<?>[]{tryCls("cd2")},
                    new InvocationHandler() {
                        @Override
                        public Object invoke(Object proxy, Method method, Object[] args) {
                            try {
                                String name = method.getName();
                                if ("equals".equals(name) && method.getParameterTypes().length == 1) {
                                    return Boolean.valueOf(proxy == (args == null || args.length == 0 ? null : args[0]));
                                }
                                if ("hashCode".equals(name) && method.getParameterTypes().length == 0) {
                                    return Integer.valueOf(System.identityHashCode(proxy));
                                }
                                if ("toString".equals(name) && method.getParameterTypes().length == 0) {
                                    return "AuraPanelOuterItem";
                                }
                                if ("d".equals(name) && args != null && args.length == 3 && args[1] != null) {
                                    Object composer = args[1];
                                    ensureRefl();
                                    mH21c.invoke(null, title, innerJ21Holder[0], composer, Integer.valueOf(0));
                                }
                            } catch (Throwable t) {
                                StartupGuard.logHookError(t);
                            }
                            return safeUnit();
                        }
                    });

            // Reuse one inner j21 instance so section content identity stays stable across recompositions
            innerJ21Holder[0] = newJ21(innerKey, innerCd2);
            return newJ21(itemKey, outerProxy);
        } catch (Throwable t) {
            StartupGuard.logHookError(t);
            return null;
        }
    }

    /**
     * Native switch row inside a section's RowContent.render(composer). Must run on composition thread.
     */
    public static void addSwitch(final Object composer, final int groupKey, final String title,
                                 final String summary, final boolean initial, final SwitchCb cb) {
        if (composer == null) return;
        try {
            ensureRefl();
            CRef.group(composer, groupKey, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    try {
                        final Object st = CRef.remember(composer, new CRef.Factory() {
                            @Override
                            public Object create() throws Throwable {
                                return CRef.mutableState(Boolean.valueOf(initial));
                            }
                        });
                        boolean checked = initial;
                        try {
                            Object v = CRef.stGet(st);
                            if (v instanceof Boolean) checked = ((Boolean) v).booleanValue();
                        } catch (Throwable ignored) {
                        }

                        Object onChange = CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object obj) throws Throwable {
                                try {
                                    boolean nv = obj instanceof Boolean && ((Boolean) obj).booleanValue();
                                    CRef.stSet(st, Boolean.valueOf(nv));
                                    if (cb != null) cb.onChange(nv);
                                } catch (Throwable t) {
                                    StartupGuard.logHookError(t);
                                }
                                return null;
                            }
                        });

                        mH21f.invoke(null, title, summary, Boolean.valueOf(checked), Boolean.TRUE,
                                onChange, composer, Integer.valueOf(0), Integer.valueOf(8));
                    } catch (Throwable t) {
                        StartupGuard.logHookError(t);
                    }
                }
            });
        } catch (Throwable t) {
            StartupGuard.logHookError(t);
        }
    }

    /**
     * Native option-selector row (same dropdown/selector as native settings pages). Must run on composition thread.
     */
    public static void addChoice(final Object composer, final int groupKey, final String title,
                                 final String[] options, final int initialIndex, final ChoiceCb cb) {
        if (composer == null || options == null || options.length == 0) return;
        try {
            ensureRefl();
            CRef.group(composer, groupKey, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    try {
                        final int clampedInit = Math.max(0, Math.min(options.length - 1, initialIndex));
                        final Object st = CRef.remember(composer, new CRef.Factory() {
                            @Override
                            public Object create() throws Throwable {
                                return CRef.mutableState(Integer.valueOf(clampedInit));
                            }
                        });
                        int idx = clampedInit;
                        try {
                            Object v = CRef.stGet(st);
                            if (v instanceof Number) idx = ((Number) v).intValue();
                        } catch (Throwable ignored) {
                        }
                        idx = Math.max(0, Math.min(options.length - 1, idx));
                        final List<String> optList = Arrays.asList(options);

                        Object onSelect = CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object obj) throws Throwable {
                                try {
                                    if (obj instanceof Number) {
                                        int ni = ((Number) obj).intValue();
                                        if (ni >= 0 && ni < options.length) {
                                            CRef.stSet(st, Integer.valueOf(ni));
                                            if (cb != null) cb.onChoice(ni);
                                        }
                                    }
                                } catch (Throwable t) {
                                    StartupGuard.logHookError(t);
                                }
                                return null;
                            }
                        });

                        Object b70 = null;
                        try {
                            if (mComposerK != null && sB70Local != null) {
                                b70 = mComposerK.invoke(composer, sB70Local);
                            }
                        } catch (Throwable ignored) {
                        }

                        mPf2d.invoke(null, title, optList, Integer.valueOf(idx), null,
                                Boolean.FALSE, b70, Boolean.FALSE, null,
                                onSelect, composer, Integer.valueOf(0), Integer.valueOf(0xd8));
                    } catch (Throwable t) {
                        StartupGuard.logHookError(t);
                    }
                }
            });
        } catch (Throwable t) {
            StartupGuard.logHookError(t);
        }
    }

    public static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }
}
