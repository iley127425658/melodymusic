package aurabuyfix;

/**
 * Overlap-mix head predecode margin policy.
 *
 * z0() requires writtenFrames >= j + m + r + e, where:
 *   j = onset frame inside decoded head (found by A0 once decode finishes)
 *   m = base beat skip frames (s0)
 *   r = extra beat rebase frames (b0)
 *   e = overlap window frames
 *
 * pv.c0 originally decodes only m + e + 6s (margin). When onset j approaches margin or
 * b0 shifts r forward, j + r exceeds margin so z0 can never pass; c0 then retries with
 * the exact same yu.d target and fails identically ("head ended early").
 *
 * extraFrames() adds a generous onset/rebase margin on the first attempt and grows
 * strictly with retry counter pv.H so every retry strictly increases the z0 slack.
 */
public final class MixPreload {
    private MixPreload() {}

    public static int extraFrames(int sampleRate, int attemptH) {
        int sr = sampleRate;
        if (sr < 8000 || sr > 192000) sr = 48000;
        int h = attemptH;
        if (h < 0) h = 0;
        if (h > 10) h = 10;
        int extraSec = 8 + h * 3; // H=0 -> +8s (14s total margin), +3s per retry, capped at +30s extra
        if (extraSec > 30) extraSec = 30;
        long frames = (long) sr * extraSec;
        if (frames > Integer.MAX_VALUE - 1048576) frames = Integer.MAX_VALUE - 1048576;
        return (int) frames;
    }
}
