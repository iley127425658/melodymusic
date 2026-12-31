package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.view.inputmethod.InputMethodManager;

import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * B: External system share (ACTION_SEND text/plain) direct open/play.
 * Only whitelist hosts are ever contacted over network. No clipboard / paste recognition.
 */
public final class ShareLinkIn {
    private ShareLinkIn() {}

    private static final Pattern P_URL = Pattern.compile("https?://[A-Za-z0-9._~:/?#@!$&'()*+,;=%\\[\\]-]+");
    private static final Pattern P_32HEX = Pattern.compile("hash=([0-9a-fA-F]{32})", Pattern.CASE_INSENSITIVE);
    private static final Pattern P_LIVE = Pattern.compile("(?i)(?<![a-z0-9])live(?![a-z0-9])|现场");
    private static final Pattern P_BAD_VER = Pattern.compile("(?i)(翻唱|(?<![a-z])cover(?![a-z])|伴奏|纯音乐|无人声|instrumental|(?<![a-z0-9])dj(?![a-z0-9])|dj版|加速|降速|变速|铃声|30秒|片段)");
    private static final Pattern P_TITLE_BRACKET = Pattern.compile("[（(【\\[][^）)\\]】]*[）)\\]】]");

    private static final String[] WHITE_EXACT = {"music.163.com"};
    private static final String[][] WHITE_SUFFIX = {
            {"y.qq.com"}, {"163cn.tv"}, {"kugou.com"}
    };

    private static WeakReference<Activity> sActRef;
    private static String sLastFp = "";
    private static long sLastFpMs = 0L;

    // Rescue state
    private static long sRescueUntilMs = 0L;
    private static int sRescueGen = 0;
    private static String sRescueOrigTitle = "";
    private static String sRescueOrigArtist = "";
    private static long sRescueOrigDurMs = 0L;
    private static String sRescueCurTargetNorm = "";
    private static String sRescueOrigPlatform = "";
    private static Set<String> sTriedPlatforms = new HashSet<String>();

    // ---------------- Lifecycle / Intent consumption ----------------

    public static void onMainResume(Activity act) {
        try {
            if (act == null) return;
            HostBridge.setAppContext(act);
            sActRef = new WeakReference<Activity>(act);
            Intent it = act.getIntent();
            if (it == null) return;
            String action = it.getAction();
            if (!Intent.ACTION_SEND.equals(action)) return;
            if (it.getBooleanExtra("aurabuyfix.share_done", false)) return;
            it.putExtra("aurabuyfix.share_done", true);

            CharSequence cs = it.getCharSequenceExtra(Intent.EXTRA_TEXT);
            final String text = cs != null ? cs.toString() : "";
            String fp = text.hashCode() + ":" + text.length();
            long now = System.currentTimeMillis();
            if (fp.equals(sLastFp) && now - sLastFpMs < 3000L) return;
            sLastFp = fp;
            sLastFpMs = now;

            hideKeyboard(act);
            handleShareText(act, text);
        } catch (Throwable ignored) {}
    }

    private static void hideKeyboard(Activity act) {
        try {
            InputMethodManager imm = (InputMethodManager) act.getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null && act.getWindow() != null && act.getWindow().getDecorView() != null) {
                imm.hideSoftInputFromWindow(act.getWindow().getDecorView().getWindowToken(), 0);
            }
        } catch (Throwable ignored) {}
    }

    // ---------------- Link parsing model & helpers ----------------

    private static final class LinkTarget {
        String type; // "song" | "playlist" | "album"
        String platform; // "qq" | "netease" | "kugou"
        long idNum;
        String idStr = "";
        String titleHint = "";
        String artistHint = "";
    }

    private static boolean isWhitelistedHost(String host) {
        if (host == null) return false;
        String h = host.toLowerCase(Locale.ROOT).trim();
        int colon = h.indexOf(':');
        if (colon >= 0) h = h.substring(0, colon);
        for (String e : WHITE_EXACT) if (e.equals(h)) return true;
        for (String[] sufGroup : WHITE_SUFFIX) {
            String s = sufGroup[0];
            if (h.equals(s) || h.endsWith("." + s)) return true;
        }
        return false;
    }

    private static boolean isWhitelistedUrl(String u) {
        if (u == null) return false;
        String host = hostOf(u);
        return isWhitelistedHost(host);
    }

    private static String hostOf(String u) {
        if (u == null) return "";
        try {
            int s = u.indexOf("://");
            if (s >= 0) s += 3; else s = 0;
            int e = u.length();
            for (char c : new char[]{'/', '?', '#', ':'}) {
                int i = u.indexOf(c, s);
                if (i >= 0 && i < e) e = i;
            }
            return u.substring(s, e);
        } catch (Throwable t) { return ""; }
    }

    private static String cleanTrailingUrlPunct(String u) {
        if (u == null) return "";
        String s = u;
        while (s.length() > 10) {
            char last = s.charAt(s.length() - 1);
            if (last == '.' || last == ',' || last == ';' || last == '!' || last == '\'') {
                s = s.substring(0, s.length() - 1);
            } else break;
        }
        return s;
    }

    private static String platformFromHost(String host) {
        String h = host == null ? "" : host.toLowerCase(Locale.ROOT);
        if (h.endsWith("y.qq.com")) return "qq";
        if (h.equals("music.163.com") || h.endsWith(".music.163.com") || h.endsWith("163cn.tv")) return "netease";
        if (h.endsWith("kugou.com")) return "kugou";
        return "";
    }

    private static LinkTarget findTargetInUrl(String u) {
        if (u == null || u.length() == 0) return null;
        String platHint = platformFromHost(hostOf(u));
        String low = u.toLowerCase(Locale.ROOT);
        LinkTarget t = null;

        // 1) Kugou 32-hex hash anywhere (URL fragment or query)
        Matcher mh = P_32HEX.matcher(u);
        if (mh.find() && ("kugou".equals(platHint) || low.contains("hash="))) {
            t = new LinkTarget();
            t.type = "song"; t.platform = "kugou"; t.idStr = mh.group(1).toUpperCase(Locale.ROOT);
            return t;
        }

        // 2) QQ specific paths/params
        if ("qq".equals(platHint) || low.contains("qq.com")) {
            Matcher m;
            m = Pattern.compile("songDetail/([A-Za-z0-9_-]{4,40})", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) { t = mk("song", "qq", 0L, m.group(1)); return t; }
            m = Pattern.compile("[?&]songmids?=([A-Za-z0-9_-]+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) {
                String mid = m.group(1).split(",")[0].trim();
                if (mid.length() > 0) return mk("song", "qq", 0L, mid);
            }
            m = Pattern.compile("albumDetail/([A-Za-z0-9_-]+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("album", "qq", 0L, m.group(1));
            m = Pattern.compile("[?&]albummid=([A-Za-z0-9_-]+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("album", "qq", 0L, m.group(1));
            m = Pattern.compile("playlist/(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("playlist", "qq", Long.parseLong(m.group(1)), "");
            m = Pattern.compile("[?&](?:id|dissid|tid)=(\\d{2,12})", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find() && (low.contains("playlist") || low.contains("diss") || low.contains("songlist"))) {
                return mk("playlist", "qq", Long.parseLong(m.group(1)), "");
            }
            m = Pattern.compile("[?&]songid=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("song", "qq", Long.parseLong(m.group(1)), "");
        }

        // 3) NetEase song / playlist / album (path or hash fragment)
        if ("netease".equals(platHint)) {
            Matcher mPath = Pattern.compile("/(?:m/)?(song|playlist|album)/(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (mPath.find()) {
                String seg = mPath.group(1).toLowerCase(Locale.ROOT);
                String type = "song".equals(seg) ? "song" : ("album".equals(seg) ? "album" : "playlist");
                return mk(type, "netease", Long.parseLong(mPath.group(2)), "");
            }
            Matcher ms = Pattern.compile("song[?&#]id=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (ms.find()) return mk("song", "netease", Long.parseLong(ms.group(1)), "");
            Matcher mp = Pattern.compile("playlist[?&#]id=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (mp.find()) return mk("playlist", "netease", Long.parseLong(mp.group(1)), "");
            Matcher ma = Pattern.compile("album[?&#]id=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (ma.find()) return mk("album", "netease", Long.parseLong(ma.group(1)), "");
        }

        // 4) Kugou playlist / album IDs
        if ("kugou".equals(platHint)) {
            Matcher m = Pattern.compile("(?:specialid|special_id)=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("playlist", "kugou", Long.parseLong(m.group(1)), "");
            m = Pattern.compile("special/(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("playlist", "kugou", Long.parseLong(m.group(1)), "");
            m = Pattern.compile("playlist[^0-9]{0,8}id=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("playlist", "kugou", Long.parseLong(m.group(1)), "");
            m = Pattern.compile("(?:albumid|album_id)=(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("album", "kugou", Long.parseLong(m.group(1)), "");
            m = Pattern.compile("album/(\\d+)", Pattern.CASE_INSENSITIVE).matcher(u);
            if (m.find()) return mk("album", "kugou", Long.parseLong(m.group(1)), "");
        }
        return null;
    }

    private static LinkTarget mk(String type, String plat, long idNum, String idStr) {
        LinkTarget t = new LinkTarget();
        t.type = type; t.platform = plat; t.idNum = idNum; t.idStr = idStr != null ? idStr : "";
        return t;
    }

    private static String extractTitleFromHtml(String html) {
        if (html == null) return "";
        try {
            Matcher m = Pattern.compile("<title[^>]*>(.*?)</title>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL).matcher(html);
            if (m.find()) {
                String t = m.group(1).replaceAll("\\s+", " ").trim();
                String[] sufs = {" - QQ音乐", " - 网易云音乐", "- 酷狗音乐", "_网易云音乐", " - 酷狗音乐", " - 酷我音乐"};
                for (String suf : sufs) if (t.endsWith(suf)) t = t.substring(0, t.length() - suf.length()).trim();
                if (t.contains(" - ")) t = t.split(" - ")[0].trim();
                return t;
            }
        } catch (Throwable ignored) {}
        return "";
    }

    private static void extractHintsFromShareText(LinkTarget t, String text) {
        if (t == null || text == null) return;
        try {
            // 《歌名》歌手
            Matcher m = Pattern.compile("《([^》]{1,80})》").matcher(text);
            if (m.find()) {
                t.titleHint = m.group(1).trim();
                int end = m.end();
                String rest = text.substring(end, Math.min(text.length(), end + 40)).trim();
                rest = rest.replaceAll("^[\\s\\-—·:：丨]+", "").trim();
                if (rest.length() > 0) {
                    String[] sp = rest.split("[\\s\\-—·|丨]+");
                    if (sp.length > 0 && sp[0].length() <= 30) t.artistHint = sp[0];
                }
            }
            if (t.titleHint.length() == 0) {
                String firstLine = text.trim().split("[\\r\\n]+")[0].trim();
                // e.g. 周杰伦 - 晴天 分享链接...
                int dash = firstLine.indexOf(" - ");
                if (dash > 0) {
                    String a = firstLine.substring(0, dash).trim();
                    String tt = firstLine.substring(dash + 3).trim().replaceAll("https?://.*$", "").trim();
                    if (a.length() > 0 && a.length() < 40) t.artistHint = a;
                    if (tt.length() > 0 && tt.length() < 80) t.titleHint = tt;
                }
            }
        } catch (Throwable ignored) {}
    }

    // ---------------- Main entry on IO ----------------

    private static void handleShareText(final Activity act, final String text) {
        HostBridge.toast("正在打开分享链接…");
        HostBridge.IO.execute(new Runnable() {
            @Override public void run() {
                try {
                    String firstUrl = null;
                    String hostHint = "";
                    Matcher um = P_URL.matcher(text != null ? text : "");
                    while (um.find()) {
                        String cand = cleanTrailingUrlPunct(um.group());
                        if (isWhitelistedUrl(cand)) { firstUrl = cand; hostHint = hostOf(cand); break; }
                    }

                    if (firstUrl == null) {
                        boolean hasHttp = text != null && (text.contains("http://") || text.contains("https://"));
                        HostBridge.toast(hasHttp ? "链接不在支持的平台白名单内" : "未找到可识别的音乐链接，请分享带链接的文本");
                        return;
                    }

                    LinkTarget t = findTargetInUrl(firstUrl);
                    String pageTitle = "";
                    String pageArtist = "";

                    if (t == null) {
                        // Manual redirect following (max 3 hops), whitelist enforced before each network connect
                        String cur = firstUrl;
                        HttpURLConnection conn = null;
                        for (int hop = 0; hop < 3; hop++) {
                            if (!isWhitelistedUrl(cur)) {
                                // Try local regex on URL string even if host off whitelist, never connect off whitelist
                                t = findTargetInUrl(cur);
                                if (t == null) HostBridge.toast("链接跳转到非白名单地址，已停止访问");
                                break;
                            }
                            try {
                                conn = openGet(cur);
                                int code = conn.getResponseCode();
                                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                                    String loc = conn.getHeaderField("Location");
                                    try { conn.disconnect(); } catch (Throwable ignored) {}
                                    if (loc == null || loc.length() == 0) break;
                                    String next;
                                    try { next = new URL(new URL(cur), loc).toString(); } catch (Throwable e) { next = loc; }
                                    t = findTargetInUrl(next);
                                    cur = next;
                                    if (t != null) break;
                                    continue;
                                } else {
                                    String html = "";
                                    if (code == 200) html = SimPlSearch.readText(conn.getInputStream(), 512 * 1024);
                                    pageTitle = extractTitleFromHtml(html);
                                    try { conn.disconnect(); } catch (Throwable ignored) {}
                                    // Look in final URL, then HTML URLs, then direct HTML patterns
                                    t = findTargetInUrl(cur);
                                    if (t == null && html.length() > 0) {
                                        Matcher hm = P_URL.matcher(html);
                                        while (hm.find()) {
                                            String uu = cleanTrailingUrlPunct(hm.group());
                                            t = findTargetInUrl(uu);
                                            if (t != null) break;
                                        }
                                        if (t == null) t = findTargetInUrl(html.replaceAll("\\s+", ""));
                                    }
                                    break;
                                }
                            } catch (Throwable e) {
                                try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
                                HostBridge.toast("链接解析超时，请稍后重试");
                                return;
                            }
                        }
                    }

                    if (t == null) {
                        HostBridge.toast("未能识别出单曲、歌单或专辑链接");
                        return;
                    }
                    extractHintsFromShareText(t, text);
                    if (t.titleHint.length() == 0 && pageTitle.length() > 0) t.titleHint = pageTitle;

                    executeTarget(act, t, text);
                } catch (Throwable th) {
                    HostBridge.toast("分享链接打开失败，请稍后重试");
                }
            }
        });
    }

    private static HttpURLConnection openGet(String urlStr) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
        c.setInstanceFollowRedirects(false);
        c.setConnectTimeout(6000);
        c.setReadTimeout(6000);
        c.setRequestMethod("GET");
        c.setRequestProperty("User-Agent", "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1");
        return c;
    }

    // ---------------- Resolve & execute on main thread ----------------

    private static void executeTarget(final Activity act, final LinkTarget t, final String rawText) {
        if ("song".equals(t.type)) {
            final String kwHint = (t.titleHint + " " + t.artistHint).trim();
            HostBridge.IO.execute(new Runnable() {
                @Override public void run() {
                    List<Object> list = new ArrayList<Object>();
                    if ("netease".equals(t.platform) && t.idNum > 0L) {
                        list = SimPlSearch.fetchNeSongById(t.idNum, kwHint);
                    } else if ("qq".equals(t.platform)) {
                        list = SimPlSearch.fetchQqSongByMid(t.idStr, kwHint);
                    } else if ("kugou".equals(t.platform)) {
                        list = SimPlSearch.fetchKgSongByHash(t.idStr);
                    }
                    if (!list.isEmpty()) {
                        final List<Object> playList = list;
                        HostBridge.MAIN.post(new Runnable() {
                            @Override public void run() { startSharedSingle(act, playList, t.platform); }
                        });
                    } else {
                        // Original platform returned nothing playable; cross-source rescue directly
                        String title = t.titleHint;
                        String artist = t.artistHint;
                        if (title.length() == 0) {
                            HostBridge.toast("未能获取该歌曲信息，无法播放");
                            return;
                        }
                        runCrossSourceSearchAndPlay(act, t.platform, title, artist, 0L, new HashSet<String>(Collections.singleton(t.platform)), 1, false);
                    }
                }
            });
            return;
        }

        if ("playlist".equals(t.type)) {
            final String plat = t.platform;
            final long pid = t.idNum;
            HostBridge.IO.execute(new Runnable() {
                @Override public void run() {
                    String name = t.titleHint;
                    if (name.length() == 0 && "netease".equals(plat)) name = SimPlSearch.fetchNePlaylistName(pid);
                    final String pName = name.length() > 0 ? name : "分享歌单";
                    waitUiReadyAndRun(act, 8000L, new Runnable() {
                        @Override public void run() {
                            hideKeyboard(act);
                            boolean ok = HostBridge.openCloudPlaylist(pid, pName, 0, "", plat, "");
                            if (!ok) HostBridge.toast("打开歌单失败，请稍后重试");
                        }
                    });
                }
            });
            return;
        }

        // album
        HostBridge.IO.execute(new Runnable() {
            @Override public void run() {
                String albumTitle = t.titleHint;
                List<Object> songs = new ArrayList<Object>();
                long numericId = t.idNum;
                if ("netease".equals(t.platform)) {
                    if (albumTitle.length() == 0) albumTitle = SimPlSearch.fetchNeAlbumTitle(t.idNum);
                    songs = SimPlSearch.fetchNeAlbumSongs(t.idNum, albumTitle);
                } else if ("qq".equals(t.platform)) {
                    songs = SimPlSearch.fetchQqAlbumSongs(t.idStr);
                    if (songs.isEmpty() && albumTitle.length() > 0) songs = SimPlSearch.searchSongsViaPr("qq", albumTitle, 50);
                    numericId = Math.abs((long) t.idStr.hashCode());
                } else if ("kugou".equals(t.platform)) {
                    songs = SimPlSearch.fetchKgAlbumSongs(t.idStr);
                    if (numericId == 0L && t.idStr.length() > 0) numericId = Math.abs((long) t.idStr.hashCode());
                }

                if (songs.isEmpty()) {
                    HostBridge.toast("未能加载该专辑的歌曲，请稍后重试");
                    return;
                }
                if (albumTitle.length() == 0) albumTitle = "专辑";
                String artist = HostBridge.songArtist(songs.get(0));
                String cover = HostBridge.songCover(songs.get(0));
                final String fTitle = albumTitle, fArtist = artist, fCover = cover;
                final long fNumId = numericId > 0 ? numericId : (long) Math.abs(albumTitle.hashCode());
                final List<Object> fSongs = new ArrayList<Object>(songs);
                waitUiReadyAndRun(act, 8000L, new Runnable() {
                    @Override public void run() {
                        hideKeyboard(act);
                        boolean ok = HostBridge.openAlbumPrefilled(fNumId, fTitle, fArtist, fCover, t.platform, fSongs);
                        if (!ok) HostBridge.toast("打开专辑失败，请稍后重试");
                    }
                });
            }
        });
    }

    private static void waitUiReadyAndRun(Activity act, long timeoutMs, Runnable action) {
        long deadline = System.currentTimeMillis() + timeoutMs;
        pollReady(act, deadline, action);
    }

    private static void pollReady(final Activity act, final long deadline, final Runnable action) {
        HostBridge.MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    if (act.isFinishing() || (Build.VERSION.SDK_INT >= 17 && act.isDestroyed())) return;
                    boolean boot = HostBridge.isBootMaskVisible(act);
                    boolean vmReady = HostBridge.getV50() != null;
                    boolean navReady = HostBridge.getNav() != null;
                    if (!boot && vmReady && navReady) {
                        action.run();
                        return;
                    }
                } catch (Throwable ignored) {}
                if (System.currentTimeMillis() < deadline) {
                    HostBridge.MAIN.postDelayed(this, 300L);
                } else {
                    // Last attempt even if nav readiness uncertain
                    try { action.run(); } catch (Throwable ignored) {}
                }
            }
        });
    }

    // ---------------- Single song playback + rescue watch ----------------

    private static void startSharedSingle(final Activity act, final List<Object> songs, final String platform) {
        long deadline = System.currentTimeMillis() + 8000L;
        pollPlayerReadyAndPlay(act, deadline, new Runnable() {
            @Override public void run() {
                hideKeyboard(act);
                boolean ok = HostBridge.playSongsNow(songs, 0);
                if (!ok) {
                    HostBridge.toast("当前播放服务未就绪，请稍后再试");
                    return;
                }
                Object nk = songs.get(0);
                String title = HostBridge.songTitle(nk);
                String artist = HostBridge.songArtist(nk);
                long dur = HostBridge.songDurMs(nk);
                beginRescueWindow(platform, title, artist, dur, 0);
                HostBridge.MAIN.postDelayed(new Runnable() {
                    @Override public void run() { HostBridge.expandPlayerPage(act); }
                }, 350L);
            }
        });
    }

    private static void pollPlayerReadyAndPlay(final Activity act, final long deadline, final Runnable action) {
        HostBridge.MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    if (act.isFinishing() || (Build.VERSION.SDK_INT >= 17 && act.isDestroyed())) return;
                    if (!HostBridge.isBootMaskVisible(act) && HostBridge.getV50() != null) {
                        action.run();
                        return;
                    }
                } catch (Throwable ignored) {}
                if (System.currentTimeMillis() < deadline) HostBridge.MAIN.postDelayed(this, 250L);
                else action.run();
            }
        });
    }

    private static void beginRescueWindow(String platform, String title, String artist, long durMs, int attemptIdx) {
        sRescueGen++;
        final int gen = sRescueGen;
        sRescueOrigPlatform = platform;
        sRescueOrigTitle = title != null ? title : "";
        sRescueOrigArtist = artist != null ? artist : "";
        sRescueOrigDurMs = durMs;
        sRescueCurTargetNorm = HostBridge.normalizeTitle(title);
        sTriedPlatforms = new HashSet<String>();
        sTriedPlatforms.add(platform);
        sRescueUntilMs = System.currentTimeMillis() + (attemptIdx == 0 ? 12000L : 10000L);

        // Watchdog at 7s: handles silent queue auto-skip to a wrong track
        HostBridge.MAIN.postDelayed(new Runnable() {
            @Override public void run() {
                if (gen != sRescueGen) return;
                if (System.currentTimeMillis() > sRescueUntilMs) return;
                String curTitle = currentPlayingTitle();
                if (curTitle.length() == 0) return;
                String normCur = HostBridge.normalizeTitle(curTitle);
                if (normCur.equals(sRescueCurTargetNorm) || normCur.contains(sRescueCurTargetNorm) || sRescueCurTargetNorm.contains(normCur)) {
                    // Host is on target song (loading or playing); leave watch to unplayable hooks
                    return;
                }
                // Queue moved to an unrelated song -> rescue once
                if (System.currentTimeMillis() < sRescueUntilMs) {
                    triggerRescueOnMain();
                }
            }
        }, 7000L);
    }

    /** Called from tz.smali and ac4.smali hooks on unplayable transition / queue exhausted. */
    public static void onUnplayable() {
        if (sRescueUntilMs <= System.currentTimeMillis()) return;
        HostBridge.MAIN.postDelayed(new Runnable() {
            @Override public void run() {
                if (sRescueUntilMs <= System.currentTimeMillis()) return;
                triggerRescueOnMain();
            }
        }, 250L);
    }

    private static void triggerRescueOnMain() {
        // Only rescue if user hasn't manually switched to a different song in the meantime
        String curTitle = currentPlayingTitle();
        if (curTitle.length() > 0) {
            String nc = HostBridge.normalizeTitle(curTitle);
            if (!nc.equals(sRescueCurTargetNorm) && !nc.contains(sRescueCurTargetNorm) && !sRescueCurTargetNorm.contains(nc)) {
                // Different track is actively playing now: check if player is actively playing that other track
                if (isPlayerPlayingNow()) {
                    sRescueUntilMs = 0L;
                    return;
                }
            }
        }

        sRescueUntilMs = 0L; // consume this failure once atomically on main thread
        final String origPlat = sRescueOrigPlatform;
        final String title = sRescueOrigTitle;
        final String artist = sRescueOrigArtist;
        final long dur = sRescueOrigDurMs;
        final Set<String> tried = new HashSet<String>(sTriedPlatforms);
        final int attempt = tried.size() - 1; // 1 after first alternative, 2 after second

        if (tried.size() >= 3) {
            HostBridge.toast("这首歌三个音源暂时都播不了");
            return;
        }

        HostBridge.IO.execute(new Runnable() {
            @Override public void run() {
                String[] order = {"qq", "netease", "kugou"};
                List<CandSong> best = new ArrayList<CandSong>();
                String kw = (title + " " + firstArtistToken(artist)).trim();
                for (String p : order) {
                    if (tried.contains(p)) continue;
                    List<Object> res = SimPlSearch.searchSongsViaPr(p, kw, 10);
                    if (res.isEmpty()) res = SimPlSearch.searchSongsViaPr(p, title, 10);
                    for (Object nk : res) {
                        CandSong cs = scoreCandidate(p, nk, title, artist, dur);
                        if (cs != null) best.add(cs);
                    }
                }
                if (best.isEmpty()) {
                    HostBridge.toast("这首歌三个音源暂时都播不了");
                    return;
                }
                Collections.sort(best, new java.util.Comparator<CandSong>() {
                    @Override public int compare(CandSong a, CandSong b) { return Integer.compare(b.score, a.score); }
                });
                CandSong pick = best.get(0);
                final String plat = pick.platform;
                final Object nk6 = pick.nk6;
                final String newTitleNorm = HostBridge.normalizeTitle(HostBridge.songTitle(nk6));

                HostBridge.MAIN.post(new Runnable() {
                    @Override public void run() {
                        sTriedPlatforms.add(plat);
                        sRescueCurTargetNorm = newTitleNorm;
                        List<Object> one = new ArrayList<Object>();
                        one.add(nk6);
                        boolean ok = HostBridge.playSongsNow(one, 0);
                        if (ok) {
                            HostBridge.toast("已切换至" + platShort(plat) + "音源");
                            // Keep short window to catch this alternative also failing once
                            sRescueUntilMs = System.currentTimeMillis() + 9000L;
                        } else {
                            HostBridge.toast("切换音源失败");
                        }
                    }
                });
            }
        });
    }

    private static void runCrossSourceSearchAndPlay(final Activity act, final String origPlat, final String title,
                                                     final String artist, final long durMs, final Set<String> tried,
                                                     final int startAttempt, final boolean noop) {
        HostBridge.IO.execute(new Runnable() {
            @Override public void run() {
                List<CandSong> best = new ArrayList<CandSong>();
                String kw = (title + " " + firstArtistToken(artist)).trim();
                String[] order = {"qq", "netease", "kugou"};
                for (String p : order) {
                    if (tried.contains(p)) continue;
                    List<Object> res = SimPlSearch.searchSongsViaPr(p, kw, 10);
                    if (res.isEmpty()) res = SimPlSearch.searchSongsViaPr(p, title, 10);
                    for (Object nk : res) {
                        CandSong cs = scoreCandidate(p, nk, title, artist, durMs);
                        if (cs != null) best.add(cs);
                    }
                }
                if (best.isEmpty()) {
                    HostBridge.toast("这首歌三个音源暂时都播不了");
                    return;
                }
                Collections.sort(best, new java.util.Comparator<CandSong>() {
                    @Override public int compare(CandSong a, CandSong b) { return Integer.compare(b.score, a.score); }
                });
                final CandSong pick = best.get(0);
                final List<Object> one = new ArrayList<Object>(Collections.singletonList(pick.nk6));
                HostBridge.MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (!HostBridge.playSongsNow(one, 0)) {
                            HostBridge.toast("切换音源失败");
                            return;
                        }
                        HostBridge.toast("已切换至" + platShort(pick.platform) + "音源");
                        HostBridge.expandPlayerPage(act);
                    }
                });
            }
        });
    }

    private static final class CandSong {
        String platform; Object nk6; int score;
    }

    private static CandSong scoreCandidate(String platform, Object nk, String origTitle, String origArtist, long origDurMs) {
        if (nk == null) return null;
        String ct = HostBridge.songTitle(nk);
        String ca = HostBridge.songArtist(nk);
        if (ct.length() == 0) return null;

        boolean origLive = P_LIVE.matcher(origTitle != null ? origTitle : "").find();
        boolean candLive = P_LIVE.matcher(ct).find();
        if (origLive != candLive) return null; // Live never swapped for studio and vice versa

        if (P_BAD_VER.matcher(ct).find() && !P_BAD_VER.matcher(origTitle != null ? origTitle : "").find()) {
            return null; // strip cover / DJ / inst / speed versions
        }

        String origFull = HostBridge.normalizeTitle(origTitle);
        String candFull = HostBridge.normalizeTitle(ct);
        String origBase = HostBridge.normalizeTitle(stripBrackets(origTitle));
        String candBase = HostBridge.normalizeTitle(stripBrackets(ct));

        int score = 0;
        if (origFull.length() > 0 && origFull.equals(candFull)) score += 85;
        else if (origBase.length() > 0 && origBase.equals(candBase)) score += 65;
        else if (origBase.length() >= 2 && (candBase.startsWith(origBase) || origBase.startsWith(candBase))) score += 35;
        else return null;

        // Artist overlap
        String[] oTokens = (origArtist != null ? origArtist : "").split("[/、,，]");
        String caLow = ca.toLowerCase(Locale.ROOT);
        boolean artistMatch = false;
        for (String tok : oTokens) {
            String ot = tok.toLowerCase(Locale.ROOT).trim();
            if (ot.length() > 0 && (caLow.contains(ot) || ot.contains(caLow.trim()) && caLow.trim().length() > 0)) {
                artistMatch = true; break;
            }
        }
        if (artistMatch) score += 35;
        else score -= 50;

        if (origDurMs > 0) {
            long cd = HostBridge.songDurMs(nk);
            if (cd > 0) {
                long diff = Math.abs(cd - origDurMs);
                if (diff <= 5000L) score += 15;
                else if (diff <= 12000L) score += 5;
                else if (diff > 30000L) score -= 20;
            }
        }

        if (score < 90) return null;
        CandSong cs = new CandSong();
        cs.platform = platform; cs.nk6 = nk; cs.score = score;
        return cs;
    }

    private static String stripBrackets(String s) {
        if (s == null) return "";
        return P_TITLE_BRACKET.matcher(s).replaceAll(" ");
    }

    private static String firstArtistToken(String artist) {
        if (artist == null) return "";
        String[] sp = artist.split("[/、,，]");
        return sp.length > 0 ? sp[0].trim() : artist.trim();
    }

    private static String currentPlayingTitle() {
        try {
            Object v50 = HostBridge.getV50();
            Object cur = HostBridge.callNoArg(v50, "g1");
            if (cur != null) return HostBridge.songTitle(cur);
        } catch (Throwable ignored) {}
        return "";
    }

    private static boolean isPlayerPlayingNow() {
        try {
            Object svc = HostBridge.staticFld("btm.m.auraplayer.playback.PlaybackService", "H0");
            if (svc == null) return false;
            Object player = HostBridge.fld(svc, "u");
            Object r = HostBridge.callNoArg(player, "h0");
            return Boolean.TRUE.equals(r);
        } catch (Throwable t) { return false; }
    }

    private static String platShort(String p) {
        if ("qq".equals(p)) return "QQ";
        if ("kugou".equals(p)) return "酷狗";
        return "网易云";
    }
}
