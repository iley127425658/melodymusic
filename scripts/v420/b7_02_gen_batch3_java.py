# -*- coding: utf-8 -*-
from pathlib import Path
D = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix")
files = {}

files["OobeStrings.java"] = r'''package aurabuyfix;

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
'''

files["OobeKit.java"] = r'''package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/** Entry bridge for host c05.j OOBE composition; state, completion idempotency & host setting writes. */
public final class OobeKit {
    public static final int STEP_WELCOME = 0;
    public static final int STEP_PREP = 1;
    public static final int STEP_AGREEMENTS = 2;
    public static final int STEP_FEATURES = 3;
    public static final int STEP_COMPLETE = 4;
    public static final int STEP_LEGAL = 5;

    public static volatile int step = 0;
    public static volatile int legalDoc = 0;
    public static volatile int cardIndex = 0;
    public static volatile boolean agreed = false;

    private static final AtomicBoolean sCompleted = new AtomicBoolean(false);
    private static volatile Object sModel;
    private static volatile Object sOnFinished;
    private static volatile OobeFlowView sFlowView;

    private OobeKit() {}

    public static void render(final Object model, final Object onFinished, final Object composer, int changed) {
        sModel = model;
        sOnFinished = onFinished;
        CRef.group(composer, 0x5b71c001, new CRef.Body() {
            @Override public void run() {
                try {
                    Object factory = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object ctxObj) {
                            try {
                                Context ctx = ctxObj instanceof Context ? (Context) ctxObj : MotionFx.topActivity();
                                OobeFlowView v = new OobeFlowView(ctx != null ? ctx : (Context) modelContext(model));
                                v.bind(model, onFinished);
                                sFlowView = v;
                                return v;
                            } catch (Throwable t) {
                                Context ctx = MotionFx.appContext();
                                return new View(ctx);
                            }
                        }
                    });
                    Object update = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object viewObj) {
                            try {
                                if (viewObj instanceof OobeFlowView) {
                                    ((OobeFlowView) viewObj).bind(sModel, sOnFinished);
                                }
                                return CRef.unit();
                            } catch (Throwable t) { return null; }
                        }
                    });
                    Object sizeMod = CRef.fillMaxS(1.0f);
                    CRef.androidView(factory, sizeMod, update, composer, 0);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static Context modelContext(Object m) { return MotionFx.appContext(); }

    public static void complete(Object viewContext) {
        if (!sCompleted.compareAndSet(false, true)) return;
        try {
            Object cb = sOnFinished;
            if (cb == null) return;
            try {
                Method m = Class.forName("lc2").getMethod("a");
                m.invoke(cb);
            } catch (Throwable t1) {
                Method m = cb.getClass().getMethod("a");
                m.setAccessible(true);
                m.invoke(cb);
            }
        } catch (Throwable ignored) {}
    }

    public static void setLanguage(String lang) {
        if (!"zh".equals(lang) && !"en".equals(lang) && !"ja".equals(lang)) lang = "zh";
        Context ctx = MotionFx.appContext();
        if (ctx == null) ctx = MotionFx.topActivity();
        try {
            ctx.getSharedPreferences("aura.settings", 0).edit().putString("language", lang).commit();
        } catch (Throwable ignored) {}
        pushOhFromPrefs(ctx);
        // Update runtime language state & JSON dictionaries (ew2.a/b/c)
        try {
            Class<?> ew2 = Class.forName("ew2");
            Object fa = ew2.getField("a").get(null);
            Object lb = fa.getClass().getMethod("getValue").invoke(fa);
            ensureLangJson(ctx, "en");
            ensureLangJson(ctx, "ja");
            fa.getClass().getMethod("setValue", Object.class).invoke(fa, lang);
        } catch (Throwable ignored) {}
    }

    private static void ensureLangJson(Context ctx, String lang) {
        try {
            Class<?> ew2 = Class.forName("ew2");
            Field target = ew2.getField("en".equals(lang) ? "b" : "c");
            Object holder = target.get(null);
            Method getV = holder.getClass().getMethod("getValue");
            Object cur = getV.invoke(holder);
            if (cur instanceof JSONObject && ((JSONObject) cur).length() > 0) return;
            JSONObject root = readAssetJson(ctx, "languages/" + lang + ".json");
            if (root == null) return;
            JSONObject strings = root.optJSONObject("strings");
            if (strings == null) strings = root;
            holder.getClass().getMethod("setValue", Object.class).invoke(holder, strings);
        } catch (Throwable ignored) {}
    }

    private static JSONObject readAssetJson(Context ctx, String name) {
        try {
            InputStream in = ctx.getAssets().open(name);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
            in.close();
            return new JSONObject(new String(out.toByteArray(), Charset.forName("UTF-8")));
        } catch (Throwable t) { return null; }
    }

    public static String getCloudSource() {
        try {
            Context ctx = MotionFx.appContext();
            String s = ctx.getSharedPreferences("aura.settings", 0).getString("cloudSource", "all");
            if ("netease".equals(s) || "qq".equals(s) || "kugou".equals(s) || "all".equals(s)) return s;
        } catch (Throwable ignored) {}
        return "all";
    }

    public static void setCloudSource(String src) {
        Context ctx = MotionFx.appContext();
        if (ctx == null) ctx = MotionFx.topActivity();
        try {
            ctx.getSharedPreferences("aura.settings", 0).edit()
                    .putString("cloudSource", src)
                    .putString("cloudSearchSource", src)
                    .commit();
        } catch (Throwable ignored) {}
        pushOhFromPrefs(ctx);
    }

    private static void pushOhFromPrefs(Context ctx) {
        if (ctx == null) return;
        try {
            Method mo = Class.forName("fj7").getMethod("o", Context.class);
            mo.setAccessible(true);
            Object newOh = mo.invoke(null, ctx);
            // Apply into AuraApplication.x() Laz field l (b55 MutableState<oh>)
            Object app = null;
            try { app = MotionFx.appContext(); } catch (Throwable ignored) {}
            Method mx = app.getClass().getMethod("x");
            Object laz = mx.invoke(app);
            Field fl = laz.getClass().getField("l");
            Object holder = fl.get(laz);
            holder.getClass().getMethod("setValue", Object.class).invoke(holder, newOh);
            try {
                Method mp = Class.forName("fj7").getMethod("p", Context.class);
                mp.invoke(null, ctx);
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    public static String readLegal(Context ctx, int doc, String lang) {
        String file = doc == 0 ? "user_agreement.txt" : (doc == 1 ? "disclaimer.txt" : "privacy.txt");
        String text = readAssetText(ctx, "legal/" + lang + "/" + file);
        if (text == null && !"zh".equals(lang)) text = readAssetText(ctx, "legal/zh/" + file);
        if (text == null) text = "";
        return text.replace("AliveSmusic", "MelodyMusic").replace("ALIVESMUSIC", "MELODYMUSIC");
    }

    private static String readAssetText(Context ctx, String path) {
        try {
            InputStream in = ctx.getAssets().open(path);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
            in.close();
            return new String(out.toByteArray(), Charset.forName("UTF-8"));
        } catch (Throwable t) { return null; }
    }

    public static int rankOf(int s) {
        switch (s) {
            case STEP_WELCOME: return 0;
            case STEP_PREP: return 1;
            case STEP_AGREEMENTS: return 2;
            case STEP_LEGAL: return 3;
            case STEP_FEATURES: return 4;
            case STEP_COMPLETE: return 5;
            default: return s;
        }
    }
}
'''

# Common shared helpers inside OobeFlowView companion methods
files["OobeFlowView.java"] = r'''package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.PathInterpolator;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/** Full-screen native OOBE host container: page transitions, system bars, predictive back & shared UI helpers. */
public class OobeFlowView extends FrameLayout {
    public static final int ACCENT = 0xFF0071E3;
    public static final int ACCENT_DARK = 0xFF0A84FF;
    public static final PathInterpolator EASE_EMPH = new PathInterpolator(0.32f, 0.72f, 0f, 1f);
    public static final OvershootInterpolator SPRING = new OvershootInterpolator(0.9f);

    private Object mModel;
    private Object mOnFinished;
    private View mCurrentPage;
    private int mBuiltStep = -1;
    private String mBuiltLang = "";
    private boolean mBuiltDark = false;
    private final Handler mHandler = new Handler(Looper.getMainLooper());

    private Object mBackDisp;
    private Object mBackProxy;
    private Class<?> mBackCbCls;
    private float mBackBaseTx = 0f;

    public OobeFlowView(Context context) {
        super(context);
        setClickable(true);
        setFocusable(true);
        applyBg();
        applySystemBars();
    }

    public void bind(Object model, Object onFinished) {
        mModel = model;
        mOnFinished = onFinished;
        syncThemeAndStep();
    }

    public boolean dark() {
        int mode = getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES;
    }

    public int pageBg() { return dark() ? Color.BLACK : 0xFFF2F2F7; }
    public int cleanBg() { return dark() ? Color.BLACK : Color.WHITE; }
    public int cardBg() { return dark() ? 0xFF1C1C1E : Color.WHITE; }
    public int textPrimary() { return dark() ? Color.WHITE : 0xFF1C1C1E; }
    public int textSecondary() { return dark() ? 0xFF98989D : 0xFF6E6E73; }
    public int accent() { return dark() ? ACCENT_DARK : ACCENT; }
    public int dividerColor() { return dark() ? 0xFF38383A : 0xFFD1D1D6; }

    public void applyBg() {
        setBackgroundColor(mBuiltStep == STEP_LEGAL || mBuiltStep == 0 || mBuiltStep == 3 || mBuiltStep == 4 ? cleanBg() : pageBg());
        applySystemBars();
    }

    private static final int STEP_LEGAL = OobeKit.STEP_LEGAL;

    public void syncThemeAndStep() {
        boolean d = dark();
        String l = OobeStrings.lang();
        if (mCurrentPage == null || mBuiltStep != OobeKit.step || mBuiltDark != d || !l.equals(mBuiltLang)) {
            rebuildImmediate();
        }
        applySystemBars();
    }

    public void refreshCurrentPage() {
        rebuildImmediate();
    }

    private void rebuildImmediate() {
        if (mCurrentPage != null) {
            removeView(mCurrentPage);
        }
        mBuiltStep = OobeKit.step;
        mBuiltLang = OobeStrings.lang();
        mBuiltDark = dark();
        mCurrentPage = buildPage(mBuiltStep);
        addView(mCurrentPage, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        applyBg();
        applySystemBars();
    }

    private View buildPage(int s) {
        if (s == OobeKit.STEP_WELCOME) return new OobeWelcomePage(this);
        if (s == OobeKit.STEP_PREP) return new OobePrepPage(this);
        if (s == OobeKit.STEP_AGREEMENTS) return new OobeAgreementsPage(this, false);
        if (s == OobeKit.STEP_LEGAL) return new OobeAgreementsPage(this, true);
        if (s == OobeKit.STEP_FEATURES) return new OobeFeaturesPage(this);
        if (s == OobeKit.STEP_COMPLETE) return buildComplete();
        return new OobeWelcomePage(this);
    }

    private View buildComplete() {
        FrameLayout root = new FrameLayout(getContext());
        root.setBackgroundColor(cleanBg());
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(dp(24), 0, dp(24), 0);
        TextView t1 = new TextView(getContext());
        t1.setText(OobeStrings.t("complete_title"));
        t1.setTextSize(34f);
        t1.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t1.setTextColor(textPrimary());
        t1.setGravity(Gravity.CENTER);
        box.addView(t1);

        LinearLayout t2Row = new LinearLayout(getContext());
        t2Row.setOrientation(LinearLayout.VERTICAL);
        t2Row.setGravity(Gravity.CENTER_HORIZONTAL);
        TextView t2 = new TextView(getContext());
        t2.setText(OobeStrings.t("complete_welcome"));
        t2.setTextSize(34f);
        t2.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t2.setTextColor(textPrimary());
        t2.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams l2 = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        l2.topMargin = dp(18);
        t2Row.addView(t2, l2);

        TextView brand = new TextView(getContext());
        brand.setText(OobeStrings.t("brand"));
        brand.setTextSize(44f);
        brand.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        brand.setTextColor(accent());
        brand.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams lb = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        lb.topMargin = dp(4);
        t2Row.addView(brand, lb);
        box.addView(t2Row);

        FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER_HORIZONTAL);
        blp.topMargin = (int) (getResources().getDisplayMetrics().heightPixels * 0.30f);
        blp.leftMargin = dp(24);
        blp.rightMargin = dp(24);
        addViewAtTop(box, root, blp);
        // replace child position using layout params on box inside root
        root.removeView(box);
        root.addView(box, blp);

        ButtonViewHolder bh = pillButton(getContext(), OobeStrings.t("start"), new View.OnClickListener() {
            @Override public void onClick(View v) {
                complete(OobeFlowView.this);
            }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = dp(24);
        flp.rightMargin = dp(24);
        flp.bottomMargin = dp(52);
        root.addView(bh.root, flp);

        final OobeConfetti confetti = new OobeConfetti(getContext());
        root.addView(confetti, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        confetti.post(new Runnable() {
            @Override public void run() { confetti.start(); }
        });
        return root;
    }

    private void addViewAtTop(View child, ViewGroup parent, LayoutParams lp) {
        parent.addView(child, lp);
    }

    public void go(int newStep) {
        int oldStep = OobeKit.step;
        if (oldStep == newStep) return;
        OobeKit.step = newStep;
        final View oldPage = mCurrentPage;
        mBuiltStep = newStep;
        mBuiltLang = OobeStrings.lang();
        mBuiltDark = dark();
        final View newPage = buildPage(newStep);
        addView(newPage, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        mCurrentPage = newPage;
        applyBg();

        boolean forward = OobeKit.rankOf(newStep) > OobeKit.rankOf(oldStep);
        float w = getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels;

        if (MotionFx.isOff() || isAnimScaleZero()) {
            if (oldPage != null) removeView(oldPage);
            newPage.setAlpha(1f);
            newPage.setTranslationX(0f);
            newPage.setScaleX(1f);
            newPage.setScaleY(1f);
            return;
        }
        if (MotionFx.isLite()) {
            newPage.setAlpha(0f);
            newPage.animate().alpha(1f).setDuration(120L).setListener(null).start();
            if (oldPage != null) {
                oldPage.animate().alpha(0f).setDuration(120L).setListener(new AnimatorListenerAdapter() {
                    @Override public void onAnimationEnd(Animator animation) {
                        try { removeView(oldPage); } catch (Throwable ignored) {}
                    }
                }).start();
            }
            return;
        }

        long dur = forward ? 460L : 380L;
        newPage.setPivotX(w * 0.5f);
        newPage.setPivotY(getHeight() * 0.5f);
        if (oldPage != null) {
            oldPage.setPivotX(w * 0.5f);
            oldPage.setPivotY(getHeight() * 0.5f);
            oldPage.animate().cancel();
        }

        newPage.setAlpha(0f);
        newPage.setTranslationX(forward ? w / 7f : -w / 7f);
        newPage.setScaleX(0.985f);
        newPage.setScaleY(0.985f);
        newPage.animate().alpha(1f).translationX(0f).scaleX(1f).scaleY(1f)
                .setDuration(dur).setInterpolator(EASE_EMPH).setListener(null).start();
        if (oldPage != null) {
            oldPage.animate().alpha(0f)
                    .translationX(forward ? -w / 3f : w / 3f)
                    .scaleX(0.975f).scaleY(0.975f)
                    .setDuration(dur).setInterpolator(EASE_EMPH)
                    .setListener(new AnimatorListenerAdapter() {
                        @Override public void onAnimationEnd(Animator animation) {
                            try { removeView(oldPage); } catch (Throwable ignored) {}
                        }
                    }).start();
        }
    }

    public void back() {
        int s = OobeKit.step;
        if (s == OobeKit.STEP_LEGAL) go(OobeKit.STEP_AGREEMENTS);
        else if (s == OobeKit.STEP_AGREEMENTS) go(OobeKit.STEP_PREP);
        else if (s == OobeKit.STEP_PREP) go(OobeKit.STEP_WELCOME);
        else if (s == OobeKit.STEP_FEATURES) go(OobeKit.STEP_AGREEMENTS);
        else if (s == OobeKit.STEP_COMPLETE) go(OobeKit.STEP_FEATURES);
        else {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a != null) {
                try { a.finish(); } catch (Throwable ignored) {}
            }
        }
    }

    private static boolean isAnimScaleZero() {
        try {
            Context c = MotionFx.appContext();
            float sc = android.provider.Settings.Global.getFloat(c.getContentResolver(), "animator_duration_scale", 1f);
            return sc == 0f;
        } catch (Throwable t) { return false; }
    }

    public static Activity findActivity(Context ctx) {
        while (ctx instanceof ContextWrapper) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return null;
    }

    public int dp(float v) { return UiScale.dp(getContext(), v); }

    // ---------------- Shared UI helpers ----------------

    public static class ButtonViewHolder {
        public final TextView root;
        ButtonViewHolder(TextView t) { root = t; }
    }

    public static ButtonViewHolder pillButton(Context ctx, String label, View.OnClickListener click) {
        final TextView btn = new TextView(ctx);
        btn.setText(label);
        btn.setTextSize(17f);
        btn.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        btn.setGravity(Gravity.CENTER);
        btn.setTextColor(Color.WHITE);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(UiScale.dp(ctx, 27));
        bg.setColor(0xFF0071E3);
        btn.setBackground(bg);
        btn.setMinHeight(UiScale.dp(ctx, 54));
        btn.setPadding(UiScale.dp(ctx, 24), UiScale.dp(ctx, 15), UiScale.dp(ctx, 24), UiScale.dp(ctx, 15));
        btn.setOnTouchListener(new MotionTouchScale());
        if (click != null) btn.setOnClickListener(click);
        return new ButtonViewHolder(btn);
    }

    public static void stylePill(TextView btn, boolean enabled, boolean darkMode) {
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(btn.getResources().getDisplayMetrics().density * 27f);
        if (enabled) {
            bg.setColor(darkMode ? ACCENT_DARK : ACCENT);
            btn.setTextColor(Color.WHITE);
        } else {
            bg.setColor(darkMode ? 0xFF2C2C2E : 0xFFE5E5EA);
            btn.setTextColor(0xFF8E8E93);
        }
        btn.setBackground(bg);
    }

    private static class MotionTouchScale implements View.OnTouchListener {
        @Override public boolean onTouch(View v, android.view.MotionEvent e) {
            int a = e.getActionMasked();
            if (a == android.view.MotionEvent.ACTION_DOWN) {
                v.performHapticFeedback(1);
                v.animate().cancel();
                v.animate().scaleX(0.97f).scaleY(0.97f).alpha(0.9f).setDuration(200L).setInterpolator(EASE_EMPH).start();
            } else if (a == android.view.MotionEvent.ACTION_UP || a == android.view.MotionEvent.ACTION_CANCEL) {
                v.animate().cancel();
                v.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(200L).setInterpolator(SPRING).start();
            }
            return false;
        }
    }

    public View topBar(String backLabel, final boolean showBack, String centerTitle) {
        FrameLayout bar = new FrameLayout(getContext());
        bar.setPadding(dp(16), dp(44), dp(16), dp(6));
        if (showBack) {
            LinearLayout backRow = new LinearLayout(getContext());
            backRow.setOrientation(LinearLayout.HORIZONTAL);
            backRow.setGravity(Gravity.CENTER_VERTICAL);
            TextView arrow = new TextView(getContext());
            arrow.setText("‹");
            arrow.setTextSize(30f);
            arrow.setTextColor(accent());
            backRow.addView(arrow);
            TextView lbl = new TextView(getContext());
            lbl.setText(backLabel);
            lbl.setTextSize(17f);
            lbl.setTextColor(accent());
            lbl.setPadding(dp(2), 0, dp(8), 0);
            backRow.addView(lbl);
            backRow.setContentDescription(OobeStrings.t("back"));
            backRow.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { back(); }
            });
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.START | Gravity.CENTER_VERTICAL);
            bar.addView(backRow, lp);
        }
        if (centerTitle != null) {
            TextView ct = new TextView(getContext());
            ct.setText(centerTitle);
            ct.setTextSize(17f);
            ct.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            ct.setTextColor(textPrimary());
            ct.setGravity(Gravity.CENTER);
            bar.addView(ct, new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER));
        }
        return bar;
    }

    public static TextView bigTitle(Context ctx, String text, boolean darkMode, int gravity) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(34f);
        t.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        t.setTextColor(darkMode ? Color.WHITE : 0xFF1C1C1E);
        t.setGravity(gravity);
        return t;
    }

    public LinearLayout groupCard() {
        LinearLayout card = new LinearLayout(getContext());
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(20));
        bg.setColor(cardBg());
        card.setBackground(bg);
        card.setClipToOutline(true);
        card.setOutlineProvider(new ViewOutlineProvider() {
            @Override public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), dp(20));
            }
        });
        return card;
    }

    public View settingRow(String title, String subtitle, String value, boolean clickable, View.OnClickListener onClick, boolean showDivider) {
        FrameLayout row = new FrameLayout(getContext());
        int pad = dp(18);
        row.setPadding(pad, dp(14), pad, dp(14));
        LinearLayout left = new LinearLayout(getContext());
        left.setOrientation(LinearLayout.VERTICAL);
        TextView tvTitle = new TextView(getContext());
        tvTitle.setText(title);
        tvTitle.setTextSize(16.5f);
        tvTitle.setTextColor(textPrimary());
        left.addView(tvTitle);
        if (subtitle != null && subtitle.length() > 0) {
            TextView tvSub = new TextView(getContext());
            tvSub.setText(subtitle);
            tvSub.setTextSize(13f);
            tvSub.setTextColor(textSecondary());
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(3);
            left.addView(tvSub, slp);
        }
        row.addView(left, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER_VERTICAL));
        // Reserve right side via rightGravity sub-layout
        LinearLayout right = new LinearLayout(getContext());
        right.setOrientation(LinearLayout.HORIZONTAL);
        right.setGravity(Gravity.CENTER_VERTICAL);
        if (value != null && value.length() > 0) {
            TextView tvVal = new TextView(getContext());
            tvVal.setText(value);
            tvVal.setTextSize(14.5f);
            tvVal.setTextColor(textSecondary());
            tvVal.setMaxWidth(dp(210));
            right.addView(tvVal);
        }
        if (clickable) {
            TextView chev = new TextView(getContext());
            chev.setText(" ›");
            chev.setTextSize(20f);
            chev.setTextColor(textSecondary());
            right.addView(chev);
        }
        FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.END | Gravity.CENTER_VERTICAL);
        row.addView(right, rlp);
        left.setPadding(0, 0, dp(value != null && value.length() > 0 ? 80 : 30), 0);
        if (clickable && onClick != null) {
            row.setOnClickListener(onClick);
        }
        if (showDivider) {
            View line = new View(getContext());
            line.setBackgroundColor(dividerColor());
            FrameLayout.LayoutParams llp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, 1, Gravity.BOTTOM);
            llp.leftMargin = pad;
            row.addView(line, llp);
        }
        return row;
    }

    public void animateIn(View v, long delayMs, float dyDp) {
        if (MotionFx.isOff() || isAnimScaleZero()) {
            v.setAlpha(1f); v.setTranslationY(0f); return;
        }
        float dy = MotionFx.isLite() ? 0f : dp(dyDp);
        v.setAlpha(0f);
        v.setTranslationY(dy);
        v.animate().alpha(1f).translationY(0f).setDuration(MotionFx.isLite() ? 120L : 420L)
                .setStartDelay(delayMs).setInterpolator(new DecelerateInterpolator()).start();
    }

    /** Custom bottom ActionSheet with rounded corners (not system default dialog style). */
    public static void actionSheet(final Context ctx, final String title, final String[] items, final int selected, final OnPick onPick) {
        final Dialog dlg = new Dialog(ctx);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(ctx, 14), dp(ctx, 12), dp(ctx, 14), dp(ctx, 22));
        boolean dark = (ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;

        if (title != null) {
            TextView tv = new TextView(ctx);
            tv.setText(title);
            tv.setTextSize(13f);
            tv.setGravity(Gravity.CENTER);
            tv.setTextColor(dark ? 0xFF98989D : 0xFF6E6E73);
            tv.setPadding(0, dp(ctx, 4), 0, dp(ctx, 10));
            root.addView(tv);
        }

        LinearLayout group = new LinearLayout(ctx);
        group.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable gb = new GradientDrawable();
        gb.setCornerRadius(dp(ctx, 20));
        gb.setColor(dark ? 0xFF1C1C1E : Color.WHITE);
        group.setBackground(gb);
        group.setClipToOutline(true);

        for (int i = 0; i < items.length; i++) {
            final int idx = i;
            LinearLayout row = new LinearLayout(ctx);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(ctx, 20), 0, dp(ctx, 20), 0);
            TextView t = new TextView(ctx);
            t.setText(items[i]);
            t.setTextSize(16.5f);
            t.setTextColor(dark ? Color.WHITE : 0xFF1C1C1E);
            row.addView(t, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
            if (i == selected) {
                TextView check = new TextView(ctx);
                check.setText("✓");
                check.setTextSize(18f);
                check.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                check.setTextColor(dark ? ACCENT_DARK : ACCENT);
                row.addView(check);
            }
            row.setMinHeight(dp(ctx, 52));
            row.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try { dlg.dismiss(); } catch (Throwable ignored) {}
                    if (onPick != null) onPick.onPick(idx);
                }
            });
            group.addView(row, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(ctx, 52)));
            if (i < items.length - 1) {
                View line = new View(ctx);
                line.setBackgroundColor(dark ? 0xFF38383A : 0xFFE5E5EA);
                LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 1);
                llp.leftMargin = dp(ctx, 20);
                group.addView(line, llp);
            }
        }
        root.addView(group);

        LinearLayout cancelGroup = new LinearLayout(ctx);
        cancelGroup.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable cb = new GradientDrawable();
        cb.setCornerRadius(dp(ctx, 20));
        cb.setColor(dark ? 0xFF1C1C1E : Color.WHITE);
        cancelGroup.setBackground(cb);
        TextView cancel = new TextView(ctx);
        cancel.setText(OobeStrings.t("back").equals("返回") ? "取消" : (OobeStrings.lang().equals("en") ? "Cancel" : "キャンセル"));
        cancel.setTextSize(17f);
        cancel.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        cancel.setTextColor(dark ? ACCENT_DARK : ACCENT);
        cancel.setGravity(Gravity.CENTER);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        cancelGroup.addView(cancel, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(ctx, 54)));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        clp.topMargin = dp(ctx, 10);
        root.addView(cancelGroup, clp);

        dlg.setContentView(root);
        Window w = dlg.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            w.setGravity(Gravity.BOTTOM);
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        try {
            w.getDecorView().setPadding(0, 0, 0, 0);
        } catch (Throwable ignored) {}
        dlg.show();
        if (w != null) {
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            w.setWindowAnimations(android.R.style.Animation_InputMethod);
        }
        if (dark) {
            try { root.setBackgroundColor(dark ? 0xFF000000 : 0xFFF2F2F7); } catch (Throwable ignored) {}
        } else {
            root.setBackgroundColor(0xFFF2F2F7);
        }
    }

    public interface OnPick { void onPick(int idx); }

    private void complete(Object view) {
        OobeKit.complete(view);
    }

    public void applySystemBars() {
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null || a.isFinishing()) return;
            Window w = a.getWindow();
            w.setStatusBarColor(Color.TRANSPARENT);
            w.setNavigationBarColor(mBuiltStep == 0 || mBuiltStep == 3 || mBuiltStep == 4 ? cleanBg() : pageBg());
            boolean lightIconsBg = !dark();
            if (Build.VERSION.SDK_INT >= 26) {
                int flags = w.getDecorView().getSystemUiVisibility();
                flags = lightIconsBg ? (flags | View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR) : (flags & ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
                if (Build.VERSION.SDK_INT >= 26) {
                    flags = lightIconsBg ? (flags | 16) : (flags & ~16);
                }
                w.getDecorView().setSystemUiVisibility(flags);
            }
        } catch (Throwable ignored) {}
    }

    // ---------------- Predictive back via Proxy (no API 33/34 class loading on old OS) ----------------

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        applySystemBars();
        registerBackCallback();
        syncThemeAndStep();
    }

    @Override protected void onDetachedFromWindow() {
        unregisterBackCallback();
        super.onDetachedFromWindow();
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) applySystemBars();
    }

    private void registerBackCallback() {
        if (Build.VERSION.SDK_INT < 33 || mBackProxy != null) return;
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null) return;
            Window w = a.getWindow();
            Object disp = w.getClass().getMethod("getOnBackInvokedDispatcher").invoke(w);
            final Class<?> cbCls = Class.forName("android.window.OnBackInvokedCallback");
            final float wPx = getResources().getDisplayMetrics().widthPixels;
            InvocationHandler ih = new InvocationHandler() {
                @Override public Object invoke(Object proxy, Method method, Object[] args) {
                    String name = method.getName();
                    try {
                        if ("onBackInvoked".equals(name)) {
                            OobeFlowView.this.back();
                        } else if ("onBackStarted".equals(name)) {
                            mBackBaseTx = 0f;
                            OobeFlowView.this.animate().cancel();
                        } else if ("onBackProgressed".equals(name) && args != null && args.length > 0) {
                            float p = 0.5f;
                            Object ev = args[0];
                            try {
                                Object pr = ev.getClass().getMethod("getProgress").invoke(ev);
                                if (pr instanceof Float) p = ((Float) pr).floatValue();
                            } catch (Throwable ignored) {}
                            OobeFlowView.this.setTranslationX(p * wPx * 0.16f);
                            OobeFlowView.this.setScaleX(1f - p * 0.035f);
                            OobeFlowView.this.setScaleY(1f - p * 0.035f);
                            OobeFlowView.this.setAlpha(1f - p * 0.12f);
                        } else if ("onBackCancelled".equals(name)) {
                            OobeFlowView.this.animate().translationX(0f).scaleX(1f).scaleY(1f).alpha(1f)
                                    .setDuration(180L).setInterpolator(EASE_EMPH).start();
                        }
                    } catch (Throwable ignored) {}
                    return null;
                }
            };
            if (Build.VERSION.SDK_INT >= 34) {
                try {
                    Class<?> animCls = Class.forName("android.window.OnBackAnimationCallback");
                    mBackProxy = Proxy.newProxyInstance(animCls.getClassLoader(), new Class<?>[]{animCls}, ih);
                    mBackCbCls = animCls;
                } catch (Throwable t) {
                    mBackProxy = Proxy.newProxyInstance(cbCls.getClassLoader(), new Class<?>[]{cbCls}, ih);
                    mBackCbCls = cbCls;
                }
            } else {
                mBackProxy = Proxy.newProxyInstance(cbCls.getClassLoader(), new Class<?>[]{cbCls}, ih);
                mBackCbCls = cbCls;
            }
            int priority = 2000000;
            try {
                Class<?> dispCls = Class.forName("android.window.OnBackInvokedDispatcher");
                priority = dispCls.getField("PRIORITY_OVERLAY").getInt(null);
                Method reg = dispCls.getMethod("registerOnBackInvokedCallback", int.class, cbCls);
                reg.invoke(disp, priority, mBackProxy);
            } catch (Throwable t2) {
                disp.getClass().getMethod("registerOnBackInvokedCallback", int.class, cbCls).invoke(disp, priority, mBackProxy);
            }
            mBackDisp = disp;
        } catch (Throwable t) {
            mBackDisp = null;
            mBackProxy = null;
        }
    }

    private void unregisterBackCallback() {
        if (mBackDisp != null && mBackProxy != null && mBackCbCls != null) {
            try {
                mBackDisp.getClass().getMethod("unregisterOnBackInvokedCallback", mBackCbCls).invoke(mBackDisp, mBackProxy);
            } catch (Throwable ignored) {}
        }
        mBackDisp = null;
        mBackProxy = null;
        mBackCbCls = null;
        setTranslationX(0f);
        setScaleX(1f);
        setScaleY(1f);
        setAlpha(1f);
    }

    private static int dp(Context c, float v) { return UiScale.dp(c, v); }
}
'''

# Fix simple name conflict in OobeFlowView: static dp(Context,float) and instance dp(float) coexist fine in Java (overloading). Remove unused ButtonViewHolder inner wrapper complexity? ButtonViewHolder works. Remove `private static final int STEP_LEGAL` duplication conflict? It's fine.

files["OobeWelcomePage.java"] = r'''package aurabuyfix;

import android.graphics.Color;
import android.view.Gravity;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Step 1: Welcome screen. */
public final class OobeWelcomePage extends FrameLayout {
    public OobeWelcomePage(final OobeFlowView flow) {
        super(flow.getContext());
        setBackgroundColor(flow.cleanBg());
        int sw = getResources().getDisplayMetrics().widthPixels;
        int sh = getResources().getDisplayMetrics().heightPixels;

        LinearLayout col = new LinearLayout(flow.getContext());
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.START);
        int pad = flow.dp(24);
        col.setPadding(pad, 0, pad, 0);

        LinearLayout.LayoutParams sp1 = new LinearLayout.LayoutParams(1, (int) (sh * 0.22f));
        col.addView(new android.view.View(flow.getContext()), sp1);

        TextView title = new TextView(flow.getContext());
        title.setText(OobeStrings.t("welcome_title"));
        title.setTextSize(34f);
        title.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        title.setTextColor(flow.textPrimary());
        col.addView(title);

        TextView brand = new TextView(flow.getContext());
        brand.setText(OobeStrings.t("brand"));
        brand.setTextSize(44f);
        brand.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        brand.setTextColor(flow.accent());
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.topMargin = flow.dp(2);
        col.addView(brand, blp);

        TextView tag = new TextView(flow.getContext());
        tag.setText(OobeStrings.t("welcome_tagline"));
        tag.setTextSize(21f);
        tag.setTextColor(flow.textSecondary());
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = flow.dp(20);
        col.addView(tag, tlp);

        addView(col, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START));

        OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(flow.getContext(), OobeStrings.t("continue"), new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) {
                flow.go(OobeKit.STEP_PREP);
            }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = pad;
        flp.rightMargin = pad;
        flp.bottomMargin = flow.dp(56);
        addView(btnH.root, flp);

        flow.animateIn(title, 40L, 12f);
        flow.animateIn(brand, 110L, 12f);
        flow.animateIn(tag, 180L, 12f);
        flow.animateIn(btnH.root, 260L, 8f);
    }
}
'''

files["OobePrepPage.java"] = r'''package aurabuyfix;

import android.Manifest;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/** Step 2: Getting Ready (Android version, audio/notification permissions, language & default service). */
public final class OobePrepPage extends LinearLayout {
    private final OobeFlowView mFlow;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final Map<String, TextView> mStatusViews = new HashMap<>();
    private final Map<String, TextView> mHintViews = new HashMap<>();
    private final Map<String, TextView> mValueViews = new HashMap<>();
    private static final Set<String> sDeniedOnce = new HashSet<>();

    private String mAudioPerm;
    private String mNotifPerm = "android.permission.POST_NOTIFICATIONS";

    public OobePrepPage(final OobeFlowView flow) {
        super(flow.getContext());
        mFlow = flow;
        setOrientation(VERTICAL);
        Context ctx = flow.getContext();
        setBackgroundColor(flow.pageBg());
        int pad = flow.dp(20);
        setPadding(pad, 0, pad, 0);

        if (Build.VERSION.SDK_INT >= 33) {
            mAudioPerm = Manifest.permission.READ_MEDIA_AUDIO;
        } else {
            mAudioPerm = Manifest.permission.READ_EXTERNAL_STORAGE;
        }

        addView(flow.topBar(OobeStrings.t("back"), true, null));
        TextView title = OobeFlowView.bigTitle(ctx, OobeStrings.t("prep_title"), flow.dark(), Gravity.START);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        tlp.bottomMargin = flow.dp(20);
        tlp.leftMargin = flow.dp(4);
        addView(title, tlp);

        // Group 1: version + permissions
        LinearLayout g1 = flow.groupCard();
        String verSub = "Android " + Build.VERSION.RELEASE + " · API " + Build.VERSION.SDK_INT;
        boolean sdkOk = Build.VERSION.SDK_INT >= 33;
        g1.addView(flow.settingRow(OobeStrings.t("android_version"), verSub, sdkOk ? "✓" : "✕", false, null, true));
        // color the SDK status icon by wrapping lookup after build below

        mStatusViews.put(mAudioPerm, new TextView(ctx));
        mHintViews.put(mAudioPerm, new TextView(ctx));
        g1.addView(buildPermRow(mAudioPerm, OobeStrings.t("audio_perm_title"), OobeStrings.t("audio_perm_hint"), Build.VERSION.SDK_INT >= 33, true));

        mStatusViews.put(mNotifPerm, new TextView(ctx));
        mHintViews.put(mNotifPerm, new TextView(ctx));
        g1.addView(buildPermRow(mNotifPerm, OobeStrings.t("notif_perm_title"), OobeStrings.t("notif_perm_hint"), Build.VERSION.SDK_INT >= 33, false));

        // color SDK row value
        FrameLayout sdkRow = (FrameLayout) g1.getChildAt(0);
        for (int i = 0; i < sdkRow.getChildCount(); i++) {
            android.view.View v = sdkRow.getChildAt(i);
            if (v instanceof LinearLayout) {
                LinearLayout r = (LinearLayout) v;
                for (int j = 0; j < r.getChildCount(); j++) {
                    if (r.getChildAt(j) instanceof TextView) {
                        TextView tv = (TextView) r.getChildAt(j);
                        if (tv.getText().toString().equals("✓")) {
                            tv.setTextColor(0xFF34C759);
                            tv.setTextSize(18f);
                            tv.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                        } else if (tv.getText().toString().equals("✕")) {
                            tv.setTextColor(0xFFFF3B30);
                            tv.setTextSize(18f);
                            tv.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                        }
                    }
                }
            }
        }

        addView(g1, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        // Group 2: language & default music service
        LinearLayout g2 = flow.groupCard();
        String lang = OobeStrings.lang();
        View langRow = flow.settingRow(OobeStrings.t("language"), null, OobeStrings.langNativeName(lang), true, new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) { showLanguageSheet(); }
        }, true);
        g2.addView(langRow);

        String curSrc = OobeKit.getCloudSource();
        g2.addView(flow.settingRow(OobeStrings.t("music_service"), null, OobeStrings.sourceLabel(curSrc), true, new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) { showSourceSheet(); }
        }, false));

        LinearLayout.LayoutParams g2lp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        g2lp.topMargin = flow.dp(20);
        addView(g2, g2lp);

        // spacer + bottom continue
        addView(new android.view.View(ctx), new LinearLayout.LayoutParams(1, 0, 1f));
        OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(ctx, OobeStrings.t("continue"), new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) {
                flow.go(OobeKit.STEP_AGREEMENTS);
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        blp.bottomMargin = flow.dp(32);
        addView(btnH.root, blp);

        // animate rows subtle entrance
        flow.animateIn(g1, 20L, 10f);
        flow.animateIn(g2, 80L, 10f);
    }

    private android.view.View buildPermRow(final String perm, String title, String hint, boolean runtimeNeeded, boolean divider) {
        boolean granted = !runtimeNeeded || isGranted(perm);
        FrameLayout row = new FrameLayout(getContext());
        row.setPadding(mFlow.dp(18), mFlow.dp(14), mFlow.dp(18), mFlow.dp(14));

        LinearLayout left = new LinearLayout(getContext());
        left.setOrientation(LinearLayout.VERTICAL);
        left.setPadding(0, 0, mFlow.dp(90), 0);
        TextView t = new TextView(getContext());
        t.setText(title);
        t.setTextSize(16.5f);
        t.setTextColor(mFlow.textPrimary());
        left.addView(t);

        TextView h = new TextView(getContext());
        h.setText(granted ? "" : hint);
        h.setVisibility(granted ? GONE : VISIBLE);
        h.setTextSize(12.5f);
        h.setTextColor(mFlow.textSecondary());
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        hlp.topMargin = mFlow.dp(3);
        left.addView(h, hlp);
        mHintViews.put(perm, h);

        FrameLayout.LayoutParams llp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER_VERTICAL);
        row.addView(left, llp);

        TextView right = new TextView(getContext());
        right.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        right.setTextSize(14.5f);
        row.addView(right, new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.END | Gravity.CENTER_VERTICAL));
        mStatusViews.put(perm, right);
        updateStatusView(perm, right, h, granted, runtimeNeeded);

        if (runtimeNeeded && !granted) {
            row.setOnClickListener(new android.view.View.OnClickListener() {
                @Override public void onClick(android.view.View v) { handlePermClick(perm); }
            });
        }
        if (divider) {
            android.view.View line = new android.view.View(getContext());
            line.setBackgroundColor(mFlow.dividerColor());
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, 1, Gravity.BOTTOM);
            lp.leftMargin = mFlow.dp(18);
            row.addView(line, lp);
        }
        return row;
    }

    private void updateStatusView(String perm, TextView right, TextView hint, boolean granted, boolean runtimeNeeded) {
        if (granted) {
            right.setText(OobeStrings.t("perm_granted") + "  ✓");
            right.setTextColor(0xFF34C759);
            hint.setVisibility(GONE);
        } else {
            right.setText(runtimeNeeded ? "›" : "");
            right.setTextSize(22f);
            right.setTextColor(mFlow.textSecondary());
            hint.setText(perm.equals(mAudioPerm) ? OobeStrings.t("audio_perm_hint") : OobeStrings.t("notif_perm_hint"));
            hint.setVisibility(VISIBLE);
        }
    }

    private boolean isGranted(String perm) {
        if (Build.VERSION.SDK_INT < 23) return true;
        try { return getContext().checkSelfPermission(perm) == PackageManager.PERMISSION_GRANTED; } catch (Throwable t) { return false; }
    }

    private void handlePermClick(final String perm) {
        if (Build.VERSION.SDK_INT < 33) return;
        try {
            android.app.Activity a = OobeFlowView.findActivity(getContext());
            if (a == null) a = mFlow.topActivityIfNeeded();
            if (a == null) return;
            if (sDeniedOnce.contains(perm)) {
                Intent it = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
                it.setData(Uri.parse("package:" + getContext().getPackageName()));
                a.startActivity(it);
                startPermissionWatch(perm, true);
                return;
            }
            sDeniedOnce.add(perm); // if request finishes without grant, next click goes to settings
            a.requestPermissions(new String[]{perm}, perm.equals(mAudioPerm) ? 5101 : 5102);
            startPermissionWatch(perm, false);
        } catch (Throwable ignored) {}
    }

    private void startPermissionWatch(final String perm, final boolean fromSettings) {
        final long start = System.currentTimeMillis();
        final boolean[] wasGranted = {false};
        Runnable poll = new Runnable() {
            @Override public void run() {
                boolean ok = isGranted(perm);
                if (ok) {
                    sDeniedOnce.remove(perm);
                    mFlow.refreshCurrentPage();
                    return;
                }
                if (fromSettings && System.currentTimeMillis() - start < 30000L) {
                    mHandler.postDelayed(this, 600L);
                }
            }
        };
        mHandler.postDelayed(poll, 700L);
        mHandler.postDelayed(poll, 2000L);
        mHandler.postDelayed(poll, 4000L);
        mHandler.postDelayed(poll, 8000L);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        // remove synthetic status placeholders created during row building
        for (TextView tv : mStatusViews.values()) {
            // only our actual row status views have parent == FrameLayout row, fresh placeholder ones have parent null
        }
    }

    private void showLanguageSheet() {
        String[] labels = {"简体中文", "English", "日本語"};
        String cur = OobeStrings.lang();
        int sel = cur.equals("en") ? 1 : (cur.equals("ja") ? 2 : 0);
        OobeFlowView.actionSheet(getContext(), OobeStrings.t("language"), labels, sel, new OobeFlowView.OnPick() {
            @Override public void onPick(int idx) {
                String code = idx == 1 ? "en" : (idx == 2 ? "ja" : "zh");
                OobeKit.setLanguage(code);
                mFlow.post(new Runnable() {
                    @Override public void run() { mFlow.refreshCurrentPage(); }
                });
            }
        });
    }

    private void showSourceSheet() {
        String[] codes = OobeStrings.sourceCodes();
        String[] labels = new String[codes.length];
        for (int i = 0; i < codes.length; i++) labels[i] = OobeStrings.sourceLabel(codes[i]);
        String cur = OobeKit.getCloudSource();
        int sel = 0;
        for (int i = 0; i < codes.length; i++) if (codes[i].equals(cur)) sel = i;
        OobeFlowView.actionSheet(getContext(), OobeStrings.t("music_service"), labels, sel, new OobeFlowView.OnPick() {
            @Override public void onPick(int idx) {
                OobeKit.setCloudSource(codes[idx]);
                mFlow.refreshCurrentPage();
            }
        });
    }
}
'''
# Clean OobePrepPage: remove unused mStatusViews placeholders / unused OobeFlowView.topActivityIfNeeded (nonexistent!)
s_prep = files["OobePrepPage.java"]
s_prep = s_prep.replace("if (a == null) a = mFlow.topActivityIfNeeded();", "if (a == null) a = aurabuyfix.MotionFx.topActivity();")
s_prep = s_prep.replace("""        mStatusViews.put(mAudioPerm, new TextView(ctx));
        mHintViews.put(mAudioPerm, new TextView(ctx));
""", "")
s_prep = s_prep.replace("""        mStatusViews.put(mNotifPerm, new TextView(ctx));
        mHintViews.put(mNotifPerm, new TextView(ctx));
""", "")
s_prep = s_prep.replace("""    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        // remove synthetic status placeholders created during row building
        for (TextView tv : mStatusViews.values()) {
            // only our actual row status views have parent == FrameLayout row, fresh placeholder ones have parent null
        }
    }
""", "")
s_prep = s_prep.replace("import android.content.pm.PackageManager;", "import android.content.pm.PackageManager;")
files["OobePrepPage.java"] = s_prep

files["OobeAgreementsPage.java"] = r'''package aurabuyfix;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Step 3 Agreements + Step LEGAL body reader. */
public final class OobeAgreementsPage extends FrameLayout {
    private final OobeFlowView mFlow;
    private boolean mChecked;

    public OobeAgreementsPage(final OobeFlowView flow, boolean legalMode) {
        super(flow.getContext());
        mFlow = flow;
        setBackgroundColor(flow.pageBg());
        if (legalMode) {
            buildLegalBody();
        } else {
            buildAgreements();
        }
    }

    private void buildAgreements() {
        final LinearLayout col = new LinearLayout(getContext());
        col.setOrientation(LinearLayout.VERTICAL);
        int pad = mFlow.dp(20);
        col.setPadding(pad, 0, pad, 0);
        addView(col, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        col.addView(mFlow.topBar(OobeStrings.t("back"), true, null));
        TextView title = OobeFlowView.bigTitle(getContext(), OobeStrings.t("agreements_title"), mFlow.dark(), Gravity.START);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        tlp.bottomMargin = mFlow.dp(20);
        tlp.leftMargin = mFlow.dp(4);
        col.addView(title, tlp);

        LinearLayout card = mFlow.groupCard();
        final String[] titles = {OobeStrings.t("user_agreement"), OobeStrings.t("disclaimer"), OobeStrings.t("privacy")};
        for (int i = 0; i < 3; i++) {
            final int idx = i;
            card.addView(mFlow.settingRow(titles[i], null, null, true, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    OobeKit.legalDoc = idx;
                    mFlow.go(OobeKit.STEP_LEGAL);
                }
            }, i < 2));
        }
        col.addView(card);

        mChecked = OobeKit.agreed;
        LinearLayout checkRow = new LinearLayout(getContext());
        checkRow.setOrientation(LinearLayout.HORIZONTAL);
        checkRow.setGravity(Gravity.TOP);
        final CheckCircle circle = new CheckCircle(getContext(), mChecked);
        FrameLayout cWrap = new FrameLayout(getContext());
        cWrap.addView(circle, new FrameLayout.LayoutParams(mFlow.dp(28), mFlow.dp(28), Gravity.CENTER));
        checkRow.addView(cWrap, new LinearLayout.LayoutParams(mFlow.dp(36), mFlow.dp(36)));

        TextView txt = new TextView(getContext());
        txt.setText(OobeStrings.t("agreement_checkbox"));
        txt.setTextSize(13.5f);
        txt.setTextColor(mFlow.textSecondary());
        txt.setLineSpacing(mFlow.dp(3), 1.1f);
        LinearLayout.LayoutParams xlp = new LinearLayout.LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
        xlp.topMargin = mFlow.dp(4);
        xlp.leftMargin = mFlow.dp(4);
        checkRow.addView(txt, xlp);

        final OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(getContext(), OobeStrings.t("continue"), new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (!OobeKit.agreed) return;
                mFlow.go(OobeKit.STEP_FEATURES);
            }
        });
        final FrameLayout bottomWrap = new FrameLayout(getContext());
        FrameLayout.LayoutParams bl = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM);
        bottomWrap.setPadding(mFlow.dp(20), mFlow.dp(8), mFlow.dp(20), mFlow.dp(34));
        bottomWrap.addView(btnH.root, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        final Runnable[] refreshBtn = new Runnable[1];
        refreshBtn[0] = new Runnable() {
            @Override public void run() {
                OobeKit.agreed = mChecked;
                circle.setChecked(mChecked);
                OobeFlowView.stylePill(btnH.root, mChecked, mFlow.dark());
            }
        };
        refreshBtn[0].run();

        View.OnClickListener toggle = new View.OnClickListener() {
            @Override public void onClick(View v) {
                mChecked = !mChecked;
                refreshBtn[0].run();
            }
        };
        checkRow.setOnClickListener(toggle);
        circle.setOnClickListener(toggle);

        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        clp.topMargin = mFlow.dp(16);
        col.addView(checkRow, clp);

        // use ScrollView so checkbox & bottom never overlap on small screens
        ScrollView sv = new ScrollView(getContext());
        sv.setVerticalScrollBarEnabled(false);
        col.removeView(checkRow);
        LinearLayout inner = new LinearLayout(getContext());
        inner.setOrientation(LinearLayout.VERTICAL);
        // Move col content inside ScrollView cleanly: keep current layout and position checkRow above bottom
        col.addView(checkRow, clp);
        addView(bottomWrap, new LayoutParams(LayoutParams.MATCH_PARENT, mFlow.dp(140), Gravity.BOTTOM));
        // pad bottom of col so checkbox sits above bottom button
        col.setPadding(pad, 0, pad, mFlow.dp(140));
        // Ensure checkRow above bottom: give col weight-based spacing with flexible spacer
        View sp = new View(getContext());
        // Put checkRow after spacer with weight by rebuilding bottom placement: simplest reliable -> place checkRow inside a FrameLayout above bottom bar
        col.removeView(checkRow);
        FrameLayout lower = new FrameLayout(getContext());
        FrameLayout.LayoutParams llp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM);
        llp.bottomMargin = mFlow.dp(118);
        llp.leftMargin = pad;
        llp.rightMargin = pad;
        lower.addView(checkRow, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        addView(lower, llp);

        mFlow.animateIn(card, 20L, 10f);
    }

    private void buildLegalBody() {
        LinearLayout root = new LinearLayout(getContext());
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(mFlow.cleanBg());
        String key = OobeKit.legalDoc == 0 ? "user_agreement" : (OobeKit.legalDoc == 1 ? "disclaimer" : "privacy");
        root.addView(mFlow.topBar(OobeStrings.t("back"), true, OobeStrings.t(key)));

        ScrollView sv = new ScrollView(getContext());
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(getContext());
        body.setOrientation(LinearLayout.VERTICAL);
        int pad = mFlow.dp(24);
        body.setPadding(pad, mFlow.dp(8), pad, mFlow.dp(36));

        String full = OobeKit.readLegal(getContext(), OobeKit.legalDoc, OobeStrings.lang());
        String[] lines = full.split("\n", -1);
        for (String line : lines) {
            String t = line.trim();
            if (t.length() == 0) continue;
            TextView tv = new TextView(getContext());
            tv.setText(t);
            tv.setTextSize(15f);
            tv.setTextColor(mFlow.dark() ? 0xFFD1D1D6 : 0xFF3A3A3C);
            tv.setLineSpacing(mFlow.dp(9), 1.0f); // ~24sp line spacing for 15sp text
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = mFlow.dp(12);
            body.addView(tv, lp);
        }
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));
        addView(root, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
    }

    private static class CheckCircle extends View {
        private boolean mChecked;
        private final Paint mPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path mPath = new Path();
        CheckCircle(android.content.Context ctx, boolean checked) { super(ctx); mChecked = checked; }
        void setChecked(boolean c) { mChecked = c; invalidate(); }
        @Override protected void onDraw(Canvas c) {
            super.onDraw(c);
            float cx = getWidth() * 0.5f, cy = getHeight() * 0.5f, r = getWidth() * 0.46f;
            if (mChecked) {
                mPaint.setStyle(Paint.Style.FILL);
                mPaint.setColor(OobeFlowView.ACCENT);
                c.drawCircle(cx, cy, r, mPaint);
                mPaint.setStyle(Paint.Style.STROKE);
                mPaint.setColor(Color.WHITE);
                mPaint.setStrokeWidth(getWidth() * 0.085f);
                mPaint.setStrokeCap(Paint.Cap.ROUND);
                mPaint.setStrokeJoin(Paint.Join.ROUND);
                mPath.reset();
                mPath.moveTo(cx - r * 0.45f, cy + r * 0.02f);
                mPath.lineTo(cx - r * 0.10f, cy + r * 0.36f);
                mPath.lineTo(cx + r * 0.50f, cy - r * 0.32f);
                c.drawPath(mPath, mPaint);
            } else {
                mPaint.setStyle(Paint.Style.STROKE);
                mPaint.setStrokeWidth(getWidth() * 0.06f);
                mPaint.setColor(0xFFC7C7CC);
                c.drawCircle(cx, cy, r, mPaint);
            }
        }
    }
}
'''

files["OobeFeaturesPage.java"] = r'''package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/** Step 4: Explore features with infinite 4-card stack deck, dots & Canvas art cards. */
public final class OobeFeaturesPage extends FrameLayout {
    private static final int[] ACCENTS = {0xFF0071E3, 0xFF34C759, 0xFFFF9F0A, 0xFFAF52DE};
    private final OobeFlowView mFlow;
    private final DeckLayout mDeck;
    private final List<TextView> mDotViews = new ArrayList<>();

    public OobeFeaturesPage(final OobeFlowView flow) {
        super(flow.getContext());
        mFlow = flow;
        setBackgroundColor(flow.cleanBg());
        ContextHolder.ch = getContext();

        // Top bar
        View bar = flow.topBar(OobeStrings.t("back"), true, null);
        addView(bar, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP));

        TextView title = OobeFlowView.bigTitle(getContext(), OobeStrings.t("features_title"), flow.dark(), Gravity.CENTER);
        TextView sub = new TextView(getContext());
        sub.setText(OobeStrings.t("features_subtitle"));
        sub.setTextSize(15f);
        sub.setTextColor(flow.textSecondary());
        sub.setGravity(Gravity.CENTER);

        LinearLayout header = new LinearLayout(getContext());
        header.setOrientation(LinearLayout.VERTICAL);
        header.addView(title);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        slp.topMargin = flow.dp(6);
        header.addView(sub, slp);
        FrameLayout.LayoutParams hlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP);
        hlp.topMargin = flow.dp(82);
        addView(header, hlp);

        // Deck container
        mDeck = new DeckLayout(getContext(), flow);
        FrameLayout.LayoutParams dlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, flow.dp(372), Gravity.CENTER);
        dlp.leftMargin = flow.dp(16);
        dlp.rightMargin = flow.dp(16);
        dlp.topMargin = flow.dp(12);
        addView(mDeck, dlp);

        // Indicator dots
        LinearLayout dotRow = new LinearLayout(getContext());
        dotRow.setOrientation(LinearLayout.HORIZONTAL);
        dotRow.setGravity(Gravity.CENTER);
        for (int i = 0; i < 4; i++) {
            final int idx = i;
            TextView dot = new TextView(getContext());
            dot.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { mDeck.jumpTo(idx); }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(flow.dp(i == OobeKit.cardIndex ? 22 : 7), flow.dp(7));
            lp.leftMargin = flow.dp(4);
            lp.rightMargin = flow.dp(4);
            dotRow.addView(dot, lp);
            mDotViews.add(dot);
        }
        FrameLayout.LayoutParams drlp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        drlp.bottomMargin = flow.dp(188);
        addView(dotRow, drlp);

        TextView hint = new TextView(getContext());
        hint.setText(OobeStrings.t("features_hint"));
        hint.setTextSize(12.5f);
        hint.setTextColor(flow.textSecondary());
        hint.setAlpha(0.78f);
        hint.setGravity(Gravity.CENTER);
        FrameLayout.LayoutParams hilp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        hilp.bottomMargin = flow.dp(144);
        addView(hint, hilp);

        OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(getContext(), OobeStrings.t("continue"), new View.OnClickListener() {
            @Override public void onClick(View v) { flow.go(OobeKit.STEP_COMPLETE); }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = flow.dp(24);
        flp.rightMargin = flow.dp(24);
        flp.bottomMargin = flow.dp(48);
        addView(btnH.root, flp);

        mDeck.onLayoutChanged();
        mFlow.post(new Runnable() {
            @Override public void run() { mDeck.animateToSlots(false); }
        });
        refreshDots();
    }

    private static class ContextHolder { static android.content.Context ch; }

    private void refreshDots() {
        int accent = ACCENTS[((OobeKit.cardIndex % 4) + 4) % 4];
        for (int i = 0; i < mDotViews.size(); i++) {
            TextView d = mDotViews.get(i);
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            g.setColor(i == OobeKit.cardIndex ? accent : (accent & 0x00FFFFFF | 0x55000000));
            d.setBackground(g);
            LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) d.getLayoutParams();
            lp.width = mFlow.dp(i == OobeKit.cardIndex ? 22 : 7);
            lp.height = mFlow.dp(7);
            d.setLayoutParams(lp);
        }
    }

    private static final class DeckLayout extends FrameLayout {
        private final OobeFlowView mFlow;
        private final View[] mCards = new View[4];
        private final OobeFeatureArt[] mArts = new OobeFeatureArt[4];
        private float mStartX, mDownX, mDownY;
        private boolean mDragging = false;
        private boolean mExiting = false;
        private long mDownTime = 0L;

        DeckLayout(android.content.Context ctx, OobeFlowView flow) {
            super(ctx);
            mFlow = flow;
            setClipChildren(false);
            for (int i = 0; i < 4; i++) {
                View card = buildCard(i);
                mCards[i] = card;
                addView(card, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
            }
            for (int i = 0; i < 4; i++) applySlotPose(i, false);
            onLayoutChanged();
        }

        private View buildCard(int idx) {
            int accent = ACCENTS[idx];
            FrameLayout card = new FrameLayout(getContext());
            card.setClipToOutline(true);
            card.setOutlineProvider(new ViewOutlineProvider() {
                @Override public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), mFlow.dp(28));
                }
            });
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(mFlow.dark() ? 0xFF1C1C1E : Color.WHITE);
            bg.setCornerRadius(mFlow.dp(28));
            bg.setStroke(1, mFlow.dark() ? 0xFF2C2C2E : 0xFFE5E5EA);
            card.setBackground(bg);

            TextView badge = new TextView(getContext());
            badge.setText(OobeStrings.t("feat" + (idx + 1) + "_badge"));
            badge.setTextSize(12f);
            badge.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            badge.setTextColor(accent);
            badge.setGravity(Gravity.CENTER);
            GradientDrawable bb = new GradientDrawable();
            bb.setCornerRadius(mFlow.dp(12));
            bb.setColor((accent & 0x00FFFFFF) | 0x1E000000);
            badge.setBackground(bb);
            badge.setPadding(mFlow.dp(11), mFlow.dp(5), mFlow.dp(11), mFlow.dp(5));
            FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            blp.leftMargin = mFlow.dp(20);
            blp.topMargin = mFlow.dp(20);
            card.addView(badge, blp);

            TextView title = new TextView(getContext());
            title.setText(OobeStrings.t("feat" + (idx + 1) + "_title"));
            title.setTextSize(22f);
            title.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            title.setTextColor(mFlow.textPrimary());
            FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            tlp.leftMargin = mFlow.dp(20);
            tlp.rightMargin = mFlow.dp(20);
            tlp.topMargin = mFlow.dp(58);
            card.addView(title, tlp);

            TextView desc = new TextView(getContext());
            desc.setText(OobeStrings.t("feat" + (idx + 1) + "_desc"));
            desc.setTextSize(14.5f);
            desc.setTextColor(mFlow.textSecondary());
            desc.setLineSpacing(mFlow.dp(3), 1.1f);
            FrameLayout.LayoutParams dlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            dlp.leftMargin = mFlow.dp(20);
            dlp.rightMargin = mFlow.dp(20);
            dlp.topMargin = mFlow.dp(94);
            card.addView(desc, dlp);

            OobeFeatureArt art = new OobeFeatureArt(getContext(), idx, accent);
            mArts[idx] = art;
            FrameLayout.LayoutParams alp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, mFlow.dp(200), Gravity.BOTTOM);
            alp.bottomMargin = mFlow.dp(6);
            card.addView(art, alp);

            card.setContentDescription(OobeStrings.t("feat" + (idx + 1) + "_title"));
            return card;
        }

        private int slotOf(int cardIdx) {
            int s = (cardIdx - OobeKit.cardIndex) % 4;
            if (s < 0) s += 4;
            return s;
        }

        private void applySlotPose(int cardIdx, boolean anim, long dur) {
            View v = mCards[cardIdx];
            float w = getWidth() > 0 ? getWidth() : dp(getContext(), 360);
            int s = slotOf(cardIdx);
            float tx = 0f, ty = 0f, rot = 0f, scale = 1f, alpha = 1f;
            if (s == 1) { tx = dp(getContext(), 6); ty = dp(getContext(), 6); rot = 2.6f; scale = 0.955f; alpha = 0.90f; }
            else if (s == 2) { tx = -dp(getContext(), 7); ty = dp(getContext(), 11); rot = -3.2f; scale = 0.91f; alpha = 0.76f; }
            else if (s == 3) { tx = dp(getContext(), 8); ty = dp(getContext(), 13); rot = 4.0f; scale = 0.875f; alpha = 0f; }
            v.setPivotX(w * 0.5f);
            v.setPivotY(getHeight() * 0.5f);
            v.setTranslationZ((4 - s) * 10f);
            if (!anim) {
                v.animate().cancel();
                v.setTranslationX(tx); v.setTranslationY(ty); v.setRotation(rot);
                v.setScaleX(scale); v.setScaleY(scale); v.setAlpha(alpha);
            } else {
                v.animate().translationX(tx).translationY(ty).rotation(rot).scaleX(scale).scaleY(scale).alpha(alpha)
                        .setDuration(dur).setInterpolator(EASE_DECK).setListener(null).start();
            }
        }

        private static final android.view.animation.Interpolator EASE_DECK = new DecelerateInterpolator();

        void onLayoutChanged() {
            updateArtActive();
        }

        void updateArtActive() {
            for (int i = 0; i < 4; i++) {
                boolean on = (i == OobeKit.cardIndex && !mDragging && !mExiting);
                mArts[i].setActive(on);
            }
        }

        void jumpTo(int target) {
            int idx = ((target % 4) + 4) % 4;
            if (mExiting) return;
            OobeKit.cardIndex = idx;
            animateToSlots(true);
        }

        void animateToSlots(boolean anim) {
            for (int i = 0; i < 4; i++) applySlotPose(i, anim, 230L);
            ((OobeFeaturesPage) getParentRef()).refreshDots();
            updateArtActive();
        }

        private OobeFeaturesPage getParentRef() {
            return (OobeFeaturesPage) getParent();
        }

        private void next() { turn(+1); }
        private void prev() { turn(-1); }

        private void turn(final int delta) {
            if (mExiting) return;
            mExiting = true;
            final int oldIdx = OobeKit.cardIndex;
            final int w = getWidth() > 0 ? getWidth() : dp(getContext(), 360);
            final View outCard = mCards[oldIdx];

            if (delta > 0) {
                // out card flies left & fades while others promote to their new slots
                outCard.animate().cancel();
                outCard.setTranslationZ(60f);
                outCard.animate().translationX(-w * 0.55f).alpha(0f).rotation(-10f)
                        .setDuration(200L).setInterpolator(EASE_DECK).start();
                OobeKit.cardIndex = ((oldIdx + 1) % 4);
                for (int i = 0; i < 4; i++) {
                    if (i != oldIdx) applySlotPose(i, true, 230L);
                }
                postDelayed(new Runnable() {
                    @Override public void run() {
                        outCard.setTranslationZ(10f);
                        applySlotPose(oldIdx, false, 0L);
                        mExiting = false;
                        ((OobeFeaturesPage) getParentRef()).refreshDots();
                        updateArtActive();
                    }
                }, 230L);
            } else {
                // last card comes in from left to front; current front goes to back-1
                int newIdx = ((oldIdx - 1) % 4 + 4) % 4;
                final View inCard = mCards[newIdx];
                inCard.setPivotX(w * 0.5f);
                inCard.setTranslationZ(70f);
                inCard.setTranslationX(-w * 0.45f);
                inCard.setRotation(-9f);
                inCard.setAlpha(0f);
                inCard.animate().translationX(0f).alpha(1f).rotation(0f).scaleX(1f).scaleY(1f)
                        .setDuration(230L).setInterpolator(EASE_DECK).start();
                OobeKit.cardIndex = newIdx;
                for (int i = 0; i < 4; i++) {
                    if (i != newIdx) applySlotPose(i, true, 230L);
                }
                postDelayed(new Runnable() {
                    @Override public void run() {
                        for (int i = 0; i < 4; i++) applySlotPose(i, false, 0L);
                        mExiting = false;
                        ((OobeFeaturesPage) getParentRef()).refreshDots();
                        updateArtActive();
                    }
                }, 230L);
            }
            updateArtActive();
        }

        private void rebound() {
            mDragging = false;
            for (int i = 0; i < 4; i++) applySlotPose(i, true, 220L);
            updateArtActive();
        }

        @Override public boolean onTouchEvent(MotionEvent e) { return true; }

        @Override public boolean onInterceptTouchEvent(MotionEvent e) {
            return true;
        }

        @Override public boolean dispatchTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            int slop = dp(getContext(), 8);
            if (action == MotionEvent.ACTION_DOWN) {
                mStartX = e.getX();
                mDownX = mStartX;
                mDownY = e.getY();
                mDownTime = System.currentTimeMillis();
                mDragging = false;
                return true;
            }
            if (mExiting) return true;
            if (action == MotionEvent.ACTION_MOVE) {
                float dx = e.getX() - mStartX;
                if (!mDragging && Math.abs(dx) > slop) {
                    mDragging = true;
                    updateArtActive();
                }
                if (mDragging) {
                    applyDragPose(dx);
                }
                return true;
            }
            if (action == MotionEvent.ACTION_UP) {
                float dx = e.getX() - mStartX;
                float th = dp(getContext(), 56);
                if (!mDragging && Math.abs(dx) < slop && (System.currentTimeMillis() - mDownTime) < 400L) {
                    float w = getWidth() > 0 ? getWidth() : 360f;
                    if (mDownX < w * 0.5f) prev(); else next();
                } else if (dx < -th) {
                    next();
                } else if (dx > th) {
                    prev();
                } else {
                    rebound();
                }
                mDragging = false;
                return true;
            }
            if (action == MotionEvent.ACTION_CANCEL) {
                rebound();
                return true;
            }
            return true;
        }

        private void applyDragPose(float dx) {
            float w = getWidth() > 0 ? getWidth() : 360f;
            int front = OobeKit.cardIndex;
            View fv = mCards[front];
            fv.setPivotX(w * 0.5f);
            fv.setTranslationX(dx);
            fv.setRotation((dx / w) * 5.5f);
            float s = 1f + 0.012f * Math.min(1f, Math.abs(dx) / (float) dp(getContext(), 60));
            fv.setScaleX(s); fv.setScaleY(s);

            float p = Math.min(1f, Math.abs(dx) / (w * 0.45f));
            for (int i = 0; i < 4; i++) {
                if (i == front) continue;
                int slot = slotOf(i);
                if (slot > 2) continue;
                View bv = mCards[i];
                bv.setPivotX(w * 0.5f);
                if (slot == 1) {
                    float tx1 = dp(getContext(), 6) + Math.abs(dx) * 0.06f * (dx >= 0 ? 1f : -1f);
                    float rot1 = 2.6f + (dx / w) * 14f;
                    // blend toward front pose by p
                    bv.setTranslationX(tx1 * (1f - p * 0.6f));
                    bv.setTranslationY(dp(getContext(), 6) * (1f - p * 0.6f));
                    bv.setRotation(rot1 * (1f - p * 0.5f));
                    float sc = 0.955f + (1f - 0.955f) * p * 0.5f;
                    bv.setScaleX(sc); bv.setScaleY(sc);
                } else if (slot == 2) {
                    float tx2 = -dp(getContext(), 7) - Math.abs(dx) * 0.05f * (dx >= 0 ? 1f : -1f);
                    float rot2 = -3.2f + (dx / w) * 10f;
                    bv.setTranslationX(tx2);
                    bv.setTranslationY(dp(getContext(), 11));
                    bv.setRotation(rot2);
                }
            }
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (mDeck != null) mDeck.updateArtActive();
    }
}
'''
# Note DeckLayout.dispatchTouchEvent calling getParent() of DeckLayout returns OobeFeaturesPage because added directly to OobeFeaturesPage - correct. Remove unused mDotViews dot style bug? fine. Fix `dot` background tint hex math `(accent & 0x00FFFFFF | 0x55000000)` -> non-transparent 0x55 alpha fine.

files["OobeFeatureArt.java"] = r'''package aurabuyfix;

import android.animation.ValueAnimator;
import android.animation.AnimatorListenerAdapter;
import android.animation.Animator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import android.view.animation.LinearInterpolator;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/** Vector looping feature illustrations; runs only for front card when visible & foreground. */
public final class OobeFeatureArt extends View {
    private final int mKind;
    private final int mAccent;
    private final Paint mP = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path mPath = new Path();
    private final RectF mRect = new RectF();
    private ValueAnimator mAnim;
    private boolean mActive = false;
    private long mElapsed = 0L;
    private long mLastTick = 0L;
    private long mActiveSince = 0L;
    private Runnable mGateListener;
    private boolean mListenerAdded = false;

    public OobeFeatureArt(Context context, int kind, int accent) {
        super(context);
        mKind = kind;
        mAccent = accent;
    }

    public void setActive(boolean on) {
        mActive = on;
        if (on) {
            mActiveSince = SystemClock.uptimeMillis() - mElapsed;
            mGateListener = new Runnable() {
                @Override public void run() { syncAnim(); }
            };
            try {
                VisibilityGate.addListener(mGateListener);
                mListenerAdded = true;
            } catch (Throwable ignored) {}
        } else {
            if (mListenerAdded && mGateListener != null) {
                try { VisibilityGate.removeListener(mGateListener); } catch (Throwable ignored) {}
            }
            mListenerAdded = false;
            mGateListener = null;
        }
        syncAnim();
    }

    private void syncAnim() {
        boolean run = mActive && isAttachedToWindow() && getWindowVisibility() == VISIBLE && VisibilityGate.allowAmbientMotion();
        if (run) {
            if (mAnim == null) {
                mAnim = ValueAnimator.ofFloat(0f, 1f);
                mAnim.setDuration(1000L);
                mAnim.setRepeatCount(ValueAnimator.INFINITE);
                mAnim.setInterpolator(new LinearInterpolator());
                mAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override public void onAnimationUpdate(ValueAnimator animation) {
                        long now = SystemClock.uptimeMillis();
                        long d = now - mLastTick;
                        if (d >= 0L && d < 200L) mElapsed += d;
                        mLastTick = now;
                        invalidate();
                    }
                });
            }
            if (!mAnim.isRunning()) {
                mLastTick = SystemClock.uptimeMillis();
                mAnim.start();
            }
        } else {
            if (mAnim != null && mAnim.isRunning()) mAnim.cancel();
            // Still draw a clean static pose
            invalidate();
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        syncAnim();
    }

    @Override protected void onDetachedFromWindow() {
        setActive(false);
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        syncAnim();
    }

    private float dp(float v) { return UiScale.dp(getContext(), v); }

    @Override protected void onDraw(Canvas c) {
        super.onDraw(c);
        int w = getWidth(), h = getHeight();
        if (w <= 0 || h <= 0) return;
        float enterAlpha = 1f, enterScale = 1f;
        if (mKind == 2) {
            long dt = mActive ? (SystemClock.uptimeMillis() - mActiveSince) : 9999L;
            float k = Math.min(1f, dt / 450f);
            enterAlpha = k;
            enterScale = 0.88f + 0.12f * k;
            c.save();
            c.scale(enterScale, enterScale, w * 0.5f, h * 0.45f);
            c.saveLayer(0f, 0f, w, h, enterLayerPaint(enterAlpha));
        }
        if (mKind == 0) drawSplitArt(c, w, h);
        else if (mKind == 1) drawMergeArt(c, w, h);
        else if (mKind == 2) drawRadioArt(c, w, h);
        else drawVizArt(c, w, h);
        if (mKind == 2) {
            c.restore();
            c.restore();
        }
    }

    private Paint sLayerP;
    private Paint enterLayerPaint(float alpha) {
        if (sLayerP == null) { sLayerP = new Paint(); }
        sLayerP.setAlpha((int) (alpha * 255));
        return sLayerP;
    }

    // 1. Vocal separation: divider + white knob, left bars 35% accent, right polyline solid accent, 4s loop 50%<->74%
    private void drawSplitArt(Canvas c, int w, int h) {
        float period = 4000f;
        float t = (mElapsed % (long) period) / period;
        float ease = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * t);
        float pos = 0.50f + 0.24f * ease; // 50% <-> 74%
        float leftPad = dp(22), rightPad = dp(22);
        float usableW = w - leftPad - rightPad;
        float cx = leftPad + usableW * pos;
        float cy = h * 0.48f;
        float maxH = dp(96);

        // Left accompaniment bars: 7 bars in [leftPad, cx - 26dp]
        int accent35 = (mAccent & 0x00FFFFFF) | 0x59000000;
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(accent35);
        int bars = 7;
        float areaEnd = Math.max(leftPad + bars * dp(8), cx - dp(28));
        float span = areaEnd - leftPad;
        for (int i = 0; i < bars; i++) {
            float bx = leftPad + span * (i + 0.5f) / bars;
            float wave = 0.55f + 0.45f * (float) Math.abs(Math.sin(mElapsed / 520.0 + i * 1.1));
            float shrink = 1.0f - 0.42f * ease;
            float bh = maxH * (0.35f + 0.65f * wave) * shrink;
            mRect.set(bx - dp(3), cy - bh * 0.5f, bx + dp(3), cy + bh * 0.5f);
            c.drawRoundRect(mRect, dp(3), dp(3), mP);
        }

        // Right vocal polyline (accent solid, 2.5dp round stroke), amplitude grows with ease
        mP.reset();
        mP.setAntiAlias(true);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(2.5f));
        mP.setStrokeCap(Paint.Cap.ROUND);
        mP.setStrokeJoin(Paint.Join.ROUND);
        mP.setColor(mAccent);
        float xs = cx + dp(26), xe = w - rightPad;
        if (xe > xs + dp(20)) {
            mPath.reset();
            int pts = 28;
            float amp = dp(10) + dp(24) * (0.4f + 0.6f * ease);
            for (int i = 0; i <= pts; i++) {
                float u = i / (float) pts;
                float x = xs + (xe - xs) * u;
                float env = (float) Math.sin(Math.PI * u);
                float y = cy + (float) Math.sin(u * Math.PI * 6.0 + mElapsed / 340.0) * amp * env;
                if (i == 0) mPath.moveTo(x, y); else mPath.lineTo(x, y);
            }
            c.drawPath(mPath, mP);
        }

        // Center vertical divider line 2dp
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(2f));
        mP.setColor(mFlowGray());
        c.drawLine(cx, cy - maxH * 0.58f, cx, cy + maxH * 0.58f, mP);

        // White knob r=16dp with soft layered shadow
        float r = dp(16);
        mP.setStyle(Paint.Style.FILL);
        for (int k = 4; k >= 1; k--) {
            mP.setColor(0x10000000);
            c.drawCircle(cx, cy + dp(k * 1.1f), r + dp(k * 1.6f), mP);
        }
        mP.setColor(Color.WHITE);
        c.drawCircle(cx, cy, r, mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1f));
        mP.setColor(0x22000000);
        c.drawCircle(cx, cy, r, mP);
    }

    private int mFlowGray() {
        boolean dark = (getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        return dark ? 0xFF48484A : 0xFFD1D1D6;
    }

    private void drawMergeArt(Canvas c, int w, int h) {
        float period = 2800f;
        float t = (mElapsed % (long) period) / period;
        float conv;
        if (t < 0.32f) conv = smooth(t / 0.32f);
        else if (t < 0.64f) conv = 1f;
        else conv = 1f - smooth((t - 0.64f) / 0.36f);

        float cx = w * 0.5f, cy = h * 0.46f;
        float[] dx = {-dp(96), dp(96), -dp(92)};
        float[] dy = {-dp(48), -dp(44), dp(56)};
        int[] dotCol = {0xFF31C27C, 0xFFE60026, 0xFF2CA2F9};
        boolean dark = (getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES;

        for (int i = 0; i < 3; i++) {
            c.save();
            float tx = cx + dx[i] * (1f - conv);
            float ty = cy + dy[i] * (1f - conv);
            float sc = 1f - 0.32f * conv;
            c.translate(tx, ty);
            c.scale(sc, sc);
            mP.setAlpha(255);
            drawMiniCard(c, -dp(40), -dp(48), dp(80), dp(96), dotCol[i], dark);
            c.restore();
        }

        // Aggregate center card alpha by conv
        if (conv > 0.02f) {
            c.save();
            mP.setAlpha((int) (255 * Math.min(1f, conv * 1.2f)));
            float cw = dp(150), ch = dp(132);
            drawAggregateCard(c, cx - cw * 0.5f, cy - ch * 0.5f, cw, ch, dark);
            c.restore();
            mP.setAlpha(255);
        }
    }

    private void drawMiniCard(Canvas c, float l, float t, float w, float h, int dot, boolean dark) {
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dark ? 0xFF2C2C2E : Color.WHITE);
        mRect.set(l, t, l + w, t + h);
        c.drawRoundRect(mRect, dp(12), dp(12), mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1f));
        mP.setColor(mFlowGray());
        c.drawRoundRect(mRect, dp(12), dp(12), mP);
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dot);
        c.drawCircle(l + dp(16), t + dp(18), dp(6), mP);
        mP.setColor(dark ? 0xFF3A3A3C : 0xFFE5E5EA);
        c.drawRoundRect(l + dp(12), t + dp(36), l + w - dp(12), t + dp(43), dp(3), dp(3), mP);
        c.drawRoundRect(l + dp(12), t + dp(50), l + w - dp(24), t + dp(56), dp(3), dp(3), mP);
    }

    private void drawAggregateCard(Canvas c, float l, float t, float w, float h, boolean dark) {
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(dark ? 0xFF2C2C2E : Color.WHITE);
        mRect.set(l, t, l + w, t + h);
        c.drawRoundRect(mRect, dp(16), dp(16), mP);
        mP.setStyle(Paint.Style.STROKE);
        mP.setStrokeWidth(dp(1.2f));
        mP.setColor(0x330071E3);
        c.drawRoundRect(mRect, dp(16), dp(16), mP);
        mP.setStyle(Paint.Style.FILL);
        for (int i = 0; i < 3; i++) {
            float ry = t + dp(14 + i * 28);
            mP.setColor((mAccent & 0x00FFFFFF) | 0x33000000);
            mRect.set(l + dp(14), ry, l + dp(34), ry + dp(20));
            c.drawRoundRect(mRect, dp(5), dp(5), mP);
            mP.setColor(dark ? 0xFF48484A : 0xFFD1D1D6);
            mRect.set(l + dp(42), ry + dp(3), l + dp(112 - i * 10), ry + dp(8));
            c.drawRoundRect(mRect, dp(2.5f), dp(2.5f), mP);
            mP.setColor(dark ? 0xFF38383A : 0xFFE5E5EA);
            mRect.set(l + dp(42), ry + dp(12), l + dp(90), ry + dp(16));
            c.drawRoundRect(mRect, dp(2), dp(2), mP);
        }
        int[] dots = {0xFF31C27C, 0xFFE60026, 0xFF2CA2F9};
        for (int i = 0; i < 3; i++) {
            mP.setColor(dots[i]);
            c.drawCircle(l + dp(18 + i * 16), t + h - dp(14), dp(5), mP);
        }
    }

    // 3. Private radio: vinyl 12s/rev, orange soft glows 3.6s breath, bottom 3 bars, 0.88 entrance scale+fade
    private void drawRadioArt(Canvas c, int w, int h) {
        float cy = h * 0.44f;
        float vx = w * 0.40f;
        long breathMs = mElapsed % 3600L;
        float b1 = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * breathMs / 3600.0);
        float b2 = 0.5f - 0.5f * (float) Math.cos(2.0 * Math.PI * breathMs / 3600.0 + 1.6f);

        // Two soft orange glows on right
        float gx1 = w * 0.72f, gy1 = cy - dp(18);
        float gx2 = w * 0.85f, gy2 = cy + dp(26);
        drawSoftGlow(c, gx1, gy1, dp(44) * (0.86f + 0.22f * b1), 0.20f);
        drawSoftGlow(c, gx2, gy2, dp(32) * (0.86f + 0.22f * b2), 0.18f);

        // Vinyl disc
        c.save();
        c.translate(vx, cy);
        c.rotate(((mElapsed % 12000L) / 12000f) * 360f);
        float r = dp(54);
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(0xFF1C1C1E);
        c.drawCircle(0f, 0f, r, mP);
        mP.setStyle(Paint.Style.STROKE);
        for (int i = 1; i <= 4; i++) {
            mP.setStrokeWidth(dp(0.8f));
            mP.setColor(i % 2 == 0 ? 0xFF343437 : 0xFF28282B);
            c.drawCircle(0f, 0f, r - dp(i * 7), mP);
        }
        // Subtle sheen arc for visible spin
        mP.setColor(0x22FFFFFF);
        mP.setStrokeWidth(dp(3f));
        mRect.set(-r * 0.72f, -r * 0.72f, r * 0.72f, r * 0.72f);
        c.drawArc(mRect, 15f, 42f, false, mP);
        // Center orange label
        mP.setStyle(Paint.Style.FILL);
        mP.setColor(mAccent);
        c.drawCircle(0f, 0f, dp(19), mP);
        mP.setColor(Color.WHITE);
        c.drawCircle(0f, 0f, dp(4.2f), mP);
        c.restore();

        // Bottom 3 rhythm bars
        float bw = dp(26);
        float totalW = bw * 3 + dp(10) * 2;
        float sx = vx - totalW * 0.5f;
        float baseY = h - dp(16);
        for (int i = 0; i < 3; i++) {
            float bh = dp(10) + dp(16) * (0.5f + 0.5f * (float) Math.sin(mElapsed / 280.0 + i * 1.4));
            mP.setStyle(Paint.Style.FILL);
            mP.setColor((mAccent & 0x00FFFFFF) | (i == 1 ? 0xFF000000 : 0xAA000000));
            mRect.set(sx + i * (bw + dp(10)), baseY - bh, sx + i * (bw + dp(10)) + bw, baseY);
            c.drawRoundRect(mRect, dp(6), dp(6), mP);
        }
    }

    private void drawSoftGlow(Canvas c, float cx, float cy, float r, float alphaScale) {
        mP.setStyle(Paint.Style.FILL);
        for (int i = 5; i >= 1; i--) {
            float frac = i / 5f;
            int alpha = (int) (alphaScale * 255 * (1.05f - frac * 0.82f));
            mP.setColor((mAccent & 0x00FFFFFF) | ((alpha & 0xFF) << 24));
            c.drawCircle(cx, cy, r * frac, mP);
        }
    }

    // 4. Six mini visualizers morphing every 1.6s, purple #AF52DE -> #BF5AF2 horizontal gradient
    private void drawVizArt(Canvas c, int w, int h) {
        float pos = mElapsed / 1600f;
        int cur = ((int) Math.floor(pos)) % 6;
        int next = (cur + 1) % 6;
        float frac = pos - (float) Math.floor(pos);
        float blend = frac < 0.72f ? 0f : smooth((frac - 0.72f) / 0.28f);
        float cy = h * 0.48f;
        LinearGradient grad = new LinearGradient(0f, 0f, w, 0f, mAccent, 0xFFBF5AF2, Shader.TileMode.CLAMP);
        if (blend > 0.001f) drawMiniViz(c, next, w, cy, grad, blend);
        drawMiniViz(c, cur, w, cy, grad, 1f - blend);
    }

    private void drawMiniViz(Canvas c, int style, int w, float cy, LinearGradient grad, float alphaScale) {
        int a = (int) (255 * alphaScale);
        if (a <= 2) return;
        mP.setAlpha(a);
        mP.setShader(grad);
        mP.setStyle(Paint.Style.FILL);
        mP.setStrokeCap(Paint.Cap.ROUND);
        mP.setStrokeJoin(Paint.Join.ROUND);
        float cx = w * 0.5f;
        if (style == 0) {
            float bw = dp(14), gap = dp(10);
            float total = bw * 6 + gap * 5;
            float sx = cx - total * 0.5f;
            for (int i = 0; i < 6; i++) {
                float bh = dp(26) + dp(50) * (0.5f + 0.5f * (float) Math.sin(mElapsed / 220.0 + i * 0.9));
                mRect.set(sx + i * (bw + gap), cy - bh * 0.5f, sx + i * (bw + gap) + bw, cy + bh * 0.5f);
                c.drawRoundRect(mRect, dp(7), dp(7), mP);
            }
        } else if (style == 1) {
            float sz = dp(13), gap = dp(7);
            float total = sz * 4 + gap * 3;
            float sx = cx - total * 0.5f, sy = cy - total * 0.5f;
            int tick = (int) (mElapsed / 180L);
            for (int r = 0; r < 4; r++) {
                for (int k = 0; k < 4; k++) {
                    int v = (r * 7 + k * 13 + tick * 3) % 7;
                    mP.setAlpha((int) (a * (v < 3 ? 0.22f : 1f)));
                    mRect.set(sx + k * (sz + gap), sy + r * (sz + gap), sx + k * (sz + gap) + sz, sy + r * (sz + gap) + sz);
                    c.drawRoundRect(mRect, dp(3), dp(3), mP);
                }
            }
        } else if (style == 2) {
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(4f));
            float pulse = (mElapsed % 1600L) / 1600f;
            c.drawCircle(cx, cy, dp(30) + dp(18) * pulse, mP);
            mP.setAlpha((int) (a * (1f - pulse)));
            c.drawCircle(cx, cy, dp(20) + dp(28) * pulse, mP);
            mP.setStrokeWidth(dp(3f));
            c.drawCircle(cx, cy, dp(18) + dp(3) * (float) Math.sin(mElapsed / 300.0), mP);
        } else if (style == 3) {
            c.save();
            c.translate(cx, cy);
            c.rotate(((mElapsed % 1600L) / 1600f) * 360f);
            c.drawCircle(0f, 0f, dp(48), mP);
            mP.setShader(null);
            mP.setColor(0x33FFFFFF);
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(1.2f));
            c.drawCircle(0f, 0f, dp(38), mP);
            mP.setStyle(Paint.Style.FILL);
            mP.setColor(Color.WHITE);
            c.drawCircle(0f, 0f, dp(15), mP);
            mP.setColor(mAccent);
            c.drawCircle(0f, 0f, dp(4), mP);
            c.restore();
            mP.setShader(grad);
        } else if (style == 4) {
            for (int i = 0; i < 12; i++) {
                float u = (i - 5.5f) / 5.5f;
                float x = cx + u * dp(125);
                float y = cy + (float) Math.sin(u * 3.2 - mElapsed / 280.0) * dp(32);
                c.drawCircle(x, y, dp(4.2f + (i % 3)), mP);
            }
        } else {
            mP.setStyle(Paint.Style.STROKE);
            mP.setStrokeWidth(dp(3.5f));
            mPath.reset();
            float xs = cx - dp(120), xe = cx + dp(120);
            for (int i = 0; i <= 40; i++) {
                float u = i / 40f;
                float x = xs + (xe - xs) * u;
                float env = (float) Math.sin(Math.PI * u);
                float y = cy + (float) Math.sin(u * Math.PI * 4.0 - mElapsed / 240.0) * dp(40) * env;
                if (i == 0) mPath.moveTo(x, y); else mPath.lineTo(x, y);
            }
            c.drawPath(mPath, mP);
        }
        mP.setShader(null);
        mP.setAlpha(255);
    }

    private static float smooth(float x) {
        if (x < 0f) x = 0f;
        if (x > 1f) x = 1f;
        return x * x * (3f - 2f * x);
    }
}
'''

files["OobeConfetti.java"] = r'''package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import java.util.Random;

/** One-shot 1.2s confetti (~75 pieces) above the title; never overlaps the bottom button. */
public final class OobeConfetti extends View {
    private static final int[] COLORS = {0xFF0071E3, 0xFF34C759, 0xFFFF9F0A, 0xFFAF52DE, 0xFFFFD60A, 0xFF0A84FF};
    private static final int COUNT = 75;

    private static class Piece {
        float x0, y0, vx, vy, g, phase, freq, amp, rot0, vrot;
        int color;
    }

    private final Piece[] mPieces = new Piece[COUNT];
    private final Paint mP = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF mR = new RectF();
    private ValueAnimator mAnim;
    private long mStartMs = 0L;
    private float mBottomSafe = 0f;
    private final Random mRand = new Random(20261230L);

    public OobeConfetti(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
    }

    public void start() {
        cancelInternal();
        float w = getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels;
        float h = getHeight() > 0 ? getHeight() : getResources().getDisplayMetrics().heightPixels;
        float dp = getResources().getDisplayMetrics().density;
        mBottomSafe = h - 170f * dp;
        mStartMs = System.currentTimeMillis();
        mPiecesInit(w, h, dp);
        mAnim = ValueAnimator.ofFloat(0f, 1f);
        mAnim.setDuration(1200L);
        mAnim.setInterpolator(new LinearInterpolator());
        mAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override public void onAnimationUpdate(ValueAnimator animation) { invalidate(); }
        });
        mAnim.addListener(new android.animation.AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(android.animation.Animator animation) {
                post(new Runnable() {
                    @Override public void run() { removeFromParent(); }
                });
            }
        });
        mAnim.start();
    }

    private void mPiecesInit(float w, float h, float dp) {
        for (int i = 0; i < COUNT; i++) {
            Piece p = new Piece();
            p.x0 = w * (0.16f + mRand.nextFloat() * 0.68f);
            p.y0 = dp * (18f + mRand.nextFloat() * 38f);
            p.vx = (mRand.nextFloat() - 0.5f) * dp * 520f;
            p.vy = -(dp * (120f + mRand.nextFloat() * 210f));
            p.g = dp * 980f;
            p.phase = mRand.nextFloat() * 6.28f;
            p.freq = 9f + mRand.nextFloat() * 9f;
            p.amp = dp * (10f + mRand.nextFloat() * 14f);
            p.rot0 = mRand.nextFloat() * 360f;
            p.vrot = (mRand.nextFloat() - 0.5f) * 720f;
            p.color = COLORS[i % COLORS.length];
            mPieces[i] = p;
        }
    }

    private void removeFromParent() {
        try {
            if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
        } catch (Throwable ignored) {}
    }

    private void cancelInternal() {
        if (mAnim != null) {
            mAnim.cancel();
            mAnim = null;
        }
    }

    @Override protected void onDetachedFromWindow() {
        cancelInternal();
        super.onDetachedFromWindow();
    }

    @Override protected void onDraw(Canvas c) {
        super.onDraw(c);
        if (mStartMs == 0L) return;
        float t = (System.currentTimeMillis() - mStartMs) / 1000f; // seconds
        if (t < 0f || t > 1.25f) return;
        float u = Math.min(1f, t / 1.2f);
        float dp = getResources().getDisplayMetrics().density;
        float alpha = u > 0.62f ? 1f - (u - 0.62f) / 0.38f : 1f;
        for (Piece p : mPieces) {
            if (p == null) continue;
            float x = p.x0 + p.vx * t + (float) Math.sin(t * p.freq + p.phase) * p.amp;
            float y = p.y0 + p.vy * t + 0.5f * p.g * t * t;
            if (y > mBottomSafe || y < -20f) continue;
            c.save();
            c.translate(x, y);
            c.rotate(p.rot0 + p.vrot * t);
            mP.setColor(p.color);
            mP.setAlpha((int) (alpha * 255));
            float hw = 4f * dp, hh = 7f * dp;
            mR.set(-hw, -hh, hw, hh);
            c.drawRoundRect(mR, 2f * dp, 2f * dp, mP);
            c.restore();
        }
    }
}
'''

# Patch mConfetti mPieces null-safety: mPiecesInit populates all 75 before animation starts -> fine.
# Patch OobeFlowView: remove unused PathInterpolator import? PathInterpolator IS in android.graphics.PathInterpolator (API 21+). Check imports correct.
# Fix OobeFlowView ButtonViewHolder inner class constructor visibility and Context static dp clash:
files["OobeFlowView.java"] = files["OobeFlowView.java"].replace(
    "    private static final int STEP_LEGAL = OobeKit.STEP_LEGAL;\n", "")
files["OobeFlowView.java"] = files["OobeFlowView.java"].replace(
    "return mBuiltStep == STEP_LEGAL || mBuiltStep == 0 || mBuiltStep == 3 || mBuiltStep == 4 ? cleanBg() : pageBg();",
    "return (mBuiltStep == OobeKit.STEP_LEGAL || mBuiltStep == 0 || mBuiltStep == 3 || mBuiltStep == 4) ? cleanBg() : pageBg();")

for name, content in files.items():
    with (D / name).open("w", encoding="utf-8", newline="\n") as f:
        f.write(content)
print("OOBE files written:", len(files))
