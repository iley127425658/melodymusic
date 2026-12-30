package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.animation.PathInterpolator;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
/* loaded from: D:\melody_final_work\b6_work\hbrfx_w\h.dex */
public final class ArtFx {
    private static final int GROUP_ART = 5904129;
    private static final int ROW_DURATION_MS = 420;
    private static final float ROW_LIFT_DP = 10.0f;
    private static final int ROW_MAX = 20;
    private static final float ROW_SLIDE_DP = 46.0f;
    private static final int ROW_STAGGER_MS = 65;
    private static final long ROW_WINDOW_MS = 8000;
    private static Field fTweenDelay;
    private static Method mAlpha;
    private static Method mAnimFloat;
    private static Method mD0;
    private static Method mEndGroup;
    private static Method mOffset;
    private static volatile Method mStGet;
    private static volatile Method mStSet;
    private static Method mTween;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Object LOCK = new Object();
    private static final PathInterpolator ROW_EASE = new PathInterpolator(0.4f, 0.0f, 0.2f, 1.0f);
    private static volatile boolean sInit = false;
    private static long sBurstStart = 0;
    private static long sBurstUntil = 0;
    private static long sLastRowAt = 0;
    private static int sRowSeq = 0;
    private static WeakReference<Object> sLastList = null;
    private static final LinkedHashMap<String, ArtEnt> sArtEnts = new LinkedHashMap<String, ArtEnt>(128, 0.75f, true) { // from class: aurabuyfix.ArtFx.1
        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<String, ArtEnt> entry) {
            return size() > 220;
        }
    };
    private static final HashMap<Object, FadeEnt> sRowEnts = new HashMap<>();
    private static long sLastForceRefreshAt = 0;

    public static void replayEntry() {
        try {
            long uptimeMillis = SystemClock.uptimeMillis();
            synchronized (LOCK) {
                sLastForceRefreshAt = uptimeMillis;
                sBurstStart = uptimeMillis;
                sBurstUntil = uptimeMillis + ROW_WINDOW_MS;
                sRowSeq = 0;
                sLastRowAt = 0L;
            }
            HashMap<Object, FadeEnt> hashMap = sRowEnts;
            synchronized (hashMap) {
                hashMap.clear();
            }
        } catch (Throwable unused) {
        }
    }

    /* loaded from: D:\melody_final_work\b6_work\hbrfx_w\h.dex */
    private static final class ArtEnt {
        boolean cachedInitially;
        boolean finished;
        boolean scheduled;
        Object st;

        private ArtEnt() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: D:\melody_final_work\b6_work\hbrfx_w\h.dex */
    public static final class FadeEnt {
        ValueAnimator anim;
        volatile boolean done;
        boolean scheduled;
        Object st;

        private FadeEnt() {
        }
    }

    private ArtFx() {
    }

    private static synchronized boolean ensure() {
        synchronized (ArtFx.class) {
            if (sInit) {
                return true;
            }
            try {
                Class<?> cls = Class.forName("yd2");
                mD0 = cls.getMethod("d0", Integer.TYPE);
                mEndGroup = cls.getMethod("q", Boolean.TYPE);
                mAnimFloat = Class.forName("fe").getMethod("b", Float.TYPE, Class.forName("yf"), Float.TYPE, String.class, cls, Integer.TYPE, Integer.TYPE);
                mTween = Class.forName("le0").getMethod("t0", Integer.TYPE, Class.forName("rv1"), Integer.TYPE);
                mAlpha = Class.forName("t97").getMethod("A", Class.forName("kf4"), Float.TYPE, Float.TYPE, Class.forName("qd6"), Boolean.TYPE, Class.forName("qb0"), Integer.TYPE);
                mOffset = Class.forName("v45").getMethod("S", Class.forName("kf4"), Float.TYPE, Float.TYPE);
                fTweenDelay = Class.forName("z97").getField("b");
                sInit = true;
                return true;
            } catch (Throwable unused) {
                return false;
            }
        }
    }

    private static boolean animatorsOk() {
        try {
            return ValueAnimator.areAnimatorsEnabled();
        } catch (Throwable unused) {
            return true;
        }
    }

    private static float readT(Object obj) {
        try {
            Method method = mStGet;
            if (method == null) {
                method = obj.getClass().getMethod("getValue", new Class[0]);
                mStGet = method;
            }
            Object invoke = method.invoke(obj, new Object[0]);
            if (invoke instanceof Float) {
                return ((Float) invoke).floatValue();
            }
            return 1.0f;
        } catch (Throwable unused) {
            return 1.0f;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void writeT(Object obj, float f) {
        try {
            Method method = mStSet;
            if (method == null) {
                method = obj.getClass().getMethod("setValue", Object.class);
                mStSet = method;
            }
            method.invoke(obj, Float.valueOf(f));
        } catch (Throwable unused) {
        }
    }

    public static void noteListEntry() {
        try {
            long uptimeMillis = SystemClock.uptimeMillis();
            synchronized (LOCK) {
                if (uptimeMillis - sLastForceRefreshAt < 1600) {
                    return;
                }
                if (sBurstUntil <= uptimeMillis || uptimeMillis - sBurstStart >= 2500) {
                    sBurstStart = uptimeMillis;
                    sBurstUntil = uptimeMillis + ROW_WINDOW_MS;
                    sRowSeq = 0;
                    sLastRowAt = 0L;
                    clearDoneRowEntries();
                }
            }
        } catch (Throwable unused) {
        }
    }

    /*  JADX ERROR: NullPointerException in pass: BlockProcessor
        java.lang.NullPointerException
        	at jadx.core.dex.visitors.blocks.BlockSplitter.removeConnection(BlockSplitter.java:157)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.removeExcHandler(BlockExceptionHandler.java:324)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.lambda$prepareTryBlocks$2(BlockExceptionHandler.java:201)
        	at java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.prepareTryBlocks(BlockExceptionHandler.java:201)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.process(BlockExceptionHandler.java:58)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.independentBlockTreeMod(BlockProcessor.java:318)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.processBlocksTree(BlockProcessor.java:46)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.visit(BlockProcessor.java:39)
        */
    public static void noteDataList(java.lang.Object r7) {
        /*
            return
            if (r7 != 0) goto L4
            return
        L4:
            long r0 = android.os.SystemClock.uptimeMillis()     // Catch: java.lang.Throwable -> L42
            java.lang.Object r2 = aurabuyfix.ArtFx.LOCK     // Catch: java.lang.Throwable -> L42
            monitor-enter(r2)     // Catch: java.lang.Throwable -> L42
            java.lang.ref.WeakReference<java.lang.Object> r3 = aurabuyfix.ArtFx.sLastList     // Catch: java.lang.Throwable -> L3f
            if (r3 != 0) goto L11
            r3 = 0
            goto L15
        L11:
            java.lang.Object r3 = r3.get()     // Catch: java.lang.Throwable -> L3f
        L15:
            if (r3 != r7) goto L19
            monitor-exit(r2)     // Catch: java.lang.Throwable -> L3f
            return
        L19:
            long r3 = aurabuyfix.ArtFx.sLastForceRefreshAt     // Catch: java.lang.Throwable -> L3f
            long r3 = r0 - r3
            r5 = 1600(0x640, double:7.905E-321)
            int r3 = (r3 > r5 ? 1 : (r3 == r5 ? 0 : -1))
            if (r3 >= 0) goto L25
            monitor-exit(r2)     // Catch: java.lang.Throwable -> L3f
            return
        L25:
            java.lang.ref.WeakReference r3 = new java.lang.ref.WeakReference     // Catch: java.lang.Throwable -> L3f
            r3.<init>(r7)     // Catch: java.lang.Throwable -> L3f
            aurabuyfix.ArtFx.sLastList = r3     // Catch: java.lang.Throwable -> L3f
            aurabuyfix.ArtFx.sBurstStart = r0     // Catch: java.lang.Throwable -> L3f
            r3 = 8000(0x1f40, double:3.9525E-320)
            long r0 = r0 + r3
            aurabuyfix.ArtFx.sBurstUntil = r0     // Catch: java.lang.Throwable -> L3f
            r7 = 0
            aurabuyfix.ArtFx.sRowSeq = r7     // Catch: java.lang.Throwable -> L3f
            r0 = 0
            aurabuyfix.ArtFx.sLastRowAt = r0     // Catch: java.lang.Throwable -> L3f
            monitor-exit(r2)     // Catch: java.lang.Throwable -> L3f
            clearDoneRowEntries()     // Catch: java.lang.Throwable -> L42
            goto L42
        L3f:
            r7 = move-exception
            monitor-exit(r2)     // Catch: java.lang.Throwable -> L3f
            throw r7     // Catch: java.lang.Throwable -> L42
        L42:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: aurabuyfix.ArtFx.noteDataList(java.lang.Object):void");
    }

    public static void noteForceRefresh() {
        try {
            long uptimeMillis = SystemClock.uptimeMillis();
            synchronized (LOCK) {
                if (uptimeMillis - sLastForceRefreshAt < 250) {
                    return;
                }
                sLastForceRefreshAt = uptimeMillis;
                sBurstStart = uptimeMillis;
                sBurstUntil = uptimeMillis + ROW_WINDOW_MS;
                sRowSeq = 0;
                sLastRowAt = 0L;
                HashMap<Object, FadeEnt> hashMap = sRowEnts;
                synchronized (hashMap) {
                    hashMap.clear();
                }
            }
        } catch (Throwable unused) {
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: BlockSplitter
        jadx.core.utils.exceptions.JadxRuntimeException: Unexpected missing predecessor for block: B:3:0x0001
        	at jadx.core.dex.visitors.blocks.BlockSplitter.addTempConnectionsForExcHandlers(BlockSplitter.java:241)
        	at jadx.core.dex.visitors.blocks.BlockSplitter.visit(BlockSplitter.java:54)
        */
    private static void clearDoneRowEntries() {
        /*
            return
            java.util.HashMap<java.lang.Object, aurabuyfix.ArtFx$FadeEnt> r0 = aurabuyfix.ArtFx.sRowEnts     // Catch: java.lang.Throwable -> L3a
            monitor-enter(r0)     // Catch: java.lang.Throwable -> L3a
            java.util.Set r1 = r0.entrySet()     // Catch: java.lang.Throwable -> L37
            java.util.Iterator r1 = r1.iterator()     // Catch: java.lang.Throwable -> L37
        Lc:
            boolean r2 = r1.hasNext()     // Catch: java.lang.Throwable -> L37
            if (r2 == 0) goto L28
            java.lang.Object r2 = r1.next()     // Catch: java.lang.Throwable -> L37
            java.util.Map$Entry r2 = (java.util.Map.Entry) r2     // Catch: java.lang.Throwable -> L37
            java.lang.Object r2 = r2.getValue()     // Catch: java.lang.Throwable -> L37
            aurabuyfix.ArtFx$FadeEnt r2 = (aurabuyfix.ArtFx.FadeEnt) r2     // Catch: java.lang.Throwable -> L37
            if (r2 == 0) goto L24
            boolean r2 = r2.done     // Catch: java.lang.Throwable -> L37
            if (r2 == 0) goto Lc
        L24:
            r1.remove()     // Catch: java.lang.Throwable -> L37
            goto Lc
        L28:
            java.util.HashMap<java.lang.Object, aurabuyfix.ArtFx$FadeEnt> r1 = aurabuyfix.ArtFx.sRowEnts     // Catch: java.lang.Throwable -> L37
            int r2 = r1.size()     // Catch: java.lang.Throwable -> L37
            r3 = 120(0x78, float:1.68E-43)
            if (r2 <= r3) goto L35
            r1.clear()     // Catch: java.lang.Throwable -> L37
        L35:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L37
            goto L3a
        L37:
            r1 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L37
            throw r1     // Catch: java.lang.Throwable -> L3a
        L3a:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: aurabuyfix.ArtFx.clearDoneRowEntries():void");
    }

    private static Object tweenSpec(int i, int i2) throws Exception {
        Object invoke = mTween.invoke(null, Integer.valueOf(i), null, 6);
        if (i2 > 0) {
            fTweenDelay.setInt(invoke, i2);
        }
        return invoke;
    }

    private static float readAlpha(Object obj) throws Exception {
        return ((Float) obj.getClass().getMethod("getValue", new Class[0]).invoke(obj, new Object[0])).floatValue();
    }

    public static Object artworkFade(Object obj, String str, Object obj2) {
        final ArtEnt artEnt;
        boolean z;
        if (obj != null && obj2 != null && str != null && str.length() >= 4) {
            try {
                if (ensure()) {
                    if (animatorsOk()) {
                        LinkedHashMap<String, ArtEnt> linkedHashMap = sArtEnts;
                        synchronized (linkedHashMap) {
                            artEnt = linkedHashMap.get(str);
                            if (artEnt == null) {
                                artEnt = new ArtEnt();
                                artEnt.cachedInitially = SharedArtCache.hasMemory(str);
                                if (artEnt.cachedInitially) {
                                    artEnt.finished = true;
                                } else {
                                    artEnt.st = CRef.mutableState(Boolean.FALSE);
                                }
                                sArtEnts.put(str, artEnt);
                            }
                        }
                        if (artEnt.cachedInitially || artEnt.finished || artEnt.st == null) {
                            return obj;
                        }
                        if (!artEnt.scheduled) {
                            artEnt.scheduled = true;
                            MAIN.postDelayed(new Runnable() { // from class: aurabuyfix.ArtFx.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    try {
                                        CRef.stSet(ArtEnt.this.st, Boolean.TRUE);
                                        ArtFx.MAIN.postDelayed(new Runnable() { // from class: aurabuyfix.ArtFx.2.1
                                            @Override // java.lang.Runnable
                                            public void run() {
                                                ArtEnt.this.finished = true;
                                            }
                                        }, 320L);
                                    } catch (Throwable unused) {
                                        ArtEnt.this.finished = true;
                                    }
                                }
                            }, 20L);
                        }
                        try {
                            mD0.invoke(obj2, Integer.valueOf((int) GROUP_ART));
                        } catch (Throwable unused) {
                            z = false;
                        }
                        try {
                            Object invoke = mAlpha.invoke(null, obj, Float.valueOf(readAlpha(mAnimFloat.invoke(null, Float.valueOf(Boolean.TRUE.equals(CRef.stGet(artEnt.st)) ? 1.0f : 0.0f), tweenSpec(240, 0), Float.valueOf(0.0f), "artworkFadeIn", obj2, 3072, Integer.valueOf((int) ROW_MAX)))), Float.valueOf(0.0f), null, Boolean.TRUE, null, 1044475);
                            try {
                                mEndGroup.invoke(obj2, Boolean.FALSE);
                            } catch (Throwable unused2) {
                            }
                            return invoke;
                        } catch (Throwable unused3) {
                            z = true;
                            try {
                                artEnt.finished = true;
                                if (z) {
                                    try {
                                        mEndGroup.invoke(obj2, Boolean.FALSE);
                                    } catch (Throwable unused4) {
                                    }
                                }
                                return obj;
                            } catch (Throwable th) {
                                if (z) {
                                    try {
                                        mEndGroup.invoke(obj2, Boolean.FALSE);
                                    } catch (Throwable unused5) {
                                    }
                                }
                                throw th;
                            }
                        }
                    }
                }
            } catch (Throwable unused6) {
            }
        }
        return obj;
    }

    public static Object staggerRow(Object obj, Object obj2, Object obj3) {
        boolean z;
        int i;
        if (HbRowFx.suppressing() || obj == null || obj3 == null || obj2 == null || !animatorsOk()) {
            return obj;
        }
        try {
            if (ensure()) {
                long uptimeMillis = SystemClock.uptimeMillis();
                HashMap<Object, FadeEnt> hashMap = sRowEnts;
                synchronized (hashMap) {
                    final FadeEnt fadeEnt = hashMap.get(obj2);
                    if (fadeEnt == null) {
                        synchronized (LOCK) {
                            if (sBurstUntil < uptimeMillis) {
                                return obj;
                            }
                            int i2 = sRowSeq;
                            if (i2 >= ROW_MAX) {
                                return obj;
                            }
                            i = Math.min(i2, 11) * ROW_STAGGER_MS;
                            sRowSeq++;
                            sLastRowAt = uptimeMillis;
                            fadeEnt = new FadeEnt();
                            fadeEnt.st = CRef.mutableState(Float.valueOf(0.0f));
                            hashMap.put(obj2, fadeEnt);
                            z = true;
                        }
                    } else {
                        z = false;
                        i = 0;
                    }
                    if (fadeEnt.st != null && !fadeEnt.done) {
                        if (z && !fadeEnt.scheduled) {
                            fadeEnt.scheduled = true;
                            Handler handler = MAIN;
                            handler.postDelayed(new Runnable() { // from class: aurabuyfix.ArtFx.3
                                @Override // java.lang.Runnable
                                public void run() {
                                    ArtFx.startRowAnim(FadeEnt.this);
                                }
                            }, i);
                            handler.postDelayed(new Runnable() { // from class: aurabuyfix.ArtFx.4
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (FadeEnt.this.done) {
                                        return;
                                    }
                                    try {
                                        ArtFx.writeT(FadeEnt.this.st, 1.0f);
                                    } catch (Throwable unused) {
                                    }
                                    FadeEnt.this.done = true;
                                }
                            }, i + ROW_DURATION_MS + 600);
                        }
                        float readT = readT(fadeEnt.st);
                        if (readT >= 0.999f) {
                            fadeEnt.done = true;
                            return obj;
                        }
                        if (readT < 0.0f) {
                            readT = 0.0f;
                        }
                        try {
                            try {
                                Object invoke = mAlpha.invoke(null, obj, Float.valueOf(readT), Float.valueOf(0.0f), null, Boolean.TRUE, null, 1044475);
                                float f = 1.0f - readT;
                                Object invoke2 = mOffset.invoke(null, invoke, Float.valueOf(ROW_SLIDE_DP * f), Float.valueOf(f * ROW_LIFT_DP));
                                return invoke2 != null ? invoke2 : invoke;
                            } catch (Throwable unused) {
                                writeT(fadeEnt.st, 1.0f);
                                fadeEnt.done = true;
                                return obj;
                            }
                        } catch (Throwable unused2) {
                            fadeEnt.done = true;
                            return obj;
                        }
                    }
                    return obj;
                }
            }
            return obj;
        } catch (Throwable unused3) {
            return obj;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void startRowAnim(final FadeEnt fadeEnt) {
        if (fadeEnt == null || fadeEnt.done) {
            return;
        }
        try {
            try {
                ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                ofFloat.setDuration(420L);
                ofFloat.setInterpolator(ROW_EASE);
                ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: aurabuyfix.ArtFx.5
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public void onAnimationUpdate(ValueAnimator valueAnimator) {
                        try {
                            ArtFx.writeT(FadeEnt.this.st, ((Float) valueAnimator.getAnimatedValue()).floatValue());
                        } catch (Throwable unused) {
                        }
                    }
                });
                ofFloat.addListener(new AnimatorListenerAdapter() { // from class: aurabuyfix.ArtFx.6
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        try {
                            ArtFx.writeT(FadeEnt.this.st, 1.0f);
                        } catch (Throwable unused) {
                        }
                        FadeEnt.this.done = true;
                    }
                });
                fadeEnt.anim = ofFloat;
                ofFloat.start();
            } catch (Throwable unused) {
                writeT(fadeEnt.st, 1.0f);
                fadeEnt.done = true;
            }
        } catch (Throwable unused2) {
            fadeEnt.done = true;
        }
    }
}
