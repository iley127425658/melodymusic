package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public final class SettingsDedup {
    private static final Set<String> DROP_IDS = new HashSet<String>(Arrays.asList(
            "nav_vertical_offset", "back_maximum", "seamless_speed", "seamless_dim",
            "search_fullscreen_background_blur", "search_fullscreen_background_opacity", "search_fullscreen_background_darken",
            "performance_monitor", "crash_logs", "diagnostics", "diagnostics_center",
            "player_open_notification", "player_show_audio_info"
    ));
    private static final Set<String> DROP_ROUTES = new HashSet<String>(Arrays.asList(
            "performance_monitor", "crash_logs", "diagnostics", "player_open_notification", "player_show_audio_info"
    ));
    private static final Set<String> DROP_TITLES = new HashSet<String>(Arrays.asList(
            "底部导航栏垂直偏移", "预测性返回动画最大进度", "动画速率", "背景压暗",
            "全屏背景模糊", "全屏背景不透明度", "全屏背景压暗",
            "登录健康与异常记录", "ListenBrainz 听歌上报", "逐字歌词", "前奏等待省略号",
            "从媒体通知进入时显示正在播放界面", "正在播放界面显示音频信息",
            "性能统计", "崩溃日志", "诊断与导出"
    ));

    private SettingsDedup() {
    }

    private static void addOne(List<Object> list, Set<String> ids, Set<String> rts, Constructor<?> ctor, Constructor<?> bd6Ctor,
                               String id, Object category, String title, String summary, String route, String group1, String group2, String[] keywords) {
        try {
            if (ids.contains(id) || rts.contains(route + "\n" + title)) return;
            List asList = Arrays.asList(group1, group2 != null ? group2 : group1);
            ArrayList<String> kw = new ArrayList<String>();
            kw.add(title);
            if (summary != null) kw.add(summary);
            for (String k : keywords) kw.add(k);
            list.add(ctor.newInstance(id, category, title, summary, asList, kw, bd6Ctor.newInstance(route)));
            ids.add(id);
            rts.add(route + "\n" + title);
        } catch (Throwable ignored) {
        }
    }

    private static void appendCustomEntries(List<Object> list, Set<String> ids, Set<String> rts, boolean onlyAdvanced) {
        try {
            Class<?> clsXc6 = Class.forName("xc6");
            Constructor<?> ctor = null;
            for (Constructor<?> c : Class.forName("yc6").getConstructors()) {
                if (c.getParameterTypes().length == 7 && c.getParameterTypes()[0] == String.class) {
                    ctor = c;
                    break;
                }
            }
            Constructor<?> bd6Ctor = Class.forName("bd6").getConstructor(String.class);
            if (ctor == null) return;
            Object objK = clsXc6.getField("k").get(null);
            Object objJ = clsXc6.getField("j").get(null);

            addOne(list, ids, rts, ctor, bd6Ctor, "ab_advanced_page", objK, "高级", "高刷、混音、调试与 Shizuku 设置",
                    "advanced_settings", "高级", "高级设置", new String[]{"高级", "高刷", "混音", "调试", "Shizuku", "实验室", "进阶"});
            if (onlyAdvanced) return;

            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_cut", objK, "切歌预热与队列加速", "预取下首音频与封面，连续快切自动丢弃过期任务",
                    "now_playing_settings", "正在播放界面设置", "播放与队列", new String[]{"预热", "预取", "切歌", "缓存", "封面", "预加载", "秒切", "prefetch", "preload"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_resume", objK, "启动自动续播", "非手动暂停的情况下，下次打开自动恢复播放与进度",
                    "now_playing_settings", "正在播放界面设置", "播放与队列", new String[]{"自动播放", "续播", "恢复播放", "开机播放", "自动续播", "resume"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_ambient", objK, "伴听氛围声", "环境声与背景音混音，雨声、黑胶、篝火伴听",
                    "now_playing_settings", "正在播放界面设置", "伴听氛围", new String[]{"环境声", "雨声", "篝火", "黑胶", "背景音", "白噪音", "伴听", "氛围", "ambient"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_kugoufix", objJ, "酷狗链接修复", "增强酷狗概念版分享链接解析",
                    "now_playing_settings", "正在播放界面设置", "音源与登录", new String[]{"酷狗", "概念版", "链接", "分享解析", "kugou"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_login", objJ, "三平台登录状态", "QQ 音乐 / 酷狗概念版 / 网易云音乐登录管理与自检",
                    "now_playing_settings", "正在播放界面设置", "音源与登录", new String[]{"登录", "账号", "qq音乐", "网易云", "酷狗", "cookie", "扫码登录", "登录态", "会员", "自检"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_120hz", objK, "强制高刷新率", "开启后列表与动画更流畅（切换后重进设置生效）",
                    "advanced_settings", "高级", "性能与功耗", new String[]{"高刷", "120hz", "刷新率", "帧率", "高帧率", "流畅度"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_bg_power", objK, "后台功耗与内存自适应", "切到后台或锁屏时暂停动态封面与陀螺仪采样，智能收拢封面缓存",
                    "advanced_settings", "高级", "性能与功耗", new String[]{"后台省电", "功耗", "耗电", "内存", "低内存", "陀螺仪", "动态封面暂停", "省电"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_dim", objK, "一镜压暗平滑过渡", "背景压暗随展开进度平滑渐显，关闭则恢复线性过渡",
                    "advanced_settings", "高级", "动画", new String[]{"压暗", "一镜展开", "亮度", "暗化", "过渡", "展开动画"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_hub_mixv3", objK, "智能混音", "混音总开关与过渡时长、淡化强度统一设置",
                    "advanced_settings", "高级", "混音", new String[]{"混音", "交叉淡化", "混音响度", "响度保护", "过渡时长", "淡化强度", "智能混音", "crossfade"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_viz_pos", objK, "显示位置", "音频可视化：进度条上方 / 进度条上下",
                    "now_playing_settings", "正在播放界面设置", "外观与动效", new String[]{"可视化位置", "频谱位置", "进度条上方", "进度条上下", "律动位置"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_viz_render", objK, "渲染方式", "音频可视化：封面魔法色 / 翡翠流光 / 纯白净透",
                    "now_playing_settings", "正在播放界面设置", "外观与动效", new String[]{"可视化渲染", "封面魔法色", "翡翠流光", "纯白净透", "频谱配色"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_viz_style", objK, "律动样式", "音频可视化：圆角柱律动 / 丝绸流光带 / 跳跃光点阵 / LED方格频谱",
                    "now_playing_settings", "正在播放界面设置", "外观与动效", new String[]{"律动样式", "频谱样式", "圆角柱", "流光带", "光点", "led频谱", "可视化样式"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_aa_artist", objJ, "歌手页显示字段", "简介 / 地区 / 风格 / 出道年份 / 作品数量开关",
                    "artist_album_settings", "艺术家与专辑", "艺术家与专辑", new String[]{"歌手简介", "地区", "风格", "曲风", "出道年份", "作品数量", "歌手资料", "艺术家字段"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_aa_album", objJ, "专辑页显示字段", "发行日期 / 曲风 / 时长 / 唱片公司 / 版权信息开关",
                    "artist_album_settings", "艺术家与专辑", "艺术家与专辑", new String[]{"发行日期", "曲风", "专辑时长", "唱片公司", "版权信息", "厂牌", "专辑字段"});
            addOne(list, ids, rts, ctor, bd6Ctor, "ab_aa_ph", objJ, "无图占位样式", "专辑或歌手无封面时显示：默认剪影 / 首字母占位 / 歌手艺术字",
                    "artist_album_settings", "艺术家与专辑", "艺术家与专辑", new String[]{"占位", "默认剪影", "首字母占位", "歌手艺术字", "无封面", "缺图", "placeholder"});
        } catch (Throwable ignored) {
        }
    }

    public static Object apply(Object obj) {
        try {
            if (!(obj instanceof List)) return obj;
            List raw = (List) obj;
            ArrayList<Object> filtered = filterExisting(raw);
            Set<String> ids = new HashSet<String>();
            Set<String> rts = new HashSet<String>();
            for (Object o : filtered) {
                String id = strField(o, "a");
                String title = strField(o, "c");
                String route = strField(field(o, "g"), "a");
                if (id != null) ids.add(id);
                if (route != null && title != null) rts.add(route + "\n" + title);
            }
            // Add single "高级" entry to main settings list (no other custom search-only entries)
            appendCustomEntries(filtered, ids, rts, true);
            return toFn3(filtered);
        } catch (Throwable t) {
            return obj;
        }
    }

    public static Object applyIndex(Object obj) {
        try {
            List filtered = obj instanceof List ? filterExisting((List) obj) : new ArrayList<Object>();
            Set<String> ids = new HashSet<String>();
            Set<String> rts = new HashSet<String>();
            for (Object o : filtered) {
                String id = strField(o, "a");
                String title = strField(o, "c");
                String route = strField(field(o, "g"), "a");
                if (id != null) ids.add(id);
                if (route != null && title != null) rts.add(route + "\n" + title);
            }
            appendCustomEntries(filtered, ids, rts, false);
            return toFn3(filtered);
        } catch (Throwable t) {
            return obj;
        }
    }

    private static Object field(Object obj, String name) {
        if (obj == null) return null;
        try {
            java.lang.reflect.Field f = obj.getClass().getField(name);
            f.setAccessible(true);
            return f.get(obj);
        } catch (Throwable t) {
            return null;
        }
    }

    private static String strField(Object obj, String name) {
        Object v = field(obj, name);
        return v instanceof String ? (String) v : null;
    }

    private static ArrayList<Object> filterExisting(List<?> list) {
        ArrayList<Object> out = new ArrayList<Object>(list.size());
        HashSet<String> seenIds = new HashSet<String>();
        HashSet<String> seenRtTitle = new HashSet<String>();
        for (Object o : list) {
            if (o == null) continue;
            String id = strField(o, "a");
            String title = strField(o, "c");
            String route = strField(field(o, "g"), "a");
            if (id != null && DROP_IDS.contains(id)) continue;
            if (route != null && DROP_ROUTES.contains(route)) continue;
            if (title != null && DROP_TITLES.contains(title.trim())) continue;

            boolean dup = false;
            if (id != null && id.length() > 0) {
                if (seenIds.contains(id)) dup = true;
                else seenIds.add(id);
            }
            if (!dup && route != null && route.length() > 0 && title != null && title.trim().length() > 0) {
                String key = route + "\n" + title.trim();
                if (seenRtTitle.contains(key)) dup = true;
                else seenRtTitle.add(key);
            }
            if (!dup) out.add(o);
        }
        return out;
    }

    private static Object toFn3(List<Object> list) throws Throwable {
        try {
            Object r = Class.forName("xx0").getMethod("q", List.class).invoke(null, list);
            if (r != null && Class.forName("fn3").isInstance(r)) return r;
        } catch (Throwable ignored) {
        }
        Class<?> cls = Class.forName("fn3");
        Object inst = cls.getConstructor(int.class).newInstance(Integer.valueOf(list.size()));
        Method add = cls.getMethod("add", Object.class);
        for (Object o : list) add.invoke(inst, o);
        return inst;
    }
}
