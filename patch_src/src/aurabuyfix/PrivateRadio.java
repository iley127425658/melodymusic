package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Heartbeat Private Radio engine (plan V4.0.3):
 * - 3-platform aggregated similar/recommend/search, ~30 songs per batch, dedupe by "title|artist".
 * - play(songs, 0, shuffle=false) replaces current queue; auto-appends next batch at batchEnd-1.
 * - Batch >=1 uses half initial seed + half recent-played seed; cut-away = dislike (persisted penalties).
 * - Vinyl swipe left = next / right = prev; external play auto-exits radio.
 */
public final class PrivateRadio {
    private static final String SP_RADIO = "aurabuyfix_radio";
    private static final int BATCH_SIZE = 30;
    private static final int HALF_SIZE = 15;
    private static final int ARTIST_EXCLUDE_PEN = 4;
    private static final Random RND = new Random();

    private static final Object LOCK = new Object();
    private static final ThreadLocal<Boolean> sInternalMark = new ThreadLocal<Boolean>();

    private static ExecutorService sOrchPool;
    private static ExecutorService sIoPool;
    private static Handler sMain;

    static {
        sOrchPool = Executors.newFixedThreadPool(3, new ThreadFactory() {
            private final AtomicInteger n = new AtomicInteger(1);
            @Override public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "radio-orch-" + n.getAndIncrement());
                t.setDaemon(true);
                return t;
            }
        });
        sIoPool = Executors.newCachedThreadPool(new ThreadFactory() {
            private final AtomicInteger n = new AtomicInteger(1);
            @Override public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "radio-io-" + n.getAndIncrement());
                t.setDaemon(true);
                return t;
            }
        });
    }

    // Session state (guarded by LOCK unless volatile)
    private static volatile boolean sActive = false;
    private static volatile boolean sBusy = false;
    private static volatile boolean sGenerating = false;
    private static volatile boolean sExhausted = false;
    private static volatile long sSession = 0L;

    private static SongRef sSeedInitial = null;
    private static SongRef sSeedRecent = null;
    private static Integer sSeedColor = null;
    private static int sBatchNo = 0;
    private static int sBatchStart = 0;
    private static int sBatchEnd = 0;
    private static final List<int[]> sRadioIntervals = new ArrayList<int[]>();
    private static final LinkedHashSet<String> sPlayed = new LinkedHashSet<String>();
    private static final HashSet<String> sAllRadioKeys = new HashSet<String>();
    private static final ArrayDeque<String> sRecentPlayedKeys = new ArrayDeque<String>();
    private static WeakReference<Object> sModelRef = new WeakReference<Object>(null);

    // Persisted penalties / dislikes (lazy loaded)
    private static boolean sPenLoaded = false;
    private static final HashSet<String> sDislikes = new HashSet<String>();
    private static final Map<String, Integer> sArtistPen = new HashMap<String, Integer>();
    private static final Map<String, Integer> sTagPen = new HashMap<String, Integer>();

    // Poller tracking
    private static volatile boolean sPollerStarted = false;
    private static String sLastSongKey = null;
    private static boolean sLastSongRadio = false;
    private static long sLastPos = 0L, sLastDur = 0L;
    private static volatile long sStartReqId = 0L;
    private static Runnable sTimeoutRunnable = null;
    private static volatile String sColorTargetArt = "";
    private static String sLastSeenArt = "";
    private static final java.util.Map<String, Integer> sDiscColorCache = new java.util.LinkedHashMap<String, Integer>();

    private static final class SongRef {
        String title = "", artist = "", art = "", source = "netease", extId = "", mid = "";
        Object nk6 = null;
        String key() { return normKey(title, artist); }
    }

    private static final class TrackInfo {
        String title = "", artist = "", key = "", sourceId = "", id = "", mid = "";
        long pos = 0L, dur = 0L;
        boolean playing = false;
        int index = -1, count = 0;
        String normKey() { return PrivateRadio.normKey(title, artist); }
    }

    private PrivateRadio() {}

    private static void ensureMain() {
        if (sMain == null) sMain = new Handler(Looper.getMainLooper());
    }

    private static void ui(Runnable r) {
        ensureMain();
        sMain.post(r);
    }

    private static Context ctx() {
        try {
            Object app = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            return app instanceof Context ? (Context) app : null;
        } catch (Throwable ignored) { return null; }
    }

    private static void toast(final String msg) {
        try {
            ui(new Runnable() {
                @Override public void run() {
                    try {
                        Context c = ctx();
                        if (c != null) Toast.makeText(c, msg, Toast.LENGTH_SHORT).show();
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    // ---------------- Compose / View lifecycle callbacks ----------------

    public static void onCardAttached() {
        startPollerIfNeeded();
        pushCardState();
    }

    public static void onModelCreated(Object model) {
        if (model != null) sModelRef = new WeakReference<Object>(model);
        startPollerIfNeeded();
    }

    private static Object modelInstance() {
        Object m = sModelRef.get();
        if (m != null) return m;
        try {
            Object vm = Class.forName("aurabuyfix.PlayerMode").getMethod("vm").invoke(null);
            if (vm != null) { sModelRef = new WeakReference<Object>(vm); return vm; }
        } catch (Throwable ignored) {}
        return null;
    }

    /** Smali hook at AuraViewModel.auraOrig_x3(IJLjava/util/List;Z)V entry. */
    public static void onExternalPlayStart(Object model, Object songs) {
        try {
            if (model != null) sModelRef = new WeakReference<Object>(model);
            if (Boolean.TRUE.equals(sInternalMark.get())) return;
            if (sActive) exitByExternal();
        } catch (Throwable ignored) {}
    }

    private static void exitByExternal() {
        synchronized (LOCK) {
            if (!sActive) return;
            sActive = false;
            sGenerating = false;
            sExhausted = false;
            sSession++;
            sRadioIntervals.clear();
            sAllRadioKeys.clear();
        }
        sLastSongKey = null;
        pushCardState();
    }

    // ---------------- User controls ----------------

    public static void startOrToggle() {
        if (sActive) {
            togglePlayPause();
            ui(new Runnable() { @Override public void run() { pushCardState(); } });
            ensureMain();
            sMain.postDelayed(new Runnable() { @Override public void run() { pushCardState(); } }, 220L);
            return;
        }
        final long reqId;
        synchronized (LOCK) {
            if (sBusy || sActive) return;
            sBusy = true;
            reqId = ++sStartReqId;
        }
        scheduleStartTimeout(reqId, 8000L);
        pushCardState();
        sOrchPool.execute(new Runnable() {
            @Override public void run() {
                try {
                    final SongRef seed = pickSeed();
                    if (seed == null) {
                        synchronized (LOCK) {
                            if (reqId != sStartReqId) return;
                            sBusy = false;
                        }
                        cancelStartTimeout();
                        toast("本地喜欢歌单里还没有可用的原版歌曲");
                        pushCardState();
                        return;
                    }
                    final List<SongRef> batch = buildBatch(0, seed, seed);
                    ui(new Runnable() {
                        @Override public void run() {
                            if (reqId != sStartReqId) return;
                            if (!sBusy || sActive) return;
                            cancelStartTimeout();
                            applyInitialBatch(seed, batch);
                        }
                    });
                } catch (Throwable t) {
                    synchronized (LOCK) {
                        if (reqId == sStartReqId) sBusy = false;
                    }
                    cancelStartTimeout();
                    pushCardState();
                }
            }
        });
    }

    private static void scheduleStartTimeout(final long reqId, long delayMs) {
        ensureMain();
        cancelStartTimeout();
        final Runnable r = new Runnable() {
            @Override public void run() {
                synchronized (LOCK) {
                    if (reqId != sStartReqId || !sBusy || sActive) return;
                    sBusy = false;
                    sGenerating = false;
                    sStartReqId++;
                }
                sTimeoutRunnable = null;
                toast("暂时没找到相似歌曲");
                pushCardState();
            }
        };
        sTimeoutRunnable = r;
        sMain.postDelayed(r, delayMs);
    }

    private static void cancelStartTimeout() {
        try {
            ensureMain();
            Runnable r = sTimeoutRunnable;
            if (r != null) {
                sMain.removeCallbacks(r);
                sTimeoutRunnable = null;
            }
        } catch (Throwable ignored) {}
    }

    public static void endRadioByUser() {
        if (!sActive && !sBusy) return;
        endRadioInternal(true);
    }

    private static void endRadioInternal(boolean showToast) {
        cancelStartTimeout();
        synchronized (LOCK) {
            sActive = false;
            sBusy = false;
            sGenerating = false;
            sExhausted = false;
            sSession++;
        }
        // Remove remaining radio tracks after current track (bottom-to-top by identity)
        try {
            final Object player = playerController();
            if (player != null) {
                final List<TrackInfo> q = queueTracks();
                int curIdx = playerIndex(player, q);
                // Collect indices after curIdx that belong to radio tracks we added (excluding currently playing)
                final List<Integer> toRemove = new ArrayList<Integer>();
                String curKey = (q != null && curIdx >= 0 && curIdx < q.size()) ? q.get(curIdx).normKey() : null;
                synchronized (LOCK) {
                    for (int i = q.size() - 1; i > curIdx; i--) {
                        TrackInfo ti = q.get(i);
                        if (ti.normKey().length() > 1 && sAllRadioKeys.contains(ti.normKey()) && !ti.normKey().equals(curKey)) {
                            toRemove.add(Integer.valueOf(i));
                        }
                    }
                    sRadioIntervals.clear();
                    sAllRadioKeys.clear();
                }
                for (Integer idxObj : toRemove) {
                    int idx = idxObj.intValue();
                    try {
                        Method m = player.getClass().getMethod("R", int.class, int.class);
                        m.invoke(player, Integer.valueOf(idx), Integer.valueOf(idx + 1));
                    } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable ignored) {}
        sLastSongKey = null;
        pushCardState();
        if (showToast) toast("已结束私人电台");
    }

    public static void swipeTrack(int dir) {
        if (!sActive) return; // Non-radio swipes on vinyl are no-ops
        try {
            final Object player = playerController();
            if (player == null) return;
            List<TrackInfo> q = queueTracks();
            int curIdx = playerIndex(player, q);
            int count = playerCount(player, q);
            int next = (dir < 0) ? (curIdx + 1) : (curIdx - 1);
            if (next < 0) next = 0;
            if (next >= count) next = Math.max(0, count - 1);
            Method m = player.getClass().getMethod("q", int.class, long.class);
            m.invoke(player, Integer.valueOf(next), Long.valueOf(0L));
            playerPlay(player);
            // Per plan §3.6, vinyl swipe triggers cut-away -> dislike handled by poller (auto=false).
        } catch (Throwable ignored) {}
    }

    private static void togglePlayPause() {
        try {
            Object player = playerController();
            if (player == null) return;
            boolean playing = isPlayingNow(player);
            if (playing) playerPause(player); else playerPlay(player);
        } catch (Throwable ignored) {}
    }

    // ---------------- Seed & batch generation ----------------

    private static SongRef pickSeed() {
        // b8: seeds come ONLY from the local liked-songs playlist (aurabuyfix.FavLib 本地喜欢歌单).
        try {
            Class<?> fl = Class.forName("aurabuyfix.FavLib");
            Object listObj = fl.getMethod("listSongs").invoke(null, new Object[0]);
            if (listObj instanceof List) {
                List list = (List) listObj;
                int n = list.size();
                if (n <= 0) return null;
                List<SongRef> allowed = new ArrayList<SongRef>();
                Set<String> seen = new HashSet<String>();
                int attempts = Math.min(24, n);
                for (int i = 0; i < attempts; i++) {
                    Object o = list.get(RND.nextInt(n));
                    SongRef s = songRefFromNk6(o, "netease");
                    if (s != null && s.title != null && s.title.length() > 0 && isOriginalAllowed(s.title)) {
                        String sk = s.title + "|" + s.artist;
                        if (seen.add(sk)) allowed.add(s);
                    }
                }
                if (allowed.isEmpty()) {
                    for (int i = 0; i < n; i++) {
                        Object o = list.get(i);
                        SongRef s = songRefFromNk6(o, "netease");
                        if (s != null && s.title != null && s.title.length() > 0 && isOriginalAllowed(s.title)) {
                            allowed.add(s);
                            break;
                        }
                    }
                }
                if (!allowed.isEmpty()) return allowed.get(RND.nextInt(allowed.size()));
            }
        } catch (Throwable ignored) {}
        return null;
    }

    /** Radio-only original-version filter: keep studio original & Live/现场; drop cover/DJ/remix/accompaniment/speed versions. */
    private static boolean isOriginalAllowed(String title) {
        if (title == null) return false;
        String t = title.trim();
        if (t.length() == 0) return false;
        String low = t.toLowerCase(java.util.Locale.US);
        // Live / 现场版保留（即便同时含其他标注，按定稿保留现场版）
        if (low.contains("live") || t.contains("现场")) return true;
        String[] badZh = new String[]{"翻唱", "翻奏", "伴奏", "纯音乐", "加速", "降速", "变速", "变调", "慢速", "速版"};
        for (String w : badZh) {
            if (t.contains(w)) return false;
        }
        String[] badEn = new String[]{"dj", "remix", "cover", "0.8x", "0.9x", "1.1x", "1.2x", "1.25x", "1.5x", "2.0x",
                "0.75x", "0.85x", "instrumental", "off vocal", "off-vocal", "sped up", "speed up", "slowed"};
        for (String w : badEn) {
            if (low.contains(w)) return false;
        }
        return true;
    }

    private static List<SongRef> buildBatch(int batchNo, SongRef initSeed, SongRef recentSeed) {
        final SongRef rs = (recentSeed != null) ? recentSeed : initSeed;
        if (batchNo == 0) {
            List<SongRef> poolInit = gatherPool(initSeed, true);
            return interleavePlatforms(dedupeAndFilter(poolInit, initSeed, rs), BATCH_SIZE, new HashSet<String>());
        } else {
            Future<List<SongRef>> fInit = sIoPool.submit(new Callable<List<SongRef>>() {
                @Override public List<SongRef> call() { return gatherPool(initSeed, false); }
            });
            Future<List<SongRef>> fRecent = sIoPool.submit(new Callable<List<SongRef>>() {
                @Override public List<SongRef> call() { return gatherPool(rs, false); }
            });
            List<SongRef> pInit = futureList(fInit, 26000L);
            List<SongRef> pRecent = futureList(fRecent, 26000L);

            List<SongRef> cInit = dedupeAndFilter(pInit, initSeed, rs);
            List<SongRef> cRecent = dedupeAndFilter(pRecent, initSeed, rs);

            // If combined pools too small, run fallback keyword search for both seeds
            if (cInit.size() + cRecent.size() < 60) {
                List<SongRef> extraInit = fallbackSearchPool(initSeed);
                List<SongRef> extraRecent = fallbackSearchPool(rs);
                cInit.addAll(extraInit);
                cRecent.addAll(extraRecent);
                cInit = dedupeAndFilter(cInit, initSeed, rs);
                cRecent = dedupeAndFilter(cRecent, initSeed, rs);
            }

            Set<String> used = new HashSet<String>();
            List<SongRef> picked = new ArrayList<SongRef>();
            List<SongRef> hInit = interleavePlatforms(cInit, HALF_SIZE, used);
            picked.addAll(hInit);
            used.addAll(keysOf(hInit));
            List<SongRef> hRecent = interleavePlatforms(cRecent, HALF_SIZE, used);
            picked.addAll(hRecent);
            used.addAll(keysOf(hRecent));

            // Top up to 30 if either half was short
            List<SongRef> rest = new ArrayList<SongRef>();
            rest.addAll(cInit);
            rest.addAll(cRecent);
            List<SongRef> topUp = interleavePlatforms(dedupeOnly(rest), Math.max(0, BATCH_SIZE - picked.size()), used);
            picked.addAll(topUp);
            return interleavePlatforms(picked, BATCH_SIZE, new HashSet<String>());
        }
    }

    private static List<SongRef> gatherPool(final SongRef seed, final boolean doFallbackIfSmall) {
        final List<SongRef> all = Collections.synchronizedList(new ArrayList<SongRef>());
        List<Future<?>> fs = new ArrayList<Future<?>>();
        fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
            try {
                List<SongRef> ne = neteaseSimilarForSeed(seed, 25);
                all.addAll(ne);
                List<SongRef> neA = neteaseSearch(na2(seed.artist, 15), 15);
                all.addAll(neA);
            } catch (Throwable ignored) {}
        } }));
        fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
            try {
                List<SongRef> q1 = qqRadar(1, seed);
                List<SongRef> q2 = qqRadar(2, seed);
                all.addAll(q1);
                all.addAll(q2);
                all.addAll(qqSearch(safeQ(seed) + " " + safeA(seed), 1, 15));
                all.addAll(qqSearch(seed.artist, 1, 15));
            } catch (Throwable ignored) {}
        } }));
        fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
            try {
                all.addAll(kugouSearch(safeQ(seed) + " " + safeA(seed), 1, 25));
                all.addAll(kugouSearch(seed.artist, 1, 15));
                all.addAll(kugouRecommendOnce());
            } catch (Throwable ignored) {}
        } }));
        for (Future<?> f : fs) { try { f.get(13L, TimeUnit.SECONDS); } catch (Throwable ignored) {} }

        List<SongRef> clean = filterBasic(all, seed);
        if (doFallbackIfSmall && clean.size() < 60) {
            all.addAll(fallbackSearchPool(seed));
        }
        return all;
    }

    private static List<SongRef> fallbackSearchPool(final SongRef seed) {
        final List<SongRef> out = Collections.synchronizedList(new ArrayList<SongRef>());
        List<String> kws = new ArrayList<String>();
        if (seed.artist != null && seed.artist.length() > 0) kws.add(seed.artist);
        if (seed.title != null && seed.title.length() > 0) kws.add(seed.title);
        if (seed.artist != null && seed.artist.length() > 0) kws.add(seed.artist + " 热门");
        for (final String kw : kws) {
            if (kw == null || kw.trim().length() == 0) continue;
            List<Future<?>> fs = new ArrayList<Future<?>>();
            fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
                try { out.addAll(neteaseSearch(kw, 25)); } catch (Throwable ignored) {}
            } }));
            fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
                try { out.addAll(qqSearch(kw, 1, 25)); } catch (Throwable ignored) {}
            } }));
            fs.add(sIoPool.submit(new Runnable() { @Override public void run() {
                try { out.addAll(kugouSearch(kw, 1, 25)); } catch (Throwable ignored) {}
            } }));
            for (Future<?> f : fs) { try { f.get(9L, TimeUnit.SECONDS); } catch (Throwable ignored) {} }
        }
        return out;
    }


    private static List<SongRef> futureList(Future<List<SongRef>> f, long timeoutMs) {
        try {
            List<SongRef> r = f.get(timeoutMs, TimeUnit.MILLISECONDS);
            return r != null ? r : new ArrayList<SongRef>();
        } catch (Throwable t) {
            try { f.cancel(true); } catch (Throwable ignored) {}
            return new ArrayList<SongRef>();
        }
    }

    private static String safeQ(SongRef s) { return s.title != null ? s.title : ""; }
    private static String safeA(SongRef s) { return s.artist != null ? s.artist : ""; }
    private static String na2(String s, int n) { return (s != null && s.length() > 0) ? s : ""; }

    private static List<SongRef> filterBasic(List<SongRef> raw, SongRef seed) {
        return dedupeAndFilter(raw, seed, null);
    }

    private static List<SongRef> dedupeAndFilter(List<SongRef> raw, SongRef initSeed, SongRef recentSeed) {
        Map<String, SongRef> byKey = new LinkedHashMap<String, SongRef>();
        String pref = preferredPlatform();
        loadPenIfNeeded();
        String initK = initSeed != null ? initSeed.key() : null;
        String recK = recentSeed != null ? recentSeed.key() : null;
        Set<String> playedSnap;
        synchronized (LOCK) { playedSnap = new HashSet<String>(sPlayed); }

        for (SongRef s : raw) {
            if (s == null || s.title == null || s.title.trim().length() == 0 || s.nk6 == null) continue;
            if (!isOriginalAllowed(s.title)) continue;
            String k = s.key();
            if (k.length() < 2) continue;
            if (initK != null && initK.equals(k)) continue;
            if (recK != null && recK.equals(k)) continue;
            if (playedSnap.contains(k) || sDislikes.contains(k)) continue;
            if (artistPenalty(s.artist) >= ARTIST_EXCLUDE_PEN) continue;
            SongRef prev = byKey.get(k);
            if (prev == null || platRank(s.source, pref) < platRank(prev.source, pref)) {
                byKey.put(k, s);
            }
        }
        List<SongRef> out = new ArrayList<SongRef>(byKey.values());
        final String prefF = pref;
        Collections.sort(out, new java.util.Comparator<SongRef>() {
            @Override public int compare(SongRef a, SongRef b) {
                double ca = scoreOf(a), cb = scoreOf(b);
                return ca < cb ? -1 : (ca > cb ? 1 : 0);
            }
        });
        return out;
    }

    private static List<SongRef> dedupeOnly(List<SongRef> raw) {
        Map<String, SongRef> m = new LinkedHashMap<String, SongRef>();
        for (SongRef s : raw) if (s != null && isOriginalAllowed(s.title) && !m.containsKey(s.key())) m.put(s.key(), s);
        return new ArrayList<SongRef>(m.values());
    }

    private static List<SongRef> interleavePlatforms(List<SongRef> sortedPool, int max, Set<String> used) {
        Map<String, List<SongRef>> groups = new LinkedHashMap<String, List<SongRef>>();
        groups.put("netease", new ArrayList<SongRef>());
        groups.put("qq", new ArrayList<SongRef>());
        groups.put("kugou", new ArrayList<SongRef>());
        for (SongRef s : sortedPool) {
            if (s == null || used.contains(s.key())) continue;
            String p = groups.containsKey(s.source) ? s.source : "netease";
            List<SongRef> g = groups.get(p);
            // only first occurrence per key within group
            boolean dup = false;
            for (SongRef existing : g) { if (existing.key().equals(s.key())) { dup = true; break; } }
            if (!dup) g.add(s);
        }
        String[] baseOrder = {"netease", "qq", "kugou"};
        int offset = RND.nextInt(3);
        String[] order = {baseOrder[offset], baseOrder[(offset + 1) % 3], baseOrder[(offset + 2) % 3]};
        List<SongRef> result = new ArrayList<SongRef>();
        Set<String> chosen = new HashSet<String>(used);
        int[] idx = new int[3];
        List<SongRef> g0 = groups.get(order[0]), g1 = groups.get(order[1]), g2 = groups.get(order[2]);
        List<SongRef>[] gl = new List[]{g0, g1, g2};
        boolean any = true;
        while (result.size() < max && any) {
            any = false;
            for (int i = 0; i < 3; i++) {
                if (idx[i] < gl[i].size()) {
                    SongRef cand = gl[i].get(idx[i]++);
                    if (!chosen.contains(cand.key())) {
                        result.add(cand);
                        chosen.add(cand.key());
                        used.add(cand.key());
                        if (result.size() >= max) break;
                    }
                    any = true;
                }
            }
        }
        return result;
    }

    private static Set<String> keysOf(List<SongRef> l) {
        Set<String> s = new HashSet<String>();
        for (SongRef r : l) s.add(r.key());
        return s;
    }

    private static double scoreOf(SongRef s) {
        int ap = artistPenalty(s.artist);
        int tp = tagPenalty(tagOf(s.title));
        double jitter = RND.nextInt(5) * 0.6;
        return ap * 12.0 + tp * 4.0 + jitter;
    }

    private static String tagOf(String title) {
        String t = title != null ? title.toLowerCase(Locale.ROOT) : "";
        if (t.contains("live") || t.contains("现场") || t.contains("演唱会")) return "live";
        if (t.contains("remix")) return "remix";
        if (t.contains("dj")) return "dj";
        if (t.contains("acoustic") || t.contains("不插电")) return "acoustic";
        if (t.contains("cover") || t.contains("翻唱")) return "cover";
        return "pop";
    }

    // ---------------- Platform network calls (all on background threads) ----------------

    private static Method sNeW, sNeC, sQqRadarE, sQqO, sQqQ;
    private static Method sFlTitle, sFlArtist, sFlArt, sFlTag;

    private static Method neW() throws Exception {
        if (sNeW == null) sNeW = neApi().getClass().getMethod("W", String.class, Map.class, boolean.class);
        return sNeW;
    }

    private static Object neApi() throws Exception {
        Object app = appObj();
        for (Field f : app.getClass().getFields()) {
            if ("hq4".equals(f.getType().getName())) return f.get(app);
        }
        throw new IllegalStateException("hq4 field missing");
    }

    private static Object qqApi() throws Exception {
        Object app = appObj();
        for (Field f : app.getClass().getFields()) {
            if ("sq5".equals(f.getType().getName())) return f.get(app);
        }
        throw new IllegalStateException("sq5 field missing");
    }

    private static Object qqHttp() throws Exception {
        Object q = qqApi();
        for (Field f : q.getClass().getFields()) {
            if ("vc0".equals(f.getType().getName())) return f.get(q);
        }
        throw new IllegalStateException("vc0 field missing");
    }

    private static Object kgApi() throws Exception {
        Object app = appObj();
        try {
            Object r = app.getClass().getMethod("n").invoke(app);
            if (r != null) return r;
        } catch (Throwable ignored) {}
        for (Field f : app.getClass().getFields()) {
            if ("vb3".equals(f.getType().getName())) return f.get(app);
        }
        throw new IllegalStateException("vb3 field missing");
    }

    private static Object appObj() throws Exception {
        Context c = ctx();
        if (c == null) throw new IllegalStateException("no ctx");
        Context a = c.getApplicationContext();
        return a != null ? a : c;
    }

    private static void initFlMethods() throws Exception {
        if (sFlTitle == null) {
            Class<?> fl = Class.forName("aurabuyfix.FavLib");
            sFlTitle = fl.getMethod("titleOf", Object.class);
            sFlArtist = fl.getMethod("artistOf", Object.class);
            sFlArt = fl.getMethod("artworkOf", Object.class);
            sFlTag = fl.getMethod("tagOf", Object.class);
        }
    }

    private static SongRef songRefFromNk6(Object nk6, String hintSrc) {
        if (nk6 == null) return null;
        try {
            initFlMethods();
            SongRef s = new SongRef();
            Object t = sFlTitle.invoke(null, nk6);
            Object a = sFlArtist.invoke(null, nk6);
            Object ar = sFlArt.invoke(null, nk6);
            Object tg = sFlTag.invoke(null, nk6);
            s.title = t instanceof String ? (String) t : "";
            s.artist = a instanceof String ? (String) a : "";
            s.art = ar instanceof String ? (String) ar : "";
            String tag = tg instanceof String ? (String) tg : "";
            s.source = (tag.equals("qq") || tag.equals("kugou") || tag.equals("netease")) ? tag : hintSrc;
            s.nk6 = nk6;
            return s;
        } catch (Throwable ignored) { return null; }
    }

    private static List<SongRef> wrapNk6Collection(Object raw, String hintSrc) {
        List<SongRef> out = new ArrayList<SongRef>();
        if (!(raw instanceof Collection)) return out;
        for (Object o : (Collection) raw) {
            try {
                Object nk = o;
                if (o != null && !"nk6".equals(o.getClass().getName())) {
                    Method cm = o.getClass().getMethod("c");
                    Object conv = cm.invoke(o);
                    if (conv != null) nk = conv;
                }
                SongRef s = songRefFromNk6(nk, hintSrc);
                if (s != null && s.title.length() > 0) out.add(s);
            } catch (Throwable ignored) {}
        }
        return out;
    }

    private static List<SongRef> neteaseSimilarForSeed(SongRef seed, int limit) {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            String neId = "";
            if ("netease".equals(seed.source) && isDigits(seed.extId)) neId = seed.extId;
            if (neId.length() == 0) {
                JSONArray sr = neSearchRaw(seed.title + " " + seed.artist, 5);
                if (sr != null && sr.length() > 0) {
                    long bestId = 0L;
                    String wantT = normText(seed.title);
                    for (int i = 0; i < sr.length(); i++) {
                        JSONObject jo = sr.optJSONObject(i);
                        if (jo == null) continue;
                        String name = jo.optString("name", "");
                        if (normText(name).equals(wantT)) { bestId = jo.optLong("id", 0L); break; }
                        if (bestId == 0L) bestId = jo.optLong("id", 0L);
                    }
                    if (bestId > 0L) neId = String.valueOf(bestId);
                }
            }
            if (neId.length() > 0) {
                Map<String, Object> m = new HashMap<String, Object>();
                m.put("id", neId);
                m.put("limit", String.valueOf(Math.min(50, Math.max(20, limit))));
                m.put("offset", "0");
                JSONObject res = (JSONObject) neW().invoke(neApi(), "simi/song", m, Boolean.TRUE);
                JSONArray arr = res != null ? res.optJSONArray("songs") : null;
                if (arr != null && arr.length() > 0) {
                    if (sNeC == null) sNeC = neApi().getClass().getMethod("C", JSONArray.class);
                    Object list = sNeC.invoke(null, arr);
                    out.addAll(wrapNk6Collection(list, "netease"));
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static JSONArray neSearchRaw(String kw, int limit) {
        try {
            if (kw == null || kw.trim().length() == 0) return null;
            Map<String, Object> m = new HashMap<String, Object>();
            m.put("keywords", kw);
            m.put("type", "1");
            m.put("limit", String.valueOf(Math.min(50, Math.max(5, limit))));
            m.put("offset", "0");
            JSONObject res = (JSONObject) neW().invoke(neApi(), "cloudsearch", m, Boolean.TRUE);
            JSONObject result = res != null ? res.optJSONObject("result") : null;
            return result != null ? result.optJSONArray("songs") : null;
        } catch (Throwable ignored) { return null; }
    }

    private static List<SongRef> neteaseSearch(String kw, int limit) {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            JSONArray arr = neSearchRaw(kw, limit);
            if (arr != null && arr.length() > 0) {
                if (sNeC == null) sNeC = neApi().getClass().getMethod("C", JSONArray.class);
                Object list = sNeC.invoke(null, arr);
                out.addAll(wrapNk6Collection(list, "netease"));
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static Method sq5Q() throws Exception {
        if (sQqQ == null) sQqQ = qqApi().getClass().getMethod("q", JSONArray.class);
        return sQqQ;
    }

    private static List<SongRef> qqRadar(int page, SongRef seed) {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            if (sQqRadarE == null) {
                for (Method m : qqHttp().getClass().getMethods()) {
                    if (m.getName().equals("e") && m.getParameterTypes().length == 3
                            && m.getParameterTypes()[0] == String.class) {
                        sQqRadarE = m; break;
                    }
                }
            }
            if (sQqRadarE == null) return out;
            List<SongRef> res = qqRadarCall(page, seed, true);
            if (res.isEmpty()) res = qqRadarCall(page, seed, false);
            out.addAll(res);
        } catch (Throwable ignored) {}
        return out;
    }

    private static List<SongRef> qqRadarCall(int page, SongRef seed, boolean withSeed) {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            Map<String, Object> param = new HashMap<String, Object>();
            param.put("Page", Integer.valueOf(page));
            param.put("ReqType", Integer.valueOf(0));
            param.put("FavSongs", Collections.emptyList());
            if (withSeed) {
                List<Object> ent = new ArrayList<Object>();
                if (isDigits(seed.extId)) {
                    try { ent.add(Long.valueOf(seed.extId)); } catch (Throwable ignored) {}
                }
                if (ent.isEmpty()) return out;
                param.put("EntranceSongs", ent);
            } else {
                param.put("EntranceSongs", Collections.emptyList());
            }
            Object r = sQqRadarE.invoke(qqHttp(), "music.recommend.TrackRelationServer", "GetRadarSong", param);
            if (!(r instanceof JSONObject)) return out;
            JSONArray vec = ((JSONObject) r).optJSONArray("VecSongs");
            if (vec == null || vec.length() == 0) return out;
            JSONArray tracks = new JSONArray();
            for (int i = 0; i < vec.length(); i++) {
                JSONObject item = vec.optJSONObject(i);
                JSONObject tr = item != null ? item.optJSONObject("Track") : null;
                if (tr != null) tracks.put(tr);
            }
            if (tracks.length() > 0) out.addAll(wrapNk6Collection(sq5Q().invoke(qqApi(), tracks), "qq"));
        } catch (Throwable ignored) {}
        return out;
    }

    private static List<SongRef> qqSearch(String kw, int page, int size) {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            if (kw == null || kw.trim().length() == 0) return out;
            if (sQqO == null) {
                for (Method m : qqHttp().getClass().getMethods()) {
                    if (m.getName().equals("o") && m.getParameterTypes().length == 2
                            && m.getParameterTypes()[0] == Map.class) {
                        sQqO = m; break;
                    }
                }
            }
            if (sQqO == null) return out;
            JSONObject p = new JSONObject();
            p.put("grp", 1);
            p.put("num_per_page", size);
            p.put("page_num", page);
            p.put("query", kw);
            p.put("search_type", 0);
            JSONObject body = new JSONObject();
            body.put("module", "music.search.SearchCgiService");
            body.put("method", "DoSearchForQQMusicDesktop");
            body.put("param", p);
            Map<String, Object> outer = new HashMap<String, Object>();
            outer.put("req_1", body);
            Object r = sQqO.invoke(qqHttp(), outer, Boolean.TRUE);
            if (!(r instanceof JSONObject)) return out;
            JSONObject r1 = ((JSONObject) r).optJSONObject("req_1");
            JSONObject data = r1 != null ? r1.optJSONObject("data") : null;
            JSONObject bj = data != null ? data.optJSONObject("body") : null;
            JSONObject sj = bj != null ? bj.optJSONObject("song") : null;
            JSONArray list = sj != null ? sj.optJSONArray("list") : null;
            if (list != null && list.length() > 0) {
                out.addAll(wrapNk6Collection(sq5Q().invoke(qqApi(), list), "qq"));
            }
        } catch (Throwable ignored) {}
        return out;
    }

    // Suspend bridge via le0.o0(EmptyCoroutineContext, bd2 proxy)
    private static Method sLeO0;
    private static Object sEmptyCtx;
    private static Class<?> sBd2Class;

    private static synchronized void initSuspendBridge() throws Exception {
        if (sLeO0 != null) return;
        Class<?> le0 = Class.forName("le0");
        for (Method m : le0.getMethods()) {
            if (m.getName().equals("o0") && m.getParameterTypes().length == 2 && Modifier.isStatic(m.getModifiers())) {
                sLeO0 = m; break;
            }
        }
        if (sLeO0 == null) throw new IllegalStateException("le0.o0 not found");
        Class<?> ctxType = sLeO0.getParameterTypes()[0];
        Class<?> ec = Class.forName("yx1");
        for (Field f : ec.getFields()) {
            if (Modifier.isStatic(f.getModifiers()) && ctxType.isAssignableFrom(f.getType())) {
                Object v = f.get(null);
                if (v != null) { sEmptyCtx = v; break; }
            }
        }
        sBd2Class = sLeO0.getParameterTypes()[1];
        if (sEmptyCtx == null) throw new IllegalStateException("EmptyCoroutineContext not found");
    }

    private static Object callSuspendBlocking(Method suspendMethod, final Object receiver, final Object[] plainArgs, long timeoutMs) throws Exception {
        initSuspendBridge();
        final Method m = suspendMethod;
        Future<Object> fut = sIoPool.submit(new Callable<Object>() {
            @Override public Object call() throws Exception {
                InvocationHandler ih = new InvocationHandler() {
                    @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                        String n = method.getName();
                        if ("equals".equals(n)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                        if ("hashCode".equals(n)) return Integer.valueOf(17);
                        if ("toString".equals(n)) return "PrivateRadioBlock";
                        if ("k".equals(n) && args != null && args.length >= 2) {
                            Object[] full = new Object[plainArgs.length + 1];
                            System.arraycopy(plainArgs, 0, full, 0, plainArgs.length);
                            full[plainArgs.length] = args[1];
                            try {
                                return m.invoke(receiver, full);
                            } catch (InvocationTargetException e) {
                                Throwable c = e.getCause();
                                throw (c != null) ? c : e;
                            }
                        }
                        return null;
                    }
                };
                Object block = Proxy.newProxyInstance(PrivateRadio.class.getClassLoader(), new Class<?>[]{sBd2Class}, ih);
                try {
                    return sLeO0.invoke(null, sEmptyCtx, block);
                } catch (InvocationTargetException e) {
                    Throwable c = e.getCause();
                    if (c instanceof Exception) throw (Exception) c;
                    if (c instanceof Error) throw (Error) c;
                    throw new RuntimeException(c);
                }
            }
        });
        try {
            return fut.get(timeoutMs, TimeUnit.MILLISECONDS);
        } catch (Throwable t) {
            fut.cancel(true);
            return null;
        }
    }

    private static Method findKgMethod(String name, int paramCount, Class<?> firstParam) {
        try {
            for (Method m : kgApi().getClass().getMethods()) {
                if (!m.getName().equals(name)) continue;
                Class<?>[] pt = m.getParameterTypes();
                if (pt.length == paramCount) {
                    if (firstParam == null || (pt[0] == firstParam)) return m;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static List<SongRef> kugouSearch(String kw, int page, int size) {
        List<SongRef> out = new ArrayList<SongRef>();
        if (kw == null || kw.trim().length() == 0) return out;
        try {
            Method m = findKgMethod("k0", 5, String.class); // (String keywords, int page, int size, boolean, Continuation)
            if (m == null) return out;
            Object r = callSuspendBlocking(m, kgApi(), new Object[]{kw, Integer.valueOf(page), Integer.valueOf(size), Boolean.FALSE}, 10500L);
            out.addAll(wrapNk6Collection(r, "kugou"));
        } catch (Throwable ignored) {}
        return out;
    }

    private static List<SongRef> kugouRecommendOnce() {
        List<SongRef> out = new ArrayList<SongRef>();
        try {
            Method m = findKgMethod("E", 2, boolean.class);
            if (m == null) return out;
            Object r = callSuspendBlocking(m, kgApi(), new Object[]{Boolean.FALSE}, 10500L);
            out.addAll(wrapNk6Collection(r, "kugou"));
        } catch (Throwable ignored) {}
        return out;
    }

    // ---------------- Applying batches & player queue ops ----------------

    private static void applyInitialBatch(SongRef seed, List<SongRef> batch) {
        synchronized (LOCK) {
            sBusy = false;
            if (sActive) return;
            cancelStartTimeout();
            if (batch == null || batch.isEmpty()) {
                toast("暂时没找到相似歌曲");
                pushCardState();
                return;
            }
            Object model = modelInstance();
            if (model == null) {
                toast("播放器尚未就绪，请稍后重试");
                pushCardState();
                return;
            }
            ArrayList<Object> nkList = new ArrayList<Object>();
            ArrayList<String> keys = new ArrayList<String>();
            for (SongRef s : batch) {
                if (s != null && s.nk6 != null && isOriginalAllowed(s.title)) { nkList.add(s.nk6); keys.add(s.key()); }
            }
            if (nkList.isEmpty()) {
                toast("暂时没找到相似歌曲");
                pushCardState();
                return;
            }
            try {
                loadPenIfNeeded();
                warmSongCache(model, nkList);
            } catch (Throwable ignored) {}

            sInternalMark.set(Boolean.TRUE);
            boolean playedOk = false;
            try {
                playedOk = invokePlayList(model, nkList);
            } catch (Throwable ignored) {
                playedOk = false;
            } finally {
                sInternalMark.set(Boolean.FALSE);
            }
            if (!playedOk) {
                toast("暂时无法启动电台播放，请稍后重试");
                pushCardState();
                return;
            }
            sSeedInitial = seed;
            sSeedRecent = seed;
            sBatchNo = 0;
            sBatchStart = 0;
            sBatchEnd = nkList.size();
            sExhausted = false;
            sGenerating = false;
            sRadioIntervals.clear();
            sRadioIntervals.add(new int[]{0, nkList.size()});
            sAllRadioKeys.clear();
            sAllRadioKeys.addAll(keys);
            for (String k : keys) addPlayedLocked(k);
            sSession++;
            sSessionStartTs = SystemClock.uptimeMillis();
            sActive = true;
            sLastSongKey = null;
            sLastSeenArt = "";
        }
        pushCardState();
        startPollerIfNeeded();
    }

    private static void warmSongCache(Object model, List<Object> nkList) {
        try {
            Method m = model.getClass().getMethod("p4", Iterable.class);
            m.invoke(model, nkList);
        } catch (Throwable ignored) {}
    }

    private static boolean invokePlayList(Object model, List<Object> nkList) {
        try {
            Method m = null;
            try {
                m = model.getClass().getMethod("auraOrig_x3", int.class, long.class, List.class, boolean.class);
            } catch (Throwable ignored) {
                m = model.getClass().getMethod("x3", int.class, long.class, List.class, boolean.class);
            }
            if (m == null) return false;
            sInternalMark.set(Boolean.TRUE);
            try {
                m.invoke(model, Integer.valueOf(0), Long.valueOf(0L), nkList, Boolean.FALSE);
                return true;
            } finally {
                sInternalMark.set(Boolean.FALSE);
            }
        } catch (Throwable ignored) { return false; }
    }

    private static void appendNextBatch() {
        final long sess;
        final SongRef initS, recentS;
        synchronized (LOCK) {
            if (!sActive || sGenerating || sExhausted) return;
            sGenerating = true;
            sess = sSession;
            initS = sSeedInitial;
            recentS = (sSeedRecent != null) ? sSeedRecent : sSeedInitial;
            sBatchNo++;
        }
        final int nextBatchNo;
        synchronized (LOCK) { nextBatchNo = sBatchNo; }
        sOrchPool.execute(new Runnable() {
            @Override public void run() {
                List<SongRef> next = buildBatch(nextBatchNo, initS, recentS);
                ui(new Runnable() {
                    @Override public void run() { applyAppendedBatch(nextBatchNo, sess, next); }
                });
            }
        });
    }

    private static void applyAppendedBatch(int expectedBatchNo, long sess, List<SongRef> next) {
        synchronized (LOCK) {
            if (!sActive || sess != sSession || expectedBatchNo != sBatchNo) return;
            sGenerating = false;
            if (next == null || next.isEmpty()) {
                sExhausted = true;
                toast("相似歌曲不够了，私人电台到这里");
                pushCardState();
                return;
            }
            Object model = modelInstance();
            Object player = playerController();
            if (model == null || player == null) {
                sExhausted = true;
                return;
            }
            try {
                ArrayList<Object> nkList = new ArrayList<Object>();
                ArrayList<String> keys = new ArrayList<String>();
                for (SongRef s : next) {
                    if (s != null && s.nk6 != null && isOriginalAllowed(s.title)) { nkList.add(s.nk6); keys.add(s.key()); }
                }
                if (nkList.isEmpty()) { sExhausted = true; return; }
                warmSongCache(model, nkList);
                // Convert nk6 -> Media3 MediaItem via AuraViewModel.Z2(nk6)
                Class<?> nkCls = Class.forName("nk6");
                Method toMi = model.getClass().getMethod("Z2", nkCls);
                ArrayList<Object> miList = new ArrayList<Object>();
                for (Object o : nkList) {
                    Object mi = toMi.invoke(model, o);
                    if (mi != null) miList.add(mi);
                }
                if (miList.isEmpty()) { sExhausted = true; return; }
                List<TrackInfo> q = queueTracks();
                int countBefore = playerCount(player, q);
                if (countBefore < 0) countBefore = sBatchEnd;
                Method v0 = player.getClass().getMethod("v0", List.class);
                v0.invoke(player, miList);
                sRadioIntervals.add(new int[]{countBefore, countBefore + nkList.size()});
                sBatchStart = countBefore;
                sBatchEnd = countBefore + nkList.size();
                sAllRadioKeys.addAll(keys);
                for (String k : keys) addPlayedLocked(k);
            } catch (Throwable t) {
                // keep playing; retry append on next poll trigger without crashing
                sExhausted = false;
            }
        }
        pushCardState();
    }

    private static void addPlayedLocked(String k) {
        if (k == null || k.length() == 0) return;
        sPlayed.add(k);
        while (sPlayed.size() > 800) {
            java.util.Iterator<String> it = sPlayed.iterator();
            if (it.hasNext()) { it.next(); it.remove(); } else break;
        }
    }

    // ---------------- Polling: now-playing, cut-away dislike, auto continuation ----------------

    private static void startPollerIfNeeded() {
        synchronized (LOCK) {
            if (sPollerStarted) return;
            sPollerStarted = true;
        }
        ensureMain();
        sMain.postDelayed(new Runnable() {
            @Override public void run() {
                try { pollTick(); } catch (Throwable ignored) {}
                try { sMain.postDelayed(this, 450L); } catch (Throwable ignored) {}
            }
        }, 450L);
    }

    private static void pollTick() {
        TrackInfo cur = probeCurrent();
        if (cur == null) return;
        Object player = playerController();
        int curIdx = (player != null) ? playerIndex(player, null) : cur.index;
        if (curIdx < 0) curIdx = cur.index;
        int count = (player != null) ? playerCount(player, null) : cur.count;
        boolean isPlaying = (player != null && isPlayingNow(player)) || cur.playing;

        String curKey = cur.normKey();

        synchronized (LOCK) {
            if (sActive && sLastSongKey != null && !sLastSongKey.equals(curKey) && curKey.length() > 1) {
                // Song changed since previous poll
                boolean auto = (sLastDur > 0L && sLastPos >= sLastDur - 3000L);
                boolean prevWasRadio = sLastSongRadio;
                boolean inInitialGuard = (SystemClock.uptimeMillis() - sSessionStartWall() < 2500L);

                if (!auto && prevWasRadio && !inInitialGuard) {
                    // Cut away from a radio track (manual skip, vinyl swipe, or clicking another song)
                    String prevArtist = sLastArtist, prevTitle = sLastTitle;
                    addDislikeLocked(curKeyIgnore(sLastSongKey), prevTitle, prevArtist);
                    persistPenLocked();
                }
                if (auto) {
                    sRecentPlayedKeys.addLast(sLastSongKey);
                    while (sRecentPlayedKeys.size() > 40) sRecentPlayedKeys.pollFirst();
                    // b8: seeds stay anchored to the local liked playlist only; do not re-seed from played radio tracks.
                }

                // External song outside radio set and outside tracked intervals -> auto-exit radio silently
                boolean isRadioTrack = sAllRadioKeys.contains(curKey) || sAllRadioKeys.contains(sLastSongKey);
                if (!isRadioTrack && !sAllRadioKeys.contains(curKey)) {
                    // Check if current track index falls inside one of our radio queue intervals
                    boolean inInterval = false;
                    for (int[] iv : sRadioIntervals) {
                        if (curIdx >= iv[0] && curIdx < iv[1]) { inInterval = true; break; }
                    }
                    if (!inInterval) {
                        // User moved out to another track outside radio queue (e.g. external play or clicked other playlist item)
                        exitByExternal();
                        sLastSongKey = curKey; sLastSongRadio = false; sLastPos = cur.pos; sLastDur = cur.dur; sLastArtist = cur.artist; sLastTitle = cur.title;
                        pushCardState();
                        return;
                    }
                }
            }

            sLastSongKey = curKey;
            sLastSongRadio = sAllRadioKeys.contains(curKey);
            sLastPos = cur.pos;
            sLastDur = cur.dur;
            sLastArtist = cur.artist;
            sLastTitle = cur.title;

            if (sActive && !sGenerating && !sExhausted && count > 0) {
                boolean trigger = (curIdx >= sBatchEnd - 1 && curIdx >= 0) || (curIdx >= count - 1);
                if (trigger) appendNextBatch();
            }
        }
        if (curKey != null && !curKey.equals(sLastPrefetchedKey)) { sLastPrefetchedKey = curKey; prefetchNeighborColors(curIdx); }
        updateDiscColorForNowPlaying(cur, isPlaying);
        // Sync card play/pause/label state (only repaints small custom View; cheap)
        pushCardState();
    }

    private static String curKeyIgnore(String k) { return k != null ? k : ""; }
    private static long sSessionStartTs = 0L;
    private static long sSessionStartWall() { return sSessionStartTs == 0L ? 0L : sSessionStartTs; }
    private static String sLastArtist = "", sLastTitle = "";

    private static void addDislikeLocked(String prevKey, String prevTitle, String prevArtist) {
        if (prevKey != null && prevKey.length() > 1) sDislikes.add(prevKey);
        String ak = normText(prevArtist);
        if (ak.length() > 0) {
            Integer cur = sArtistPen.get(ak);
            sArtistPen.put(ak, Integer.valueOf((cur != null ? cur.intValue() : 0) + 1));
        }
        String tag = tagOf(prevTitle);
        Integer tc = sTagPen.get(tag);
        sTagPen.put(tag, Integer.valueOf((tc != null ? tc.intValue() : 0) + 1));
        // Also remove disliked key from future candidate allowance (it is excluded via sDislikes)
    }

    private static void loadPenIfNeeded() {
        synchronized (LOCK) {
            if (sPenLoaded) return;
            sPenLoaded = true;
            try {
                Context c = ctx();
                if (c == null) return;
                SharedPreferences sp = c.getSharedPreferences(SP_RADIO, Context.MODE_PRIVATE);
                JSONArray arr = new JSONArray(sp.getString("dislikes", "[]"));
                for (int i = 0; i < arr.length(); i++) {
                    String s = arr.optString(i, "");
                    if (s.length() > 0) sDislikes.add(s);
                }
                JSONObject am = new JSONObject(sp.getString("artistPen", "{}"));
                java.util.Iterator<String> ka = am.keys();
                while (ka.hasNext()) { String k = ka.next(); sArtistPen.put(k, Integer.valueOf(am.optInt(k, 0))); }
                JSONObject tm = new JSONObject(sp.getString("tagPen", "{}"));
                java.util.Iterator<String> kt = tm.keys();
                while (kt.hasNext()) { String k = kt.next(); sTagPen.put(k, Integer.valueOf(tm.optInt(k, 0))); }
            } catch (Throwable ignored) {}
        }
    }

    private static void persistPenLocked() {
        try {
            Context c = ctx();
            if (c == null) return;
            JSONArray arr = new JSONArray();
            int from = Math.max(0, sDislikes.size() - 600);
            int idx = 0;
            for (String s : sDislikes) { if (idx++ >= from) arr.put(s); }
            JSONObject am = new JSONObject();
            for (Map.Entry<String, Integer> e : sArtistPen.entrySet()) am.put(e.getKey(), e.getValue().intValue());
            JSONObject tm = new JSONObject();
            for (Map.Entry<String, Integer> e : sTagPen.entrySet()) tm.put(e.getKey(), e.getValue().intValue());
            c.getSharedPreferences(SP_RADIO, Context.MODE_PRIVATE).edit()
                    .putString("dislikes", arr.toString())
                    .putString("artistPen", am.toString())
                    .putString("tagPen", tm.toString())
                    .apply();
        } catch (Throwable ignored) {}
    }

    private static int artistPenalty(String artist) {
        loadPenIfNeeded();
        String ak = normText(artist);
        Integer v = sArtistPen.get(ak);
        return v != null ? v.intValue() : 0;
    }

    private static int tagPenalty(String tag) {
        loadPenIfNeeded();
        Integer v = sTagPen.get(tag);
        return v != null ? v.intValue() : 0;
    }

    private static void pushCardState() {
        try {
            Object player = playerController();
            boolean playing = sActive && (player != null ? isPlayingNow(player) : false);
            String line = (sSeedInitial != null && sSeedInitial.title.length() > 0)
                    ? (sSeedInitial.title + " - " + (sSeedInitial.artist != null ? sSeedInitial.artist : ""))
                    : "";
            PrivateRadioController.apply(sActive, playing, sBusy, line, sSeedColor);
        } catch (Throwable ignored) {}
    }

    // ---------------- Player / Probe reflection helpers ----------------

    private static Object sPlayerSvc, sPlayerObj;
    private static Method mProbeCurrent, mProbeQueue, mToMediaItem;

    private static Object playerController() {
        try {
            if (sPlayerObj != null) return sPlayerObj;
            Class<?> sc = Class.forName("btm.m.auraplayer.playback.PlaybackService");
            Object svc = sc.getField("H0").get(null);
            if (svc == null) return null;
            Field uf = svc.getClass().getField("u");
            Object p = uf.get(svc);
            if (p != null) sPlayerObj = p;
            return p;
        } catch (Throwable ignored) { return null; }
    }

    private static int playerIndex(Object player, List<TrackInfo> q) {
        try { Object r = player.getClass().getMethod("n0").invoke(player); if (r instanceof Integer) return ((Integer) r).intValue(); } catch (Throwable ignored) {}
        try { return q != null ? -1 : probeCurrent().index; } catch (Throwable ignored) { return -1; }
    }

    private static int playerCount(Object player, List<TrackInfo> q) {
        try { Object r = player.getClass().getMethod("P0").invoke(player); if (r instanceof Integer) return ((Integer) r).intValue(); } catch (Throwable ignored) {}
        try { return q != null && !q.isEmpty() ? q.size() : probeCurrent().count; } catch (Throwable ignored) { return 0; }
    }

    private static boolean isPlayingNow(Object player) {
        try { Object r = player.getClass().getMethod("h0").invoke(player); if (r instanceof Boolean) return ((Boolean) r).booleanValue(); } catch (Throwable ignored) {}
        try { TrackInfo ti = probeCurrent(); return ti != null && ti.playing; } catch (Throwable ignored) { return false; }
    }

    private static void playerPlay(Object player) {
        try { player.getClass().getMethod("V", boolean.class).invoke(player, Boolean.TRUE); }
        catch (Throwable t) { try { player.getClass().getMethod("j").invoke(player); } catch (Throwable ignored) {} }
    }

    private static void playerPause(Object player) {
        try { player.getClass().getMethod("V", boolean.class).invoke(player, Boolean.FALSE); } catch (Throwable ignored) {}
    }

    private static TrackInfo probeCurrent() {
        try {
            Class<?> pc = Class.forName("aurabuyfix.PlaybackProbe");
            if (mProbeCurrent == null) mProbeCurrent = pc.getMethod("current");
            Object t = mProbeCurrent.invoke(null);
            return trackInfoFromObj(t);
        } catch (Throwable ignored) { return null; }
    }

    private static String probeCurrentArtwork() {
        try {
            Class<?> pc = Class.forName("aurabuyfix.PlaybackProbe");
            if (mProbeCurrent == null) mProbeCurrent = pc.getMethod("current");
            Object t = mProbeCurrent.invoke(null);
            Object o = t.getClass().getField("artwork").get(t);
            return o instanceof String ? (String) o : "";
        } catch (Throwable ignored) { return ""; }
    }

    private static List<TrackInfo> queueTracks() {
        List<TrackInfo> out = new ArrayList<TrackInfo>();
        try {
            Class<?> pc = Class.forName("aurabuyfix.PlaybackProbe");
            if (mProbeQueue == null) mProbeQueue = pc.getMethod("queue");
            Object r = mProbeQueue.invoke(null);
            if (r instanceof List) {
                for (Object o : (List) r) {
                    TrackInfo ti = trackInfoFromObj(o);
                    if (ti != null) out.add(ti);
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static TrackInfo trackInfoFromObj(Object o) {
        if (o == null) return null;
        TrackInfo ti = new TrackInfo();
        try {
            Class<?> c = o.getClass();
            ti.id = strField(c, o, "id");
            ti.mid = strField(c, o, "mid");
            ti.title = strField(c, o, "title");
            ti.artist = strField(c, o, "artist");
            ti.sourceId = strField(c, o, "sourceId");
            Object k = fieldOrNull(c, "key");
            if (k != null) { Object v = ((Field) k).get(o); if (v instanceof String) ti.key = (String) v; }
            ti.dur = longField(c, o, "durationMs");
            ti.pos = longField(c, o, "positionMs");
            ti.playing = boolField(c, o, "playing");
            ti.index = intField(c, o, "index");
            ti.count = intField(c, o, "count");
        } catch (Throwable ignored) {}
        return ti;
    }

    private static Object fieldOrNull(Class<?> c, String n) {
        try { return c.getField(n); } catch (Throwable ignored) { return null; }
    }
    private static String strField(Class<?> c, Object o, String n) {
        try { Object v = c.getField(n).get(o); return v instanceof String ? (String) v : ""; } catch (Throwable ignored) { return ""; }
    }
    private static long longField(Class<?> c, Object o, String n) {
        try { return c.getField(n).getLong(o); } catch (Throwable ignored) { return 0L; }
    }
    private static boolean boolField(Class<?> c, Object o, String n) {
        try { return c.getField(n).getBoolean(o); } catch (Throwable ignored) { return false; }
    }
    private static int intField(Class<?> c, Object o, String n) {
        try { return c.getField(n).getInt(o); } catch (Throwable ignored) { return -1; }
    }

    // ---------------- Normalization, platform helpers & seed cover color ----------------

    private static boolean isDigits(String s) {
        if (s == null || s.length() == 0) return false;
        for (int i = 0; i < s.length(); i++) if (!Character.isDigit(s.charAt(i))) return false;
        return true;
    }

    private static String normText(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isLetterOrDigit(c)) sb.append(Character.toLowerCase(c));
        }
        return sb.toString();
    }

    private static String normKey(String title, String artist) {
        String t = normText(title), a = normText(artist);
        return t.length() == 0 ? "" : (t + "|" + a);
    }

    private static String platformFromSourceId(String sid) {
        String s = sid != null ? sid.toLowerCase(Locale.ROOT) : "";
        if (s.contains("qq")) return "qq";
        if (s.contains("kugou") || s.contains("kg")) return "kugou";
        return "netease";
    }

    private static String preferredPlatform() {
        try {
            TrackInfo ti = probeCurrent();
            if (ti != null && ti.sourceId.length() > 0) return platformFromSourceId(ti.sourceId);
        } catch (Throwable ignored) {}
        return "netease";
    }

    private static int platRank(String source, String pref) {
        if (source != null && source.equals(pref)) return 0;
        if ("netease".equals(source)) return 1;
        if ("qq".equals(source)) return 2;
        if ("kugou".equals(source)) return 3;
        return 4;
    }

private static void updateDiscColorForNowPlaying(TrackInfo cur, boolean isPlaying) {
        String art = probeCurrentArtwork();
        if (art != null && art.trim().length() > 0) {
            if (!art.equals(sLastSeenArt)) {
                sLastSeenArt = art;
                computeSeedColorAsync(art);
            }
        } else if (sSeedColor == null || !sActive) {
            // Only fall back to default warm orange when there is no current track artwork at all.
            sLastSeenArt = "";
            if (sSeedColor == null || sSeedColor.intValue() != 0xFFD89A6A) {
                sSeedColor = 0xFFD89A6A;
            }
        }
    }

    private static String sLastPrefetchedKey = "";

    /** Pre-warm dominant colors for adjacent queue tracks so vinyl swipe slide-in carries the next cover color right away. */
    private static void prefetchNeighborColors(int curIdx) {
        try {
            Class<?> pc = Class.forName("aurabuyfix.PlaybackProbe");
            Object r = pc.getMethod("queue").invoke(null);
            if (!(r instanceof List)) return;
            List list = (List) r;
            int n = list.size();
            if (n == 0) return;
            int idx = curIdx;
            if (idx < 0 || idx >= n) idx = 0;
            String[] targets = new String[4];
            int ti = 0;
            for (int off = 1; off <= 2; off++) {
                for (int s = 0; s < 2; s++) {
                    int j = s == 0 ? (idx + off) : (idx - off);
                    if (j >= 0 && j < n && ti < targets.length) {
                        Object item = list.get(j);
                        String art = item != null ? strField(item.getClass(), item, "artwork") : "";
                        if (art != null && art.trim().length() > 0) targets[ti++] = art.trim();
                    }
                }
            }
            for (int k = 0; k < ti; k++) prefetchArtColor(targets[k]);
        } catch (Throwable ignored) {}
    }

    private static void prefetchArtColor(final String artworkUrl) {
        try {
            if (artworkUrl == null || artworkUrl.length() == 0) return;
            final String urlStr = artworkUrl.startsWith("http://") ? "https://" + artworkUrl.substring(7) : artworkUrl;
            synchronized (sDiscColorCache) {
                if (sDiscColorCache.containsKey(urlStr)) return;
            }
            sIoPool.execute(new Runnable() {
                @Override public void run() {
                    HttpURLConnection conn = null;
                    try {
                        URL u = new URL(urlStr);
                        conn = (HttpURLConnection) u.openConnection();
                        conn.setConnectTimeout(4000);
                        conn.setReadTimeout(4000);
                        conn.setInstanceFollowRedirects(true);
                        conn.setRequestProperty("User-Agent", "Mozilla/5.0");
                        InputStream in = conn.getInputStream();
                        Bitmap bmp = BitmapFactory.decodeStream(in);
                        try { in.close(); } catch (Throwable ignored) {}
                        if (bmp != null) {
                            Integer color = dominantColor(bmp);
                            try { bmp.recycle(); } catch (Throwable ignored) {}
                            if (color != null) {
                                synchronized (sDiscColorCache) {
                                    if (sDiscColorCache.size() >= 48) sDiscColorCache.clear();
                                    sDiscColorCache.put(urlStr, color);
                                }
                            }
                        }
                    } catch (Throwable ignored) {} finally {
                        if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
                    }
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void computeSeedColorAsync(final String artworkUrl) {
        if (artworkUrl == null || artworkUrl.trim().length() == 0) return;
        final String rawUrl = artworkUrl.trim();
        final String urlStr = rawUrl.startsWith("http://") ? "https://" + rawUrl.substring(7) : rawUrl;
        sColorTargetArt = urlStr;
        synchronized (sDiscColorCache) {
            Integer cached = sDiscColorCache.get(urlStr);
            if (cached != null) {
                sSeedColor = cached;
                return;
            }
        }
        sIoPool.execute(new Runnable() {
            @Override public void run() {
                Integer color = null;
                HttpURLConnection conn = null;
                try {
                    URL u = new URL(urlStr);
                    conn = (HttpURLConnection) u.openConnection();
                    conn.setConnectTimeout(5000);
                    conn.setReadTimeout(5000);
                    conn.setInstanceFollowRedirects(true);
                    conn.setRequestProperty("User-Agent", "Mozilla/5.0");
                    InputStream in = conn.getInputStream();
                    Bitmap bmp = BitmapFactory.decodeStream(in);
                    try { in.close(); } catch (Throwable ignored) {}
                    if (bmp != null) {
                        color = dominantColor(bmp);
                        try { bmp.recycle(); } catch (Throwable ignored) {}
                    }
                } catch (Throwable ignored) {} finally {
                    if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
                }
                final Integer fc = color;
                if (fc != null) {
                    synchronized (sDiscColorCache) {
                        if (sDiscColorCache.size() >= 32) sDiscColorCache.clear();
                        sDiscColorCache.put(urlStr, fc);
                    }
                    ui(new Runnable() {
                        @Override public void run() {
                            if (urlStr.equals(sColorTargetArt)) {
                                sSeedColor = fc;
                                pushCardState();
                            }
                        }
                    });
                }
            }
        });
    }

    /** Plan §3.4: 12x12 saturation-weighted average then lift to HSL L~0.62 S~0.55. */
    private static int dominantColor(Bitmap src) {
        try {
            Bitmap small = Bitmap.createScaledBitmap(src, 12, 12, true);
            int r = 0, g = 0, b = 0, n = 0;
            int r2 = 0, g2 = 0, b2 = 0;
            for (int y = 0; y < 12; y++) {
                for (int x = 0; x < 12; x++) {
                    int c = small.getPixel(x, y);
                    int cr = Color.red(c), cg = Color.green(c), cb = Color.blue(c);
                    int mx = Math.max(cr, Math.max(cg, cb)), mn = Math.min(cr, Math.min(cg, cb));
                    r2 += cr; g2 += cg; b2 += cb;
                    if (mx - mn >= 24 && mx >= 60 && mx < 250) { r += cr; g += cg; b += cb; n++; }
                }
            }
            if (n == 0) { r = r2 / 144; g = g2 / 144; b = b2 / 144; }
            else { r /= n; g /= n; b /= n; }
            float[] hsl = rgbToHsl(r, g, b);
            hsl[1] = 0.55f;
            hsl[2] = 0.62f;
            return hslToRgb(hsl[0], hsl[1], hsl[2]);
        } catch (Throwable ignored) { return 0xFFD89A6A; }
    }

    private static float[] rgbToHsl(int r, int g, int b) {
        float rf = r / 255f, gf = g / 255f, bf = b / 255f;
        float max = Math.max(rf, Math.max(gf, bf)), min = Math.min(rf, Math.min(gf, bf));
        float h = 0f, s, l = (max + min) / 2f;
        if (max == min) { h = 0f; s = 0f; }
        else {
            float d = max - min;
            s = l > 0.5f ? d / (2f - max - min) : d / (max + min);
            if (max == rf) h = (gf - bf) / d + (gf < bf ? 6f : 0f);
            else if (max == gf) h = (bf - rf) / d + 2f;
            else h = (rf - gf) / d + 4f;
            h /= 6f;
        }
        return new float[]{h, s, l};
    }

    private static int hslToRgb(float h, float s, float l) {
        float c = (1f - Math.abs(2f * l - 1f)) * s;
        float hp = h * 6f;
        float x = c * (1f - Math.abs(hp % 2f - 1f));
        float r1, g1, b1;
        if (hp < 1f) { r1 = c; g1 = x; b1 = 0f; }
        else if (hp < 2f) { r1 = x; g1 = c; b1 = 0f; }
        else if (hp < 3f) { r1 = 0f; g1 = c; b1 = x; }
        else if (hp < 4f) { r1 = 0f; g1 = x; b1 = c; }
        else if (hp < 5f) { r1 = x; g1 = 0f; b1 = c; }
        else { r1 = c; g1 = 0f; b1 = x; }
        float m = l - c / 2f;
        int ri = Math.round((r1 + m) * 255f), gi = Math.round((g1 + m) * 255f), bi = Math.round((b1 + m) * 255f);
        return Color.rgb(Math.min(255, Math.max(0, ri)), Math.min(255, Math.max(0, gi)), Math.min(255, Math.max(0, bi)));
    }
}
