import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Permanently locks cloud search to "all" (three-platform aggregate: netease + qq + kugou)
 * and hides the "云端搜索源" setting row. Default package so Chain can extend lu6 directly.
 */
public final class SearchLock {
    private static final String[] SOURCES = new String[]{"netease", "qq", "kugou"};

    private static Class<?> sV50Cls, sC66Cls, sLlu6Cls, sVw0Cls, sY91Cls, sUl2Cls;
    private static Method mSearchI, mThrowOnFailure;
    private static Constructor<?> ctorVw0;
    private static Field fVw0List, fVw0Count, fVw0More;

    private static volatile Object sSuspendedObj;
    private static volatile boolean sReflReady = false;

    private SearchLock() {}

    public static String source() { return "all"; }
    public static String canonical(String s) { return "all"; }

    public static boolean hideRow() {
        return true;
    }

    public static boolean hideRow(String title) {
        return true;
    }

    private static synchronized void initRefl() throws Exception {
        if (sReflReady) return;
        sV50Cls = Class.forName("v50");
        sC66Cls = Class.forName("c66");
        sLlu6Cls = Class.forName("lu6");
        sVw0Cls = Class.forName("vw0");
        sY91Cls = Class.forName("y91");
        sUl2Cls = Class.forName("ul2");
        mSearchI = sV50Cls.getMethod("i", sV50Cls, String.class, sC66Cls, int.class, String.class, sLlu6Cls);
        mThrowOnFailure = sUl2Cls.getMethod("O0", Object.class);
        sSuspendedObj = sY91Cls.getField("i").get(null);
        ctorVw0 = sVw0Cls.getConstructor(List.class, int.class, boolean.class, Integer.class);
        fVw0List = sVw0Cls.getField("a");
        fVw0Count = sVw0Cls.getField("b");
        fVw0More = sVw0Cls.getField("c");
        sReflReady = true;
    }

    /**
     * Hooked at top of v50.i. When src is "all", runs all three platform searches sequentially
     * through real single-source v50.i paths and merges their results. Returns null for any
     * non-"all" src so inner single-source calls run the original v50.i body untouched.
     */
    public static Object intercept(Object model, String query, Object scope, int page, String src, Object cont) {
        if (!"all".equals(src)) return null;
        if (model == null || query == null || scope == null || cont == null) return null;
        try {
            initRefl();
            Chain ch = new Chain(model, query, scope, page, (m81) cont);
            return ch.o(Chain.START);
        } catch (Throwable t) {
            try { return ctorVw0.newInstance(new ArrayList<Object>(), 0, false, null); }
            catch (Throwable ignored) { return null; }
        }
    }

    public static final class Chain extends lu6 {
        static final Object START = new Object();
        private final Object model;
        private final String query;
        private final Object scope;
        private final int page;
        private final List<?>[] bucket = new List<?>[3];
        private final int[] totals = new int[3];
        private final boolean[] mores = new boolean[3];
        private int nextIdx = 0;
        private boolean awaitingResume = false;
        private boolean finished = false;

        Chain(Object model, String query, Object scope, int page, m81 outer) {
            super(1, outer);
            this.model = model;
            this.query = query;
            this.scope = scope;
            this.page = page;
        }

        @Override
        public Object o(Object result) {
            if (finished) return result;
            if (awaitingResume) {
                awaitingResume = false;
                recordResult(nextIdx - 1, result);
            }
            try {
                while (nextIdx < SOURCES.length) {
                    int slot = nextIdx++;
                    Object r;
                    try {
                        r = mSearchI.invoke(null, model, query, scope, page, SOURCES[slot], this);
                    } catch (Throwable invokeErr) {
                        recordResult(slot, new Object());
                        continue;
                    }
                    if (r == sSuspendedObj) {
                        awaitingResume = true;
                        return sSuspendedObj;
                    }
                    recordResult(slot, r);
                }
                finished = true;
                return buildMerged();
            } catch (Throwable t) {
                finished = true;
                return buildMergedQuietly();
            }
        }

        private void recordResult(int slot, Object r) {
            if (slot < 0 || slot >= 3) return;
            try {
                mThrowOnFailure.invoke(null, r);
                if (r != null && r.getClass() == sVw0Cls) {
                    List<?> l = (List<?>) fVw0List.get(r);
                    bucket[slot] = l != null ? l : new ArrayList<Object>();
                    totals[slot] = fVw0Count.getInt(r);
                    mores[slot] = fVw0More.getBoolean(r);
                    return;
                }
            } catch (Throwable ignored) {}
            bucket[slot] = null;
            totals[slot] = 0;
            mores[slot] = false;
        }

        private Object buildMerged() throws Exception {
            Method mBj4Key = Class.forName("bj4").getMethod("a");
            List<Object> merged = new ArrayList<Object>();
            Set<String> seen = new HashSet<String>();
            long total = 0;
            boolean hasMore = false;
            boolean anyOk = false;

            int maxLen = 0;
            for (int s = 0; s < 3; s++) {
                List<?> l = bucket[s];
                if (l != null) {
                    anyOk = true;
                    if (l.size() > maxLen) maxLen = l.size();
                    total += totals[s] > 0 ? totals[s] : l.size();
                    if (mores[s]) hasMore = true;
                }
            }
            // Round-robin interleave so top results mix all three platforms evenly.
            for (int i = 0; i < maxLen; i++) {
                for (int s = 0; s < 3; s++) {
                    List<?> l = bucket[s];
                    if (l == null || i >= l.size()) continue;
                    Object item = l.get(i);
                    if (item == null) continue;
                    String key = null;
                    try { key = (String) mBj4Key.invoke(item); } catch (Throwable ignored) {}
                    String dedup = key != null ? key : ("id:" + System.identityHashCode(item));
                    if (seen.add(dedup)) merged.add(item);
                }
            }
            if (!anyOk) throw new RuntimeException("all cloud sources failed");
            if (total > Integer.MAX_VALUE) total = Integer.MAX_VALUE;
            if (total < merged.size()) total = merged.size();
            return ctorVw0.newInstance(merged, (int) total, hasMore, null);
        }

        private Object buildMergedQuietly() {
            try { return buildMerged(); } catch (Throwable ignored) {}
            try { return ctorVw0.newInstance(new ArrayList<Object>(), 0, false, null); }
            catch (Throwable ignored) { return new Object(); }
        }
    }
}
