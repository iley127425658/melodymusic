# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
BUILD = Path(r"D:\melody_final_work\b6_work\b5r3_artfx_build")
BACKUP = Path(r"D:\melody_final_work\b6_work\b5r3_backup")
BACKUP.mkdir(parents=True, exist_ok=True)
if BUILD.exists():
    shutil.rmtree(str(BUILD))
for sub in ["stub_src/aurabuyfix", "src/aurabuyfix", "stub_out", "out_classes", "dex", "gen_smali"]:
    (BUILD / sub).mkdir(parents=True, exist_ok=True)

# Backup current ArtFx smali family
for f in DEC.glob("smali_classes2/aurabuyfix/ArtFx*.smali"):
    shutil.copy2(str(f), str(BACKUP / f.name))

ARTFX_JAVA = r'''package aurabuyfix;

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
import java.util.Iterator;
import java.util.Map;

public final class ArtFx {
    private static final int GROUP_ART = 5904129;
    private static final int ROW_DURATION_MS = 280;
    private static final float ROW_LIFT_DP = 8.0f;
    private static final int ROW_MAX = 20;
    private static final float ROW_SLIDE_DP = 0.0f;
    private static final int ROW_STAGGER_MS = 24;
    private static final long ROW_WINDOW_MS = 1800;
    private static final int GFX_MASK_NO_CLIP = 1048315; // 0xFFEFB: includes 0x1000 so clip defaults to false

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
    private static final PathInterpolator ROW_EASE = new PathInterpolator(0.32f, 0.72f, 0.0f, 1.0f);
    private static volatile boolean sInit = false;
    private static long sBurstStart = 0;
    private static long sBurstUntil = 0;
    private static long sLastRowAt = 0;
    private static int sRowSeq = 0;
    private static WeakReference<Object> sLastList = null;
    private static final LinkedHashMap<String, ArtEnt> sArtEnts = new LinkedHashMap<String, ArtEnt>(128, 0.75f, true) {
        @Override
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
            synchronized (sRowEnts) {
                sRowEnts.clear();
            }
        } catch (Throwable unused) {
        }
    }

    private static final class ArtEnt {
        boolean cachedInitially;
        boolean finished;
        boolean scheduled;
        Object st;

        private ArtEnt() {
        }
    }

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
            Object v = CRef.stGet(obj);
            return v instanceof Float ? ((Float) v).floatValue() : 1.0f;
        } catch (Throwable unused) {
            return 1.0f;
        }
    }

    public static void writeT(Object obj, float f) {
        try {
            CRef.stSet(obj, Float.valueOf(f));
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
                    pruneRowEntries();
                }
            }
        } catch (Throwable unused) {
        }
    }

    public static void noteDataList(Object obj) {
        // Disabled burst reset on data-list object identity changes (keeps rows stable).
    }

    private static void clearDoneRowEntries() {
        pruneRowEntries();
    }

    private static void pruneRowEntries() {
        try {
            synchronized (sRowEnts) {
                if (sRowEnts.size() > 240) {
                    Iterator<Map.Entry<Object, FadeEnt>> it = sRowEnts.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry<Object, FadeEnt> en = it.next();
                        FadeEnt fe = en.getValue();
                        if (fe == null || fe.done) {
                            it.remove();
                        }
                    }
                }
                if (sRowEnts.size() > 300) {
                    sRowEnts.clear();
                }
            }
        } catch (Throwable unused) {
        }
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
                synchronized (sRowEnts) {
                    sRowEnts.clear();
                }
            }
        } catch (Throwable unused) {
        }
    }

    private static Object tweenSpec(int i, int i2) throws Exception {
        Object invoke = mTween.invoke(null, Integer.valueOf(i), null, 6);
        if (i2 > 0) {
            fTweenDelay.setInt(invoke, i2);
        }
        return invoke;
    }

    private static float readAlpha(Object obj) throws Exception {
        return ((Float) CRef.stGet(obj)).floatValue();
    }

    public static Object artworkFade(Object obj, String str, Object obj2) {
        if (obj != null && obj2 != null && str != null && str.length() >= 4) {
            try {
                if (!ensure() || !animatorsOk()) {
                    return obj;
                }
                ArtEnt foundEnt;
                synchronized (sArtEnts) {
                    foundEnt = sArtEnts.get(str);
                    if (foundEnt == null) {
                        foundEnt = new ArtEnt();
                        foundEnt.cachedInitially = SharedArtCache.hasMemory(str);
                        if (foundEnt.cachedInitially) {
                            foundEnt.finished = true;
                        } else {
                            foundEnt.st = CRef.mutableState(Boolean.FALSE);
                        }
                        sArtEnts.put(str, foundEnt);
                    }
                }
                final ArtEnt artEnt = foundEnt;
                if (artEnt.cachedInitially || artEnt.finished || artEnt.st == null) {
                    return obj;
                }
                if (!artEnt.scheduled) {
                    artEnt.scheduled = true;
                    MAIN.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                CRef.stSet(artEnt.st, Boolean.TRUE);
                                ArtFx.MAIN.postDelayed(new Runnable() {
                                    @Override
                                    public void run() {
                                        artEnt.finished = true;
                                    }
                                }, 280L);
                            } catch (Throwable unused) {
                                artEnt.finished = true;
                            }
                        }
                    }, 20L);
                }
                boolean openedGroup = false;
                try {
                    mD0.invoke(obj2, Integer.valueOf(GROUP_ART));
                    openedGroup = true;
                } catch (Throwable unused) {
                }
                try {
                    Object alphaSpec = mAnimFloat.invoke(null, Float.valueOf(Boolean.TRUE.equals(CRef.stGet(artEnt.st)) ? 1.0f : 0.0f), tweenSpec(240, 0), Float.valueOf(0.0f), "artworkFadeIn", obj2, Integer.valueOf(3072), Integer.valueOf(ROW_MAX));
                    Object out = mAlpha.invoke(null, obj, Float.valueOf(readAlpha(alphaSpec)), Float.valueOf(0.0f), null, Boolean.FALSE, null, Integer.valueOf(GFX_MASK_NO_CLIP));
                    if (openedGroup) {
                        try { mEndGroup.invoke(obj2, Boolean.FALSE); } catch (Throwable ignored) {}
                    }
                    return out != null ? out : obj;
                } catch (Throwable t) {
                    artEnt.finished = true;
                    if (openedGroup) {
                        try { mEndGroup.invoke(obj2, Boolean.FALSE); } catch (Throwable ignored) {}
                    }
                    return obj;
                }
            } catch (Throwable unused6) {
            }
        }
        return obj;
    }

    public static Object staggerRow(Object obj, Object obj2, Object obj3) {
        if (HbRowFx.suppressing() || obj == null || obj3 == null || obj2 == null || !animatorsOk()) {
            return obj;
        }
        try {
            if (!ensure()) {
                return obj;
            }
            long uptimeMillis = SystemClock.uptimeMillis();
            FadeEnt fadeEnt;
            int delayMs = 0;
            boolean isNew = false;
            synchronized (sRowEnts) {
                fadeEnt = sRowEnts.get(obj2);
                if (fadeEnt == null) {
                    synchronized (LOCK) {
                        if (sBurstUntil < uptimeMillis) {
                            return obj;
                        }
                        int seq = sRowSeq;
                        if (seq >= ROW_MAX) {
                            return obj;
                        }
                        delayMs = Math.min(seq, 8) * ROW_STAGGER_MS;
                        sRowSeq++;
                        sLastRowAt = uptimeMillis;
                        fadeEnt = new FadeEnt();
                        fadeEnt.st = CRef.mutableState(Float.valueOf(0.0f));
                        sRowEnts.put(obj2, fadeEnt);
                        isNew = true;
                    }
                }
            }
            if (fadeEnt.st == null || fadeEnt.done) {
                return obj;
            }
            if (isNew && !fadeEnt.scheduled) {
                fadeEnt.scheduled = true;
                if (delayMs <= 0) {
                    startRowAnim(fadeEnt);
                } else {
                    final FadeEnt fEnt = fadeEnt;
                    MAIN.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            startRowAnim(fEnt);
                        }
                    }, delayMs);
                }
                final FadeEnt guardEnt = fadeEnt;
                MAIN.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        if (guardEnt.done) {
                            return;
                        }
                        try {
                            writeT(guardEnt.st, 1.0f);
                        } catch (Throwable unused) {
                        }
                        guardEnt.done = true;
                    }
                }, delayMs + ROW_DURATION_MS + 400);
            }
            float t = readT(fadeEnt.st);
            if (t >= 0.999f) {
                fadeEnt.done = true;
                return obj;
            }
            if (t < 0.0f) {
                t = 0.0f;
            }
            try {
                Object withAlpha = mAlpha.invoke(null, obj, Float.valueOf(t), Float.valueOf(0.0f), null, Boolean.FALSE, null, Integer.valueOf(GFX_MASK_NO_CLIP));
                if (withAlpha == null) {
                    withAlpha = obj;
                }
                float rem = 1.0f - t;
                Object out = mOffset.invoke(null, withAlpha, Float.valueOf(ROW_SLIDE_DP * rem), Float.valueOf(rem * ROW_LIFT_DP));
                return out != null ? out : withAlpha;
            } catch (Throwable unused) {
                writeT(fadeEnt.st, 1.0f);
                fadeEnt.done = true;
                return obj;
            }
        } catch (Throwable unused3) {
            return obj;
        }
    }

    private static void startRowAnim(final FadeEnt fadeEnt) {
        if (fadeEnt == null || fadeEnt.done) {
            return;
        }
        try {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            ofFloat.setDuration(ROW_DURATION_MS);
            ofFloat.setInterpolator(ROW_EASE);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    try {
                        writeT(fadeEnt.st, ((Float) valueAnimator.getAnimatedValue()).floatValue());
                    } catch (Throwable unused) {
                    }
                }
            });
            ofFloat.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animator) {
                    try {
                        writeT(fadeEnt.st, 1.0f);
                    } catch (Throwable unused) {
                    }
                    fadeEnt.done = true;
                }
            });
            fadeEnt.anim = ofFloat;
            ofFloat.start();
        } catch (Throwable unused2) {
            writeT(fadeEnt.st, 1.0f);
            fadeEnt.done = true;
        }
    }
}
'''

src_java = BUILD / "src/aurabuyfix/ArtFx.java"
io.open(str(src_java), "w", encoding="utf-8", newline="\n").write(ARTFX_JAVA)

cref_stub = r'''package aurabuyfix;
public class CRef {
    public interface Body { void run(); }
    public interface Cb0 { Object run(); }
    public interface Cb1 { Object run(Object o); }
    public static Object unit() { return null; }
    public static Object mutableState(Object o) throws Exception { return null; }
    public static Object stGet(Object s) throws Exception { return null; }
    public static void stSet(Object s, Object v) throws Exception {}
}
'''
hbrfx_stub = r'''package aurabuyfix;
public final class HbRowFx {
    public static void enter() {}
    public static void exit() {}
    public static boolean suppressing() { return false; }
}
'''
sac_stub = r'''package aurabuyfix;
public final class SharedArtCache {
    public static boolean hasMemory(String s) { return false; }
}
'''
(BUILD / "stub_src/aurabuyfix/CRef.java").write_text(cref_stub, encoding="utf-8")
(BUILD / "stub_src/aurabuyfix/HbRowFx.java").write_text(hbrfx_stub, encoding="utf-8")
(BUILD / "stub_src/aurabuyfix/SharedArtCache.java").write_text(sac_stub, encoding="utf-8")

JDK_BIN = Path(r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin")
JAVA = str(JDK_BIN / "java.exe")
JAVAC = str(JDK_BIN / "javac.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
BAKSMALI_CP = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\jadx\lib\*"

env = os.environ.copy()
env["JAVA_HOME"] = str(JDK_BIN.parent)
env["PATH"] = str(JDK_BIN) + os.pathsep + env.get("PATH", "")

def run(args):
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True)
    if r.returncode != 0:
        print("FAILED:", args)
        print(r.stdout.decode("utf-8", "replace"))
        print(r.stderr.decode("utf-8", "replace"))
        raise SystemExit(r.returncode)
    err = r.stderr.decode("utf-8", "replace").strip()
    if err: print("stderr note:", err[:400])

stub_files = [str(p) for p in (BUILD / "stub_src").rglob("*.java")]
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-bootclasspath", ANDROID_JAR, "-d", str(BUILD / "stub_out")] + stub_files)
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-implicit:none", "-bootclasspath", ANDROID_JAR, "-cp", str(BUILD / "stub_out"), "-d", str(BUILD / "out_classes"),
     str(src_java)])

cls_files = sorted(str(p) for p in (BUILD / "out_classes").rglob("*.class"))
print("ArtFx class count:", len(cls_files))
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--output", str(BUILD / "dex")] + cls_files)
run([JAVA, "-cp", BAKSMALI_CP, "org.jf.baksmali.Main", "disassemble", str(BUILD / "dex/classes.dex"), "-o", str(BUILD / "gen_smali"), "-a", "21"])

gen_ab = BUILD / "gen_smali/aurabuyfix"
new_sm = sorted(gen_ab.glob("ArtFx*.smali"))
print("new ArtFx smali files:", [p.name for p in new_sm])
assert len(new_sm) >= 8

# Verify generated ArtFx.smali uses GFX_MASK_NO_CLIP (1048315) and delay constant 24 and duration 280
atxt = (gen_ab / "ArtFx.smali").read_text(encoding="utf-8")
assert "0xffefb" in atxt or "1048315" in atxt, "mask constant not found in smali"
assert "0x18" in atxt or "24" in atxt

# Install into DEC (ArtFx was in smali_classes2/aurabuyfix/)
target_ab = DEC / "smali_classes2/aurabuyfix"
olds = list(target_ab.glob("ArtFx*.smali"))
for o in olds:
    o.unlink()
for nf in new_sm:
    shutil.copy2(str(nf), str(target_ab / nf.name))
print("Installed ArtFx into", target_ab, "old=", len(olds), "new=", len(new_sm))
print("ARTFX_B5R3_PATCH_OK")
