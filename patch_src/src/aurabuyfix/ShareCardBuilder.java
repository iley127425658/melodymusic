package aurabuyfix;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * M4 单模块分享小图：时长与日均卡、最爱单曲榜卡、最爱歌手榜卡（4:5）。
 * 生成后复用现有海报预览弹窗（含保存相册、QQ 直连与微信/系统分享）。
 */
public final class ShareCardBuilder {
    private static final int TAG_MINI_BTN = 0x51F40001;
    private static final String[] KINDS = {"duration", "songs", "artists"};
    private static final String[] KIND_TITLES = {"时长与日均", "最爱单曲榜", "最爱歌手榜"};
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private ShareCardBuilder() {
    }

    public static void attachButtons(final Object ctrl, ViewGroup content, final int accent) {
        try {
            if (content == null || ctrl == null) return;
            TextView singerHeader = findTextViewExact(content, "常听歌手");
            if (singerHeader != null) placeMiniButton(singerHeader, ctrl, "artists", accent);
            TextView durLabel = findTextViewContains(content, "时长");
            if (durLabel != null) placeMiniButton(durLabel, ctrl, "duration", accent);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static void placeMiniButton(View labelView, final Object ctrl, final String kind, int accent) {
        try {
            if (labelView == null || !(labelView.getParent() instanceof ViewGroup)) return;
            final ViewGroup parent = (ViewGroup) labelView.getParent();
            if (parent.getTag(TAG_MINI_BTN) != null) return;
            Context ctx = labelView.getContext();
            final float dens = ctx.getResources().getDisplayMetrics().density;
            FrameLayout btn = new FrameLayout(ctx);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(14 * dens);
            bg.setColor((0x18 << 24) | (accent & 0xFFFFFF));
            btn.setBackground(bg);
            ShareGlyphView glyph = new ShareGlyphView(ctx, accent);
            btn.addView(glyph, new FrameLayout.LayoutParams((int) (16 * dens), (int) (16 * dens), Gravity.CENTER));
            btn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { exportCard(ctrl, kind); }
            });
            parent.setTag(TAG_MINI_BTN, Boolean.TRUE);
            if (parent instanceof FrameLayout) {
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams((int) (28 * dens), (int) (28 * dens), Gravity.RIGHT | Gravity.CENTER_VERTICAL);
                lp.rightMargin = (int) (6 * dens);
                parent.addView(btn, lp);
            } else if (parent instanceof LinearLayout && ((LinearLayout) parent).getOrientation() == LinearLayout.HORIZONTAL) {
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams((int) (26 * dens), (int) (26 * dens));
                lp.leftMargin = (int) (8 * dens);
                lp.gravity = Gravity.CENTER_VERTICAL;
                parent.addView(btn, lp);
            } else {
                parent.setTag(TAG_MINI_BTN, null);
            }
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static final class ShareGlyphView extends View {
        private final int color;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        ShareGlyphView(Context ctx, int color) {
            super(ctx);
            this.color = color;
        }

        @Override protected void onDraw(Canvas c) {
            super.onDraw(c);
            float w = getWidth(), h = getHeight();
            if (w <= 2f) return;
            float r = w * 0.11f;
            float x1 = w * 0.25f, y1 = h * 0.50f;
            float x2 = w * 0.75f, y2 = h * 0.24f;
            float x3 = w * 0.75f, y3 = h * 0.76f;
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(w * 0.07f);
            c.drawLine(x1, y1, x2, y2, p);
            c.drawLine(x1, y1, x3, y3, p);
            p.setStyle(Paint.Style.FILL);
            c.drawCircle(x1, y1, r, p);
            c.drawCircle(x2, y2, r, p);
            c.drawCircle(x3, y3, r, p);
        }
    }

    public static void exportCard(final Object ctrl, final String kind) {
        final Context ctx = appContext(ctrl);
        if (ctx == null) return;
        final Activity act = activityOf(ctrl);
        Toast.makeText(ctx, "正在生成单图…", Toast.LENGTH_SHORT).show();
        new Thread(new Runnable() {
            @Override public void run() {
                Bitmap bmp = null;
                Object[] saved = new Object[2];
                String err = null;
                try {
                    bmp = buildCard(ctx, ctrl, kind);
                    saved = saveToAlbum(ctx, bmp);
                } catch (Throwable t) {
                    err = String.valueOf(t.getMessage());
                    logErr(t);
                }
                final Bitmap fbmp = bmp;
                final Uri uri = saved[0] instanceof Uri ? (Uri) saved[0] : null;
                final File file = saved[1] instanceof File ? (File) saved[1] : null;
                final String ferr = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (fbmp == null || act == null) {
                            Toast.makeText(ctx, "生成失败：" + (ferr != null ? ferr : "未知错误"), Toast.LENGTH_SHORT).show();
                            return;
                        }
                        showInPosterDialog(act, fbmp, uri, file, ctrl);
                    }
                });
            }
        }).start();
    }

    private static void showInPosterDialog(Activity act, Bitmap bmp, Uri uri, File file, Object ctrl) {
        try {
            Class<?> apCls = Class.forName("aurabuyfix.AuraPoster");
            Field fLast = apCls.getDeclaredField("sLastCtrl");
            fLast.setAccessible(true);
            fLast.set(null, ctrl);
            Method m = apCls.getDeclaredMethod("showPreviewDialog", Activity.class, Bitmap.class, Uri.class, File.class);
            m.setAccessible(true);
            m.invoke(null, act, bmp, uri, file);
            return;
        } catch (Throwable t) {
            logErr(t);
        }
        // 兜底：直接调系统分享面板
        try {
            Uri shareUri = uri != null ? uri : (file != null ? Uri.fromFile(file) : null);
            shareTo(act, shareUri, "com.tencent.mobileqq");
        } catch (Throwable ignored) {}
    }

    private static Bitmap buildCard(Context ctx, Object ctrl, String kind) throws Exception {
        int PW = 1080, PH = 1350;
        final float S = 1.8f; // 600 x 750 设计坐标
        Bitmap bmp = Bitmap.createBitmap(PW, PH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        Typeface reg = Typeface.DEFAULT;
        Typeface bold = Typeface.create(Typeface.DEFAULT, Typeface.BOLD);

        Object st = readStats(ctrl);
        int mode = 1;
        Object rm = st != null ? field(st, "rangeMode") : null;
        if (rm instanceof Number) mode = ((Number) rm).intValue();
        boolean dark = boolField(ctrl, "dark");
        int accent = ReportPatch.mainForMode(mode, dark);

        int bgCol = dark ? 0xFF1B1B22 : 0xFFF7F5F0;
        int mainCol = dark ? 0xFFF2F2F4 : 0xFF171717;
        int subCol = dark ? 0xFF9C9CA8 : 0xFF66645F;
        int divCol = dark ? 0xFF2E2E38 : 0xFFDCD8CF;
        c.drawColor(bgCol);

        ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
        String rangeLabel = mode == 1 ? "今日" : mode == 2 ? "近 7 天" : "今年";
        String title = "分享小图";
        for (int i = 0; i < KINDS.length; i++) if (KINDS[i].equals(kind)) title = KIND_TITLES[i];

        // Header
        p.setShader(null);
        p.setColor(subCol);
        p.setTextSize(12f * S);
        p.setTypeface(reg);
        c.drawText("MelodyMusic · 听歌报告", 40f * S, 48f * S, p);

        p.setTypeface(bold);
        p.setTextSize(38f * S);
        p.setColor(mainCol);
        c.drawText(title, 40f * S, 108f * S, p);

        // 周期胶囊
        p.setColor((0x22 << 24) | (accent & 0xFFFFFF));
        RectF pill = new RectF(500 * S, 74 * S, 560 * S, 104 * S);
        c.drawRoundRect(pill, 15 * S, 15 * S, p);
        p.setColor(accent);
        p.setTextSize(13 * S);
        p.setTextAlign(Paint.Align.CENTER);
        c.drawText(rangeLabel, pill.centerX(), 94f * S, p);
        p.setTextAlign(Paint.Align.LEFT);

        p.setColor(accent);
        c.drawRect(40 * S, 130 * S, 96 * S, 134 * S, p);
        p.setColor(divCol);
        c.drawRect(104 * S, 130 * S, 560 * S, 131 * S, p);

        if ("duration".equals(kind)) {
            long daily = ex != null ? ex.dailyAvg : 0L;
            long totalSec = st != null ? toL(field(st, "totalSeconds")) : 0L;
            int plays = st != null ? (int) toL(field(st, "totalPlays")) : 0;
            int uniq = st != null ? (int) toL(field(st, "uniqueSongs")) : 0;

            p.setColor(subCol);
            p.setTextSize(15f * S);
            p.setTypeface(reg);
            c.drawText("日均听歌时长", 40 * S, 192 * S, p);
            p.setColor(accent);
            p.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            p.setTextSize(78 * S);
            String big = durZh(daily);
            p.setTextSize((big.length() > 7 ? 54 : 68) * S);
            c.drawText(big, 40 * S, 286 * S, p);

            String[][] cells = {
                {"累计听歌时长", durZh(totalSec)},
                {"播放次数", plays + " 次"},
                {"歌曲数量", uniq + " 首"},
                {"本期新发现", (ex != null ? ex.newSongs : 0) + " 首新歌"}
            };
            for (int i = 0; i < 4; i++) {
                float left = (i % 2 == 0 ? 40 : 312);
                float top = 336 + (i / 2) * 160;
                RectF card = new RectF(left * S, top * S, (left + 248) * S, (top + 132) * S);
                p.setColor(dark ? 0xFF25252E : 0xFFFFFFFF);
                c.drawRoundRect(card, 18 * S, 18 * S, p);
                p.setColor(subCol);
                p.setTypeface(reg);
                p.setTextSize(14 * S);
                c.drawText(cells[i][0], (left + 20) * S, (top + 44) * S, p);
                p.setColor(mainCol);
                p.setTypeface(bold);
                p.setTextSize(25 * S);
                drawFit(c, p, cells[i][1], (left + 20) * S, (top + 94) * S, 210 * S);
            }
        } else {
            List<?> list = null;
            try { list = (List<?>) field(st, "songs".equals(kind) ? "topSongs" : "artists"); } catch (Throwable ignored) {}
            if (list == null && st != null) {
                try { list = (List<?>) field(st, "topSongs"); } catch (Throwable ignored) {}
            }
            boolean isSong = "songs".equals(kind);
            float y = 196;
            if (list == null || list.isEmpty()) {
                p.setColor(subCol);
                p.setTextSize(20 * S);
                c.drawText("本期暂无足够记录", 40 * S, 280 * S, p);
            } else {
                int n = Math.min(5, list.size());
                for (int i = 0; i < n; i++) {
                    Object item = list.get(i);
                    String t, s1, s2;
                    if (isSong) {
                        t = String.valueOf(field(item, "title"));
                        String ar = String.valueOf(field(item, "artist"));
                        s1 = ar;
                        long sec = toL(field(item, "seconds"));
                        int pl = (int) toL(field(item, "plays"));
                        s2 = pl + " 次 · " + durZh(sec);
                    } else {
                        t = String.valueOf(field(item, "name"));
                        int pl = (int) toL(field(item, "plays"));
                        long sec = toL(field(item, "seconds"));
                        s1 = pl + " 次播放";
                        s2 = durZh(sec);
                    }

                    p.setColor(accent);
                    p.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
                    p.setTextSize(26 * S);
                    c.drawText(String.format(Locale.US, "%02d", i + 1), 40 * S, (y + 26) * S, p);

                    p.setColor(mainCol);
                    p.setTextSize(23 * S);
                    drawFit(c, p, t, 98 * S, (y + 22) * S, 462 * S);
                    p.setTypeface(reg);
                    p.setColor(subCol);
                    p.setTextSize(15 * S);
                    String subLine = isSong ? s1 : s1 + " · " + s2;
                    drawFit(c, p, subLine, 98 * S, (y + 52) * S, 462 * S);

                    p.setColor(divCol);
                    c.drawRect(98 * S, (y + 76) * S, 560 * S, (y + 76.7f) * S, p);
                    y += 98f;
                }
            }
        }

        // Footer
        p.setColor(mainCol);
        p.setTypeface(bold);
        p.setTextSize(15 * S);
        c.drawText("MelodyMusic", 40 * S, 712 * S, p);
        p.setTypeface(reg);
        p.setColor(subCol);
        p.setTextSize(12 * S);
        p.setTextAlign(Paint.Align.RIGHT);
        String info = ex != null ? ("共 " + ex.artistCount + " 位歌手 · " + ex.albumCount + " 张专辑") : "本机听歌记录";
        c.drawText(info, 560 * S, 712 * S, p);
        p.setTextAlign(Paint.Align.LEFT);
        return bmp;
    }

    private static void drawFit(Canvas c, Paint p, String s, float x, float y, float maxW) {
        String t = s == null ? "" : s;
        while (t.length() > 1 && p.measureText(t) > maxW) t = t.substring(0, t.length() - 1);
        if (!t.equals(s)) t = t.substring(0, Math.max(1, t.length() - 1)) + "…";
        c.drawText(t, x, y, p);
    }

    private static Object[] saveToAlbum(Context ctx, Bitmap bmp) throws Exception {
        ContentValues values = new ContentValues();
        String name = "MelodyMusic_Card_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".png";
        values.put(MediaStore.Images.Media.DISPLAY_NAME, name);
        values.put(MediaStore.Images.Media.MIME_TYPE, "image/png");
        Uri uri = null;
        File savedFile = null;
        if (Build.VERSION.SDK_INT >= 29) {
            values.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/AliveSmusic");
            uri = ctx.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
            if (uri != null) {
                OutputStream out = ctx.getContentResolver().openOutputStream(uri);
                if (out != null) { bmp.compress(Bitmap.CompressFormat.PNG, 100, out); out.close(); }
            }
        } else {
            File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "AliveSmusic");
            if (!dir.exists()) dir.mkdirs();
            File f = new File(dir, name);
            FileOutputStream fos = new FileOutputStream(f);
            bmp.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.close();
            savedFile = f;
            uri = android.net.Uri.parse(String.valueOf(MediaStore.Images.Media.insertImage(ctx.getContentResolver(), f.getAbsolutePath(), name, "MelodyMusic")));
        }
        return new Object[]{uri, savedFile};
    }

    public static void shareTo(Activity act, Uri uri, String pkg) {
        if (act == null) return;
        if (uri == null) {
            Toast.makeText(act, "图片已保存到相册", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("image/png");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            if (pkg != null && pkg.length() > 0) {
                send.setPackage(pkg);
                act.startActivity(send);
                return;
            }
            act.startActivity(Intent.createChooser(send, "分享海报"));
        } catch (Throwable t) {
            try {
                Intent send = new Intent(Intent.ACTION_SEND);
                send.setType("image/png");
                send.putExtra(Intent.EXTRA_STREAM, uri);
                send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                act.startActivity(Intent.createChooser(send, "分享图片"));
            } catch (Throwable e) {
                Toast.makeText(act, "图片已保存到相册，可从相册分享", Toast.LENGTH_SHORT).show();
            }
        }
    }

    private static Context appContext(Object ctrl) {
        try {
            Object o = ctrl.getClass().getField("ctx").get(ctrl);
            if (o instanceof Context) return ((Context) o).getApplicationContext();
        } catch (Throwable ignored) {}
        try {
            Object o = ctrl.getClass().getField("activity").get(ctrl);
            if (o instanceof Context) return ((Context) o).getApplicationContext();
        } catch (Throwable ignored) {}
        return null;
    }

    private static Activity activityOf(Object ctrl) {
        try {
            Object o = ctrl.getClass().getField("activity").get(ctrl);
            if (o instanceof Activity) return (Activity) o;
        } catch (Throwable ignored) {}
        try {
            Object o = ctrl.getClass().getField("ctx").get(ctrl);
            Context c = o instanceof Context ? (Context) o : null;
            while (c instanceof android.view.ContextThemeWrapper) {
                if (c instanceof Activity) return (Activity) c;
                c = ((android.view.ContextThemeWrapper) c).getBaseContext();
            }
            if (c instanceof Activity) return (Activity) c;
        } catch (Throwable ignored) {}
        return null;
    }

    private static Object readStats(Object ctrl) {
        Object o = field(ctrl, "lastStats");
        return o;
    }

    private static Object field(Object target, String name) {
        if (target == null) return null;
        try { return target.getClass().getField(name).get(target); } catch (Throwable ignored) {}
        try { Field f = target.getClass().getDeclaredField(name); f.setAccessible(true); return f.get(target); }
        catch (Throwable t) { return null; }
    }

    private static boolean boolField(Object target, String name) {
        Object o = field(target, name);
        return o instanceof Boolean && (Boolean) o;
    }

    private static long toL(Object o) { return o instanceof Number ? ((Number) o).longValue() : 0L; }

    private static String durZh(long sec) {
        if (sec <= 0) return "0 分钟";
        long h = sec / 3600L, m = (sec % 3600L) / 60L;
        if (h > 0) return m > 0 ? h + " 小时 " + m + " 分" : h + " 小时";
        if (m > 0) return m + " 分钟";
        return Math.max(1L, sec) + " 秒";
    }

    private static TextView findTextViewExact(ViewGroup g, String txt) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch instanceof TextView && txt.contentEquals(((TextView) ch).getText())) return (TextView) ch;
            if (ch instanceof ViewGroup) {
                TextView r = findTextViewExact((ViewGroup) ch, txt);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static TextView findTextViewContains(ViewGroup g, String key) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch instanceof TextView) {
                CharSequence cs = ((TextView) ch).getText();
                if (cs != null && cs.toString().contains(key) && cs.length() <= 8) return (TextView) ch;
            }
            if (ch instanceof ViewGroup) {
                TextView r = findTextViewContains((ViewGroup) ch, key);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static void logErr(Throwable t) {
        try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
    }
}
