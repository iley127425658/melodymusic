package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Looper;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URLEncoder;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/**
 * B4: same-song multi-version precise listening (studio / live / cover / instrumental / remix / remaster).
 * Entry row is rendered natively inside the player "..." sheet via yl2 row bridge (same style as Ambient row).
 */
public final class VariantHub {
    private static Method sRowMethod;

    // Strict light native palette (no purple radios, no dark cards)
    private static final int C_BG = 0xFFFFFFFF;
    private static final int C_SOFT = 0xFFF7F6FA;
    private static final int C_TEXT = 0xFF262238;
    private static final int C_SUB = 0xFF7D7892;
    private static final int C_PILL = 0xFFF0EEF6;
    private static final int C_LINE = 0xFFE6E2F0;

    private static final int KIND_STUDIO = 0;
    private static final int KIND_LIVE = 1;
    private static final int KIND_COVER = 2;
    private static final int KIND_INST = 3;
    private static final int KIND_DJ = 4;
    private static final int KIND_REMASTER = 5;

    private static final String[] KIND_NAMES = {
        "录音室版", "Live 现场", "翻唱", "伴奏 / 纯音乐", "DJ / Remix", "重制 / 特别版"
    };

    private static final Pattern P_LIVE = Pattern.compile(
            "(\\blive\\b|现场|演唱会|巡演|music\\s*festival|音乐节|live\\s*ver|live\\s*version|演唱会版|现场版|live\\s*at)",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern P_INST = Pattern.compile(
            "(伴奏|纯音乐|无人声|instrumental|off\\s*vocal|karaoke|backing\\s*track|inst\\.?)",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern P_DJ = Pattern.compile(
            "(\\bdj\\b|remix|edm|dj版|dj弹鼓版|舞曲版)", Pattern.CASE_INSENSITIVE);
    private static final Pattern P_COVER = Pattern.compile(
            "(翻唱|翻自|cover|cover\\s*ver|女声版|男声版|烟嗓版|磁性版)", Pattern.CASE_INSENSITIVE);
    private static final Pattern P_REMASTER = Pattern.compile(
            "(重制|复刻|remaster|remastered|acoustic|不插电|弦乐版|钢琴版|清唱|弹唱)", Pattern.CASE_INSENSITIVE);
    private static final Pattern P_BRACKET = Pattern.compile(
            "[（(\\[【][^）)\\]】]{1,40}[）)\\]】]");

    private VariantHub() {}

    private static final class VerCand {
        String source;       // qqmusic / netease / kugou
        String id;           // songmid / ncm id / kugou hash
        String albumAudioId; // kugou album_audio_id
        String title, artist, album;
        long durMs;
        int kind;
        double score;

        String sourceLabel() {
            if ("qqmusic".equals(source)) return "QQ音乐";
            if ("netease".equals(source)) return "网易云";
            return "酷狗";
        }
    }

    // ---------------- Native player sheet row bridge (identical style to AmbientSheet row) ----------------

    public static void renderVariantRow(Object nd5, boolean z1, Object q90a, Object q90b, long j,
                                        Object icon, String title, String sub, boolean z2,
                                        Object qe6, Object lc2, Object comp, int flags, int mask) {
        if (comp == null) return;
        try {
            ensureRowMethod();
            if (sRowMethod == null) return;
            final Object fNd5 = nd5;
            final boolean fZ1 = z1, fZ2 = z2;
            final Object fQa = q90a, fQb = q90b, fQe6 = qe6;
            final long fJ = j;
            final Object fIcon = icon, fComp = comp;
            final int fFlags = flags, fMask = mask;

            CRef.group(comp, 0x6b41a01, new CRef.Body() {
                public void run() throws Throwable {
                    Object cb = CRef.f0(new CRef.Cb0() {
                        public Object run() throws Throwable {
                            try { showDialog(); } catch (Throwable ignored) {}
                            return CRef.unit();
                        }
                    });
                    invokeRow(fNd5, fZ1, fQa, fQb, fJ, fIcon, "找这首歌的其他版本",
                            "Live 现场 · 录音室 · 翻唱 · 伴奏版本对比", fZ2, fQe6, cb, fComp, fFlags, fMask);
                }
            });
        } catch (Throwable t) {
            try {
                Class.forName("aurabuyfix.StartupGuard").getMethod("logHookError", Throwable.class).invoke(null, t);
            } catch (Throwable ignored) {}
        }
    }

    private static synchronized void ensureRowMethod() {
        if (sRowMethod != null) return;
        try {
            Class<?> cls = Class.forName("yl2");
            Method[] ms = cls.getDeclaredMethods();
            for (Method m : ms) {
                if ("h".equals(m.getName()) && m.getParameterTypes().length == 14
                        && "nd5".equals(m.getParameterTypes()[0].getName())) {
                    sRowMethod = m;
                    sRowMethod.setAccessible(true);
                    break;
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void invokeRow(Object nd5, boolean z1, Object q90a, Object q90b, long j, Object icon,
                                  String title, String sub, boolean z2, Object qe6, Object cb,
                                  Object comp, int flags, int mask) throws Throwable {
        if (sRowMethod == null || cb == null) return;
        int safeMask = mask & ~0x4;
        sRowMethod.invoke(null, nd5, Boolean.valueOf(z1), q90a, q90b, Long.valueOf(j), icon, title, sub,
                Boolean.valueOf(z2), qe6, cb, comp, Integer.valueOf(flags), Integer.valueOf(safeMask));
    }

    // ---------------- Dialog ----------------

    public static void showDialog() {
        final Runnable task = new Runnable() {
            @Override public void run() { showDialogInner(); }
        };
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) task.run();
            else HubEnv.runOnUi(task);
        } catch (Throwable t) {
            task.run();
        }
    }

    private static void showDialogInner() {
        try {
            if (Looper.myLooper() != Looper.getMainLooper()) {
                new android.os.Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override public void run() { showDialogInner(); }
                });
                return;
            }
            Context ctx = null;
            try {
                android.app.Activity act = findUsableActivity();
                if (act != null) ctx = act;
            } catch (Throwable ignored) {}
            if (ctx == null) {
                try { if (HubEnv.dialogContext() != null) ctx = HubEnv.dialogContext(); } catch (Throwable ignored) {}
            }
            if (ctx == null) {
                Log.w("VariantHub", "showDialogInner: ctx is null");
                HubEnv.toast("请先打开播放界面再查看其他版本");
                return;
            }

            final String[] info = currentSongInfo();
            if (info == null || info.length < 4) {
                Log.e("VariantHub", "currentSongInfo invalid");
                HubEnv.toast("未获取到当前歌曲信息");
                return;
            }
            final String curTitle = info[0], curArtist = info[1], curAlbum = info[2];
            long dTmp = 0L;
            try { dTmp = Long.parseLong(info[3]); } catch (Throwable ignored) {}
            final long curDur = dTmp;
            final String origKind = KIND_NAMES[classify(curTitle, curAlbum, false)];

            final LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            TextView subCur = makeText(ctx, curTitle + (curArtist.length() > 0 ? " · " + curArtist : "")
                    + "\n当前判定为：" + origKind, 12.5f, C_SUB, false);
            subCur.setPadding(dp(ctx, 12f), dp(ctx, 10f), dp(ctx, 12f), dp(ctx, 10f));
            GradientDrawable subBg = new GradientDrawable();
            subBg.setColor(C_SOFT);
            subBg.setCornerRadius(dp(ctx, 14f));
            subCur.setBackground(subBg);
            root.addView(subCur, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final TextView status = makeText(ctx, "正在从 QQ音乐、网易云、酷狗 搜索同名版本…", 13f, C_SUB, false);
            LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            stLp.topMargin = dp(ctx, 12f);
            stLp.bottomMargin = dp(ctx, 4f);
            root.addView(status, stLp);

            final LinearLayout listBox = new LinearLayout(ctx);
            listBox.setOrientation(LinearLayout.VERTICAL);
            root.addView(listBox, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            Dialog dlg = null;
            try {
                dlg = MotionDialogShell.show5(ctx, "找这首歌的其他版本", root, true, null);
            } catch (Throwable tShow) {
                Log.w("VariantHub", "MotionDialogShell.show5 err", tShow);
                dlg = null;
            }
            if (dlg == null) {
                try {
                    dlg = MotionDialogShell.show4(ctx, "找这首歌的其他版本", root, true);
                } catch (Throwable tShow4) {
                    Log.w("VariantHub", "MotionDialogShell.show4 err", tShow4);
                    dlg = null;
                }
            }
            if (dlg == null) {
                dlg = buildPlainDialog(ctx, root);
            }
            if (dlg == null) {
                Log.e("VariantHub", "all dialog creation paths failed");
                HubEnv.toast("打开版本列表失败");
                return;
            }

            final Dialog fDlg = dlg;
            final LinearLayout fBox = listBox;
            final TextView fStatus = status;
            final Context fCtx = ctx;

            java.util.concurrent.ExecutorService pool = null;
            try { pool = HubEnv.io(); } catch (Throwable ignored) {}
            if (pool == null) pool = java.util.concurrent.Executors.newCachedThreadPool();
            final java.util.concurrent.ExecutorService fPool = pool;
            fPool.execute(new Runnable() {
                @Override public void run() {
                    List<VerCand> found = searchAll(curTitle, curArtist, curDur);
                    final List<VerCand> ranked = rankAndFilter(found, curTitle, curArtist, curDur);
                    Runnable uiTask = new Runnable() {
                        @Override public void run() {
                            try {
                                if (!fDlg.isShowing()) return;
                                fBox.removeAllViews();
                                if (ranked.isEmpty()) {
                                    fStatus.setText("暂未找到该歌曲的其他可用版本，可尝试切换主音源后再搜。");
                                    return;
                                }
                                fStatus.setText("共找到 " + ranked.size() + " 个版本 · 已按类型精准分组，点击即可播放");
                                renderGroupedList(fCtx, fBox, fDlg, ranked, curArtist);
                            } catch (Throwable tUi) {
                                Log.w("VariantHub", "render variants err", tUi);
                            }
                        }
                    };
                    try { HubEnv.runOnUi(uiTask); }
                    catch (Throwable tUiPost) {
                        try { new android.os.Handler(Looper.getMainLooper()).post(uiTask); }
                        catch (Throwable ignored) {}
                    }
                }
            });
        } catch (Throwable t) {
            Log.e("VariantHub", "showDialogInner failed", t);
            try { HubEnv.toast("打开版本列表失败"); } catch (Throwable ignored) {}
        }
    }

    private static android.app.Activity findUsableActivity() {
        android.app.Activity a = null;
        try { a = HubEnv.topActivity(); } catch (Throwable ignored) {}
        if (isValidTokenActivity(a)) return a;
        try {
            Object dc = HubEnv.dialogContext();
            if (dc instanceof android.app.Activity && isValidTokenActivity(dc)) return (android.app.Activity) dc;
        } catch (Throwable ignored) {}
        // Fallback: scan ActivityThread.mActivities for a foreground activity with a live window token
        try {
            Class<?> atCls = Class.forName("android.app.ActivityThread");
            Object at = atCls.getMethod("currentActivityThread").invoke(null);
            java.lang.reflect.Field f = atCls.getDeclaredField("mActivities");
            f.setAccessible(true);
            java.util.Map<?, ?> map = (java.util.Map<?, ?>) f.get(at);
            if (map != null) {
                android.app.Activity best = null;
                for (Object rec : map.values()) {
                    try {
                        java.lang.reflect.Field fa = rec.getClass().getDeclaredField("activity");
                        fa.setAccessible(true);
                        android.app.Activity act = (android.app.Activity) fa.get(rec);
                        if (!isValidTokenActivity(act)) continue;
                        boolean paused = false;
                        try {
                            java.lang.reflect.Field fp = rec.getClass().getDeclaredField("paused");
                            fp.setAccessible(true);
                            paused = fp.getBoolean(rec);
                        } catch (Throwable ignored) {}
                        if (!paused) return act;
                        if (best == null) best = act;
                    } catch (Throwable ignored) {}
                }
                if (best != null) return best;
            }
        } catch (Throwable t) {
            Log.w("VariantHub", "findUsableActivity scan err: " + t);
        }
        return a;
    }

    private static boolean isValidTokenActivity(Object o) {
        try {
            if (!(o instanceof android.app.Activity)) return false;
            android.app.Activity a = (android.app.Activity) o;
            if (a.isFinishing() || a.isDestroyed()) return false;
            if (a.getWindow() == null) return false;
            android.view.View dv = a.getWindow().getDecorView();
            return dv != null && dv.isAttachedToWindow() && dv.getWindowToken() != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static Dialog buildPlainDialog(Context ctx, LinearLayout content) {
        try {
            final Dialog dlg = new Dialog(ctx);
            dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dlg.setCancelable(true);
            dlg.setCanceledOnTouchOutside(true);
            LinearLayout wrap = new LinearLayout(ctx);
            wrap.setOrientation(LinearLayout.VERTICAL);
            int p = dp(ctx, 20f);
            wrap.setPadding(p, p, p, dp(ctx, 16f));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(C_BG);
            bg.setCornerRadius(dp(ctx, 24f));
            wrap.setBackground(bg);

            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            TextView tvTitle = makeText(ctx, "找这首歌的其他版本", 17.5f, C_TEXT, true);
            head.addView(tvTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView tvClose = makeText(ctx, "✕", 16f, C_SUB, false);
            tvClose.setGravity(Gravity.CENTER);
            GradientDrawable closeBg = new GradientDrawable();
            closeBg.setColor(C_PILL);
            closeBg.setCornerRadius(dp(ctx, 16f));
            tvClose.setBackground(closeBg);
            LinearLayout.LayoutParams lpC = new LinearLayout.LayoutParams(dp(ctx, 32f), dp(ctx, 32f));
            lpC.leftMargin = dp(ctx, 8f);
            head.addView(tvClose, lpC);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.bottomMargin = dp(ctx, 10f);
            wrap.addView(head, hlp);
            tvClose.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { try { dlg.dismiss(); } catch (Throwable ignored) {} }
            });

            wrap.addView(content, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            dlg.setContentView(wrap);
            Window w = dlg.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
            }
            dlg.show();
            if (w != null) {
                int sw = ctx.getResources().getDisplayMetrics().widthPixels;
                int targetW = Math.min((int) (sw * 0.90f), dp(ctx, 356f));
                w.setLayout(targetW, WindowManager.LayoutParams.WRAP_CONTENT);
                try { w.setDimAmount(0.32f); w.addFlags(2); } catch (Throwable ignored) {}
            }
            return dlg;
        } catch (Throwable t) {
            Log.e("VariantHub", "buildPlainDialog failed", t);
            return null;
        }
    }

    private static void renderGroupedList(final Context ctx, LinearLayout box, final Dialog dlg,
                                          List<VerCand> all, String curArtist) {
        int[] order = {KIND_LIVE, KIND_STUDIO, KIND_COVER, KIND_INST, KIND_DJ, KIND_REMASTER};
        // If current is studio/ordinary, put studio first for consistency with user's mental model.
        String curTitle = "";
        try { curTitle = currentSongInfo()[0]; } catch (Throwable ignored) {}
        if (classify(curTitle, "", false) != KIND_LIVE) order = new int[]{KIND_STUDIO, KIND_LIVE, KIND_COVER, KIND_INST, KIND_DJ, KIND_REMASTER};

        Set<String> seenKey = new HashSet<String>();
        for (int k : order) {
            List<VerCand> group = new ArrayList<VerCand>();
            for (VerCand c : all) if (c.kind == k) group.add(c);
            if (group.isEmpty()) continue;
            int limit = k == KIND_STUDIO || k == KIND_LIVE ? 8 : 5;
            if (group.size() > limit) group = new ArrayList<VerCand>(group.subList(0, limit));

            TextView hdr = makeText(ctx, KIND_NAMES[k] + "（" + group.size() + "）", 12f, C_SUB, true);
            hdr.setPadding(0, dp(ctx, 12f), 0, dp(ctx, 6f));
            box.addView(hdr);

            for (final VerCand c : group) {
                String dedup = c.source + ":" + c.id;
                if (seenKey.contains(dedup)) continue;
                seenKey.add(dedup);
                LinearLayout card = new LinearLayout(ctx);
                card.setOrientation(LinearLayout.VERTICAL);
                card.setPadding(dp(ctx, 14f), dp(ctx, 10f), dp(ctx, 14f), dp(ctx, 10f));
                GradientDrawable cardBg = new GradientDrawable();
                cardBg.setColor(C_SOFT);
                cardBg.setCornerRadius(dp(ctx, 14f));
                cardBg.setStroke(dp(ctx, 1f), C_LINE);
                card.setBackground(cardBg);
                LinearLayout.LayoutParams lpCard = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                lpCard.bottomMargin = dp(ctx, 8f);
                card.setLayoutParams(lpCard);

                LinearLayout line1 = new LinearLayout(ctx);
                line1.setOrientation(LinearLayout.HORIZONTAL);
                line1.setGravity(Gravity.CENTER_VERTICAL);
                TextView t = makeText(ctx, cleanDisplayTitle(c.title), 14f, C_TEXT, true);
                LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                line1.addView(t, lp1);

                TextView pill = makeText(ctx, c.sourceLabel(), 11f, C_SUB, false);
                pill.setPadding(dp(ctx, 8f), dp(ctx, 3f), dp(ctx, 8f), dp(ctx, 3f));
                GradientDrawable pillBg = new GradientDrawable();
                pillBg.setColor(C_PILL);
                pillBg.setCornerRadius(dp(ctx, 10f));
                pill.setBackground(pillBg);
                line1.addView(pill, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                card.addView(line1);

                StringBuilder l2 = new StringBuilder();
                if (c.artist != null && c.artist.length() > 0) l2.append(c.artist).append("  ·  ");
                l2.append(KIND_NAMES[c.kind]);
                if (c.durMs > 0) l2.append("  ·  ").append(formatDur(c.durMs));
                TextView sub = makeText(ctx, l2.toString(), 12f, C_SUB, false);
                sub.setPadding(0, dp(ctx, 4f), 0, 0);
                card.addView(sub);

                card.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        playCandidate(c, dlg);
                    }
                });
                box.addView(card);
            }
        }
    }

    private static String cleanDisplayTitle(String s) {
        if (s == null) return "";
        return s.replace("<em>", "").replace("</em>", "").replace("&nbsp;", " ").replace("&amp;", "&")
                .replace("&quot;", "\"").replace("&apos;", "'").trim();
    }

    private static String formatDur(long ms) {
        long sec = Math.max(0L, ms / 1000L);
        long m = sec / 60L, s = sec % 60L;
        return m + ":" + (s < 10 ? "0" : "") + s;
    }

    // ---------------- Playback via host PlaybackService + aura:// t94 ----------------

    private static void playCandidate(final VerCand c, final Dialog dlg) {
        try { HubEnv.toast("准备播放：" + c.sourceLabel() + " · " + KIND_NAMES[c.kind]); } catch (Throwable ignored) {}
        final Runnable playTask = new Runnable() {
            @Override public void run() {
                boolean ok = doPlay(c);
                try { dlg.dismiss(); } catch (Throwable ignored) {}
                try {
                    if (!ok) HubEnv.toast("该版本播放失败，可试试其他版本");
                    else HubEnv.toast("正在播放 " + KIND_NAMES[c.kind] + "：" + cleanDisplayTitle(c.title));
                } catch (Throwable ignored) {}
            }
        };
        try { HubEnv.runOnUi(playTask); } catch (Throwable t) { playTask.run(); }
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    private static boolean doPlay(VerCand c) {
        try {
            String pathPart = c.id;
            if ("kugou".equals(c.source)) {
                StringBuilder sb = new StringBuilder("aura://kugou/").append(Uri.encode(pathPart));
                if (c.albumAudioId != null && c.albumAudioId.length() > 0 && !"0".equals(c.albumAudioId)) {
                    sb.append("?albumAudioId=").append(Uri.encode(c.albumAudioId));
                }
                return playUri(Uri.parse(sb.toString()), c);
            }
            Uri uri = Uri.parse("aura://" + c.source + "/" + Uri.encode(pathPart));
            return playUri(uri, c);
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean playUri(Uri uri, VerCand c) throws Exception {
        // Build MediaMetadata aa4 via z94 builder
        Class<?> z94Cls = Class.forName("z94");
        Object z94 = z94Cls.getConstructor().newInstance();
        setFieldSafe(z94, "a", cleanDisplayTitle(c.title));
        setFieldSafe(z94, "b", c.artist);
        setFieldSafe(z94, "d", c.album != null ? c.album : "");
        Object aa4 = z94Cls.getMethod("a").invoke(z94);
        Object vz2Empty = z94Cls.getField("I").get(z94);

        // Build o94 (local configuration with Uri)
        Object o94 = null;
        for (Constructor<?> ctor : Class.forName("o94").getConstructors()) {
            Class<?>[] pt = ctor.getParameterTypes();
            if (pt.length == 8 && pt[0] == Uri.class) {
                o94 = ctor.newInstance(uri, null, null, null, Collections.EMPTY_LIST, null, vz2Empty, Long.valueOf(0L));
                break;
            }
        }
        if (o94 == null) return false;

        // Build t94 using non-null defaults from t94.g static default instance
        Class<?> t94Cls = Class.forName("t94");
        Object def = t94Cls.getField("g").get(null);
        Object defE = t94Cls.getField("e").get(def);
        Object defC = t94Cls.getField("c").get(def);
        Object defF = t94Cls.getField("f").get(def);
        Object t94 = null;
        for (Constructor<?> ctor : t94Cls.getConstructors()) {
            Class<?>[] pt = ctor.getParameterTypes();
            if (pt.length == 6 && pt[2] != null && "o94".equals(pt[2].getName())) {
                ctor.setAccessible(true);
                t94 = ctor.newInstance(c.source + ":" + c.id, defE, o94, defC, aa4, defF);
                break;
            }
        }
        if (t94 == null) return false;

        Class<?> psCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
        Field hf = psCls.getDeclaredField("H0");
        hf.setAccessible(true);
        Object svc = hf.get(null);
        if (svc == null) return false;

        ArrayList<Object> list = new ArrayList<Object>();
        list.add(t94);
        Object suObj = Class.forName("su").getConstructor().newInstance();

        // Primary path: PlaybackService.v(ArrayList, int, long, su, boolean)
        for (Method m : psCls.getDeclaredMethods()) {
            if (!"v".equals(m.getName())) continue;
            Class<?>[] pt = m.getParameterTypes();
            if (pt.length == 5 && ArrayList.class.isAssignableFrom(pt[0])
                    && pt[1] == int.class && pt[2] == long.class && pt[4] == boolean.class) {
                m.setAccessible(true);
                try {
                    m.invoke(svc, list, Integer.valueOf(0), Long.valueOf(0L), suObj, Boolean.TRUE);
                    return true;
                } catch (Throwable ignored) {}
            }
        }

        // Fallback path: active player u -> E0(0, 0, list) + d() + V(true)
        Field uf = svc.getClass().getDeclaredField("u");
        uf.setAccessible(true);
        Object player = uf.get(svc);
        if (player == null) return false;
        boolean setQ = false;
        for (Method m : player.getClass().getDeclaredMethods()) {
            if (!"E0".equals(m.getName())) continue;
            Class<?>[] pt = m.getParameterTypes();
            if (pt.length == 3 && pt[0] == int.class && pt[1] == long.class) {
                m.setAccessible(true);
                m.invoke(player, Integer.valueOf(0), Long.valueOf(0L), list);
                setQ = true;
                break;
            }
        }
        if (!setQ) return false;
        try { player.getClass().getMethod("d").invoke(player); } catch (Throwable ignored) {}
        for (String mname : new String[]{"V"}) {
            for (Method m : player.getClass().getDeclaredMethods()) {
                if (m.getName().equals(mname) && m.getParameterTypes().length == 1 && m.getParameterTypes()[0] == boolean.class) {
                    m.setAccessible(true);
                    m.invoke(player, Boolean.TRUE);
                    return true;
                }
            }
        }
        return false;
    }

    private static void setFieldSafe(Object obj, String name, Object val) {
        try {
            Field f = obj.getClass().getField(name);
            f.set(obj, val);
        } catch (Throwable ignored) {}
    }

    // ---------------- 3-source parallel search ----------------

    private static List<VerCand> searchAll(final String title, final String artist, final long curDur) {
        final List<VerCand> out = Collections.synchronizedList(new ArrayList<VerCand>());
        final CountDownLatch latch = new CountDownLatch(3);

        final String cleanTitle = stripTags(title);
        final String q = (cleanTitle + " " + artist).trim();

        Thread t1 = new Thread(new Runnable() { public void run() {
            try { searchQq(q, out); } catch (Throwable ignored) {} finally { latch.countDown(); }
        }}, "var-qq");
        Thread t2 = new Thread(new Runnable() { public void run() {
            try { searchNcm(q, out); } catch (Throwable ignored) {} finally { latch.countDown(); }
        }}, "var-ncm");
        Thread t3 = new Thread(new Runnable() { public void run() {
            try { searchKugou(q, out); } catch (Throwable ignored) {} finally { latch.countDown(); }
        }}, "var-kg");

        t1.start(); t2.start(); t3.start();
        try { latch.await(7L, TimeUnit.SECONDS); } catch (Throwable ignored) {}
        return new ArrayList<VerCand>(out);
    }

    private static void searchQq(String q, List<VerCand> out) throws Exception {
        String url = "https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&w="
                + URLEncoder.encode(q, "UTF-8") + "&p=1&n=15&cr=1";
        String cookie = null;
        try {
            Method m = Class.forName("aurabuyfix.Bridge").getMethod("getCookie", String.class);
            Object o = m.invoke(null, "https://y.qq.com");
            if (o instanceof String) cookie = (String) o;
        } catch (Throwable ignored) {}
        String body = HubEnv.httpGetString(url, 4500, "https://y.qq.com/", cookie);
        JSONObject data = new JSONObject(body).optJSONObject("data");
        JSONObject song = data != null ? data.optJSONObject("song") : null;
        JSONArray arr = song != null ? song.optJSONArray("list") : null;
        if (arr == null) return;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            String mid = o.optString("songmid", "").trim();
            if (mid.length() == 0) continue;
            VerCand c = new VerCand();
            c.source = "qqmusic";
            c.id = mid;
            c.title = cleanDisplayTitle(o.optString("songname", ""));
            JSONArray singers = o.optJSONArray("singer");
            StringBuilder sb = new StringBuilder();
            if (singers != null) {
                for (int j = 0; j < singers.length(); j++) {
                    JSONObject s = singers.optJSONObject(j);
                    if (s == null) continue;
                    if (sb.length() > 0) sb.append("/");
                    sb.append(s.optString("name", ""));
                }
            }
            c.artist = sb.toString();
            c.album = cleanDisplayTitle(o.optString("albumname", ""));
            c.durMs = o.optLong("interval", 0L) * 1000L;
            if (c.title.length() > 0) out.add(c);
        }
    }

    private static void searchNcm(String q, List<VerCand> out) throws Exception {
        String url = "https://music.163.com/api/cloudsearch/pc?s="
                + URLEncoder.encode(q, "UTF-8") + "&type=1&limit=15";
        String body = HubEnv.httpGetString(url, 4500, "https://music.163.com/", null);
        JSONObject res = new JSONObject(body).optJSONObject("result");
        JSONArray arr = res != null ? res.optJSONArray("songs") : null;
        if (arr == null) return;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            long id = o.optLong("id", 0L);
            if (id <= 0L) continue;
            VerCand c = new VerCand();
            c.source = "netease";
            c.id = String.valueOf(id);
            c.title = cleanDisplayTitle(o.optString("name", ""));
            JSONArray ar = o.optJSONArray("ar");
            StringBuilder sb = new StringBuilder();
            if (ar != null) {
                for (int j = 0; j < ar.length(); j++) {
                    JSONObject a = ar.optJSONObject(j);
                    if (a == null) continue;
                    if (sb.length() > 0) sb.append("/");
                    sb.append(a.optString("name", ""));
                }
            }
            c.artist = sb.toString();
            JSONObject al = o.optJSONObject("al");
            c.album = al != null ? cleanDisplayTitle(al.optString("name", "")) : "";
            c.durMs = o.optLong("dt", 0L);
            if (c.title.length() > 0) out.add(c);
        }
    }

    private static void searchKugou(String q, List<VerCand> out) throws Exception {
        String url = "http://mobilecdn.kugou.com/api/v3/search/song?format=json&keyword="
                + URLEncoder.encode(q, "UTF-8") + "&page=1&pagesize=15";
        String body = HubEnv.httpGetString(url, 4500, "http://www.kugou.com/", null);
        JSONObject data = new JSONObject(body).optJSONObject("data");
        JSONArray arr = data != null ? data.optJSONArray("info") : null;
        if (arr == null) return;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            String hash = o.optString("hash", "").trim();
            if (hash.length() == 0) continue;
            VerCand c = new VerCand();
            c.source = "kugou";
            c.id = hash;
            c.albumAudioId = o.optString("album_audio_id", "");
            c.title = cleanDisplayTitle(o.optString("songname", ""));
            c.artist = cleanDisplayTitle(o.optString("singername", ""));
            c.album = cleanDisplayTitle(o.optString("album_name", ""));
            c.durMs = o.optLong("duration", 0L) * 1000L;
            if (c.title.length() > 0) out.add(c);
        }
    }

    // ---------------- Version classification & ranking ----------------

    private static int classify(String title, String album, boolean isCoverArtist) {
        String s = ((title == null ? "" : title) + " " + (album == null ? "" : album)).toLowerCase(Locale.ROOT);
        // Live detection (word-boundary live or Chinese live terms, avoids matching "olivia" or words containing live)
        if (P_LIVE.matcher(s).find()) return KIND_LIVE;
        if (P_INST.matcher(s).find()) return KIND_INST;
        if (P_COVER.matcher(s).find()) return KIND_COVER;
        if (P_DJ.matcher(s).find()) return KIND_DJ;
        if (P_REMASTER.matcher(s).find()) return KIND_REMASTER;
        return KIND_STUDIO;
    }

    private static String stripTags(String s) {
        if (s == null) return "";
        String out = P_BRACKET.matcher(s).replaceAll(" ");
        return out.replaceAll("\\s+", " ").trim();
    }

    private static String letters(String s) {
        String n = Normalizer.normalize(s == null ? "" : s, Normalizer.Form.NFKC).toLowerCase(Locale.ROOT);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n.length(); i++) {
            char c = n.charAt(i);
            if (Character.isLetterOrDigit(c)) sb.append(c);
        }
        return sb.toString();
    }

    private static boolean titleRelated(String curKey, String candKey) {
        if (curKey.length() == 0 || candKey.length() == 0) return false;
        if (curKey.equals(candKey)) return true;
        String a = curKey.length() <= candKey.length() ? curKey : candKey;
        String b = curKey.length() <= candKey.length() ? candKey : curKey;
        return a.length() >= 2 && a.length() * 2 >= b.length() && b.contains(a);
    }

    private static boolean artistOverlap(String curArtist, String candArtist) {
        String a = letters(curArtist), b = letters(candArtist);
        if (a.length() == 0 || b.length() == 0) return false;
        // Split multi-artist by separators before stripping letters
        String[] partsA = curArtist.toLowerCase(Locale.ROOT).split("[,/、;；&·\\s]+");
        for (int i = 0; i < partsA.length; i++) {
            String pa = letters(partsA[i]);
            if (pa.length() >= 2 && b.contains(pa)) return true;
        }
        return a.contains(b) || b.contains(a);
    }

    private static List<VerCand> rankAndFilter(List<VerCand> raw, String curTitle, String curArtist, long curDur) {
        String curKey = letters(stripTags(curTitle));
        String curRawKey = letters(curTitle);
        List<VerCand> out = new ArrayList<VerCand>();
        Map<String, VerCand> byKey = new HashMap<String, VerCand>();

        for (VerCand c : raw) {
            String candBaseKey = letters(stripTags(c.title));
            String candRawKey = letters(c.title);
            if (!titleRelated(curKey, candBaseKey) && !titleRelated(curRawKey, candRawKey)) continue;

            boolean sameArtist = artistOverlap(curArtist, c.artist);
            int kind = classify(c.title, c.album, !sameArtist);
            // If artist differs and title has no explicit version tag, classify as 翻唱 (cover/other singer version)
            if (kind == KIND_STUDIO && !sameArtist && curArtist != null && curArtist.trim().length() > 0
                    && c.artist != null && c.artist.trim().length() > 0) {
                kind = KIND_COVER;
            }
            // Exact same artist covering a different version label should not be mislabeled as 翻唱
            if (kind == KIND_COVER && sameArtist) {
                if (!P_COVER.matcher(c.title + " " + c.album).find()) {
                    kind = classify(stripTags(c.title), "", false);
                }
            }
            c.kind = kind;

            double sc = 0;
            if (letters(stripTags(c.title)).equals(curKey)) sc += 30;
            if (sameArtist) sc += 50;
            if (curDur > 30000L && c.durMs > 0) {
                long diff = Math.abs(c.durMs - curDur);
                if (diff <= 6000L) sc += 20;
                else if (diff <= 15000L) sc += 10;
                else if (diff > 120000L && c.kind != KIND_INST) sc -= 25; // possible different song edit
            }
            c.score = sc;

            String dk = c.source + "|" + c.id;
            VerCand prev = byKey.get(dk);
            if (prev == null || c.score > prev.score) byKey.put(dk, c);
        }
        out.addAll(byKey.values());
        Collections.sort(out, new Comparator<VerCand>() {
            @Override public int compare(VerCand a, VerCand b) {
                if (a.kind != b.kind) return a.kind - b.kind;
                int cmp = Double.compare(b.score, a.score);
                if (cmp != 0) return cmp;
                if (!a.source.equals(b.source)) return "qqmusic".equals(a.source) ? -1 : ("qqmusic".equals(b.source) ? 1 : 0);
                return a.id.compareTo(b.id);
            }
        });
        return out;
    }

    // ---------------- Current song info ----------------

    private static String[] currentSongInfo() {
        String title = "", artist = "", album = "";
        long dur = 0L;
        try {
            Object probe = Class.forName("aurabuyfix.PlaybackProbe").getMethod("current").invoke(null);
            if (probe != null) {
                title = strField(probe, "title");
                artist = strField(probe, "artist");
                album = strField(probe, "album");
                dur = longField(probe, "durationMs");
            }
        } catch (Throwable ignored) {}
        if (title.length() == 0) {
            try {
                Object v50 = Class.forName("aurabuyfix.RandomMode").getMethod("getV50").invoke(null);
                if (v50 != null) {
                    Object nk6 = v50.getClass().getMethod("g1").invoke(v50);
                    if (nk6 != null) {
                        if (title.length() == 0) title = strField(nk6, "b");
                        if (artist.length() == 0) artist = strField(nk6, "c");
                        if (album.length() == 0) album = strField(nk6, "d");
                        if (dur <= 0L) dur = longField(nk6, "g");
                    }
                }
            } catch (Throwable ignored) {}
        }
        return new String[]{title, artist, album, String.valueOf(dur)};
    }

    private static String strField(Object o, String n) {
        try {
            Field f = o.getClass().getField(n);
            Object v = f.get(o);
            return v instanceof String ? (String) v : "";
        } catch (Throwable t) { return ""; }
    }

    private static long longField(Object o, String n) {
        try {
            Field f = o.getClass().getField(n);
            Object v = f.get(o);
            if (v instanceof Number) return ((Number) v).longValue();
            if (v instanceof String) return Long.parseLong((String) v);
        } catch (Throwable ignored) {}
        return 0L;
    }

    // ---------------- UI helpers ----------------

    private static int dp(Context ctx, float v) {
        return (int) (v * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static TextView makeText(Context ctx, String s, float sp, int color, boolean bold) {
        TextView tv = new TextView(ctx);
        tv.setText(s);
        tv.setTextSize(sp);
        tv.setTextColor(color);
        if (bold) tv.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        tv.setGravity(Gravity.CENTER_VERTICAL);
        return tv;
    }

    private static final class MaxHScrollView extends ScrollView {
        private final int maxH;
        MaxHScrollView(Context ctx, int maxHeightPx) {
            super(ctx);
            this.maxH = maxHeightPx;
            setVerticalScrollBarEnabled(false);
        }
        @Override protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            super.onMeasure(widthMeasureSpec, MeasureSpec.makeMeasureSpec(maxH, MeasureSpec.AT_MOST));
        }
    }
}
