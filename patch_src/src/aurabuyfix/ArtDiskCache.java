package aurabuyfix;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;

import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.security.MessageDigest;

/**
 * V4.5 cover disk cache: raw cover bytes are stored under cacheDir/art2 and
 * reused across process restarts and LRU evictions, so cover scrolling does
 * not repeatedly download the same original image.
 */
public final class ArtDiskCache {
    private static final long MAX_TOTAL = 64L * 1024L * 1024L;
    private static final int MAX_ITEM = 4 * 1024 * 1024;
    private static int sWrites = 0;

    private ArtDiskCache() {
    }

    private static File dir() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            if (!(app instanceof Context)) return null;
            File d = new File(((Context) app).getCacheDir(), "art2");
            if (!d.exists()) d.mkdirs();
            return d;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String name(String url) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] b = md.digest(url.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 10; i++) {
                int v = b[i] & 0xff;
                if (v < 16) sb.append('0');
                sb.append(Integer.toHexString(v));
            }
            return sb.toString();
        } catch (Throwable t) {
            return null;
        }
    }

    private static byte[] readAll(File f) {
        RandomAccessFile raf = null;
        try {
            if (f == null || !f.isFile()) return null;
            long len = f.length();
            if (len <= 0 || len > MAX_ITEM) return null;
            raf = new RandomAccessFile(f, "r");
            byte[] data = new byte[(int) len];
            raf.readFully(data);
            return data;
        } catch (Throwable t) {
            return null;
        } finally {
            if (raf != null) {
                try { raf.close(); } catch (Throwable ignored) { }
            }
        }
    }

    public static Bitmap load(String url, int reqPx) {
        try {
            if (url == null || url.length() < 8) return null;
            File d = dir();
            String n = name(url);
            if (d == null || n == null) return null;
            File f = new File(d, n + ".img");
            byte[] data = readAll(f);
            if (data == null) return null;
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
            if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
                f.delete();
                return null;
            }
            int maxPx = reqPx <= 0 ? 512 : Math.min(1024, Math.max(256, reqPx * 2));
            int maxDim = Math.max(bounds.outWidth, bounds.outHeight);
            int sample = 1;
            while (sample < 8 && (maxDim / (sample * 2)) > maxPx) {
                sample *= 2;
            }
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeByteArray(data, 0, data.length, opts);
        } catch (Throwable t) {
            return null;
        }
    }

    public static void save(String url, byte[] data) {
        try {
            if (url == null || data == null || data.length == 0 || data.length > MAX_ITEM) return;
            File d = dir();
            String n = name(url);
            if (d == null || n == null) return;
            File f = new File(d, n + ".img");
            if (f.isFile() && f.length() == data.length && f.lastModified() > 0) return;
            File tmp = new File(d, n + ".tmp");
            FileOutputStream out = new FileOutputStream(tmp);
            try {
                out.write(data);
                out.flush();
            } finally {
                out.close();
            }
            if (!tmp.renameTo(f)) {
                tmp.delete();
                return;
            }
            sWrites++;
            if ((sWrites & 31) == 0) trim(d);
        } catch (Throwable t) {
            // best effort cache only
        }
    }

    private static void trim(File d) {
        try {
            File[] fs = d.listFiles();
            if (fs == null) return;
            long total = 0;
            for (File f : fs) {
                if (f.isFile() && f.getName().endsWith(".img")) total += f.length();
            }
            if (total <= MAX_TOTAL) return;
            java.util.Arrays.sort(fs, new java.util.Comparator<File>() {
                public int compare(File a, File b) {
                    long x = a.lastModified();
                    long y = b.lastModified();
                    return x < y ? -1 : (x > y ? 1 : 0);
                }
            });
            for (File f : fs) {
                if (total <= MAX_TOTAL) break;
                if (f.isFile() && f.getName().endsWith(".img")) {
                    long len = f.length();
                    if (f.delete()) total -= len;
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
