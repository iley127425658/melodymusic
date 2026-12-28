package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Artist & Album field toggles + missing-image cover placeholder (mod23).
 * All obfuscated app types are accessed via reflection and every hook is fail-open.
 */
public final class ArtistAlbumFx {
    private static final String TAG = "AuraArtistAlbumFx";
    private static final String PREF_FILE = "aura_artist_album_fx";

    public static final String K_ARTIST_BIO = "artist_bio";
    public static final String K_ARTIST_REGION = "artist_region";
    public static final String K_ARTIST_GENRE = "artist_genre";
    public static final String K_ARTIST_YEAR = "artist_year";
    public static final String K_ARTIST_COUNT = "artist_count";
    public static final String K_ALBUM_DATE = "album_date";
    public static final String K_ALBUM_GENRE = "album_genre";
    public static final String K_ALBUM_DURATION = "album_duration";
    public static final String K_ALBUM_LABEL = "album_label";
    public static final String K_ALBUM_COPY = "album_copy";
    public static final String K_PH_MODE = "ph_mode";

    private static volatile Context sCtx = null;
    private static volatile SharedPreferences sPrefs = null;

    // Page contexts
    private static volatile List<Object> sArtistSongs = null;
    private static volatile List<Object> sAlbumSongs = null;
    private static volatile String sArtistName = null;
    private static volatile String sAlbumTitle = null;
    private static volatile String sLogoUrl = null;
    private static volatile String sAlbumCopyright = null;

    // Big-cover ThreadLocal scope (only artist/album large covers wrapped by km0.l bridge)
    private static final ThreadLocal<int[]> sBigDepth = new ThreadLocal<int[]>() {
        @Override
        protected int[] initialValue() {
            return new int[1];
        }
    };
    private static final ThreadLocal<String> sBigLabel = new ThreadLocal<String>();

    // Genre async tag cache
    private static final Map<String, String> sGenreCache = new ConcurrentHashMap<String, String>();
    private static final Set<String> sGenreLoading = ConcurrentHashMap.newKeySet();
    private static final Map<Object, String> sPathCache = new HashMap<Object, String>();
    private static ExecutorService sGenreExecutor = null;
    private static volatile Object sGenreTickState = null;
    private static final String GENRE_NONE = "#NONE#";

    // Reflection caches
    private static boolean sInit = false;
    private static Method mRm2e0 = null;
    private static Method mKmM = null;
    private static Method mBh6i = null;
    private static Method mDk2u = null;
    private static Method mAn2f = null;
    private static Method mN74A0 = null;
    private static Method mNm2b = null;
    private static Method mComposerK = null;
    private static Object sHf4b = null;
    private static Object sContentScale = null;
    private static Object sLocalContext = null;

    private ArtistAlbumFx() {
    }

    private static Context appContext() {
        Context c = sCtx;
        if (c != null) return c;
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getDeclaredMethod("currentApplication");
            m.setAccessible(true);
            Object app = m.invoke(null);
            if (app instanceof Context) {
                c = ((Context) app).getApplicationContext();
                sCtx = c;
            }
        } catch (Throwable ignored) {
        }
        return c;
    }

    private static Context contextFromComposer(Object composer) {
        if (sCtx != null) return sCtx;
        try {
            ensureInit();
            if (mComposerK != null && sLocalContext != null) {
                Object v = mComposerK.invoke(composer, sLocalContext);
                if (v instanceof Context) {
                    sCtx = ((Context) v).getApplicationContext();
                    return sCtx;
                }
            }
        } catch (Throwable ignored) {
        }
        return appContext();
    }

    private static SharedPreferences prefs() {
        SharedPreferences p = sPrefs;
        if (p != null) return p;
        Context ctx = appContext();
        if (ctx != null) {
            p = ctx.getSharedPreferences(PREF_FILE, Context.MODE_PRIVATE);
            sPrefs = p;
        }
        return p;
    }

    public static boolean getPref(String key, boolean def) {
        try {
            SharedPreferences p = prefs();
            return p != null ? p.getBoolean(key, def) : def;
        } catch (Throwable t) {
            return def;
        }
    }

    public static void setPref(String key, boolean val) {
        try {
            SharedPreferences p = prefs();
            if (p != null) p.edit().putBoolean(key, val).apply();
        } catch (Throwable t) {
            Log.w(TAG, "setPref failed", t);
        }
    }

    public static int getPhMode() {
        try {
            SharedPreferences p = prefs();
            int m = p != null ? p.getInt(K_PH_MODE, 0) : 0;
            return m < 0 || m > 2 ? 0 : m;
        } catch (Throwable t) {
            return 0;
        }
    }

    public static void setPhMode(int mode) {
        try {
            if (mode < 0 || mode > 2) return;
            SharedPreferences p = prefs();
            if (p != null) p.edit().putInt(K_PH_MODE, mode).apply();
        } catch (Throwable t) {
            Log.w(TAG, "setPhMode failed", t);
        }
    }

    public static boolean showArtistBio() {
        return getPref(K_ARTIST_BIO, true);
    }

    private static synchronized void ensureInit() {
        if (sInit) return;
        try {
            Class<?> cRm2 = CRef.cls("rm2");
            mRm2e0 = cRm2.getMethod("e0", String.class, String.class);
            mRm2e0.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            Class<?> cKm0 = CRef.cls("km0");
            mKmM = cKm0.getMethod("m", String.class, String.class, CRef.cls("kf4"),
                    CRef.cls("yd2"), Integer.TYPE, Integer.TYPE);
            mKmM.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            Class<?> cKf4 = CRef.cls("kf4");
            mBh6i = CRef.cls("bh6").getMethod("i", cKf4, Float.TYPE);
            mBh6i.setAccessible(true);
            mDk2u = CRef.cls("dk2").getMethod("u", CRef.cls("yd2"), cKf4);
            mDk2u.setAccessible(true);
            sHf4b = CRef.cls("hf4").getField("b").get(null);
        } catch (Throwable ignored) {
        }
        try {
            mAn2f = CRef.cls("an2").getMethod("f",
                    String.class, CRef.cls("kf4"), Long.TYPE, Long.TYPE,
                    CRef.cls("wa2"), CRef.cls("ya2"), CRef.cls("ia2"), Long.TYPE,
                    CRef.cls("ez6"), Long.TYPE, Integer.TYPE, Boolean.TYPE,
                    Integer.TYPE, Integer.TYPE, CRef.cls("nc2"), CRef.cls("v27"),
                    CRef.cls("yd2"), Integer.TYPE, Integer.TYPE, Integer.TYPE);
            mAn2f.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            mN74A0 = CRef.cls("n74").getMethod("A0", Integer.TYPE);
            mN74A0.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            mNm2b = CRef.cls("nm2").getMethod("b", Object.class, String.class,
                    CRef.cls("kf4"), CRef.cls("nc2"), CRef.cls("nc2"), CRef.cls("z71"),
                    CRef.cls("yd2"), Integer.TYPE, Integer.TYPE);
            mNm2b.setAccessible(true);
            sContentScale = CRef.cls("y71").getField("c").get(null);
        } catch (Throwable ignored) {
        }
        try {
            mComposerK = CRef.cls("yd2").getMethod("k", CRef.cls("so5"));
            mComposerK.setAccessible(true);
            sLocalContext = CRef.cls("e9").getField("b").get(null);
        } catch (Throwable ignored) {
        }
        sInit = true;
    }

    private static Object findFieldValue(Object obj, String name) {
        if (obj == null) return null;
        Class<?> c = obj.getClass();
        while (c != null) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(obj);
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            } catch (Throwable t) {
                return null;
            }
        }
        return null;
    }

    private static String strField(Object obj, String name) {
        Object v = findFieldValue(obj, name);
        return v instanceof String ? (String) v : null;
    }

    @SuppressWarnings("unchecked")
    private static List<Object> listField(Object obj, String name) {
        Object v = findFieldValue(obj, name);
        return v instanceof List ? (List<Object>) v : null;
    }

    private static String loc(String key, String def) {
        try {
            ensureInit();
            if (mRm2e0 != null) {
                Object v = mRm2e0.invoke(null, key, def);
                if (v instanceof String) return (String) v;
            }
        } catch (Throwable ignored) {
        }
        return def;
    }

    // ---------------- Field toggle hooks ----------------

    public static boolean hideStat(String label) {
        try {
            if (label == null) return false;
            String l = label.trim();
            String low = l.toLowerCase(Locale.ROOT);
            if (!getPref(K_ARTIST_COUNT, true)) {
                if ("歌曲".equals(l) || "专辑".equals(l) || "歌曲数量".equals(l) || "专辑数量".equals(l)) {
                    return true;
                }
                if (l.equals(loc("song", "歌曲")) || l.equals(loc("albums", "专辑"))) return true;
                if ("song".equals(low) || "songs".equals(low) || "album".equals(low)
                        || "albums".equals(low) || "tracks".equals(low)) {
                    return true;
                }
            }
            if (!getPref(K_ALBUM_DATE, true)) {
                if ("发行时间".equals(l) || "发行日期".equals(l) || l.equals(loc("release_time", "发行时间"))) {
                    return true;
                }
                if ("release time".equals(low) || "release date".equals(low) || "release_time".equals(low)) {
                    return true;
                }
            }
            if (!getPref(K_ALBUM_LABEL, true)) {
                if ("发行公司".equals(l) || "唱片公司".equals(l) || l.equals(loc("record_label", "发行公司"))) {
                    return true;
                }
                if ("record label".equals(low) || "record company".equals(low) || "record_label".equals(low)) {
                    return true;
                }
            }
        } catch (Throwable t) {
            return false;
        }
        return false;
    }

    public static void onArtistPage(Object xi4, Object xw0) {
        try {
            String title = strField(xi4, "b");
            if (title != null && title.trim().length() > 0) sArtistName = title.trim();
            List<Object> songs = listField(xi4, "d");
            if (songs != null && !songs.isEmpty()) sArtistSongs = songs;
            if (songs == null || songs.isEmpty()) {
                songs = callSongsOfVm(xw0);
                if (songs != null && !songs.isEmpty()) sArtistSongs = songs;
            }
        } catch (Throwable ignored) {
        }
    }

    public static void onAlbumPage(Object xi4, String s1, String s2) {
        try {
            String title = strField(xi4, "b");
            if (title != null && title.trim().length() > 0) sAlbumTitle = title.trim();
            List<Object> songs = listField(xi4, "d");
            if (songs != null && !songs.isEmpty()) sAlbumSongs = songs;
            if (looksLikeCopyright(s1)) sAlbumCopyright = s1.trim();
            if (looksLikeCopyright(s2)) sAlbumCopyright = s2.trim();
        } catch (Throwable ignored) {
        }
    }

    public static void onCollectionPage(Object xi4, String logoUrl, String s10, String s11, Object xw0) {
        try {
            String key = strField(xi4, "a");
            String title = strField(xi4, "b");
            boolean isArtist = key != null && (key.startsWith("artist:") || key.startsWith("cloud:artist:"));
            List<Object> songs = listField(xi4, "d");
            if (songs == null || songs.isEmpty()) songs = callSongsOfVm(xw0);
            if (isArtist) {
                if (title != null && title.trim().length() > 0) sArtistName = title.trim();
                if (songs != null && !songs.isEmpty()) sArtistSongs = songs;
            } else {
                if (title != null && title.trim().length() > 0) sAlbumTitle = title.trim();
                if (songs != null && !songs.isEmpty()) sAlbumSongs = songs;
            }
            if (logoUrl != null && logoUrl.trim().length() > 0 && !logoUrl.startsWith("/")) {
                sLogoUrl = logoUrl.trim();
            }
            if (looksLikeCopyright(s11)) sAlbumCopyright = s11.trim();
            if (sAlbumCopyright == null && looksLikeCopyright(s10)) sAlbumCopyright = s10.trim();
        } catch (Throwable ignored) {
        }
    }

    @SuppressWarnings("unchecked")
    private static List<Object> callSongsOfVm(Object vm) {
        if (vm == null) return null;
        try {
            Method m = vm.getClass().getMethod("j");
            m.setAccessible(true);
            Object r = m.invoke(vm);
            return r instanceof List ? (List<Object>) r : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean looksLikeCopyright(String s) {
        if (s == null) return false;
        String t = s.trim();
        if (t.length() < 4 || t.length() > 180) return false;
        if (t.startsWith("http://") || t.startsWith("https://") || t.startsWith("/")) return false;
        String low = t.toLowerCase(Locale.ROOT);
        return t.indexOf('©') >= 0 || t.indexOf('℗') >= 0 || t.contains("版权")
                || low.contains("copyright") || low.contains("all rights");
    }

    private static void noteRk0Context(Object rk0Self) {
        try {
            Object lm0 = findFieldValue(rk0Self, "i");
            List<Object> songs = listField(rk0Self, "j");
            String copy = strField(rk0Self, "l");
            if (songs != null && !songs.isEmpty()) sAlbumSongs = songs;
            if (copy != null && copy.trim().length() > 0 && !copy.startsWith("http")) {
                sAlbumCopyright = copy.trim();
            }
            String artist = strField(lm0, "b");
            if (artist != null && artist.trim().length() > 0) {
                if (sArtistName == null) sArtistName = artist.trim();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void ensureGenreState() {
        try {
            if (sGenreTickState == null) {
                sGenreTickState = CRef.mutableState(Integer.valueOf(0));
            }
            // Subscribe current composition to genre cache updates
            CRef.stGet(sGenreTickState);
        } catch (Throwable ignored) {
        }
    }

    private static String yearOf(Object lm0, List<Object> songs) {
        try {
            Object cObj = findFieldValue(lm0, "c");
            if (cObj instanceof Number) {
                long c = ((Number) cObj).longValue();
                if (c >= 1900 && c <= 2200) return String.valueOf(c);
                long ms = c;
                if (c > 10000000000L && c < 100000000000L) ms = c * 1000L;
                if (ms > 100000000000L) {
                    int y = Integer.parseInt(new SimpleDateFormat("yyyy", Locale.US).format(new Date(ms)));
                    if (y > 1900) return String.valueOf(y);
                }
            }
        } catch (Throwable ignored) {
        }
        int minY = Integer.MAX_VALUE;
        if (songs != null) {
            int n = Math.min(songs.size(), 120);
            for (int i = 0; i < n; i++) {
                Object yObj = findFieldValue(songs.get(i), "o");
                if (yObj instanceof Number) {
                    int y = ((Number) yObj).intValue();
                    if (y > 1900 && y <= 2100 && y < minY) minY = y;
                }
            }
        }
        return minY != Integer.MAX_VALUE ? String.valueOf(minY) : null;
    }

    private static String regionOf(Object lm0, Object gk0Self) {
        String id = strField(lm0, "h");
        if (id == null || id.trim().length() == 0) id = strField(gk0Self, "l");
        if (id == null) return null;
        String[] tokens = {
                "中国内地", "中国大陆", "中国港台", "中国台湾", "中国香港", "中国澳门",
                "内地", "大陆", "港台", "香港", "澳门", "台湾",
                "欧美", "美国", "英国", "加拿大", "澳洲",
                "日韩", "日本", "韩国", "东南亚", "新加坡", "马来西亚",
                "华语", "中国"
        };
        for (String t : tokens) {
            if (id.contains(t)) return t;
        }
        return null;
    }

    private static String durationText(List<Object> songs) {
        if (songs == null || songs.isEmpty()) return null;
        long total = 0L;
        for (int i = 0; i < songs.size(); i++) {
            Object g = findFieldValue(songs.get(i), "g");
            if (g instanceof Number) {
                long ms = ((Number) g).longValue();
                if (ms > 0 && ms < 24L * 3600 * 1000) total += ms;
            }
        }
        if (total < 1000L) return null;
        long mins = total / 60000L;
        long hours = mins / 60L;
        long remM = mins % 60L;
        if (hours > 0) return remM > 0 ? (hours + " 小时 " + remM + " 分钟") : (hours + " 小时");
        return Math.max(1L, mins) + " 分钟";
    }

    private static void drawStatRow(Object composer, int groupKey, final String label, final String value) throws Throwable {
        if (composer == null || label == null || value == null || value.trim().length() == 0) return;
        final Object comp = composer;
        CRef.group(composer, groupKey, new CRef.Body() {
            @Override
            public void run() throws Throwable {
                try {
                    ensureInit();
                    if (mKmM == null || mDk2u == null || mBh6i == null || sHf4b == null) return;
                    Object spMod = mBh6i.invoke(null, sHf4b, Float.valueOf(10.0f));
                    mDk2u.invoke(null, comp, spMod);
                    mKmM.invoke(null, label, value.trim(), null, comp, Integer.valueOf(0), Integer.valueOf(4));
                } catch (Throwable t) {
                    Log.w(TAG, "stat row draw skipped: " + label, t);
                }
            }
        });
    }

    public static void appendArtistExtraFields(Object gk0Self, Object composer) {
        if (composer == null) return;
        try {
            if (!CRef.cls("yd2").isInstance(composer)) return;
        } catch (Throwable t) {
            return;
        }
        try {
            ensureInit();
            Object lm0 = findFieldValue(gk0Self, "r");
            Object vm = findFieldValue(gk0Self, "q");
            List<Object> songs = callSongsOfVm(vm);
            if (songs != null && !songs.isEmpty()) sArtistSongs = songs;
            else songs = sArtistSongs;
            String artistName = strField(lm0, "b");
            if (artistName == null || artistName.trim().length() == 0) artistName = strField(gk0Self, "i");
            if (artistName != null && artistName.trim().length() > 0) sArtistName = artistName.trim();

            ensureGenreState();
            if (getPref(K_ARTIST_REGION, true)) {
                String region = regionOf(lm0, gk0Self);
                if (region != null) drawStatRow(composer, 0x51a0111, "地区", region);
            }
            if (getPref(K_ARTIST_GENRE, true)) {
                String genre = genreOf(songs, "artist:" + String.valueOf(sArtistName));
                if (genre != null) drawStatRow(composer, 0x51a0112, "风格", genre);
            }
            if (getPref(K_ARTIST_YEAR, true)) {
                String year = yearOf(lm0, songs);
                if (year != null) drawStatRow(composer, 0x51a0113, "出道年份", year);
            }
        } catch (Throwable t) {
            Log.w(TAG, "appendArtistExtraFields skipped", t);
        }
    }

    public static void appendAlbumExtraFields(Object composer, Object lm0Arg) {
        if (composer == null) return;
        try {
            if (!CRef.cls("yd2").isInstance(composer)) return;
        } catch (Throwable t) {
            return;
        }
        try {
            ensureInit();
            ensureGenreState();
            List<Object> songs = sAlbumSongs;
            // Genre row added in release-info card; date/company handled by native km0.m rows (hideStat),
            // duration & copyright already native lines in rk0 filtered by filterReleaseLine1/2.
            if (getPref(K_ALBUM_GENRE, true)) {
                String key = "album:" + String.valueOf(sAlbumTitle) + ":" + (lm0Arg != null ? String.valueOf(findFieldValue(lm0Arg, "c")) : "");
                String genre = genreOf(songs, key);
                if (genre != null) drawStatRow(composer, 0x51a0211, "曲风", genre);
            }
        } catch (Throwable t) {
            Log.w(TAG, "appendAlbumExtraFields skipped", t);
        }
    }

    private static boolean isDurationPart(String t) {
        if (t == null) return false;
        String low = t.toLowerCase(Locale.ROOT);
        return low.contains("分钟") || low.contains("小时") || low.contains("min") || low.contains("hr");
    }

    public static String filterReleaseLine1(String s, Object rk0Self) {
        try {
            noteRk0Context(rk0Self);
            List<String> kept = new ArrayList<String>();
            if (s != null && s.trim().length() > 0) {
                String[] parts = s.split(", ", -1);
                for (String p : parts) {
                    String t = p.trim();
                    if (t.length() == 0) continue;
                    if (isDurationPart(t)) {
                        if (getPref(K_ALBUM_DURATION, true)) kept.add(t);
                    } else {
                        if (getPref(K_ALBUM_DATE, true)) kept.add(t);
                    }
                }
            } else {
                return s;
            }
            if (kept.isEmpty()) return null;
            StringBuilder sb = new StringBuilder();
            for (String p : kept) {
                if (sb.length() > 0) sb.append(", ");
                sb.append(p);
            }
            return sb.toString();
        } catch (Throwable t) {
            return s;
        }
    }

    public static String filterReleaseLine2(String s, Object rk0Self) {
        try {
            noteRk0Context(rk0Self);
            String rawCopy = strField(rk0Self, "l");
            if (rawCopy == null || rawCopy.trim().length() == 0) rawCopy = sAlbumCopyright;
            if (getPref(K_ALBUM_COPY, true) && rawCopy != null && rawCopy.trim().length() > 0) {
                String c = rawCopy.trim();
                if (!c.startsWith("http") && c.length() <= 180) return c;
            }
            Object lm0 = findFieldValue(rk0Self, "i");
            String company = strField(lm0, "d");
            if (company == null || company.trim().length() == 0) {
                // Fallback: use original line 2 only if label is on and it looks like company text
                return null;
            }
            if (getPref(K_ALBUM_LABEL, true)) {
                return loc("record_label", "发行公司") + ": " + company.trim();
            }
            return null;
        } catch (Throwable t) {
            return s;
        }
    }

    // ---------------- Genre via local audio tags (org.jaudiotagger reflection) ----------------

    private static String findLocalPath(Object song) {
        if (song == null) return null;
        synchronized (sPathCache) {
            if (sPathCache.containsKey(song)) return sPathCache.get(song);
        }
        String found = null;
        try {
            Field[] fields = song.getClass().getDeclaredFields();
            List<String> candidates = new ArrayList<String>();
            for (Field f : fields) {
                if (f.getType() != String.class) continue;
                try {
                    f.setAccessible(true);
                    Object v = f.get(song);
                    if (v instanceof String) candidates.add((String) v);
                } catch (Throwable ignored) {
                }
            }
            for (String raw : candidates) {
                if (raw == null || raw.length() < 4) continue;
                String p = raw.startsWith("file://") ? raw.substring(7) : raw;
                if (p.startsWith("/")) {
                    File f = new File(p);
                    if (f.isFile() && f.canRead()) {
                        found = p;
                        break;
                    }
                }
            }
            if (found == null) {
                for (String raw : candidates) {
                    if (raw == null) continue;
                    String low = raw.toLowerCase(Locale.ROOT);
                    if ((low.endsWith(".mp3") || low.endsWith(".flac") || low.endsWith(".m4a")
                            || low.endsWith(".wav") || low.endsWith(".ogg") || low.endsWith(".ape")) && !raw.contains("://")) {
                        String base = raw.startsWith("/") ? raw : "/storage/emulated/0/" + raw;
                        File f = new File(base);
                        if (f.isFile() && f.canRead()) {
                            found = base;
                            break;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        synchronized (sPathCache) {
            if (sPathCache.size() > 600) sPathCache.clear();
            sPathCache.put(song, found);
        }
        return found;
    }

    private static String genreOf(List<Object> songs, String keySeed) {
        if (songs == null || songs.isEmpty()) return null;
        List<String> paths = new ArrayList<String>();
        int limit = Math.min(songs.size(), 14);
        for (int i = 0; i < limit && paths.size() < 8; i++) {
            String p = findLocalPath(songs.get(i));
            if (p != null) paths.add(p);
        }
        if (paths.isEmpty()) return null;
        final String cacheKey = keySeed + "#" + paths.hashCode();
        String cached = sGenreCache.get(cacheKey);
        if (cached != null) return GENRE_NONE.equals(cached) ? null : cached;

        if (sGenreLoading.add(cacheKey)) {
            try {
                if (sGenreExecutor == null) {
                    sGenreExecutor = Executors.newSingleThreadExecutor(new ThreadFactory() {
                        @Override
                        public Thread newThread(Runnable r) {
                            Thread t = new Thread(r, "AuraGenreTagReader");
                            t.setDaemon(true);
                            return t;
                        }
                    });
                }
                final List<String> pathsFinal = new ArrayList<String>(paths);
                sGenreExecutor.execute(new Runnable() {
                    @Override
                    public void run() {
                        String result = null;
                        try {
                            result = readGenres(pathsFinal);
                        } catch (Throwable ignored) {
                        }
                        sGenreCache.put(cacheKey, result == null || result.length() == 0 ? GENRE_NONE : result);
                        sGenreLoading.remove(cacheKey);
                        try {
                            if (sGenreTickState != null) {
                                Object cur = CRef.stGet(sGenreTickState);
                                int n = cur instanceof Number ? ((Number) cur).intValue() : 0;
                                CRef.stSet(sGenreTickState, Integer.valueOf(n + 1));
                            }
                        } catch (Throwable ignored) {
                        }
                    }
                });
            } catch (Throwable t) {
                sGenreLoading.remove(cacheKey);
            }
        }
        return null;
    }

    private static String readGenres(List<String> paths) {
        try {
            Class<?> audioFileIo = Class.forName("org.jaudiotagger.audio.AudioFileIO");
            Method mRead = audioFileIo.getMethod("read", File.class);
            Class<?> fieldKeyCls = Class.forName("org.jaudiotagger.tag.FieldKey");
            Object genreKey = fieldKeyCls.getField("GENRE").get(null);
            Map<String, Integer> counts = new HashMap<String, Integer>();
            List<String> firstOrder = new ArrayList<String>();
            for (String p : paths) {
                try {
                    File f = new File(p);
                    if (!f.isFile()) continue;
                    Object af = mRead.invoke(null, f);
                    if (af == null) continue;
                    Method mGetTag = af.getClass().getMethod("getTag");
                    mGetTag.setAccessible(true);
                    Object tag = mGetTag.invoke(af);
                    if (tag == null) continue;
                    Method mGetFirst = tag.getClass().getMethod("getFirst", fieldKeyCls);
                    mGetFirst.setAccessible(true);
                    Object val = mGetFirst.invoke(tag, genreKey);
                    String g = cleanGenre(val == null ? null : String.valueOf(val));
                    if (g != null) {
                        Integer c = counts.get(g);
                        counts.put(g, c == null ? 1 : c + 1);
                        if (!firstOrder.contains(g)) firstOrder.add(g);
                    }
                } catch (Throwable ignored) {
                }
            }
            String best = null;
            int bestN = 0;
            for (String g : firstOrder) {
                int n = counts.get(g).intValue();
                if (n > bestN) {
                    bestN = n;
                    best = g;
                }
            }
            return best;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String cleanGenre(String raw) {
        if (raw == null) return null;
        String s = raw.trim();
        if (s.startsWith("[") && s.endsWith("]") && s.length() > 2) s = s.substring(1, s.length() - 1).trim();
        if ((s.startsWith("\"") && s.endsWith("\"")) || (s.startsWith("'") && s.endsWith("'"))) {
            if (s.length() > 2) s = s.substring(1, s.length() - 1).trim();
        }
        int comma = s.indexOf(',');
        if (comma > 0) s = s.substring(0, comma).trim();
        if (s.length() == 0 || s.length() > 30) return null;
        return s;
    }

    // ---------------- Big cover placeholder (km0.l scope + tk3 placeholder hook) ----------------

    public static void enterBigCover(String label, Object composer) {
        try {
            int[] d = sBigDepth.get();
            d[0] = d[0] + 1;
            if (label != null && label.trim().length() > 0) sBigLabel.set(label.trim());
            contextFromComposer(composer);
        } catch (Throwable ignored) {
        }
    }

    public static void leaveBigCover() {
        try {
            int[] d = sBigDepth.get();
            d[0] = Math.max(0, d[0] - 1);
        } catch (Throwable ignored) {
        }
    }

    private static long fontSp(int sp) {
        try {
            ensureInit();
            if (mN74A0 != null) {
                Object r = mN74A0.invoke(null, Integer.valueOf(sp));
                if (r instanceof Long) return ((Long) r).longValue();
            }
        } catch (Throwable ignored) {
        }
        return 28L * 64L;
    }

    private static void callAn2(String s, Object kf4, long color, long fontSize,
                                Object wa2, Object ya2, Object ia2, long letterSpacing,
                                Object ez6, long lineHeight, int i1, boolean z1, int i2, int i3,
                                Object nc2, Object v27, Object yd2, int i4, int i5, int i6) {
        try {
            ensureInit();
            if (mAn2f != null) {
                mAn2f.invoke(null, s, kf4, Long.valueOf(color), Long.valueOf(fontSize), wa2, ya2, ia2,
                        Long.valueOf(letterSpacing), ez6, Long.valueOf(lineHeight), Integer.valueOf(i1),
                        Boolean.valueOf(z1), Integer.valueOf(i2), Integer.valueOf(i3), nc2, v27, yd2,
                        Integer.valueOf(i4), Integer.valueOf(i5), Integer.valueOf(i6));
            }
        } catch (Throwable t) {
            Log.w(TAG, "an2.f fallback failed", t);
        }
    }

    private static String firstLetter(String s) {
        if (s == null) return "A";
        String t = s.trim();
        // Strip common leading symbols/brackets
        for (int i = 0; i < t.length(); i++) {
            char ch = t.charAt(i);
            if (Character.isLetterOrDigit(ch)) {
                return String.valueOf(Character.toUpperCase(ch));
            }
            if (ch >= 0x2E80 && ch <= 0x9FFF) return String.valueOf(ch);
        }
        return t.length() > 0 ? t.substring(0, 1) : "A";
    }

    public static void placeholderDraw(String s, Object kf4, long j1, long j2, Object o1, Object o2, Object o3,
                                       long j3, Object o4, long j4, int i1, boolean z1, int i2, int i3,
                                       Object nc2, Object v27, Object yd2, int i4, int i5, int i6) {
        boolean inScope = false;
        try {
            inScope = sBigDepth.get()[0] > 0;
        } catch (Throwable ignored) {
        }
        if (!inScope) {
            callAn2(s, kf4, j1, j2, o1, o2, o3, j3, o4, j4, i1, z1, i2, i3, nc2, v27, yd2, i4, i5, i6);
            return;
        }

        String label = sBigLabel.get();
        if (label == null || label.trim().length() == 0) label = sArtistName != null ? sArtistName : sAlbumTitle;
        int mode = getPhMode();

        if (mode == 1) {
            String initial = firstLetter(label);
            // Clear default-fontSize mask bit (0x2) so custom 64sp size is honored
            callAn2(initial, kf4, j1, fontSp(64), o1, o2, o3, j3, o4, j4, i1, z1, i2, i3, nc2, v27, yd2, i4 & ~2, i5, i6);
            return;
        }

        if (mode == 2) {
            // 歌手艺术字: render artist/collection name in large display type (never fails on missing image)
            String name = (label != null && label.trim().length() > 0) ? label.trim() : "Artist";
            int maxChars = name.codePointCount(0, name.length()) > 10 ? 10 : name.length();
            if (name.codePointCount(0, name.length()) > 10) {
                name = name.substring(0, name.offsetByCodePoints(0, 9)) + "…";
            }
            callAn2(name, kf4, j1, fontSp(32), o1, o2, o3, j3, o4, j4, i1, z1, i2, i3, nc2, v27, yd2, i4 & ~2, i5, i6);
            return;
        }

        // mode == 0: 默认剪影 (rendered silhouette icon PNG through native image loader)
        try {
            ensureInit();
            Context ctx = contextFromComposer(yd2);
            if (ctx == null || mNm2b == null || sHf4b == null || sContentScale == null) {
                throw new IllegalStateException("context/loader unavailable");
            }
            // Semi-transparent light silhouette works on both gradient placeholder backgrounds and dark/light themes
            int tint = 0xB8FFFFFF;
            File png = getOrCreateSilhouette(ctx, tint);
            mNm2b.invoke(null, png, label != null ? label : "placeholder", sHf4b, null, null, sContentScale, yd2,
                    Integer.valueOf(0), Integer.valueOf(256));
            return;
        } catch (Throwable t) {
            // Never leave a broken/blank cover on unexpected failure
            callAn2(s, kf4, j1, j2, o1, o2, o3, j3, o4, j4, i1, z1, i2, i3, nc2, v27, yd2, i4, i5, i6);
        }
    }

    private static synchronized File getOrCreateSilhouette(Context ctx, int tint) throws Throwable {
        File out = new File(ctx.getCacheDir(), "aura_silhouette_" + Integer.toHexString(tint) + ".png");
        if (out.isFile() && out.length() > 500) return out;
        final int S = 600;
        Bitmap bmp = Bitmap.createBitmap(S, S, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(tint);
        p.setStyle(Paint.Style.FILL);

        // Soft backing disc (subtle alpha) for depth
        Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        bg.setColor((tint & 0x00FFFFFF) | 0x24000000);
        canvas.drawCircle(S * 0.5f, S * 0.5f, S * 0.44f, bg);

        // Head
        canvas.drawCircle(S * 0.5f, S * 0.36f, S * 0.14f, p);

        // Shoulders bust
        Path bust = new Path();
        bust.moveTo(S * 0.22f, S * 0.80f);
        bust.cubicTo(S * 0.22f, S * 0.64f, S * 0.35f, S * 0.56f, S * 0.43f, S * 0.55f);
        bust.lineTo(S * 0.57f, S * 0.55f);
        bust.cubicTo(S * 0.65f, S * 0.56f, S * 0.78f, S * 0.64f, S * 0.78f, S * 0.80f);
        bust.close();
        canvas.drawPath(bust, p);

        FileOutputStream fos = new FileOutputStream(out);
        try {
            bmp.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.flush();
        } finally {
            try {
                fos.close();
            } catch (Throwable ignored) {
            }
            bmp.recycle();
        }
        return out;
    }
}
