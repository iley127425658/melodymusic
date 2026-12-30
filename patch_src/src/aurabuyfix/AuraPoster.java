package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.util.LruCache;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Generates a 1216x2160 (2x of 608x1080 reference) listening report poster
 * from the user's real ReportData stats, saves it to Pictures/AliveSmusic,
 * and opens an in-app preview dialog with Save / Share / Close actions.
 *
 * All app classes (ReportData / ReportUi) are accessed via reflection so this
 * Java class in classes3.dex never needs compile-time symbols from classes2.dex.
 */
public final class AuraPoster {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final AtomicBoolean EXPORTING = new AtomicBoolean(false);
    private static final String BTN_LABEL = "导出听歌海报";

    private static final float S = 2.0f;
    private static final int PW = Math.round(608 * S);   // 1216
    private static final int PH = Math.round(1080 * S);  // 2160

    private static final String[] SLOT_NAMES = {"凌晨", "清晨", "上午", "午后", "傍晚", "夜晚"};
    private static final String[] WEEK_CN = {"周日", "周一", "周二", "周三", "周四", "周五", "周六"};

    private static final HashMap<String, Bitmap> IMG_CACHE = new HashMap<String, Bitmap>();
    private static Dialog sDialog;
    private static Uri sLastSavedUri;
    private static File sLastSavedFile;

    private AuraPoster() {
    }

    // Item #6: poster templates (0 classic ocean, 1 upstream period theme 5-palette, 2 dark aurora glass)
    private static Object sLastCtrl;
    private static final String[] TPL_NAMES = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃", "浅色极简", "深色玻璃"};
    private static final String[] MOD_NAMES = {"人设卡", "四格数据", "最常听歌曲", "最爱歌手", "TOP3歌手榜", "新发现", "歌手与专辑数", "日均时长"};
    private static final String MOD_KEY_PREFIX = "poster_mod_";

    private static int posterTemplateMode() {
        try {
            int m = HubEnv.prefs().getInt("poster_template_mode", 1);
            return (m >= 0 && m < 5) ? m : 1;
        } catch (Throwable t) { return 1; }
    }

    private static boolean[] readModules() {
        boolean[] arr = new boolean[8];
        try {
            android.content.SharedPreferences sp = HubEnv.prefs();
            for (int i = 0; i < 8; i++) arr[i] = sp.getBoolean(MOD_KEY_PREFIX + i, true);
        } catch (Throwable t) {
            for (int i = 0; i < 8; i++) arr[i] = true;
        }
        return arr;
    }

    private static boolean allModulesDefault(boolean[] m) {
        for (int i = 0; i < 8; i++) if (!m[i]) return false;
        return true;
    }
    private static String[] posterThemeColors(int rangeMode, String pillText) {
        if (rangeMode == 1) return new String[]{"6E7DE8","4746A6","0A0B18","BCE7FF","C9C4FF"};
        if (rangeMode == 2) return new String[]{"A88CFF","5A39BF","0E0A24","FFB6E3","D4C4FF"};
        if (pillText != null && pillText.contains("月")) return new String[]{"7FD7F5","2B6FC0","07172C","A9F1FF","B9C8FF"};
        if (pillText != null && pillText.contains("年")) return new String[]{"F28A58","C5494D","190B12","FFD592","FFBCAB"};
        return new String[]{"6E7DE8","3D3F91","0A0B18","D5CEFF","FFC8D8"};
    }
    private static int hexColor(String hex) { return (int) Long.parseLong("FF" + hex, 16); }
    private static void cycleTemplateAndRegenerate(final Activity act) {
        int next = (posterTemplateMode() + 1) % 5;
        try { HubEnv.prefs().edit().putInt("poster_template_mode", next).apply(); } catch (Throwable ignored) {}
        toast(act, "已切换为「" + TPL_NAMES[next] + "」，重新生成海报…");
        if (sDialog != null) { try { sDialog.dismiss(); } catch (Throwable ignored) {} }
        export(sLastCtrl, null);
    }

    private static void styleModChip(TextView chip, boolean on) {
        if (chip == null) return;
        float d = chip.getResources().getDisplayMetrics().density;
        android.graphics.drawable.GradientDrawable gd = new android.graphics.drawable.GradientDrawable();
        gd.setCornerRadius(18f * d);
        gd.setColor(on ? 0xFF2D6FF2 : 0x26FFFFFF);
        gd.setStroke(Math.max(1, (int) d), on ? 0xFF2D6FF2 : 0x33FFFFFF);
        chip.setBackground(gd);
        chip.setTextColor(on ? Color.WHITE : 0xE6FFFFFF);
    }

    private static void regeneratePosterWithModules(final Activity act, int modIdx, TextView chip) {
        boolean[] m = readModules();
        m[modIdx] = !m[modIdx];
        try { HubEnv.prefs().edit().putBoolean(MOD_KEY_PREFIX + modIdx, m[modIdx]).apply(); } catch (Throwable ignored) {}
        styleModChip(chip, m[modIdx]);
        if (sDialog != null) { try { sDialog.dismiss(); } catch (Throwable ignored) {} }
        toast(act, "模块已更新，正在重排海报…");
        export(sLastCtrl, null);
    }

    private static void shareToPkg(Activity act, Uri uri, String pkg) {
        try {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("image/png");
            it.putExtra(Intent.EXTRA_STREAM, uri);
            it.setPackage(pkg);
            it.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            act.startActivity(it);
        } catch (Throwable t) {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("image/png");
            it.putExtra(Intent.EXTRA_STREAM, uri);
            it.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            try {
                act.startActivity(Intent.createChooser(it, "分享海报"));
            } catch (Throwable ignored) {
                toast(act, "未找到可用的分享应用，请前往相册分享");
            }
        }
    }



    private static boolean fallbackHostPoster(Object ctrl, android.view.View btn) {
        try {
            Class<?> c = Class.forName("aurabuyfix.ReportPoster");
            java.lang.reflect.Method m = c.getMethod("export", Object.class, android.view.View.class);
            m.invoke(null, ctrl, btn);
            return true;
        } catch (Throwable e) {
            return false;
        }
    }

    private static float f(float v) { return v * S; }

    public static void export(final Object ctrl, final android.view.View btn) {
        sLastCtrl = ctrl;
        if (!EXPORTING.compareAndSet(false, true)) {
            toast(ctrlContext(ctrl), "正在生成海报，请稍候…");
            return;
        }
        final Context ctx = ctrlContext(ctrl);
        final Activity act = ctrlActivity(ctrl);
        if (ctx == null) {
            EXPORTING.set(false);
            return;
        }
        setBtnState(btn, false, "正在生成…");
        toast(ctx, "正在生成你的听歌海报…");

        Thread t = new Thread(new Runnable() {
            @Override public void run() {
                Bitmap poster = null;
                Uri savedUri = null;
                File savedFile = null;
                String err = null;
                try {
                    poster = buildPoster(ctx, ctrl);
                    Object[] saveRes = saveToAlbum(ctx, poster);
                    savedUri = (Uri) saveRes[0];
                    savedFile = (File) saveRes[1];
                    sLastSavedUri = savedUri;
                    sLastSavedFile = savedFile;
                } catch (Throwable e) {
                    err = e.toString();
                    try { StartupGuard.logHookError(e); } catch (Throwable ignored) {}
                }
                final Bitmap fp = poster;
                final Uri fu = savedUri;
                final File ff = savedFile;
                final String ferr = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        EXPORTING.set(false);
                        setBtnState(btn, true, BTN_LABEL);
                        Context c = ctx;
                        if (ferr != null || fp == null) {
                            if (fallbackHostPoster(ctrl, btn)) {
                                toast(c, "已自动回退原版海报引擎继续生成");
                            } else {
                                toast(c, "海报生成失败，请重试");
                            }
                            return;
                        }
                        if (fu != null) {
                            toast(c, "已保存到相册：Pictures/AliveSmusic");
                        } else if (ff != null) {
                            toast(c, "海报已保存：" + ff.getAbsolutePath());
                        }
                        showPreviewDialog(act, fp, fu, ff);
                    }
                });
            }
        }, "AuraReportPoster");
        t.start();
    }

    private static void setBtnState(final android.view.View btn, final boolean enabled, final String text) {
        if (btn == null) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    btn.setEnabled(enabled);
                    btn.setAlpha(enabled ? 1.0f : 0.55f);
                    if (btn instanceof TextView) ((TextView) btn).setText(text);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static Context ctrlContext(Object ctrl) {
        try {
            Object c = getField(ctrl, "ctx");
            if (c instanceof Context) return (Context) c;
        } catch (Throwable ignored) {}
        Activity a = ctrlActivity(ctrl);
        return a != null ? a : null;
    }

    private static Activity ctrlActivity(Object ctrl) {
        try {
            Object a = getField(ctrl, "act");
            if (a instanceof Activity) return (Activity) a;
        } catch (Throwable ignored) {}
        return null;
    }

    private static void toast(final Context ctx, final String msg) {
        if (ctx == null) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                try { Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show(); } catch (Throwable ignored) {}
            }
        });
    }

    // ==================== Data model & collection ====================

    private static final class TopSong {
        String title = "";
        String artist = "";
        String artwork = "";
        int plays = 0;
        int seconds = 0;
    }

    private static final class TopArtist {
        String name = "";
        String avatarUrl = "";
        String mid = "";
        int plays = 0;
        int seconds = 0;
    }

    private static final class PosterData {
        int rangeMode = 3;
        String rangeLabel = "今年";
        int totalPlays = 0;
        long totalSeconds = 0L;
        int uniqueSongs = 0;
        int peakSlot = -1;
        String activeTime = "";
        String topGenre = "";
        int genreCount = 0;
        int nonPopGenreCount = 0;
        int wordsCount = 0;
        TopSong topSong;
        TopArtist topArtist;
        ArrayList<TopArtist> top3 = new ArrayList<TopArtist>();

        String pillText;
        String bigText;
        String eyebrow;
        String subTitle;
        String dateRight;
        String personaCode;
        String personaTitle;
        String personaDesc;
        String[] tags = new String[3];
        String topListTag;
    }

    private static PosterData collectData(Context ctx, Object ctrl) {
        PosterData d = new PosterData();
        int mode = 3;
        try {
            Object rm = getField(ctrl, "rangeMode");
            if (rm instanceof Number) mode = ((Number) rm).intValue();
        } catch (Throwable ignored) {}
        d.rangeMode = mode;

        Object st = null;
        try { st = getField(ctrl, "lastStats"); } catch (Throwable ignored) {}
        Class<?> dataCls = null;
        try {
            dataCls = Class.forName("aurabuyfix.ReportData");
        } catch (Throwable ignored) {}

        if (st == null && dataCls != null) {
            try {
                Method m = dataCls.getMethod("compute", Context.class, Integer.TYPE);
                st = m.invoke(null, ctx.getApplicationContext(), mode);
            } catch (Throwable ignored) {}
        }

        if (st != null) {
            d.totalPlays = intField(st, "totalPlays", 0);
            d.totalSeconds = longField(st, "totalSeconds", 0L);
            d.uniqueSongs = intField(st, "uniqueSongs", 0);
            d.peakSlot = intField(st, "peakSlot", -1);
            d.topGenre = strField(st, "topGenreLabel", "");

            Object rmObj = intField(st, "rangeMode", mode);
            d.rangeMode = ((Number) rmObj).intValue();

            try {
                Object gc = getField(st, "genres");
                if (gc instanceof List) {
                    List<?> gl = (List<?>) gc;
                    for (Object row : gl) {
                        if (row instanceof String[]) {
                            String[] sa = (String[]) row;
                            if (sa.length > 0 && sa[0] != null && !isOther(sa[0])) {
                                if (sa[0].indexOf("流行") < 0) d.nonPopGenreCount++;
                            }
                        }
                    }
                    d.genreCount = gl.size();
                }
            } catch (Throwable ignored) {}

            try {
                Object wo = getField(st, "words");
                if (wo instanceof List) d.wordsCount = ((List<?>) wo).size();
            } catch (Throwable ignored) {}

            try {
                Object ts = getField(st, "topSongs");
                if (ts instanceof List && !((List<?>) ts).isEmpty()) {
                    Object o = ((List<?>) ts).get(0);
                    TopSong s = new TopSong();
                    s.title = strField(o, "title", "");
                    s.artist = strField(o, "artist", "");
                    s.artwork = strField(o, "artwork", "");
                    s.plays = intField(o, "plays", 0);
                    s.seconds = intField(o, "seconds", 0);
                    d.topSong = s;
                }
            } catch (Throwable ignored) {}

            try {
                Object ar = getField(st, "artists");
                if (ar instanceof List) {
                    List<?> al = (List<?>) ar;
                    for (int i = 0; i < al.size() && i < 3; i++) {
                        Object o = al.get(i);
                        TopArtist a = new TopArtist();
                        a.name = strField(o, "name", "");
                        a.avatarUrl = strField(o, "avatarUrl", "");
                        a.mid = strField(o, "mid", "");
                        a.plays = intField(o, "plays", 0);
                        a.seconds = intField(o, "seconds", 0);
                        if (a.avatarUrl == null || a.avatarUrl.length() == 0) {
                            if (a.mid != null && a.mid.length() > 0) {
                                a.avatarUrl = "https://y.qq.com/music/photo_new/T001R300x300M000" + a.mid + ".jpg";
                            }
                        }
                        if (i == 0) d.topArtist = a;
                        d.top3.add(a);
                    }
                }
            } catch (Throwable ignored) {}
        }

        if (dataCls != null) {
            try {
                Method rl = dataCls.getMethod("rangeLabel", Integer.TYPE);
                Object r = rl.invoke(null, d.rangeMode);
                if (r != null) d.rangeLabel = r.toString();
            } catch (Throwable ignored) {}
        }

        // Slot from slotCounts max if available.
        if (st != null) {
            try {
                Object sc = getField(st, "slotCounts");
                if (sc instanceof long[]) {
                    long[] arr = (long[]) sc;
                    int best = -1;
                    long bestV = 0;
                    for (int i = 0; i < arr.length && i < 6; i++) {
                        if (arr[i] > bestV) { bestV = arr[i]; best = i; }
                    }
                    if (best >= 0) d.peakSlot = best;
                }
            } catch (Throwable ignored) {}
        }

        d.activeTime = computeActiveTime(ctx, dataCls, d.rangeMode, d.peakSlot);
        buildLabelsAndPersona(d);
        return d;
    }

    private static boolean isOther(String s) {
        if (s == null) return false;
        String t = s.trim();
        return "other".equalsIgnoreCase(t) || "others".equalsIgnoreCase(t) || "其他".equals(t);
    }

    private static String computeActiveTime(Context ctx, Class<?> dataCls, int mode, int slot) {
        String slotName = (slot >= 0 && slot < SLOT_NAMES.length) ? SLOT_NAMES[slot] : "午后";
        int bestDow = -1;
        long[] dowCnt = new long[7];
        if (dataCls != null) {
            try {
                long cutoff = 0L;
                Method cm = dataCls.getMethod("cutoffFor", Integer.TYPE);
                Object co = cm.invoke(null, mode);
                if (co instanceof Number) cutoff = ((Number) co).longValue();
                Method lm = dataCls.getMethod("loadRecords", Context.class);
                Object ro = lm.invoke(null, ctx.getApplicationContext());
                if (ro instanceof List) {
                    List<?> list = (List<?>) ro;
                    for (Object r : list) {
                        long ts = longField(r, "ts", 0L);
                        if (ts < cutoff) continue;
                        Calendar c = Calendar.getInstance();
                        c.setTimeInMillis(ts);
                        int dow = c.get(Calendar.DAY_OF_WEEK) - 1; // 0=Sun..6=Sat
                        if (dow >= 0 && dow < 7) dowCnt[dow]++;
                    }
                }
                int mx = 0;
                for (int i = 0; i < 7; i++) {
                    if (dowCnt[i] > mx) { mx = (int) dowCnt[i]; bestDow = i; }
                }
                if (bestDow < 0) bestDow = -1;
            } catch (Throwable ignored) {}
        }
        if (bestDow >= 0 && slot >= 0) return WEEK_CN[bestDow] + " " + slotName;
        return slotName;
    }

    private static void buildLabelsAndPersona(PosterData d) {
        Calendar now = Calendar.getInstance();
        int year = now.get(Calendar.YEAR);
        int month = now.get(Calendar.MONTH) + 1;
        int day = now.get(Calendar.DAY_OF_MONTH);
        String ym = String.format(Locale.CHINA, "%d.%02d", year, month);

        if (d.rangeMode == 1) {
            d.pillText = "今日";
            d.bigText = String.valueOf(day);
            d.eyebrow = year + " · DAILY REPORT";
            d.subTitle = String.format(Locale.CHINA, "%d.%02d.%02d 今日听歌报告", year, month, day);
            d.dateRight = d.rangeLabel;
            d.topListTag = String.format(Locale.CHINA, "%02d.%02d", month, day);
        } else if (d.rangeMode == 2) {
            d.pillText = "周度";
            d.bigText = "7";
            d.eyebrow = year + " · WEEKLY REPORT";
            d.subTitle = ym + " 近7天听歌报告";
            d.dateRight = "近 7 天";
            d.topListTag = "近 7 天";
        } else {
            d.pillText = "年度";
            d.bigText = String.valueOf(year);
            d.eyebrow = year + " · YEARLY REPORT";
            d.subTitle = year + " 年度听歌报告";
            d.dateRight = String.valueOf(year);
            d.topListTag = String.valueOf(year);
        }

        double ratio = d.uniqueSongs / (double) Math.max(1, d.totalPlays);
        int open = (int) Math.round(34 + ratio * 115.0);
        open = clampInt(open, 38, 95);
        int nonPopRatio = d.genreCount > 0 ? Math.round(d.nonPopGenreCount * 40f / d.genreCount) : 20;
        int imag = clampInt(46 + nonPopRatio + (d.wordsCount % 11), 45, 94);
        boolean instrumental = d.topGenre != null
                && (d.topGenre.contains("纯音乐") || d.topGenre.contains("古典") || d.topGenre.contains("器乐"));
        int emp = clampInt((instrumental ? 46 : 63) + (d.totalPlays % 21) - 8, 48, 90);

        char l1 = open >= 62 ? 'E' : 'I';
        char l2 = (d.topGenre != null && (d.topGenre.contains("流行") || d.topGenre.contains("说唱"))) ? 'S' : 'N';
        char l3 = emp >= 58 ? 'F' : 'T';
        char l4 = open >= 56 ? 'P' : 'J';
        d.personaCode = "" + l1 + l2 + l3 + l4;

        String[][] personas = {
            {"ENFP", "灵感漫游者", "你从多元的声音里获得能量，也愿意把好歌分享给身边的人。"},
            {"ENFJ", "氛围点亮者", "你总能找到恰到好处的那首歌，让平凡的时刻也有了光。"},
            {"ENTP", "旋律冒险家", "你不满足于循环旧旋律，总在下一首歌里寻找新的惊喜。"},
            {"ENTJ", "节拍指挥官", "你的歌单像精心编排的旅程，节奏分明，直奔心中的目标。"},
            {"ESFP", "现场玩家", "音乐对你来说就是当下的热浪，越律动越能点燃心情。"},
            {"ESFJ", "热单收藏家", "你记得每首熟悉旋律的温度，也喜欢把快乐分享给同频的人。"},
            {"ESTP", "鼓点追风者", "直给的重拍和明快的旋律，是你给日常充电的方式。"},
            {"ESTJ", "歌单掌舵人", "你有自己的听歌秩序，经典与好品味在你的列表里从不缺席。"},
            {"INFP", "灵魂织梦者", "你在旋律里安放细腻的情绪，一首歌就是一段小小的宇宙。"},
            {"INFJ", "深海共鸣者", "你偏爱有故事和余韵的声音，在安静处听见最深的共鸣。"},
            {"INTP", "声场观测员", "你享受解构编曲与音色细节，独处时的歌单最像实验室。"},
            {"INTJ", "节奏建筑师", "你对音乐有独特的审美坐标，只让真正打动你的作品留下。"},
            {"ISFP", "感官漫游家", "你随直觉挑选旋律，在柔软的声响里慢慢度过自己的时光。"},
            {"ISFJ", "时光留声机", "熟悉的旋律是你的安心角落，每一首老歌都藏着一段记忆。"},
            {"ISTP", "冷感律动者", "你不追求喧闹的标签，干净利落的节拍最能说到你心里。"},
            {"ISTJ", "经典守护者", "经得起时间检验的旋律最值得反复聆听，长情是你的底色。"}
        };
        d.personaTitle = "独特听友";
        d.personaDesc = "每一首单曲循环与偶遇，都在拼出属于你的音乐性格。";
        for (int i = 0; i < personas.length; i++) {
            if (personas[i][0].equals(d.personaCode)) {
                d.personaTitle = personas[i][1];
                d.personaDesc = personas[i][2];
                break;
            }
        }

        d.tags[0] = open + "% 开放探索";
        d.tags[1] = imag + "% 想象漫游";
        d.tags[2] = emp + "% 感受共鸣";
    }

    // ==================== Profile (nick + avatar) ====================

    private static String[] loadUserProfile(Context ctx) {
        String nick = null, avatar = null, uin = null;
        int bestNickScore = 0;
        File spDir = new File(ctx.getApplicationInfo().dataDir, "shared_prefs");
        try {
            File[] files = spDir.listFiles();
            if (files != null) {
                Arrays.sort(files, new Comparator<File>() {
                    @Override public int compare(File a, File b) {
                        return Long.compare(b.lastModified(), a.lastModified());
                    }
                });
                Pattern p = Pattern.compile("<string name=\"([^\"]+)\">([^<]*)</string>");
                int scanned = 0;
                for (File f : files) {
                    if (!f.isFile() || !f.getName().endsWith(".xml") || f.length() > 600000L) continue;
                    if (++scanned > 55) break;
                    String txt = readSmallFile(f);
                    if (txt == null || txt.length() == 0) continue;
                    Matcher m = p.matcher(txt);
                    while (m.find()) {
                        String k = m.group(1);
                        if (k == null) continue;
                        String v = unescapeXml(m.group(2));
                        if (v == null) continue;
                        v = v.trim();
                        String kl = k.toLowerCase(Locale.US);
                        if ((kl.equals("nick") || kl.equals("nickname") || kl.equals("nick_name"))
                                && v.length() >= 1 && v.length() <= 30 && v.indexOf(' ') != 0
                                && !v.startsWith("{") && !v.startsWith("http")) {
                            int sc = kl.equals("nick") ? 110 : 100;
                            if (sc > bestNickScore) { bestNickScore = sc; nick = v; }
                        } else if (kl.endsWith("nickname") && k.length() <= 14
                                && v.length() >= 1 && v.length() <= 30
                                && kl.indexOf("friend") < 0 && kl.indexOf("group") < 0
                                && !v.startsWith("{") && !v.startsWith("http")) {
                            if (90 > bestNickScore) { bestNickScore = 90; nick = v; }
                        }
                        if ((kl.equals("headpic") || kl.equals("avatarurl") || kl.equals("headimgurl")
                                || kl.equals("avatar") || kl.equals("headimg"))
                                && v.startsWith("http") && v.length() < 300) {
                            if (avatar == null || avatar.indexOf("qlogo") < 0) avatar = v;
                        }
                        if ((kl.equals("uin") || kl.equals("qq_uin") || kl.equals("accountuin"))
                                && v.matches("\\d{5,12}")) {
                            uin = v;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        if (nick == null || nick.length() == 0) {
            nick = uin != null ? "QQ听友" + uin.substring(uin.length() - Math.min(4, uin.length())) : "小宇宙听友";
        }
        if (avatar == null && uin != null) {
            avatar = "https://q.qlogo.cn/g?b=qq&nk=" + uin + "&s=640";
        }
        return new String[]{nick, avatar};
    }

    private static String readSmallFile(File f) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) != -1) bos.write(buf, 0, r);
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
        }
    }

    private static String unescapeXml(String s) {
        if (s == null) return null;
        return s.replace("&quot;", "\"").replace("&apos;", "'")
                .replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&");
    }

    // ==================== Bitmap loading ====================

    private static synchronized Bitmap loadBitmap(String url) {
        if (url == null || url.length() == 0) return null;
        if (IMG_CACHE.containsKey(url)) {
            Bitmap b = IMG_CACHE.get(url);
            if (b != null && !b.isRecycled()) return b;
        }
        // Reuse ReportUi.COVER_CACHE when available.
        try {
            Class<?> uiCls = Class.forName("aurabuyfix.ReportUi");
            Field cf = uiCls.getDeclaredField("COVER_CACHE");
            cf.setAccessible(true);
            Object cache = cf.get(null);
            if (cache instanceof LruCache) {
                Object o = ((LruCache) cache).get(url);
                if (o instanceof Bitmap && !((Bitmap) o).isRecycled()) {
                    IMG_CACHE.put(url, (Bitmap) o);
                    return (Bitmap) o;
                }
            }
        } catch (Throwable ignored) {}

        HttpURLConnection conn = null;
        InputStream in = null;
        try {
            URL u = new URL(url);
            conn = (HttpURLConnection) u.openConnection();
            conn.setConnectTimeout(3500);
            conn.setReadTimeout(3500);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0");
            conn.setRequestProperty("Referer", "https://y.qq.com/");
            in = conn.getInputStream();
            Bitmap bmp = BitmapFactory.decodeStream(in);
            if (bmp != null) {
                if (IMG_CACHE.size() > 40) IMG_CACHE.clear();
                IMG_CACHE.put(url, bmp);
                try {
                    Class<?> uiCls = Class.forName("aurabuyfix.ReportUi");
                    Field cf = uiCls.getDeclaredField("COVER_CACHE");
                    cf.setAccessible(true);
                    Object cache = cf.get(null);
                    if (cache instanceof LruCache) ((LruCache) cache).put(url, bmp);
                } catch (Throwable ignored) {}
            }
            return bmp;
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
            if (conn != null) conn.disconnect();
        }
    }

    private static String coverUrlOf(String artwork) {
        if (artwork == null) return null;
        String s = artwork.trim();
        if (s.startsWith("http://") || s.startsWith("https://")) return s;
        if (s.length() >= 8 && s.matches("[A-Za-z0-9]+")) {
            return "https://y.qq.com/music/photo_new/T002R300x300M000" + s + ".jpg";
        }
        return null;
    }

    // ==================== Canvas drawing ====================

    private static Typeface TF_BOLD = Typeface.create("sans-serif", Typeface.BOLD);
    private static Typeface TF_BLACK = Typeface.create("sans-serif-black", Typeface.BOLD);
    private static Typeface TF_REG = Typeface.create("sans-serif", Typeface.NORMAL);

    private static float R(float v) { return v * S; }

    private static Paint newPaint() {
        return new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
    }

    private static void setText(Paint p, float sizeRef, int color, Typeface tf, Paint.Align align) {
        p.reset();
        p.setAntiAlias(true);
        p.setFilterBitmap(true);
        p.setDither(true);
        p.setTextSize(R(sizeRef));
        p.setColor(color);
        p.setTypeface(tf);
        p.setTextAlign(align);
    }

    private static void drawGlassCard(Canvas c, Paint p, float l, float t, float r, float b, float radRef) {
        RectF rf = new RectF(R(l), R(t), R(r), R(b));
        p.reset();
        p.setAntiAlias(true);
        p.setStyle(Paint.Style.FILL);
        p.setShader(new LinearGradient(rf.left, rf.top, rf.right, rf.bottom,
                0x38FFFFFF, 0x1EFFFFFF, Shader.TileMode.CLAMP));
        c.drawRoundRect(rf, R(radRef), R(radRef), p);
        p.setShader(null);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(R(0.8f));
        p.setColor(0x4DFFFFFF);
        c.drawRoundRect(rf, R(radRef), R(radRef), p);
        p.setStyle(Paint.Style.FILL);
    }

    private static void drawFitText(Canvas c, Paint p, String text, float x, float baselineY, float maxWRef) {
        if (text == null) text = "";
        float maxW = R(maxWRef);
        String s = text;
        if (p.measureText(s) > maxW && maxW > 0) {
            int lo = 0, hi = s.length();
            while (lo < hi) {
                int mid = (lo + hi + 1) / 2;
                if (p.measureText(s.substring(0, mid) + "…") <= maxW) lo = mid;
                else hi = mid - 1;
            }
            s = s.substring(0, Math.max(0, lo)) + "…";
        }
        c.drawText(s, R(x), R(baselineY), p);
    }

    private static void drawFitRightText(Canvas c, Paint p, String text, float rightX, float baselineY, float maxWRef) {
        Paint.Align old = p.getTextAlign();
        p.setTextAlign(Paint.Align.RIGHT);
        drawFitText(c, p, text, rightX, baselineY, maxWRef);
        p.setTextAlign(old);
    }

    private static float centerBaseline(Paint p, float centerYRef) {
        Paint.FontMetrics fm = p.getFontMetrics();
        return R(centerYRef) - (fm.ascent + fm.descent) / 2f;
    }

    private static void drawBitmapCover(Canvas c, Paint p, Bitmap bmp, RectF dst, float radRef, String fallbackText) {
        c.save();
        Path clip = new Path();
        clip.addRoundRect(dst, R(radRef), R(radRef), Path.Direction.CW);
        c.clipPath(clip);
        if (bmp != null && !bmp.isRecycled()) {
            Rect src = centerCropSrc(bmp, dst.width(), dst.height());
            p.reset();
            p.setAntiAlias(true);
            p.setFilterBitmap(true);
            c.drawBitmap(bmp, src, dst, p);
        } else {
            p.reset();
            p.setAntiAlias(true);
            p.setShader(new LinearGradient(dst.left, dst.top, dst.right, dst.bottom,
                    0xFF6F8FD8, 0xFF355C9E, Shader.TileMode.CLAMP));
            c.drawRect(dst, p);
            p.setShader(null);
            if (fallbackText != null && fallbackText.length() > 0) {
                setText(p, Math.min(dst.width(), dst.height()) / S * 0.46f, 0xCCFFFFFF, TF_BOLD, Paint.Align.CENTER);
                String s = fallbackText.substring(0, 1);
                c.drawText(s, dst.centerX(), centerBaseline(p, dst.centerY() / S), p);
            }
        }
        c.restore();
    }

    private static void drawCircleBitmap(Canvas c, Paint p, Bitmap bmp, float cxRef, float cyRef, float radRef, String fallbackText) {
        RectF dst = new RectF(R(cxRef - radRef), R(cyRef - radRef), R(cxRef + radRef), R(cyRef + radRef));
        c.save();
        Path clip = new Path();
        clip.addCircle(dst.centerX(), dst.centerY(), dst.width() / 2f, Path.Direction.CW);
        c.clipPath(clip);
        if (bmp != null && !bmp.isRecycled()) {
            Rect src = centerCropSrc(bmp, dst.width(), dst.height());
            p.reset();
            p.setAntiAlias(true);
            p.setFilterBitmap(true);
            c.drawBitmap(bmp, src, dst, p);
        } else {
            p.reset();
            p.setAntiAlias(true);
            p.setShader(new LinearGradient(dst.left, dst.top, dst.right, dst.bottom,
                    0xFFE9F5FF, 0xFF7AB8F0, Shader.TileMode.CLAMP));
            c.drawRect(dst, p);
            p.setShader(null);
            if (fallbackText != null && fallbackText.length() > 0) {
                setText(p, radRef * 0.85f, 0xFF1B5E9E, TF_BOLD, Paint.Align.CENTER);
                c.drawText(fallbackText.substring(0, 1), dst.centerX(), centerBaseline(p, cyRef), p);
            }
        }
        c.restore();
    }

    private static Rect centerCropSrc(Bitmap bmp, float dw, float dh) {
        int bw = bmp.getWidth(), bh = bmp.getHeight();
        if (bw <= 0 || bh <= 0 || dw <= 0 || dh <= 0) return new Rect(0, 0, Math.max(1, bw), Math.max(1, bh));
        float scale = Math.max(dw / bw, dh / bh);
        int sw = Math.min(bw, Math.round(dw / scale));
        int sh = Math.min(bh, Math.round(dh / scale));
        int left = (bw - sw) / 2, top = (bh - sh) / 2;
        return new Rect(left, top, left + sw, top + sh);
    }

    private static String compactDur(int sec) {
        if (sec <= 0) return "0m";
        int h = sec / 3600;
        int m = (sec % 3600) / 60;
        if (h > 0) return m > 0 ? (h + "h " + m + "m") : (h + "h");
        if (m > 0) return m + "m";
        return sec + "s";
    }

    private static String durationZh(long sec) {
        if (sec < 60) return Math.max(0, sec) + " 秒";
        long h = sec / 3600, m = (sec % 3600) / 60;
        if (h == 0) return m + " 分";
        return m == 0 ? (h + " 小时") : (h + " 小时 " + m + " 分");
    }

    /** 模板 3「浅色极简」、模板 4「深色玻璃」以及勾选非全默认时的模块化自动顺排绘制 */
    private static Bitmap buildModularPoster(Context ctx, Object ctrl, PosterData d, int tplMode, boolean[] mods) {
        Bitmap b = Bitmap.createBitmap(PW, PH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        Paint p = newPaint();
        final boolean lightMin = tplMode == 3;
        if (lightMin) {
            c.drawColor(0xFFF7F5F0);
        } else if (tplMode == 1) {
            String[] pTheme = posterThemeColors(d.rangeMode, d.pillText);
            LinearGradient lg = new LinearGradient(0, 0, R(90), PH,
                    hexColor(pTheme[0]), hexColor(pTheme[1]), Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(480), R(60), R(520), (0x4A << 24) | (hexColor(pTheme[3]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(480), R(60), R(520), p); p.setShader(null);
            p.setShader(new RadialGradient(R(80), R(460), R(380), (0x30 << 24) | (hexColor(pTheme[4]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(80), R(460), R(380), p); p.setShader(null);
        } else if (tplMode == 2) {
            LinearGradient lg = new LinearGradient(0, 0, 0, PH, 0xFF0B1020, 0xFF120B24, Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(150), R(260), R(540), 0x4058E1FF, 0x0058E1FF, Shader.TileMode.CLAMP));
            c.drawCircle(R(150), R(260), R(540), p); p.setShader(null);
            p.setShader(new RadialGradient(R(470), R(430), R(560), 0x40B36BFF, 0x00B36BFF, Shader.TileMode.CLAMP));
            c.drawCircle(R(470), R(430), R(560), p); p.setShader(null);
        } else {
            LinearGradient lg = new LinearGradient(0, 0, R(140), PH, 0xFF1B2B45, 0xFF0B1324, Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(500), R(40), R(460), 0x664FA8FF, 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(500), R(40), R(460), p); p.setShader(null);
        }

        final int ink = lightMin ? 0xFF171717 : Color.WHITE;
        final int subInk = lightMin ? 0xFF66645F : 0xBFFFFFFF;
        final int lineCol = lightMin ? 0xFFDCD8CF : 0x24FFFFFF;
        final int accentCol = lightMin ? 0xFF171717 : (tplMode == 2 ? 0xFF7FE7FF : 0xFF9CC2FF);

        ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
        long dailySec = ex != null ? ex.dailyAvg : (d.totalSeconds > 0 ? d.totalSeconds / 30L : 0L);
        int artistCount = ex != null ? ex.artistCount : d.top3.size();
        int albumCount = ex != null ? ex.albumCount : 0;
        int newSongs = ex != null ? ex.newSongs : 0;
        int newArtists = ex != null ? ex.newArtists : 0;

        String[] prof = loadUserProfile(ctx);
        Bitmap avBmp = prof[1] != null && prof[1].length() > 0 ? loadBitmap(prof[1]) : null;
        drawCircleBitmap(c, p, avBmp, 50, 34, 18, prof[0]);
        setText(p, 15, ink, TF_BOLD, Paint.Align.LEFT);
        drawFitText(c, p, prof[0], 76, 31, 280);
        setText(p, 10, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, "MelodyMusic · 听歌报告", 76, 49, 280);

        String lbl = d.pillText != null && d.pillText.length() > 0 ? d.pillText : d.rangeLabel;
        setText(p, 11, ink, TF_BOLD, Paint.Align.CENTER);
        float pwRef = Math.min(110f, p.measureText(lbl) / S + 22f);
        float pillL = 576f - pwRef, pillT = 20f, pillB = 44f;
        if (lightMin) {
            p.reset(); p.setAntiAlias(true);
            p.setColor(Color.WHITE); p.setStyle(Paint.Style.FILL);
            c.drawRoundRect(new RectF(R(pillL), R(pillT), R(pillL + pwRef), R(pillB)), R(12), R(12), p);
            p.setStyle(Paint.Style.STROKE); p.setStrokeWidth(R(0.8f)); p.setColor(lineCol);
            c.drawRoundRect(new RectF(R(pillL), R(pillT), R(pillL + pwRef), R(pillB)), R(12), R(12), p);
        } else {
            drawGlassCard(c, p, pillL, pillT, pillL + pwRef, pillB, 12);
        }
        setText(p, 11, lightMin ? ink : Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        setText(p, 11, lightMin ? ink : Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        p.setTextAlign(Paint.Align.CENTER);
        c.drawText(lbl, R((pillL + pillL + pwRef) / 2f), R((pillT + pillB) / 2f) - (p.getFontMetrics().ascent + p.getFontMetrics().descent) / 2f, p);

        setText(p, 11, subInk, TF_REG, Paint.Align.LEFT);
        p.setLetterSpacing(0.14f);
        drawFitText(c, p, d.eyebrow, 32, 76, 540);
        p.setLetterSpacing(0f);

        float bigSz = d.bigText.length() >= 6 ? 54f : 72f;
        setText(p, bigSz, lightMin ? ink : accentCol, TF_BLACK, Paint.Align.LEFT);
        drawFitText(c, p, d.bigText, 28, 150, 552);

        setText(p, 11, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, d.subTitle, 32, 174, 380);
        setText(p, 11, subInk, TF_REG, Paint.Align.RIGHT);
        drawFitRightText(c, p, d.dateRight, 588, 174, 180);

        final float[] natH = {116f, 108f, 68f, 68f, 138f, 64f, 62f, 64f};
        final float gap = 8f, bottomLimit = 1024f, startY = 192f;
        int enabledCount = 0;
        float natSum = 0f;
        for (int i = 0; i < 8; i++) {
            if (mods[i]) { enabledCount++; natSum += natH[i]; }
        }
        float avail = bottomLimit - startY - Math.max(0, enabledCount - 1) * gap;
        float k = natSum > 0 ? Math.min(1f, avail / natSum) : 1f;
        float[] cy = {startY};
        String topLabel = d.topListTag != null && d.topListTag.length() > 0 ? d.topListTag : "最常听";

        for (int m = 0; m < 8; m++) {
            if (!mods[m]) continue;
            float h = natH[m] * k;
            float fs = Math.max(0.80f, Math.min(1f, k));
            float top = cy[0];

            if (lightMin) {
                p.reset(); p.setAntiAlias(true);
                p.setColor(lineCol); p.setStyle(Paint.Style.FILL);
                c.drawRect(R(32), R(top), R(588), R(top) + Math.max(1f, R(0.7f)), p);
            } else {
                drawGlassCard(c, p, 32, top, 588, top + h, 16);
            }

            if (m == 0) {
                setText(p, 10f * fs, lightMin ? subInk : accentCol, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, d.personaCode, 48, top + h * 0.22f, 520);
                setText(p, 15.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, d.personaTitle, 48, top + h * 0.49f, 520);
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, d.personaDesc != null ? d.personaDesc : "", 48, top + h * 0.70f, 520);
                String[] tags = d.tags;
                float tx = 48f;
                for (int i = 0; i < 3 && tags != null && tags[i] != null && tags[i].length() > 0; i++) {
                    String tg = tags[i];
                    setText(p, 8.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    float tw = Math.min(150f, p.measureText(tg) / S + 18f);
                    p.setStyle(Paint.Style.FILL); p.setColor(lineCol);
                    c.drawRoundRect(new RectF(R(tx), R(top + h * 0.77f), R(tx + tw), R(top + h * 0.95f)), R(9), R(9), p);
                    setText(p, 8.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, tg, tx + 9f, top + h * 0.895f, tw - 14f);
                    tx += tw + 8f;
                }
            } else if (m == 1) {
                String[] labels = {"听歌时长", "播放次数", "歌曲数量", topLabel};
                String[] vals = {compactDur((int) d.totalSeconds), String.valueOf(d.totalPlays), String.valueOf(d.uniqueSongs),
                        (d.topGenre != null && d.topGenre.length() > 0 ? d.topGenre : "—")};
                for (int i = 0; i < 4; i++) {
                    float colX = (i % 2 == 0) ? 48f : 326f;
                    float rowY = top + (i < 2 ? h * 0.22f : h * 0.64f);
                    setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, labels[i], colX, rowY, 230);
                    setText(p, 13.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, vals[i], colX, rowY + h * 0.21f, 230);
                }
            } else if (m == 2) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "最常听歌曲", 48, top + h * 0.28f, 500);
                if (d.topSong != null) {
                    setText(p, 13f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, d.topSong.title != null ? d.topSong.title : "—", 48, top + h * 0.63f, 500);
                    setText(p, 10f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, d.topSong.artist != null ? d.topSong.artist : "", 48, top + h * 0.88f, 500);
                } else {
                    setText(p, 11f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, "暂无歌曲记录", 48, top + h * 0.68f, 500);
                }
            } else if (m == 3) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "最爱歌手", 48, top + h * 0.28f, 500);
                if (d.topArtist != null) {
                    setText(p, 13f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, d.topArtist.name, 48, top + h * 0.68f, 330);
                    setText(p, 10.5f * fs, subInk, TF_REG, Paint.Align.RIGHT);
                    drawFitRightText(c, p, d.topArtist.plays + " 次 · " + durationZh(d.topArtist.seconds), 572, top + h * 0.68f, 210);
                } else {
                    setText(p, 11f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, "暂无歌手记录", 48, top + h * 0.68f, 500);
                }
            } else if (m == 4) {
                setText(p, 10f * fs, subInk, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, "TOP3 歌手榜", 48, top + h * 0.21f, 500);
                for (int i = 0; i < 3; i++) {
                    float ry = top + h * (0.42f + i * 0.20f);
                    TopArtist ta = i < d.top3.size() ? d.top3.get(i) : null;
                    setText(p, 11f * fs, accentCol, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, String.valueOf(i + 1), 50, ry, 20);
                    setText(p, 11.5f * fs, ta != null ? ink : subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, ta != null ? ta.name : "—", 74, ry, 390);
                    if (ta != null) {
                        setText(p, 10f * fs, subInk, TF_REG, Paint.Align.RIGHT);
                        drawFitRightText(c, p, ta.plays + " 次", 572, ry, 90);
                    }
                }
            } else if (m == 5) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "本期新发现", 48, top + h * 0.32f, 500);
                setText(p, 13.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, newSongs + " 首新歌  ·  " + newArtists + " 位新歌手", 48, top + h * 0.76f, 500);
            } else if (m == 6) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "累计歌手", 48, top + h * 0.32f, 220);
                drawFitText(c, p, "累计专辑", 326, top + h * 0.32f, 220);
                setText(p, 14.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, artistCount + " 位", 48, top + h * 0.80f, 220);
                drawFitText(c, p, albumCount + " 张", 326, top + h * 0.80f, 220);
            } else if (m == 7) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "日均听歌时长", 48, top + h * 0.32f, 500);
                setText(p, 14f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, durationZh(dailySec), 48, top + h * 0.78f, 500);
            }
            cy[0] = top + h + gap;
        }

        setText(p, 9.5f, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, "MelodyMusic · 本机听歌记录", 32, 1048, 380);
        setText(p, 9.5f, subInk, TF_REG, Paint.Align.RIGHT);
        drawFitRightText(c, p, TPL_NAMES[tplMode], 588, 1048, 180);
        return b;
    }

    private static Bitmap buildPoster(Context ctx, Object ctrl) {
        PosterData d = collectData(ctx, ctrl);
        int curTpl = posterTemplateMode();
        boolean[] curMods = readModules();
        if (curTpl == 3 || curTpl == 4 || !allModulesDefault(curMods)) {
            return buildModularPoster(ctx, ctrl, d, curTpl, curMods);
        }
        String[] prof = loadUserProfile(ctx);

        String coverUrl = d.topSong != null ? coverUrlOf(d.topSong.artwork) : null;
        Bitmap topCoverBmp = coverUrl != null ? loadBitmap(coverUrl) : null;
        Bitmap topArtistBmp = d.topArtist != null ? loadBitmap(d.topArtist.avatarUrl) : null;
        ArrayList<Bitmap> top3Bmps = new ArrayList<Bitmap>();
        for (int i = 0; i < d.top3.size(); i++) {
            top3Bmps.add(loadBitmap(d.top3.get(i).avatarUrl));
        }
        Bitmap userAvBmp = loadBitmap(prof[1]);

        Bitmap bmp = Bitmap.createBitmap(PW, PH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        Paint p = newPaint();

        // 1. Background (Item #6 templates: 0 classic, 1 upstream period palettes, 2 dark aurora)
        final int tplMode = posterTemplateMode();
        final String[] pTheme = posterThemeColors(d.rangeMode, d.pillText);
        final int heroAccent = tplMode == 1 ? hexColor(pTheme[4]) : 0xFFF6FBFF;
        p.reset();
        if (tplMode == 1) {
            p.setShader(new LinearGradient(0, 0, R(90), PH,
                    new int[]{hexColor(pTheme[0]), hexColor(pTheme[1]), hexColor(pTheme[2])},
                    new float[]{0f, 0.46f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, PW, PH, p);
            p.setShader(null);
            p.setShader(new RadialGradient(R(480), R(60), R(520), (0x4A << 24) | (hexColor(pTheme[3]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(480), R(60), R(520), p);
            p.setShader(new RadialGradient(R(80), R(460), R(380), (0x30 << 24) | (hexColor(pTheme[4]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(80), R(460), R(380), p);
            p.setShader(null);
        } else if (tplMode == 2) {
            p.setShader(new LinearGradient(0, 0, PW, PH,
                    new int[]{0xFF101321, 0xFF1A1F36, 0xFF090A10},
                    new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, PW, PH, p);
            p.setShader(null);
            p.setShader(new RadialGradient(R(500), R(40), R(460), 0x664FA8FF, 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(500), R(40), R(460), p);
            p.setShader(new RadialGradient(R(90), R(520), R(440), 0x555B7CF2, 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(90), R(520), R(440), p);
            p.setShader(null);
        } else {
            p.setShader(new LinearGradient(0, 0, R(140), PH,
                    new int[]{0xFF6EC5F3, 0xFF3D95D6, 0xFF1C63A9, 0xFF0A2445},
                    new float[]{0f, 0.32f, 0.66f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, PW, PH, p);
            p.setShader(null);
            p.setShader(new RadialGradient(R(520), R(40), R(520), 0x5EBAF0FF, 0x00BAF0FF, Shader.TileMode.CLAMP));
            c.drawCircle(R(520), R(40), R(520), p);
            p.setShader(new RadialGradient(R(80), R(420), R(380), 0x3068D0FF, 0x0068D0FF, Shader.TileMode.CLAMP));
            c.drawCircle(R(80), R(420), R(380), p);
            p.setShader(null);
        }

        // Subtle starlight dust
        Random rnd = new Random(202612L);
        p.setStyle(Paint.Style.FILL);
        for (int i = 0; i < 55; i++) {
            float x = rnd.nextFloat() * 608f;
            float y = rnd.nextFloat() * 1020f;
            float r = (1.0f + rnd.nextFloat() * 2.0f);
            p.setColor(((int) (40 + rnd.nextInt(80)) << 24) | 0x00FFFFFF);
            c.drawCircle(R(x), R(y), R(r), p);
        }

        // 2. Header
        drawCircleBitmap(c, p, userAvBmp, 58, 50, 24, prof[0]);
        setText(p, 21, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
        p.setShadowLayer(R(2.5f), 0, R(1f), 0x330B2B52);
        drawFitText(c, p, prof[0], 96, 47, 320);
        p.setShadowLayer(0, 0, 0, 0);
        setText(p, 12, 0xB8FFFFFF, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, "MelodyMusic · 听歌报告", 96, 70, 340);

        RectF pill = new RectF(R(512), R(35), R(576), R(67));
        p.reset();
        p.setAntiAlias(true);
        p.setColor(0x38FFFFFF);
        c.drawRoundRect(pill, R(16), R(16), p);
        setText(p, 13, Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        c.drawText(d.pillText, pill.centerX(), centerBaseline(p, 51), p);

        // 3. Eyebrow + big period number
        setText(p, 12, 0xC2FFFFFF, TF_REG, Paint.Align.LEFT);
        p.setLetterSpacing(0.18f);
        c.drawText(d.eyebrow, R(32), R(107), p);
        p.setLetterSpacing(0f);

        float heroSz = d.bigText.length() > 2 ? (tplMode == 1 ? 104 : 116) : (tplMode == 1 ? 144 : 156);
        setText(p, heroSz, heroAccent, TF_BLACK, Paint.Align.LEFT);
        p.setShadowLayer(R(6f), 0, R(2.5f), 0x2E0B2B52);
        c.drawText(d.bigText, R(28), R(256), p);
        p.setShadowLayer(0, 0, 0, 0);

        setText(p, 18, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
        drawFitText(c, p, d.subTitle, 32, 316, 380);
        setText(p, 14, 0xD6FFFFFF, TF_REG, Paint.Align.RIGHT);
        drawFitRightText(c, p, d.dateRight, 576, 316, 170);

        // 4. Music persona card
        drawGlassCard(c, p, 30, 336, 578, 674, 26);
        setText(p, 11, 0xC7FFFFFF, TF_REG, Paint.Align.LEFT);
        p.setLetterSpacing(0.15f);
        c.drawText("MUSIC PERSONA · " + d.pillText, R(48), R(371), p);
        p.setLetterSpacing(0f);

        setText(p, 52, Color.WHITE, TF_BLACK, Paint.Align.LEFT);
        String code = d.personaCode;
        c.drawText(code, R(48), R(432), p);
        float codeWRef = p.measureText(code) / S;

        float titleSize = 21f;
        setText(p, titleSize, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
        String titleTxt = "· " + d.personaTitle;
        while (codeWRef + 14 + p.measureText(titleTxt) / S > 378 && titleSize > 15f) {
            titleSize -= 1f;
            setText(p, titleSize, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
        }
        c.drawText(titleTxt, R(48 + codeWRef + 12), R(428), p);

        // Vinyl record with cover label
        drawVinyl(c, p, 497, 412, 62, topCoverBmp);

        setText(p, 13, 0xDCFFFFFF, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, d.personaDesc, 48, 464, 378);

        // 3 persona tags
        float[] px = {48f, 222.7f, 397.4f};
        float pwRef = 162.6f;
        for (int i = 0; i < 3; i++) {
            RectF pr = new RectF(R(px[i]), R(490), R(px[i] + pwRef), R(518));
            p.reset();
            p.setAntiAlias(true);
            p.setColor(0x34FFFFFF);
            c.drawRoundRect(pr, R(14), R(14), p);
            p.setStrokeWidth(R(0.6f));
            p.setStyle(Paint.Style.STROKE);
            p.setColor(0x3DFFFFFF);
            c.drawRoundRect(pr, R(14), R(14), p);
            p.setStyle(Paint.Style.FILL);
            setText(p, 11.5f, Color.WHITE, TF_BOLD, Paint.Align.CENTER);
            c.drawText(d.tags[i], pr.centerX(), centerBaseline(p, 504), p);
        }

        // Stats inner panel
        RectF inner = new RectF(R(46), R(532), R(562), R(660));
        p.reset();
        p.setAntiAlias(true);
        p.setColor(0x22FFFFFF);
        c.drawRoundRect(inner, R(18), R(18), p);

        String activeLabel = (d.rangeMode == 1 ? "今日" : d.rangeMode == 2 ? "近7天" : "年度") + "活跃时刻";
        String[] labels = {"听歌时长", "播放次数", "歌曲数量", activeLabel};
        String[] values = {
                durationZh(d.totalSeconds),
                d.totalPlays + " 次",
                d.uniqueSongs + " 首",
                d.activeTime
        };
        float[][] pos = {
                {64, 557, 582}, {304, 557, 582}, {64, 613, 639}, {304, 613, 639}
        };
        for (int i = 0; i < 4; i++) {
            setText(p, 11, 0xBFFFFFFF, TF_REG, Paint.Align.LEFT);
            drawFitText(c, p, labels[i], pos[i][0], pos[i][1], 235);
            setText(p, 19, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
            drawFitText(c, p, values[i], pos[i][0], pos[i][2], 235);
        }

        // 5. Two middle cards: top song & top artist
        String periodShort = d.rangeMode == 1 ? "今日" : d.rangeMode == 2 ? "本周" : "今年";
        drawGlassCard(c, p, 30, 690, 303, 812, 22);
        setText(p, 12, 0xC4FFFFFF, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, periodShort + "最常听", 46, 715, 230);

        drawBitmapCover(c, p, topCoverBmp, new RectF(R(46), R(726), R(100), R(780)), 12,
                d.topSong != null ? d.topSong.title : "♪");
        if (d.topSong != null) {
            setText(p, 14.5f, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
            drawFitText(c, p, d.topSong.title, 111, 750, 176);
            setText(p, 11, 0xBEFFFFFF, TF_REG, Paint.Align.LEFT);
            drawFitText(c, p, d.topSong.artist, 111, 772, 176);
        } else {
            setText(p, 14, 0xCCFFFFFF, TF_REG, Paint.Align.LEFT);
            drawFitText(c, p, "暂无歌曲记录", 111, 758, 176);
        }

        drawGlassCard(c, p, 317, 690, 578, 812, 22);
        setText(p, 12, 0xC4FFFFFF, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, periodShort + "歌手", 334, 715, 225);

        drawBitmapCover(c, p, topArtistBmp, new RectF(R(334), R(726), R(388), R(780)), 12,
                d.topArtist != null ? d.topArtist.name : "音");
        if (d.topArtist != null) {
            setText(p, 14.5f, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
            drawFitText(c, p, d.topArtist.name, 398, 750, 164);
            setText(p, 10.5f, 0xC2FFFFFF, TF_REG, Paint.Align.LEFT);
            drawFitText(c, p, d.topArtist.plays + " 次播放 · " + compactDur(d.topArtist.seconds), 398, 772, 164);
        } else {
            setText(p, 14, 0xCCFFFFFF, TF_REG, Paint.Align.LEFT);
            drawFitText(c, p, "暂无歌手记录", 398, 758, 164);
        }

        // 6. TOP 3 artist chart card
        drawGlassCard(c, p, 30, 828, 578, 1018, 24);
        setText(p, 13.5f, 0xE6FFFFFF, TF_BOLD, Paint.Align.LEFT);
        drawFitText(c, p, d.topListTag + " 最爱歌手榜", 46, 856, 390);
        setText(p, 11, 0xB8FFFFFF, TF_REG, Paint.Align.RIGHT);
        p.setLetterSpacing(0.12f);
        c.drawText("TOP 3", R(560), R(856), p);
        p.setLetterSpacing(0f);

        if (d.top3.isEmpty()) {
            setText(p, 13, 0xB0FFFFFF, TF_REG, Paint.Align.CENTER);
            c.drawText("多播放几首歌，这里会出现你的挚爱歌手榜", R(304), centerBaseline(p, 925), p);
        } else {
            for (int i = 0; i < 3; i++) {
                float cy = 896 + i * 39;
                TopArtist a = i < d.top3.size() ? d.top3.get(i) : null;
                Bitmap ab = i < top3Bmps.size() ? top3Bmps.get(i) : null;

                setText(p, 14, i == 0 ? Color.WHITE : 0xC4FFFFFF, TF_BOLD, Paint.Align.LEFT);
                c.drawText("0" + (i + 1), R(46), R(cy + 5), p);

                if (a != null) {
                    drawCircleBitmap(c, p, ab, 93, cy, 15, a.name);
                    setText(p, 13.5f, Color.WHITE, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, a.name, 120, cy + 5, 265);
                    setText(p, 11, 0xC8FFFFFF, TF_REG, Paint.Align.RIGHT);
                    drawFitRightText(c, p, a.plays + " 次 · " + compactDur(a.seconds), 560, cy + 5, 180);
                } else {
                    setText(p, 13, 0x80FFFFFF, TF_REG, Paint.Align.LEFT);
                    c.drawText("—", R(120), R(cy + 5), p);
                }

                if (i < 2) {
                    p.reset();
                    p.setAntiAlias(true);
                    p.setColor(0x20FFFFFF);
                    c.drawRect(R(46), R(cy + 20), R(560), R(cy + 20) + 1f, p);
                }
            }
        }

        // 7. Footer
        setText(p, 14, 0xE8FFFFFF, TF_BOLD, Paint.Align.LEFT);
        String brand = "MelodyMusic";
        c.drawText(brand, R(32), R(1048), p);
        float bwRef = p.measureText(brand) / S;
        setText(p, 12, 0xAAFFFFFF, TF_REG, Paint.Align.LEFT);
        c.drawText("· 听歌回顾", R(32 + bwRef + 6), R(1048), p);
        setText(p, 11, 0xA8FFFFFF, TF_REG, Paint.Align.RIGHT);
        c.drawText("本机听歌记录 · 全音源聚合", R(576), R(1048), p);

        return bmp;
    }

    private static void drawVinyl(Canvas c, Paint p, float cxRef, float cyRef, float radRef, Bitmap labelBmp) {
        float cx = R(cxRef), cy = R(cyRef), r = R(radRef);
        // Soft drop shadow / halo
        p.reset();
        p.setAntiAlias(true);
        p.setColor(0x55051022);
        c.drawCircle(cx, cy + R(5), r * 1.03f, p);

        // Disc body with sheen gradient
        p.setShader(new LinearGradient(cx - r, cy - r, cx + r, cy + r,
                new int[]{0xFF232A38, 0xFF10141D, 0xFF1B2230, 0xFF0C1018},
                new float[]{0f, 0.38f, 0.65f, 1f}, Shader.TileMode.CLAMP));
        c.drawCircle(cx, cy, r, p);
        p.setShader(null);

        // Concentric vinyl grooves
        p.setStyle(Paint.Style.STROKE);
        for (int i = 0; i < 11; i++) {
            float rr = r * (0.43f + i * 0.05f);
            p.setStrokeWidth(R(0.55f));
            p.setColor(i % 2 == 0 ? 0x2EFFFFFF : 0x1AFFFFFF);
            c.drawCircle(cx, cy, rr, p);
        }
        p.setStyle(Paint.Style.FILL);

        // Center label with cover art
        drawCircleBitmap(c, p, labelBmp, cxRef, cyRef, radRef * 0.39f, null);

        // Label ring & spindle hole
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(R(1.4f));
        p.setColor(0xFF10141D);
        c.drawCircle(cx, cy, R(radRef * 0.395f), p);
        p.setStyle(Paint.Style.FILL);

        p.setColor(0xFFDFF1FF);
        c.drawCircle(cx, cy, R(3.4f), p);

        // Outer rim highlight
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(R(1f));
        p.setColor(0x4AFFFFFF);
        c.drawCircle(cx, cy, r - 0.5f, p);
        p.setStyle(Paint.Style.FILL);
    }

    // ==================== Save to album & share ====================

    private static Object[] saveToAlbum(Context ctx, Bitmap bmp) {
        String name = "AliveSmusic_Poster_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(Calendar.getInstance().getTime()) + ".png";
        Uri uri = null;
        File file = null;
        try {
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.Images.Media.DISPLAY_NAME, name);
            cv.put(MediaStore.Images.Media.MIME_TYPE, "image/png");
            cv.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/AliveSmusic");
            cv.put(MediaStore.Images.Media.IS_PENDING, 1);
            Uri base = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY);
            uri = ctx.getContentResolver().insert(base, cv);
            if (uri != null) {
                OutputStream os = ctx.getContentResolver().openOutputStream(uri, "w");
                if (os != null) {
                    try {
                        bmp.compress(Bitmap.CompressFormat.PNG, 100, os);
                        os.flush();
                    } finally {
                        os.close();
                    }
                }
                ContentValues done = new ContentValues();
                done.put(MediaStore.Images.Media.IS_PENDING, 0);
                ctx.getContentResolver().update(uri, done, null, null);
            }
        } catch (Throwable t) {
            uri = null;
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }

        if (uri == null) {
            try {
                File dir = ctx.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
                if (dir == null) dir = ctx.getFilesDir();
                File sub = new File(dir, "AliveSmusic");
                if (!sub.exists()) sub.mkdirs();
                file = new File(sub, name);
                FileOutputStream fos = new FileOutputStream(file);
                try {
                    bmp.compress(Bitmap.CompressFormat.PNG, 100, fos);
                    fos.flush();
                } finally {
                    fos.close();
                }
            } catch (Throwable t) {
                file = null;
            }
        }
        return new Object[]{uri, file};
    }

    private static void sharePoster(Activity act, Uri uri, Bitmap bmp) {
        if (act == null || act.isFinishing() || act.isDestroyed()) return;
        if (uri == null) {
            toast(act, "图片已保存在应用目录，请从相册分享");
            return;
        }
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("image/png");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            Intent chooser = Intent.createChooser(send, "分享听歌海报");
            act.startActivity(chooser);
        } catch (Throwable t) {
            toast(act, "分享失败，图片已保存到相册");
        }
    }

    private static void showPreviewDialog(final Activity act, final Bitmap bmp, final Uri uri, final File file) {
        if (act == null || act.isFinishing() || act.isDestroyed()) return;
        try {
            if (sDialog != null) {
                try { sDialog.dismiss(); } catch (Throwable ignored) {}
            }
            final Dialog dlg = new Dialog(act);
            sDialog = dlg;

            int screenW = act.getResources().getDisplayMetrics().widthPixels;
            int screenH = act.getResources().getDisplayMetrics().heightPixels;
            int density = Math.round(act.getResources().getDisplayMetrics().density);
            int pad = 18 * density;
            int boxW = (int) (screenW * 0.88f);
            int imgW = boxW - pad * 2;
            int imgH = (int) Math.min((long) imgW * PH / PW, (long) (screenH * 0.36f));

            LinearLayout root = new LinearLayout(act);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(pad, pad, pad, pad - 4);
            android.graphics.drawable.GradientDrawable rbg = new android.graphics.drawable.GradientDrawable();
            rbg.setColor(0xFF12233D);
            rbg.setCornerRadius(26 * density);
            root.setBackground(rbg);

            TextView title = new TextView(act);
            title.setText("听歌报告海报");
            title.setTextColor(Color.WHITE);
            title.setTextSize(18f);
            title.setTypeface(TF_BOLD);
            root.addView(title, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            TextView sub = new TextView(act);
            sub.setText(uri != null ? "已保存到相册（Pictures/AliveSmusic）" : (file != null ? "已保存到应用目录" : "预览"));
            sub.setTextColor(0xA9C9E8FF);
            sub.setTextSize(12f);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.setMargins(0, 6 * density, 0, 12 * density);
            root.addView(sub, slp);

            ImageView iv = new ImageView(act);
            iv.setImageBitmap(bmp);
            iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
            android.graphics.drawable.GradientDrawable ibg = new android.graphics.drawable.GradientDrawable();
            ibg.setColor(0xFF0A1A33);
            ibg.setCornerRadius(16 * density);
            iv.setBackground(ibg);
            root.addView(iv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, imgH));

            View bTpl = makeDialogBtn(act, "切换模板（当前：" + TPL_NAMES[posterTemplateMode()] + "）", false);
            LinearLayout.LayoutParams btlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 42 * density);
            btlp.setMargins(0, 14 * density, 0, 0);
            root.addView(bTpl, btlp);
            bTpl.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { cycleTemplateAndRegenerate(act); }
            });

            LinearLayout btnRow = new LinearLayout(act);
            btnRow.setOrientation(LinearLayout.HORIZONTAL);
            btnRow.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams brlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            brlp.setMargins(0, 14 * density, 0, 0);
            root.addView(btnRow, brlp);

            View bSave = makeDialogBtn(act, "保存相册", false);
            LinearLayout.LayoutParams blp1 = new LinearLayout.LayoutParams(0, 44 * density, 1f);
            blp1.setMargins(0, 0, 8 * density, 0);
            btnRow.addView(bSave, blp1);
            bSave.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (sLastSavedUri != null) toast(act, "已保存在相册 Pictures/AliveSmusic");
                    else toast(act, file != null ? "已保存：" + file.getAbsolutePath() : "已生成");
                }
            });

            View bShare = makeDialogBtn(act, "分享海报", true);
            LinearLayout.LayoutParams blp2 = new LinearLayout.LayoutParams(0, 44 * density, 1f);
            blp2.setMargins(4 * density, 0, 4 * density, 0);
            btnRow.addView(bShare, blp2);
            bShare.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { sharePoster(act, sLastSavedUri, bmp); }
            });

            View bClose = makeDialogBtn(act, "关闭", false);
            LinearLayout.LayoutParams blp3 = new LinearLayout.LayoutParams(0, 44 * density, 1f);
            blp3.setMargins(8 * density, 0, 0, 0);
            btnRow.addView(bClose, blp3);
            bClose.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { try { dlg.dismiss(); } catch (Throwable ignored) {} }
            });

            TextView modTitle = new TextView(act);
            modTitle.setText("海报模块（勾选自动顺排，不勾不占版面）");
            modTitle.setTextSize(12f);
            modTitle.setTextColor(0xB8FFFFFF);
            LinearLayout.LayoutParams mtLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            mtLp.setMargins(0, 10 * density, 0, 4 * density);
            root.addView(modTitle, mtLp);

            boolean[] modStates = readModules();
            for (int rowIdx = 0; rowIdx < 2; rowIdx++) {
                LinearLayout chipRow = new LinearLayout(act);
                chipRow.setOrientation(LinearLayout.HORIZONTAL);
                for (int col = 0; col < 4; col++) {
                    final int modIdx = rowIdx * 4 + col;
                    TextView chip = new TextView(act);
                    chip.setText(MOD_NAMES[modIdx]);
                    chip.setTextSize(11f);
                    chip.setGravity(Gravity.CENTER);
                    styleModChip(chip, modStates[modIdx]);
                    chip.setOnClickListener(new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            if (v instanceof TextView) regeneratePosterWithModules(act, modIdx, (TextView) v);
                        }
                    });
                    LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, (int) (32 * density), 1f);
                    cLp.setMargins((int) (3 * density), (int) (2.5f * density), (int) (3 * density), (int) (2.5f * density));
                    chipRow.addView(chip, cLp);
                }
                root.addView(chipRow, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }

            LinearLayout chRow = new LinearLayout(act);
            chRow.setOrientation(LinearLayout.HORIZONTAL);
            String[] chNames = {"QQ好友", "QQ空间", "微信好友", "朋友圈"};
            for (int ci = 0; ci < chNames.length; ci++) {
                final int kind = ci;
                View bCh = makeDialogBtn(act, chNames[ci], false);
                bCh.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        try {
                            if (kind == 0 && sLastSavedUri != null) {
                                shareToPkg(act, sLastSavedUri, "com.tencent.mobileqq");
                            } else {
                                sharePoster(act, sLastSavedUri, bmp);
                            }
                        } catch (Throwable t) {
                            try { sharePoster(act, sLastSavedUri, bmp); } catch (Throwable ignored) {}
                        }
                    }
                });
                LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(0, (int) (38 * density), 1f);
                chLp.setMargins((int) (3 * density), (int) (8 * density), (int) (3 * density), 0);
                chRow.addView(bCh, chLp);
            }
            root.addView(chRow, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            android.widget.ScrollView sv = new android.widget.ScrollView(act);
            sv.setVerticalScrollBarEnabled(false);
            sv.addView(root);
            dlg.setContentView(sv);
            Window w = dlg.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
                w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
                WindowManager.LayoutParams wa = w.getAttributes();
                wa.width = boxW;
                wa.height = WindowManager.LayoutParams.WRAP_CONTENT;
                wa.dimAmount = 0.65f;
                w.setAttributes(wa);
            }
            dlg.show();
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
            toast(act, "海报已生成并保存到相册");
        }
    }

    private static View makeDialogBtn(Context ctx, String text, boolean primary) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setGravity(Gravity.CENTER);
        tv.setTextSize(14f);
        tv.setTypeface(TF_BOLD);
        tv.setTextColor(primary ? Color.WHITE : 0xE4F0FAFF);
        android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable(
                android.graphics.drawable.GradientDrawable.Orientation.TL_BR,
                primary ? new int[]{0xFF4FA8FF, 0xFF6C7CF2} : new int[]{0x26FFFFFF, 0x1EFFFFFF});
        bg.setCornerRadius(22 * Math.round(ctx.getResources().getDisplayMetrics().density));
        if (!primary) bg.setStroke(Math.max(1, Math.round(ctx.getResources().getDisplayMetrics().density)), 0x3DFFFFFF);
        tv.setBackground(bg);
        return tv;
    }

    // ==================== Reflection helpers ====================

    private static Object getField(Object obj, String name) throws Exception {
        Field f = findField(obj.getClass(), name);
        f.setAccessible(true);
        return f.get(obj);
    }

    private static Field findField(Class<?> cls, String name) throws NoSuchFieldException {
        Class<?> c = cls;
        while (c != null) {
            try { return c.getDeclaredField(name); } catch (NoSuchFieldException ignored) {}
            c = c.getSuperclass();
        }
        throw new NoSuchFieldException(name);
    }

    private static int intField(Object obj, String name, int def) {
        try {
            Object v = getField(obj, name);
            if (v instanceof Number) return ((Number) v).intValue();
        } catch (Throwable ignored) {}
        return def;
    }

    private static long longField(Object obj, String name, long def) {
        try {
            Object v = getField(obj, name);
            if (v instanceof Number) return ((Number) v).longValue();
        } catch (Throwable ignored) {}
        return def;
    }

    private static String strField(Object obj, String name, String def) {
        try {
            Object v = getField(obj, name);
            if (v instanceof String) return (String) v;
        } catch (Throwable ignored) {}
        return def;
    }

    private static int clampInt(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }
}
