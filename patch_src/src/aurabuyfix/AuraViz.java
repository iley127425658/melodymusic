package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.SweepGradient;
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
    private static final String[] STYLE_NAMES = {"圆角柱律动", "LED方格频谱", "环形律动", "粒子流体", "曲线波形"};

    private static volatile int sPosMode = 0;
    private static volatile int sAmpPct = 100;
    private static volatile int sRenderMode = 0;
    private static volatile int sStyleMode = 4;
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
    private static volatile int sTargetBase = 0xFF3B82F6;
    private static volatile int sTargetMid = 0xFF62B6F6;
    private static volatile int sTargetTip = 0xFF9CE0FF;
    private static final String KEY_STYLE_V2 = "style_v2";
    private static final String KEY_STYLE_V3 = "style_v3";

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
                    sPosMode = 0;
                    sAmpPct = 100; // amplitude slider removed; fixed strong internal gain
                    sRenderMode = clamp(sp.getInt(KEY_RENDER, 0), 0, 2);
                    if (!sp.getBoolean(KEY_STYLE_V3, false)) {
                        boolean hadV2 = sp.getBoolean(KEY_STYLE_V2, false);
                        int oldSt = sp.getInt(KEY_STYLE, 4);
                        int nvSt;
                        if (!sp.contains(KEY_STYLE)) {
                            nvSt = 4;
                        } else if (hadV2) {
                            // b5 6-style indices: 0柱 1LED 2环形 3唱片 4粒子流体 5曲线波形
                            if (oldSt == 0) nvSt = 0;
                            else if (oldSt == 1) nvSt = 1;
                            else if (oldSt == 2) nvSt = 2;
                            else if (oldSt == 4) nvSt = 3;
                            else nvSt = 4; // 唱片式(3)或旧5 -> 曲线波形(4)
                        } else {
                            // 更早 4-style indices: 0柱 1丝绸 2光点 3LED
                            if (oldSt == 0) nvSt = 0;
                            else if (oldSt == 3) nvSt = 1;
                            else nvSt = 4;
                        }
                        sp.edit().putInt(KEY_STYLE, nvSt).putBoolean(KEY_STYLE_V2, true).putBoolean(KEY_STYLE_V3, true).apply();
                        sStyleMode = nvSt;
                    } else {
                        sStyleMode = clamp(sp.getInt(KEY_STYLE, 4), 0, STYLE_NAMES.length - 1);
                    }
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

    private static float lerpF(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static float[] rgbToHsl(int color) {
        float r = ((color >> 16) & 255) / 255f;
        float g = ((color >> 8) & 255) / 255f;
        float b = (color & 255) / 255f;
        float max = Math.max(r, Math.max(g, b));
        float min = Math.min(r, Math.min(g, b));
        float h = 0f, s = 0f, l = (max + min) / 2f;
        if (max != min) {
            float d = max - min;
            s = l > 0.5f ? d / (2f - max - min) : d / (max + min);
            if (max == r) h = (g - b) / d + (g < b ? 6f : 0f);
            else if (max == g) h = (b - r) / d + 2f;
            else h = (r - g) / d + 4f;
            h *= 60f;
        }
        return new float[]{h, s, l};
    }

    private static float hue2rgb(float p, float q, float t) {
        if (t < 0f) t += 1f;
        if (t > 1f) t -= 1f;
        if (t < 1f / 6f) return p + (q - p) * 6f * t;
        if (t < 0.5f) return q;
        if (t < 2f / 3f) return p + (q - p) * (2f / 3f - t) * 6f;
        return p;
    }

    private static int hslToRgb(float hDeg, float s, float l) {
        float h = (hDeg % 360f) / 360f;
        if (h < 0f) h += 1f;
        s = clampF(s, 0f, 1f);
        l = clampF(l, 0f, 1f);
        if (s < 0.0001f) {
            int v = Math.round(l * 255f);
            return Color.rgb(v, v, v);
        }
        float q = l < 0.5f ? l * (1f + s) : (l + s - l * s);
        float p = 2f * l - q;
        int r = Math.round(hue2rgb(p, q, h + 1f / 3f) * 255f);
        int g = Math.round(hue2rgb(p, q, h) * 255f);
        int b = Math.round(hue2rgb(p, q, h - 1f / 3f) * 255f);
        return Color.rgb(clamp(r, 0, 255), clamp(g, 0, 255), clamp(b, 0, 255));
    }

    private static int lerpHsl(int c1, int c2, float t) {
        if (t <= 0f) return c1 | 0xFF000000;
        if (t >= 1f) return c2 | 0xFF000000;
        float[] a = rgbToHsl(c1);
        float[] b = rgbToHsl(c2);
        float dh = b[0] - a[0];
        if (dh > 180f) dh -= 360f;
        if (dh < -180f) dh += 360f;
        return hslToRgb(a[0] + dh * t, lerpF(a[1], b[1], t), lerpF(a[2], b[2], t));
    }

    private static float lumOf(int c) {
        return (0.299f * ((c >> 16) & 255) + 0.587f * ((c >> 8) & 255) + 0.114f * (c & 255)) / 255f;
    }

    private static int[] makeCoverTrio(int primary, int accent) {
        float[] ph = rgbToHsl(primary);
        float[] ah = rgbToHsl(accent);
        float dh = Math.abs(ph[0] - ah[0]);
        dh = Math.min(dh, 360f - dh);
        if (dh < 35f || ah[1] < 0.12f) {
            ah[0] = (ph[0] + 150f) % 360f;
            ah[1] = Math.max(ah[1], 0.55f);
        }
        int base = hslToRgb(ph[0], clampF(ph[1], 0.55f, 0.95f), clampF(ph[2] * 0.78f, 0.26f, 0.52f));
        int mid = hslToRgb(ph[0], clampF(ph[1], 0.55f, 0.95f), clampF(ph[2], 0.46f, 0.64f));
        int tip = hslToRgb(ah[0], clampF(ah[1], 0.60f, 0.95f), clampF(ah[2] * 1.08f + 0.08f, 0.62f, 0.82f));
        return new int[]{base, mid, tip};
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
        private final float[] auxX = new float[40];
        private final float[] auxYA = new float[40];
        private final float[] auxYB = new float[40];
        private final float[] mapPts = new float[4];

        private int colA = DEFAULT_COL_A;
        private int colB = DEFAULT_COL_B;
        private int c0 = DEFAULT_COL_A;
        private int c1 = DEFAULT_COL_B;
        private int colB0 = 0xFF3B82F6, colBM = 0xFF62B6F6, colBT = 0xFF9CE0FF;
        private boolean sTrioInit;
        private float coverLum = 0.45f, glowBoost, darken, targetGlow, targetDark;
        private float lastDt = 0.016f, nowSec, spinDeg;
        private final Matrix shaderMat = new Matrix();
        private final java.util.Random pRnd = new java.util.Random();
        private final float[] vinSin = new float[32], vinCos = new float[32];
        private Shader ringSw; private int rswB, rswM, rswT; private float rswX, rswY, rswRot;
        private Shader vinDiscG; private int vdgA, vdgB; private float vdgX, vdgY, vdgR;
        private Shader vinSheen; private float vshX, vshY;
        private Shader ribG1, ribG2; private int ribB, ribM, ribT; private float ribY0, ribY1;
        private Shader ribLineG; private int ribLB, ribLM, ribLT; private float ribLX0, ribLX1;
        private Shader waveLineG; private int wlgB, wlgT, wlgA; private float wlgX0, wlgX1;
        private Shader waveFillG; private int wfgC; private float wfgY0, wfgY1;
        private float phase = 0f;
        private float chainSpin = 0f;
        private float aurPh1 = 0f, aurPh2 = 0f, aurPh3 = 0f;
        private final float[] aurX = new float[33];
        private final float[] aurY1 = new float[33];
        private final float[] aurY2 = new float[33];
        private final float[] aurY3 = new float[33];
        private final Path aurP1 = new Path(), aurP2 = new Path(), aurP3 = new Path();
        private final Path aurF1 = new Path(), aurF2 = new Path(), aurF3 = new Path();
        private LinearGradient aurG1, aurG2, aurG3;
        private int aurG1C = -1, aurG2C = -1, aurG3C = -1;
        private float aurG1Y0 = -999f, aurG1Y1 = -999f, aurG2Y0 = -999f, aurG2Y1 = -999f, aurG3Y0 = -999f, aurG3Y1 = -999f;

        private float activity = 0.0f;
        private View sCvView;

        // Band geometry: baseline Y, max bar height, direction (-1 up, +1 down), left/right
        private static final class Band {
            float left, right, baseY, maxH, dir;
            LinearGradient grad;
            float gL = -1f, gR = -1f, gT = -1f, gB = -1f;
            int gC0, gC1, gCM;
            final float[] peak = new float[32];
            final float[] hold = new float[48];
            final float[] px = new float[80];
            final float[] py = new float[80];
            final float[] pvx = new float[80];
            final float[] pvy = new float[80];
            final float[] plife = new float[80];
            final float[] pmax = new float[80];
            final float[] pseed = new float[80];
            boolean pinited;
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
            for (int i = 0; i < 32; i++) {
                double a = -Math.PI / 2.0 + 2.0 * Math.PI * i / 32.0;
                this.vinCos[i] = (float) Math.cos(a);
                this.vinSin[i] = (float) Math.sin(a);
            }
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
                AuraViz.ensureAudioRefl();
                if (mAudioTickCover != null) mAudioTickCover.invoke(null, new Object[0]);
                if (fAudioColA != null) sTargetColA = fAudioColA.getInt(null);
                if (fAudioColB != null) sTargetColB = fAudioColB.getInt(null);
            } catch (Throwable ignored) {
            }
            boolean coverOk = !(sTargetColA == DEFAULT_COL_A || sTargetColB == DEFAULT_COL_B);
            if (coverOk) {
                int[] trio = AuraViz.makeCoverTrio(sTargetColA, sTargetColB);
                sTargetBase = trio[0];
                sTargetMid = trio[1];
                sTargetTip = trio[2];
                coverLum = lumOf(sTargetColA);
            }
            int tgB = sTargetBase, tgM = sTargetMid, tgT = sTargetTip;
            if (sRenderMode == 1) {
                tgB = 0xFF0E8F5B; tgM = 0xFF31C27C; tgT = 0xFF7CF7D0;
            } else if (sRenderMode == 2) {
                tgB = 0xFFDCEBFF; tgM = 0xFFF4F9FF; tgT = 0xFFFFFFFF;
            }
            float k = 1f - (float) Math.exp(-dt / 0.18f);
            if (!sTrioInit) {
                colB0 = tgB; colBM = tgM; colBT = tgT;
                sTrioInit = true;
            } else {
                colB0 = lerpHsl(colB0, tgB, k);
                colBM = lerpHsl(colBM, tgM, k);
                colBT = lerpHsl(colBT, tgT, k);
            }
            if (coverLum < 0.42f) {
                targetGlow = clampF((0.42f - coverLum) / 0.24f, 0f, 1f);
                targetDark = 0f;
            } else if (coverLum > 0.72f) {
                targetDark = clampF((coverLum - 0.72f) / 0.23f, 0f, 1f);
                targetGlow = 0f;
            } else {
                targetGlow = 0f;
                targetDark = 0f;
            }
            float ka = Math.min(1f, dt * 4f);
            glowBoost += (targetGlow - glowBoost) * ka;
            darken += (targetDark - darken) * ka;
            colA = colB0;
            colB = colBT;
            c0 = withAlpha(colMid(), 140);
            c1 = withAlpha(colTip(), 150);
        }

        private int colBase() { return adaptC(colB0, 0); }
        private int colMid() { return adaptC(colBM, 1); }
        private int colTip() { return adaptC(colBT, 2); }

        private int adaptC(int c, int role) {
            if (glowBoost < 0.01f && darken < 0.01f) return c | 0xFF000000;
            float[] hsl = rgbToHsl(c);
            float l = hsl[2];
            if (glowBoost > 0f) {
                if (role == 0) l = lerpF(l, 0.52f, glowBoost * 0.55f);
                else if (role == 1) l = lerpF(l, 0.66f, glowBoost * 0.40f);
                else l = lerpF(l, 0.86f, glowBoost);
            }
            if (darken > 0f) {
                if (role == 2) l = lerpF(l, 0.72f, darken * 0.5f);
                else l = l * (1f - 0.22f * darken);
            }
            hsl[2] = clampF(l, 0.10f, 0.94f);
            return hslToRgb(hsl[0], hsl[1], hsl[2]);
        }

        private int alphaSolid() {
            return clamp(Math.round(225f + glowBoost * 22f - darken * 38f), 170, 250);
        }

        private int alphaBar() {
            int a = sRenderMode == 2 ? 120 : 152;
            a += Math.round(glowBoost * 46f - darken * 28f);
            return clamp(a, 110, 205);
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
                if (!VisibilityGate.allowForAmbientView(this)) {
                    lastFrameMs = now;
                    if (isAttachedToWindow() && isOnFast()) postInvalidateDelayed(450L);
                    return;
                }
                float dt = lastFrameMs == 0L ? 0.016f : Math.min(0.05f, Math.max(0.001f, (now - lastFrameMs) / 1000.0f));
                lastFrameMs = now;

                tickColors(dt);
                this.lastDt = Math.min(dt, 0.05f);
                this.nowSec = now / 1000.0f;
                if (isAudioFresh()) this.spinDeg = (this.spinDeg + this.lastDt * 80.0f) % 360.0f;
                if (isAudioFresh()) this.chainSpin = (this.chainSpin + this.lastDt * 38.0f) % 360.0f;
                stepAudio(dt, this.nowSec);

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

        private void ensureBarGrad(Band b, float y0, float y1, int topC, int midC, int botC) {
            float gy0 = Math.min(y0, y1), gy1 = Math.max(y0, y1);
            if (gy1 - gy0 < 1f) gy1 = gy0 + 1f;
            if (b.grad != null && b.gL == b.left && b.gR == b.right
                    && Math.abs(b.gT - y0) < 0.5f && Math.abs(b.gB - y1) < 0.5f
                    && b.gC0 == topC && b.gCM == midC && b.gC1 == botC) return;
            b.grad = new LinearGradient(0f, gy0, 0f, gy1, new int[]{topC, midC, botC},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
            b.gL = b.left; b.gR = b.right; b.gT = y0; b.gB = y1;
            b.gC0 = topC; b.gCM = midC; b.gC1 = botC;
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
                    drawLedMatrix(c, b, rMode, amp);
                    break;
                case 2:
                    drawRingChain(c, b, rMode, amp);
                    break;
                case 3:
                    drawAuroraDust(c, b, rMode, amp);
                    break;
                case 4:
                    drawCurveWave(c, b, rMode, amp);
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
            float innerW = b.right - b.left;
            float pitch = innerW / count;
            float bw = clampF(pitch * 0.56f, dp(3.0f), dp(6.5f));
            float radius = Math.min(bw * 0.5f, dp(3.5f));
            float maxH = b.maxH;
            float minH = Math.min(dp(2f), maxH * 0.06f);
            int aSol = alphaSolid();
            int cb = colBase(), cm = colMid(), ct = colTip();
            int baseSoft = withAlpha(cb, Math.round(aSol * 0.52f));
            int topC = b.dir < 0 ? withAlpha(ct, aSol) : baseSoft;
            int midC = withAlpha(cm, aSol);
            int botC = b.dir < 0 ? baseSoft : withAlpha(ct, aSol);
            float gy0 = b.dir < 0 ? b.baseY - maxH : b.baseY;
            float gy1 = b.dir < 0 ? b.baseY : b.baseY + maxH;
            ensureBarGrad(b, gy0, gy1, topC, midC, botC);
            pBar.setStyle(Paint.Style.FILL);
            pBar.setShader(b.grad);

            for (int i = 0; i < count; i++) {
                float t = i / (float) (count - 1);
                float v = sample(dispBands, t * (NB - 1.001f)) * (1.12f - 0.20f * t) * amp * 0.78f;
                v = clampF(v, 0f, 1f);
                hsBuf[i] = minH + v * (maxH - minH);
            }
            for (int i = 0; i < count; i++) {
                hsBuf[i] = hsBuf[Math.max(0, i - 1)] * 0.1f + hsBuf[i] * 0.8f + hsBuf[Math.min(count - 1, i + 1)] * 0.1f;
            }

            float span = innerW - bw;
            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(null);
            float decay = this.lastDt * maxH * 0.9f;
            for (int i = 0; i < count; i++) {
                float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                float h = Math.min(hsBuf[i], maxH);
                float top = b.dir < 0 ? b.baseY - h : b.baseY;
                float bot = b.dir < 0 ? b.baseY : b.baseY + h;
                c.drawRoundRect(cx - bw * 0.5f, top, cx + bw * 0.5f, bot, radius, radius, pBar);
            }
            pBar.setShader(null);

            // Top highlight strip + slow-falling peak glow dot (alpha 35%)
            for (int i = 0; i < count; i++) {
                float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                float h = Math.min(hsBuf[i], maxH);
                if (h > dp(5f)) {
                    float hl0 = b.dir < 0 ? b.baseY - h + dp(0.8f) : b.baseY + h - dp(2.2f);
                    float hl1 = b.dir < 0 ? b.baseY - h + dp(2.2f) : b.baseY + h - dp(0.8f);
                    float hl = cx - bw * 0.5f + dp(1f), hr = cx + bw * 0.5f - dp(1f);
                    if (hr > hl + 1f) {
                        pGlow.setColor(0x2EFFFFFF);
                        c.drawRoundRect(hl, hl0, hr, hl1, dp(0.7f), dp(0.7f), pGlow);
                    }
                }
                float pk = Math.max(h, b.peak[i] - decay);
                if (pk > maxH) pk = maxH;
                b.peak[i] = pk;
                float py = b.baseY + b.dir * Math.min(Math.max(0f, maxH - dp(1.2f)), pk);
                pGlow.setColor(withAlpha(ct, 89));
                c.drawCircle(cx, py, dp(1f), pGlow);
            }
            if (glowBoost > 0.08f) {
                pGlow.setColor(withAlpha(ct, Math.round(glowBoost * 32f)));
                for (int i = 0; i < count; i += 2) {
                    float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                    float py = b.baseY + b.dir * Math.max(0f, hsBuf[i] - dp(2f));
                    c.drawCircle(cx, py, bw * 0.9f, pGlow);
                }
            }
        }


        /**
         * 丝绸流光带（重做）：双层平滑流动的丝缎波带，两端自然收尖无硬切边，
         * 3 段半透明渐变填充 + 边缘柔光 + 一道随时间从左向右扫过的高光流线。
         */
        /** 粒子流体底层丝带：三层三色渐变 + 边缘柔光 + 扫动高光盘（复用缓存 Shader，不逐帧 new）。 */
        

        private void drawAuroraDust(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            if (innerW <= 4f || b.maxH <= 2f) return;
            float maxH = b.maxH, baseY = b.baseY, dir = b.dir, span = innerW;
            float dt = this.lastDt;
            boolean fresh = activity > 0.05f && isAudioFresh();

            // Advance three curtain phases (left/right alternating flow)
            aurPh1 += dt * 0.30f * 6.2831855f;
            aurPh2 -= dt * 0.22f * 6.2831855f;
            aurPh3 += dt * 0.15f * 6.2831855f;

            int cb = colBase(), cm = colMid(), ct = colTip();
            float sum1 = 0f, sum2 = 0f, sum3 = 0f;
            for (int i = 0; i < 33; i++) {
                float t = i / 32f;
                float taper = smooth01(t / 0.10f) * smooth01((1f - t) / 0.10f);
                float v1 = sample(dispBands, t * 0.55f * (NB - 1.001f));
                float v2 = sample(dispBands, (0.15f + 0.70f * t) * (NB - 1.001f));
                float v3 = sample(dispBands, (0.45f + 0.55f * t) * (NB - 1.001f));
                sum1 += v1; sum2 += v2; sum3 += v3;
                float w1 = (float) Math.sin(t * 5.2f - aurPh1) * 0.06f + (float) Math.sin(t * 11f - aurPh1 * 1.3f) * 0.025f;
                float w2 = (float) Math.sin(t * 6.4f - aurPh2 + 1.3f) * 0.05f;
                float w3 = (float) Math.sin(t * 8.2f - aurPh3 + 2.5f) * 0.04f;
                float h1 = maxH * clampF(0.16f + v1 * 0.74f * amp * 0.85f + w1, 0.04f, 0.88f) * taper;
                float h2 = maxH * clampF(0.13f + v2 * 0.56f * amp * 0.85f + w2, 0.03f, 0.72f) * taper;
                float h3 = maxH * clampF(0.10f + v3 * 0.44f * amp * 0.85f + w3, 0.02f, 0.56f) * taper;
                aurX[i] = b.left + t * span;
                aurY1[i] = baseY + dir * h1;
                aurY2[i] = baseY + dir * h2;
                aurY3[i] = baseY + dir * h3;
            }
            float lv1 = sum1 / 33f, lv2 = sum2 / 33f, lv3 = sum3 / 33f;
            float yOut = baseY + dir * maxH * 0.95f;

            // Curtain fill gradients (rebuilt only on color/geometry change)
            int ca1 = Math.round(115f * (0.55f + 0.45f * lv1)) + (rMode == 2 ? 20 : 0);
            int ca2 = Math.round(148f * (0.55f + 0.45f * lv2)) + (rMode == 2 ? 20 : 0);
            int ca3 = Math.round(184f * (0.55f + 0.45f * lv3)) + (rMode == 2 ? 15 : 0);
            ca1 = clamp(ca1, 30, 190); ca2 = clamp(ca2, 40, 220); ca3 = clamp(ca3, 50, 240);
            int pack1 = withAlpha(cb, ca1), pack2 = withAlpha(cm, ca2), pack3 = withAlpha(ct, ca3);
            if (aurG1 == null || aurG1C != pack1 || aurG1Y0 != yOut || aurG1Y1 != baseY) {
                aurG1 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack1, withAlpha(cb, ca1 / 3), withAlpha(cb, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG1C = pack1; aurG1Y0 = yOut; aurG1Y1 = baseY;
            }
            if (aurG2 == null || aurG2C != pack2 || aurG2Y0 != yOut || aurG2Y1 != baseY) {
                aurG2 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack2, withAlpha(cm, ca2 / 3), withAlpha(cm, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG2C = pack2; aurG2Y0 = yOut; aurG2Y1 = baseY;
            }
            if (aurG3 == null || aurG3C != pack3 || aurG3Y0 != yOut || aurG3Y1 != baseY) {
                aurG3 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack3, withAlpha(ct, ca3 / 3), withAlpha(ct, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG3C = pack3; aurG3Y0 = yOut; aurG3Y1 = baseY;
            }

            buildOpenCurve(aurP1, aurX, aurY1, 33);
            buildOpenCurve(aurP2, aurX, aurY2, 33);
            buildOpenCurve(aurP3, aurX, aurY3, 33);

            buildCurtainFill(aurF1, aurY1, b);
            buildCurtainFill(aurF2, aurY2, b);
            buildCurtainFill(aurF3, aurY3, b);
            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(aurG1);
            c.drawPath(aurF1, pFill);
            pFill.setShader(aurG2);
            c.drawPath(aurF2, pFill);
            pFill.setShader(aurG3);
            c.drawPath(aurF3, pFill);
            pFill.setShader(null);

            // L3 glow underlay when dark cover
            pLine.setShader(null);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            if (glowBoost > 0.02f) {
                pLine.setStrokeWidth(dp(6f));
                pLine.setColor(withAlpha(ct, Math.round(glowBoost * 46f)));
                c.drawPath(aurP3, pLine);
            }

            // Crest silk edge strokes 1.2dp, alpha ~25%
            pLine.setStrokeWidth(dp(1.2f));
            pLine.setColor(withAlpha(cb, Math.round(64f * (0.6f + 0.4f * lv1))));
            c.drawPath(aurP1, pLine);
            pLine.setColor(withAlpha(cm, Math.round(72f * (0.6f + 0.4f * lv2))));
            c.drawPath(aurP2, pLine);
            pLine.setColor(withAlpha(ct, Math.round(84f * (0.6f + 0.4f * lv3))));
            c.drawPath(aurP3, pLine);

            // Star dust particles (80 preallocated slots, ~56 live on screen)
            if (!b.pinited) {
                for (int i = 0; i < 80; i++) {
                    b.pseed[i] = pRnd.nextFloat();
                    b.pmax[i] = 1.4f + pRnd.nextFloat() * 1.4f;
                    float u = pRnd.nextFloat();
                    b.px[i] = b.left + u * span;
                    b.py[i] = interp33(aurY2, u);
                    b.plife[i] = i < 56 ? (pRnd.nextFloat() * b.pmax[i] * 0.9f) : (b.pmax[i] + 1f);
                }
                b.pinited = true;
            }

            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(null);
            float speedMul = fresh ? 1f : 0.15f;
            float edgeTop = dir < 0 ? (baseY - maxH) : baseY;
            float edgeBot = dir < 0 ? baseY : (baseY + maxH);

            for (int i = 0; i < 80; i++) {
                b.plife[i] += dt;
                float uLife = b.plife[i] / b.pmax[i];
                float tPos = clampF((b.px[i] - b.left) / span, 0.01f, 0.99f);
                float yL = interp33(aurY2, Math.max(0f, tPos - 0.04f));
                float yR = interp33(aurY2, Math.min(1f, tPos + 0.04f));
                float slope = (yR - yL) / Math.max(1f, 0.08f * span);
                float len = (float) Math.sqrt(1f + slope * slope);
                float localLevel = sample(smoothB, tPos * (NB - 1.001f));
                float spd = dp(14f + 26f * localLevel) * speedMul;
                float vx = (1f / len) * spd + (pRnd.nextFloat() - 0.5f) * dp(8f);
                float vy = (slope / len) * spd + (pRnd.nextFloat() - 0.5f) * dp(8f);
                b.px[i] += vx * dt;
                b.py[i] += vy * dt;

                boolean dead = (uLife >= 1f) || (b.px[i] < b.left - dp(2f)) || (b.px[i] > b.right + dp(2f));
                if (dead) {
                    if (fresh && i < 56) {
                        b.pseed[i] = pRnd.nextFloat();
                        b.pmax[i] = 1.4f + pRnd.nextFloat() * 1.4f;
                        b.plife[i] = 0f;
                        uLife = 0f;
                        float ux = pRnd.nextFloat();
                        b.px[i] = b.left + ux * span;
                        b.py[i] = interp33(aurY2, ux) - dir * pRnd.nextFloat() * dp(4f);
                    } else {
                        b.plife[i] = b.pmax[i];
                        continue;
                    }
                }
                uLife = clampF(uLife, 0f, 1f);
                float seed = b.pseed[i];
                float twinkle = 0.62f + 0.38f * (float) Math.sin(nowSec * (2f + 3f * seed) + seed * 20f);
                float baseA = 115f + 100f * seed + (glowBoost > 0.02f ? 25f : 0f);
                float aF = baseA * (float) Math.sin(Math.PI * uLife) * twinkle;
                // edge fade near clip bounds
                float d1 = Math.abs(b.py[i] - edgeTop), d2 = Math.abs(b.py[i] - edgeBot);
                float minEdge = Math.min(d1, d2);
                if (minEdge < dp(5f)) aF *= (0.6f + 0.4f * (minEdge / Math.max(1f, dp(5f))));
                int al = clamp((int) aF, 0, 235);
                if (al <= 3) continue;

                int pcol = lerpColor(cm, ct, seed);
                float pr = dp(0.9f + 1.1f * seed);

                // trailing dot (behind flow direction, ~1.5dp offset, radius 1.2dp, alpha*0.35)
                float tx = b.px[i] - vx * 0.045f, ty = b.py[i] - vy * 0.045f;
                pGlow.setColor(withAlpha(pcol, Math.round(al * 0.35f)));
                c.drawCircle(tx, ty, dp(1.2f), pGlow);

                if (i % 8 == 0) {
                    // starburst particle: 2.2dp dot + 5dp cross rays (0.9dp line width)
                    pGlow.setColor(withAlpha(pcol, al));
                    c.drawCircle(b.px[i], b.py[i], dp(2.2f), pGlow);
                    pLine.setStyle(Paint.Style.STROKE);
                    pLine.setStrokeWidth(dp(0.9f));
                    pLine.setColor(withAlpha(pcol, al));
                    float ray = dp(2.5f);
                    c.drawLine(b.px[i] - ray, b.py[i], b.px[i] + ray, b.py[i], pLine);
                    c.drawLine(b.px[i], b.py[i] - ray, b.px[i], b.py[i] + ray, pLine);
                    pGlow.setStyle(Paint.Style.FILL);
                } else {
                    pGlow.setColor(withAlpha(pcol, al));
                    c.drawCircle(b.px[i], b.py[i], pr, pGlow);
                }
            }
        }

        private void buildCurtainFill(Path dst, float[] ys, Band b) {
            dst.reset();
            dst.moveTo(aurX[0], ys[0]);
            for (int i = 1; i < 33; i++) dst.lineTo(aurX[i], ys[i]);
            dst.lineTo(aurX[32], b.baseY);
            dst.lineTo(aurX[0], b.baseY);
            dst.close();
        }

        private static float interp33(float[] arr, float t) {
            if (t <= 0f) return arr[0];
            if (t >= 1f) return arr[32];
            float f = t * 32f;
            int i = (int) f;
            float r = f - i;
            return arr[i] + (arr[i + 1] - arr[i]) * r;
        }


        private static float smooth01(float x) {
            if (x <= 0f) return 0f;
            if (x >= 1f) return 1f;
            return x * x * (3f - 2f * x);
        }

        /** 跳跃光点阵：无柱子无连线，18 颗发光圆珠随频段上下跳动并改变大小。 */
        

        private void drawRingChain(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            if (innerW <= 4f || b.maxH <= 2f) return;
            float maxH = b.maxH, baseY = b.baseY, dir = b.dir;
            int N = clamp((int) Math.floor(innerW / (maxH * 0.52f)), 5, 12);
            float rBase = maxH * 0.30f;
            float yMid = baseY + dir * maxH * 0.50f;
            float maxR = maxH * 0.32f;
            int colB = colBase(), colM = colMid(), colT = colTip();
            boolean fresh = isAudioFresh();
            float spinBase = fresh ? this.chainSpin : (this.chainSpin);

            pLine.setShader(null);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pGlow.setShader(null);
            pGlow.setStyle(Paint.Style.FILL);

            for (int i = 0; i < N; i++) {
                float t = i / (float) Math.max(1, N - 1);
                float xi = b.left + innerW * (i + 0.5f) / N;
                float yi = yMid + (i % 2 == 0 ? 1f : -1f) * dir * maxH * 0.14f;
                float vi = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.85f, 0f, 1f);
                float ri = rBase * (0.55f + 0.55f * vi);
                if (ri > maxR) ri = maxR;
                float wave = 0.72f + 0.28f * (float) Math.sin(t * 6.2831855f * 1.5f - nowSec * 2.4f);
                int ringCol = trioLerp(colB, colM, colT, t);
                int brightCol = lerpColor(colT, 0xFFFFFFFF, 0.20f);

                // 1. interlock dark backing stroke (cuts into previous ring at overlap)
                pLine.setStrokeWidth(dp(5f));
                pLine.setColor(0x6B0B0B0D);
                c.drawCircle(xi, yi, ri, pLine);

                // 2. main ring (alpha ~85% * brightness wave)
                int ma = clamp(Math.round(217f * wave), 70, 235);
                pLine.setStrokeWidth(dp(2.4f));
                pLine.setColor(withAlpha(ringCol, ma));
                c.drawCircle(xi, yi, ri, pLine);

                // 3. self-rotating bright arc (120 deg sweep, staggered per ring)
                pLine.setStrokeWidth(dp(2.4f));
                pLine.setColor(withAlpha(brightCol, Math.min(255, Math.round(ma * 1.1f))));
                float spin = (spinBase + i * 53f) % 360f;
                c.drawArc(xi - ri, yi - ri, xi + ri, yi + ri, spin, 120f, false, pLine);

                // 4. inner echo ring r*0.72, 1dp, alpha 22%
                pLine.setStrokeWidth(dp(1f));
                pLine.setColor(withAlpha(ringCol, Math.round(ma * 0.26f)));
                c.drawCircle(xi, yi, ri * 0.72f, pLine);

                // 5. center dot + glow halo
                float dotR = dp(1.4f + 1.6f * vi);
                pGlow.setColor(withAlpha(colT, Math.round(ma * 0.30f)));
                c.drawCircle(xi, yi, dotR + dp(3f), pGlow);
                pGlow.setColor(withAlpha(colT, Math.min(255, Math.round(ma * 1.15f))));
                c.drawCircle(xi, yi, dotR, pGlow);
            }

            if (glowBoost > 0.08f) {
                pGlow.setColor(withAlpha(colT, Math.round(glowBoost * 22f)));
                for (int i = 0; i < N; i++) {
                    float xi = b.left + innerW * (i + 0.5f) / N;
                    float yi = yMid + (i % 2 == 0 ? 1f : -1f) * dir * maxH * 0.14f;
                    c.drawCircle(xi, yi, maxR + dp(4f), pGlow);
                }
            }
        }

        private static int trioLerp(int cb, int cm, int ct, float t) {
            if (t <= 0f) return cb;
            if (t >= 1f) return ct;
            return t < 0.5f ? lerpColor(cb, cm, t * 2f) : lerpColor(cm, ct, (t - 0.5f) * 2f);
        }

        

        private void drawCurveWave(Canvas c, Band b, int rMode, float amp) {
            final int n = 33;
            float innerW = b.right - b.left;
            if (innerW <= 4f) return;
            int cb = colBase(), cm = colMid(), ct = colTip();
            float baseY = b.baseY, dir = b.dir, maxH = b.maxH;
            for (int i = 0; i < n; i++) {
                float t = i / (float) (n - 1);
                float taper = smooth01(t / 0.06f) * smooth01((1f - t) / 0.06f);
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.72f, 0f, 1f);
                float vA = clampF(sample(dispBands, t * (NB - 1.001f) + 1.5f) * amp * 0.72f * 0.62f, 0f, 1f);
                float vB = clampF((1f - sample(dispBands, (1f - t) * (NB - 1.001f))) * 0.38f, 0f, 1f);
                ptsX[i] = b.left + t * innerW;
                ptsU[i] = baseY + dir * (v * maxH * 0.86f * taper);
                auxX[i] = ptsX[i] + (float) Math.sin(this.nowSec * 1.6f) * dp(4f) * (float) Math.sin(Math.PI * t);
                auxYA[i] = baseY + dir * (vA * maxH * 0.86f * taper);
                auxYB[i] = baseY + dir * (vB * maxH * 0.86f * taper);
            }
            buildOpenCurve(pathMain, ptsX, ptsU, n);
            pathFill.reset();
            pathFill.set(pathMain);
            pathFill.lineTo(ptsX[n - 1], baseY);
            pathFill.lineTo(ptsX[0], baseY);
            pathFill.close();

            float gy0 = baseY - dir * maxH;
            if (waveFillG == null || wfgC != cm || wfgY0 != gy0 || wfgY1 != baseY) {
                waveFillG = new LinearGradient(0f, gy0, 0f, baseY,
                        new int[]{withAlpha(cm, 0x38), withAlpha(cm, 0x1F)},
                        new float[]{0f, 1f}, Shader.TileMode.CLAMP);
                wfgC = cm; wfgY0 = gy0; wfgY1 = baseY;
            }
            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(waveFillG);
            c.drawPath(pathFill, pFill);
            pFill.setShader(null);

            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pLine.setStrokeJoin(Paint.Join.ROUND);
            pLine.setShader(null);
            pLine.setAlpha(255);

            buildOpenCurve(pathEcho, auxX, auxYB, n);
            pLine.setStrokeWidth(dp(1f));
            pLine.setColor(withAlpha(cb, 97));
            c.drawPath(pathEcho, pLine);

            buildOpenCurve(pathEcho, auxX, auxYA, n);
            pLine.setStrokeWidth(dp(1.4f));
            pLine.setColor(withAlpha(cm, 153));
            c.drawPath(pathEcho, pLine);

            if (glowBoost > 0.05f) {
                pGlow.setStyle(Paint.Style.STROKE);
                pGlow.setStrokeCap(Paint.Cap.ROUND);
                pGlow.setStrokeJoin(Paint.Join.ROUND);
                pGlow.setShader(null);
                pGlow.setStrokeWidth(dp(6.5f));
                pGlow.setColor(withAlpha(ct, Math.round(glowBoost * 44f)));
                c.drawPath(pathMain, pGlow);
            }

            if (waveLineG == null || wlgB != cb || wlgT != ct || wlgX0 != b.left || wlgX1 != b.right) {
                waveLineG = new LinearGradient(b.left, 0f, b.right, 0f,
                        new int[]{cb, ct, cb}, new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
                wlgB = cb; wlgT = ct; wlgX0 = b.left; wlgX1 = b.right;
            }
            pLine.setStrokeWidth(dp(2.4f));
            pLine.setShader(waveLineG);
            pLine.setAlpha(alphaSolid());
            c.drawPath(pathMain, pLine);
            pLine.setShader(null);
            pLine.setAlpha(255);
        }


        /** LED方格频谱：一列列分段方块按能量点亮，未点亮的格子留暗色底纹，阶梯跳段感极强。 */
        /** LED方格频谱：20~44 列 x 14 格，亮暗底格 + 慢衰减峰值拖尾，逐行三色取色。 */
        private void drawLedMatrix(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            int count = clamp(Math.round(innerW / dp(12f)), 20, 44);
            final int segs = 14;
            float segH = dp(4f), gap = dp(1.5f);
            float totH = segs * segH + (segs - 1) * gap;
            if (totH > b.maxH) {
                float sc = (b.maxH - dp(0.5f)) / totH;
                if (sc < 0.25f) sc = 0.25f;
                segH *= sc; gap *= sc;
            }
            float step = innerW / count;
            float bw = Math.min(step * 0.70f, segH * 1.15f);
            if (bw < dp(1.8f)) bw = dp(1.8f);
            float r = Math.min(dp(1f), bw * 0.3f);
            int litA = clamp(Math.round(212 + glowBoost * 23 - darken * 22), 190, 235);
            int cB = colBase(), cM = colMid(), cT = colTip();
            int bgA = sRenderMode == 2 ? 30 : 28;
            pBar.setStyle(Paint.Style.FILL);
            pBar.setShader(null);
            pBar.setAlpha(255);

            for (int i = 0; i < count; i++) {
                float t = i / (float) Math.max(1, count - 1);
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.82f, 0f, 1f);
                float litF = v * segs;
                int lit = (int) litF;
                float rem = litF - lit;
                float hold = Math.max(litF, b.hold[i] - lastDt * 15f);
                if (hold > segs) hold = segs;
                b.hold[i] = hold;

                float left = b.left + i * step + (step - bw) * 0.5f;
                for (int s = 0; s < segs; s++) {
                    float dist = s * (segH + gap);
                    float top = b.dir < 0 ? (b.baseY - dist - segH) : (b.baseY + dist);
                    float bot = top + segH;
                    float rt = left + bw;
                    if (s < lit || (s == lit && rem > 0.2f)) {
                        float strength = s < lit ? (1f - 0.15f * (s / (float) segs)) : (rem - 0.2f) / 0.8f;
                        int col = s < segs / 2 ? lerpColor(cB, cM, s / (float) (segs / 2 - 1))
                                : lerpColor(cM, cT, (s - segs / 2) / (float) (segs - segs / 2 - 1));
                        if (s == lit - 1) col = lerpColor(col, 0xFFFFFFFF, 0.22f);
                        pBar.setColor(withAlpha(col, Math.round(litA * strength)));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    } else if (s < hold) {
                        int col = s < segs / 2 ? lerpColor(cB, cM, s / (float) (segs / 2 - 1))
                                : lerpColor(cM, cT, (s - segs / 2) / (float) (segs - segs / 2 - 1));
                        float hf = (hold - s) / Math.max(1f, hold - litF + 0.001f);
                        pBar.setColor(withAlpha(col, Math.round(litA * 0.55f * clampF(hf, 0.25f, 1f))));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    } else {
                        pBar.setColor(withAlpha(cM, bgA));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    }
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
