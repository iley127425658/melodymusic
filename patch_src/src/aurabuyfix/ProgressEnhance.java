package aurabuyfix;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.media.AudioTrack;
import android.os.SystemClock;
import android.util.Log;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.ByteBuffer;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class ProgressEnhance {
    private static final String TAG = "ProgressEnh";
    private static final String SP_NAME = "aura_qq_progress";
    private static final int N = 240;
    private static final int MAGIC = 0x41573336;

    private static volatile boolean sWaveOn = false;
    private static volatile boolean sChapterOn = false;
    private static long sPrefReadMs = 0L;

    // Track / PCM state
    private static volatile String sTrackKey = "";
    private static volatile long sDurMs = 0L;
    private static volatile long sPosMs = 0L;
    private static volatile float sProg = 0f;

    private static volatile byte[] sWave = new byte[N];
    private static volatile float[] sChapterFracs = new float[0];
    private static volatile float[] sClimaxFracs = new float[0];
    private static volatile String sLoadedKey = null;

    private static final Object PCM_LOCK = new Object();
    private static final float[] sSecSum = new float[3600];
    private static final int[] sSecCnt = new int[3600];
    private static double sPcmClockSec = -1.0;
    private static String sLastPcmKey = "";
    private static volatile boolean sDirty = false;
    private static long sLastSaveMs = 0L;
    private static long sLastAnalyzeMs = 0L;

    private static ExecutorService sIoPool;

    private static Class<?> clsAt, clsPlayback;
    private static Method mCurrent, mDurGetter, mPosGetter;
    private static Field fSinkTrack, fSinkFmt, fFmtEnc;
    private static Field fMid, fKey, fId, fDur, fPos;
    private static Class<?> lastTrackCls = null;
    private static boolean sInit = false;
    private static long sLastTrackQueryMs = 0L;

    private static Method mH21F;
    private static final Map<String, Object> sStates = new HashMap<String, Object>();

    private ProgressEnhance() {
    }

    private static synchronized void init() {
        if (sInit) return;
        try {
            readPrefsNow();
        } catch (Throwable ignored) {
        }
        try {
            clsAt = Class.forName("android.media.AudioTrack");
            clsPlayback = Class.forName("aurabuyfix.PlaybackProbe");
            mCurrent = clsPlayback.getMethod("current");
        } catch (Throwable t) {
            Log.w(TAG, "init err: " + t);
        }
        try {
            mH21F = Class.forName("h21").getMethod("f", String.class, String.class, boolean.class, boolean.class, CRef.cls("nc2"), CRef.cls("yd2"), int.class, int.class);
        } catch (Throwable t) {
            Log.w(TAG, "h21.f lookup: " + t);
        }
        sIoPool = Executors.newSingleThreadExecutor();
        sInit = true;
    }

    private static android.content.Context ctx() {
        try {
            Method m = Class.forName("aurabuyfix.HubEnv").getMethod("appContext");
            return (android.content.Context) m.invoke(null);
        } catch (Throwable ignored) {
        }
        try {
            Method m = Class.forName("aurabuyfix.Bridge").getMethod("getAppContext");
            return (android.content.Context) m.invoke(null);
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static void readPrefsNow() {
        try {
            android.content.Context c = ctx();
            if (c != null) {
                android.content.SharedPreferences sp = c.getSharedPreferences(SP_NAME, 0);
                sWaveOn = sp.getBoolean("wave_enabled", false);
                sChapterOn = sp.getBoolean("chapter_enabled", false);
                sPrefReadMs = SystemClock.uptimeMillis();
            }
        } catch (Throwable ignored) {
        }
    }

    public static boolean waveEnabled() {
        if (!sInit) init();
        if (SystemClock.uptimeMillis() - sPrefReadMs > 1500L) readPrefsNow();
        return sWaveOn;
    }

    public static boolean chapterEnabled() {
        if (!sInit) init();
        if (SystemClock.uptimeMillis() - sPrefReadMs > 1500L) readPrefsNow();
        return sChapterOn;
    }

    public static void setWaveEnabled(boolean on) {
        if (!sInit) init();
        sWaveOn = on;
        sPrefReadMs = SystemClock.uptimeMillis();
        try {
            android.content.SharedPreferences sp = ctx().getSharedPreferences(SP_NAME, 0);
            sp.edit().putBoolean("wave_enabled", on).apply();
        } catch (Throwable ignored) {
        }
        sDirty = true;
        requestPersistAsync();
        AuraProgress.scheduleFrames();
    }

    public static void setChapterEnabled(boolean on) {
        if (!sInit) init();
        sChapterOn = on;
        sPrefReadMs = SystemClock.uptimeMillis();
        try {
            android.content.SharedPreferences sp = ctx().getSharedPreferences(SP_NAME, 0);
            sp.edit().putBoolean("chapter_enabled", on).apply();
        } catch (Throwable ignored) {
        }
        sDirty = true;
        requestPersistAsync();
        AuraProgress.scheduleFrames();
    }

    private static Object stState(String key, boolean initVal) {
        Object st;
        synchronized (sStates) {
            st = sStates.get(key);
            if (st == null) {
                try {
                    st = CRef.mutableState(Boolean.valueOf(initVal));
                    sStates.put(key, st);
                } catch (Throwable t) {
                    return null;
                }
            }
        }
        return st;
    }

    public static void renderWaveChapterRows(Object composer) {
        if (!sInit) init();
        if (mH21F == null || composer == null) return;
        try {
            final Object stW = stState("wave_enabled", waveEnabled());
            final Object stC = stState("chapter_enabled", chapterEnabled());
            boolean wVal = stW != null ? Boolean.TRUE.equals(CRef.stGet(stW)) : waveEnabled();
            boolean cVal = stC != null ? Boolean.TRUE.equals(CRef.stGet(stC)) : chapterEnabled();
            Object cbW = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object o) {
                    boolean v = (o instanceof Boolean) ? ((Boolean) o).booleanValue() : !waveEnabled();
                    setWaveEnabled(v);
                    if (stW != null) CRef.stSet(stW, Boolean.valueOf(v));
                    return CRef.unit();
                }
            });
            mH21F.invoke(null, "波形预览", "整曲缩略波形底图与当前位置实时律动", Boolean.valueOf(wVal), Boolean.FALSE, cbW, composer, Integer.valueOf(0), Integer.valueOf(8));
            Object cbC = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object o) {
                    boolean v = (o instanceof Boolean) ? ((Boolean) o).booleanValue() : !chapterEnabled();
                    setChapterEnabled(v);
                    if (stC != null) CRef.stSet(stC, Boolean.valueOf(v));
                    return CRef.unit();
                }
            });
            mH21F.invoke(null, "章节标记", "纯音频能量分析自动分段与高潮标记", Boolean.valueOf(cVal), Boolean.FALSE, cbC, composer, Integer.valueOf(0), Integer.valueOf(8));
        } catch (Throwable t) {
            Log.w(TAG, "renderWaveChapterRows err: " + t);
        }
    }

    // ---- PCM Hook (called from ht.smali alongside AudioViz.onPcm / AuraViz.onPcm) ----
    public static void onPcm(Object sink, Object bufObj) {
        try {
            if (!sWaveOn && !sChapterOn) return;
            if (!(bufObj instanceof ByteBuffer) || sink == null) return;
            ByteBuffer bb = (ByteBuffer) bufObj;
            if (!sInit) init();

            long now = SystemClock.uptimeMillis();
            if (sSampleRate == 0 || now - sAtInfoMs > 800L) {
                updateAudioTrackInfo(sink);
            }
            if (sPlayState != AudioTrack.PLAYSTATE_PLAYING || sSampleRate <= 0 || sBps <= 0) return;

            int pos0 = bb.position();
            int limit = bb.limit();
            int frameBytes = sBps * Math.max(1, sChannels);
            if (limit - pos0 < frameBytes * 2) return;
            int totalFrames = (limit - pos0) / frameBytes;
            if (totalFrames <= 0) return;

            // Sample up to 64 frames evenly across buffer using absolute index (never changes position)
            int samples = Math.min(64, totalFrames);
            double sumSq = 0.0;
            int used = 0;
            int ch = Math.min(sChannels, 2);
            for (int i = 0; i < samples; i++) {
                int frameIdx = (int) (((long) i * (totalFrames - 1)) / Math.max(1, samples - 1));
                int off = pos0 + frameIdx * frameBytes;
                if (off + (long) frameBytes > limit) continue;
                double acc = 0.0;
                for (int c = 0; c < ch; c++) {
                    acc += sampleAt(bb, off + c * sBps, sEnc);
                }
                double v = acc / ch;
                sumSq += v * v;
                used++;
            }
            if (used == 0) return;
            double rms = Math.sqrt(sumSq / used);
            int e = (int) Math.min(255L, Math.round(Math.pow(Math.min(1.0, rms * 2.8), 0.62) * 255.0));

            // Write waveform segment peak (position driven by UI cached progress)
            String curKey = sTrackKey;
            if (sWaveOn) {
                float p = sProg;
                int seg = (int) (p * N);
                if (seg < 0) seg = 0;
                if (seg >= N) seg = N - 1;
                byte[] w = sWave;
                if (w != null && w.length == N) {
                    int old = w[seg] & 0xFF;
                    if (e > old) w[seg] = (byte) e;
                }
            }

            // 1-second window energy accumulation for chapters
            if (sChapterOn) {
                float chunkSec = totalFrames / (float) sSampleRate;
                synchronized (PCM_LOCK) {
                    double posSec = sPosMs / 1000.0;
                    if (sPcmClockSec < 0.0 || Math.abs(sPcmClockSec - posSec) > 1.5 || !curKey.equals(sLastPcmKey)) {
                        sPcmClockSec = posSec;
                        Arrays.fill(sSecSum, 0f);
                        Arrays.fill(sSecCnt, 0);
                        sLastPcmKey = curKey;
                    }
                    int bIdx = (int) sPcmClockSec;
                    if (bIdx >= 0 && bIdx < 3600) {
                        // Distribute across fractional-second span if chunk crosses boundary (small chunks mostly single bucket)
                        int endIdx = Math.min(3599, (int) (sPcmClockSec + chunkSec));
                        if (endIdx == bIdx) {
                            sSecSum[bIdx] += e;
                            sSecCnt[bIdx]++;
                        } else {
                            sSecSum[bIdx] += e * 0.5;
                            sSecCnt[bIdx]++;
                            sSecSum[endIdx] += e * 0.5;
                            sSecCnt[endIdx]++;
                        }
                    }
                    sPcmClockSec += chunkSec;
                }
            }
            sDirty = true;
        } catch (Throwable t) {
            // Never throw from audio pipeline
        }
    }

    private static int sSampleRate = 44100;
    private static int sChannels = 2;
    private static int sBps = 2;
    private static int sEnc = 2;
    private static int sPlayState = AudioTrack.PLAYSTATE_STOPPED;
    private static long sAtInfoMs = 0L;
    private static AudioTrack sCachedAt = null;

    private static void updateAudioTrackInfo(Object sink) {
        sAtInfoMs = SystemClock.uptimeMillis();
        try {
            if (fSinkTrack == null || fSinkTrack.getDeclaringClass() != sink.getClass()) {
                fSinkTrack = sink.getClass().getField("a");
            }
            Object atObj = fSinkTrack.get(sink);
            if (atObj instanceof AudioTrack) {
                AudioTrack at = (AudioTrack) atObj;
                sCachedAt = at;
                sPlayState = at.getPlayState();
                sSampleRate = at.getSampleRate();
                sChannels = Math.max(1, at.getChannelCount());
            } else {
                sPlayState = AudioTrack.PLAYSTATE_STOPPED;
            }
        } catch (Throwable t) {
            sPlayState = AudioTrack.PLAYSTATE_STOPPED;
        }
        try {
            if (fSinkFmt == null || fSinkFmt.getDeclaringClass() != sink.getClass()) {
                fSinkFmt = sink.getClass().getField("b");
            }
            Object fmt = fSinkFmt.get(sink);
            if (fmt != null) {
                if (fFmtEnc == null || fFmtEnc.getDeclaringClass() != fmt.getClass()) {
                    fFmtEnc = fmt.getClass().getField("a");
                }
                sEnc = fFmtEnc.getInt(fmt);
            }
        } catch (Throwable ignored) {
        }
        switch (sEnc) {
            case 3:
                sBps = 1;
                break;
            case 4:
            case 22:
                sBps = 4;
                break;
            default:
                sBps = 2;
                break;
        }
    }

    private static double sampleAt(ByteBuffer bb, int off, int enc) {
        switch (enc) {
            case 3:
                return ((bb.get(off) & 0xFF) - 128) / 128.0;
            case 4:
                return bb.getFloat(off);
            case 22:
                return bb.getInt(off) / 2147483648.0;
            default:
                return bb.getShort(off) / 32768.0;
        }
    }

    // ---- Track info polling (UI draw thread only, throttled, reflection-only) ----
    private static void ensureTrackFields(Class<?> c) {
        if (lastTrackCls == c) return;
        lastTrackCls = c;
        fMid = safeField(c, "mid");
        fKey = safeField(c, "key");
        fId = safeField(c, "id");
        fDur = safeField(c, "durationMs");
        fPos = safeField(c, "positionMs");
        mDurGetter = safeMethod(c, "durationMs");
        mPosGetter = safeMethod(c, "positionMs");
    }

    private static Field safeField(Class<?> c, String name) {
        try {
            Field f = c.getField(name);
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Method safeMethod(Class<?> c, String name) {
        try {
            Method m = c.getMethod(name);
            m.setAccessible(true);
            return m;
        } catch (Throwable t) {
            return null;
        }
    }

    private static long readLongField(Field f, Method m, Object o) {
        try {
            if (f != null) return f.getLong(o);
            if (m != null) return ((Number) m.invoke(o)).longValue();
        } catch (Throwable ignored) {
        }
        return 0L;
    }

    private static void tickTrack(float prog) {
        sProg = prog;
        if (!sInit) init();
        long now = SystemClock.uptimeMillis();
        if (now - sLastTrackQueryMs < 250L) return;
        sLastTrackQueryMs = now;
        try {
            if (mCurrent == null) return;
            Object tr = mCurrent.invoke(null);
            if (tr == null) return;
            ensureTrackFields(tr.getClass());
            String mid = fMid != null ? String.valueOf(fMid.get(tr)) : "";
            if (mid == null || "null".equals(mid) || mid.length() == 0) {
                mid = fKey != null ? String.valueOf(fKey.get(tr)) : "";
            }
            if (mid == null || "null".equals(mid) || mid.length() == 0) {
                mid = fId != null ? String.valueOf(fId.get(tr)) : "empty";
            }
            long dur = readLongField(fDur, mDurGetter, tr);
            long pos = readLongField(fPos, mPosGetter, tr);
            sDurMs = dur > 0 ? dur : 0L;
            sPosMs = pos > 0 ? pos : (long) (prog * sDurMs);

            if (!mid.equals(sTrackKey) || sLoadedKey == null) {
                sTrackKey = mid;
                sLoadedKey = mid;
                sWave = new byte[N];
                sChapterFracs = new float[0];
                sClimaxFracs = new float[0];
                synchronized (PCM_LOCK) {
                    sPcmClockSec = -1.0;
                    Arrays.fill(sSecSum, 0f);
                    Arrays.fill(sSecCnt, 0);
                }
                loadAsync(mid, sDurMs);
            }
            if (sDirty && now - sLastSaveMs > 5000L) {
                sLastSaveMs = now;
                requestPersistAsync();
            } else if (chapterEnabled() && now - sLastAnalyzeMs > 7000L) {
                sLastAnalyzeMs = now;
                requestPersistAsync();
            }
        } catch (Throwable t) {
            Log.w(TAG, "tickTrack: " + t);
        }
    }

    private static boolean sPersistQueued = false;

    private static void requestPersistAsync() {
        synchronized (PCM_LOCK) {
            if (sPersistQueued || sIoPool == null) return;
            sPersistQueued = true;
        }
        sIoPool.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(350L);
                } catch (InterruptedException ignored) {
                }
                try {
                    String key = sTrackKey;
                    long dur = sDurMs;
                    if (key == null || key.length() == 0 || dur <= 0L) return;
                    byte[] waveCopy = sWave.clone();
                    float[] ch = analyzeChapters(dur);
                    float[] cl = analyzeClimax(dur);
                    // Do not overwrite loaded richer data with empty analysis when PCM still accumulating:
                    // Merge with existing chapters/climax if current analysis empty and not enough seconds recorded.
                    if (ch.length == 0 && sChapterFracs.length > 0) ch = sChapterFracs;
                    if (cl.length == 0 && sClimaxFracs.length > 0) cl = sClimaxFracs;
                    if (key.equals(sTrackKey)) {
                        if (ch.length > 0) sChapterFracs = ch;
                        if (cl.length > 0) sClimaxFracs = cl;
                    }
                    if (waveEnabled() || chapterEnabled()) {
                        saveBin(key, dur, waveCopy, ch, cl);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "persist async: " + t);
                } finally {
                    synchronized (PCM_LOCK) {
                        sPersistQueued = false;
                    }
                }
            }
        });
    }

    private static File cacheFile(String key) {
        android.content.Context c = ctx();
        if (c == null) return null;
        File dir = new File(c.getFilesDir(), "aura_waveform");
        if (!dir.exists()) dir.mkdirs();
        return new File(dir, md5Hex(key) + ".bin");
    }

    private static String md5Hex(String s) {
        try {
            byte[] md = MessageDigest.getInstance("MD5").digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : md) sb.append(String.format("%02x", b & 0xFF));
            return sb.toString();
        } catch (Throwable t) {
            return Integer.toHexString(s.hashCode());
        }
    }

    private static void saveBin(String key, long dur, byte[] wave, float[] ch, float[] cl) {
        try {
            File f = cacheFile(key);
            if (f == null) return;
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            DataOutputStream dos = new DataOutputStream(bos);
            dos.writeInt(MAGIC);
            dos.writeByte(1);
            dos.writeLong(dur);
            dos.write(wave, 0, N);
            dos.writeInt(ch.length);
            for (float cf : ch) dos.writeInt(Math.round(cf * dur));
            dos.writeInt(cl.length);
            for (float cf : cl) dos.writeInt(Math.round(cf * dur));
            dos.flush();
            File tmp = new File(f.getPath() + ".tmp");
            FileOutputStream fos = new FileOutputStream(tmp);
            fos.write(bos.toByteArray());
            fos.close();
            if (f.exists()) f.delete();
            tmp.renameTo(f);
        } catch (Throwable t) {
            Log.w(TAG, "saveBin: " + t);
        }
    }

    private static void loadAsync(final String key, final long dur) {
        if (sIoPool == null) return;
        sIoPool.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    File f = cacheFile(key);
                    if (f == null || !f.exists()) return;
                    byte[] data = new byte[(int) Math.min(f.length(), 65536)];
                    FileInputStream fis = new FileInputStream(f);
                    int n = 0;
                    while (n < data.length) {
                        int r = fis.read(data, n, data.length - n);
                        if (r < 0) break;
                        n += r;
                    }
                    fis.close();
                    if (n < 8) return;
                    DataInputStream dis = new DataInputStream(new ByteArrayInputStream(data, 0, n));
                    if (dis.readInt() != MAGIC) return;
                    byte ver = dis.readByte();
                    if (ver != 1) return;
                    long savedDur = dis.readLong();
                    if (dur > 0 && Math.abs(savedDur - dur) > Math.max(4000L, dur * 0.04)) return;
                    byte[] w = new byte[N];
                    dis.readFully(w);
                    int nch = Math.max(0, Math.min(200, dis.readInt()));
                    float[] ch = new float[nch];
                    for (int i = 0; i < nch; i++) ch[i] = dis.readInt() / (float) savedDur;
                    int ncl = Math.max(0, Math.min(16, dis.readInt()));
                    float[] cl = new float[ncl];
                    for (int i = 0; i < ncl; i++) cl[i] = dis.readInt() / (float) savedDur;

                    if (key.equals(sTrackKey)) {
                        // Merge peak with any live samples already captured
                        byte[] live = sWave;
                        for (int i = 0; i < N; i++) {
                            int lv = live[i] & 0xFF;
                            int sv = w[i] & 0xFF;
                            w[i] = (byte) (lv > sv ? lv : sv);
                        }
                        sWave = w;
                        if (ch.length > 0) sChapterFracs = ch;
                        if (cl.length > 0) sClimaxFracs = cl;
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "loadBin: " + t);
                }
            }
        });
    }

    // Chapter analysis from 1s RMS energy: step segmentation, min interval >= 15s
    private static float[] analyzeChapters(long durMs) {
        int maxSec = (int) Math.min(3590, durMs / 1000L);
        if (maxSec < 30) return sChapterFracs;
        float[] e = new float[maxSec];
        int lastNonZero = 0;
        synchronized (PCM_LOCK) {
            for (int i = 0; i < maxSec; i++) {
                if (sSecCnt[i] > 0) e[i] = sSecSum[i] / sSecCnt[i];
                if (sSecCnt[i] > 0) lastNonZero = i;
            }
        }
        // Smooth 5s window
        float[] sm = new float[maxSec];
        for (int i = 0; i < maxSec; i++) {
            float sum = 0f;
            int cnt = 0;
            for (int j = Math.max(0, i - 2); j <= Math.min(lastNonZero, i + 2); j++) {
                if (sSecCnt[j] > 0) {
                    sum += e[j];
                    cnt++;
                }
            }
            sm[i] = cnt > 0 ? sum / cnt : 0f;
        }
        if (lastNonZero < 25) return sChapterFracs;
        List<Float> secs = new ArrayList<Float>();
        secs.add(Float.valueOf(0f));
        float lastCut = 0f;
        for (int t = 12; t < lastNonZero - 8; t++) {
            float before = avg(sm, t - 6, t);
            float after = avg(sm, t, t + 6);
            if (before < 5f) continue;
            float change = Math.abs(after - before) / before;
            if (change >= 0.20f && (t - lastCut) >= 15f) {
                secs.add(Float.valueOf(t));
                lastCut = t;
            }
        }
        if (secs.size() <= 1) {
            // Fallback: fixed ~15s energy-balanced coarse segments when track is too uniform for strong steps
            int step = Math.max(15, Math.min(45, maxSec / 4));
            for (int t = step; t < maxSec - 8; t += step) secs.add(Float.valueOf((float) t));
        }
        Collections.sort(secs);
        float[] out = new float[secs.size()];
        for (int i = 0; i < secs.size(); i++) {
            out[i] = clamp01f((secs.get(i) * 1000f) / durMs);
        }
        return out;
    }

    private static float[] analyzeClimax(long durMs) {
        int maxSec = (int) Math.min(3590, durMs / 1000L);
        if (maxSec < 45) return sClimaxFracs;
        float[] win8 = new float[maxSec];
        float total = 0f;
        int cnt = 0;
        synchronized (PCM_LOCK) {
            for (int i = 30; i + 8 < maxSec; i++) {
                float s = 0f;
                int c = 0;
                for (int j = i; j < i + 8; j++) {
                    if (sSecCnt[j] > 0) {
                        s += sSecSum[j] / sSecCnt[j];
                        c++;
                    }
                }
                if (c >= 5) {
                    win8[i] = s / c;
                    total += win8[i];
                    cnt++;
                }
            }
        }
        if (cnt < 10) return sClimaxFracs;
        float mean = total / cnt;
        List<float[]> peaks = new ArrayList<float[]>();
        for (int i = 31; i + 8 < maxSec - 1; i++) {
            float v = win8[i];
            if (v > 0f && v > win8[i - 1] && v >= win8[i + 1] && v >= mean * 1.05f) {
                peaks.add(new float[]{i, v});
            }
        }
        Collections.sort(peaks, new java.util.Comparator<float[]>() {
            @Override
            public int compare(float[] a, float[] b) {
                return Float.compare(b[1], a[1]);
            }
        });
        List<Float> chosen = new ArrayList<Float>();
        for (float[] p : peaks) {
            boolean far = true;
            for (float c : chosen) {
                if (Math.abs(c - p[0]) < 24f) {
                    far = false;
                    break;
                }
            }
            if (far) chosen.add(Float.valueOf(p[0]));
            if (chosen.size() >= 2) break;
        }
        if (chosen.isEmpty()) {
            // Pick strongest window after 30s even if not above mean*1.05
            int best = 30;
            for (int i = 30; i + 8 < maxSec; i++) if (win8[i] > win8[best]) best = i;
            if (win8[best] > 0f) chosen.add(Float.valueOf(best + 4));
        }
        Collections.sort(chosen);
        float[] out = new float[chosen.size()];
        for (int i = 0; i < chosen.size(); i++) out[i] = clamp01f((chosen.get(i) + 4f) * 1000f / durMs);
        return out;
    }

    private static float avg(float[] arr, int a, int b) {
        int i0 = Math.max(0, a), i1 = Math.min(arr.length, b);
        if (i1 <= i0) return 0f;
        float s = 0f;
        for (int i = i0; i < i1; i++) s += arr[i];
        return s / (i1 - i0);
    }

    private static float clamp01f(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    private static int withAlpha(int color, int alpha) {
        return Color.argb(Math.max(0, Math.min(255, alpha)), Color.red(color), Color.green(color), Color.blue(color));
    }

    private static int lerpColor(int c1, int c2, float t) {
        t = clamp01f(t);
        int r = (int) (Color.red(c1) + (Color.red(c2) - Color.red(c1)) * t + 0.5f);
        int g = (int) (Color.green(c1) + (Color.green(c2) - Color.green(c1)) * t + 0.5f);
        int b = (int) (Color.blue(c1) + (Color.blue(c2) - Color.blue(c1)) * t + 0.5f);
        return Color.argb(255, Math.min(255, r), Math.min(255, g), Math.min(255, b));
    }

    private static int energyAt(byte[] w, int idx) {
        int v = w[idx] & 0xFF;
        if (v > 0) return v;
        // Fill small gaps from nearest non-zero neighbors (avoid gaps from seeks)
        int prev = -1, next = -1;
        for (int k = 1; k <= 5 && prev < 0; k++) {
            if (idx - k >= 0 && (w[idx - k] & 0xFF) > 0) prev = w[idx - k] & 0xFF;
        }
        for (int k = 1; k <= 5 && next < 0; k++) {
            if (idx + k < N && (w[idx + k] & 0xFF) > 0) next = w[idx + k] & 0xFF;
        }
        if (prev > 0 && next > 0) return (prev + next) / 2;
        if (prev > 0) return prev * 3 / 4;
        if (next > 0) return next * 3 / 4;
        return 0;
    }

    public static void drawWaveform(Canvas canvas, float left, float right, float cy, float maxH, float prog, float buf, boolean hasBuf, int colA, int colB, float levelSmooth, float sd) {
        tickTrack(prog);
        if (!sWaveOn || canvas == null) return;
        byte[] w = sWave;
        if (w == null || w.length != N) return;
        float density = android.content.res.Resources.getSystem().getDisplayMetrics().density;
        if (density <= 0f) density = 2.75f;
        float trackW = right - left;
        if (trackW <= 0f) return;
        int bars = Math.min(N, Math.max(24, Math.round(trackW / (3.0f * density))));
        float pitch = trackW / bars;
        float barW = Math.min(2.0f * density, pitch * 0.66f);
        if (barW < 1.2f) barW = 1.2f;
        float radius = Math.min(1.0f * density, Math.min(barW * 0.5f, Math.min(1.0f * density, pitch * 0.3f)));
        float px = left + trackW * prog;
        float winPx = 32.0f * density;
        float minBarH = 2.4f * density;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        RectF r = new RectF();

        for (int i = 0; i < bars; i++) {
            int idx = (int) (((long) i * N) / bars);
            if (idx >= N) idx = N - 1;
            float frac = (i + 0.5f) / bars;
            float bx = left + (i + 0.5f) * pitch;
            int energy = energyAt(w, idx);
            float h;
            if (energy <= 0) {
                // Unreached/unrecorded placeholder low-alpha bar (drawn like unplayed alpha 40)
                h = minBarH;
            } else {
                h = minBarH + (maxH - minBarH) * (energy / 255f);
            }
            // Realtime +-32dp highlight boost decaying linearly to 0 at edges
            float dist = Math.abs(bx - px);
            if (dist < winPx) {
                float falloff = 1f - dist / winPx;
                h *= (1f + 0.45f * Math.max(0f, Math.min(1f, levelSmooth)) * falloff);
            }
            h = Math.min(h, maxH);
            h *= (1f + 0.08f * sd);

            int color;
            if (energy <= 0 || frac > prog) {
                if (hasBuf && frac <= buf && energy > 0) {
                    color = withAlpha(lerpColor(colA, Color.WHITE, 0.3f), 70);
                } else if (hasBuf && frac <= buf && frac > prog) {
                    color = withAlpha(colA, 70);
                } else {
                    color = withAlpha(colA, 40);
                }
            } else {
                color = withAlpha(lerpColor(colA, colB, prog > 0.001f ? frac / prog : 0f), 195);
            }
            p.setColor(color);
            r.set(bx - barW * 0.5f, cy - h * 0.5f, bx + barW * 0.5f, cy + h * 0.5f);
            canvas.drawRoundRect(r, radius, radius, p);
        }
    }

    public static void drawChapters(Canvas canvas, float left, float right, float cy, float trackH, float prog, int colA, int colB) {
        tickTrack(prog);
        if (!sChapterOn || canvas == null) return;
        float density = android.content.res.Resources.getSystem().getDisplayMetrics().density;
        if (density <= 0f) density = 2.75f;
        float trackW = right - left;
        float[] ch = sChapterFracs;
        float[] cl = sClimaxFracs;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        RectF r = new RectF();

        // Current segment highlight bar along bottom of track (2dp high, alpha 90)
        if (ch != null && ch.length > 0) {
            int activeIdx = -1;
            for (int i = 0; i < ch.length; i++) {
                if (prog + 1e-4f >= ch[i]) activeIdx = i;
            }
            if (activeIdx >= 0) {
                float startF = ch[activeIdx];
                float endF = (activeIdx + 1 < ch.length) ? ch[activeIdx + 1] : 1f;
                float barY = cy + trackH * 0.5f + 2.2f * density;
                float sx = left + trackW * startF;
                float ex = left + trackW * Math.min(endF, prog);
                if (ex - sx > 1f) {
                    p.setColor(withAlpha(colA, 90));
                    float h = 2f * density;
                    r.set(sx, barY, ex, barY + h);
                    canvas.drawRoundRect(r, 1f * density, 1f * density, p);
                }
                // Light up active chapter start tick
                float tx = left + trackW * startF;
                float tw = 2f * density;
                float th = Math.max(1.5f * density, trackH * 0.7f);
                th = Math.min(th, trackH);
                p.setColor(withAlpha(lerpColor(colA, colB, 0.35f), 255));
                r.set(tx - tw * 0.5f, cy - th * 0.5f, tx + tw * 0.5f, cy + th * 0.5f);
                canvas.drawRoundRect(r, 1f * density, 1f * density, p);
            }
        }

        // Chapter start ticks: 2dp wide x 1.5dp high rounded, primary alpha 120
        if (ch != null) {
            float tw = 2f * density;
            float th = 1.5f * density;
            p.setColor(withAlpha(colA, 120));
            for (int i = 0; i < ch.length; i++) {
                float x = left + trackW * ch[i];
                r.set(x - tw * 0.5f, cy - th * 0.5f, x + tw * 0.5f, cy + th * 0.5f);
                canvas.drawRoundRect(r, 1f * density, 1f * density, p);
            }
        }

        // Climax points: accent color alpha 150 (lit to full when near playhead)
        if (cl != null) {
            Path path = new Path();
            for (int i = 0; i < cl.length; i++) {
                float x = left + trackW * cl[i];
                boolean lit = Math.abs(prog - cl[i]) < 0.018f;
                p.setColor(withAlpha(colB, lit ? 255 : 150));
                float rad = (lit ? 2.2f : 1.8f) * density;
                path.reset();
                path.moveTo(x, cy - rad);
                path.lineTo(x + rad, cy);
                path.lineTo(x, cy + rad);
                path.lineTo(x - rad, cy);
                path.close();
                canvas.drawPath(path, p);
            }
        }
    }
}
