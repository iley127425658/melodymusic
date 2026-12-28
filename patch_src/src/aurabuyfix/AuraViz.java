package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewParent;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Set;

/**
 * Mainstream-style audio visualizer (QQ Music / NetEase / Apple Music inspired):
 * real FFT log-spectrum with spatial+temporal smoothing, cover-color gradients,
 * anchored tightly above/below the progress bar (Q) or below playback controls (V).
 */
public final class AuraViz {
    private static final String TAG = "AuraViz";
    private static final String PREFS = "aura_audio_viz";
    private static final String KEY_POS = "pos_mode";
    private static final String KEY_AMP = "amplitude_pct";
    private static final String KEY_RENDER = "render_mode";
    private static final String KEY_STYLE = "style_mode";

    private static final int GROUP_KEY = 1511456901;
    private static final int GROUP_KEY_SETTINGS = 1511456902;

    private static final String[] POS_NAMES = {"进度条上方", "进度条上下"};
    private static final String[] RENDER_NAMES = {"封面魔法色", "翡翠流光", "纯白净透"};
    private static final String[] STYLE_NAMES = {"圆角柱律动", "丝绸流光带", "跳跃光点阵", "LED方格频谱"};

    private static volatile int sPosMode = 0;
    private static volatile int sAmpPct = 100;
    private static volatile int sRenderMode = 0;
    private static volatile int sStyleMode = 0;
    private static volatile boolean sInited = false;

    private static volatile Object sPosState;
    private static volatile Object sAmpState;
    private static volatile Object sRenderState;
    private static volatile Object sStyleState;
    private static volatile List<String> sPosList;
    private static volatile List<String> sRenderList;
    private static volatile List<String> sStyleList;
    private static volatile Object sPosCb;
    private static volatile Object sRenderCb;
    private static volatile Object sStyleCb;
    private static volatile Object sAmpCb;
    private static Object sAmpRange;
    private static Method mPf2d;
    private static Method mH21e;
    private static Method mComposerK;
    private static Method mUl2z0;

    private static final int DEFAULT_COL_A = -34227;
    private static final int DEFAULT_COL_B = -40120;
    private static volatile int sTargetColA = DEFAULT_COL_A;
    private static volatile int sTargetColB = DEFAULT_COL_B;

    // ---- Audio / FFT constants (pure Java, desktop-testable) ----
    private static final int FFT_N = 2048;
    private static final float FS = 24000.0f;
    private static final int NB = 48;
    private static final int WAVE_N = 128;
    private static final float[] HANN = new float[FFT_N];
    private static final float[] COS_T = new float[FFT_N / 2];
    private static final float[] SIN_T = new float[FFT_N / 2];
    private static final int[] REV = new int[FFT_N];
    private static final int[] BAND_LO = new int[NB];
    private static final int[] BAND_HI = new int[NB];
    private static final float[] FFT_SCRATCH = new float[FFT_N];

    static {
        for (int i = 0; i < FFT_N; i++) {
            HANN[i] = (float) (0.5 - 0.5 * Math.cos(2.0 * Math.PI * i / (FFT_N - 1)));
            int r = 0;
            int x = i;
            for (int b = 0; b < 11; b++) {
                r = (r << 1) | (x & 1);
                x >>= 1;
            }
            REV[i] = r;
        }
        for (int i = 0; i < FFT_N / 2; i++) {
            double a = 2.0 * Math.PI * i / FFT_N;
            COS_T[i] = (float) Math.cos(a);
            SIN_T[i] = (float) (-Math.sin(a));
        }
        float fMin = 40.0f;
        float fMax = 11200.0f;
        float binHz = FS / FFT_N;
        float ratio = (float) Math.pow(fMax / fMin, 1.0 / NB);
        for (int i = 0; i < NB; i++) {
            float f0 = fMin * (float) Math.pow(ratio, i);
            float f1 = f0 * ratio;
            int lo = (int) Math.floor(f0 / binHz);
            int hi = (int) Math.ceil(f1 / binHz);
            if (lo < 1) lo = 1;
            if (hi <= lo) hi = lo + 1;
            if (hi > FFT_N / 2 - 1) hi = FFT_N / 2 - 1;
            if (lo >= hi) lo = hi - 1;
            if (lo < 1) lo = 1;
            BAND_LO[i] = lo;
            BAND_HI[i] = hi;
        }
    }

    // ---- PCM ring buffer (audio thread writes, UI thread snapshots) ----
    private static final float[] sPcmRing = new float[4096];
    private static final Object sPcmLock = new Object();
    private static int sPcmWrite = 0;
    private static volatile long sLastPcmMs = 0L;
    private static double sResampPos = 0.0;
    private static long sLastKickMs = 0L;

    // Cached reflection for PCM source (ht / DefaultAudioSink)
    private static Field sFieldTrack;
    private static Field sFieldFormat;
    private static Field sFieldEncoding;
    private static Object sCachedTrackObj;
    private static int sChannels = 2;
    private static int sEncoding = 2;
    private static int sSampleRate = 48000;
    private static long sLastTrackInfoMs = 0L;

    // FFT / bands work buffers (UI thread only)
    private static final float[] sRe = new float[FFT_N];
    private static final float[] sIm = new float[FFT_N];

    // ---- Anchors measured via Modifier.onGloballyPositioned (window coords) ----
    // tags: 0=R(progress slider), 1=V(play buttons), 2=W(mid icons), 3=P(bottom icons), 4=S(time labels)
    private static final float[][] sAnchor = new float[5][4];
    private static final long[] sAnchorMs = new long[5];

    private static Method mOnGloballyPos;
    private static Method mModThen;
    private static Object sModBase;
    private static Method mMatrixToWindow;
    private static Method mCoordsSize;

    private static Class<?> sCvCls;
    private static volatile WeakReference<VizView> sViewRef = new WeakReference<VizView>(null);

    // AudioViz reflection cache
    private static Class<?> sAudioVizCls;
    private static Method mAudioIsOn;
    private static Method mAudioIsOnFast;
    private static Method mAudioTickCover;
    private static Field fAudioColA;
    private static Field fAudioColB;
    private static boolean sAudioReflTried = false;

    private AuraViz() {
    }

    // =====================================================================
    // Settings / toggle / prefs
    // =====================================================================

    private static Context ctx() {
        try {
            Class<?> bc = Class.forName("aurabuyfix.Bridge");
            Object o = bc.getMethod("getAppContext", new Class[0]).invoke(null, new Object[0]);
            return o instanceof Context ? (Context) o : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void ensureInit() {
        if (sInited) return;
        synchronized (AuraViz.class) {
            if (sInited) return;
            try {
                Context c = ctx();
                SharedPreferences sp = c != null ? c.getSharedPreferences(PREFS, 0) : null;
                if (sp != null) {
                    // Only two positions supported; legacy mode 2 maps back to 0 (above track).
                    sPosMode = sp.getInt(KEY_POS, 0) == 1 ? 1 : 0;
                    sAmpPct = 100; // amplitude slider removed; fixed strong internal gain
                    sRenderMode = clamp(sp.getInt(KEY_RENDER, 0), 0, 2);
                    sStyleMode = clamp(sp.getInt(KEY_STYLE, 0), 0, 3);
                }
            } catch (Throwable ignored) {
            }
            sInited = true;
        }
    }

    private static void savePrefInt(String key, int v) {
        try {
            Context c = ctx();
            if (c != null) c.getSharedPreferences(PREFS, 0).edit().putInt(key, v).apply();
        } catch (Throwable ignored) {
        }
        kickView();
    }

    private static void kickView() {
        try {
            VizView v = sViewRef.get();
            if (v != null) v.postInvalidate();
        } catch (Throwable ignored) {
        }
    }

    private static int clamp(int i, int lo, int hi) {
        return i < lo ? lo : (i > hi ? hi : i);
    }

    private static float clampF(float f, float lo, float hi) {
        return f < lo ? lo : (f > hi ? hi : f);
    }

    private static void ensureAudioRefl() {
        if (sAudioReflTried) return;
        sAudioReflTried = true;
        try {
            sAudioVizCls = Class.forName("aurabuyfix.AudioViz");
            mAudioIsOn = sAudioVizCls.getMethod("isOn", new Class[0]);
            mAudioIsOnFast = sAudioVizCls.getMethod("isOnFast", new Class[0]);
            mAudioTickCover = sAudioVizCls.getDeclaredMethod("tickCoverColor", new Class[0]);
            mAudioTickCover.setAccessible(true);
            fAudioColA = sAudioVizCls.getDeclaredField("sTargetColA");
            fAudioColA.setAccessible(true);
            fAudioColB = sAudioVizCls.getDeclaredField("sTargetColB");
            fAudioColB.setAccessible(true);
        } catch (Throwable t) {
            Log.w(TAG, "ensureAudioRefl err: " + t);
        }
    }

    public static boolean isOn() {
        ensureAudioRefl();
        try {
            if (mAudioIsOn != null) return Boolean.TRUE.equals(mAudioIsOn.invoke(null, new Object[0]));
        } catch (Throwable ignored) {
        }
        ensureInit();
        try {
            Context c = ctx();
            return c == null || c.getSharedPreferences(PREFS, 0).getBoolean("enabled", true);
        } catch (Throwable t) {
            return true;
        }
    }

    private static boolean isOnFast() {
        ensureAudioRefl();
        try {
            if (mAudioIsOnFast != null) return Boolean.TRUE.equals(mAudioIsOnFast.invoke(null, new Object[0]));
        } catch (Throwable ignored) {
        }
        return isOn();
    }

    // =====================================================================
    // PCM capture + FFT
    // =====================================================================

    public static void onPcm(Object sink, Object bufObj) {
        try {
            if (!isOnFast()) return;
            if (!(bufObj instanceof ByteBuffer) || sink == null) return;
            ByteBuffer bb = (ByteBuffer) bufObj;
            int pos = bb.position();
            int limit = bb.limit();
            int avail = limit - pos;
            if (avail < 64) return;

            Object trackObj = null;
            if (sFieldTrack == null) {
                try {
                    sFieldTrack = sink.getClass().getField("a");
                } catch (Throwable ignored) {
                }
            }
            if (sFieldTrack != null) {
                try {
                    trackObj = sFieldTrack.get(sink);
                } catch (Throwable ignored) {
                }
            }
            long now = System.currentTimeMillis();
            if (trackObj instanceof android.media.AudioTrack) {
                android.media.AudioTrack at = (android.media.AudioTrack) trackObj;
                try {
                    if (at.getPlayState() != android.media.AudioTrack.PLAYSTATE_PLAYING) return;
                } catch (Throwable ignored) {
                }
            }
            if (trackObj != sCachedTrackObj || now - sLastTrackInfoMs > 800L) {
                sCachedTrackObj = trackObj;
                sLastTrackInfoMs = now;
                try {
                    if (trackObj instanceof android.media.AudioTrack) {
                        int ch = ((android.media.AudioTrack) trackObj).getChannelCount();
                        int sr = ((android.media.AudioTrack) trackObj).getSampleRate();
                        if (ch > 0 && ch <= 8) sChannels = ch;
                        if (sr >= 8000 && sr <= 192000) sSampleRate = sr;
                    }
                } catch (Throwable ignored) {
                }
                try {
                    if (sFieldFormat == null) sFieldFormat = sink.getClass().getField("b");
                    Object fmt = sFieldFormat.get(sink);
                    if (fmt != null) {
                        if (sFieldEncoding == null || sFieldEncoding.getDeclaringClass() != fmt.getClass()) {
                            sFieldEncoding = fmt.getClass().getField("a");
                        }
                        sEncoding = sFieldEncoding.getInt(fmt);
                    }
                } catch (Throwable ignored) {
                }
            }

            int bytesPerSample;
            switch (sEncoding) {
                case 3: bytesPerSample = 1; break;
                case 4:
                case 22: bytesPerSample = 4; break;
                case 2:
                default: bytesPerSample = 2; break;
            }
            int channels = sChannels > 0 ? sChannels : 2;
            int frameBytes = bytesPerSample * channels;
            if (frameBytes <= 0) return;
            int totalFrames = avail / frameBytes;
            if (totalFrames < 4) return;

            // Resample linearly to fixed FS = 24000 Hz mono
            double step = (double) sSampleRate / (double) FS;
            if (step < 0.25) step = 0.25;
            float[] tmp = sResampTmp;
            int count = 0;
            double p = sResampPos;
            while (p < totalFrames && count < tmp.length) {
                int idx = (int) p;
                double frac = p - idx;
                float s0 = readMonoFrame(bb, pos + idx * frameBytes, bytesPerSample, channels);
                int nextIdx = idx + 1 < totalFrames ? idx + 1 : idx;
                float s1 = readMonoFrame(bb, pos + nextIdx * frameBytes, bytesPerSample, channels);
                float v = (float) (s0 + (s1 - s0) * frac);
                if (v > 1.0f) v = 1.0f;
                if (v < -1.0f) v = -1.0f;
                tmp[count++] = v;
                p += step;
            }
            sResampPos = p - totalFrames;
            if (sResampPos < 0) sResampPos = 0;
            if (count <= 0) return;

            synchronized (sPcmLock) {
                int w = sPcmWrite;
                for (int i = 0; i < count; i++) {
                    w = (w + 1) & 4095;
                    sPcmRing[w] = tmp[i];
                }
                sPcmWrite = w;
            }
            sLastPcmMs = now;
            if (now - sLastKickMs > 33L) {
                sLastKickMs = now;
                kickView();
            }
        } catch (Throwable ignored) {
        }
    }

    private static final float[] sResampTmp = new float[1024];

    private static float readMonoFrame(ByteBuffer bb, int off, int bps, int channels) {
        try {
            if (channels >= 2) {
                float l = readSample(bb, off, bps);
                float r = readSample(bb, off + bps, bps);
                return (l + r) * 0.5f;
            }
            return readSample(bb, off, bps);
        } catch (Throwable t) {
            return 0.0f;
        }
    }

    private static float readSample(ByteBuffer bb, int off, int bps) {
        switch (bps) {
            case 4:
                if (off + 4 > bb.limit()) return 0.0f;
                if (sEncoding == 4) return bb.getFloat(off);
                return bb.getInt(off) / 2147483648.0f;
            case 1:
                if (off + 1 > bb.limit()) return 0.0f;
                return ((bb.get(off) & 0xff) - 128) / 128.0f;
            case 2:
            default:
                if (off + 2 > bb.limit()) return 0.0f;
                return bb.getShort(off) / 32768.0f;
        }
    }

    /** Pure Java FFT on re/im length 2048 (bit-reversal + radix-2). */
    public static void fft2048(float[] re, float[] im) {
        for (int i = 0; i < FFT_N; i++) {
            int j = REV[i];
            if (j > i) {
                float tr = re[i]; re[i] = re[j]; re[j] = tr;
                float ti = im[i]; im[i] = im[j]; im[j] = ti;
            }
        }
        for (int size = 2; size <= FFT_N; size <<= 1) {
            int half = size >> 1;
            int step = FFT_N / size;
            for (int i = 0; i < FFT_N; i += size) {
                int tw = 0;
                for (int j = i; j < i + half; j++) {
                    float wr = COS_T[tw];
                    float wi = SIN_T[tw];
                    int k = j + half;
                    float xr = re[k] * wr - im[k] * wi;
                    float xi = re[k] * wi + im[k] * wr;
                    re[k] = re[j] - xr;
                    im[k] = im[j] - xi;
                    re[j] += xr;
                    im[j] += xi;
                    tw += step;
                }
            }
        }
    }

    // =====================================================================
    // Compose hooks: render overlay & anchor modifiers
    // =====================================================================

    public static void render(final Object composer) {
        if (composer == null) return;
        try {
            CRef.group(composer, GROUP_KEY, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    renderInner(composer);
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "render err: " + t);
        }
    }

    private static void renderInner(Object composer) throws Throwable {
        if (!isOn()) return;
        Object mod = buildModifier();
        CRef.androidView(CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object o) throws Throwable {
                Context c = o instanceof Context ? (Context) o : ctx();
                return new VizView(c);
            }
        }), mod, CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object o) {
                return null;
            }
        }), composer, 0);
    }

    private static Object buildModifier() {
        try {
            Object fill = CRef.fillMaxS(1.0f);
            // align TopStart inside the Now Playing root Box
            Object boxScope = CRef.cls("if0").getField("a").get(null);
            Object topStart = CRef.cls("e5").getField("j").get(null);
            return boxScope.getClass().getMethod("a", CRef.cls("kf4"), CRef.cls("f5"))
                    .invoke(boxScope, fill, topStart);
        } catch (Throwable t) {
            try {
                return CRef.fillMaxW(1.0f);
            } catch (Throwable ignored) {
            }
            return null;
        }
    }

    private static volatile String sTrackLabelForNextWrap = "";

    /** Called via invoke-static/range {p1 .. p1} right before tagQ(mod) in qh5.o / dk2.m. */
    public static void setTrackLabel(Object labelObj) {
        sTrackLabelForNextWrap = labelObj == null ? "" : String.valueOf(labelObj);
    }

    /** mod23_7 style: pure tag0 anchor wrapper attached to qh5.Q's outer modifier for qh5.R. */
    public static Object tagQ(Object mod) { return wrapAnchorMod(0, mod); }

    /** Direct tag0 hook on xl2.p inner track canvas: xl2.p(FJJ...) is exclusively song progress. */
    public static Object tagTrack(Object mod) {
        sLastAcceptedLabel = "xl2.p_track";
        return wrapAnchorMod(0, mod);
    }

    /**
     * Labeled tag0 hook attached on the innermost track drawBehind modifier in qh5.o / dk2.m.
     * Both song progress and volume share that composable; label ("播放进度" / playback_progress vs
     * "媒体音量" / media_volume) is the authoritative semantic separator. Volume never writes tag0.
     */
    public static Object tagQ(final Object labelObj, Object mod) {
        try {
            if (mod == null) return mod;
            final String label = labelObj == null ? "" : String.valueOf(labelObj);
            if (mOnGloballyPos == null || mModThen == null) {
                mOnGloballyPos = CRef.cls("qr5").getMethod("C", CRef.cls("kf4"), CRef.cls("nc2"));
                mModThen = CRef.cls("kf4").getMethod("d", CRef.cls("kf4"));
                sModBase = CRef.hf4();
            }
            Object cb;
            synchronized (sLabeledCbs) {
                cb = sLabeledCbs.get(label);
                if (cb == null) {
                    cb = CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object coords) {
                            onAnchorPositionedLabeled(label, coords);
                            return null;
                        }
                    });
                    if (sLabeledCbs.size() < 32) sLabeledCbs.put(label, cb);
                }
            }
            Object gm = mOnGloballyPos.invoke(null, sModBase, cb);
            Object combined = mModThen.invoke(mod, gm);
            return combined != null ? combined : mod;
        } catch (Throwable t) {
            return mod;
        }
    }

    public static Object tagV(Object mod) { return wrapAnchorMod(1, mod); }
    public static Object tagW(Object mod) { return wrapAnchorMod(2, mod); }
    public static Object tagP(Object mod) { return wrapAnchorMod(3, mod); }
    public static Object tagS(Object mod) { return wrapAnchorMod(4, mod); }

    private static final Object[] sTagCbs = new Object[5];
    private static final java.util.HashMap<String, Object> sLabeledCbs = new java.util.HashMap<String, Object>();
    private static volatile String sLastAcceptedLabel = "";
    private static volatile String sLastIgnoredLabel = "";
    private static volatile int sIgnoredLabelCount = 0;

    private static Object wrapAnchorMod(final int tag, Object mod) {
        try {
            if (mod == null) return mod;
            if (mOnGloballyPos == null || mModThen == null) {
                mOnGloballyPos = CRef.cls("qr5").getMethod("C", CRef.cls("kf4"), CRef.cls("nc2"));
                mModThen = CRef.cls("kf4").getMethod("d", CRef.cls("kf4"));
                sModBase = CRef.hf4();
            }
            Object cb = sTagCbs[tag];
            if (cb == null) {
                final int t = tag;
                cb = CRef.f1(new CRef.Cb1() {
                    @Override
                    public Object run(Object coords) {
                        onAnchorPositioned(t, coords);
                        return null;
                    }
                });
                sTagCbs[tag] = cb;
            }
            Object gm = mOnGloballyPos.invoke(null, sModBase, cb);
            Object combined = mModThen.invoke(mod, gm);
            return combined != null ? combined : mod;
        } catch (Throwable t) {
            return mod;
        }
    }

    /**
     * True window coordinates via fu4.m([F)V (transformMatrixToWindow).
     * Local node rect is [0,0,width,height]; transform corners by 4x4 column-major matrix.
     */
    private static void onAnchorPositioned(int tag, Object coords) {
        try {
            if (coords == null || tag < 0 || tag >= 5) return;
            if (mMatrixToWindow == null || mCoordsSize == null) {
                // Always use the public nd3 (LayoutCoordinates) interface methods so invocation
                // never fails on non-public implementation classes (e.g. sv3 lacks w0/r0).
                Class<?> iface = Class.forName("nd3");
                mMatrixToWindow = iface.getMethod("m", float[].class);
                mCoordsSize = iface.getMethod("r");
            }
            Object szObj = mCoordsSize.invoke(coords);
            if (!(szObj instanceof Long)) return;
            long packed = ((Long) szObj).longValue();
            // IntSize packs width in high 32 bits, height in low 32 bits.
            float w = (float) (int) (packed >> 32);
            float h = (float) (int) (packed & 0xffffffffL);
            if (w <= 2f || h <= 1f) return;

            float[] m = new float[16];
            m[0] = 1f; m[5] = 1f; m[10] = 1f; m[15] = 1f;
            mMatrixToWindow.invoke(coords, m);

            float x0 = m[12];
            float y0 = m[13];
            float x1 = m[0] * w + m[12];
            float y1 = m[1] * w + m[13];
            float x2 = m[4] * h + m[12];
            float y2 = m[5] * h + m[13];
            float x3 = m[0] * w + m[4] * h + m[12];
            float y3 = m[1] * w + m[5] * h + m[13];

            float l = Math.min(Math.min(x0, x1), Math.min(x2, x3));
            float r = Math.max(Math.max(x0, x1), Math.max(x2, x3));
            float t = Math.min(Math.min(y0, y1), Math.min(y2, y3));
            float b = Math.max(Math.max(y0, y1), Math.max(y2, y3));
            if (r - l <= 4f || b - t <= 1f) return;

            synchronized (AuraViz.class) {
                float[] dst = sAnchor[tag];
                dst[0] = l; dst[1] = t; dst[2] = r; dst[3] = b;
                sAnchorMs[tag] = SystemClock.uptimeMillis();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void onAnchorPositionedLabeled(String label, Object coords) {
        if (!isSongProgressLabel(label)) {
            sLastIgnoredLabel = String.valueOf(label);
            sIgnoredLabelCount++;
            return;
        }
        sLastAcceptedLabel = String.valueOf(label);
        onAnchorPositioned(0, coords);
    }

    private static boolean isSongProgressLabel(String s) {
        if (s == null || s.length() == 0) return false;
        if (s.contains("音量") || s.toLowerCase(java.util.Locale.US).contains("volume")) return false;
        String low = s.toLowerCase(java.util.Locale.US);
        return s.contains("播放进度") || low.contains("playback_progress") || low.contains("playback progress")
                || low.contains("seek_position");
    }

    // =====================================================================
    // Settings UI
    // =====================================================================

    public static void renderSettings(final Object obj) {
        if (obj == null) return;
        try {
            CRef.group(obj, GROUP_KEY_SETTINGS, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    renderSettingsInner(obj);
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "renderSettings err: " + t);
        }
    }

    private static void renderSettingsInner(Object obj) throws Throwable {
        if (!isOn()) return;
        ensureSettingsPreflight();
        renderDropdown(obj, "显示位置", sPosList, readIntState(sPosState, sPosMode, 0, POS_NAMES.length - 1), sPosCb);
        // Amplitude slider removed per user request; amplitude is fixed and boosted internally.
        renderDropdown(obj, "渲染方式", sRenderList, readIntState(sRenderState, sRenderMode, 0, RENDER_NAMES.length - 1), sRenderCb);
        renderDropdown(obj, "律动样式", sStyleList, readIntState(sStyleState, sStyleMode, 0, STYLE_NAMES.length - 1), sStyleCb);
    }

    private static void renderDropdown(Object obj, String label, List<String> list, int idx, Object cb) throws Throwable {
        if (mPf2d == null || cb == null) return;
        if (mComposerK == null) mComposerK = obj.getClass().getMethod("k", CRef.cls("so5"));
        Object b70 = mComposerK.invoke(obj, CRef.cls("h21").getField("a").get(null));
        if (b70 == null) return;
        try {
            mPf2d.invoke(null, label, list, Integer.valueOf(idx), null, Boolean.FALSE, b70,
                    Boolean.FALSE, null, cb, obj, 0, 216);
        } catch (Throwable t) {
            Log.w(TAG, label + " dropdown err: " + t);
        }
    }

    private static int readIntState(Object state, int fallback, int lo, int hi) {
        ensureInit();
        if (state != null) {
            try {
                Object v = CRef.stGet(state);
                if (v instanceof Number) return clamp(((Number) v).intValue(), lo, hi);
            } catch (Throwable ignored) {
            }
        }
        return clamp(fallback, lo, hi);
    }

    private static Object ensureIntState(String kind, int val) {
        Object state;
        if ("pos".equals(kind)) state = sPosState;
        else if ("render".equals(kind)) state = sRenderState;
        else if ("style".equals(kind)) state = sStyleState;
        else state = sAmpState;
        if (state != null) return state;
        try {
            Object initVal = "amp".equals(kind) ? Float.valueOf(val) : Integer.valueOf(val);
            state = CRef.mutableState(initVal);
            if ("pos".equals(kind)) sPosState = state;
            else if ("render".equals(kind)) sRenderState = state;
            else if ("style".equals(kind)) sStyleState = state;
            else sAmpState = state;
        } catch (Throwable t) {
            Log.w(TAG, "ensureIntState err: " + t);
        }
        return state;
    }

    private static synchronized void ensureSettingsPreflight() throws Exception {
        ensureInit();
        ensureIntState("pos", sPosMode);
        ensureIntState("render", sRenderMode);
        ensureIntState("style", sStyleMode);
        if (sPosList == null) sPosList = new ArrayList<String>(Arrays.asList(POS_NAMES));
        if (sRenderList == null) sRenderList = new ArrayList<String>(Arrays.asList(RENDER_NAMES));
        if (sStyleList == null) sStyleList = new ArrayList<String>(Arrays.asList(STYLE_NAMES));
        if (mPf2d == null) {
            mPf2d = CRef.cls("pf2").getMethod("d", String.class, List.class, Integer.TYPE,
                    CRef.cls("kf4"), Boolean.TYPE, CRef.cls("b70"), Boolean.TYPE, Set.class,
                    CRef.cls("nc2"), CRef.cls("yd2"), Integer.TYPE, Integer.TYPE);
        }
        if (sPosCb == null) {
            sPosCb = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object obj) {
                    int r = resolveIndex(obj, POS_NAMES, sPosList);
                    if (r < 0) return null;
                    sPosMode = r;
                    savePrefInt(KEY_POS, r);
                    try {
                        if (sPosState != null) CRef.stSet(sPosState, Integer.valueOf(r));
                    } catch (Throwable ignored) {
                    }
                    return null;
                }
            });
        }
        if (sRenderCb == null) {
            sRenderCb = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object obj) {
                    int r = resolveIndex(obj, RENDER_NAMES, sRenderList);
                    if (r < 0) return null;
                    sRenderMode = r;
                    savePrefInt(KEY_RENDER, r);
                    try {
                        if (sRenderState != null) CRef.stSet(sRenderState, Integer.valueOf(r));
                    } catch (Throwable ignored) {
                    }
                    return null;
                }
            });
        }
        if (sStyleCb == null) {
            sStyleCb = CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object obj) {
                    int r = resolveIndex(obj, STYLE_NAMES, sStyleList);
                    if (r < 0) return null;
                    sStyleMode = r;
                    savePrefInt(KEY_STYLE, r);
                    try {
                        if (sStyleState != null) CRef.stSet(sStyleState, Integer.valueOf(r));
                    } catch (Throwable ignored) {
                    }
                    return null;
                }
            });
        }
    }

    private static int resolveIndex(Object obj, String[] names, List<String> list) {
        try {
            int len = names.length;
            if (obj instanceof Number) {
                int i = ((Number) obj).intValue();
                return i >= 0 && i < len ? i : -1;
            }
            if (obj instanceof String) {
                String s = (String) obj;
                for (int i = 0; i < len; i++) if (names[i].equals(s)) return i;
                if (list != null) {
                    for (int i = 0; i < list.size(); i++) if (s.equals(list.get(i))) return i;
                }
                try {
                    int p = Integer.parseInt(s.trim());
                    if (p >= 0 && p < len) return p;
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable ignored) {
        }
        return -1;
    }

    private static int lerpColor(int c1, int c2, float t) {
        if (t <= 0.0f) return c1 | 0xff000000;
        if (t >= 1.0f) return c2 | 0xff000000;
        int a = (int) (((c1 >>> 24) & 255) + (((c2 >>> 24) & 255) - ((c1 >>> 24) & 255)) * t);
        int r = (int) (((c1 >> 16) & 255) + (((c2 >> 16) & 255) - ((c1 >> 16) & 255)) * t);
        int g = (int) (((c1 >> 8) & 255) + (((c2 >> 8) & 255) - ((c1 >> 8) & 255)) * t);
        int b = (int) ((c1 & 255) + ((c2 & 255) - (c1 & 255)) * t);
        return Color.argb(clamp(a, 0, 255), clamp(r, 0, 255), clamp(g, 0, 255), clamp(b, 0, 255));
    }

    private static int withAlpha(int color, int alpha) {
        return Color.argb(clamp(alpha, 0, 255), Color.red(color), Color.green(color), Color.blue(color));
    }

    private static float smoothSample(float[] arr, float pos) {
        int n = arr.length;
        if (pos < 0.0f) pos = 0.0f;
        if (pos > n - 1.001f) pos = n - 1.001f;
        int i = (int) pos;
        float t = pos - i;
        // cosine interpolation for smooth curve
        float ct = (float) (0.5 - 0.5 * Math.cos(Math.PI * t));
        return arr[i] * (1.0f - ct) + arr[i + 1] * ct;
    }

    // =====================================================================
    // Custom View (QQ Music inspired spectrum / ribbon / wave styles)
    // =====================================================================

    public static final class VizView extends View {
        private final float density;
        private long lastFrameMs = 0L;

        private final Paint pBar = new Paint(1);
        private final Paint pGlow = new Paint(1);
        private final Paint pLine = new Paint(1);
        private final Paint pFill = new Paint(1);

        private final Path pathMain = new Path();
        private final Path pathEcho = new Path();
        private final Path pathFill = new Path();
        private final Matrix viewMat = new Matrix();

        private final float[] bands = new float[NB];
        private final float[] dispBands = new float[NB];
        private final float[] smoothB = new float[NB];
        private final float[] envA = new float[NB];
        private final float[] rawTmp = new float[NB];

        private final float[] ptsX = new float[80];
        private final float[] ptsU = new float[80];
        private final float[] ptsU2 = new float[80];
        private final float[] mapPts = new float[4];

        private int colA = DEFAULT_COL_A;
        private int colB = DEFAULT_COL_B;
        private int c0 = DEFAULT_COL_A;
        private int c1 = DEFAULT_COL_B;
        private float phase = 0f;

        private float activity = 0.0f;
        private View sCvView;

        // Band geometry: baseline Y, max bar height, direction (-1 up, +1 down), left/right
        private static final class Band {
            float left, right, baseY, maxH, dir;
            LinearGradient grad;
            float gL = -1f, gR = -1f, gT = -1f, gB = -1f;
            int gC0, gC1;
        }

        private final Band bandA = new Band();
        private final Band bandB = new Band();

        public VizView(Context context) {
            super(context);
            density = context != null ? context.getResources().getDisplayMetrics().density : 2.75f;
            pBar.setStyle(Paint.Style.FILL);
            pGlow.setStyle(Paint.Style.FILL);
            pFill.setStyle(Paint.Style.FILL);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pLine.setStrokeJoin(Paint.Join.ROUND);
            setClickable(false);
            setFocusable(false);
            setFocusableInTouchMode(false);
            setBackgroundColor(0);
            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            sViewRef = new WeakReference<VizView>(this);
            lastFrameMs = 0L;
            postInvalidate();
        }

        @Override
        protected void onDetachedFromWindow() {
            WeakReference<VizView> wr = sViewRef;
            if (wr != null && wr.get() == this) sViewRef = new WeakReference<VizView>(null);
            super.onDetachedFromWindow();
        }

        @Override
        public boolean dispatchTouchEvent(android.view.MotionEvent ev) { return false; }

        @Override
        public boolean onTouchEvent(android.view.MotionEvent ev) { return false; }

        private float dp(float v) { return v * density; }

        private void tickColors(float dt) {
            try {
                ensureAudioRefl();
                if (mAudioTickCover != null) mAudioTickCover.invoke(null, new Object[0]);
                if (fAudioColA != null) sTargetColA = fAudioColA.getInt(null);
                if (fAudioColB != null) sTargetColB = fAudioColB.getInt(null);
            } catch (Throwable ignored) {
            }
            float k = Math.min(1.0f, dt * 4.0f);
            colA = lerpColor(colA, sTargetColA, k);
            colB = lerpColor(colB, sTargetColB, k);

            int rMode = sRenderMode;
            // Higher transparency (~45%-56% alpha) so bars read cleanly without obscuring UI underneath.
            if (rMode == 1) {
                // Emerald flow (theme green with higher transparency)
                c0 = withAlpha(0xFF31C27C, 130);
                c1 = withAlpha(0xFF62F2C6, 142);
            } else if (rMode == 2) {
                // Clean translucent white
                c0 = 0x70F2F5FA;
                c1 = 0x82FFFFFF;
            } else {
                // Cover magic-color gradient with higher transparency
                c0 = withAlpha(lerpColor(colA, -1, 0.14f), 125);
                c1 = withAlpha(lerpColor(colB, -1, 0.18f), 138);
            }
        }

        private void stepAudio(float dt, float nowSec) {
            long now = System.currentTimeMillis();
            long pcmAge = sLastPcmMs > 0 ? (now - sLastPcmMs) : Long.MAX_VALUE;
            boolean active = pcmAge < 190L;

            int w;
            synchronized (sPcmLock) {
                w = sPcmWrite;
                for (int i = 0; i < FFT_N; i++) {
                    FFT_SCRATCH[i] = sPcmRing[(w - FFT_N + 1 + i) & 4095];
                }
            }

            float[] rawBands = sRawBands;
            if (active) {
                float mean = 0.0f;
                for (int i = 0; i < FFT_N; i++) mean += FFT_SCRATCH[i];
                mean /= FFT_N;
                for (int i = 0; i < FFT_N; i++) {
                    float v = FFT_SCRATCH[i] - mean;
                    sRe[i] = v * HANN[i];
                    sIm[i] = 0.0f;
                }
                fft2048(sRe, sIm);
                float norm = 4.0f / FFT_N;
                for (int b = 0; b < NB; b++) {
                    int lo = BAND_LO[b], hi = BAND_HI[b];
                    float sumM = 0.0f, maxM = 0.0f;
                    for (int k = lo; k < hi; k++) {
                        float m = (float) Math.sqrt(sRe[k] * sRe[k] + sIm[k] * sIm[k]) * norm;
                        sumM += m;
                        if (m > maxM) maxM = m;
                    }
                    float cnt = (hi - lo);
                    float avg = cnt > 0 ? sumM / cnt : 0.0f;
                    float mag = avg * 0.5f + maxM * 0.5f;
                    double db = 20.0 * Math.log10(mag + 1e-6);
                    // Wider dynamic range: quiet valleys drop low, loud peaks reach high.
                    double comp = db + b * 0.54 - 0.6;
                    float lvl = (float) clampF((float) ((comp + 47.0) / 38.0), 0.0f, 1.0f);
                    rawBands[b] = (float) Math.pow(lvl, 1.10);
                }
            } else {
                // Idle floor so the visualizer stays continuously alive/visible on the player page
                // during buffer gaps, track transitions or pause instead of vanishing.
                for (int b = 0; b < NB; b++) {
                    float t = b / (float) (NB - 1);
                    float wave = 0.5f + 0.28f * (float) Math.sin(nowSec * 2.2 - t * 6.5)
                            + 0.22f * (float) Math.sin(nowSec * 3.5 + t * 11.0);
                    rawBands[b] = 0.14f + 0.24f * wave;
                }
            }

            float upK = 1.0f - (float) Math.exp(-dt / 0.022);
            float dnK = 1.0f - (float) Math.exp(-dt / 0.16);
            for (int b = 0; b < NB; b++) {
                float target = rawBands[b];
                bands[b] += (target - bands[b]) * (target > bands[b] ? upK : dnK);
            }

            // Light neighbor smoothing so peaks stay distinct with strong height contrast
            for (int i = 0; i < NB; i++) {
                float a = bands[Math.max(0, i - 2)];
                float b1 = bands[Math.max(0, i - 1)];
                float c = bands[i];
                float d = bands[Math.min(NB - 1, i + 1)];
                float e = bands[Math.min(NB - 1, i + 2)];
                smoothB[i] = (a * 0.05f + b1 * 0.16f + c * 0.58f + d * 0.16f + e * 0.05f);
                dispBands[i] = smoothB[i];
            }
            float envK = 1.0f - (float) Math.exp(-dt / 0.13);
            for (int b = 0; b < NB; b++) envA[b] += (smoothB[b] - envA[b]) * envK;

            phase += dt * 2.4f;
            activity += ((active ? 1.0f : 0.0f) - activity) * Math.min(1.0f, dt * (active ? 10.0f : 3.0f));
        }

        private float sample(float[] arr, float pos) {
            if (pos < 0f) pos = 0f;
            if (pos > NB - 1.001f) pos = NB - 1.001f;
            int i = (int) pos;
            float f = pos - i;
            float v = arr[i] + (arr[Math.min(NB - 1, i + 1)] - arr[i]) * f;
            return smoothStepClamp(v);
        }

        private float smoothStepClamp(float v) {
            if (v < 0f) v = 0f;
            if (v > 1f) v = 1f;
            // Preserve full 0..1 dynamic range so bar heights fluctuate strongly.
            return v;
        }

        private boolean isAudioFresh() {
            return System.currentTimeMillis() - sLastPcmMs < 200L;
        }

        private long lastDbgMs = 0L;

        private void dumpDebugThrottled(long now) {
            if (now - lastDbgMs < 1500L) return;
            lastDbgMs = now;
            java.io.FileOutputStream fos = null;
            try {
                Context c = AuraViz.ctx();
                if (c == null) return;
                java.io.File dir = c.getExternalFilesDir(null);
                if (dir == null) return;
                int[] loc = new int[2];
                getLocationInWindow(loc);
                StringBuilder sb = new StringBuilder();
                sb.append("ts=").append(now).append(" viewLoc=[").append(loc[0]).append(",").append(loc[1])
                        .append("] viewSize=[").append(getWidth()).append(",").append(getHeight()).append("]\n");
                sb.append("acceptedLabel=").append(sLastAcceptedLabel).append(" posMode=").append(sPosMode).append("\n");
                sb.append("ignoredLabel=").append(sLastIgnoredLabel).append(" ignoredCount=").append(sIgnoredLabelCount).append("\n");
                synchronized (AuraViz.class) {
                    for (int t = 0; t < 5; t++) {
                        sb.append("tag").append(t).append(" ms=").append(sAnchorMs[t]).append(" win=[");
                        for (int k = 0; k < 4; k++) sb.append(Math.round(sAnchor[t][k])).append(k < 3 ? "," : "");
                        sb.append("]\n");
                    }
                }
                sb.append("bandA l=").append(Math.round(bandA.left)).append(" r=").append(Math.round(bandA.right))
                        .append(" baseY=").append(Math.round(bandA.baseY)).append(" maxH=").append(Math.round(bandA.maxH))
                        .append(" dir=").append(bandA.dir).append("\n");
                sb.append("bandB l=").append(Math.round(bandB.left)).append(" r=").append(Math.round(bandB.right))
                        .append(" baseY=").append(Math.round(bandB.baseY)).append(" maxH=").append(Math.round(bandB.maxH))
                        .append(" dir=").append(bandB.dir).append("\n");
                java.io.File f = new java.io.File(dir, "aura_viz_debug.txt");
                fos = new java.io.FileOutputStream(f, false);
                fos.write(sb.toString().getBytes("UTF-8"));
                fos.flush();
            } catch (Throwable ignored) {
            } finally {
                if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                super.onDraw(canvas);
                if (!isOnFast()) return;
                int w = getWidth();
                int h = getHeight();
                if (w <= 0 || h <= 0) return;

                long now = System.currentTimeMillis();
                float dt = lastFrameMs == 0L ? 0.016f : Math.min(0.05f, Math.max(0.001f, (now - lastFrameMs) / 1000.0f));
                lastFrameMs = now;

                tickColors(dt);
                stepAudio(dt, now / 1000.0f);

                computeAllBands();
                drawBand(canvas, bandA);
                if (sPosMode == 1) {
                    drawBand(canvas, bandB);
                }
                dumpDebugThrottled(now);

                // Keep refreshing continuously while attached and enabled: never stop on idle PCM.
                if (isAttachedToWindow() && isOnFast()) postInvalidateOnAnimation();
            } catch (Throwable ignored) {
            }
        }

        /** Convert window-space anchor rect into VizView local coords (proven 1:1 screen mapping in mod23_7). */
        private boolean anchorInViz(int tag, float[] out) {
            if (sAnchorMs[tag] <= 0L) return false;
            int[] myLoc = new int[2];
            getLocationInWindow(myLoc);
            synchronized (AuraViz.class) {
                out[0] = sAnchor[tag][0] - myLoc[0];
                out[1] = sAnchor[tag][1] - myLoc[1];
                out[2] = sAnchor[tag][2] - myLoc[0];
                out[3] = sAnchor[tag][3] - myLoc[1];
            }
            return out[2] > out[0] + 4f && out[3] > out[1] + 1f;
        }

        /**
         * Pick the song progress track among tag-0 candidates purely by track geometry:
         * Both song progress and volume slider use the same Canvas composable, but the volume track
         * is inset by left/right speaker icons (measured ~814px vs song track ~1006px) and both are
         * horizontally centered near screen center. The widest centered candidate is always the
         * song progress track. Independent of small timestamp text anchors.
         */
        private boolean songTrackInViz(float[] out) {
            if (!anchorInViz(0, out)) return false;
            float rw = out[2] - out[0];
            float rh = out[3] - out[1];
            return rw >= dp(80f) && rh >= 2f && rh <= dp(200f);
        }

        /**
         * Positions (only 0 and 1 supported):
         *   0 = tightly above the progress track, growing upward only.
         *   1 = tightly above AND below the progress track, growing outward only.
         * Track is drawn by qh5.o at the vertical center of R (thickness min(8dp, h)).
         * Baselines stay outside the track, and bottom maxH is strictly bounded by the top of the
         * time labels (S, tag 4) and playback controls row (V, tag 1) so nothing native is ever covered.
         * When anchors are not yet measured, we draw nothing instead of guessing a floating position.
         */
        private void computeAllBands() {
            float w = getWidth();
            float h = getHeight();
            putBand(bandA, 0f, 0f, 0f, 0f, -1f);
            putBand(bandB, 0f, 0f, 0f, 0f, 1f);

            float[] r = new float[4];
            if (!anchorInViz(0, r)) return;
            float rL = r[0], rT = r[1], rR = r[2], rB = r[3];
            float rW = rR - rL, rH = rB - rT;
            if (rW < w * 0.4f || rH < dp(3f) || rH > dp(320f) || rT <= h * 0.2f || rB >= h * 0.98f) return;

            float trackCy = rT + rH * 0.5f;
            // Track thickness drawn by ie5 is min(8dp, hPx), centered at rH/2.
            float trackHalf = Math.min(dp(4f), rH * 0.5f);

            // Outer R modifier (v12) is slightly wider than inner track (~1006px inner vs ~1088px outer):
            // apply ~3.75% inset per side to align to the visible track ends and avoid extra side dots.
            float insetX = rW * 0.0375f;
            float leftX = Math.max(0f, rL + insetX);
            float rightX = Math.min(w, rR - insetX);

            // Starting position IS the progress bar: baseline sits directly on the track edge (0dp gap).
            // Top band: bars grow straight out of the top edge of the progress track with large range.
            float topBase = trackCy - trackHalf;
            float topMaxH = (sPosMode == 1) ? dp(52f) : dp(68f);
            float topLimit = 0f;
            if (topBase - topMaxH < topLimit) topMaxH = Math.max(0f, topBase - topLimit);
            putBand(bandA, leftX, rightX, topBase, topMaxH, -1f);

            if (sPosMode != 1) return;

            // Bottom band: baseline on the bottom edge of the progress track (0dp gap), grow downward
            // into the real gap without covering the time labels (S) or playback controls (V).
            float botBase = trackCy + trackHalf;
            float limitY = Float.MAX_VALUE;
            float[] sr = new float[4];
            if (anchorInViz(4, sr) && sr[1] > trackCy) {
                limitY = Math.min(limitY, sr[1]);
            }
            float[] vr = new float[4];
            if (anchorInViz(1, vr) && vr[1] > trackCy) {
                limitY = Math.min(limitY, vr[1]);
            }
            if (limitY == Float.MAX_VALUE) {
                limitY = botBase + dp(26f);
            }
            float avail = limitY - botBase - dp(1.2f);
            float botMaxH = Math.min(dp(42f), avail);
            if (botMaxH < dp(2.5f)) botMaxH = 0f;
            putBand(bandB, leftX, rightX, botBase, botMaxH, 1f);
        }

        private void putBand(Band b, float l, float r, float baseY, float maxH, float dir) {
            b.left = l; b.right = r; b.baseY = baseY; b.maxH = maxH; b.dir = dir;
        }

        private View findCvView() {
            if (sCvView != null && sCvView.getParent() != null) return sCvView;
            View topmost = null;
            ViewParent p = getParent();
            while (p instanceof View) {
                View pv = (View) p;
                topmost = pv;
                if (sCvCls == null) {
                    try { sCvCls = Class.forName("u8"); } catch (Throwable ignored) {}
                }
                if (sCvCls != null && sCvCls.isInstance(pv)) {
                    sCvView = pv;
                    return pv;
                }
                p = pv.getParent();
            }
            return topmost;
        }

        private void ensureBandGrad(Band b, float y0, float y1, int topC, int botC) {
            if (b.grad != null && b.gL == b.left && b.gR == b.right
                    && Math.abs(b.gT - y0) < 0.5f && Math.abs(b.gB - y1) < 0.5f
                    && b.gC0 == topC && b.gC1 == botC) return;
            float gy0 = Math.min(y0, y1), gy1 = Math.max(y0, y1);
            if (gy1 - gy0 < 1f) gy1 = gy0 + 1f;
            b.grad = new LinearGradient(0, gy0, 0, gy1, topC, botC, Shader.TileMode.CLAMP);
            b.gL = b.left; b.gR = b.right; b.gT = y0; b.gB = y1; b.gC0 = topC; b.gC1 = botC;
        }

        private final float[] hsBuf = new float[80];

        private void drawBand(Canvas c, Band b) {
            float innerW = b.right - b.left;
            if (innerW < dp(20f) || b.maxH < dp(2.0f)) return;
            int style = sStyleMode;
            int rMode = sRenderMode;
            // Fixed strong internal amplitude (settings amplitude slider removed).
            float amp = 1.32f;

            c.save();
            // Hard clip strictly inside the outward growth zone: never crosses baseY toward the track,
            // and never exceeds baseY ± maxH toward labels or playback controls.
            float clipT = b.dir < 0 ? b.baseY - b.maxH : b.baseY;
            float clipB = b.dir < 0 ? b.baseY : b.baseY + b.maxH;
            c.clipRect(b.left - 0.5f, clipT, b.right + 0.5f, clipB);

            switch (style) {
                case 1:
                    drawFlowCurve(c, b, rMode, amp);
                    break;
                case 2:
                    drawBouncingDots(c, b, rMode, amp);
                    break;
                case 3:
                    drawLedMatrix(c, b, rMode, amp);
                    break;
                default:
                    drawClassicQQ(c, b, rMode, amp);
                    break;
            }
            c.restore();
        }

        /** 圆角柱律动：高饱和度、高不透明度的实心圆角柱，浓郁底色过渡到鲜亮顶端。 */
        private void drawClassicQQ(Canvas c, Band b, int rMode, float amp) {
            final int count = 28;
            float pitch = (b.right - b.left) / count;
            float bw = clampF(pitch * 0.58f, dp(3.0f), dp(6.8f));
            float r = bw * 0.5f;
            float maxH = b.maxH;
            float minH = Math.min(dp(1.5f), maxH * 0.12f);

            int tipC, baseC;
            if (rMode == 1) {
                baseC = 0xFF159A5B;
                tipC = 0xFF5BF3B7;
            } else if (rMode == 2) {
                baseC = 0xEEF4F7FC;
                tipC = 0xFFFFFFFF;
            } else {
                baseC = withAlpha(lerpColor(colA, 0xFF101010, 0.16f), 248);
                tipC = withAlpha(lerpColor(colB, -1, 0.10f), 245);
            }
            float y0 = b.dir < 0 ? b.baseY - maxH : b.baseY;
            float y1 = b.dir < 0 ? b.baseY : b.baseY + maxH;
            // Tip color sits at the outward tip (top for bandA, bottom for bandB)
            int topC = b.dir < 0 ? tipC : baseC;
            int botC = b.dir < 0 ? baseC : tipC;
            ensureBandGrad(b, y0, y1, topC, botC);
            pBar.setShader(b.grad);

            float ampGain = clampF(amp, 0.5f, 2.5f);
            float[] hs = hsBuf;
            for (int i = 0; i < count; i++) {
                float t = i / (float) (count - 1);
                float tilt = 1.12f - 0.20f * t;
                float v = sample(dispBands, t * (NB - 1.001f)) * tilt * ampGain;
                if (v > 1.0f) v = 1.0f;
                if (v < 0.0f) v = 0.0f;
                hs[i] = minH + v * (maxH - minH);
            }
            for (int i = 0; i < count; i++) {
                float prev = hs[Math.max(0, i - 1)], next = hs[Math.min(count - 1, i + 1)];
                hs[i] = prev * 0.10f + hs[i] * 0.80f + next * 0.10f;
            }

            float span = b.right - b.left - 2f * r;
            for (int i = 0; i < count; i++) {
                float cx = b.left + r + span * i / (float) (count - 1);
                float h = Math.min(hs[i], b.maxH);
                float top = b.dir < 0 ? b.baseY - h : b.baseY;
                float bot = b.dir < 0 ? b.baseY : b.baseY + h;
                c.drawRoundRect(cx - r, top, cx + r, bot, r, r, pBar);
            }
            pBar.setShader(null);
        }

        /**
         * 丝绸流光带（重做）：双层平滑流动的丝缎波带，两端自然收尖无硬切边，
         * 3 段半透明渐变填充 + 边缘柔光 + 一道随时间从左向右扫过的高光流线。
         */
        private void drawFlowCurve(Canvas c, Band b, int rMode, float amp) {
            final int n = 33;
            float maxH = b.maxH;
            float span = b.right - b.left;
            float ampGain = clampF(amp, 0.5f, 2.5f);

            for (int i = 0; i < n; i++) {
                float t = i / (float) (n - 1);
                // Smooth taper to zero thickness at both ends -> silk ribbon pointed ends, no vertical walls
                float taper = smooth01(t / 0.13f) * smooth01((1f - t) / 0.13f);

                // Front ribbon: silky low-freq envelope + travelling swells
                float env = sample(smoothB, t * (NB - 1.001f)) * 0.65f + sample(envA, t * (NB - 1.001f)) * 0.35f;
                float w1 = (float) Math.sin(t * 4.4 - phase * 1.5);
                float w2 = (float) Math.sin(t * 8.6 + phase * 2.2);
                float h1 = maxH * clampF(0.20f + env * 0.52f * ampGain + (0.30f * w1 + 0.10f * w2), 0.06f, 1f);
                h1 *= taper;

                // Back ribbon: offset phase, wider/lighter veil for silk layering
                float wb1 = (float) Math.sin(t * 4.0 - (phase * 1.5f) + 1.1f);
                float wb2 = (float) Math.sin(t * 7.4 - phase * 1.9f - 0.6f);
                float h2 = maxH * clampF(0.26f + env * 0.42f * ampGain + (0.24f * wb1 + 0.08f * wb2), 0.08f, 0.95f) * 0.88f;
                h2 *= taper;

                ptsX[i] = b.left + t * span;
                ptsU[i] = b.baseY + b.dir * h1;
                ptsU2[i] = b.baseY + b.dir * h2;
            }

            float y0 = b.dir < 0 ? b.baseY - maxH : b.baseY;
            float y1 = b.dir < 0 ? b.baseY : b.baseY + maxH;
            // Map gradient stops so outer crest is vivid and baseline fades out
            float gyCrest = b.dir < 0 ? y0 : y1;
            float gyBase = b.baseY;

            int baseTint = rMode == 2 ? 0xFFFFFFFF : lerpColor(c0, -1, 0.08f) | 0xFF000000;
            int tipTint = rMode == 2 ? 0xFFFFFFFF : lerpColor(c1, -1, 0.25f) | 0xFF000000;

            // 1. Back veil ribbon
            buildOpenCurve(pathEcho, ptsX, ptsU2, n);
            pathFill.reset();
            pathFill.set(pathEcho);
            pathFill.lineTo(ptsX[n - 1], b.baseY);
            pathFill.lineTo(ptsX[0], b.baseY);
            pathFill.close();
            pFill.setShader(new LinearGradient(
                    0, gyCrest, 0, gyBase,
                    new int[]{withAlpha(baseTint, 95), withAlpha(baseTint, 40), withAlpha(baseTint, 6)},
                    new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP));
            c.drawPath(pathFill, pFill);

            // 2. Main silk ribbon fill (3-stop vertical gradient)
            buildOpenCurve(pathMain, ptsX, ptsU, n);
            pathFill.reset();
            pathFill.set(pathMain);
            pathFill.lineTo(ptsX[n - 1], b.baseY);
            pathFill.lineTo(ptsX[0], b.baseY);
            pathFill.close();
            int aTip = rMode == 2 ? 225 : 195;
            pFill.setShader(new LinearGradient(
                    0, gyCrest, 0, gyBase,
                    new int[]{withAlpha(tipTint, aTip), withAlpha(baseTint, 110), withAlpha(baseTint, 16)},
                    new float[]{0f, 0.48f, 1f}, Shader.TileMode.CLAMP));
            c.drawPath(pathFill, pFill);
            pFill.setShader(null);

            // 3. Soft glow along the main crest
            pGlow.setStyle(Paint.Style.STROKE);
            pGlow.setShader(null);
            pGlow.setStrokeWidth(dp(4.5f));
            pGlow.setStrokeCap(Paint.Cap.ROUND);
            pGlow.setColor(withAlpha(tipTint, rMode == 2 ? 45 : 52));
            c.drawPath(pathMain, pGlow);
            pGlow.setStyle(Paint.Style.FILL);

            // 4. Crisp crest line with a sweeping specular highlight (true flowing light)
            pLine.setShader(null);
            pLine.setStrokeWidth(dp(1.6f));
            int lineDim = withAlpha(tipTint, rMode == 2 ? 175 : 160);
            int lineHot = withAlpha(rMode == 2 ? 0xFFFFFFFF : lerpColor(tipTint, -1, 0.45f) | 0xFF000000, 245);
            float sweep = (float) ((phase * 0.22) % 1.0); // ~3.6s per sweep across
            float hw = span * 0.45f;
            float gx0 = b.left - hw + sweep * (span + 2f * hw);
            pLine.setShader(new LinearGradient(
                    gx0 - hw, 0, gx0 + hw, 0,
                    new int[]{lineDim, lineHot, lineDim},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP));
            c.drawPath(pathMain, pLine);
            pLine.setShader(null);
        }

        private static float smooth01(float x) {
            if (x <= 0f) return 0f;
            if (x >= 1f) return 1f;
            return x * x * (3f - 2f * x);
        }

        /** 跳跃光点阵：无柱子无连线，18 颗发光圆珠随频段上下跳动并改变大小。 */
        private void drawBouncingDots(Canvas c, Band b, int rMode, float amp) {
            final int count = 18;
            float pitch = (b.right - b.left) / count;
            float maxH = b.maxH;
            float baseR = clampF(pitch * 0.21f, dp(2.6f), dp(4.8f));
            float minCenterOff = baseR * 1.5f; // keeps whole circle clear of baseline
            float ampGain = clampF(amp, 0.5f, 2.5f);

            pBar.setShader(null);
            pGlow.setShader(null);
            pBar.setStyle(Paint.Style.FILL);
            pGlow.setStyle(Paint.Style.FILL);

            float span = b.right - b.left;
            for (int i = 0; i < count; i++) {
                float t = (i + 0.5f) / count;
                float v1 = sample(dispBands, t * (NB - 1.001f));
                float v2 = sample(envA, t * (NB - 1.001f));
                float v = clampF((v1 * 0.7f + v2 * 0.3f) * ampGain, 0f, 1f);
                float r = baseR * (0.82f + 0.36f * v);
                float centerOff = minCenterOff + v * (maxH - minCenterOff);
                if (centerOff < r) centerOff = r;
                if (centerOff > maxH - r) centerOff = Math.max(r, maxH - r);
                float cx = b.left + t * span;
                float cy = b.baseY + b.dir * centerOff;

                int coreCol = lerpColor(c0, c1, v);
                // Soft outer glow halo
                pGlow.setColor(withAlpha(coreCol, 38));
                c.drawCircle(cx, cy, r * 2.1f, pGlow);
                // Solid bright orb body
                pBar.setColor(withAlpha(coreCol, 200));
                c.drawCircle(cx, cy, r, pBar);
                // Tiny specular highlight for bubble-like depth
                pGlow.setColor(0x66FFFFFF);
                c.drawCircle(cx - r * 0.32f, cy - r * 0.32f, Math.max(1f, r * 0.28f), pGlow);
            }
        }

        /** LED方格频谱：一列列分段方块按能量点亮，未点亮的格子留暗色底纹，阶梯跳段感极强。 */
        private void drawLedMatrix(Canvas c, Band b, int rMode, float amp) {
            final int count = 22;
            float maxH = b.maxH;
            float pitch = (b.right - b.left) / count;
            float bw = clampF(pitch * 0.66f, dp(3.0f), dp(8.0f));
            float r = Math.min(dp(1.3f), bw * 0.3f);
            float gap = dp(2.2f);
            // Choose segment count so each LED block stays a chunky square-ish tile (4..12 segments)
            int segs = Math.round(maxH / dp(6.2f));
            if (segs < 4) segs = 4;
            if (segs > 12) segs = 12;
            float segH = (maxH - (segs - 1) * gap) / segs;
            if (segH < dp(1.4f)) segH = dp(1.4f);

            float ampGain = clampF(amp, 0.5f, 2.5f);
            pBar.setShader(null);

            for (int i = 0; i < count; i++) {
                float t = i / (float) (count - 1);
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * ampGain * (1.10f - 0.15f * t), 0f, 1f);
                int lit = Math.round(v * segs);
                if (v > 0.04f && lit < 1) lit = 1;
                float left = b.left + t * (b.right - b.left - bw);
                // Recompute exact inset so first col left = b.left and last col right = b.right
                float step = (b.right - b.left - bw) / (count - 1);
                left = b.left + step * i;

                for (int s = 0; s < segs; s++) {
                    // s=0 sits nearest the progress bar baseline
                    float dist = s * (segH + gap);
                    float top = b.dir < 0 ? (b.baseY - dist - segH) : (b.baseY + dist);
                    float bot = top + segH;
                    if (s < lit) {
                        int col = lerpColor(c0, c1, s / (float) Math.max(1, segs - 1));
                        pBar.setColor(withAlpha(col, 188));
                    } else {
                        pBar.setColor(withAlpha(c0, 22));
                    }
                    c.drawRoundRect(left, top, left + bw, bot, r, r, pBar);
                }
            }
        }

        private void buildOpenCurve(Path path, float[] xs, float[] ys, int n) {
            path.reset();
            path.moveTo(xs[0], ys[0]);
            for (int i = 1; i < n - 1; i++) {
                float mx = (xs[i] + xs[i + 1]) * 0.5f;
                float my = (ys[i] + ys[i + 1]) * 0.5f;
                path.quadTo(xs[i], ys[i], mx, my);
            }
            path.lineTo(xs[n - 1], ys[n - 1]);
        }
    }

    private static final float[] sRawBands = new float[NB];
}
