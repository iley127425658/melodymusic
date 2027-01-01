package aurabuyfix;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Shared cover bitmap memory cache and async loader. */
public final class CoverOverlay {
    public interface BitmapCallback {
        void onBitmap(Bitmap b);
    }

    private static final LruCache<String, Bitmap> realLru = new LruCache<String, Bitmap>(24 * 1024 * 1024) {
        @Override protected int sizeOf(String key, Bitmap value) {
            return value == null ? 0 : value.getByteCount();
        }
    };
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<String, List<BitmapCallback>> sPendingLoads = new HashMap<String, List<BitmapCallback>>();
    private static volatile ThreadPoolExecutor sPool = null;

    private CoverOverlay() {}

    private static ThreadPoolExecutor pool() {
        if (sPool == null) {
            synchronized (CoverOverlay.class) {
                if (sPool == null) {
                    ThreadPoolExecutor p = new ThreadPoolExecutor(2, 3, 30L, TimeUnit.SECONDS, new LinkedBlockingQueue<Runnable>());
                    sPool = p;
                }
            }
        }
        return sPool;
    }

    public static Bitmap peekReal(String key) {
        if (key == null || key.length() == 0) return null;
        try { return realLru.get("r|" + key); } catch (Throwable t) { return null; }
    }

    public static void putRealShared(String key, Bitmap bm) {
        if (key == null || key.length() == 0 || bm == null) return;
        try {
            if (!bm.isRecycled() && realLru.get("r|" + key) == null) {
                realLru.put("r|" + key, bm);
            }
        } catch (Throwable ignored) {}
    }

    public static void fetchBitmapAsync(final String url, final int reqPx, final BitmapCallback cb) {
        if (url == null || url.length() == 0) {
            if (cb != null) MAIN.post(new Runnable() {
                @Override public void run() { cb.onBitmap(null); }
            });
            return;
        }
        final String ck = "r|" + url;
        Bitmap hit = realLru.get(ck);
        if (hit != null) {
            if (cb != null) MAIN.post(new Runnable() {
                @Override public void run() { cb.onBitmap(hit); }
            });
            return;
        }
        boolean start;
        synchronized (sPendingLoads) {
            List<BitmapCallback> list = sPendingLoads.get(ck);
            if (list == null) {
                list = new ArrayList<BitmapCallback>();
                sPendingLoads.put(ck, list);
                start = true;
            } else start = false;
            if (cb != null) list.add(cb);
        }
        if (!start) return;
        pool().execute(new Runnable() {
            @Override public void run() {
                final Bitmap result = loadBitmap(url, reqPx);
                if (result != null) {
                    try { if (!result.isRecycled() && realLru.get(ck) == null) realLru.put(ck, result); } catch (Throwable ignored) {}
                }
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        List<BitmapCallback> callbacks;
                        synchronized (sPendingLoads) {
                            List<BitmapCallback> l = sPendingLoads.remove(ck);
                            callbacks = l == null ? new ArrayList<BitmapCallback>() : new ArrayList<BitmapCallback>(l);
                        }
                        for (BitmapCallback b : callbacks) {
                            if (b != null) {
                                try { b.onBitmap(result); } catch (Throwable ignored) {}
                            }
                        }
                    }
                });
            }
        });
    }

    private static Bitmap loadBitmap(String urlStr, int reqPx) {
        // V4.5: reuse persisted original cover bytes before hitting the network again.
        Bitmap diskHit = ArtDiskCache.load(urlStr, reqPx);
        if (diskHit != null) return diskHit;
        HttpURLConnection conn = null;
        InputStream in = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(7000);
            conn.setInstanceFollowRedirects(true);
            if (conn.getResponseCode() != 200) return null;
            in = conn.getInputStream();
            ByteArrayOutputStream bos = new ByteArrayOutputStream(65536);
            byte[] buf = new byte[16384];
            int r;
            int total = 0;
            while ((r = in.read(buf)) != -1) {
                bos.write(buf, 0, r);
                total += r;
                if (total > 8 * 1024 * 1024) return null;
            }
            byte[] data = bos.toByteArray();
            ArtDiskCache.save(urlStr, data);
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
            BitmapFactory.Options opt = new BitmapFactory.Options();
            int target = Math.max(256, Math.min(reqPx <= 0 ? 512 : reqPx * 2, 1024));
            int maxDim = Math.max(bounds.outWidth, bounds.outHeight);
            int sample = 1;
            while (maxDim / (sample * 2) > target && sample < 8) sample *= 2;
            opt.inSampleSize = sample;
            opt.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeByteArray(data, 0, data.length, opt);
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) { try { in.close(); } catch (Throwable ignored) {} }
            if (conn != null) conn.disconnect();
        }
    }
}
