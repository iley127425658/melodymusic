import aurabuyfix.SearchFx;
import android.os.Handler;
import android.os.Looper;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Search data-layer lock & aggregator:
 *  - Forces cloud three-platform aggregate (netease + qq + kugou) concurrently for normal search.
 *  - Lyric-only mode searches netease cloudsearch(type=1006) + QQ lyric(type=7) concurrently with z=true,
 *    bypassing the global searchLyrics=false gate. Kugou is not queried in lyric mode.
 *  - Waits for all sources (up to 12s timeout) then merges & resumes the suspended native coroutine once.
 *  - Single-source failure/timeout is skipped silently; if all fail, empty vw0 is delivered.
 */
public final class SearchLock {
    private static final long AGG_TIMEOUT_MS = 12000L;
    private static final ThreadLocal<Boolean> IN_WORKER = new ThreadLocal<Boolean>();

    private static Class<?> sV50Cls, sC66Cls, sLlu6Cls, sVw0Cls, sY91Cls, sUl2Cls, sM81Cls;
    private static Method mSearchI, mThrowOnFailure, mM81G;
    private static Constructor<?> ctorVw0;
    private static Field fVw0List, fVw0Count, fVw0More;
    private static Field fBj4Song, fBj4Title, fBj4Artist, fSongTitle, fSongArtist;

    // Lyric-specific reflection
    private static Method mHq4A0, mLe0U0, mQApiN3, mAuraD;
    private static Constructor<?> ctorS30;
    private static Field fV50B;
    private static Object cC66Lyrics, oVi1K;

    private static volatile Object sSuspendedObj;
    private static volatile boolean sReflReady = false;
    private static volatile Handler sMainHandler = null;
    private static ExecutorService sPool = null;

    private SearchLock() {}

    public static String source() { return "all"; }
    public static String canonical(String s) { return "all"; }
    public static boolean hideRow() { return true; }
    public static boolean hideRow(String title) { return true; }

    private static synchronized Handler mainHandler() {
        if (sMainHandler == null) {
            sMainHandler = new Handler(Looper.getMainLooper());
        }
        return sMainHandler;
    }

    private static synchronized ExecutorService pool() {
        if (sPool == null) {
            sPool = Executors.newCachedThreadPool(new ThreadFactory() {
                @Override
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "mm-search-agg");
                    t.setDaemon(true);
                    return t;
                }
            });
        }
        return sPool;
    }

    private static synchronized void initRefl() throws Exception {
        if (sReflReady) return;
        sV50Cls = Class.forName("v50");
        sC66Cls = Class.forName("c66");
        sLlu6Cls = Class.forName("lu6");
        sVw0Cls = Class.forName("vw0");
        sY91Cls = Class.forName("y91");
        sUl2Cls = Class.forName("ul2");
        sM81Cls = Class.forName("m81");
        mSearchI = sV50Cls.getMethod("i", sV50Cls, String.class, sC66Cls, int.class, String.class, sLlu6Cls);
        mThrowOnFailure = sUl2Cls.getMethod("O0", Object.class);
        mM81G = sM81Cls.getMethod("g", Object.class);
        sSuspendedObj = sY91Cls.getField("i").get(null);
        ctorVw0 = sVw0Cls.getConstructor(List.class, int.class, boolean.class, Integer.class);
        fVw0List = sVw0Cls.getField("a");
        fVw0Count = sVw0Cls.getField("b");
        fVw0More = sVw0Cls.getField("c");
        try {
            Class<?> bj4c = Class.forName("bj4");
            fBj4Song = bj4c.getField("f");
            fBj4Title = bj4c.getField("c");
            fBj4Artist = bj4c.getField("d");
            Class<?> nk6c = Class.forName("nk6");
            fSongTitle = nk6c.getField("b");
            fSongArtist = nk6c.getField("c");
        } catch (Throwable ignored) {}

        // Lyric interfaces (resolved up-front so worker calls do not stall on lookup).
        try {
            Class<?> hq4Cls = Class.forName("hq4");
            Class<?> n81Cls = Class.forName("n81");
            mHq4A0 = hq4Cls.getMethod("a0", String.class, sC66Cls, int.class, boolean.class, n81Cls);
        } catch (Throwable ignored) {}
        cC66Lyrics = sC66Cls.getField("n").get(null);
        try {
            ctorS30 = Class.forName("s30").getConstructor(
                    sC66Cls, Class.forName("sq5"), String.class, int.class, boolean.class, sM81Cls);
        } catch (Throwable ignored) {}
        try {
            Class<?> le0Cls = Class.forName("le0");
            for (Method m : le0Cls.getMethods()) {
                if ("u0".equals(m.getName()) && Modifier.isStatic(m.getModifiers()) && m.getParameterTypes().length == 3) {
                    mLe0U0 = m;
                    break;
                }
            }
        } catch (Throwable ignored) {}
        oVi1K = Class.forName("vi1").getField("k").get(null);
        try {
            mQApiN3 = sV50Cls.getMethod("N3");
        } catch (Throwable ignored) {
            mQApiN3 = null;
        }
        try {
            fV50B = sV50Cls.getField("b");
        } catch (Throwable t) {
            fV50B = null;
        }
        sReflReady = true;
    }

    public static Object intercept(Object model, String query, Object scope, int page, String src, Object cont) {
        if (Boolean.TRUE.equals(IN_WORKER.get())) {
            return null;
        }
        if (model == null || query == null || cont == null || query.trim().length() == 0) {
            return null;
        }
        final Aggregator agg;
        try {
            initRefl();
            final boolean lyric = SearchFx.isLyricMode();
            SearchFx.onSearchDispatched(model, query, lyric, page <= 0);
            agg = new Aggregator(model, query, scope, page, lyric, cont, sSuspendedObj);
        } catch (Throwable t) {
            // Interception setup itself failed -> let native body handle this search untouched.
            return null;
        }
        try {
            agg.start();
        } catch (Throwable t) {
            agg.finishWithEmpty();
        }
        return sSuspendedObj;
    }

    private static Object getAuraApp(Object model) throws Exception {
        if (fV50B != null) {
            Object v = fV50B.get(model);
            if (v != null) return v;
        }
        for (Field f : model.getClass().getFields()) {
            if (f.getType().getName().contains("AuraApplication")) {
                Object v = f.get(model);
                if (v != null) return v;
            }
        }
        throw new RuntimeException("AuraApplication not found on v50");
    }

    private static Object runNeteaseLyric(Object model, String query, int page, Object cont) throws Exception {
        Object app = getAuraApp(model);
        Object hq4 = mAuraD != null ? mAuraD.invoke(app) : app.getClass().getMethod("d").invoke(app);
        if (mHq4A0 != null) {
            return mHq4A0.invoke(hq4, new Object[]{query, cC66Lyrics, Integer.valueOf(page), Boolean.TRUE, cont});
        }
        // Fallback: match a0 by name and 5 params.
        for (Method m : hq4.getClass().getMethods()) {
            if ("a0".equals(m.getName()) && m.getParameterTypes().length == 5) {
                return m.invoke(hq4, new Object[]{query, cC66Lyrics, Integer.valueOf(page), Boolean.TRUE, cont});
            }
        }
        return null;
    }

    private static Object runQqLyric(Object model, String query, int page, Object cont) throws Exception {
        if (mQApiN3 == null || ctorS30 == null || mLe0U0 == null) return null;
        Object qapi = mQApiN3.invoke(model);
        Object s30Obj = ctorS30.newInstance(new Object[]{cC66Lyrics, qapi, query, Integer.valueOf(page), Boolean.TRUE, null});
        Method u0m = mLe0U0;
        Class<?>[] pt = u0m.getParameterTypes();
        if (pt.length != 3 || (pt[1] != null && !pt[1].isInstance(s30Obj))) {
            u0m = null;
            for (Method m : Class.forName("le0").getMethods()) {
                Class<?>[] p = m.getParameterTypes();
                if ("u0".equals(m.getName()) && Modifier.isStatic(m.getModifiers()) && p.length == 3
                        && p[1].isInstance(s30Obj)) {
                    u0m = m;
                    break;
                }
            }
        }
        if (u0m == null) return null;
        return u0m.invoke(null, new Object[]{oVi1K, s30Obj, cont});
    }

    private static final class Worker extends lu6 {
        final Aggregator parent;
        final int slot;
        final String src;
        final AtomicBoolean done = new AtomicBoolean(false);

        Worker(Aggregator parent, int slot, String src, m81 outer) {
            super(1, outer);
            this.parent = parent;
            this.slot = slot;
            this.src = src;
        }

        void runSearch() {
            IN_WORKER.set(Boolean.TRUE);
            try {
                Object r;
                if (parent.lyric) {
                    if ("netease".equals(src)) {
                        r = runNeteaseLyric(parent.model, parent.query, parent.page, this);
                    } else if ("qq".equals(src)) {
                        r = runQqLyric(parent.model, parent.query, parent.page, this);
                    } else {
                        r = null;
                    }
                } else {
                    r = mSearchI.invoke(null, parent.model, parent.query, parent.scope, parent.page, src, this);
                }
                if (r != sSuspendedObj) {
                    complete(r);
                }
            } catch (Throwable t) {
                complete(null);
            } finally {
                IN_WORKER.remove();
            }
        }

        public Object o(Object result) {
            try {
                complete(result);
            } catch (Throwable ignored) {}
            // Always return COROUTINE_SUSPENDED so c90.g never touches our parent chain.
            return parent.suspended;
        }

        void complete(Object r) {
            if (!done.compareAndSet(false, true)) return;
            try {
                parent.recordResult(slot, src, r);
            } catch (Throwable ignored) {}
            if (parent.remaining.decrementAndGet() <= 0) {
                parent.tryFinish();
            }
        }
    }

    private static final class Aggregator {
        final Object model;
        final String query;
        final Object scope;
        final int page;
        final boolean lyric;
        final Object outerCont;
        final Object suspended;
        final String[] srcNames;
        final List<?>[] buckets;
        final int[] totals;
        final boolean[] mores;
        final AtomicInteger remaining;
        final AtomicBoolean finished = new AtomicBoolean(false);
        final List<Worker> workers = new ArrayList<Worker>();
        final Object lock = new Object();
        final Runnable timeoutTask;

        Aggregator(Object model, String query, Object scope, int page, boolean lyric, Object outerCont, Object suspended) {
            this.model = model;
            this.query = query;
            this.scope = scope;
            this.page = page;
            this.lyric = lyric;
            this.outerCont = outerCont;
            this.suspended = suspended;
            if (lyric) {
                this.srcNames = new String[]{"qq", "netease"};
            } else {
                this.srcNames = new String[]{"qq", "netease", "kugou"};
            }
            this.buckets = new List<?>[srcNames.length];
            this.totals = new int[srcNames.length];
            this.mores = new boolean[srcNames.length];
            this.remaining = new AtomicInteger(srcNames.length);
            this.timeoutTask = new Runnable() {
                @Override
                public void run() {
                    synchronized (lock) {
                        for (int i = 0; i < workers.size(); i++) {
                            workers.get(i).complete(null);
                        }
                    }
                }
            };
        }

        void start() {
            final m81 outerM81 = (m81) outerCont;
            for (int i = 0; i < srcNames.length; i++) {
                Worker w = new Worker(this, i, srcNames[i], outerM81);
                workers.add(w);
            }
            final Handler h = mainHandler();
            h.postDelayed(timeoutTask, AGG_TIMEOUT_MS);
            for (int i = 0; i < workers.size(); i++) {
                final Worker w = workers.get(i);
                pool().execute(new Runnable() {
                    @Override
                    public void run() {
                        w.runSearch();
                    }
                });
            }
        }

        void recordResult(int slot, String src, Object r) {
            if (slot < 0 || slot >= srcNames.length) return;
            synchronized (lock) {
                if (r == null) {
                    return;
                }
                try {
                    mThrowOnFailure.invoke(null, r);
                } catch (Throwable failure) {
                    return;
                }
                try {
                    if (r.getClass() == sVw0Cls) {
                        List<?> l = (List<?>) fVw0List.get(r);
                        buckets[slot] = l != null ? l : new ArrayList<Object>();
                        totals[slot] = fVw0Count.getInt(r);
                        mores[slot] = fVw0More.getBoolean(r);
                        return;
                    }
                    if (r instanceof List) {
                        buckets[slot] = (List<?>) r;
                        totals[slot] = ((List<?>) r).size();
                        mores[slot] = false;
                    }
                } catch (Throwable ignored) {}
            }
        }

        void tryFinish() {
            if (finished.compareAndSet(false, true)) {
                try { mainHandler().removeCallbacks(timeoutTask); } catch (Throwable ignored) {}
                pool().execute(new Runnable() {
                    @Override
                    public void run() {
                        Object merged;
                        try {
                            merged = buildMerged();
                        } catch (Throwable t) {
                            merged = emptyVw0();
                        }
                        resumeOuter(merged);
                    }
                });
            }
        }

        void finishWithEmpty() {
            if (finished.compareAndSet(false, true)) {
                try { mainHandler().removeCallbacks(timeoutTask); } catch (Throwable ignored) {}
                resumeOuter(emptyVw0());
            }
        }

        private Object emptyVw0() {
            try {
                return ctorVw0.newInstance(new ArrayList<Object>(), Integer.valueOf(0), Boolean.FALSE, null);
            } catch (Throwable ignored) {
                return new Object();
            }
        }

        private void resumeOuter(final Object merged) {
            mainHandler().post(new Runnable() {
                @Override
                public void run() {
                    try {
                        mM81G.invoke(outerCont, new Object[]{merged});
                    } catch (Throwable ignored) {}
                }
            });
        }

        private String titleOf(Object item) {
            try {
                if (item == null) return "";
                Object song = null;
                if (fBj4Song != null) {
                    try { song = fBj4Song.get(item); } catch (Throwable ignored) {}
                }
                if (song != null && fSongTitle != null) {
                    Object v = fSongTitle.get(song);
                    if (v instanceof String && ((String) v).trim().length() > 0) return (String) v;
                }
                if (fBj4Title != null) {
                    try {
                        Object v = fBj4Title.get(item);
                        if (v instanceof String && ((String) v).trim().length() > 0) return (String) v;
                    } catch (Throwable ignored) {}
                }
                if (fSongTitle != null) {
                    try {
                        Object v = fSongTitle.get(item);
                        if (v instanceof String) return (String) v;
                    } catch (Throwable ignored) {}
                }
            } catch (Throwable ignored) {}
            return "";
        }

        private String artistOf(Object item) {
            try {
                if (item == null) return "";
                Object song = null;
                if (fBj4Song != null) {
                    try { song = fBj4Song.get(item); } catch (Throwable ignored) {}
                }
                if (song != null && fSongArtist != null) {
                    Object v = fSongArtist.get(song);
                    if (v instanceof String) return (String) v;
                }
                if (fBj4Artist != null) {
                    try {
                        Object v = fBj4Artist.get(item);
                        if (v instanceof String) return (String) v;
                    } catch (Throwable ignored) {}
                }
            } catch (Throwable ignored) {}
            return "";
        }

        /** 0 = original studio version, 1 = live/现场 version, 2 = cover/remix/DJ/accompaniment/speed etc. */
        private int versionRank(Object item) {
            String title = titleOf(item);
            if (title == null) return 2;
            String t = title.trim();
            if (t.length() == 0) return 0;
            String low = t.toLowerCase(java.util.Locale.ROOT);
            // Live / 现场版优先于其他改编版本
            if (low.contains("live") || t.contains("现场") || t.contains("演唱会")
                    || t.contains("巡演") || low.contains("unplugged") || t.contains("不插电")
                    || low.contains("concert")) {
                return 1;
            }
            // 其他版本（翻唱 / DJ / 伴奏 / 纯音乐 / 变速 / 片段等）
            String[] badZh = new String[]{"翻唱", "翻奏", "翻自", "原唱", "伴奏", "纯音乐", "加速", "降速",
                    "变速", "变调", "慢速", "速版", "片段", "剪辑", "串烧", "钢琴版", "吉他版", "古筝版",
                    "女声版", "男声版", "童声版", "纯享", "铃声", "高潮版", "氛围版", "烟嗓", "戏腔"};
            for (int i = 0; i < badZh.length; i++) {
                if (t.contains(badZh[i])) return 2;
            }
            String[] badEn = new String[]{"dj", "remix", "cover", "instrumental", "off vocal", "off-vocal",
                    "karaoke", "sped up", "speed up", "slowed", "0.8x", "0.9x", "1.1x", "1.2x", "1.25x",
                    "1.5x", "2.0x", "0.75x", "0.85x", "nightcore", "mashup", "acoustic version", "demo"};
            for (int i = 0; i < badEn.length; i++) {
                if (low.contains(badEn[i])) return 2;
            }
            return 0;
        }

        private final class Ranked {
            final Object item;
            final int src;
            final int idx;
            final int rank;
            Ranked(Object item, int src, int idx, int rank) {
                this.item = item;
                this.src = src;
                this.idx = idx;
                this.rank = rank;
            }
        }

        private Object buildMerged() throws Exception {
            Method mBj4Key = Class.forName("bj4").getMethod("a");
            List<Object> merged = new ArrayList<Object>();
            Set<String> seen = new HashSet<String>();
            long total = 0;
            boolean hasMore = false;
            boolean anyOk = false;
            int maxLen = 0;
            int n = srcNames.length;

            synchronized (lock) {
                for (int s = 0; s < n; s++) {
                    List<?> l = buckets[s];
                    if (l != null) {
                        anyOk = true;
                        if (l.size() > maxLen) maxLen = l.size();
                        total += totals[s] > 0 ? totals[s] : l.size();
                        if (mores[s]) hasMore = true;
                    }
                }
                // Version priority: original (0) -> live (1) -> other versions (2);
                // inside the same version class, platform priority QQ -> NetEase -> Kugou, preserving native order.
                List<Ranked> ranked = new ArrayList<Ranked>();
                for (int s = 0; s < n; s++) {
                    List<?> l = buckets[s];
                    if (l == null) continue;
                    for (int i = 0; i < l.size(); i++) {
                        Object item = l.get(i);
                        if (item == null) continue;
                        ranked.add(new Ranked(item, s, i, versionRank(item)));
                    }
                }
                Collections.sort(ranked, new Comparator<Ranked>() {
                    @Override
                    public int compare(Ranked x, Ranked y) {
                        if (x.rank != y.rank) return x.rank < y.rank ? -1 : 1;
                        if (x.src != y.src) return x.src < y.src ? -1 : 1;
                        if (x.idx != y.idx) return x.idx < y.idx ? -1 : 1;
                        return 0;
                    }
                });
                for (int i = 0; i < ranked.size(); i++) {
                    Ranked en = ranked.get(i);
                    Object item = en.item;
                    String key = null;
                    try { key = (String) mBj4Key.invoke(item); } catch (Throwable ignored) {}
                    String dedup = key != null ? key : ("id:" + System.identityHashCode(item));
                    if (seen.add(dedup)) {
                        merged.add(item);
                        try { SearchFx.recordPlatform(item, srcNames[en.src]); } catch (Throwable ignored) {}
                    }
                }
            }
            if (!anyOk || total > Integer.MAX_VALUE) {
                if (total > Integer.MAX_VALUE) total = Integer.MAX_VALUE;
            }
            if (total < merged.size()) total = merged.size();
            return ctorVw0.newInstance(merged, Integer.valueOf((int) total), Boolean.valueOf(hasMore), null);
        }
    }
}
