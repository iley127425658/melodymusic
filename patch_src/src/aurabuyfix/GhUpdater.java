package aurabuyfix;

import android.app.Activity;
import android.app.DownloadManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * GitHub Releases based update checker for MelodyMusic (owner: iley127425658).
 * - Checks GitHub public Releases of the owner's repo (auto-discovers repo if not fixed).
 * - Compares by versionName (semantic numeric x.y.z comparison + normalized string), not only versionCode.
 * - Bridges into the app's native update pipeline (f53.F / f53.E -> Lic7) for the settings page and startup check.
 * - Also powers an in-app download -> progress -> system installer prompt ("hot update" style install flow).
 */
public final class GhUpdater {
    public static final String OWNER = "iley127425658";
    private static final String API = "https://api.github.com";
    private static final String NOTES_TOKEN = "auramod://github_release_notes";

    private static volatile String sLastNotes = "";
    private static volatile Context sAppCtx = null;

    public static final class Info {
        public String currentVersion = "";
        public long currentCode = 3000206L;
        public String versionName = "";      // remote versionName (or current if up-to-date)
        public String remoteRawTag = "";
        public String apkUrl = "";
        public String assetName = "";
        public long apkSize = 0L;
        public String notes = "";
        public String htmlUrl = "";
        public String repoFullName = "";
        public boolean newer = false;
        public String errorHint = "";
    }

    public static final class NoReleaseException extends Exception {
        public NoReleaseException(String msg) {
            super(msg);
        }
    }

    public interface CheckCallback {
        void onResult(Info info, String errorMessage);
    }

    private GhUpdater() {}

    public static void initContext(Context ctx) {
        if (ctx != null) sAppCtx = ctx.getApplicationContext();
    }

    public static Context appContext() {
        Context c = sAppCtx;
        if (c != null) return c;
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getDeclaredMethod("currentApplication");
            m.setAccessible(true);
            Object app = m.invoke(null);
            if (app instanceof Context) {
                sAppCtx = ((Context) app).getApplicationContext();
                return sAppCtx;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    // =====================================================================
    // Native bridge: f53.F(Lhc7;)Lic7; -> fetchNativeJson -> f53.U(String)
    // =====================================================================

    public static String fetchNativeJson(Object channelObj) {
        Context ctx = appContext();
        String localVn = ctx != null ? AppVer.currentVersionName(ctx) : "V4.0.2-qq";
        long localVc = ctx != null ? AppVer.currentVersionCode(ctx) : 3000206L;
        try {
            Info info = fetchLatest(ctx, localVn, localVc);
            sLastNotes = info.notes != null ? info.notes : "";
            JSONObject o = new JSONObject();
            // Native UI & startup check compare Lic7.a (VersionCode) > local 3000206.
            // Map versionName comparison result onto that without changing real manifest versionCode:
            long syntheticCode = info.newer ? (localVc + 1L) : localVc;
            o.put("VersionCode", String.valueOf(syntheticCode));
            o.put("VersionName", info.newer ? info.versionName : localVn);
            o.put("ReleaseNoteURL", NOTES_TOKEN);
            o.put("APKURL", info.apkUrl);
            o.put("APKSize", info.apkSize);
            return o.toString();
        } catch (Exception e) {
            throw new RuntimeException(e == null ? "github update fetch failed" : String.valueOf(e.getMessage()), e);
        }
    }

    /** Used by f53.E(String) entry hook: non-null means return directly; null falls back to native HTTP. */
    public static String cachedNotes(String url) {
        if (url != null && url.startsWith(NOTES_TOKEN)) {
            String n = sLastNotes;
            return n == null ? "" : n;
        }
        return null;
    }

    // =====================================================================
    // GitHub Releases client
    // =====================================================================

    public static void checkAsync(final Context ctx, final CheckCallback cb) {
        initContext(ctx);
        final Handler h = new Handler(Looper.getMainLooper());
        final String localVn = AppVer.currentVersionName(ctx);
        final long localVc = AppVer.currentVersionCode(ctx);
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    final Info info = fetchLatest(ctx, localVn, localVc);
                    sLastNotes = info.notes != null ? info.notes : "";
                    h.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onResult(info, null);
                        }
                    });
                } catch (final Exception e) {
                    h.post(new Runnable() {
                        @Override
                        public void run() {
                            String m = e.getMessage();
                            cb.onResult(null, m == null ? String.valueOf(e) : m);
                        }
                    });
                }
            }
        }, "gh-update-check").start();
    }

    private static Info fetchLatest(Context ctx, String localVn, long localVc) throws Exception {
        // 1. Locate repository: explicit pref override -> cached repo -> MelodyMusic direct -> user repos scan
        SharedPreferences sp = ctx != null ? ctx.getSharedPreferences("software_update", 0) : null;
        List<String> candidates = new ArrayList<String>();
        if (sp != null) {
            String manual = sp.getString("github_repo", null);
            if (manual != null && manual.trim().length() > 0) {
                String m = manual.trim();
                candidates.add(m.indexOf('/') >= 0 ? m : (OWNER + "/" + m));
            }
        }
        String cachedRepo = sp != null ? sp.getString("resolved_github_repo", null) : null;
        if (cachedRepo != null && cachedRepo.trim().length() > 0) {
            candidates.add(cachedRepo.trim());
        }
        candidates.add(OWNER + "/MelodyMusic");

        // Try known candidate repos directly (cheap: 1 request each)
        for (String fullRepo : candidates) {
            try {
                Info direct = fetchFromRepo(ctx, fullRepo, localVn, localVc);
                saveResolvedRepo(sp, fullRepo);
                return direct;
            } catch (Throwable ignored) {
            }
        }

        // Discover public repos of OWNER via GitHub REST API
        String reposJson = httpGet(API + "/users/" + OWNER + "/repos?per_page=100&sort=updated");
        JSONArray arr = new JSONArray(reposJson);
        List<JSONObject> repos = new ArrayList<JSONObject>();
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            if (o.optBoolean("fork", false)) continue;
            String full = o.optString("full_name", "");
            if (full.startsWith(OWNER + "/")) repos.add(o);
        }
        // Sort: MelodyMusic first, then names containing melody, aura, then others by original order
        Collections.sort(repos, new Comparator<JSONObject>() {
            @Override
            public int compare(JSONObject a, JSONObject b) {
                return Integer.valueOf(priority(a.optString("name", ""))).compareTo(priority(b.optString("name", "")));
            }
        });

        String lastErr = null;
        int tried = 0;
        for (JSONObject r : repos) {
            if (tried++ >= 12) break;
            String full = r.optString("full_name", "");
            if (full.length() == 0) continue;
            try {
                Info info = fetchFromRepo(ctx, full, localVn, localVc);
                saveResolvedRepo(sp, full);
                return info;
            } catch (Throwable t) {
                lastErr = t.getMessage();
            }
        }

        if (arr.length() == 0 && repos.isEmpty()) {
            throw new NoReleaseException("GitHub 账号 " + OWNER + " 下还没有公开仓库。\n\n请先创建仓库并发布 Release（Tag 如 V4.0.2），同时上传 APK 安装包附件。");
        }
        throw new NoReleaseException("暂未在 github.com/" + OWNER + " 找到包含 APK 安装包的 Release。\n\n请确认已发布 Release，Tag 填写版本号（如 V4.0.2），并上传 .apk 附件。"
                + (lastErr != null && lastErr.length() > 0 ? "\n（" + lastErr + "）" : ""));
    }

    private static int priority(String name) {
        String n = name.toLowerCase();
        if (n.equals("melodymusic")) return 0;
        if (n.contains("melody")) return 1;
        if (n.contains("aura")) return 2;
        return 3;
    }

    private static void saveResolvedRepo(SharedPreferences sp, String repo) {
        if (sp == null || repo == null) return;
        try {
            sp.edit().putString("resolved_github_repo", repo).apply();
        } catch (Throwable ignored) {}
    }

    private static Info fetchFromRepo(Context ctx, String fullRepo, String localVn, long localVc) throws Exception {
        String json = httpGet(API + "/repos/" + fullRepo + "/releases?per_page=10");
        JSONArray arr = new JSONArray(json);
        if (arr.length() == 0) throw new NoReleaseException("仓库暂无 Release");

        // Filter non-draft releases that carry an APK asset; pick highest versionName
        Info best = null;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject r = arr.optJSONObject(i);
            if (r == null || r.optBoolean("draft", false) || r.optBoolean("prerelease", false)) continue;
            JSONArray assets = r.optJSONArray("assets");
            JSONObject apkAsset = chooseApkAsset(assets, ctx);
            if (apkAsset == null) continue;

            String tag = r.optString("tag_name", "");
            String name = r.optString("name", "");
            String assetName = apkAsset.optString("name", "");
            String ver = extractVersionName(tag, name, assetName);
            if (ver == null || ver.length() == 0) ver = tag.trim().length() > 0 ? tag.trim() : localVn;

            Info cand = new Info();
            cand.currentVersion = localVn;
            cand.currentCode = localVc;
            cand.versionName = ver;
            cand.remoteRawTag = tag;
            cand.apkUrl = apkAsset.optString("browser_download_url", "");
            cand.assetName = assetName;
            cand.apkSize = apkAsset.optLong("size", 0L);
            cand.notes = cleanNotes(r.optString("body", ""));
            cand.htmlUrl = r.optString("html_url", "");
            cand.repoFullName = fullRepo;
            if (cand.apkUrl.length() == 0) continue;

            cand.newer = compareVersions(ver, localVn) > 0;
            if (best == null) {
                best = cand;
            } else {
                int c = compareVersions(cand.versionName, best.versionName);
                if (c > 0) best = cand;
            }
        }
        if (best == null) {
            throw new NoReleaseException("仓库 " + fullRepo + " 的 Release 中没有找到 .apk 附件。\n请上传安装包到 Release Assets 后再检查。");
        }
        // Display version: if up-to-date, show local versionName so UI reads consistently
        if (!best.newer) best.versionName = best.versionName;
        return best;
    }

    private static JSONObject chooseApkAsset(JSONArray assets) {
        return chooseApkAsset(assets, sAppCtx);
    }

    private static JSONObject chooseApkAsset(JSONArray assets, Context ctx) {
        if (assets == null || assets.length() == 0) return null;
        String pkg = null;
        try {
            Context c = ctx != null ? ctx : sAppCtx;
            if (c != null) pkg = c.getPackageName();
        } catch (Throwable ignored) {}
        List<String> names = new ArrayList<String>();
        for (int i = 0; i < assets.length(); i++) {
            JSONObject a = assets.optJSONObject(i);
            if (a == null) continue;
            String n = a.optString("name", "");
            if (n.toLowerCase().endsWith(".apk")) names.add(n);
        }
        String chosen = pickApkAssetName(names, pkg);
        if (chosen == null) return null;
        for (int i = 0; i < assets.length(); i++) {
            JSONObject a = assets.optJSONObject(i);
            if (a != null && chosen.equals(a.optString("name", ""))) return a;
        }
        return null;
    }

    /** Pure selection helper: coexist gets -coexist.apk (never -qq.apk), main qq gets -qq.apk. */
    static String pickApkAssetName(List<String> names, String pkgName) {
        if (names == null || names.isEmpty()) return null;
        boolean coexist = "com.melodymusic".equals(pkgName);
        String preferredSuffix = coexist ? "-coexist.apk" : "-qq.apk";
        String rejectedSuffix = coexist ? "-qq.apk" : "-coexist.apk";
        String first = null;
        String firstNotRejected = null;
        for (String raw : names) {
            if (raw == null) continue;
            String n = raw.toLowerCase(java.util.Locale.US);
            if (!n.endsWith(".apk")) continue;
            if (first == null) first = raw;
            if (!n.endsWith(rejectedSuffix) && firstNotRejected == null) firstNotRejected = raw;
            if (n.endsWith(preferredSuffix)) return raw;
        }
        if (firstNotRejected != null) return firstNotRejected;
        return first;
    }

    private static final Pattern VER_PATTERN = Pattern.compile("[Vv]\\d+(?:\\.\\d+)+(?:-[A-Za-z0-9]+)*");
    private static final Pattern NUM_CORE = Pattern.compile("(\\d+(?:\\.\\d+)+)");

    private static String extractVersionName(String tag, String name, String assetName) {
        String[] sources = new String[]{tag, name, assetName};
        for (String s : sources) {
            if (s == null) continue;
            Matcher m = VER_PATTERN.matcher(s);
            if (m.find()) {
                String v = m.group();
                return "V" + v.substring(1);
            }
        }
        return null;
    }

    /**
     * Compare versionNames semantically by numeric core first (4.0.1 > 4.0.0), then normalized string.
     * Returns positive if a > b, 0 if equal, negative if a < b.
     */
    public static int compareVersions(String aRaw, String bRaw) {
        String a = aRaw == null ? "" : aRaw.trim();
        String b = bRaw == null ? "" : bRaw.trim();
        if (a.equalsIgnoreCase(b)) return 0;
        long[] na = numParts(a);
        long[] nb = numParts(b);
        if (na != null && nb != null) {
            int len = Math.max(na.length, nb.length);
            for (int i = 0; i < len; i++) {
                long x = i < na.length ? na[i] : 0L;
                long y = i < nb.length ? nb[i] : 0L;
                if (x != y) return x > y ? 1 : -1;
            }
        }
        if (na != null && nb != null) return 0;
        String an = a.toLowerCase();
        String bn = b.toLowerCase();
        int da = an.indexOf('-');
        int db = bn.indexOf('-');
        if (da > 0) an = an.substring(0, da);
        if (db > 0) bn = bn.substring(0, db);
        if (an.startsWith("v")) an = an.substring(1);
        if (bn.startsWith("v")) bn = bn.substring(1);
        if (an.equals(bn)) return 0;
        return an.compareTo(bn) > 0 ? 1 : -1;
    }

    private static long[] numParts(String s) {
        Matcher m = NUM_CORE.matcher(s);
        if (!m.find()) return null;
        String[] parts = m.group(1).split("\\.");
        long[] out = new long[parts.length];
        try {
            for (int i = 0; i < parts.length; i++) {
                out[i] = Long.parseLong(parts[i]);
            }
            return out;
        } catch (Exception e) {
            return null;
        }
    }

    private static String cleanNotes(String raw) {
        if (raw == null) return "";
        String s = raw.replace("\r\n", "\n").replace('\r', '\n').trim();
        if (s.length() == 0) return "";
        String[] lines = s.split("\n");
        List<String> bullets = new ArrayList<String>();
        StringBuilder cur = new StringBuilder();
        boolean skipSection = false;
        boolean sawSection = false;
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i].trim();
            if (line.length() == 0) {
                if (cur.length() > 0) { addBullet(bullets, cur.toString()); cur.setLength(0); }
                continue;
            }
            String plain = stripMd(line);
            if (line.startsWith("#")) {
                if (cur.length() > 0) { addBullet(bullets, cur.toString()); cur.setLength(0); }
                String heading = plain;
                boolean isPkgSec = containsAny(heading, "安装包选择", "如何选择", "安装包说明", "下载地址", "下载方式", "校验", "哈希", "SHA", "验证安装");
                boolean isChangeSec = containsAny(heading, "更新内容", "更新日志", "更新说明", "本次更新", "更新明细", "主要改动", "改进内容");
                skipSection = isPkgSec;
                if (isChangeSec) sawSection = true;
                continue;
            }
            if (skipSection) continue;
            // Skip package install instructions lines and bare attachment links.
            if (line.startsWith("![")) continue;
            if (plain.startsWith("http://") || plain.startsWith("https://")) continue;
            if (containsAny(plain, "MelodyMusicV", "-coexist.apk", "-qq.apk") && plain.length() < 120 && !containsAny(plain, "支持", "优化", "新增", "修复", "适配")) {
                if (containsAny(plain, "安装包", "下载", "附件", "版本选择", "主版", "共存版下载")) continue;
            }
            if (containsAny(plain, "Release 页面", "点击下载安装包", "直接下载")) continue;

            boolean isItem = line.matches("^([-+*]|\\d+[.)、])\\s+.*") || line.startsWith("•");
            String body = plain.replaceFirst("^([-+*]|\\d+[.)、])\\s*", "").replaceFirst("^•\\s*", "").trim();
            if (body.length() == 0) continue;
            if (isItem) {
                if (cur.length() > 0) { addBullet(bullets, cur.toString()); cur.setLength(0); }
                cur.append(body);
            } else {
                if (cur.length() == 0) cur.append(body);
                else if (cur.charAt(cur.length() - 1) == '。' || cur.charAt(cur.length() - 1) == '；') {
                    addBullet(bullets, cur.toString());
                    cur.setLength(0);
                    cur.append(body);
                } else {
                    cur.append(" ").append(body);
                }
            }
            if (bullets.size() >= 8 && cur.length() > 0) break;
        }
        if (cur.length() > 0 && bullets.size() < 8) addBullet(bullets, cur.toString());

        if (bullets.isEmpty()) {
            // Fallback: short cleaned plain text without markdown.
            String p = stripMd(raw).replaceAll("https?://\\S+", "").trim();
            if (p.length() > 600) p = p.substring(0, 600) + "…";
            return p;
        }
        StringBuilder out = new StringBuilder();
        int max = Math.min(bullets.size(), 8);
        boolean more = bullets.size() > 8 || cur.length() > 0 && bullets.size() >= 8;
        int totalChars = 0;
        for (int i = 0; i < max; i++) {
            String b = bullets.get(i);
            if (b.length() > 120) b = b.substring(0, 118) + "…";
            if (out.length() + b.length() + 3 > 1400) { more = true; break; }
            out.append("• ").append(b).append("\n");
            totalChars += b.length();
        }
        String res = out.toString().trim();
        if (bullets.size() > 8 || raw.trim().split("\n").length > lines.length + 30) {
            // conservative: only mark more if we actually capped at 8 bullets
        }
        if (bullets.size() >= 8) res = res + "\n…其余改动见详情页";
        return res;
    }

    private static void addBullet(List<String> list, String s) {
        String t = s == null ? "" : s.trim();
        if (t.length() > 0 && list.size() < 9) list.add(t);
    }

    private static boolean containsAny(String s, String... keys) {
        if (s == null) return false;
        String ls = s.toLowerCase(java.util.Locale.US);
        for (String k : keys) {
            if (k != null && ls.contains(k.toLowerCase(java.util.Locale.US))) return true;
        }
        return false;
    }

    private static String stripMd(String s) {
        if (s == null) return "";
        String t = s.trim();
        t = t.replaceAll("!\\[([^\\]]*)\\]\\([^\\)]*\\)", "$1");
        t = t.replaceAll("\\[([^\\]]*)\\]\\([^\\)]*\\)", "$1");
        t = t.replaceAll("`+", "");
        t = t.replaceAll("\\*\\*", "");
        t = t.replaceAll("__", "");
        t = t.replaceAll("~~", "");
        t = t.replaceAll("\\*", "");
        t = t.replaceAll("https?://\\S+", "");
        t = t.replaceAll("^#+\\s*", "");
        return t.trim();
    }

    private static String httpGet(String urlStr) throws Exception {
        HttpURLConnection conn = null;
        InputStream in = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(10000);
            conn.setReadTimeout(15000);
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Accept", "application/vnd.github+json");
            conn.setRequestProperty("User-Agent", "MelodyMusic-GitHub-Updater");
            int code = conn.getResponseCode();
            in = code >= 200 && code < 300 ? conn.getInputStream() : conn.getErrorStream();
            String body = readAll(in);
            if (code < 200 || code >= 300) {
                if (code == 403 || code == 429) {
                    throw new Exception("GitHub API 请求频率受限（HTTP " + code + "），请稍后再试");
                }
                throw new Exception("HTTP " + code + " for " + urlStr);
            }
            return body;
        } finally {
            if (in != null) {
                try { in.close(); } catch (Exception ignored) {}
            }
            if (conn != null) conn.disconnect();
        }
    }

    private static String readAll(InputStream in) throws Exception {
        if (in == null) return "";
        BufferedReader br = new BufferedReader(new InputStreamReader(in, Charset.forName("UTF-8")), 8192);
        StringBuilder sb = new StringBuilder();
        char[] buf = new char[4096];
        int n;
        while ((n = br.read(buf)) != -1) {
            sb.append(buf, 0, n);
        }
        return sb.toString();
    }

    // =====================================================================
    // In-app APK download + progress query + installer launch (DownloadManager)
    // =====================================================================

    public static long startDownload(Context ctx, Info info) throws Exception {
        DownloadManager dm = (DownloadManager) ctx.getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null) throw new IllegalStateException("系统下载服务不可用");
        Uri uri = Uri.parse(info.apkUrl);
        DownloadManager.Request req = new DownloadManager.Request(uri);
        String verLabel = info.versionName != null ? info.versionName : info.remoteRawTag;
        req.setTitle("MelodyMusic v" + verLabel);
        req.setDescription("下载更新");
        req.setMimeType("application/vnd.android.package-archive");
        req.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
        // Prefer remote versionName in filename; honor channel suffix in asset name if present
        String fname;
        if (info.assetName != null && info.assetName.toLowerCase().endsWith(".apk")
                && info.assetName.startsWith("MelodyMusic")) {
            fname = info.assetName;
        } else {
            fname = AppVer.apkFileName(ctx, verLabel);
        }
        req.setDestinationInExternalFilesDir(ctx, Environment.DIRECTORY_DOWNLOADS, fname);
        return dm.enqueue(req);
    }

    public static final class Progress {
        public long id = -1L;
        public int status = -1;
        public long downloaded = 0L;
        public long total = 0L;
        public int percent = 0;
        public boolean found = false;
    }

    public static Progress queryDownload(Context ctx, long downloadId) {
        Progress p = new Progress();
        p.id = downloadId;
        DownloadManager dm = (DownloadManager) ctx.getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null || downloadId < 0) return p;
        Cursor c = null;
        try {
            DownloadManager.Query q = new DownloadManager.Query().setFilterById(downloadId);
            c = dm.query(q);
            if (c != null && c.moveToFirst()) {
                p.found = true;
                int stIdx = c.getColumnIndex(DownloadManager.COLUMN_STATUS);
                if (stIdx >= 0) p.status = c.getInt(stIdx);
                int dlIdx = c.getColumnIndex(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR);
                if (dlIdx >= 0) p.downloaded = c.getLong(dlIdx);
                int ttIdx = c.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES);
                if (ttIdx >= 0) p.total = c.getLong(ttIdx);
                if (p.total > 0) {
                    int pct = (int) (p.downloaded * 100L / p.total);
                    p.percent = pct < 0 ? 0 : (pct > 100 ? 100 : pct);
                } else if (p.status == DownloadManager.STATUS_SUCCESSFUL) {
                    p.percent = 100;
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (c != null) {
                try { c.close(); } catch (Throwable ignored) {}
            }
        }
        return p;
    }

    public static void removeDownload(Context ctx, long downloadId) {
        try {
            DownloadManager dm = (DownloadManager) ctx.getSystemService(Context.DOWNLOAD_SERVICE);
            if (dm != null && downloadId >= 0) dm.remove(downloadId);
        } catch (Throwable ignored) {}
    }

    public static void launchInstall(Context ctx, long downloadId) throws Exception {
        DownloadManager dm = (DownloadManager) ctx.getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null) throw new IllegalStateException("下载服务不可用");
        Uri uri = dm.getUriForDownloadedFile(downloadId);
        if (uri == null) {
            throw new IllegalStateException("未找到已下载的安装包文件");
        }
        Intent it = new Intent(Intent.ACTION_VIEW);
        it.setDataAndType(uri, "application/vnd.android.package-archive");
        it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION);
        ctx.startActivity(it);
    }
}
