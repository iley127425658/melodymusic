package aurabuyfix;

import android.content.Context;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;

/** Trilingual copy table for OOBE (zh / en / ja). */
public final class OobeStrings {
    private static final Map<String, String[]> T = new HashMap<>();
    private static Method mRm2E0;
    private static Method mEw2A;

    static {
        add("brand", "MelodyMusic", "MelodyMusic", "MelodyMusic");
        add("welcome_title", "欢迎使用", "Welcome", "ようこそ");
        add("welcome_tagline", "把音乐，变回它该有的样子。", "Music, the way it was meant to be.", "音楽を、あるべき姿に戻す。");
        add("continue", "继续", "Continue", "続ける");
        add("back", "返回", "Back", "戻る");
        add("prep_title", "应用预备工作", "Getting Ready", "はじめの準備");
        add("android_version", "Android 版本", "Android version", "Android バージョン");
        add("audio_perm_title", "本地音频读取权限", "Local audio access", "ローカル音声へのアクセス");
        add("notif_perm_title", "媒体通知权限", "Media notifications", "メディア通知");
        add("perm_granted", "已授权", "Granted", "許可済み");
        add("audio_perm_hint", "点击授权以扫描并播放本地无损音乐（可稍后开启）",
            "Tap to allow scanning and playing local lossless music (can be enabled later)",
            "タップして許可すると、ローカルのロスレス音楽をスキャンして再生できます（後からでも設定できます）");
        add("notif_perm_hint", "点击授权以显示播放控制与下载通知（可稍后开启）",
            "Tap to allow playback controls and download notifications (can be enabled later)",
            "タップして許可すると、再生コントロールとダウンロード通知を表示できます（後からでも設定できます）");
        add("language", "选择语言", "Language", "言語");
        add("music_service", "默认音乐服务", "Default music service", "既定の音楽サービス");
        add("agreements_title", "协议与声明", "Agreements & Notices", "規約と声明");
        add("user_agreement", "用户协议", "User Agreement", "利用規約");
        add("disclaimer", "免责声明", "Disclaimer", "免責事項");
        add("privacy", "隐私政策", "Privacy Policy", "プライバシーポリシー");
        add("agreement_checkbox",
            "我已阅读并同意《用户协议》《免责声明》及《隐私政策》，了解 MelodyMusic 作为本地与第三方音乐播放器的使用范围与相关说明，自愿按上述条款使用本应用。",
            "I have read and agree to the User Agreement, Disclaimer and Privacy Policy, and understand the scope of MelodyMusic as a local and third-party music player and the related notes, and I agree to use the app under the terms above.",
            "「利用規約」「免責事項」「プライバシーポリシー」を読み、同意しました。MelodyMusic がローカルおよび第三者音楽プレーヤーとしての利用範囲と関連説明を理解し、上記の条項に従って本アプリを使用します。");
        add("features_title", "探索特色功能", "Explore", "主な機能");
        add("features_subtitle", "为聆听体验精心打磨", "Thoughtfully crafted for listening", "聴く体験のために丁寧に仕上げました");
        add("features_hint", "左右滑动或轻点卡片浏览全部功能", "Swipe or tap the card to browse", "左右にスワイプするかタップして切り替え");
        add("feat1_badge", "端侧实时分离", "On-device", "端末内リアルタイム分離");
        add("feat1_title", "人声与伴奏分离", "Vocal & Instrumental Split", "ボーカルと伴奏の分離");
        add("feat1_desc", "实时分离人声与伴奏，全部在手机本地完成，拖动控件即可保留人声或提取伴奏。",
            "Separate vocals and accompaniment in real time, entirely on your phone. Drag the control to keep vocals or pull out the instrumental.",
            "ボーカルと伴奏を端末内だけでリアルタイムに分離。コントロールをドラッグしてボーカルを残すか、伴奏だけを抽出できます。");
        add("feat2_badge", "聚合收藏", "Unified Library", "ライブラリ統合");
        add("feat2_title", "三平台曲库合一", "Three Services, One Library", "3つのサービスの曲をひとつに");
        add("feat2_desc", "QQ音乐、网易云音乐、酷狗概念版同时在线，收藏、歌单与搜索一次聚合。",
            "QQ Music, NetEase Music and Kugou Lite online at once — favorites, playlists and search in one place.",
            "QQ Music・NetEase Cloud Music・Kugou に同時にログイン。お気に入り、プレイリスト、検索をまとめて扱えます。");
        add("feat3_badge", "专属选歌", "Just for You", "あなたのために");
        add("feat3_title", "私人电台", "Private Radio", "プライベートレディオ");
        add("feat3_desc", "打开心动页的私人电台，让黑胶替你决定下一首。",
            "Open Private Radio on the Heartbeat page and let the vinyl pick the next track.",
            "ハートビートページのプライベートレディオを開けば、レコードが次の一曲を選んでくれます。");
        add("feat4_badge", "视觉律动", "Visual Beat", "ビジュアル");
        add("feat4_title", "六种音频可视化", "Six Audio Visualizers", "6つのオーディオビジュアライザー");
        add("feat4_desc", "圆角柱、LED 方格、环形律动、唱片、粒子流体与曲线波形，随封面取色而变化。",
            "Rounded bars, LED grid, ring, vinyl, particles and curves — colors adapt to album art.",
            "角丸バー、LEDグリッド、リング、レコード、パーティクル、波形。アートワークから色を取ります。");
        add("complete_title", "设置完成！", "All Set!", "設定完了！");
        add("complete_welcome", "欢迎使用", "Welcome", "ようこそ");
        add("start", "开始使用", "Get Started", "はじめる");
    }

    private static void add(String k, String zh, String en, String ja) {
        T.put(k, new String[]{zh, en, ja});
    }

    private OobeStrings() {}

    public static String lang() {
        try {
            if (mEw2A == null) {
                mEw2A = Class.forName("ew2").getMethod("a");
                mEw2A.setAccessible(true);
            }
            Object v = mEw2A.invoke(null);
            if (v instanceof String) {
                String s = (String) v;
                if (s.equals("zh") || s.equals("en") || s.equals("ja")) return s;
            }
        } catch (Throwable ignored) {}
        try {
            Context ctx = MotionFx.appContext();
            if (ctx != null) {
                String s = ctx.getSharedPreferences("aura.settings", 0).getString("language", "zh");
                if ("en".equals(s) || "ja".equals(s)) return s;
            }
        } catch (Throwable ignored) {}
        return "zh";
    }

    public static String t(String key) {
        String[] row = T.get(key);
        if (row == null) return "";
        String l = lang();
        if ("en".equals(l)) return row[1];
        if ("ja".equals(l)) return row[2];
        return row[0];
    }

    public static String hostStr(String resKey, String fallback) {
        try {
            if (mRm2E0 == null) {
                mRm2E0 = Class.forName("rm2").getMethod("e0", String.class, String.class);
                mRm2E0.setAccessible(true);
            }
            Object r = mRm2E0.invoke(null, resKey, fallback);
            if (r instanceof String && ((String) r).length() > 0) return (String) r;
        } catch (Throwable ignored) {}
        return fallback;
    }

    public static String langNativeName(String code) {
        if ("en".equals(code)) return "English";
        if ("ja".equals(code)) return "日本語";
        return "简体中文";
    }

    public static String sourceLabel(String code) {
        if ("netease".equals(code)) return hostStr("netease_music", "网易云音乐");
        if ("qq".equals(code)) return hostStr("qq_music", "QQ音乐");
        if ("kugou".equals(code)) return hostStr("kugou_music", "酷狗概念版");
        return hostStr("all_cloud_sources", "全部（聚合）");
    }

    public static String[] sourceCodes() { return new String[]{"netease", "qq", "kugou", "all"}; }
}
