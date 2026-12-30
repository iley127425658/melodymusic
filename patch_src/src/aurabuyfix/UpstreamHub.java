package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Unified settings card injected into Settings "功能" group right after AuraViz.renderSettings.
 * Uses native host row composables via CRef bridge:
 *   h21.f(title, summary, checked, enabled, nc2, yd2, 0, 0x2)   -> native Switch row
 *   h21.b(title, summary, value, lc2, null, yd2, 0, 0x10)      -> native clickable row
 * States are Compose MutableState via CRef.mutableState/stSet so rows recompose immediately.
 */
public final class UpstreamHub {
    private static final int GROUP_KEY = 0x4D55B719;
    private static final Map<String, Object> boolStates = new HashMap<String, Object>();
    private static final Map<String, Object> strStates = new HashMap<String, Object>();
    private static final AtomicBoolean initialized = new AtomicBoolean(false);

    private static Method mH21F, mH21B, mH21K;
    private static Field fH21ModDefault;
    private static Object defaultModifierObj;

    private UpstreamHub() {}

    /** Called from AuraApplication.onCreate to start background services once per cold start. */
    public static void init(android.content.Context ctx) {
        try {
            try { ListenStatTracker.start(ctx); } catch (Throwable t) { try { StartupGuard.logHookError(t); } catch (Throwable ignored) {} }
            if (!initialized.compareAndSet(false, true)) return;
            HubEnv.init(ctx);
            AmbientSynth.init(); // cold-start forces enabled=false
            ListenBrainzHub.start();
            SnapshotCache.onColdStart();
            android.app.Activity a0 = HubEnv.topActivity();
            if (a0 != null) HighRefreshRate.applyTo(a0);
        } catch (Throwable t) {
            try { initialized.set(false); } catch (Throwable ignored) {}
        }
    }

    public static void renderSettings(final Object obj) {
        if (obj == null) return;
        try {
            init(obj instanceof android.content.Context ? (android.content.Context) obj : HubEnv.appContext());
            CRef.group(obj, GROUP_KEY, new CRef.Body() {
                public void run() throws Throwable {
                    renderInner(obj);
                }
            });
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static void ensureMethods() throws Exception {
        if (mH21F != null && mH21B != null) return;
        Class<?> h21 = CRef.cls("h21");
        mH21F = h21.getMethod("f", String.class, String.class, boolean.class, boolean.class,
                CRef.cls("nc2"), CRef.cls("yd2"), int.class, int.class);
        mH21B = h21.getMethod("b", String.class, String.class, String.class,
                CRef.cls("lc2"), CRef.cls("xy2"), CRef.cls("yd2"), int.class, int.class);
    }

    private static void renderInner(final Object obj) throws Throwable {
        ensureMethods();
        // section header row (non-action info)
        addClick(obj, "上游增强与混音扩展", "由 MelodyMusic 扩展设置统一管理 · 点各项进入详细配置", "15 项已加载", new Runnable() {
            public void run() {
                HubDialogs.showInfoDialog("上游增强功能总览",
                        "• #4 CoverFlow 甩动阻尼/弹簧/阴影与去中心卡描边\n" +
                        "• #5 一镜展开统一压暗与背景模糊倍率\n" +
                        "• #6 听歌海报模板（上游 5 套周期配色 / 暗夜极光）\n" +
                        "• #7 心动页排版边距与本地收藏辅助\n" +
                        "• #8 酷狗星标回弹 / 空歌单补曲 / 歌名键序\n" +
                        "• #9 首页羽化渐变与动效功耗优化\n" +
                        "• #11 QQ 官方 vkey 流下载与魔数命名\n" +
                        "• #12 批量只补空白标签与封面\n" +
                        "• #13 ListenBrainz 加密令牌听歌上报\n" +
                        "• #15 AI 中/日/英逐字歌词（原生渲染注入）\n" +
                        "• #17 Apple Music 风格前奏等待点\n" +
                        "• #21 四层伴听环境声合成器（不占音频焦点）\n" +
                        "• #27/#28/#29 AuraPlayer 交接、高刷与 DSP/取色加速");
            }
        });

        // --- Lyrics & visual ---
        addGatedToggle(obj, PatchFlags.AI_WORD_HOOK, "ai_word_lyrics_enabled", true, "AI 逐字歌词（#15）",
                "已有原生逐字自动保留；无逐字借曲库词轴（KRC/TTML）+ 中/日/英分词对齐，喂入原生歌词渲染", null);
        addToggle(obj, "ai_word_borrow_catalog", true, "AI 逐字曲库借轴", "后台联网借 Kugou KRC 与 AMLL TTML 真实逐词时间轴，失败自动用本地分词兜底", null);
        addGatedToggle(obj, PatchFlags.INTRO_HOOK, "intro_wait_dots", true, "前奏等待小点（#17）", "前奏 ≥1.2 秒时首句前显示呼吸小点与交接脉冲，平滑进入第一行", null);

        addGatedToggle(obj, PatchFlags.SEAMLESS_DIM_HOOK, "seamless_dim_fix", true, "一镜展开统一压暗（#5）", "展开与返回全程使用同一 smoothstep 压暗曲线，消除返回突变", null);
        addClick(obj, "一镜展开背景模糊倍率", "调整展开页背景毛玻璃模糊强度（0% 关闭模糊）", Math.round(HubEnv.prefFloat("seamlessBackdropBlurScale", 1f) * 100) + "%",
                new Runnable() { public void run() { HubDialogs.showFloatSliderDialog("背景模糊倍率", "模糊强度", HubEnv.prefFloat("seamlessBackdropBlurScale", 1f), 0f, 1f, "seamlessBackdropBlurScale", 1f); } });

        addGatedToggle(obj, PatchFlags.CF_HOOK, "coverflow_plus_enabled", true, "CoverFlow 进阶手感（#4）", "甩动阻尼 .86→.90、弹簧刚度 320→380、甩动速度 -4..4，手感更利落", null);
        addGatedToggle(obj, PatchFlags.CF_HOOK, "coverflow_shadow_fix", true, "CoverFlow 去描边与柔和投影", "去掉中心卡 1dp 描边、加大纵向阴影留白、shadowElevation 22→18", null);
        addGatedToggle(obj, PatchFlags.EDGE_FADE_HOOK, "home_edge_fade_fix", true, "首页左右羽化对称优化（#9）", "羽化宽度 32dp，alpha stops (.30/.62) 镜像使用正序 positions 避免横向 Brush 失效", null);

        addGatedToggle(obj, PatchFlags.HB_PAD_HOOK, "heartbeat_full_bleed", true, "心动页私人 FM 满宽排版（#7）", "去掉私人 FM 卡片外层 18dp 横向留白，歌词与推荐列表更紧凑", null);
        addClick(obj, "本地收藏查看（#7）", "点击查看宿主 FavLib 本地收藏真实计数与明细", "查看", new Runnable() { public void run() { LocalFavHub.showLocalFavDialog(); } });

        // Poster template live switcher
        addStrStateClick(obj, posterKeyState(), new Runnable() { public void run() { HubDialogs.showInfoDialog("海报模板", "在听歌统计页导出海报后，点击预览弹窗中的「切换模板」即可在 5 套模板间循环切换：经典海湾蓝 / 上游周期配色 / 暗夜极光玻璃 / 浅色极简 / 深色玻璃；预览弹窗还支持勾选模块自动顺排与 QQ/微信渠道分享。"); } });

        addToggle(obj, "high_refresh_rate_enabled", true, "高刷帧率调度（#28）", "为当前 Activity 选择最高刷新率 Display.Mode，冷启动与切页持续生效", new Runnable() {
            public void run() {
                android.app.Activity a = HubEnv.topActivity();
                if (a != null) HighRefreshRate.applyTo(a);
            }
        });

        addClick(obj, "本地曲库快照与元数据缓存（#28）", "按扫描签名与修改时间指纹落盘快照；128 条 LRU 缓存", "保存/管理", new Runnable() {
            public void run() { HubDialogs.showSnapshotDialog(); }
        });

        // --- Kugou & download & tag ---
        addGatedToggle(obj, PatchFlags.KUGOU_HOOK, "kugou_fix_enabled", true, "酷狗三修复（#8）", "歌名优先 name 不用 remark；收藏歌单自动分页补歌曲；星标别名防回弹", null);
        addStrStateStatus(obj, "kugou_fix_status", KugouFix.statusSummary(), new Runnable() { public void run() { HubDialogs.showInfoDialog("酷狗修复详情", KugouFix.statusSummary()); } });

        addClick(obj, "QQ 音乐批量下载（#11）", "官方 vkey 解析 https 流、真实魔数扩展名、封面 Referer 与内嵌封面", "进入多选", new Runnable() {
            public void run() { HubDialogs.showQqDownloadDialog(); }
        });
        addClick(obj, "自定义 QQ 解析接口（可选）", "留空则仅用官方 vkey；填入后支持 {mid} 占位符", HubEnv.prefStr("qq_custom_api", "").length() > 0 ? "已自定义" : "官方 vkey", new Runnable() {
            public void run() { HubDialogs.showTextInputDialog("自定义解析接口", "https://example.com/api?mid={mid}", HubEnv.prefStr("qq_custom_api", ""), "qq_custom_api"); }
        });
        addClick(obj, "批量补全歌曲标签（#12）", "只补空白字段，支持 MP3 ID3 与 FLAC Vorbis/封面，系统权限请求", "扫描", new Runnable() {
            public void run() { HubDialogs.showTagScanDialog(); }
        });

        // --- Mixing / AuraPlayer ---
        addGatedToggle(obj, PatchFlags.MIX_GUARD_HOOK, "mix_handoff_guard_v2", true, "混音交接保护增强（#27）", "交接同格式时不 flush 输出、EOF 保持桥接块过渡，避免断音与旧淡入残留", null);
        addClick(obj, "原生采样率修正库状态", "AuraPlayer libaura_audio_engine.so updateSampleRate 修正模块信息", "查看", new Runnable() {
            public void run() { HubDialogs.showInfoDialog("原生 .so 状态", NativePatchInfo.statusText()); }
        });

        addClick(obj, "DSP 与原生采样率引擎（#27/#29）", "原生 C++ libaura_audio_engine.so 已编译含 updateSampleRate 动态重算", "说明", new Runnable() { public void run() { HubDialogs.showInfoDialog("DSP 优化说明", NativePatchInfo.statusText() + "\n\n纯 Java DspOptim 预计算模块已随包并通过单测；为不破坏 Java 回退音频链数据流，未对混淆 DSP 内层循环做强改。"); } });
        addGatedToggle(obj, PatchFlags.COVER_SAMPLE_HOOK, "cover_fast_sample", true, "封面取色批量采样加速（#29）", "Bitmap.getPixels 分块读取替代 4096 次 getPixel，采样结果与原逻辑逐像素一致", null);

        // --- ListenBrainz ---
        addToggle(obj, "listenbrainz_enabled_mirror", ListenBrainzHub.enabled(), "ListenBrainz 听歌上报（#13）", "令牌 Keystore AES/GCM 加密存储，达标单首发后先发 playing_now（与上游协议值一致），不影响网易上报", null);
        // Override mirror pref listener via custom binding below: listenbrainzEnabledSync handles state
        addStrStateStatus(obj, "listenbrainz_status", ListenBrainzHub.statusText(), new Runnable() {
            public void run() { HubDialogs.showListenBrainzDialog(new Runnable() { public void run() { refreshStrState("listenbrainz_status", ListenBrainzHub.statusText()); } }); }
        });

        // --- Ambient soundscape ---
        addToggle(obj, "ambient_master_switch", AmbientSynth.isEnabled(), "伴听氛围环境声（#21）", "黑胶/细雨/壁炉/海浪四层纯代码合成，不占音频焦点，每次冷启动默认关闭", null);
        addToggle(obj, "ambient_follow_switch", AmbientSynth.isFollowPlayback(), "伴听跟随音乐启停", "音乐暂停时伴听自动淡停，恢复播放时淡入", null);
        addClick(obj, "伴听混音台与预设", "调节四层音量与主音量，一键切换黑胶咖啡馆/雨夜书房/冬日壁炉/深海潮汐", "打开", new Runnable() {
            public void run() { HubDialogs.showAmbientDialog(null); }
        });
    }

    private static String posterKeyState() { return "poster_tpl_short"; }

    // ---------- Native row renderers backed by Compose MutableState ----------

    private static Object getBoolState(final String key, boolean def) {
        boolean mirror = key.equals("ambient_master_switch") || key.equals("ambient_follow_switch") || key.equals("listenbrainz_enabled_mirror");
        boolean real = key.equals("ambient_master_switch") ? AmbientSynth.isEnabled()
                : key.equals("ambient_follow_switch") ? AmbientSynth.isFollowPlayback()
                : key.equals("listenbrainz_enabled_mirror") ? ListenBrainzHub.enabled() : def;
        synchronized (boolStates) {
            Object st = boolStates.get(key);
            if (st != null) { if (mirror) try { CRef.stSet(st, Boolean.valueOf(real)); } catch (Throwable ignored) {} return st; }
            st = CRef.mutableState(Boolean.valueOf(mirror ? real : HubEnv.prefBool(key, def)));
            boolStates.put(key, st);
            return st;
        }
    }

    private static boolean readBool(Object st, boolean fallback) {
        try { Object v = CRef.stGet(st); return v instanceof Boolean ? ((Boolean) v).booleanValue() : fallback; } catch (Throwable t) { return fallback; }
    }

    private static void addGatedToggle(final Object obj, boolean hookPresent, final String prefKey, boolean defaultVal, String title, String summary, final Runnable extraAction) throws Throwable {
        if (!hookPresent) {
            addClick(obj, title, summary + "（当前底包未命中该原生 smali 锚点，不渲染空开关）", "未命中",
                    new Runnable() { public void run() { HubDialogs.showInfoDialog("当前底包未命中锚点", "此功能对应的宿主混淆锚点未在本次底包中命中，因此不显示假开关。详情见构建交接报告中的逐项命中表。"); } });
            return;
        }
        addToggle(obj, prefKey, defaultVal, title, summary, extraAction);
    }

    private static void addToggle(final Object obj, final String prefKey, boolean defaultVal, String title, String summary, final Runnable extraAction) throws Throwable {
        if (obj == null) return;
        final Object state = getBoolState(prefKey, defaultVal);
        boolean val = readBool(state, defaultVal);
        Object cb = CRef.f1(new CRef.Cb1() {
            public Object run(Object o) {
                boolean nv = o instanceof Boolean ? ((Boolean) o).booleanValue() : false;
                CRef.stSet(state, Boolean.valueOf(nv));
                if ("ambient_master_switch".equals(prefKey)) {
                    AmbientSynth.setEnabled(nv);
                    HubEnv.putBool(prefKey, AmbientSynth.isEnabled());
                } else if ("ambient_follow_switch".equals(prefKey)) {
                    AmbientSynth.setFollowPlayback(nv);
                    HubEnv.putBool(prefKey, AmbientSynth.isFollowPlayback());
                } else if ("listenbrainz_enabled_mirror".equals(prefKey)) {
                    ListenBrainzHub.setEnabled(nv);
                } else {
                    HubEnv.putBool(prefKey, nv);
                }
                if (extraAction != null) {
                    // Note: extraAction for those special toggles already handled above where side-effect known
                    if (!prefKey.startsWith("ambient_") && !prefKey.startsWith("listenbrainz_")) extraAction.run();
                }
                return CRef.unit();
            }
        });
        mH21F.invoke(null, title, summary != null ? summary : "", Boolean.valueOf(val), Boolean.TRUE, cb, obj, Integer.valueOf(0), Integer.valueOf(0x2));
    }

    private static void addClick(Object obj, String title, String summary, String value, final Runnable action) throws Throwable {
        if (obj == null) return;
        Object cb = CRef.f0(new CRef.Cb0() {
            public Object run() {
                try { action.run(); } catch (Throwable ignored) {}
                return CRef.unit();
            }
        });
        mH21B.invoke(null, title, summary != null ? summary : "", value != null ? value : "", cb, null, obj, Integer.valueOf(0), Integer.valueOf(0x10));
    }

    private static Object getStrState(String key, String initial) {
        synchronized (strStates) {
            Object st = strStates.get(key);
            if (st != null) return st;
            st = CRef.mutableState(initial != null ? initial : "");
            strStates.put(key, st);
            return st;
        }
    }

    private static void refreshStrState(String key, String val) {
        synchronized (strStates) {
            Object st = strStates.get(key);
            if (st != null) try { CRef.stSet(st, val); } catch (Throwable ignored) {}
        }
    }

    private static void addStrStateClick(Object obj, String stateKey, final Runnable action) throws Throwable {
        final String[] vals = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃", "浅色极简", "深色玻璃"};
        int initMode = HubEnv.prefs().getInt("poster_template_mode", 1);
        if (initMode < 0 || initMode >= 5) initMode = 1;
        Object st = getStrState(stateKey, vals[initMode]);
        final Object finalSt = st;
        Object cb = CRef.f0(new CRef.Cb0() {
            public Object run() {
                int cur = HubEnv.prefs().getInt("poster_template_mode", 1);
                if (cur < 0 || cur >= 5) cur = 1;
                int next = (cur + 1) % 5;
                HubEnv.prefs().edit().putInt("poster_template_mode", next).apply();
                try { CRef.stSet(finalSt, vals[next]); } catch (Throwable ignored) {}
                if (action != null) {}
                return CRef.unit();
            }
        });
        int cm = HubEnv.prefs().getInt("poster_template_mode", 1);
        if (cm < 0 || cm >= 5) cm = 1;
        String curVal = vals[cm];
        CRef.stSet(st, curVal);
        Object val = CRef.stGet(st);
        mH21B.invoke(null, "听歌海报模板", "5 套模板：经典海湾蓝 / 上游周期配色 / 暗夜极光玻璃 / 浅色极简 / 深色玻璃；预览页可一键循环切换并勾选模块", String.valueOf(val), cb, null, obj, Integer.valueOf(0), Integer.valueOf(0x10));
    }

    private static void addStrStateStatus(Object obj, String key, String initial, final Runnable onClick) throws Throwable {
        Object st = getStrState(key, initial);
        try { CRef.stSet(st, initial); } catch (Throwable ignored) {}
        String val = String.valueOf(CRef.stGet(st));
        Object cb = CRef.f0(new CRef.Cb0() {
            public Object run() {
                if (onClick != null) onClick.run();
                return CRef.unit();
            }
        });
        mH21B.invoke(null, "运行状态", "点击刷新或进入配置", val, cb, null, obj, Integer.valueOf(0), Integer.valueOf(0x10));
    }
}
