package aurabuyfix;

import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.util.WeakHashMap;

/**
 * Vocal separation FIFO output guard (v4 monotonic-timeline aligned build).
 * External signatures preserved exactly:
 *   emitSafe(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V
 *   markGoodBlock(Ljava/lang/Object;)V
 *   markUnprimed(Ljava/lang/Object;)V
 *   markZeroBlock(Ljava/lang/Object;)V
 *   shouldPushFifo(Ljava/lang/Object;)Z
 *
 * Design:
 *  - Every clearBuffers() calls markUnprimed(this). We drop guard state AND reset
 *    MssEngine (inQ/carry/states/ring) so re-enabling separation never replays stale
 *    model input queued before passthrough/seek.
 *  - Once separation stream starts, the first PRE_DELAY_44 (44.1k-domain frames,
 *    ~278ms) input frames are recorded into dryRing while output plays the single
 *    one-time pre-roll lead-in. After that, output song position outSongSr advances
 *    by exactly the callback frame count per callback for the entire session.
 *  - Priming discards already-covered older FIFO frames so FIFO head (headPos44)
 *    matches outSongSr's 44.1k position, then crossfades with dry read from dryRing
 *    AT THE SAME song position (no live-ahead dry crossfade, no comb/echo).
 *  - Once primed, playback NEVER un-primes back to live-ahead dry. Genuine extreme
 *    starvation fills only the missing tail with silence and keeps FIFO head
 *    advancing monotonically. This removes every forward-skip / backward-replay loop.
 */
public final class MssSepGuard {
    private static final String TAG = "MelodySing";
    private static final long PRE_DELAY_44 = 12288L;      // ~278.5 ms constant pipeline delay
    private static final long TARGET_KEEP_44 = 8192L;     // FIFO backlog required beyond output position
    private static final int CROSS_FRAMES = 2048;
    private static final int FIFO_CAP_FRAMES = 32768;
    private static final int DRY_RING_FRAMES = 32768;     // native-sr stereo frames cached in dryRing

    private static Method sEmitMethod;
    private static Field sFifoFramesField;
    private static Field sFifoHeadField;
    private static Field sEngineField;
    private static Field sResetMField;
    private static boolean sReflectInit = false;

    private static final Object LOCK = new Object();
    private static final WeakHashMap<Object, St> STATES = new WeakHashMap<>();

    private MssSepGuard() {}

    private static final class St {
        int crossDone;
        int crossTotal;
        int holdCount;
        boolean lastGood;
        boolean primed;
        boolean loggedActive;
        long underrunCount;

        long headPos44;      // song position (44.1k frames) of FIFO head; advances on pop/discard only
        long outSlotSr;      // total native frames written to output since clearBuffers
        int sr;
        float[] outCarry;
        int carryLen;
        float[] dryRing;     // native-sr interleaved stereo dry indexed by relative input frame index

        St() {
            this.primed = false;
            this.lastGood = false;
            this.crossDone = 0;
            this.crossTotal = CROSS_FRAMES;
            this.holdCount = 0;
            this.headPos44 = 0L;
            this.outSlotSr = 0L;
            this.sr = 0;
            this.dryRing = null;
            this.outCarry = null;
            this.carryLen = 0;
        }
    }

    private static St stFor(Object obj) {
        synchronized (LOCK) {
            St st = STATES.get(obj);
            if (st == null) {
                st = new St();
                STATES.put(obj, st);
            }
            return st;
        }
    }

    private static boolean initReflect(Object obj) {
        if (!sReflectInit || sFifoFramesField == null || sFifoHeadField == null || sEmitMethod == null) {
            try {
                Class<?> bridgeCls = Class.forName("aurabuyfix.MssSingBridge");
                Class<?> stateCls = Class.forName("aurabuyfix.MssSingBridge$StreamState");
                Field ff = stateCls.getDeclaredField("fifoFrames");
                ff.setAccessible(true);
                Field fh = stateCls.getDeclaredField("fifoHead");
                fh.setAccessible(true);
                Method m = bridgeCls.getDeclaredMethod("emitFifoToBuf", stateCls, ByteBuffer.class,
                        Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE);
                m.setAccessible(true);
                sFifoFramesField = ff;
                sFifoHeadField = fh;
                sEmitMethod = m;
                try {
                    Field ef = bridgeCls.getDeclaredField("sEngine");
                    ef.setAccessible(true);
                    sEngineField = ef;
                } catch (Throwable ignored) {
                    sEngineField = null;
                }
                try {
                    Field rf = bridgeCls.getDeclaredField("sResetM");
                    rf.setAccessible(true);
                    sResetMField = rf;
                } catch (Throwable ignored) {
                    sResetMField = null;
                }
                sReflectInit = true;
                return true;
            } catch (Throwable th) {
                return false;
            }
        }
        return true;
    }

    public static void markUnprimed(Object obj) {
        if (obj == null) return;
        synchronized (LOCK) {
            STATES.remove(obj);
        }
        // clearBuffers() (passthrough, seek reset, toggle, engine drop) lands here and nowhere else.
        // Reset MssEngine so its internal inQ/carry/RNN states never hold pre-passthrough old audio.
        try {
            if (initReflect(obj) && sEngineField != null && sResetMField != null) {
                Object eng = sEngineField.get(null);
                Object rmObj = sResetMField.get(null);
                if (eng != null && rmObj instanceof Method) {
                    ((Method) rmObj).invoke(eng, new Object[0]);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    public static void markZeroBlock(Object obj) {
        if (obj == null) return;
        St st = stFor(obj);
        synchronized (st) {
            st.lastGood = false;
        }
    }

    public static void markGoodBlock(Object obj) {
        if (obj == null) return;
        St st = stFor(obj);
        synchronized (st) {
            st.lastGood = true;
        }
    }

    public static boolean shouldPushFifo(Object obj) {
        if (obj == null) return true;
        St st = stFor(obj);
        synchronized (st) {
            if (st.primed) return true;
            return st.lastGood;
        }
    }

    private static float[] readFloatsAt(ByteBuffer src, int maxFloats, int enc, int bytePos) {
        ByteBuffer d = src.duplicate();
        d.order(ByteOrder.LITTLE_ENDIAN);
        if (bytePos < 0) bytePos = 0;
        if (bytePos > d.limit()) bytePos = d.limit();
        d.position(bytePos);
        if (enc == 4) {
            FloatBuffer fb = d.asFloatBuffer();
            int n = Math.min(maxFloats, fb.remaining());
            if (n < 0) n = 0;
            float[] out = new float[n];
            fb.get(out, 0, n);
            return out;
        } else {
            ShortBuffer sb = d.asShortBuffer();
            int n = Math.min(maxFloats, sb.remaining());
            if (n < 0) n = 0;
            short[] tmp = new short[n];
            sb.get(tmp, 0, n);
            float[] out = new float[n];
            for (int i = 0; i < n; i++) out[i] = tmp[i] / 32768.0f;
            return out;
        }
    }

    private static void writeFloatsAt(ByteBuffer dst, float[] src, int floatCount, int enc, int bytePos) {
        ByteBuffer d = dst.duplicate();
        d.order(ByteOrder.LITTLE_ENDIAN);
        if (bytePos < 0) bytePos = 0;
        if (bytePos > d.limit()) bytePos = d.limit();
        d.position(bytePos);
        if (enc == 4) {
            FloatBuffer fb = d.asFloatBuffer();
            int n = Math.min(Math.min(floatCount, src.length), fb.remaining());
            if (n > 0) fb.put(src, 0, n);
        } else {
            ShortBuffer sb = d.asShortBuffer();
            int n = Math.min(Math.min(floatCount, src.length), sb.remaining());
            if (n <= 0) return;
            short[] tmp = new short[n];
            for (int i = 0; i < n; i++) {
                float v = src[i];
                if (v <= -1.0f) tmp[i] = Short.MIN_VALUE;
                else if (v >= 1.0f) tmp[i] = Short.MAX_VALUE;
                else tmp[i] = (short) (v * 32767.0f);
            }
            sb.put(tmp, 0, n);
        }
    }

    private static void appendDryToRing(St st, float[] dryIn, int frames) {
        if (st.dryRing == null) {
            st.dryRing = new float[DRY_RING_FRAMES * 2];
        }
        long base = st.outSlotSr;
        if (base >= DRY_RING_FRAMES || base < 0) return;
        for (int f = 0; f < frames; f++) {
            long idx = base + f;
            if (idx >= DRY_RING_FRAMES) break;
            int srcIdx = f * 2;
            float l = srcIdx < dryIn.length ? dryIn[srcIdx] : 0.0f;
            float r = (srcIdx + 1) < dryIn.length ? dryIn[srcIdx + 1] : 0.0f;
            int o = (int) idx * 2;
            st.dryRing[o] = l;
            st.dryRing[o + 1] = r;
        }
    }

    private static float[] readDryFromRing(St st, long startFrameSr, int frames) {
        float[] out = new float[frames * 2];
        if (st.dryRing == null || startFrameSr < 0) return out;
        for (int f = 0; f < frames; f++) {
            long idx = startFrameSr + f;
            if (idx < 0 || idx >= DRY_RING_FRAMES) continue;
            int i = (int) idx * 2;
            out[f * 2] = st.dryRing[i];
            out[f * 2 + 1] = st.dryRing[i + 1];
        }
        return out;
    }

    public static void emitSafe(MssSingBridge.StreamState obj, ByteBuffer byteBuffer, int i, int i2, int i3, int i4) {
        if (obj == null || byteBuffer == null) return;
        if (i <= 0) return;
        if (i3 != 4 && i3 != 2) return;
        if (!initReflect(obj)) return;

        int pos = byteBuffer.position();
        int lim = byteBuffer.limit();
        int bytesPerFrame = (i3 == 4 ? 4 : 2) * 2;
        int sr = i2 > 0 ? i2 : 44100;

        try {
            St st = stFor(obj);
            synchronized (st) {
                // Sample-rate change mid-stream: restart timeline cleanly rather than mixing clocks.
                if (st.sr != 0 && st.sr != sr) {
                    markUnprimed(obj);
                    sFifoHeadField.setInt(obj, 0);
                    sFifoFramesField.setInt(obj, 0);
                    st = stFor(obj);
                    synchronized (st) {
                        st.sr = sr;
                    }
                }
                st.sr = sr;

                long preDelaySr = (PRE_DELAY_44 * (long) sr + 22050L) / 44100L;
                float[] dryIn = readFloatsAt(byteBuffer, i * 2, i3, pos);
                appendDryToRing(st, dryIn, i);

                long outSlot = st.outSlotSr;
                long outSongSr = outSlot - preDelaySr;

                if (!st.primed) {
                    if (outSongSr < 0L) {
                        // Single one-time pre-roll lead-in to establish constant output delay.
                        float[] silence = new float[i * 2];
                        writeFloatsAt(byteBuffer, silence, i * 2, i3, pos);
                        st.outSlotSr += i;
                        return;
                    }

                    long fifoFramesNow = (long) sFifoFramesField.getInt(obj);
                    long target44 = (outSongSr * 44100L) / (long) sr;
                    long tail44 = st.headPos44 + fifoFramesNow;

                    if (st.lastGood && st.headPos44 <= target44 + 64L && tail44 >= target44 + TARGET_KEEP_44) {
                        // Advance FIFO head to match current output song position exactly.
                        long skipL = target44 - st.headPos44;
                        if (skipL < 0L) skipL = 0L;
                        if (skipL > fifoFramesNow) skipL = fifoFramesNow;
                        int skip = (int) skipL;
                        if (skip > 0) {
                            int h = sFifoHeadField.getInt(obj);
                            h = (h + skip) % FIFO_CAP_FRAMES;
                            sFifoHeadField.setInt(obj, h);
                            sFifoFramesField.setInt(obj, (int) fifoFramesNow - skip);
                            st.headPos44 += skipL;
                        }
                        st.primed = true;
                        st.crossDone = 0;
                        st.crossTotal = CROSS_FRAMES;
                        st.underrunCount = 0L;
                        Log.i(TAG, "aligned prime outSongMs=" + (outSongSr * 1000L / sr)
                                + " headPos44=" + st.headPos44
                                + " fifoFrames=" + sFifoFramesField.getInt(obj));
                    } else {
                        // Continue emitting delayed dry from dryRing at the same timeline.
                        float[] dryOut = readDryFromRing(st, outSongSr, i);
                        writeFloatsAt(byteBuffer, dryOut, i * 2, i3, pos);
                        st.outSlotSr += i;
                        return;
                    }
                }

                // Primed path: never bounce back to live-ahead dry.
                // All frames resampled from FIFO enter outCarry first; each callback removes exactly i frames
                // from outCarry so fractional Hermite rounding or floor(i*44100/sr) pops never drop or repeat audio.
                final int CUSHION_FRAMES = 2048;
                if (st.outCarry == null) {
                    st.outCarry = new float[32768 * 2];
                }
                int bytesPerFrameLocal = bytesPerFrame;

                int needPullNative = (i + CUSHION_FRAMES) - st.carryLen;
                if (needPullNative > 0) {
                    int reqNative = needPullNative < i ? i : needPullNative;
                    if (reqNative > 16000) reqNative = 16000;
                    int maxPopBytes = reqNative * bytesPerFrameLocal;
                    if (maxPopBytes < 65536) maxPopBytes = 65536;
                    ByteBuffer tmp = ByteBuffer.allocate(maxPopBytes);
                    tmp.order(ByteOrder.LITTLE_ENDIAN);
                    int fifoBefore = sFifoFramesField.getInt(obj);
                    try {
                        sEmitMethod.invoke(null, obj, tmp, Integer.valueOf(reqNative), Integer.valueOf(sr),
                                Integer.valueOf(i3), Integer.valueOf(maxPopBytes));
                    } catch (Throwable t) {
                        Log.w(TAG, "emitFifoToBuf invoke failed: " + t);
                    }
                    int fifoAfter = sFifoFramesField.getInt(obj);
                    int popped44 = fifoBefore - fifoAfter;
                    if (popped44 > 0) st.headPos44 += popped44;

                    int tmpFrames = tmp.limit() / bytesPerFrameLocal;
                    if (tmpFrames < 0) tmpFrames = 0;
                    int roomFrames = (st.outCarry.length / 2) - st.carryLen;
                    int addFrames = tmpFrames < roomFrames ? tmpFrames : roomFrames;
                    if (addFrames > 0) {
                        float[] tmpFloats = readFloatsAt(tmp, addFrames * 2, i3, 0);
                        int nCopy = addFrames * 2 < tmpFloats.length ? addFrames * 2 : tmpFloats.length;
                        System.arraycopy(tmpFloats, 0, st.outCarry, st.carryLen * 2, nCopy);
                        st.carryLen += nCopy / 2;
                    }
                }

                // Song position (in 44.1k frames, session-relative) of the first outCarry frame we are about to emit.
                // All remaining outCarry frames are the newest carryLen native frames ending at current FIFO head st.headPos44.
                long firstFrame44 = st.headPos44 - (long)Math.round(st.carryLen * 44100.0 / sr);

                float[] out = new float[i * 2];
                int emitFromCarry = st.carryLen < i ? st.carryLen : i;
                if (emitFromCarry > 0) {
                    System.arraycopy(st.outCarry, 0, out, 0, emitFromCarry * 2);
                    int remain = st.carryLen - emitFromCarry;
                    if (remain > 0) {
                        System.arraycopy(st.outCarry, emitFromCarry * 2, st.outCarry, 0, remain * 2);
                    }
                    st.carryLen = remain;
                }

                if (emitFromCarry < i) {
                    // Extreme starvation only: fill missing tail with silence, keep primed=true so time never rewinds.
                    st.underrunCount++;
                    int fade = emitFromCarry < 64 ? emitFromCarry : 64;
                    for (int f = 0; f < fade; f++) {
                        float scale = (float) (fade - f) / (float) (fade + 1);
                        int idx = (emitFromCarry - fade + f) * 2;
                        out[idx] *= scale;
                        out[idx + 1] *= scale;
                    }
                    if (st.underrunCount <= 5 || st.underrunCount % 50 == 0) {
                        Log.w(TAG, "fifo underrun (monotonic) #" + st.underrunCount
                                + " avail=" + emitFromCarry + " need=" + i);
                    }
                }

                if (st.crossDone < st.crossTotal) {
                    long dryBaseSr = (firstFrame44 * (long)sr) / 44100L;
                    float[] dryAligned = readDryFromRing(st, dryBaseSr, i);
                    int crossTotal = st.crossTotal > 0 ? st.crossTotal : 1;
                    for (int k = 0; k < out.length; k++) {
                        int fIdx = k >> 1;
                        int cd = st.crossDone + fIdx;
                        float t = cd >= crossTotal ? 1.0f : (cd <= 0 ? 0.0f : (float) cd / (float) crossTotal);
                        out[k] = dryAligned[k] * (1.0f - t) + out[k] * t;
                    }
                    st.crossDone += i;
                    if (st.crossDone >= st.crossTotal && !st.loggedActive) {
                        st.loggedActive = true;
                        Log.i(TAG, "separation ACTIVE (aligned crossfade complete)");
                    }
                } else if (!st.loggedActive) {
                    st.loggedActive = true;
                    Log.i(TAG, "separation ACTIVE (steady monotonic)");
                }

                writeFloatsAt(byteBuffer, out, i * 2, i3, pos);
                st.outSlotSr += i;
            }
        } catch (Throwable th) {
            Log.w(TAG, "emitSafe guard err: " + th);
        } finally {
            try {
                byteBuffer.limit(lim);
                byteBuffer.position(pos);
            } catch (Throwable ignored) {
            }
        }
    }
}
