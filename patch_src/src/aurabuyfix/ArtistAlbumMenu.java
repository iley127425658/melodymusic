package aurabuyfix;

import java.lang.reflect.Method;

/**
 * Adds native settings section groups into "艺术家与专辑" settings page (rl LazyColumn):
 * - 歌手页显示字段: 简介 / 地区 / 风格 / 出道年份 / 作品数量 (default on)
 * - 专辑页显示字段: 发行日期 / 曲风 / 时长 / 唱片公司 / 版权信息 (default on)
 * - 无图占位样式: 默认剪影 / 首字母占位 / 歌手艺术字
 * Uses the App's own h21.c / h21.f / pf2.d composables for 100% native look & feel.
 */
public final class ArtistAlbumMenu {
    private static final String[] PH_OPTIONS = {"默认剪影", "首字母占位", "歌手艺术字"};

    private static Object sCardArtist = null;
    private static Object sCardAlbum = null;
    private static Object sCardPh = null;
    private static Method mRg3Item = null;

    private ArtistAlbumMenu() {
    }

    public static void append(Object rg3) {
        try {
            if (rg3 == null) return;
            ensureInit();
            if (mRg3Item != null) {
                if (sCardArtist != null) mRg3Item.invoke(null, rg3, null, sCardArtist, Integer.valueOf(3));
                if (sCardAlbum != null) mRg3Item.invoke(null, rg3, null, sCardAlbum, Integer.valueOf(3));
                if (sCardPh != null) mRg3Item.invoke(null, rg3, null, sCardPh, Integer.valueOf(3));
            }
        } catch (Throwable t) {
            StartupGuard.logHookError(t);
        }
    }

    private static synchronized void ensureInit() throws Throwable {
        if (sCardArtist != null) return;
        Class<?> clsRg3 = CRef.cls("rg3");
        mRg3Item = clsRg3.getMethod("m0", clsRg3, Object.class, CRef.cls("cd2"), Integer.TYPE);
        mRg3Item.setAccessible(true);

        sCardArtist = AuraPanelUi.makeSectionItem(0x51a3c101, "歌手页显示字段", new AuraPanelUi.RowContent() {
            @Override
            public void render(Object composer) throws Throwable {
                addPrefSwitch(composer, 0x51a3d101, "简介", "显示歌手简介与资料描述", ArtistAlbumFx.K_ARTIST_BIO);
                addPrefSwitch(composer, 0x51a3d102, "地区", "显示歌手所属地区（有地区数据时显示）", ArtistAlbumFx.K_ARTIST_REGION);
                addPrefSwitch(composer, 0x51a3d103, "风格", "从本地歌曲标签读取音乐风格（有数据时显示）", ArtistAlbumFx.K_ARTIST_GENRE);
                addPrefSwitch(composer, 0x51a3d104, "出道年份", "显示出道年份或最早作品年份（有数据时显示）", ArtistAlbumFx.K_ARTIST_YEAR);
                addPrefSwitch(composer, 0x51a3d105, "作品数量", "显示歌曲数量与专辑数量统计", ArtistAlbumFx.K_ARTIST_COUNT);
            }
        });

        sCardAlbum = AuraPanelUi.makeSectionItem(0x51a3c102, "专辑页显示字段", new AuraPanelUi.RowContent() {
            @Override
            public void render(Object composer) throws Throwable {
                addPrefSwitch(composer, 0x51a3d201, "发行日期", "显示专辑发行时间 / 日期信息", ArtistAlbumFx.K_ALBUM_DATE);
                addPrefSwitch(composer, 0x51a3d202, "曲风", "从本地歌曲标签读取曲风（有标签时显示）", ArtistAlbumFx.K_ALBUM_GENRE);
                addPrefSwitch(composer, 0x51a3d203, "时长", "显示专辑歌曲总时长", ArtistAlbumFx.K_ALBUM_DURATION);
                addPrefSwitch(composer, 0x51a3d204, "唱片公司", "显示发行公司 / 唱片公司", ArtistAlbumFx.K_ALBUM_LABEL);
                addPrefSwitch(composer, 0x51a3d205, "版权信息", "显示专辑版权说明文字", ArtistAlbumFx.K_ALBUM_COPY);
            }
        });

        sCardPh = AuraPanelUi.makeSectionItem(0x51a3c103, "无图占位样式", new AuraPanelUi.RowContent() {
            @Override
            public void render(Object composer) throws Throwable {
                AuraPanelUi.addChoice(composer, 0x51a3d301, "占位样式", PH_OPTIONS, ArtistAlbumFx.getPhMode(),
                        new AuraPanelUi.ChoiceCb() {
                            @Override
                            public void onChoice(int index) {
                                ArtistAlbumFx.setPhMode(index);
                            }
                        });
            }
        });
    }

    private static void addPrefSwitch(Object composer, int groupKey, String title, String summary, final String key) {
        AuraPanelUi.addSwitch(composer, groupKey, title, summary, ArtistAlbumFx.getPref(key, true),
                new AuraPanelUi.SwitchCb() {
                    @Override
                    public void onChange(boolean checked) {
                        ArtistAlbumFx.setPref(key, checked);
                    }
                });
    }
}
