package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Lock-free read, copy-on-write publish reflection handle cache for UniFav.
 * Zero string building and zero locking on cache hit.
 */
public final class UniFavPerf {
    private UniFavPerf() {}

    private static final int N = 128;
    private static final int MASK = N - 1;
    private static volatile Entry[] sArr = new Entry[N];
    private static final AtomicInteger sCounter = new AtomicInteger();

    private static final int K_FIELD_PUB = 1;
    private static final int K_FIELD_ANY = 2;
    private static final int K_METH = 3;

    private static final Class<?>[] NO_PARAMS = new Class<?>[0];
    private static final Class<?>[] BOOL_PARAM = new Class<?>[]{Boolean.TYPE};
    private static final ConcurrentHashMap<String, Class<?>> CLASSES = new ConcurrentHashMap<String, Class<?>>();

    private static final class Entry {
        final int kind;
        final Class<?> cls;
        final String name;
        final Class<?>[] params; // non-null only for K_METH
        final Object member;

        Entry(int kind, Class<?> cls, String name, Class<?>[] params, Object member) {
            this.kind = kind;
            this.cls = cls;
            this.name = name;
            this.params = params;
            this.member = member;
        }
    }

    private static Entry find(int kind, Class<?> cls, String name, Class<?>[] params) {
        Entry[] arr = sArr;
        int plen = params == null ? 0 : params.length;
        for (int i = 0; i < arr.length; i++) {
            Entry e = arr[i];
            if (e == null || e.kind != kind || e.cls != cls) continue;
            if (!(e.name == name || e.name.equals(name))) continue;
            if (kind == K_METH) {
                if (e.params.length != plen) continue;
                boolean ok = true;
                for (int j = 0; j < plen; j++) {
                    if (e.params[j] != params[j]) { ok = false; break; }
                }
                if (!ok) continue;
            }
            return e;
        }
        return null;
    }

    private static void put(Entry e) {
        synchronized (UniFavPerf.class) {
            Entry[] old = sArr;
            Entry[] next = new Entry[N];
            System.arraycopy(old, 0, next, 0, N);
            int idx = sCounter.getAndIncrement() & MASK;
            next[idx] = e;
            sArr = next;
        }
    }

    public static Object fieldGet(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        Entry e = find(K_FIELD_PUB, c, name, null);
        Field f;
        if (e != null) {
            f = (Field) e.member;
        } else {
            f = c.getField(name);
            put(new Entry(K_FIELD_PUB, c, name, null, f));
        }
        return f.get(o);
    }

    public static Object fieldAny(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        Entry e = find(K_FIELD_ANY, c, name, null);
        Field f;
        if (e != null) {
            f = (Field) e.member;
        } else {
            try {
                f = c.getField(name);
            } catch (NoSuchFieldException ex) {
                f = c.getDeclaredField(name);
                f.setAccessible(true);
            }
            put(new Entry(K_FIELD_ANY, c, name, null, f));
        }
        return f.get(o);
    }

    public static Object callNoArg(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        Entry e = find(K_METH, c, name, NO_PARAMS);
        Method m;
        if (e != null) {
            m = (Method) e.member;
        } else {
            m = c.getMethod(name, NO_PARAMS);
            try { m.setAccessible(true); } catch (Throwable ignored) {}
            put(new Entry(K_METH, c, name, NO_PARAMS, m));
        }
        return m.invoke(o, (Object[]) null);
    }

    public static void callBool(Object o, String name, boolean b) throws Exception {
        Class<?> c = o.getClass();
        Entry e = find(K_METH, c, name, BOOL_PARAM);
        Method m;
        if (e != null) {
            m = (Method) e.member;
        } else {
            m = c.getMethod(name, BOOL_PARAM);
            try { m.setAccessible(true); } catch (Throwable ignored) {}
            put(new Entry(K_METH, c, name, BOOL_PARAM, m));
        }
        m.invoke(o, new Object[]{Boolean.valueOf(b)});
    }

    /** Drop-in cached replacement for Class.getMethod(String, Class[]) inside UniFav. */
    public static Method getMethodCached(Class<?> c, String name, Class<?>[] params) throws Exception {
        Class<?>[] p = params == null ? NO_PARAMS : params;
        Entry e = find(K_METH, c, name, p);
        if (e != null) return (Method) e.member;
        Method m = c.getMethod(name, p);
        put(new Entry(K_METH, c, name, p.clone(), m));
        return m;
    }

    public static Class<?> classFor(String name) throws ClassNotFoundException {
        Class<?> c = CLASSES.get(name);
        if (c != null) return c;
        Class<?> nc = Class.forName(name, true, UniFavPerf.class.getClassLoader());
        Class<?> prev = CLASSES.putIfAbsent(name, nc);
        return prev != null ? prev : nc;
    }
}
