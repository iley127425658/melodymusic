package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.WeakHashMap;

/**
 * Cold-start protection for vocal/accompaniment separation.
 *
 * Root cause of the "first enable on each song" crackle pair:
 * after MssEngine reset, block 1 has only 8192 floats in MssEngine.inQ (< 9216 threshold),
 * so MssEngine returns zero stems and MssSingBridge pushes the UNDELAYED current dry block
 * into FIFO. Block 2 then pushes the model stems (which align with block 1's dryPrev),
 * causing block 1 audio to repeat inside FIFO and block 2 audio to be skipped, with hard
 * waveform jumps at both seams. Separately, during warm-up FIFO underrun made emitFifoToBuf
 * shrink ByteBuffer.limit toward 0, starving AudioTrack.
 *
 * Strategy:
 * 1. Do NOT push warm-up zero-stem fallback blocks into FIFO (shouldPushFifo).
 * 2. While FIFO has not pre-rolled PREROLL_FRAMES of clean aligned stem blocks, leave the
 *    ByteBuffer completely untouched so live dry audio plays with zero dropouts.
 * 3. Once FIFO is primed, let the original emitFifoToBuf write normally and apply a smooth
 *    linear crossfade from the live dry samples to FIFO output over CROSS_FRAMES frames,
 *    eliminating any phase/time-offset step at handover.
 */
public final class MssSepGuard {
    private MssSepGuard() {}

    private static final int PREROLL_FRAMES = 8192;   // 2 clean model blocks (~186ms at 44.1kHz)
    private static final int CROSS_FRAMES = 3072;     // ~70ms smooth handover crossfade
    private static final int MAX_HOLD_CALLBACKS = 180; // ~3.5s safety fallback so pass-through can never stick

    private static final Object LOCK = new Object();
    private static final WeakHashMap<Object, St> STATES = new WeakHashMap<Object, St>();

    private static Field sFifoFramesField;
    private static Method sEmitMethod;
    private static Method sReadMethod;
    private static Method sWriteMethod;
    private static boolean sReflectInit = false;

    private static final class St {
        boolean primed = false;
        boolean lastGood = false;
        int crossDone = 0;
        int crossTotal = CROSS_FRAMES;
        int holdCount = 0;
    }

    private static St stFor(Object st) {
        synchronized (LOCK) {
            St s = STATES.get(st);
            if (s == null) {
                s = new St();
                STATES.put(st, s);
            }
            return s;
        }
    }

    private static boolean initReflect(Object st) {
        if (sReflectInit && sFifoFramesField != null && sEmitMethod != null) return true;
        try {
            Class<?> bridge = Class.forName("aurabuyfix.MssSingBridge");
            Class<?> ssCls = st.getClass();
            Field ff = ssCls.getDeclaredField("fifoFrames");
            ff.setAccessible(true);
            Method emit = bridge.getDeclaredMethod("emitFifoToBuf", ssCls, ByteBuffer.class,
                    int.class, int.class, int.class, int.class);
            emit.setAccessible(true);
            Method read = bridge.getDeclaredMethod("readFloats", ByteBuffer.class,
                    float[].class, int.class, int.class, int.class);
            read.setAccessible(true);
            Method write = bridge.getDeclaredMethod("writeFloats", ByteBuffer.class,
                    float[].class, int.class, int.class);
            write.setAccessible(true);
            sFifoFramesField = ff;
            sEmitMethod = emit;
            sReadMethod = read;
            sWriteMethod = write;
            sReflectInit = true;
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void markUnprimed(Object st) {
        if (st == null) return;
        synchronized (LOCK) {
            STATES.remove(st);
        }
    }

    public static void markZeroBlock(Object st) {
        if (st == null) return;
        stFor(st).lastGood = false;
    }

    public static void markGoodBlock(Object st) {
        if (st == null) return;
        stFor(st).lastGood = true;
    }

    public static boolean shouldPushFifo(Object st) {
        if (st == null) return true;
        St s = stFor(st);
        synchronized (s) {
            if (s.primed) return true;
            return s.lastGood;
        }
    }

    public static void emitSafe(Object st, ByteBuffer buf, int frames, int sr, int bytesPerSample, int maxBytes) {
        if (st == null || buf == null) return;
        if (!initReflect(st)) {
            callEmitFallback(st, buf, frames, sr, bytesPerSample, maxBytes);
            return;
        }
        St s = stFor(st);
        try {
            synchronized (s) {
                if (!s.primed) {
                    int fifoFrames = sFifoFramesField.getInt(st);
                    s.holdCount++;
                    if (fifoFrames < PREROLL_FRAMES && s.holdCount <= MAX_HOLD_CALLBACKS) {
                        // Pre-roll in progress: pass live dry ByteBuffer straight through untouched.
                        return;
                    }
                    s.primed = true;
                    s.crossDone = 0;
                    s.crossTotal = CROSS_FRAMES;
                }

                if (s.crossDone >= s.crossTotal) {
                    // Steady state: zero extra work, exact original behavior.
                    callEmitFallback(st, buf, frames, sr, bytesPerSample, maxBytes);
                    return;
                }

                // Capture live dry samples before original emit overwrites the buffer.
                int origPos = buf.position();
                int maxFrames = Math.max(0, frames);
                float[] dry = new float[maxFrames * 2];
                int readBackBps = bytesPerSample == 4 ? 4 : 2;
                try {
                    sReadMethod.invoke(null, buf, dry, Integer.valueOf(frames),
                            Integer.valueOf(readBackBps), Integer.valueOf(origPos));
                } catch (Throwable ignored) {
                    // If dry snapshot fails, still do normal emit.
                    callEmitFallback(st, buf, frames, sr, bytesPerSample, maxBytes);
                    return;
                }

                callEmitFallback(st, buf, frames, sr, bytesPerSample, maxBytes);

                // Blend FIFO output (now written at ByteBuffer position 0) with dry snapshot.
                int lim = buf.limit();
                int frameBytes = readBackBps == 4 ? 8 : 4;
                int outFrames = lim > 0 ? (lim / frameBytes) : 0;
                if (outFrames > maxFrames) outFrames = maxFrames;
                if (outFrames <= 0) return;

                float[] mix = new float[outFrames * 2];
                sReadMethod.invoke(null, buf, mix, Integer.valueOf(outFrames),
                        Integer.valueOf(readBackBps), Integer.valueOf(0));

                int blendFrames = s.crossTotal - s.crossDone;
                if (blendFrames > outFrames) blendFrames = outFrames;
                if (blendFrames < 0) blendFrames = 0;
                float inv = 1.0f / (float) s.crossTotal;
                for (int i = 0; i < blendFrames; i++) {
                    float w = (float) (s.crossDone + i) * inv;
                    float w0 = 1.0f - w;
                    int idx = i * 2;
                    if (idx + 1 < dry.length && idx + 1 < mix.length) {
                        mix[idx] = w * mix[idx] + w0 * dry[idx];
                        mix[idx + 1] = w * mix[idx + 1] + w0 * dry[idx + 1];
                    }
                }
                s.crossDone += blendFrames;

                sWriteMethod.invoke(null, buf, mix, Integer.valueOf(outFrames), Integer.valueOf(readBackBps));
                try {
                    buf.limit(lim);
                    buf.position(0);
                } catch (Throwable ignored2) {}
            }
        } catch (Throwable ignored) {
            callEmitFallback(st, buf, frames, sr, bytesPerSample, maxBytes);
        }
    }

    private static void callEmitFallback(Object st, ByteBuffer buf, int frames, int sr, int bytesPerSample, int maxBytes) {
        try {
            if (!initReflect(st)) return;
            sEmitMethod.invoke(null, st, buf, Integer.valueOf(frames), Integer.valueOf(sr),
                    Integer.valueOf(bytesPerSample), Integer.valueOf(maxBytes));
        } catch (Throwable ignored) {}
    }
}
