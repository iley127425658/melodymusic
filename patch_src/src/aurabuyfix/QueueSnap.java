package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class QueueSnap {
    private static Object sSnap = null;
    private static Field fCt, fAnchorWall;
    private static Method mCurrentOrig;
    private static Field fPos, fDur, fPlay, fId, fMid, fKey, fIdx, fCnt, fTitle;
    private static boolean sInited = false;

    private QueueSnap() {}

    private static void init() {
        if (sInited) return;
        try {
            Class<?> pp = Class.forName("aurabuyfix.PlaybackProbe");
            fCt = pp.getDeclaredField("cachedTrack"); fCt.setAccessible(true);
            fAnchorWall = pp.getDeclaredField("posAnchorWallMs"); fAnchorWall.setAccessible(true);
            mCurrentOrig = pp.getMethod("currentOriginal"); mCurrentOrig.setAccessible(true);
            Class<?> tc = Class.forName("aurabuyfix.PlaybackProbe$Track");
            fPos = tc.getField("positionMs"); fDur = tc.getField("durationMs"); fPlay = tc.getField("playing");
            fId = tc.getField("id"); fMid = tc.getField("mid"); fKey = tc.getField("key");
            fIdx = tc.getField("index"); fCnt = tc.getField("count"); fTitle = tc.getField("title");
            sInited = true;
        } catch (Throwable ignored) {}
    }

    public static Object current() {
        try {
            init();
            if (!sInited) return mCurrentOrig != null ? mCurrentOrig.invoke(null) : null;
            Object ct = fCt.get(null);
            if (ct == null) return null;
            if (sSnap != null && !sameTrack(sSnap, ct)) sSnap = null;
            if (sSnap == null) {
                sSnap = mCurrentOrig.invoke(null);
            } else {
                updateSnapshotFields(sSnap, ct);
            }
            return sSnap;
        } catch (Throwable t) {
            try { return mCurrentOrig != null ? mCurrentOrig.invoke(null) : null; } catch (Throwable t2) { return null; }
        }
    }

    private static boolean sameTrack(Object a, Object b) throws Exception {
        return eq(fKey.get(a), fKey.get(b)) && eq(fId.get(a), fId.get(b)) && eq(fMid.get(a), fMid.get(b))
                && fDur.getLong(a) == fDur.getLong(b) && fIdx.getInt(a) == fIdx.getInt(b)
                && fCnt.getInt(a) == fCnt.getInt(b) && eq(fTitle.get(a), fTitle.get(b));
    }

    private static boolean eq(Object a, Object b) { return a == b || (a != null && a.equals(b)); }

    private static void updateSnapshotFields(Object dst, Object src) throws Exception {
        long now = System.currentTimeMillis();
        long pos = fPos.getLong(src);
        boolean playing = fPlay.getBoolean(src);
        long anchorWall = fAnchorWall.getLong(null);
        if (playing && anchorWall > 0L) { long d = now - anchorWall; if (d > 0L && d < 15000L) pos += d; }
        long dur = fDur.getLong(src);
        if (dur > 0L && pos > dur) pos = dur;
        pos = Math.max(0L, pos);
        fPos.setLong(dst, pos); fPlay.setBoolean(dst, playing);
        fIdx.setInt(dst, fIdx.getInt(src)); fCnt.setInt(dst, fCnt.getInt(src)); fDur.setLong(dst, dur);
    }
}
