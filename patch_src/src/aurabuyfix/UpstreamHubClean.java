package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;

public final class UpstreamHubClean {
    private UpstreamHubClean() {}

    private static Class c(String name) throws Exception {
        Method m = Class.forName("aurabuyfix.CRef").getDeclaredMethod("cls", String.class);
        m.setAccessible(true);
        return (Class) m.invoke(null, name);
    }

    private static Method mAddToggle;
    private static Method mF0;
    private static Class clsHub;

    private static void initRefs() throws Exception {
        if (mAddToggle == null) {
            clsHub = Class.forName("aurabuyfix.UpstreamHub");
            mAddToggle = clsHub.getDeclaredMethod("addToggle",
                Object.class, String.class, boolean.class, String.class, String.class, Runnable.class);
            mAddToggle.setAccessible(true);
            Method[] cms = Class.forName("aurabuyfix.CRef").getDeclaredMethods();
            for (int i = 0; i < cms.length; i++) {
                if ("f0".equals(cms[i].getName()) && cms[i].getParameterTypes().length == 1) {
                    mF0 = cms[i];
                    mF0.setAccessible(true);
                    break;
                }
            }
        }
    }

    private static void logErr(Throwable t) {
        try {
            Method m = Class.forName("aurabuyfix.StartupGuard").getDeclaredMethod("logHookError", Throwable.class);
            m.setAccessible(true);
            m.invoke(null, t);
        } catch (Throwable ignored) {}
    }

    private static void safeToggle(Object composer, String key, boolean defVal, String title, String summary, String runnableInnerName) {
        try {
            initRefs();
            Runnable r = null;
            if (runnableInnerName != null) {
                r = (Runnable) Class.forName("aurabuyfix." + runnableInnerName).getDeclaredConstructor().newInstance();
            }
            mAddToggle.invoke(null, composer, key, Boolean.valueOf(defVal), title, summary, r);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static boolean callStaticBool(String clsName, String mName, boolean fallback) {
        try {
            Method m = Class.forName(clsName).getDeclaredMethod(mName);
            m.setAccessible(true);
            Object r = m.invoke(null);
            if (r instanceof Boolean) return ((Boolean) r).booleanValue();
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static void safeClickRun(Object composer, String title, String summary, Runnable r) {
        try {
            initRefs();
            if (r == null) return;
            Constructor cbCtor = Class.forName("aurabuyfix.UpstreamHub$18").getDeclaredConstructor(Runnable.class);
            cbCtor.setAccessible(true);
            Object cbObj = cbCtor.newInstance(r);
            Object lc2Obj = mF0.invoke(null, cbObj);
            Class h21 = c("h21");
            Method mD = null;
            Method[] ms = h21.getDeclaredMethods();
            for (int i = 0; i < ms.length; i++) {
                if ("d".equals(ms[i].getName()) && ms[i].getParameterTypes().length == 8) {
                    mD = ms[i];
                    break;
                }
            }
            if (mD == null) throw new NoSuchMethodException("h21.d");
            mD.setAccessible(true);
            boolean hasSum = summary != null && summary.length() > 0;
            int mask = hasSum ? 0x0c : 0x0e;
            mD.invoke(null, title, hasSum ? summary : null, Boolean.valueOf(true), null, lc2Obj, composer, Integer.valueOf(0), Integer.valueOf(mask));
        } catch (Throwable t) {
            logErr(t);
        }
    }

    public static void render(Object composer) {
        if (composer == null) return;
        try { ModelIdleGuard.ensureStarted(); } catch (Throwable ignored) {}
        try { MemGuard.ensureInit(); } catch (Throwable ignored) {}

        safeToggle(composer, "ai_word_lyrics_enabled", true, "AI 逐字歌词",
            "自动匹配歌词逐字时间轴，无逐字时平滑过渡", null);
        safeToggle(composer, "intro_wait_dots", true, "前奏等待动效",
            "前奏较长时显示呼吸小点", null);
        safeToggle(composer, "high_refresh_rate_enabled", false, "高刷新率适配",
            "优先使用屏幕最高刷新率显示", "UpstreamHub$6");
        safeToggle(composer, "kugou_fix_enabled", true, "酷狗音源修复",
            "修复酷狗歌名、星标与歌单显示问题", null);

        boolean lbDef = callStaticBool("aurabuyfix.ListenBrainzHub", "enabled", false);
        safeToggle(composer, "listenbrainz_enabled_mirror", lbDef, "ListenBrainz 听歌上报",
            "自动同步听歌记录到 ListenBrainz", null);

        // Single unified ambient entry (name unified as 伴听氛围声)
        safeClickRun(composer, "伴听氛围声", ambientSubtitle(), new Runnable() {
            public void run() {
                try { AmbientSheet.showDialog(null, false); } catch (Throwable ignored) {}
            }
        });

        // Login state self-check row
        safeClickRun(composer, "三平台登录状态", loginSubtitle(), new Runnable() {
            public void run() {
                try { LoginGuard.showPanel(null); } catch (Throwable ignored) {}
            }
        });
    }

    private static String ambientSubtitle() {
        try {
            return AmbientSynth.isEnabled() ? "已开启 · 点击调节环境声与场景预设" : "未开启 · 点击开启环境声与场景预设";
        } catch (Throwable t) {
            return "调节环境声与场景预设";
        }
    }

    private static String loginSubtitle() {
        try { return LoginGuard.summaryLine(); } catch (Throwable t) { return "QQ / 酷狗 / 网易云登录状态自检与重登"; }
    }
}
