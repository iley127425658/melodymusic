package aurabuyfix;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/**
 * A + B shared search layer across QQ / NetEase / Kugou.
 */
public final class SimPlSearch {
    private SimPlSearch() {}

    public static final class PlCand {
        public String platform; // "qq", "netease", "kugou"
        public long id;
        public String hExtra = "";
        public String title = "";
        public String cover = "";
        public int count;
        public String extra = ""; // intro/tags
        public String qGroup = "";
    }

    // ---------------- Public multi-source playlist search (8s per source timeout) ----------------

    public static List<PlCand> fetchCandidatesFrom3Sources(final String qArtists, final String qTags,
                                                           final String qTopArtist, final int page, long timeoutMs) {
        final Map<String, List<PlCand>> mergedRaw = new LinkedHashMap<String, List<PlCand>>();
        ExecutorService pool = Executors.newFixedThreadPool(4);
        List<Future<List<PlCand>>> futures = new ArrayList<Future<List<PlCand>>>();

        futures.add(pool.submit(new Callable<List<PlCand>>() {
            @Override public List<PlCand> call() {
                List<PlCand> all = new ArrayList<PlCand>();
                if (qArtists != null && qArtists.length() > 0) all.addAll(searchNePl(qArtists, 15, page, "artist"));
                if (qTags != null && qTags.length() > 0 && !qTags.equals(qArtists)) all.addAll(searchNePl(qTags, 15, page, "tag"));
                if (qTopArtist != null && qTopArtist.length() > 0 && !qTopArtist.equals(qArtists)) {
                    all.addAll(searchNePl(qTopArtist, 12, page, "artist1"));
                }
                return all;
            }
        }));
        futures.add(pool.submit(new Callable<List<PlCand>>() {
            @Override public List<PlCand> call() {
                List<PlCand> all = new ArrayList<PlCand>();
                if (qArtists != null && qArtists.length() > 0) all.addAll(searchQqPl(qArtists, 15, page, "artist"));
                if (qTags != null && qTags.length() > 0 && !qTags.equals(qArtists)) all.addAll(searchQqPl(qTags, 15, page, "tag"));
                if (qTopArtist != null && qTopArtist.length() > 0 && !qTopArtist.equals(qArtists)) {
                    all.addAll(searchQqPl(qTopArtist, 12, page, "artist1"));
                }
                return all;
            }
        }));
        futures.add(pool.submit(new Callable<List<PlCand>>() {
            @Override public List<PlCand> call() {
                List<PlCand> all = new ArrayList<PlCand>();
                if (qArtists != null && qArtists.length() > 0) all.addAll(searchKgPl(qArtists, 15, page, "artist"));
                if (qTags != null && qTags.length() > 0 && !qTags.equals(qArtists)) all.addAll(searchKgPl(qTags, 15, page, "tag"));
                if (qTopArtist != null && qTopArtist.length() > 0 && !qTopArtist.equals(qArtists)) {
                    all.addAll(searchKgPl(qTopArtist, 12, page, "artist1"));
                }
                return all;
            }
        }));

        long deadline = System.currentTimeMillis() + timeoutMs;
        for (int i = 0; i < futures.size(); i++) {
            long left = Math.max(50L, deadline - System.currentTimeMillis());
            try {
                List<PlCand> part = futures.get(i).get(left, TimeUnit.MILLISECONDS);
                if (part != null) mergedRaw.put("s" + i, part);
            } catch (Throwable t) {
                futures.get(i).cancel(true); // fail-open for this source (e.g. Kugou failure silent)
            }
        }
        futures.clear();
        pool.shutdownNow();

        List<PlCand> combined = new ArrayList<PlCand>();
        for (List<PlCand> v : mergedRaw.values()) combined.addAll(v);
        return combined;
    }

    // ---------------- NetEase playlist search ----------------

    public static List<PlCand> searchNePl(String kw, int limit, int page, String group) {
        List<PlCand> out = new ArrayList<PlCand>();
        try {
            Object api = HostBridge.neApi();
            if (api == null) return out;
            Map<String, Object> m = new HashMap<String, Object>();
            m.put("keywords", kw);
            m.put("type", "1000");
            m.put("limit", String.valueOf(limit));
            m.put("offset", String.valueOf((Math.max(1, page) - 1) * limit));
            Object rObj = HostBridge.neW().invoke(api, new Object[]{"cloudsearch", m, Boolean.TRUE});
            if (!(rObj instanceof JSONObject)) return out;
            JSONObject res = (JSONObject) rObj;
            JSONObject result = res.optJSONObject("result");
            JSONArray arr = result != null ? result.optJSONArray("playlists") : res.optJSONArray("playlists");
            if (arr == null) return out;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject j = arr.optJSONObject(i);
                if (j == null) continue;
                long id = j.optLong("id", 0L);
                if (id <= 0L) id = HostBridge.longVal(j.optString("id", ""), 0L);
                String title = j.optString("name", "").trim();
                if (id <= 0L || title.length() == 0) continue;
                PlCand c = new PlCand();
                c.platform = "netease";
                c.id = id;
                c.title = title;
                c.cover = fixUrl(j.optString("coverImgUrl", ""));
                c.count = j.optInt("trackCount", 0);
                StringBuilder ex = new StringBuilder();
                ex.append(j.optString("description", "")).append(' ');
                ex.append(j.optString("intro", "")).append(' ');
                JSONArray tags = j.optJSONArray("tags");
                if (tags != null) for (int t = 0; t < tags.length(); t++) ex.append(tags.optString(t, "")).append(' ');
                JSONObject creator = j.optJSONObject("creator");
                if (creator != null) ex.append(creator.optString("nickname", "")).append(' ');
                c.extra = ex.toString();
                c.qGroup = group;
                out.add(c);
            }
        } catch (Throwable ignored) {}
        return out;
    }

    // ---------------- QQ playlist search (search_type 3, fallback 8) ----------------

    public static List<PlCand> searchQqPl(String kw, int limit, int page, String group) {
        List<PlCand> out = tryQqPlSearch(kw, limit, page, group, 3);
        if (out.isEmpty()) out = tryQqPlSearch(kw, limit, page, group, 8);
        return out;
    }

    private static List<PlCand> tryQqPlSearch(String kw, int limit, int page, String group, int searchType) {
        List<PlCand> out = new ArrayList<PlCand>();
        try {
            Object qh = HostBridge.qqHttp();
            if (qh == null) return out;
            JSONObject p = new JSONObject();
            p.put("grp", 1);
            p.put("num_per_page", limit);
            p.put("page_num", page);
            p.put("query", kw);
            p.put("search_type", searchType);
            JSONObject body = new JSONObject();
            body.put("module", "music.search.SearchCgiService");
            body.put("method", "DoSearchForQQMusicDesktop");
            body.put("param", p);
            Map<String, Object> outer = new HashMap<String, Object>();
            outer.put("req_1", body);
            Object r = HostBridge.qqHttpO().invoke(qh, new Object[]{outer, Boolean.TRUE});
            if (!(r instanceof JSONObject)) return out;
            JSONObject req1 = ((JSONObject) r).optJSONObject("req_1");
            if (req1 == null) return out;
            JSONObject data = req1.optJSONObject("data");
            JSONObject bj = data != null ? data.optJSONObject("body") : req1.optJSONObject("body");
            if (bj == null && data != null) bj = data;

            JSONArray list = null;
            if (bj != null) {
                String[] holders = {"playlist", "diss", "songList", "playlists"};
                for (String h : holders) {
                    Object v = bj.opt(h);
                    if (v instanceof JSONArray) { list = (JSONArray) v; break; }
                    if (v instanceof JSONObject) {
                        JSONArray sub = ((JSONObject) v).optJSONArray("list");
                        if (sub != null && sub.length() > 0) { list = sub; break; }
                    }
                }
                if (list == null) {
                    // last-resort recursive scan for a playlist-shaped array
                    list = findQqPlaylistArray(bj);
                }
            }
            if (list == null || list.length() == 0) return out;

            for (int i = 0; i < list.length(); i++) {
                JSONObject j = list.optJSONObject(i);
                if (j == null) continue;
                long id = pickLong(j, new String[]{"dissid", "id", "tid", "content_id", "playlist_id"});
                String title = pickStr(j, new String[]{"dissname", "title", "name"});
                if (id <= 0L || title.length() == 0) continue;
                PlCand c = new PlCand();
                c.platform = "qq";
                c.id = id;
                c.title = title;
                c.cover = fixUrl(pickStr(j, new String[]{"imgurl", "cover_url", "picurl", "logo", "cover"}));
                c.count = (int) pickLong(j, new String[]{"songnum", "song_cnt", "song_count", "songCount"});
                c.extra = pickStr(j, new String[]{"introduction", "desc", "description", "subtitle"}) + " " + c.qGroup;
                c.qGroup = group;
                out.add(c);
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static JSONArray findQqPlaylistArray(JSONObject obj) {
        try {
            JSONArray names = obj.names();
            if (names == null) return null;
            for (int i = 0; i < names.length(); i++) {
                Object v = obj.opt(names.optString(i));
                if (v instanceof JSONObject) {
                    JSONArray inner = findQqPlaylistArray((JSONObject) v);
                    if (inner != null && inner.length() > 0) {
                        JSONObject o0 = inner.optJSONObject(0);
                        if (o0 != null && o0.has("dissname")) return inner;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    // ---------------- Kugou playlist search (public special search) ----------------

    public static List<PlCand> searchKgPl(String kw, int limit, int page, String group) {
        List<PlCand> out = new ArrayList<PlCand>();
        HttpURLConnection conn = null;
        try {
            String enc = URLEncoder.encode(kw, "UTF-8");
            String u = "https://mobileservice.kugou.com/api/v3/search/special?format=json&keyword=" + enc
                    + "&pagesize=" + limit + "&page=" + Math.max(1, page);
            conn = (HttpURLConnection) new URL(u).openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(6000);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0");
            conn.setRequestProperty("Referer", "https://www.kugou.com/");
            if (conn.getResponseCode() != 200) return out;
            JSONObject res = new JSONObject(readText(conn.getInputStream(), 512 * 1024));
            if (res.optInt("status", 0) != 1) return out;
            JSONObject data = res.optJSONObject("data");
            JSONArray arr = data != null ? data.optJSONArray("info") : null;
            if (arr == null) return out;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject j = arr.optJSONObject(i);
                if (j == null) continue;
                long id = j.optLong("specialid", 0L);
                String title = j.optString("specialname", "").trim();
                if (id <= 0L || title.length() == 0) continue;
                PlCand c = new PlCand();
                c.platform = "kugou";
                c.id = id;
                c.title = title;
                c.cover = fixUrl(j.optString("imgurl", "").replace("{size}", "400"));
                c.count = j.optInt("songcount", 0);
                c.extra = j.optString("intro", "") + " " + j.optString("nickname", "");
                c.qGroup = group;
                out.add(c);
            }
        } catch (Throwable ignored) {
            // Kugou failure is silent; other sources still shown
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
        return out;
    }

    // ---------------- Song fetch by source ID for B share links ----------------

    public static List<Object> fetchNeSongById(long id, String hintKw) {
        try {
            Object api = HostBridge.neApi();
            if (api != null) {
                Map<String, Object> m = new HashMap<String, Object>();
                m.put("ids", "[" + id + "]");
                Object rObj = HostBridge.neW().invoke(api, new Object[]{"song/detail", m, Boolean.TRUE});
                if (rObj instanceof JSONObject) {
                    JSONArray arr = ((JSONObject) rObj).optJSONArray("songs");
                    if (arr != null && arr.length() > 0) {
                        List<Object> l = HostBridge.neJsonArrayToNk6(api, arr);
                        if (!l.isEmpty()) return l;
                    }
                }
            }
        } catch (Throwable ignored) {}
        // Fallback cloudsearch then match id
        if (hintKw != null && hintKw.length() > 0) {
            try {
                Object api = HostBridge.neApi();
                Map<String, Object> m = new HashMap<String, Object>();
                m.put("keywords", hintKw); m.put("type", "1"); m.put("limit", "20"); m.put("offset", "0");
                Object rObj = HostBridge.neW().invoke(api, new Object[]{"cloudsearch", m, Boolean.TRUE});
                if (rObj instanceof JSONObject) {
                    JSONObject result = ((JSONObject) rObj).optJSONObject("result");
                    JSONArray arr = result != null ? result.optJSONArray("songs") : null;
                    if (arr != null) {
                        JSONArray match = new JSONArray();
                        for (int i = 0; i < arr.length(); i++) {
                            JSONObject j = arr.optJSONObject(i);
                            if (j != null && j.optLong("id", -1L) == id) match.put(j);
                        }
                        if (match.length() > 0) return HostBridge.neJsonArrayToNk6(api, match);
                    }
                }
            } catch (Throwable ignored) {}
        }
        return new ArrayList<Object>();
    }

    public static List<Object> fetchQqSongByMid(String mid, String hintKw) {
        List<Object> out = new ArrayList<Object>();
        try {
            Object qh = HostBridge.qqHttp();
            Object qa = HostBridge.qqApi();
            if (qh != null && mid != null && mid.length() > 0) {
                JSONObject p = new JSONObject();
                p.put("song_mid", mid);
                JSONObject body = new JSONObject();
                body.put("module", "music.pf_song_detail_svr");
                body.put("method", "get_song_detail_yqq");
                body.put("param", p);
                Map<String, Object> outer = new HashMap<String, Object>();
                outer.put("req", body);
                Object r = HostBridge.qqHttpO().invoke(qh, new Object[]{outer, Boolean.TRUE});
                if (r instanceof JSONObject) {
                    JSONObject rr = ((JSONObject) r).optJSONObject("req");
                    if (rr == null) rr = ((JSONObject) r).optJSONObject("req_1");
                    JSONObject data = rr != null ? rr.optJSONObject("data") : null;
                    if (data != null) {
                        JSONObject si = data.optJSONObject("songInfo");
                        if (si == null && (data.has("mid") || data.has("songmid"))) si = data;
                        if (si != null) {
                            JSONArray arr = new JSONArray();
                            arr.put(si);
                            out = HostBridge.qqJsonArrayToNk6(qa, arr);
                            if (out.isEmpty()) {
                                JSONObject wrap = new JSONObject();
                                wrap.put("songInfo", si);
                                JSONArray arr2 = new JSONArray();
                                arr2.put(wrap);
                                out = HostBridge.qqJsonArrayToNk6(qa, arr2);
                            }
                        }
                    }
                }
            }
            // Fallback: search by hint keyword, match mid
            if (out.isEmpty() && hintKw != null && hintKw.length() > 0) {
                JSONArray found = qqSearchRawSongs(hintKw, 20);
                if (found != null) {
                    JSONArray match = new JSONArray();
                    for (int i = 0; i < found.length(); i++) {
                        JSONObject j = found.optJSONObject(i);
                        if (j == null) continue;
                        String m1 = pickStr(j, new String[]{"songmid", "mid"});
                        if (mid.equals(m1)) match.put(j);
                    }
                    if (match.length() > 0) out = HostBridge.qqJsonArrayToNk6(qa, match);
                }
                if (out.isEmpty()) {
                    List<Object> viaPr = searchSongsViaPr("qq", hintKw, 12);
                    for (Object nk : viaPr) {
                        // Mid match inside nk6 fields if possible; fallback first only when keyword is title+artist
                        out.add(nk);
                    }
                    if (out.size() > 1) return new ArrayList<Object>(java.util.Collections.singletonList(out.get(0)));
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    public static List<Object> fetchKgSongByHash(String hash) {
        String infoTitle = "", infoArtist = "";
        HttpURLConnection conn = null;
        try {
            String u = "https://m.kugou.com/app/i/getSongInfo.php?cmd=playInfo&hash=" + hash;
            conn = (HttpURLConnection) new URL(u).openConnection();
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(6000);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0");
            conn.setRequestProperty("Referer", "https://www.kugou.com/");
            if (conn.getResponseCode() == 200) {
                JSONObject j = new JSONObject(readText(conn.getInputStream(), 512 * 1024));
                infoTitle = pickStr(j, new String[]{"song_name", "songname", "songName", "title"});
                infoArtist = pickStr(j, new String[]{"author_name", "singername", "singerName", "artist"});
                if (infoTitle.length() == 0) {
                    String fn = pickStr(j, new String[]{"filename", "fileName"});
                    int idx = fn.lastIndexOf(" - ");
                    if (idx > 0) { infoArtist = fn.substring(0, idx).trim(); infoTitle = fn.substring(idx + 3).trim(); }
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }

        List<Object> bestList = new ArrayList<Object>();
        String q = (infoTitle + " " + infoArtist).trim();
        if (q.length() > 0) bestList = searchSongsViaPr("kugou", q, 12);
        if (bestList.isEmpty()) bestList = searchSongsViaPr("kugou", hash, 8);
        if (bestList.isEmpty()) return bestList;

        String normTarget = HostBridge.normalizeTitle(infoTitle);
        for (Object nk : bestList) {
            String nt = HostBridge.normalizeTitle(HostBridge.songTitle(nk));
            if (normTarget.length() > 0 && (nt.equals(normTarget) || nt.contains(normTarget) || normTarget.contains(nt))) {
                List<Object> one = new ArrayList<Object>(); one.add(nk); return one;
            }
        }
        List<Object> one = new ArrayList<Object>(); one.add(bestList.get(0)); return one;
    }

    public static JSONArray qqSearchRawSongs(String kw, int limit) {
        try {
            Object qh = HostBridge.qqHttp();
            JSONObject p = new JSONObject();
            p.put("grp", 1); p.put("num_per_page", limit); p.put("page_num", 1);
            p.put("query", kw); p.put("search_type", 0);
            JSONObject body = new JSONObject();
            body.put("module", "music.search.SearchCgiService");
            body.put("method", "DoSearchForQQMusicDesktop"); body.put("param", p);
            Map<String, Object> outer = new HashMap<String, Object>();
            outer.put("req_1", body);
            Object r = HostBridge.qqHttpO().invoke(qh, new Object[]{outer, Boolean.TRUE});
            if (!(r instanceof JSONObject)) return null;
            JSONObject req1 = ((JSONObject) r).optJSONObject("req_1");
            JSONObject data = req1 != null ? req1.optJSONObject("data") : null;
            JSONObject bj = data != null ? data.optJSONObject("body") : null;
            if (bj != null) {
                JSONObject song = bj.optJSONObject("song");
                JSONArray arr = song != null ? song.optJSONArray("list") : null;
                if (arr != null) return arr;
            }
            if (data != null) {
                JSONObject song = data.optJSONObject("song");
                if (song != null) return song.optJSONArray("list");
            }
        } catch (Throwable ignored) {}
        return null;
    }

    /** Cross-source song search returning nk6 objects (for B unplayable rescue). */
    public static List<Object> searchSongsViaPr(String platform, String kw, int limit) {
        List<Object> out = new ArrayList<Object>();
        if (kw == null || kw.trim().length() == 0) return out;
        try {
            if ("netease".equals(platform)) {
                Object api = HostBridge.neApi();
                if (api == null) return out;
                Map<String, Object> m = new HashMap<String, Object>();
                m.put("keywords", kw); m.put("type", "1"); m.put("limit", String.valueOf(limit)); m.put("offset", "0");
                Object rObj = HostBridge.neW().invoke(api, new Object[]{"cloudsearch", m, Boolean.TRUE});
                if (rObj instanceof JSONObject) {
                    JSONObject result = ((JSONObject) rObj).optJSONObject("result");
                    JSONArray arr = result != null ? result.optJSONArray("songs") : null;
                    if (arr != null) return HostBridge.neJsonArrayToNk6(api, arr);
                }
                return out;
            }
            Class<?> pr = Class.forName("aurabuyfix.PrivateRadio");
            java.lang.reflect.Method m = pr.getDeclaredMethod(
                    "qq".equals(platform) ? "qqSearch" : "kugouSearch", String.class, int.class, int.class);
            m.setAccessible(true);
            Object res = m.invoke(null, new Object[]{kw, Integer.valueOf(1), Integer.valueOf(limit)});
            if (res instanceof List) {
                for (Object item : (List<?>) res) {
                    Object nk = HostBridge.nk6FromAny(item);
                    if (nk != null) out.add(nk);
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    // ---------------- NetEase / Kugou album track fetch ----------------

    public static List<Object> fetchNeAlbumSongs(long albumId, String albumNameHint) {
        try {
            Object api = HostBridge.neApi();
            if (api != null) {
                Map<String, Object> m = new HashMap<String, Object>();
                m.put("id", String.valueOf(albumId));
                Object rObj = HostBridge.neW().invoke(api, new Object[]{"album", m, Boolean.TRUE});
                if (rObj instanceof JSONObject) {
                    JSONObject res = (JSONObject) rObj;
                    JSONArray arr = res.optJSONArray("songs");
                    if (arr == null && res.optJSONObject("album") != null) arr = res.optJSONObject("album").optJSONArray("songs");
                    if (arr != null && arr.length() > 0) {
                        List<Object> l = HostBridge.neJsonArrayToNk6(api, arr);
                        if (!l.isEmpty()) return l;
                    }
                }
                // Fallback search & filter by album id (ar/al object id)
                String kw = albumNameHint != null && albumNameHint.length() > 0 ? albumNameHint : String.valueOf(albumId);
                Map<String, Object> cm = new HashMap<String, Object>();
                cm.put("keywords", kw); cm.put("type", "1"); cm.put("limit", "100"); cm.put("offset", "0");
                Object cr = HostBridge.neW().invoke(api, new Object[]{"cloudsearch", cm, Boolean.TRUE});
                if (cr instanceof JSONObject) {
                    JSONObject result = ((JSONObject) cr).optJSONObject("result");
                    JSONArray arr = result != null ? result.optJSONArray("songs") : null;
                    if (arr != null) {
                        JSONArray match = new JSONArray();
                        for (int i = 0; i < arr.length(); i++) {
                            JSONObject j = arr.optJSONObject(i);
                            if (j == null) continue;
                            long alId = 0;
                            JSONObject al = j.optJSONObject("al");
                            if (al != null) alId = al.optLong("id", 0L);
                            if (alId == 0L) { JSONObject alb = j.optJSONObject("album"); if (alb != null) alId = alb.optLong("id", 0L); }
                            if (alId == albumId) match.put(j);
                        }
                        if (match.length() > 0) return HostBridge.neJsonArrayToNk6(api, match);
                    }
                }
            }
        } catch (Throwable ignored) {}
        return new ArrayList<Object>();
    }

    public static List<Object> fetchQqAlbumSongs(String mid) {
        List<Object> out = new ArrayList<Object>();
        try {
            Object qh = HostBridge.qqHttp();
            Object qa = HostBridge.qqApi();
            String[][] mods = {
                    {"music.musichallAlbum.AlbumInfoServer", "GetAlbumDetail"},
                    {"music.musichallAlbum.AlbumInfoServer", "GetAlbumSongList"}
            };
            for (String[] mm : mods) {
                try {
                    JSONObject p = new JSONObject();
                    p.put("album_mid", mid);
                    p.put("begin", 0); p.put("num", 100);
                    JSONObject body = new JSONObject();
                    body.put("module", mm[0]); body.put("method", mm[1]); body.put("param", p);
                    Map<String, Object> outer = new HashMap<String, Object>();
                    outer.put("req", body);
                    Object r = HostBridge.qqHttpO().invoke(qh, new Object[]{outer, Boolean.TRUE});
                    if (r instanceof JSONObject) {
                        JSONArray arr = findQqSongArray((JSONObject) r);
                        if (arr != null && arr.length() > 0) {
                            out = HostBridge.qqJsonArrayToNk6(qa, arr);
                            if (out.isEmpty() && qa != null) {
                                JSONArray wrapped = new JSONArray();
                                for (int i = 0; i < arr.length(); i++) {
                                    JSONObject o = arr.optJSONObject(i);
                                    if (o != null) { JSONObject w = new JSONObject(); w.put("Track", o); wrapped.put(w); }
                                }
                                out = HostBridge.qqJsonArrayToNk6(qa, wrapped);
                            }
                            if (!out.isEmpty()) return out;
                        }
                    }
                } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static JSONArray findQqSongArray(Object node) {
        try {
            if (node instanceof JSONObject) {
                JSONObject o = (JSONObject) node;
                JSONArray names = o.names();
                if (names != null) {
                    for (int i = 0; i < names.length(); i++) {
                        Object v = o.opt(names.optString(i));
                        if (v instanceof JSONArray) {
                            JSONArray a = (JSONArray) v;
                            JSONObject j0 = a.length() > 0 ? a.optJSONObject(0) : null;
                            if (j0 != null && (j0.has("songmid") || j0.has("mid")) && (j0.has("name") || j0.has("title"))) return a;
                        } else if (v instanceof JSONObject) {
                            JSONArray sub = findQqSongArray(v);
                            if (sub != null) return sub;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static List<Object> fetchKgAlbumSongs(String albumId) {
        List<Object> out = new ArrayList<Object>();
        try {
            Object kg = HostBridge.kgApi();
            if (kg == null) return out;
            Class<?> contCls = Class.forName("n81");
            java.lang.reflect.Method m = null;
            for (java.lang.reflect.Method mm : kg.getClass().getMethods()) {
                if (mm.getName().equals("f") && mm.getParameterTypes().length == 4
                        && mm.getParameterTypes()[0] == String.class) { m = mm; break; }
            }
            if (m == null) return out;
            Object raw = HostBridge.callSuspend(m, kg, new Object[]{albumId, Integer.valueOf(1), Integer.valueOf(100)}, 10000L);
            out = HostBridge.nk6ListFromObject(raw, "kugou");
        } catch (Throwable ignored) {}
        return out;
    }

    public static String fetchNePlaylistName(long id) {
        try {
            Object api = HostBridge.neApi();
            Map<String, Object> m = new HashMap<String, Object>();
            m.put("id", String.valueOf(id));
            Object r = HostBridge.neW().invoke(api, new Object[]{"playlist/detail", m, Boolean.TRUE});
            if (r instanceof JSONObject) {
                JSONObject pl = ((JSONObject) r).optJSONObject("playlist");
                if (pl != null) return pl.optString("name", "");
            }
        } catch (Throwable ignored) {}
        return "";
    }

    public static String fetchNeAlbumTitle(long id) {
        try {
            Object api = HostBridge.neApi();
            Map<String, Object> m = new HashMap<String, Object>();
            m.put("id", String.valueOf(id));
            Object r = HostBridge.neW().invoke(api, new Object[]{"album", m, Boolean.TRUE});
            if (r instanceof JSONObject) {
                JSONObject al = ((JSONObject) r).optJSONObject("album");
                if (al != null) return al.optString("name", "");
            }
        } catch (Throwable ignored) {}
        return "";
    }

    // ---------------- HTTP / string helpers ----------------

    public static String readText(InputStream is, int maxBytes) {
        try {
            if (is == null) return "";
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n, total = 0;
            while ((n = is.read(buf)) > 0) {
                total += n;
                if (total > maxBytes) break;
                bos.write(buf, 0, n);
            }
            return bos.toString("UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }

    private static String fixUrl(String u) {
        if (u == null) return "";
        String s = u.trim();
        if (s.startsWith("http://")) s = "https://" + s.substring(7);
        return s;
    }

    private static String pickStr(JSONObject j, String[] keys) {
        for (String k : keys) {
            String v = j.optString(k, null);
            if (v != null && v.length() > 0 && !"null".equals(v)) return v.trim();
        }
        return "";
    }

    private static long pickLong(JSONObject j, String[] keys) {
        for (String k : keys) {
            if (!j.has(k)) continue;
            long v = j.optLong(k, 0L);
            if (v > 0) return v;
            try { v = Long.parseLong(j.optString(k, "").trim()); } catch (Throwable ignored) {}
            if (v > 0) return v;
        }
        return 0L;
    }
}
