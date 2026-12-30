package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

/**
 * Renders Melody enhancements in Settings as native 5-group cards (h21.c + native h21.f toggle rows + h21.d click rows).
 */
public final class UpstreamHubClean {
    private UpstreamHubClean() {}

    private interface ItemBody { void run(Object composer) throws Throwable; }
    private interface Writer { void write(boolean nv) throws Throwable; }

    private static Method mH21C, mH21F, mH21D, mSn7I, mMutableState, mStGet, mStSet, mCls;
    private static Constructor<?> cJ21;
    private static Class<?> clsCd2;
    private static boolean sInitTried = false;
    private static boolean sInitOk = false;

    private static final Map<String, Object> sStates = new HashMap<String, Object>();
    private static final Map<String, Long> sLastToggleMs = new HashMap<String, Long>();

    private static synchronized void initRefl() throws Exception {
        if (sInitTried && sInitOk) return;
        if (sInitTried && !sInitOk) throw new Exception("upstream_clean_init_failed_once");
        sInitTried = true;
        try {
            Class<?> cref = Class.forName("aurabuyfix.CRef");
            mCls = cref.getDeclaredMethod("cls", String.class);
            mCls.setAccessible(true);
            mMutableState = cref.getDeclaredMethod("mutableState", Object.class);
            mStGet = cref.getDeclaredMethod("stGet", Object.class);
            mStSet = cref.getDeclaredMethod("stSet", Object.class, Object.class);
            mMutableState.setAccessible(true);
            mStGet.setAccessible(true);
            mStSet.setAccessible(true);

            clsCd2 = cls("cd2");
            Class<?> clsXc2 = cls("xc2");
            Class<?> j21Cls = cls("j21");
            cJ21 = j21Cls.getConstructor(int.class, boolean.class, clsXc2);
            cJ21.setAccessible(true);

            Class<?> sn7 = cls("sn7");
            for (Method m : sn7.getDeclaredMethods()) {
                Class<?>[] ps = m.getParameterTypes();
                if (m.getName().equals("i") && Modifier.isStatic(m.getModifiers()) && ps.length == 3
                        && ps[0].getName().equals("j21") && ps[2] == int.class) {
                    mSn7I = m; mSn7I.setAccessible(true); break;
                }
            }

            Class<?> h21 = cls("h21");
            for (Method m : h21.getDeclaredMethods()) {
                if (!Modifier.isStatic(m.getModifiers())) continue;
                Class<?>[] ps = m.getParameterTypes();
                if (m.getName().equals("c") && ps.length == 4
                        && ps[0] == String.class && ps[1].getName().equals("cd2")
                        && ps[2].getName().equals("yd2") && ps[3] == int.class) {
                    mH21C = m; mH21C.setAccessible(true);
                } else if (m.getName().equals("f") && ps.length == 8
                        && ps[0] == String.class && ps[1] == String.class && ps[2] == boolean.class
                        && ps[3] == boolean.class && ps[4].getName().equals("nc2")
                        && ps[6] == int.class && ps[7] == int.class) {
                    mH21F = m; mH21F.setAccessible(true);
                } else if (m.getName().equals("d") && ps.length == 8
                        && ps[0] == String.class && ps[1] == String.class && ps[2] == boolean.class
                        && ps[3].getName().equals("bd2") && ps[4].getName().equals("lc2")
                        && ps[6] == int.class && ps[7] == int.class) {
                    mH21D = m; mH21D.setAccessible(true);
                }
            }
            if (mH21F == null || mH21D == null || mSn7I == null) {
                throw new Exception("missing native methods");
            }
            sInitOk = true;
        } catch (Throwable t) {
            sInitOk = false;
            throw new Exception("init err: " + t.getMessage());
        }
    }

    private static Class<?> cls(String name) throws Exception {
        return (Class<?>) mCls.invoke(null, name);
    }

    public static void render(final Object composer) {
        if (composer == null) return;
        try {
            initRefl();
            ModelIdleGuardEnsure();
            MemGuardEnsure();
            LoginHealth.startSampling();
            if (mH21C == null) {
                renderFlatRows(composer);
                return;
            }
            Object stackContent = makeJ21(0x5b22000, new ItemBody() {
                @Override public void run(Object c) throws Throwable {
                    renderGroup(c, 0x5b22001, "播放与队列", new ItemBody() {
                        @Override public void run(Object cc) throws Throwable { renderGroupPlayQueue(cc); }
                    });
                    renderGroup(c, 0x5b22002, "歌词与伴听", new ItemBody() {
                        @Override public void run(Object cc) throws Throwable { renderGroupLyrics(cc); }
                    });
                    renderGroup(c, 0x5b22003, "音源与登录", new ItemBody() {
                        @Override public void run(Object cc) throws Throwable { renderGroupSourceLogin(cc); }
                    });
                    renderGroup(c, 0x5b22004, "外观与动效", new ItemBody() {
                        @Override public void run(Object cc) throws Throwable { renderGroupVisual(cc); }
                    });
                    renderGroup(c, 0x5b22005, "混音与音效", new ItemBody() {
                        @Override public void run(Object cc) throws Throwable { renderGroupMix(cc); }
                    });
                }
            });
            CRef.group(composer, 0x5b22999, new CRef.Body() {
                @Override public void run() throws Throwable {
                    mSn7I.invoke(null, stackContent, composer, Integer.valueOf(0));
                }
            });
        } catch (Throwable t) {
            renderFlatFallbackQuiet(composer);
        }
    }

    private static void renderFlatFallbackQuiet(final Object composer) {
        try {
            renderFlatRows(composer);
        } catch (Throwable ignored) {}
    }

    private static void renderFlatRows(final Object composer) throws Throwable {
        toggleHub(composer, 0x5b30001, "cut_prefetch_enabled", true, "切歌预热与队列加速", "预取下首音频与封面，连续快切自动丢弃过期任务", null);
        toggleHub(composer, 0x5b30002, "ai_word_lyrics_enabled", false, "逐字歌词", "开启卡拉 OK 式逐字高亮", null);
        toggleHub(composer, 0x5b30003, "intro_wait_dots", false, "前奏等待省略号", "歌曲前奏无人声时在歌词位置显示动态省略号", null);
        toggleHub(composer, 0x5b30004, "kugou_fix_enabled", false, "酷狗链接修复", "增强酷狗概念版歌单链接解析", null);
        toggleHub(composer, 0x5b30005, "listenbrainz_enabled_mirror", ListenBrainzHub.enabled(), "ListenBrainz 听歌上报", ListenBrainzHub.hasToken() ? ListenBrainzHub.statusText() : "上报听歌记录到 ListenBrainz", null);
        toggleHub(composer, 0x5b30006, "high_refresh_rate_enabled", false, "强制高刷新率", "开启后提升列表与动画流畅度（需重进页面）", "UpstreamHub$6");
        toggleHub(composer, 0x5b30007, "seamless_dim_fix", true, "一镜压暗平滑过渡", "修复播放页展开时背景亮度跳变", null);
        toggleHub(composer, 0x5b30008, "auramix_v3_enabled", true, "智能混音增强算法", "优化 114 BPM 节拍先验、增益软膝保护与尾窗对齐", null);
        toggleHub(composer, 0x5b30009, "auramix_v3_gain", true, "混音响度平滑保护", "抑制响度补偿带来的突增音量与峰值毛刺", null);
        clickRow(composer, 0x5b30012, "伴听氛围声", "环境声与背景音", new Runnable() {
            @Override public void run() { AmbientSheet.showDialog(null, false); }
        });
        clickRow(composer, 0x5b30013, "三平台登录状态", "QQ 音乐 / 酷狗概念版 / 网易云音乐", new Runnable() {
            @Override public void run() { LoginGuard.showPanel(null); }
        });
        clickRow(composer, 0x5b30014, "登录健康与异常记录", "查看登录状态变化与失效场景记录", new Runnable() {
            @Override public void run() { LoginHealth.showHealthPanel(); }
        });
    }

    private static void renderGroup(final Object composer, int groupKey, String title, final ItemBody body) throws Throwable {
        if (mH21C != null) {
            Object content = makeJ21(groupKey + 50, body);
            final Object fContent = content;
            CRef.group(composer, groupKey, new CRef.Body() {
                @Override public void run() throws Throwable {
                    mH21C.invoke(null, title, fContent, composer, Integer.valueOf(0));
                }
            });
        } else {
            body.run(composer);
        }
    }

    private static void renderGroupPlayQueue(final Object cc) throws Throwable {
        toggleHub(cc, 0x5b22101, "cut_prefetch_enabled", true, "切歌预热与队列加速", "预取下首音频与封面，连续快切自动丢弃过期任务", null);
        toggleModSwitch(cc, 0x5b22102, "auto_resume_on_start", "启动自动续播", "非手动暂停的情况下，下次打开自动恢复播放与进度");
    }

    private static void renderGroupLyrics(Object cc) throws Throwable {
        toggleHub(cc, 0x5b22201, "ai_word_lyrics_enabled", false, "逐字歌词", "开启卡拉 OK 式逐字高亮", null);
        toggleHub(cc, 0x5b22202, "intro_wait_dots", false, "前奏等待省略号", "前奏无人声时在歌词位置显示动态省略号", null);
        clickRow(cc, 0x5b22203, "伴听氛围声", "环境声与背景音混音", new Runnable() {
            @Override public void run() { AmbientSheet.showDialog(null, false); }
        });
    }

    private static void renderGroupSourceLogin(Object cc) throws Throwable {
        toggleHub(cc, 0x5b22301, "kugou_fix_enabled", false, "酷狗链接修复", "增强酷狗概念版分享链接解析", null);
        toggleHub(cc, 0x5b22302, "listenbrainz_enabled_mirror", ListenBrainzHub.enabled(), "ListenBrainz 听歌上报", ListenBrainzHub.hasToken() ? ListenBrainzHub.statusText() : "上报听歌记录到 ListenBrainz", null);
        clickRow(cc, 0x5b22303, "三平台登录状态", "QQ 音乐 / 酷狗概念版 / 网易云音乐登录管理", new Runnable() {
            @Override public void run() { LoginGuard.showPanel(null); }
        });
        clickRow(cc, 0x5b22304, "登录健康与异常记录", "登录持久状态采样、失效记录与异常提示测试", new Runnable() {
            @Override public void run() { LoginHealth.showHealthPanel(); }
        });
    }

    private static void renderGroupVisual(Object cc) throws Throwable {
        toggleHub(cc, 0x5b22401, "high_refresh_rate_enabled", false, "强制高刷新率", "开启后列表与动画更流畅（切换后重进设置生效）", "UpstreamHub$6");
        toggleHub(cc, 0x5b22402, "seamless_dim_fix", true, "一镜压暗平滑过渡", "背景压暗随展开进度平滑渐显，关闭则恢复线性过渡", null);
        toggleHub(cc, 0x5b22403, "bg_power_adapt_enabled", true, "后台功耗与内存自适应", "切到后台或锁屏时暂停动态封面与陀螺仪采样，智能收拢封面缓存", null);
    }

    private static void renderGroupMix(Object cc) throws Throwable {
        toggleHub(cc, 0x5b22501, "auramix_v3_enabled", true, "智能混音增强算法", "114 BPM 节拍先验、增益软膝与尾窗网格对齐", null);
        toggleHub(cc, 0x5b22502, "auramix_v3_gain", true, "混音响度平滑保护", "限制补偿增益上限并平滑音量微调", null);
        toggleHub(cc, 0x5b22503, "mix_xfade_enabled", true, "自然交叉淡化增强", "等功率曲线融合与 BPM 自适应混音，差异大时平滑退化", null);
        choiceRow(cc, 0x5b22504, "mix_xfade_duration", 1, "混音过渡时长",
                new String[]{"短", "标准", "长"}, new String[]{"短", "标准", "长"});
        choiceRow(cc, 0x5b22505, "mix_xfade_strength", 0, "混音淡化强度",
                new String[]{"柔和", "鲜明"}, new String[]{"柔和", "鲜明"});
    }

    private static void choiceRow(final Object composer, final int key, final String prefKey, final int defIdx,
                                  final String title, final String[] options, final String[] labels) throws Throwable {
        int cur = HubEnv.prefInt(prefKey, defIdx);
        if (cur < 0 || cur >= options.length) cur = defIdx;
        AuraPanelUi.addChoice(composer, key, title, labels, cur, new AuraPanelUi.ChoiceCb() {
            @Override public void onChoice(int index) {
                try { HubEnv.putInt(prefKey, index); } catch (Throwable ignored) {}
            }
        });
    }

    private static void toggleHub(final Object composer, final int key, final String prefKey, final boolean defVal,
                                  final String title, final String summary, final String innerRunnable) throws Throwable {
        toggleInternal(composer, key, title, summary, defVal, new Writer() {
            @Override public void write(boolean nv) throws Throwable {
                HubEnv.putBool(prefKey, nv);
                if ("ambient_master_switch".equals(prefKey)) AmbientSynth.setEnabled(nv);
                if ("listenbrainz_enabled_mirror".equals(prefKey)) ListenBrainzHub.setEnabled(nv);
                if (innerRunnable != null) {
                    try {
                        Object r = Class.forName("aurabuyfix." + innerRunnable).newInstance();
                        ((Runnable) r).run();
                    } catch (Throwable ignored) {}
                }
            }
        }, new ValReader() {
            @Override public boolean read(boolean d) {
                if ("listenbrainz_enabled_mirror".equals(prefKey)) return ListenBrainzHub.enabled();
                if ("ambient_master_switch".equals(prefKey)) return AmbientSynth.isEnabled();
                return HubEnv.prefBool(prefKey, d);
            }
        });
    }

    private interface ValReader { boolean read(boolean defVal); }

    private static void toggleModSwitch(Object composer, int key, final String prefKey,
                                        final String title, final String summary) throws Throwable {
        boolean def = false;
        try { def = prefKey.equals("auto_resume_on_start") ? ModSwitches.isAutoResume() : ModSwitches.isHideHomeCard(); } catch (Throwable ignored) {}
        toggleInternal(composer, key, title, summary, def, new Writer() {
            @Override public void write(boolean nv) throws Throwable {
                if (prefKey.equals("auto_resume_on_start")) ModSwitches.setAutoResume(nv);
                else if (prefKey.equals("hide_home_card")) ModSwitches.setHideHomeCard(nv);
            }
        }, new ValReader() {
            @Override public boolean read(boolean d) {
                try { return prefKey.equals("auto_resume_on_start") ? ModSwitches.isAutoResume() : ModSwitches.isHideHomeCard(); }
                catch (Throwable t) { return d; }
            }
        });
    }

    private static void toggleInternal(final Object composer, final int key, final String title, final String summary,
                                       boolean defVal, final Writer writer, final ValReader reader) throws Throwable {
        final String rowId = title;
        final Object st;
        synchronized (sStates) {
            Object s0 = sStates.get(rowId);
            if (s0 == null) {
                s0 = mMutableState.invoke(null, Boolean.valueOf(reader.read(defVal)));
                sStates.put(rowId, s0);
            }
            st = s0;
        }
        Long lastMs = sLastToggleMs.get(rowId);
        long since = lastMs == null ? Long.MAX_VALUE : (System.currentTimeMillis() - lastMs.longValue());
        if (since > 600L) {
            Object cur = mStGet.invoke(null, st);
            boolean want = reader.read(defVal);
            if (cur instanceof Boolean && ((Boolean) cur).booleanValue() != want) {
                mStSet.invoke(null, st, Boolean.valueOf(want));
            }
        }
        final boolean checked = ((Boolean) mStGet.invoke(null, st)).booleanValue();

        CRef.group(composer, key, new CRef.Body() {
            @Override public void run() throws Throwable {
                Object onChange = CRef.f1(new CRef.Cb1() {
                    @Override public Object run(Object o) throws Throwable {
                        boolean nv = o instanceof Boolean ? ((Boolean) o).booleanValue() : false;
                        mStSet.invoke(null, st, Boolean.valueOf(nv));
                        sLastToggleMs.put(rowId, System.currentTimeMillis());
                        try { writer.write(nv); } catch (Throwable t) { mStSet.invoke(null, st, Boolean.valueOf(!nv)); }
                        return CRef.unit();
                    }
                });
                mH21F.invoke(null, title, summary, Boolean.valueOf(checked), Boolean.TRUE, onChange,
                        composer, Integer.valueOf(0), Integer.valueOf(0));
            }
        });
    }

    private static void clickRow(final Object composer, final int key, final String title, final String summary,
                                 final Runnable r) throws Throwable {
        CRef.group(composer, key, new CRef.Body() {
            @Override public void run() throws Throwable {
                Object lc2 = CRef.f0(new CRef.Cb0() {
                    @Override public Object run() throws Throwable {
                        try { r.run(); } catch (Throwable ignored) {}
                        return CRef.unit();
                    }
                });
                mH21D.invoke(null, title, summary, Boolean.TRUE, null, lc2, composer,
                        Integer.valueOf(0), Integer.valueOf(12));
            }
        });
    }

    private static Object makeJ21(int key, final ItemBody body) throws Exception {
        InvocationHandler h = new InvocationHandler() {
            @Override public Object invoke(Object proxy, Method method, Object[] args) {
                String mn = method.getName();
                if ("d".equals(mn) && args != null && args.length == 3) {
                    Object composer = findComposer(args);
                    if (composer != null) {
                        try { body.run(composer); } catch (Throwable ignored) {}
                    }
                    return safeUnit();
                }
                if ("equals".equals(mn)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                if ("hashCode".equals(mn)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("toString".equals(mn)) return "UpstreamHubCleanGroupLambda";
                return safeUnit();
            }
        };
        Object proxy = Proxy.newProxyInstance(clsCd2.getClassLoader(), new Class<?>[]{clsCd2}, h);
        return cJ21.newInstance(Integer.valueOf(key), Boolean.TRUE, proxy);
    }

    private static Object safeUnit() {
        try { return CRef.unit(); } catch (Throwable t) { return null; }
    }

    private static Object findComposer(Object[] args) {
        if (args == null) return null;
        for (Object a : args) {
            if (a != null && "yd2".equals(a.getClass().getName())) return a;
        }
        return args.length > 1 ? args[1] : null;
    }

    private static void ModelIdleGuardEnsure() {
        try { Class.forName("aurabuyfix.ModelIdleGuard").getMethod("ensureStarted").invoke(null); } catch (Throwable ignored) {}
    }

    private static void MemGuardEnsure() {
        try { Class.forName("aurabuyfix.MemGuard").getMethod("ensureInit").invoke(null); } catch (Throwable ignored) {}
    }
}
