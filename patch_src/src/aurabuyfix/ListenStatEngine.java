package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/**
 * 听歌统计新聚合引擎：由 ReportData.compute 转发调用。
 * 新 SQLite 事件与 cutoff_ts 之前旧日志段互补拼接，统计总时长/次数/时段/歌手/歌曲/新发现/流派/词云。
 */
public final class ListenStatEngine {
    public static final class StatExtra {
        public int mode = 1;
        public int artistCount = 0;
        public int albumCount = 0;
        public int activeDays = 0;
        public long dailyAvg = 0L;         // 秒/活跃天
        public int newSongs = 0;
        public int newArtists = 0;
        public long totalSeconds = 0L;
        public int totalPlays = 0;
        public ArrayList<String[]> genreDetail = new ArrayList<String[]>(); // {label, countStr, secStr, pctStr}
        public ArrayList<long[]> slotDetail = new ArrayList<long[]>();       // 6 个 [count, seconds]
        public String mainTitle = "";
        public String mainValue = "";
        public String subText = "";
    }

    private static final WeakHashMap<Object, StatExtra> sByStats = new WeakHashMap<Object, StatExtra>();
    private static final HashMap<Integer, StatExtra> sByMode = new HashMap<Integer, StatExtra>();
    private static final HashMap<String, Field> sFieldCache = new HashMap<String, Field>();
    private static final Method[] sHostMethods = new Method[8];

    public static final class SlotMeta {
        public static final String[] NAMES = {"凌晨", "清晨", "上午", "午后", "傍晚", "夜晚"};
        public static final String[] RANGES = {"0:00–4:00", "4:00–8:00", "8:00–12:00", "12:00–16:00", "16:00–20:00", "20:00–24:00"};
    }

    public static StatExtra extraOf(Object ctrl) {
        try {
            Object st = getFieldQuiet(ctrl, "lastStats");
            if (st != null) {
                synchronized (sByStats) {
                    StatExtra e = sByStats.get(st);
                    if (e != null) return e;
                }
            }
            int mode = 1;
            Object rm = ctrl != null ? getFieldQuiet(ctrl, "rangeMode") : null;
            if (rm instanceof Number) mode = ((Number) rm).intValue();
            synchronized (sByMode) {
                StatExtra e = sByMode.get(Integer.valueOf(mode));
                if (e != null) return e;
            }
        } catch (Throwable ignored) {}
        // b4r3 fallback: build a usable StatExtra from lastStats so new UI cards never silently disappear.
        try {
            Object st = ctrl != null ? getFieldQuiet(ctrl, "lastStats") : null;
            if (st != null) {
                StatExtra ex = new StatExtra();
                int fMode = 1;
                Object rmF = getFieldQuiet(ctrl, "rangeMode");
                if (rmF instanceof Number) fMode = ((Number) rmF).intValue();
                ex.mode = fMode;
                Object ts = getFieldQuiet(st, "totalSeconds");
                if (ts instanceof Number) ex.totalSeconds = ((Number) ts).longValue();
                Object tp = getFieldQuiet(st, "totalPlays");
                if (tp instanceof Number) ex.totalPlays = ((Number) tp).intValue();
                Object ars = getFieldQuiet(st, "artists");
                if (ars instanceof List) ex.artistCount = ((List<?>) ars).size();
                int days = fMode == 1 ? 1 : (fMode == 2 ? 7 : 30);
                try {
                    java.util.Calendar cy = java.util.Calendar.getInstance();
                    if (fMode != 3) {
                        cy.setTimeInMillis(System.currentTimeMillis() - 4L * 3600L * 1000L);
                        int doy = cy.get(java.util.Calendar.DAY_OF_YEAR);
                        days = fMode == 2 ? Math.max(1, Math.min(7, doy)) : Math.max(1, doy);
                    } else {
                        days = Math.max(1, cy.get(java.util.Calendar.DAY_OF_YEAR) - 1);
                    }
                } catch (Throwable ignored) {}
                ex.activeDays = days;
                ex.dailyAvg = ex.totalSeconds / (long) Math.max(1, days);
                Object topS = getFieldQuiet(st, "topSongs");
                if (topS instanceof List) ex.newSongs = ((List<?>) topS).size();
                ex.newArtists = ex.artistCount;
                return ex;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static StatExtra forMode(int mode) {
        synchronized (sByMode) {
            StatExtra e = sByMode.get(Integer.valueOf(mode));
            if (e != null) return e;
        }
        return null;
    }

    public static Object compute(Context ctx, int mode) {
        try {
            if (ctx == null) return null;
            Context app = ctx.getApplicationContext();
            try { ListenStatTracker.start(app); } catch (Throwable ignored) {}
            long cutoffTs;
            try { cutoffTs = ListenStatTracker.cutoffTs(app); } catch (Throwable ignored) { cutoffTs = 0L; }
            long now = System.currentTimeMillis();
            long startMs, endMs;

            Calendar cal = Calendar.getInstance();
            cal.setTimeInMillis(now - 4L * 3600L * 1000L);
            cal.set(Calendar.HOUR_OF_DAY, 4);
            cal.set(Calendar.MINUTE, 0);
            cal.set(Calendar.SECOND, 0);
            cal.set(Calendar.MILLISECOND, 0);
            long dayStart4 = cal.getTimeInMillis();

            if (mode == 1) {
                startMs = dayStart4;
                endMs = dayStart4 + 86400000L;
            } else if (mode == 2) {
                startMs = dayStart4 - 6L * 86400000L;
                endMs = dayStart4 + 86400000L;
            } else {
                Calendar y = Calendar.getInstance();
                y.setTimeInMillis(now);
                y.set(Calendar.MONTH, 0);
                y.set(Calendar.DAY_OF_MONTH, 1);
                y.set(Calendar.HOUR_OF_DAY, 0);
                y.set(Calendar.MINUTE, 0);
                y.set(Calendar.SECOND, 0);
                y.set(Calendar.MILLISECOND, 0);
                startMs = y.getTimeInMillis();
                endMs = now + 60000L;
            }

            // 全局首次收听时间（旧日志 + 新 SQLite 全量，确保老歌不误判为「新发现」）
            Map<String, Long> firstSongTs = new HashMap<String, Long>();
            Map<String, Long> firstArtistTs = new HashMap<String, Long>();
            Map<String, String> artistDisplay = new HashMap<String, String>();

            // 1. 旧日志记录
            List<Object> legacyRecs = loadLegacyRecs(ctx);
            List<long[]> legacySlots = new ArrayList<long[]>(); // {ts, sec}
            List<String[]> legacySongMeta = new ArrayList<String[]>(); // {key, title, artist, artwork}
            List<Long> legacySongSec = new ArrayList<Long>();
            List<Long> legacySongPlay = new ArrayList<Long>();
            Set<String> activeArtistIdsInRange = new HashSet<String>();

            // 2. 新 SQLite 事件
            List<ListenStatStore.Ev> allNew;
            try { allNew = ListenStatStore.queryAll(app); } catch (Throwable ignored) { allNew = new ArrayList<ListenStatStore.Ev>(); }
            for (ListenStatStore.Ev e : allNew) {
                try {
                bumpMin(firstSongTs, e.songKey, e.ts);
                List<String> arts = artistsFromJson(e.artistsJson, e.artist);
                for (String a : arts) {
                    String an = StatDedupe.normBasic(a);
                    if (an.length() == 0) continue;
                    bumpMin(firstArtistTs, an, e.ts);
                    if (!artistDisplay.containsKey(an)) artistDisplay.put(an, a);
                }
            
                } catch (Throwable ignoredRec) {}
            }

            Map<String, Acc> songs = new LinkedHashMap<String, Acc>();
            Map<String, Acc> artists = new LinkedHashMap<String, Acc>();
            Set<String> albums = new HashSet<String>();
            Set<String> activeDays = new HashSet<String>();
            long[] slotCounts = new long[6];
            long[] slotSecs = new long[6];
            int totalPlays = 0;
            long totalSec = 0L;

            // 旧日志：全局 first_ts 扫描 + cutoff_ts 前区间聚合（旧口径 >=120s 过滤）
            if (legacyRecs != null) {
                for (Object r : legacyRecs) {
                try {
                    long ts = getLongField(r, "ts");
                    int playedSec = (int) getIntField(r, "playedSec");
                    int durSec = (int) getIntField(r, "durationSec");
                    String title = getStrField(r, "title");
                    String artist = getStrField(r, "artist");
                    String art = getStrField(r, "artwork");
                    if (ts <= 0L || title == null) continue;
                    String skey = StatDedupe.songKey(title, artist);
                    bumpMin(firstSongTs, skey, ts);
                    List<String> arts = StatDedupe.splitArtists(artist);
                    for (String a : arts) {
                        String an = StatDedupe.normBasic(a);
                        if (an.length() > 0) bumpMin(firstArtistTs, an, ts);
                    }
                    if (ts < startMs || ts >= endMs || ts >= cutoffTs || ts > now + 60000L) continue;
                    long sec = playedSec > 0 ? playedSec : Math.min((long) durSec, 600L);
                    if (sec < 120L) continue;
                    totalPlays++;
                    totalSec += sec;
                    int slot = slotOf(ts);
                    if (slot >= 0 && slot < 6) { slotCounts[slot]++; slotSecs[slot] += sec; }
                    activeDays.add(ListenStatStore.dateKeyOf(ts));
                    String ak = StatDedupe.normAlbumKey(title);
                    Acc sa = songs.get(skey);
                    if (sa == null) { sa = new Acc(); sa.key = skey; sa.title = title; sa.artist = artist; sa.artwork = art; songs.put(skey, sa); }
                    sa.plays++; sa.seconds += sec;
                    if (sa.artwork.length() == 0 && art != null) sa.artwork = art;
                    for (String a : arts) {
                        String an = StatDedupe.normBasic(a);
                        if (an.length() == 0) continue;
                        if (!artistDisplay.containsKey(an)) artistDisplay.put(an, a);
                        Acc aa = artists.get(an);
                        if (aa == null) { aa = new Acc(); aa.key = an; aa.title = a; artists.put(an, aa); }
                        aa.plays++; aa.seconds += sec;
                        activeArtistIdsInRange.add(an);
                    }
                    if (ak.length() > 0) albums.add(ak);
                
                } catch (Throwable ignoredRec) {}
            }
            }

            // 新事件聚合（>= cutoff_ts 且在本区间）
            for (ListenStatStore.Ev e : allNew) {
                try {
                if (e.ts < startMs || e.ts >= endMs || e.ts < cutoffTs || e.ts > now + 60000L) continue;
                if (e.listenedMs <= 0L || e.durMs <= 0L) continue;
                long sec = Math.max(1L, e.listenedMs / 1000L);
                totalPlays++;
                totalSec += sec;
                int slot = slotOf(e.ts);
                if (slot >= 0 && slot < 6) { slotCounts[slot]++; slotSecs[slot] += sec; }
                if (e.dateKey != null && e.dateKey.length() > 0) activeDays.add(e.dateKey);
                else activeDays.add(ListenStatStore.dateKeyOf(e.ts));
                Acc sa = songs.get(e.songKey);
                if (sa == null) { sa = new Acc(); sa.key = e.songKey; songs.put(e.songKey, sa); }
                if (e.title != null && e.title.length() > 0) sa.title = e.title;
                if (e.artist != null && e.artist.length() > 0) sa.artist = e.artist;
                if (e.artwork != null && e.artwork.length() > 0) sa.artwork = e.artwork;
                sa.plays++; sa.seconds += sec;

                String albK = StatDedupe.normAlbumKey(e.album);
                if (albK.length() > 0) albums.add(albK);
                List<String> arts = artistsFromJson(e.artistsJson, e.artist);
                for (String a : arts) {
                    String an = StatDedupe.normBasic(a);
                    if (an.length() == 0) continue;
                    if (!artistDisplay.containsKey(an)) artistDisplay.put(an, a);
                    Acc aa = artists.get(an);
                    if (aa == null) { aa = new Acc(); aa.key = an; aa.title = a; artists.put(an, aa); }
                    aa.plays++; aa.seconds += sec;
                    activeArtistIdsInRange.add(an);
                }
            
                } catch (Throwable ignoredRec) {}
            }

            int newSongs = 0;
            for (Acc sa : songs.values()) {
                Long ft = firstSongTs.get(sa.key);
                if (ft != null && ft >= startMs && ft < endMs) newSongs++;
            }
            int newArtists = 0;
            for (String an : activeArtistIdsInRange) {
                Long ft = firstArtistTs.get(an);
                if (ft != null && ft >= startMs && ft < endMs) newArtists++;
            }

            // 排序与构建 topSongs（最多 30 条）
            ArrayList<Acc> songList = new ArrayList<Acc>(songs.values());
            Collections.sort(songList, new Comparator<Acc>() {
                @Override public int compare(Acc a, Acc b) {
                    if (b.plays != a.plays) return b.plays < a.plays ? -1 : 1;
                    return Long.compare(b.seconds, a.seconds);
                }
            });
            ArrayList<Acc> artistList = new ArrayList<Acc>(artists.values());
            Collections.sort(artistList, new Comparator<Acc>() {
                @Override public int compare(Acc a, Acc b) {
                    if (b.seconds != a.seconds) return b.seconds < a.seconds ? -1 : 1;
                    return b.plays < a.plays ? -1 : 1;
                }
            });

            Class<?> statsCls = Class.forName("aurabuyfix.ReportData$Stats");
            Object stats = statsCls.getDeclaredConstructor().newInstance();
            Class<?> songAggCls = Class.forName("aurabuyfix.ReportData$SongAgg");
            Class<?> artistAggCls = Class.forName("aurabuyfix.ReportData$ArtistAgg");

            ArrayList<Object> topSongs = new ArrayList<Object>();
            int songCap = Math.min(30, songList.size());
            for (int i = 0; i < songCap; i++) {
                Acc sa = songList.get(i);
                Object obj;
                try { obj = songAggCls.getDeclaredConstructor().newInstance(); } catch (Throwable skipSong) { continue; }
                setFieldQuiet(obj, "title", sa.title != null ? sa.title : "");
                setFieldQuiet(obj, "artist", sa.artist != null ? sa.artist : "");
                setFieldQuiet(obj, "artwork", sa.artwork != null ? sa.artwork : "");
                setFieldQuiet(obj, "songKey", sa.key);
                setFieldQuiet(obj, "plays", Integer.valueOf(sa.plays));
                setFieldQuiet(obj, "seconds", Integer.valueOf((int) Math.min(Integer.MAX_VALUE, sa.seconds)));
                topSongs.add(obj);
            }

            ArrayList<Object> artistObjs = new ArrayList<Object>();
            int artistCap = Math.min(30, artistList.size());
            Method singerAvM = hostMethod("singerAvatarUrl", 0, String.class);
            Map memMidMap = null;
            try {
                Field mf = Class.forName("aurabuyfix.ReportData").getDeclaredField("memArtistMid");
                mf.setAccessible(true);
                Object mv = mf.get(null);
                if (mv instanceof Map) memMidMap = (Map) mv;
            } catch (Throwable ignored) {}
            android.content.SharedPreferences midSp = null;
            try { midSp = ctx.getSharedPreferences("aurareport_artist_mid", 0); } catch (Throwable ignored) {}
            ArrayList<String> missingNames = new ArrayList<String>();
            Set<String> missingSeen = new HashSet<String>();

            for (int i = 0; i < artistCap; i++) {
                Acc aa = artistList.get(i);
                Object obj;
                try { obj = artistAggCls.getDeclaredConstructor().newInstance(); } catch (Throwable skipArt) { continue; }
                String aname = aa.title != null ? aa.title : "";
                setFieldQuiet(obj, "name", aname);
                String mid = null;
                try {
                    if (memMidMap != null && memMidMap.containsKey(aname)) {
                        Object mv = memMidMap.get(aname);
                        if (mv instanceof String) mid = (String) mv;
                    }
                    if ((mid == null || mid.length() == 0) && midSp != null) mid = midSp.getString(aname, null);
                } catch (Throwable ignored) {}
                if (mid != null && mid.length() >= 10 && !mid.startsWith("?")) {
                    setFieldQuiet(obj, "mid", mid);
                    String av = "";
                    try { if (singerAvM != null) av = (String) singerAvM.invoke(null, mid); } catch (Throwable ignored) {}
                    setFieldQuiet(obj, "avatarUrl", av != null ? av : "");
                } else {
                    setFieldQuiet(obj, "mid", "");
                    setFieldQuiet(obj, "avatarUrl", "");
                    if (!missingSeen.contains(aname) && missingNames.size() < 20) {
                        missingSeen.add(aname);
                        missingNames.add(aname);
                    }
                }
                setFieldQuiet(obj, "plays", Integer.valueOf(aa.plays));
                setFieldQuiet(obj, "seconds", Integer.valueOf((int) Math.min(Integer.MAX_VALUE, aa.seconds)));
                float share = totalPlays > 0 ? ((float) aa.plays / (float) totalPlays) : 0f;
                setFieldQuiet(obj, "share", Float.valueOf(share));
                artistObjs.add(obj);
            }

            // Kick off host async singer-mid fetch for uncached artists so avatars appear once resolved.
            if (!missingNames.isEmpty()) {
                try {
                    Class<?> rdCls = Class.forName("aurabuyfix.ReportData");
                    Method fm = rdCls.getDeclaredMethod("startArtistFetch", Context.class, List.class, Map.class);
                    fm.setAccessible(true);
                    java.util.HashMap<String, Object> repMap = new java.util.HashMap<String, Object>();
                    for (String nm : missingNames) {
                        Object rep = null;
                        for (Object so : topSongs) {
                            Object sa = getFieldQuiet(so, "artist");
                            if (sa instanceof String && ((String) sa).contains(nm)) { rep = so; break; }
                        }
                        if (rep == null && !topSongs.isEmpty()) rep = topSongs.get(0);
                        if (rep != null) repMap.put(nm, rep);
                    }
                    Context appCtx = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
                    fm.invoke(null, appCtx, missingNames, repMap);
                } catch (Throwable ignored) {}
            }

            int peakSlot = -1;
            long bestSlot = 0L;
            for (int i = 0; i < 6; i++) {
                if (slotCounts[i] > bestSlot) { bestSlot = slotCounts[i]; peakSlot = i; }
            }

            setFieldQuiet(stats, "topSongs", topSongs);
            setFieldQuiet(stats, "artists", artistObjs);
            setFieldQuiet(stats, "words", new ArrayList<Object>());
            setFieldQuiet(stats, "genres", new ArrayList<String[]>());
            setFieldQuiet(stats, "genrePct", new ArrayList<Integer>());
            setFieldQuiet(stats, "slotCounts", slotCounts);
            setFieldQuiet(stats, "totalPlays", Integer.valueOf(totalPlays));
            setFieldQuiet(stats, "totalSeconds", Long.valueOf(totalSec));
            setFieldQuiet(stats, "uniqueSongs", Integer.valueOf(songList.size()));
            setFieldQuiet(stats, "peakSlot", Integer.valueOf(peakSlot));
            setFieldQuiet(stats, "rangeMode", Integer.valueOf(mode));
            setFieldQuiet(stats, "rangeStartMs", Long.valueOf(startMs));
            setFieldQuiet(stats, "topGenreLabel", "");
            setFieldQuiet(stats, "genreLoading", Boolean.FALSE);
            setFieldQuiet(stats, "lyricLoading", Boolean.FALSE);

            // 流派缓存 + 异步补全、歌词词云（复用宿主 ReportData 内部缓存与取数方法，失败静默留空列表）
            StatExtra extra = new StatExtra();
            extra.mode = mode;
            extra.artistCount = artists.size();
            extra.albumCount = albums.size();
            extra.activeDays = activeDays.size();
            extra.dailyAvg = extra.activeDays > 0 ? totalSec / (long) extra.activeDays : 0L;
            extra.newSongs = newSongs;
            extra.newArtists = newArtists;
            extra.totalSeconds = totalSec;
            extra.totalPlays = totalPlays;
            for (int i = 0; i < 6; i++) extra.slotDetail.add(new long[]{slotCounts[i], slotSecs[i]});

            // b4r3: publish extras to caches BEFORE genres/words/cleanStats so UI extras are available even if later steps fail.
            synchronized (sByStats) {
                sByStats.put(stats, extra);
            }
            synchronized (sByMode) {
                sByMode.put(Integer.valueOf(mode), extra);
            }

            populateGenresAndWords(ctx, app, stats, topSongs, extra);

            // 触发去「其他」清洗
            try { ReportPatch.cleanStats(stats); } catch (Throwable ignored) {}
            return stats;
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
            return null;
        }
    }

    private static void populateGenresAndWords(Context ctx, Context app, Object stats,
                                               ArrayList<Object> topSongs, StatExtra extra) {
        try {
            Class<?> rdCls = Class.forName("aurabuyfix.ReportData");
            ArrayList<String[]> genres = new ArrayList<String[]>();
            ArrayList<Integer> genrePct = new ArrayList<Integer>();
            Map<String, Integer> gCount = new LinkedHashMap<String, Integer>();
            Map<String, Integer> gSec = new LinkedHashMap<String, Integer>();
            int missing = 0;

            Method readGc = rdCls.getDeclaredMethod("readGenreCache", Context.class, List.class);
            readGc.setAccessible(true);
            Object gcObj = readGc.invoke(null, ctx, topSongs);
            Map<?, ?> gc = gcObj instanceof Map ? (Map<?, ?>) gcObj : Collections.emptyMap();

            int gTotal = 0;
            for (Object s : topSongs) {
                String key = String.valueOf(s.getClass().getMethod("key").invoke(s));
                Object gv = gc.get(key);
                String g = gv != null ? String.valueOf(gv) : "";
                int plays = ((Number) s.getClass().getField("plays").get(s)).intValue();
                int secs = ((Number) s.getClass().getField("seconds").get(s)).intValue();
                if (g.length() == 0 || "Other".equalsIgnoreCase(g) || "其他".equals(g)) {
                    if (g.length() == 0) missing++;
                    continue;
                }
                Integer prev = gCount.get(g);
                gCount.put(g, (prev != null ? prev.intValue() : 0) + plays);
                Integer ps = gSec.get(g);
                gSec.put(g, (ps != null ? ps.intValue() : 0) + secs);
                gTotal += plays;
            }
            List<Map.Entry<String, Integer>> entries = new ArrayList<Map.Entry<String, Integer>>(gCount.entrySet());
            Collections.sort(entries, new Comparator<Map.Entry<String, Integer>>() {
                @Override public int compare(Map.Entry<String, Integer> a, Map.Entry<String, Integer> b) {
                    return b.getValue().compareTo(a.getValue());
                }
            });
            int gCap = Math.min(6, entries.size());
            int topV = entries.isEmpty() ? 1 : Math.max(1, entries.get(0).getValue().intValue());
            int sumG = 0;
            for (int i = 0; i < gCap; i++) sumG += entries.get(i).getValue().intValue();
            sumG = Math.max(1, sumG);
            for (int i = 0; i < gCap; i++) {
                Map.Entry<String, Integer> en = entries.get(i);
                int v = en.getValue().intValue();
                int pct = Math.round(v * 100f / (float) sumG);
                int rel = Math.round(v * 100f / (float) topV);
                genres.add(new String[]{en.getKey(), String.valueOf(pct)});
                genrePct.add(Integer.valueOf(rel));
                extra.genreDetail.add(new String[]{en.getKey(), String.valueOf(v),
                        String.valueOf(gSec.get(en.getKey())), String.valueOf(pct)});
            }
            setFieldQuiet(stats, "genres", genres);
            setFieldQuiet(stats, "genrePct", genrePct);
            setFieldQuiet(stats, "topGenreLabel", genres.isEmpty() ? "" : genres.get(0)[0]);
            setFieldQuiet(stats, "genreLoading", Boolean.valueOf(missing > 0));
            if (missing > 0) {
                invokePrivate(rdCls, "startGenreFetch", new Class<?>[]{Context.class, List.class},
                        new Object[]{app, topSongs});
            }

            // 词云
            Field fMemLyric = rdCls.getDeclaredField("memLyrics");
            fMemLyric.setAccessible(true);
            Map<?, ?> memLyrics = (Map<?, ?>) fMemLyric.get(null);
            SharedPreferences lyricSp = ctx.getSharedPreferences("aurareport_lyrics", Context.MODE_PRIVATE);
            Method getDictM = rdCls.getDeclaredMethod("getDict", Context.class);
            getDictM.setAccessible(true);
            Set<?> dict = (Set<?>) getDictM.invoke(null, ctx);
            Method getTokM = rdCls.getDeclaredMethod("getTokensForLyric", Set.class, String.class, String.class);
            getTokM.setAccessible(true);
            Method buildTopM = rdCls.getDeclaredMethod("buildTopWords", Map.class, int.class);
            buildTopM.setAccessible(true);

            Map<String, Integer> tokens = new HashMap<String, Integer>();
            ArrayList<Object> lyricMissing = new ArrayList<Object>();
            int lim = Math.min(30, topSongs.size());
            for (int i = 0; i < lim; i++) {
                Object s = topSongs.get(i);
                String key = String.valueOf(s.getClass().getMethod("key").invoke(s));
                Object lv = memLyrics != null ? memLyrics.get(key) : null;
                String lyric = lv != null ? String.valueOf(lv) : lyricSp.getString(key, null);
                int plays = ((Number) s.getClass().getField("plays").get(s)).intValue();
                if (lyric != null && lyric.length() > 0 && !lyric.startsWith("?")) {
                    Object tokObj = getTokM.invoke(null, dict, key, lyric);
                    if (tokObj instanceof Map) {
                        for (Object eObj : ((Map<?, ?>) tokObj).entrySet()) {
                            Map.Entry<?, ?> en = (Map.Entry<?, ?>) eObj;
                            String w = String.valueOf(en.getKey());
                            int wv = ((Number) en.getValue()).intValue() * plays;
                            Integer old = tokens.get(w);
                            tokens.put(w, Integer.valueOf((old != null ? old.intValue() : 0) + wv));
                        }
                    }
                } else {
                    lyricMissing.add(s);
                }
            }
            Object wordsObj = buildTopM.invoke(null, tokens, Integer.valueOf(50));
            setFieldQuiet(stats, "words", wordsObj instanceof ArrayList ? wordsObj : new ArrayList<Object>());
            setFieldQuiet(stats, "lyricLoading", Boolean.valueOf(!lyricMissing.isEmpty()));
            if (!lyricMissing.isEmpty()) {
                invokePrivate(rdCls, "startLyricFetch", new Class<?>[]{Context.class, List.class},
                        new Object[]{app, lyricMissing});
            }
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
            try {
                if (getFieldQuiet(stats, "genres") == null) setFieldQuiet(stats, "genres", new ArrayList<String[]>());
                if (getFieldQuiet(stats, "genrePct") == null) setFieldQuiet(stats, "genrePct", new ArrayList<Integer>());
                if (getFieldQuiet(stats, "words") == null) setFieldQuiet(stats, "words", new ArrayList<Object>());
                setFieldQuiet(stats, "genreLoading", Boolean.FALSE);
                setFieldQuiet(stats, "lyricLoading", Boolean.FALSE);
            } catch (Throwable ignored) {}
        }
    }

    private static void invokePrivate(Class<?> cls, String name, Class<?>[] params, Object[] args) {
        try {
            Method m = cls.getDeclaredMethod(name, params);
            m.setAccessible(true);
            m.invoke(null, args);
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static Method hostMethod(String name, int idx, Class<?>... params) {
        try {
            if (sHostMethods[idx] == null) {
                Class<?> rdCls = Class.forName("aurabuyfix.ReportData");
                Method mm = null;
                try { mm = rdCls.getMethod(name, params); } catch (NoSuchMethodException e) { mm = rdCls.getDeclaredMethod(name, params); }
                if (mm != null) mm.setAccessible(true);
                sHostMethods[idx] = mm;
            }
            return sHostMethods[idx];
        } catch (Throwable t) {
            return null;
        }
    }

    private static List<Object> loadLegacyRecs(Context ctx) {
        try {
            Class<?> rdCls = Class.forName("aurabuyfix.ReportData");
            Method m = rdCls.getMethod("loadRecords", Context.class);
            Object r = m.invoke(null, ctx);
            if (r instanceof List) {
                List<?> src = (List<?>) r;
                List<Object> out = new ArrayList<Object>(src.size());
                out.addAll(src);
                return out;
            }
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
        return Collections.emptyList();
    }

    private static void bumpMin(Map<String, Long> map, String key, long ts) {
        if (key == null || key.length() == 0 || ts <= 0L) return;
        Long cur = map.get(key);
        if (cur == null || ts < cur.longValue()) map.put(key, Long.valueOf(ts));
    }

    private static int slotOf(long ts) {
        Calendar c = Calendar.getInstance();
        c.setTimeInMillis(ts);
        return c.get(Calendar.HOUR_OF_DAY) / 4;
    }

    private static List<String> artistsFromJson(String json, String fallback) {
        List<String> out = new ArrayList<String>();
        try {
            if (json != null && json.startsWith("[")) {
                org.json.JSONArray a = new org.json.JSONArray(json);
                for (int i = 0; i < a.length(); i++) {
                    String s = a.optString(i, "").trim();
                    if (s.length() > 0 && !out.contains(s)) out.add(s);
                }
            }
        } catch (Throwable ignored) {}
        if (out.isEmpty()) return StatDedupe.splitArtists(fallback);
        return out;
    }

    private static final class Acc {
        String key = "";
        String title = "";
        String artist = "";
        String artwork = "";
        int plays = 0;
        long seconds = 0L;
    }

    private static Object getFieldQuiet(Object target, String name) {
        if (target == null) return null;
        try {
            Field f = findField(target.getClass(), name);
            return f != null ? f.get(target) : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void setFieldQuiet(Object target, String name, Object val) {
        if (target == null) return;
        try {
            Field f = findField(target.getClass(), name);
            if (f != null) {
                if (f.getType() == int.class && val instanceof Long) {
                    f.set(target, Integer.valueOf(((Long) val).intValue()));
                } else {
                    f.set(target, val);
                }
            }
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static long getLongField(Object o, String n) {
        Object v = getFieldQuiet(o, n);
        return v instanceof Number ? ((Number) v).longValue() : 0L;
    }

    private static int getIntField(Object o, String n) {
        Object v = getFieldQuiet(o, n);
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }

    private static String getStrField(Object o, String n) {
        Object v = getFieldQuiet(o, n);
        return v != null ? String.valueOf(v) : "";
    }

    private static Field findField(Class<?> cls, String name) {
        String k = cls.getName() + "#" + name;
        synchronized (sFieldCache) {
            if (sFieldCache.containsKey(k)) return sFieldCache.get(k);
        }
        Field found = null;
        Class<?> c = cls;
        while (c != null) {
            try { found = c.getDeclaredField(name); found.setAccessible(true); break; }
            catch (NoSuchFieldException e) { c = c.getSuperclass(); }
        }
        synchronized (sFieldCache) { sFieldCache.put(k, found); }
        return found;
    }
}
