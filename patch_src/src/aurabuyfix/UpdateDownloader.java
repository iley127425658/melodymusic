package aurabuyfix;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Self-managed in-app APK updater downloader:
 * - Mirror probing & fastest source selection (cached remote mirror list, 24h, built-in fallback)
 * - 4 parallel HTTP Range chunk downloads (1MB IO buffers, per-chunk resume) with multi-mirror retry
 * - SHA-256 + byte-size + PK zip header verification before install
 * - Notification-channel progress (channel update_download) + tap-to-install notification
 * - Browser release-page fallback on failure; background download survives dialog dismissal.
 */
public final class UpdateDownloader {
    public interface Listener {
        void onProgress(long downloaded, long total, int percent, long bytesPerSec, String phase);
        void onDone(File file);
        void onFailed(String reason);
    }

    private static final String CH_NOTIF = "update_download";
    private static final int NOTIF_ID = 0x4D554431; // 'MUD1'
    private static final String PREFS_NAME = "aura_update_prefs";
    private static final String KEY_MIRRORS_JSON = "mirrors_json";
    private static final String KEY_MIRRORS_TIME = "mirrors_time";
    private static final long MIRRORS_TTL_MS = 24L * 60 * 60 * 1000;

    private static final String[] DEFAULT_MIRRORS = new String[]{
            "https://ghfast.top/",
            "https://gh-proxy.com/",
            "https://ghproxy.net/",
            "https://mirror.ghproxy.com/"
    };

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    // Singleton state
    private static volatile UpdateDownloader sCurrent;

    private final Context appCtx;
    private final GhUpdater.Info info;
    private volatile Listener listener;
    private volatile boolean cancelled = false;
    private volatile boolean running = true;
    private volatile String phase = "正在测速选择下载源…";
    private volatile long lastDl = 0L, lastTotal = 0L, lastSpeed = 0L;
    private volatile int lastPercent = 0;
    private volatile File completedFile = null;
    private volatile String failReason = null;

    private final Set<HttpURLConnection> activeConns = Collections.synchronizedSet(new HashSet<HttpURLConnection>());
    private volatile Thread workerThread;
    private final ConcurrentLinkedQueue<long[]> workersDoneBytes = new ConcurrentLinkedQueue<long[]>(); // {done, end+1-start} for active workers
    private long baseDoneBeforeChunkMode = 0L;

    // Result history for dialog reopen after completion/failure
    private static volatile File sLastCompletedFile = null;
    private static volatile String sLastCompletedInfoVersion = null;

    public static synchronized boolean isRunning() {
        UpdateDownloader d = sCurrent;
        return d != null && d.running;
    }

    public static File lastCompletedFile() { return sLastCompletedFile; }
    public static String lastCompletedVersion() { return sLastCompletedInfoVersion; }

    public static synchronized UpdateDownloader current() { return sCurrent; }

    /** Starts a new download (or attaches listener to the existing running one if same version). */
    public static synchronized UpdateDownloader start(Context ctx, GhUpdater.Info info, Listener l) {
        if (ctx == null || info == null) throw new IllegalArgumentException("ctx/info null");
        UpdateDownloader old = sCurrent;
        if (old != null && old.running) {
            if (sameAsset(old.info, info)) {
                if (l != null) {
                    old.listener = l;
                    old.notifyProgressCallback(old.phase);
                }
                return old;
            }
            old.cancel();
        }
        UpdateDownloader d = new UpdateDownloader(ctx.getApplicationContext(), info, l);
        sCurrent = d;
        d.startBackground();
        return d;
    }

    private static boolean sameAsset(GhUpdater.Info a, GhUpdater.Info b) {
        if (a == null || b == null) return false;
        String u1 = a.apkUrl == null ? "" : a.apkUrl;
        String u2 = b.apkUrl == null ? "" : b.apkUrl;
        return u1.equals(u2);
    }

    public static void attachListener(Listener l) {
        UpdateDownloader d = sCurrent;
        if (d != null) d.listener = l;
    }

    public static void detachListener(Listener l) {
        UpdateDownloader d = sCurrent;
        if (d != null && (l == null || d.listener == l)) d.listener = null;
    }

    private UpdateDownloader(Context ctx, GhUpdater.Info info, Listener l) {
        this.appCtx = ctx;
        this.info = info;
        this.listener = l;
    }

    public boolean isRunningSelf() { return running; }

    public void attach(Listener l) {
        this.listener = l;
        if (running) {
            notifyProgressCallback(phase);
        }
    }

    public void detach(Listener l) {
        if (this.listener == l || l == null) this.listener = null;
    }

    public void cancel() {
        cancelled = true;
        phase = "已取消";
        synchronized (activeConns) {
            for (HttpURLConnection c : activeConns) {
                try { c.disconnect(); } catch (Throwable ignored) {}
            }
            activeConns.clear();
        }
        synchronized (MAIN) {
            if (workerThread != null) {
                try { workerThread.interrupt(); } catch (Throwable ignored) {}
            }
        }
    }

    private void startBackground() {
        Thread t = new Thread(new Runnable() {
            @Override public void run() { runDownload(); }
        }, "aura-update-downloader");
        workerThread = t;
        t.start();
    }

    // ======================================================================
    // Main download pipeline (runs on workerThread)
    // ======================================================================

    private void runDownload() {
        NotificationManager nm = ensureChannel();
        try {
            if (cancelled) throw new CancelledException();
            String origUrl = info.apkUrl;
            if (origUrl == null || origUrl.length() == 0) throw new Exception("更新安装包地址为空");
            String asset = safeFileName(info.assetName != null && info.assetName.length() > 0
                    ? info.assetName : ("MelodyMusic-" + verLabel() + ".apk"));

            List<String> candidates = buildCandidateUrls(origUrl);
            phase = "正在测速选择下载源…";
            notifyProgressCallback(phase);
            long probeTotal = info.apkSize > 0 ? info.apkSize : 0L;
            pushProgress(0L, probeTotal, 0, 0L, phase, nm);

            final List<String> sortedUrls = probeAndSort(candidates);
            if (sortedUrls.isEmpty()) throw new Exception("所有下载源均连接超时，请检查网络后重试");

            // Check if final already exists and verified -> instant install
            File dir = workDir(appCtx);
            File target = new File(dir, asset);
            if (target.exists() && verifyFile(target, false)) {
                completedFile = target;
                sLastCompletedFile = target;
                sLastCompletedInfoVersion = info.versionName;
                running = false;
                notifyDoneNotification(nm, target);
                postDone(target);
                return;
            }

            Exception lastErr = null;
            boolean ok = false;
            // Try sorted mirrors in order until one fully downloads
            for (int mIdx = 0; mIdx < sortedUrls.size() && mIdx < 4; mIdx++) {
                if (cancelled) throw new CancelledException();
                String baseUrl = sortedUrls.get(mIdx);
                phase = (mIdx == 0 ? "正在下载…" : "切换下载源重试…");
                try {
                    downloadWithChunksOrStream(baseUrl, target, nm);
                    ok = true;
                    break;
                } catch (CancelledException ce) {
                    throw ce;
                } catch (Throwable t) {
                    lastErr = (t instanceof Exception) ? (Exception) t : new Exception(String.valueOf(t));
                }
            }
            if (!ok) throw (lastErr != null ? lastErr : new Exception("下载失败"));

            phase = "正在校验安装包完整性…";
            notifyProgressCallback(phase);
            if (!verifyFile(target, true)) {
                try { target.delete(); } catch (Throwable ignored) {}
                throw new Exception("安装包大小或 SHA-256 校验不匹配，文件已自动删除");
            }
            File tmpTrash = target; // cleanup partials handled in download method on success
            cleanPartFiles(target);
            sLastCompletedFile = target;
            sLastCompletedInfoVersion = info.versionName;
            completedFile = target;
            running = false;
            phase = "下载完成";
            lastPercent = 100;
            pushProgress(target.length(), target.length(), 100, lastSpeed, phase, nm);
            notifyDoneNotification(nm, target);
            postDone(target);
        } catch (CancelledException ce) {
            running = false;
            cancelNotif(nm);
            String msg = "已取消下载（已下载分块保留，重试可断点续传）";
            failReason = msg;
            postFail(msg);
        } catch (Throwable t) {
            running = false;
            String msg = t.getMessage();
            if (msg == null || msg.length() == 0) msg = String.valueOf(t);
            failReason = msg;
            cancelNotif(nm);
            postFail(msg);
        }
    }

    private static final class CancelledException extends Exception {}

    private static String verLabel(GhUpdater.Info info) {
        String v = info.versionName != null && info.versionName.length() > 0 ? info.versionName : info.remoteRawTag;
        return v == null ? "latest" : v;
    }

    private String verLabel() { return verLabel(info); }

    private static String safeFileName(String raw) {
        String s = raw.replace('\\', '_').replace('/', '_').replace(':', '_').trim();
        if (s.length() == 0) s = "MelodyMusic-update.apk";
        if (!s.toLowerCase(Locale.US).endsWith(".apk")) s = s + ".apk";
        return s;
    }

    private static File workDir(Context ctx) throws Exception {
        File base = null;
        try {
            File ext = ctx.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if (ext != null) base = new File(ext, "updates");
        } catch (Throwable ignored) {}
        if (base == null) base = new File(ctx.getFilesDir(), "updates");
        if (!base.exists() && !base.mkdirs() && !base.isDirectory()) {
            base = new File(ctx.getFilesDir(), "updates");
            base.mkdirs();
        }
        return base;
    }

    // ======================================================================
    // Mirrors & probing
    // ======================================================================

    private List<String> loadMirrorPrefixes() {
        ArrayList<String> list = new ArrayList<String>();
        SharedPreferences sp = appCtx.getSharedPreferences(PREFS_NAME, 0);
        try {
            long now = System.currentTimeMillis();
            long ts = sp.getLong(KEY_MIRRORS_TIME, 0L);
            String cached = sp.getString(KEY_MIRRORS_JSON, null);
            String json = null;
            if (cached != null && now - ts < MIRRORS_TTL_MS) {
                json = cached;
            } else {
                String fetched = tryFetchRemoteMirrors();
                if (fetched != null) {
                    json = fetched;
                    sp.edit().putString(KEY_MIRRORS_JSON, fetched).putLong(KEY_MIRRORS_TIME, now).apply();
                } else if (cached != null) {
                    json = cached;
                }
            }
            if (json != null) parseMirrorJsonInto(json, list);
        } catch (Throwable ignored) {}
        for (String m : DEFAULT_MIRRORS) {
            if (!list.contains(m)) list.add(m);
        }
        return list;
    }

    private String tryFetchRemoteMirrors() {
        String repo = info.repoFullName != null && info.repoFullName.contains("/") ? info.repoFullName : ("iley127425658/MelodyMusic");
        String[] branches = new String[]{"main", "master"};
        for (String br : branches) {
            String u = "https://raw.githubusercontent.com/" + repo + "/" + br + "/update_mirrors.json";
            String body = httpGetSmall(u, 6000, 6000);
            if (body != null && (body.trim().startsWith("[") || body.trim().startsWith("{"))) {
                return body;
            }
        }
        return null;
    }

    private static void parseMirrorJsonInto(String json, List<String> out) {
        String t = json.trim();
        JSONArray arr = null;
        if (t.startsWith("[")) {
            try { arr = new JSONArray(t); } catch (Throwable ignored) {}
        } else if (t.startsWith("{")) {
            try {
                JSONObject o = new JSONObject(t);
                JSONArray m = o.optJSONArray("mirrors");
                if (m != null) arr = m;
                JSONArray list = o.optJSONArray("prefixes");
                if (arr == null && list != null) arr = list;
            } catch (Throwable ignored) {}
        }
        if (arr == null) return;
        for (int i = 0; i < arr.length(); i++) {
            Object v = arr.opt(i);
            if (v instanceof String) {
                String s = ((String) v).trim();
                if (s.length() > 0 && s.startsWith("http")) out.add(s);
            } else if (v instanceof JSONObject) {
                String s = ((JSONObject) v).optString("url", ((JSONObject) v).optString("prefix", "")).trim();
                if (s.length() > 0 && s.startsWith("http")) out.add(s);
            }
        }
    }

    private List<String> buildCandidateUrls(String origUrl) {
        List<String> prefixes = loadMirrorPrefixes();
        List<String> out = new ArrayList<String>();
        // Direct URL first-class candidate + mirrors
        out.add(origUrl);
        for (String p : prefixes) {
            String u = p.contains("{url}") ? p.replace("{url}", origUrl) : (p.endsWith("/") ? p + origUrl : p + "/" + origUrl);
            if (!out.contains(u)) out.add(u);
        }
        return out;
    }

    private static final class ProbeRes {
        String url;
        long cost;      // ms + penalty, smaller is better
        long total;     // -1 unknown
        boolean rangeOk;
        boolean ok;
    }

    private List<String> probeAndSort(List<String> candidates) {
        if (candidates.isEmpty()) return candidates;
        // Probe up to 6 candidates in parallel (direct + top mirrors)
        final List<String> sub = candidates.subList(0, Math.min(candidates.size(), 6));
        final List<ProbeRes> results = Collections.synchronizedList(new ArrayList<ProbeRes>());
        List<Thread> threads = new ArrayList<Thread>();
        for (int i = 0; i < sub.size(); i++) {
            final int idx = i;
            final String u = sub.get(i);
            Thread t = new Thread(new Runnable() {
                @Override public void run() {
                    ProbeRes r = probeOne(u, idx);
                    if (r.ok) results.add(r);
                }
            }, "gh-probe-" + idx);
            t.setDaemon(true);
            threads.add(t);
            t.start();
        }
        long deadline = System.currentTimeMillis() + 6500L;
        for (Thread t : threads) {
            long rem = deadline - System.currentTimeMillis();
            if (rem <= 0) break;
            try { t.join(rem); } catch (Throwable ignored) {}
        }
        Collections.sort(results, new Comparator<ProbeRes>() {
            @Override public int compare(ProbeRes a, ProbeRes b) {
                return Long.compare(a.cost, b.cost);
            }
        });
        List<String> out = new ArrayList<String>();
        for (ProbeRes r : results) out.add(r.url);
        // If probing timed out for everything, fall back to candidate order so download retries can still try.
        if (out.isEmpty()) out.addAll(candidates);
        else for (String c : candidates) if (!out.contains(c)) out.add(c);
        return out;
    }

    private ProbeRes probeOne(String url, int priorityIdx) {
        ProbeRes r = new ProbeRes();
        r.url = url;
        long t0 = System.currentTimeMillis();
        HttpURLConnection c = null;
        try {
            URL u = new URL(url);
            c = (HttpURLConnection) u.openConnection();
            c.setInstanceFollowRedirects(true);
            c.setConnectTimeout(4000);
            c.setReadTimeout(4500);
            c.setRequestProperty("User-Agent", "MelodyMusic-GitHub-Updater");
            c.setRequestProperty("Range", "bytes=0-1023");
            c.setRequestMethod("GET");
            int code = c.getResponseCode();
            long total = info.apkSize;
            if (code == 206) {
                r.rangeOk = true;
                String cr = c.getHeaderField("Content-Range");
                if (cr != null && cr.contains("/")) {
                    try { long tot = Long.parseLong(cr.substring(cr.lastIndexOf('/') + 1).trim()); if (tot > 0) total = tot; } catch (Throwable ignored) {}
                }
            } else if (code >= 200 && code < 300) {
                r.rangeOk = false;
                long cl = c.getContentLengthLong();
                if (cl > 0) total = cl;
            } else {
                r.cost = Long.MAX_VALUE;
                return r;
            }
            InputStream in = c.getInputStream();
            byte[] buf = new byte[1024];
            int read = 0;
            while (read < 1024) {
                int n = in.read(buf, read, 1024 - read);
                if (n < 0) break;
                read += n;
            }
            try { in.close(); } catch (Throwable ignored) {}
            long elapsed = Math.max(1L, System.currentTimeMillis() - t0);
            r.total = total;
            // Slight preference for direct URL (idx==0) on ties: +0 penalty direct, +30ms per mirror priority
            r.cost = elapsed + (priorityIdx == 0 ? 0L : (20L + priorityIdx * 10L));
            r.ok = read > 0;
            return r;
        } catch (Throwable t) {
            r.cost = Long.MAX_VALUE;
            r.ok = false;
            return r;
        } finally {
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
    }

    // ======================================================================
    // Download execution: 4-chunk ranged download, fallback to single stream
    // ======================================================================

    private void downloadWithChunksOrStream(String baseUrl, File target, NotificationManager nm) throws Exception {
        File dir = target.getParentFile();
        // Determine expected size and range support from baseUrl
        long expected = info.apkSize;
        boolean rangeSupported = expected >= 4L * 1024 * 1024; // chunk mode only if size known and >=4MB
        ProbeRes pr = probeOne(baseUrl, 1);
        if (pr.ok) {
            if (pr.total > 0) expected = pr.total;
            rangeSupported = pr.rangeOk && expected >= 4L * 1024 * 1024;
        } else {
            // Try next candidates for download phase inside workers
        }

        if (rangeSupported) {
            try {
                downloadChunks(baseUrl, expected, target, nm);
            } catch (Throwable chunkErr) {
                if (cancelled) throw new CancelledException();
                downloadSingleStream(baseUrl, expected, target, nm);
            }
        } else {
            downloadSingleStream(baseUrl, expected, target, nm);
        }
        if (cancelled) throw new CancelledException();
        // Clean temp chunk files before rename handled in caller (cleanPartFiles)
        if (target.exists() && target.length() > 0) {
            // Done bytes already pushed 100%
        }
    }

    private void downloadChunks(String baseUrl, final long totalSize, final File target, final NotificationManager nm) throws Exception {
        final File partDir = new File(target.getParentFile(), target.getName() + ".chunks");
        if (!partDir.exists()) partDir.mkdirs();
        final File stateFile = new File(partDir, "meta.json");

        // Validate existing partial against meta.json (url + size) -> if mismatched, delete chunks to avoid corruption
        boolean validPartial = false;
        try {
            if (stateFile.exists()) {
                StringBuilder sb = new StringBuilder();
                InputStream in = new FileInputStream(stateFile);
                byte[] b = new byte[1024]; int n;
                while ((n = in.read(b)) != -1) sb.append(new String(b, 0, n, "UTF-8"));
                in.close();
                JSONObject mo = new JSONObject(sb.toString());
                if (mo.optLong("total", -1L) == totalSize && baseUrl.equals(mo.optString("baseUrl", ""))) {
                    validPartial = true;
                }
            }
        } catch (Throwable ignored) {}
        if (!validPartial) {
            deleteQuietDir(partDir);
            partDir.mkdirs();
            try {
                JSONObject mo = new JSONObject();
                mo.put("total", totalSize);
                mo.put("baseUrl", baseUrl);
                FileOutputStream fos = new FileOutputStream(stateFile);
                fos.write(mo.toString().getBytes("UTF-8"));
                fos.close();
            } catch (Throwable ignored) {}
        }

        final long chunkLen = (totalSize + 3L) / 4L;
        final File[] chunkFiles = new File[4];
        final long[] rangesStart = new long[4];
        final long[] rangesEnd = new long[4]; // inclusive
        for (int i = 0; i < 4; i++) {
            chunkFiles[i] = new File(partDir, "chunk_" + i);
            rangesStart[i] = i * chunkLen;
            rangesEnd[i] = (i == 3) ? (totalSize - 1L) : Math.min(totalSize - 1L, (i + 1L) * chunkLen - 1L);
        }

        phase = "正在分块下载…";
        final long startTime = System.currentTimeMillis();
        // Initial done from existing chunk files
        long[] doneInit = new long[4];
        for (int i = 0; i < 4; i++) {
            long expectLen = rangesEnd[i] - rangesStart[i] + 1L;
            long curLen = chunkFiles[i].exists() ? chunkFiles[i].length() : 0L;
            if (curLen > expectLen) { // corrupt/oversized partial -> truncate by restarting this chunk
                try { chunkFiles[i].delete(); } catch (Throwable ignored) {}
                curLen = 0L;
            }
            doneInit[i] = curLen;
        }
        final long[] doneBytes = doneInit;

        // Progress reporter thread (light polling of doneBytes)
        final boolean[] stopReporter = new boolean[]{false};
        final long[] lastSampleDone = new long[]{sum(doneBytes)};
        final long[] lastSampleTime = new long[]{System.currentTimeMillis()};
        Thread reporter = new Thread(new Runnable() {
            @Override public void run() {
                long lastNotif = 0L;
                while (!stopReporter[0] && !cancelled) {
                    long now = System.currentTimeMillis();
                    long curDone = sum(doneBytes);
                    long dt = now - lastSampleTime[0];
                    if (dt >= 350L) {
                        long spd = (curDone - lastSampleDone[0]) * 1000L / dt;
                        if (spd < 0) spd = 0;
                        lastSampleDone[0] = curDone;
                        lastSampleTime[0] = now;
                        lastSpeed = spd;
                        lastTotal = totalSize;
                        lastDl = curDone;
                        int pct = (int) Math.min(99L, curDone * 100L / Math.max(1L, totalSize));
                        lastPercent = pct;
                        notifyProgressCallback(phase);
                        if (now - lastNotif >= 600L) {
                            pushProgress(curDone, totalSize, pct, spd, phase, nm);
                            lastNotif = now;
                        }
                    }
                    try { Thread.sleep(300L); } catch (Throwable ignored) { return; }
                }
            }
        }, "aura-dl-progress");
        reporter.start();

        try {
            // Up to 4 rounds (mirror fallback each round if a worker fails)
            List<String> allCandidates = buildCandidateUrls(info.apkUrl);
            List<String> orderedUrls = new ArrayList<String>();
            orderedUrls.add(baseUrl);
            for (String u : allCandidates) if (!orderedUrls.contains(u)) orderedUrls.add(u);

            int maxRounds = Math.min(orderedUrls.size(), 4);
            for (int round = 0; round < maxRounds; round++) {
                if (cancelled) throw new CancelledException();
                final String useUrl = orderedUrls.get(round);
                final AtomicInteger errors = new AtomicInteger(0);
                final ConcurrentLinkedQueue<String> errMsgs = new ConcurrentLinkedQueue<String>();
                Thread[] ts = new Thread[4];
                for (int i = 0; i < 4; i++) {
                    final int idx = i;
                    ts[i] = new Thread(new Runnable() {
                        @Override public void run() {
                            long expLen = rangesEnd[idx] - rangesStart[idx] + 1L;
                            long cur = doneBytes[idx];
                            if (cur >= expLen) return; // already complete from prior run
                            int attempt = 0;
                            while (cur < expLen && attempt < 3 && !cancelled) {
                                attempt++;
                                try {
                                    downloadRangeOnce(useUrl, rangesStart[idx] + cur, rangesEnd[idx],
                                            chunkFiles[idx], cur, doneBytes, idx, expLen);
                                    cur = doneBytes[idx];
                                } catch (Throwable t) {
                                    cur = chunkFiles[idx].exists() ? chunkFiles[idx].length() : 0L;
                                    doneBytes[idx] = cur;
                                    if (t instanceof CancelledException) break;
                                }
                            }
                            if (doneBytes[idx] < expLen && !cancelled) {
                                errors.incrementAndGet();
                                errMsgs.add("chunk " + idx + " incomplete");
                            }
                        }
                    }, "aura-chunk-" + idx);
                    ts[i].start();
                }
                for (Thread t : ts) {
                    try { t.join(); } catch (Throwable ignored) {}
                }
                if (cancelled) throw new CancelledException();
                if (errors.get() == 0) break; // all chunks complete!
                // If not all complete and this is last round -> fail
                if (round == maxRounds - 1) {
                    throw new Exception("分块下载未完成（" + (errors.get()) + " 个分块失败）");
                }
            }

            stopReporter[0] = true;
            try { reporter.join(1000L); } catch (Throwable ignored) {}

            // Concatenate chunks to target.tmp then atomic-ish rename to target
            phase = "正在合并文件…";
            notifyProgressCallback(phase);
            File tmp = new File(target.getParentFile(), target.getName() + ".tmp");
            FileOutputStream fos = new FileOutputStream(tmp);
            BufferedOutputStream bos = new BufferedOutputStream(fos, 262144);
            long written = 0L;
            for (int i = 0; i < 4; i++) {
                File cf = chunkFiles[i];
                FileInputStream fis = new FileInputStream(cf);
                BufferedInputStream bis = new BufferedInputStream(fis, 262144);
                byte[] buf = new byte[262144];
                int n;
                while ((n = bis.read(buf)) != -1) {
                    bos.write(buf, 0, n);
                    written += n;
                }
                bis.close();
            }
            bos.flush();
            bos.close();
            if (written != totalSize) {
                tmp.delete();
                throw new Exception("合并后文件大小不一致（" + written + " / " + totalSize + "）");
            }
            if (target.exists() && !target.delete()) throw new Exception("无法覆盖旧安装包文件");
            if (!tmp.renameTo(target)) throw new Exception("保存安装包失败");
            cleanPartFiles(target);
        } finally {
            stopReporter[0] = true;
        }
    }

    private void downloadRangeOnce(String url, long from, long endInclusive, File cf, long alreadyInFile,
                                   long[] doneBytes, int idx, long expLen) throws Exception {
        HttpURLConnection c = null;
        RandomAccessFileWrapper rf = null;
        try {
            if (cancelled) throw new CancelledException();
            c = openGet(url, from, endInclusive);
            int code = c.getResponseCode();
            activeConns.add(c);
            if (code != 206 && code != 200) {
                throw new Exception("HTTP " + code);
            }
            if (code == 200) {
                // Range not honored on this mirror: let outer handler fall back to single-stream download
                throw new Exception("range not honored by mirror");
            }
            InputStream in = new BufferedInputStream(c.getInputStream(), 65536);
            java.io.RandomAccessFile raf = new java.io.RandomAccessFile(cf, "rw");
            rf = new RandomAccessFileWrapper(raf);
            raf.seek(alreadyInFile);
            byte[] buf = new byte[262144]; // 256KB IO chunks (up to 1MB throughput granularity)
            long writtenInThisRun = 0L;
            int n;
            while ((n = in.read(buf)) != -1) {
                if (cancelled) throw new CancelledException();
                raf.write(buf, 0, n);
                writtenInThisRun += n;
                long totalNow = alreadyInFile + writtenInThisRun;
                if (totalNow > expLen) {
                    // Trim guard: stop reading beyond expected chunk length
                    break;
                }
                doneBytes[idx] = totalNow;
            }
            raf.close();
            rf = null;
            in.close();
            long finalLen = cf.length();
            doneBytes[idx] = Math.min(finalLen, expLen);
        } finally {
            if (rf != null) try { rf.raf.close(); } catch (Throwable ignored) {}
            activeConns.remove(c);
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private void downloadSingleStream(String baseUrl, long expected, File target, NotificationManager nm) throws Exception {
        File tmp = new File(target.getParentFile(), target.getName() + ".part");
        long existing = tmp.exists() ? tmp.length() : 0L;
        if (existing > 0 && expected > 0 && existing >= expected) {
            if (!tmp.renameTo(target)) { target.delete(); tmp.renameTo(target); }
            return;
        }
        HttpURLConnection c = null;
        try {
            long startOffset = existing;
            c = openGet(baseUrl, startOffset > 0 ? startOffset : -1L, -1L);
            activeConns.add(c);
            int code = c.getResponseCode();
            if (startOffset > 0 && code == 200) {
                // Server doesn't support resume -> overwrite from 0
                existing = 0;
                startOffset = 0;
            } else if (code != 200 && code != 206) {
                throw new Exception("HTTP " + code);
            }
            if (expected <= 0) {
                long cl = c.getContentLengthLong();
                if (cl > 0) expected = startOffset + cl;
            }
            lastTotal = expected;
            InputStream in = new BufferedInputStream(c.getInputStream(), 65536);
            java.io.RandomAccessFile raf = new java.io.RandomAccessFile(tmp, "rw");
            raf.seek(existing);
            byte[] buf = new byte[262144];
            long written = existing;
            long t0 = System.currentTimeMillis();
            long lastB = written;
            long lastT = t0;
            int n;
            phase = "正在下载…";
            while ((n = in.read(buf)) != -1) {
                if (cancelled) throw new CancelledException();
                raf.write(buf, 0, n);
                written += n;
                long now = System.currentTimeMillis();
                if (now - lastT >= 350L) {
                    long spd = (written - lastB) * 1000L / Math.max(1L, now - lastT);
                    lastB = written; lastT = now;
                    lastSpeed = spd;
                    lastDl = written;
                    lastPercent = expected > 0 ? (int) Math.min(99L, written * 100L / expected) : 0;
                    notifyProgressCallback(phase);
                    pushProgress(written, expected, lastPercent, spd, phase, nm);
                }
            }
            raf.close();
            in.close();
            if (expected > 0 && written != expected) {
                // keep .part for resume; throw retryable
                throw new Exception("文件未下载完整（" + written + " / " + expected + "），请重试");
            }
            if (target.exists() && !target.delete()) throw new Exception("无法覆盖旧文件");
            if (!tmp.renameTo(target)) throw new Exception("保存安装包失败");
        } finally {
            activeConns.remove(c);
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static final class RandomAccessFileWrapper {
        final java.io.RandomAccessFile raf;
        RandomAccessFileWrapper(java.io.RandomAccessFile r) { this.raf = r; }
    }

    private static HttpURLConnection openGet(String urlStr, long rangeFrom, long rangeEndIncl) throws Exception {
        URL u = new URL(urlStr);
        HttpURLConnection c = (HttpURLConnection) u.openConnection();
        c.setInstanceFollowRedirects(true);
        c.setConnectTimeout(12000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", "MelodyMusic-GitHub-Updater");
        if (rangeFrom >= 0L) {
            String h = rangeEndIncl >= rangeFrom ? ("bytes=" + rangeFrom + "-" + rangeEndIncl) : ("bytes=" + rangeFrom + "-");
            c.setRequestProperty("Range", h);
        }
        return c;
    }

    private static String httpGetSmall(String urlStr, int connTo, int readTo) {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(urlStr).openConnection();
            c.setConnectTimeout(connTo);
            c.setReadTimeout(readTo);
            c.setRequestProperty("User-Agent", "MelodyMusic-GitHub-Updater");
            int code = c.getResponseCode();
            if (code < 200 || code >= 300) return null;
            InputStream in = new BufferedInputStream(c.getInputStream());
            StringBuilder sb = new StringBuilder();
            byte[] b = new byte[4096]; int n; int total = 0;
            while ((n = in.read(b)) != -1 && total < 65536) {
                sb.append(new String(b, 0, n, "UTF-8"));
                total += n;
            }
            in.close();
            return sb.toString();
        } catch (Throwable t) {
            return null;
        } finally {
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static long sum(long[] a) { long s = 0; for (long v : a) s += v; return s; }

    private static void deleteQuietDir(File dir) {
        try {
            if (dir == null || !dir.exists()) return;
            File[] fs = dir.listFiles();
            if (fs != null) for (File f : fs) { try { f.delete(); } catch (Throwable ignored) {} }
            dir.delete();
        } catch (Throwable ignored) {}
    }

    private static void cleanPartFiles(File target) {
        try {
            File dir = new File(target.getParentFile(), target.getName() + ".chunks");
            deleteQuietDir(dir);
            File part = new File(target.getParentFile(), target.getName() + ".part");
            if (part.exists()) part.delete();
            File tmp = new File(target.getParentFile(), target.getName() + ".tmp");
            if (tmp.exists()) tmp.delete();
        } catch (Throwable ignored) {}
    }

    // ======================================================================
    // Verification
    // ======================================================================

    private boolean verifyFile(File f, boolean checkHash) {
        try {
            if (f == null || !f.exists() || f.length() <= 0) return false;
            if (info.apkSize > 0 && f.length() != info.apkSize) return false;
            // Check zip magic PK
            FileInputStream fis = new FileInputStream(f);
            int b0 = fis.read(), b1 = fis.read();
            fis.close();
            if (b0 != 0x50 || b1 != 0x4B) return false;
            String sha = normalizeSha(info.sha256);
            if (checkHash && sha != null && sha.length() > 0) {
                String actual = sha256Hex(f);
                if (!sha.equalsIgnoreCase(actual)) return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static String normalizeSha(String raw) {
        if (raw == null) return null;
        String s = raw.trim().toLowerCase(Locale.US);
        if (s.startsWith("sha256:")) s = s.substring(7).trim();
        if (s.startsWith("sha256=")) s = s.substring(7).trim();
        return s.length() == 64 ? s : null;
    }

    private static String sha256Hex(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        InputStream in = new BufferedInputStream(new FileInputStream(f), 65536);
        byte[] buf = new byte[65536]; int n;
        while ((n = in.read(buf)) != -1) md.update(buf, 0, n);
        in.close();
        byte[] d = md.digest();
        StringBuilder sb = new StringBuilder(64);
        for (byte b : d) sb.append(String.format(Locale.US, "%02x", b & 0xff));
        return sb.toString();
    }

    // ======================================================================
    // Install & FileProvider
    // ======================================================================

    public static boolean canInstall(Context ctx) {
        try {
            return Build.VERSION.SDK_INT < 26 || ctx.getPackageManager().canRequestPackageInstalls();
        } catch (Throwable t) { return false; }
    }

    public static void openInstallPermSettings(Context ctx) {
        try {
            Intent it = new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES",
                    Uri.parse("package:" + ctx.getPackageName()));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable ignored) {}
    }

    public static void installApk(Context ctx, File file) throws Exception {
        if (file == null || !file.exists()) throw new Exception("安装包文件不存在或已被清理");
        if (!canInstall(ctx)) {
            throw new Exception("NEED_INSTALL_PERM");
        }
        Uri uri = fileProviderUri(ctx, file);
        Intent it = new Intent(Intent.ACTION_VIEW);
        it.setDataAndType(uri, "application/vnd.android.package-archive");
        it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION);
        try {
            ctx.startActivity(it);
        } catch (ActivityNotFoundException e) {
            Intent it2 = new Intent("android.intent.action.INSTALL_PACKAGE");
            it2.setData(uri);
            it2.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            ctx.startActivity(it2);
        }
    }

    private static Uri fileProviderUri(Context ctx, File f) throws Exception {
        String auth = ctx.getPackageName() + ".aurafiles";
        Class<?> fp = Class.forName("androidx.core.content.FileProvider");
        try {
            Method m = fp.getMethod("d", Context.class, String.class, File.class);
            return (Uri) m.invoke(null, ctx, auth, f);
        } catch (Throwable t) {
            Method m2 = fp.getMethod("getUriForFile", Context.class, String.class, File.class);
            return (Uri) m2.invoke(null, ctx, auth, f);
        }
    }

    // ======================================================================
    // Notifications & callbacks
    // ======================================================================

    private NotificationManager ensureChannel() {
        try {
            NotificationManager nm = (NotificationManager) appCtx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null && Build.VERSION.SDK_INT >= 26) {
                NotificationChannel ch = new NotificationChannel(CH_NOTIF, "更新下载", NotificationManager.IMPORTANCE_LOW);
                ch.setShowBadge(false);
                nm.createNotificationChannel(ch);
            }
            return nm;
        } catch (Throwable t) { return null; }
    }

    private void pushProgress(long dl, long total, int pct, long spd, String phaseText, NotificationManager nm) {
        if (nm == null) return;
        try {
            String title = "MelodyMusic " + verLabel();
            String content = (total > 0 ? (pct + "% · " + mb(dl) + "/" + mb(total) + " MB") : mb(dl) + " MB")
                    + (spd > 0 ? (" · " + mb(spd) + " MB/s") : "");
            Notification.Builder b = Build.VERSION.SDK_INT >= 26
                    ? new Notification.Builder(appCtx, CH_NOTIF) : new Notification.Builder(appCtx);
            b.setSmallIcon(android.R.drawable.stat_sys_download)
                    .setContentTitle(title)
                    .setContentText(content)
                    .setOngoing(true)
                    .setOnlyAlertOnce(true);
            if (total > 0) b.setProgress(100, pct, false);
            else b.setProgress(0, 0, true);
            nm.notify(NOTIF_ID, b.build());
        } catch (Throwable ignored) {}
    }

    private void notifyDoneNotification(NotificationManager nm, final File file) {
        cancelNotif(nm);
        if (nm == null) return;
        try {
            Notification.Builder b = Build.VERSION.SDK_INT >= 26
                    ? new Notification.Builder(appCtx, CH_NOTIF) : new Notification.Builder(appCtx);
            Intent installIntent;
            Uri uri = fileProviderUri(appCtx, file);
            installIntent = new Intent(Intent.ACTION_VIEW);
            installIntent.setDataAndType(uri, "application/vnd.android.package-archive");
            installIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            PendingIntent pi = PendingIntent.getActivity(appCtx, 1, installIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            b.setSmallIcon(android.R.drawable.stat_sys_download_done)
                    .setContentTitle("MelodyMusic " + verLabel() + " 下载完成")
                    .setContentText("点击安装最新版本")
                    .setAutoCancel(true)
                    .setContentIntent(pi);
            nm.notify(NOTIF_ID, b.build());
        } catch (Throwable ignored) {}
    }

    private void cancelNotif(NotificationManager nm) {
        try { if (nm != null) nm.cancel(NOTIF_ID); } catch (Throwable ignored) {}
    }

    private static String mb(long bytes) {
        return String.format(Locale.US, "%.1f", bytes / 1048576.0);
    }

    private void notifyProgressCallback(final String phaseText) {
        final Listener l = listener;
        if (l == null) return;
        final long dl = lastDl, tot = lastTotal, spd = lastSpeed;
        final int pct = lastPercent;
        MAIN.post(new Runnable() {
            @Override public void run() {
                try { l.onProgress(dl, tot, pct, spd, phaseText); } catch (Throwable ignored) {}
            }
        });
    }

    private void postDone(final File f) {
        final Listener l = listener;
        if (l == null) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                try { l.onDone(f); } catch (Throwable ignored) {}
            }
        });
    }

    private void postFail(final String reason) {
        final Listener l = listener;
        if (l == null) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                try { l.onFailed(reason); } catch (Throwable ignored) {}
            }
        });
    }
}
