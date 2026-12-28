package aurabuyfix;

import java.lang.reflect.Method;

/**
 * Adds "歌词样式" native settings section into the Lyrics settings LazyColumn (n24).
 * Uses the App's own h21.c section card + pf2.d option selector composables so UI matches native settings.
 */
public final class LyricStyleMenu {
    private static final String[] NAMES = {
            "默认（原生逐字）",
            "纯净渐变卡拉 OK",
            "逐字弹性跃动",
            "柔光呼吸晕染",
            "流光掠影（当前句）"
    };

    private static Object sItemJ21 = null;
    private static Method mRg3Item = null;

    private LyricStyleMenu() {
    }

    public static void append(Object rg3) {
        try {
            if (rg3 == null) return;
            ensureInit();
            if (mRg3Item != null && sItemJ21 != null) {
                mRg3Item.invoke(null, rg3, null, sItemJ21, Integer.valueOf(3));
            }
        } catch (Throwable t) {
            StartupGuard.logHookError(t);
        }
    }

    private static synchronized void ensureInit() throws Throwable {
        if (sItemJ21 != null) return;
        Class<?> clsRg3 = CRef.cls("rg3");
        mRg3Item = clsRg3.getMethod("m0", clsRg3, Object.class, CRef.cls("cd2"), Integer.TYPE);
        mRg3Item.setAccessible(true);

        sItemJ21 = AuraPanelUi.makeSectionItem(0x4c7951a1, "歌词样式", new AuraPanelUi.RowContent() {
            @Override
            public void render(Object composer) throws Throwable {
                int cur = 0;
                try {
                    cur = AuraPanelUi.clamp(LyricStyleFx.readMode(), 0, NAMES.length - 1);
                } catch (Throwable ignored) {
                }
                AuraPanelUi.addChoice(composer, 0x4c795201, "样式效果", NAMES, cur, new AuraPanelUi.ChoiceCb() {
                    @Override
                    public void onChoice(int index) {
                        try {
                            LyricStyleFx.saveMode(AuraPanelUi.clamp(index, 0, NAMES.length - 1));
                        } catch (Throwable t) {
                            StartupGuard.logHookError(t);
                        }
                    }
                });
            }
        });
    }
}
