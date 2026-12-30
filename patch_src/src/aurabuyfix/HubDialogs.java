package aurabuyfix;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

public final class HubDialogs {
    private HubDialogs() {}

    // ======================= #11 QQ batch download dialog =======================

    public static void showQqDownloadDialog() {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) { HubEnv.toast("请先回到 App 界面再操作"); return; }
        final LinearLayout root = container(ctx);

        final TextView info = text(ctx, "可多选下方队列曲目或粘贴歌曲链接批量下载", 12f, C_SUB);
        root.addView(info);

        // Quality radio group
        final RadioGroup rg = new RadioGroup(ctx);
        rg.setOrientation(RadioGroup.HORIZONTAL);
        String[] qlabels = {"无损 FLAC", "320K MP3", "标准 MP3"};
        final String[] qvals = {"lossless", "320", "128"};
        String curQ = QqDownloadHub.qualityPref();
        int checkedId = 1;
        for (int i = 0; i < 3; i++) {
            RadioButton rb = newRadio(ctx);
            rb.setText(qlabels[i]);
            rb.setTextSize(13f);
            rb.setTextColor(C_TEXT);
            rb.setId(10 + i);
            rg.addView(rb);
            if (qvals[i].equals(curQ)) checkedId = 10 + i;
        }
        rg.check(checkedId);
        root.addView(rg);

        TextView l1 = text(ctx, "批量粘贴 songmid / QQ 歌曲链接（每行一个，可留空只选下方队列）：", 12f, C_SUB);
        root.addView(l1);
        final EditText input = newField(ctx);
        input.setTextColor(C_TEXT);
        input.setHintTextColor(C_HINT);
        input.setHint("例如 0039MnYb0qxYhV 或 https://y.qq.com/n/ryqq/songDetail/...");
        input.setTextSize(13f);
        input.setMinLines(2);
        input.setMaxLines(4);
        input.setGravity(Gravity.TOP);
        input.setBackground(fieldBg());
        input.setPadding(dp(10), dp(8), dp(10), dp(8));
        root.addView(input);

        // Current queue multi-select
        final List<PlaybackProbe.Track> queue = PlaybackProbe.queue();
        final List<CheckBox> boxes = new ArrayList<CheckBox>();
        final List<PlaybackProbe.Track> boxTracks = new ArrayList<PlaybackProbe.Track>();
        PlaybackProbe.Track cur = PlaybackProbe.current();
        TextView l2 = text(ctx, "当前播放队列多选（共 " + queue.size() + " 首，勾选要下载的曲目）：", 12f, C_SUB);
        root.addView(l2);

        LinearLayout queueCol = new LinearLayout(ctx);
        queueCol.setOrientation(LinearLayout.VERTICAL);
        ScrollView qsv = new ScrollView(ctx);
        qsv.setBackground(cardBg());
        int shown = Math.min(queue.size(), 120);
        for (int i = 0; i < shown; i++) {
            final PlaybackProbe.Track t = queue.get(i);
            if (t == null || (t.title.length() == 0 && t.mid.length() == 0)) continue;
            CheckBox cb = newCheck(ctx);
            cb.setText(t.title + " · " + t.artist);
            cb.setTextSize(12f);
            cb.setTextColor(C_TEXT);
            boolean preCheck = cur != null && cur.title.equals(t.title) && cur.artist.equals(t.artist);
            cb.setChecked(preCheck);
            queueCol.addView(cb);
            boxes.add(cb);
            boxTracks.add(t);
        }
        if (boxes.isEmpty()) queueCol.addView(text(ctx, "当前队列暂无可识别曲目（可粘贴上方 songmid 链接下载）", 12f, C_SUB));
        qsv.addView(queueCol);
        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(160));
        qlp.setMargins(0, dp(4), 0, dp(8));
        root.addView(qsv, qlp);

        final TextView logTv = text(ctx, "准备就绪。下载文件保存至系统 Music/MelodyMusic 目录。", 12f, C_STATUS);
        root.addView(logTv);

        final android.app.Dialog dlg = makeDialog(ctx, "QQ 音乐流下载", root, true);
        final AtomicBoolean running = new AtomicBoolean(false);
        final StringBuilder logBuf = new StringBuilder();

        LinearLayout btnRow = new LinearLayout(ctx);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setPadding(0, dp(10), 0, 0);
        Button btnGo = new PillButton(ctx);
        btnGo.setText("开始下载选中项");
        Button btnClose = new PillButton(ctx);
        btnClose.setText("关闭");
        btnRow.addView(btnGo, btnLp(1f));
        btnRow.addView(btnClose, btnLp(1f));
        root.addView(btnRow);

        btnClose.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { try { dlg.dismiss(); } catch (Throwable ignored) {} }
        });
        btnGo.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (!running.compareAndSet(false, true)) { HubEnv.toast("正在下载中，请稍候"); return; }
                final String q = qvals[Math.max(0, Math.min(2, rg.getCheckedRadioButtonId() - 10))];
                QqDownloadHub.setQualityPref(q);
                final List<String[]> targets = new ArrayList<String[]>();
                for (int i = 0; i < boxes.size(); i++) {
                    if (boxes.get(i).isChecked()) {
                        PlaybackProbe.Track t = boxTracks.get(i);
                        String artwork = "";
                        try {
                            java.lang.reflect.Method m = t.getClass().getMethod("getArtwork"); artwork = String.valueOf(m.invoke(t));
                        } catch (Throwable ignored) {}
                        targets.add(new String[]{t.mid != null && t.mid.length() == 14 ? t.mid : (t.uri != null ? t.uri : ""), t.title, t.artist, "", String.valueOf(t.durationMs), artwork});
                    }
                }
                String raw = input.getText().toString().trim();
                if (raw.length() > 0) {
                    for (String line : raw.split("[\\r\\n,，]+")) {
                        String s = line.trim();
                        if (s.length() > 0) targets.add(new String[]{s, "", "", "", "0", ""});
                    }
                }
                if (targets.isEmpty()) { running.set(false); logTv.setText("请先勾选队列曲目或在上方粘贴 songmid/链接"); return; }

                btnGo.setEnabled(false);
                final int total = targets.size();
                logBuf.setLength(0);
                logBuf.append("开始下载 ").append(total).append(" 首…\n");
                logTv.setText(logBuf.toString());

                // 2 parallel download workers
                final java.util.concurrent.atomic.AtomicInteger cursor = new java.util.concurrent.atomic.AtomicInteger(0);
                final java.util.concurrent.atomic.AtomicInteger okCount = new java.util.concurrent.atomic.AtomicInteger(0);
                final java.util.concurrent.atomic.AtomicInteger doneCount = new java.util.concurrent.atomic.AtomicInteger(0);
                Runnable worker = new Runnable() {
                    public void run() {
                        while (true) {
                            int idx = cursor.getAndIncrement();
                            if (idx >= total) break;
                            String[] spec = targets.get(idx);
                            QqDownloadHub.DownloadResult r = QqDownloadHub.downloadOne(spec[0], spec[1], spec[2], spec[3], Long.parseLong(spec[4]), spec[5], q);
                            if (r.ok) okCount.incrementAndGet();
                            final String line = "[" + (r.ok ? "✓" : "✗") + "] " + r.fileName + "：" + r.message + "\n";
                            synchronized (logBuf) { logBuf.append(line); }
                            int done = doneCount.incrementAndGet();
                            final String snap;
                            synchronized (logBuf) {
                                String full = logBuf.toString();
                                String[] ls = full.split("\n");
                                StringBuilder tail = new StringBuilder("进度 " + done + "/" + total + " · 成功 " + okCount.get() + "\n");
                                for (int k = Math.max(0, ls.length - 12); k < ls.length; k++) tail.append(ls[k]).append('\n');
                                snap = tail.toString();
                            }
                            HubEnv.runOnUi(new Runnable() { public void run() { logTv.setText(snap); } });
                        }
                    }
                };
                for (int i = 0; i < 2; i++) HubEnv.io().execute(worker);
                Thread finisher = new Thread(new Runnable() {
                    public void run() {
                        while (doneCount.get() < total) { try { Thread.sleep(300L); } catch (InterruptedException e) { break; } }
                        HubEnv.runOnUi(new Runnable() {
                            public void run() {
                                btnGo.setEnabled(true);
                                btnGo.setText("下载完成（成功 " + okCount.get() + "/" + total + "）");
                                running.set(false);
                            }
                        });
                    }
                }, "QQDownloadFinisher");
                finisher.setDaemon(true);
                finisher.start();
            }
        });
        dlg.show();
    }

    // ======================= #12 batch tag completion dialog =======================

    public static void showTagScanDialog() {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) { HubEnv.toast("请先回到 App 界面再操作"); return; }
        final LinearLayout root = container(ctx);

        root.addView(text(ctx, "只补空白字段（歌名/歌手/专辑/作曲/作词/年份/曲序/发行日期/缺失封面），不覆盖已有标签。", 12f, C_SUB));
        final RadioGroup rg = new RadioGroup(ctx);
        rg.setOrientation(RadioGroup.HORIZONTAL);
        RadioButton r0 = newRadio(ctx); r0.setId(1); r0.setText("快速补核心"); r0.setTextColor(C_TEXT); r0.setTextSize(14f);
        RadioButton r1 = newRadio(ctx); r1.setId(2); r1.setText("深度补全含作曲封面"); r1.setTextColor(C_TEXT); r1.setTextSize(14f);
        rg.addView(r0); rg.addView(r1); rg.check(1);
        root.addView(rg);

        LinearLayout numRow = new LinearLayout(ctx);
        numRow.setOrientation(LinearLayout.HORIZONTAL);
        numRow.setGravity(Gravity.CENTER_VERTICAL);
        numRow.addView(text(ctx, "单次最多扫描：", 13f, C_TEXT));
        final EditText maxEt = newField(ctx);
        maxEt.setInputType(InputType.TYPE_CLASS_NUMBER);
        maxEt.setText("80");
        maxEt.setTextColor(C_TEXT);
        maxEt.setWidth(dp(72));
        numRow.addView(maxEt);
        root.addView(numRow);

        final TextView status = text(ctx, "点击下方“开始扫描补全”。", 12f, C_STATUS);
        root.addView(status);
        final TextView listTv = text(ctx, "", 12f, C_LOG);
        listTv.setLineSpacing(dp(3), 1.0f);
        root.addView(listTv);

        final android.app.Dialog dlg = makeDialog(ctx, "批量补全歌曲标签", root, true);
        LinearLayout btnRow = new LinearLayout(ctx);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setPadding(0, dp(8), 0, 0);
        Button btnPerm = new PillButton(ctx); btnPerm.setText("写权限");
        Button btnGo = new PillButton(ctx); btnGo.setText("开始扫描补全");
        Button btnClose = new PillButton(ctx); btnClose.setText("关闭");
        btnRow.addView(btnPerm, btnLp(1f));
        btnRow.addView(btnGo, btnLp(1f));
        btnRow.addView(btnClose, btnLp(1f));
        root.addView(btnRow);

        btnClose.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { try { dlg.dismiss(); } catch (Throwable ignored) {} }
        });
        btnPerm.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { status.setText(TagHub.batchRequestPermissionFromScan()); }
        });

        final AtomicBoolean running = new AtomicBoolean(false);
        btnGo.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (!running.compareAndSet(false, true)) return;
                final boolean deep = rg.getCheckedRadioButtonId() == 2;
                int mx = 80;
                try { mx = Math.max(1, Math.min(500, Integer.parseInt(maxEt.getText().toString()))); } catch (Throwable ignored) {}
                final int maxSongs = mx;
                btnGo.setEnabled(false);
                HubEnv.io().execute(new Runnable() {
                    public void run() {
                        final List<TagHub.LocalSong> songs = TagHub.scanSongs(deep, maxSongs);
                        if (songs.isEmpty()) {
                            HubEnv.runOnUi(new Runnable() {
                                public void run() {
                                    status.setText("未发现需要补全标签的本地歌曲（或本地歌曲尚未入库/无读取权限）。");
                                    btnGo.setEnabled(true); running.set(false);
                                }
                            });
                            return;
                        }
                        final StringBuilder log = new StringBuilder();
                        int filled = 0;
                        List<android.net.Uri> deniedUris = new ArrayList<android.net.Uri>();
                        for (int i = 0; i < songs.size(); i++) {
                            TagHub.LocalSong s = songs.get(i);
                            final String head = "（" + (i + 1) + "/" + songs.size() + "）" + (s.title.length() > 0 ? s.title : s.data);
                            List<TagHub.MatchInfo> cands = TagHub.searchCandidates(s);
                            if (cands.isEmpty()) {
                                log.append("· ").append(head).append("：未找到可靠匹配\n");
                            } else {
                                TagHub.MatchInfo best = cands.get(0);
                                MapStringBundle bundle = new MapStringBundle(TagHub.fillOnlyBlank(s, best, deep));
                                byte[] cover = null;
                                if (best.coverUrl.length() > 0 && deep) cover = TagHub.downloadCover(best.coverUrl);
                                if (bundle.map.isEmpty() && cover == null) {
                                    log.append("· ").append(head).append("：标签已完整（匹配自").append(best.source).append("）\n");
                                } else {
                                    String res = TagHub.applyTags(s, bundle.map, cover);
                                    if (res.contains("文件写权限受限")) deniedUris.add(s.uri);
                                    if (!res.startsWith("写入失败")) filled++;
                                    log.append("· ").append(head).append("（").append(best.source).append("）→ ").append(res).append("\n");
                                }
                            }
                            final String snap = log.toString();
                            final int fc = filled;
                            final int processed = i + 1;
                            final int total = songs.size();
                            HubEnv.runOnUi(new Runnable() {
                                public void run() {
                                    status.setText("已处理 " + processed + "/" + total + "，补全成功 " + fc + " 首…");
                                    String[] lines = snap.split("\n");
                                    StringBuilder tail = new StringBuilder();
                                    for (int k = Math.max(0, lines.length - 28); k < lines.length; k++) tail.append(lines[k]).append('\n');
                                    listTv.setText(tail.toString());
                                }
                            });
                        }
                        if (deniedUris.size() > 0) TagHub.requestBatchWritePermission(deniedUris);
                        final int finalFilled = filled;
                        HubEnv.runOnUi(new Runnable() {
                            public void run() {
                                status.setText("本轮完成：补全 " + finalFilled + " 首" + (deniedUris.size() > 0 ? "；已弹出系统写权限申请，授权后再点一次可补齐文件内嵌标签" : ""));
                                btnGo.setEnabled(true);
                                running.set(false);
                            }
                        });
                    }
                });
            }
        });
        dlg.show();
    }

    private static final class MapStringBundle {
        final java.util.Map<String, String> map;
        MapStringBundle(java.util.Map<String, String> m) { this.map = m; }
    }


    // ======================= Light native design tokens (aligned with CheckUpdateUi) =======================

    private static final int C_BG = 0xFFFBF9FF;
    private static final int C_CARD = 0xFFFFFFFF;
    private static final int C_TEXT = 0xFF262238;
    private static final int C_SUB = 0xFF7D7892;
    private static final int C_STATUS = 0xFF4B465E;
    private static final int C_LOG = 0xFF5E596F;
    private static final int C_HINT = 0xFFA49EB8;
    private static final int C_CTRL = 0xFF4A4560;
    private static final int C_CTRL_OFF = 0xFF9C96B0;
    private static final int C_TRACK_OFF = 0xFFE8E4F2;
    private static final int C_BTN_BG = 0xFFF0EEF6;
    private static final int C_BORDER = 0xFFE6E2F0;

    private static int dp(float v) { return Math.round(HubEnv.dp(v)); }

    private static TextView text(Context c, String s, float sp, int color) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setPadding(0, dp(4), 0, dp(4));
        return t;
    }

    private static GradientDrawable bg(int color, float radiusDp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(HubEnv.dp(radiusDp));
        return g;
    }

    private static GradientDrawable cardBg() {
        GradientDrawable g = bg(C_CARD, 14f);
        g.setStroke(dp(1f), C_BORDER);
        return g;
    }

    private static GradientDrawable fieldBg() {
        GradientDrawable g = bg(C_CARD, 12f);
        g.setStroke(dp(1f), C_BORDER);
        return g;
    }

    private static LinearLayout container(Context c) {
        LinearLayout root = new LinearLayout(c);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(0, dp(6), 0, 0);
        return root;
    }

    private static android.content.res.ColorStateList ctrlTint() {
        return new android.content.res.ColorStateList(
            new int[][] { new int[] { android.R.attr.state_checked }, new int[] {} },
            new int[] { C_CTRL, C_CTRL_OFF });
    }

    private static RadioButton newRadio(Context c) {
        RadioButton rb = new RadioButton(c);
        rb.setTextColor(C_TEXT);
        rb.setTextSize(14f);
        rb.setButtonTintList(ctrlTint());
        rb.setMinHeight(dp(38));
        rb.setPadding(0, 0, dp(8), 0);
        return rb;
    }

    private static CheckBox newCheck(Context c) {
        CheckBox cb = new CheckBox(c);
        cb.setTextColor(C_TEXT);
        cb.setTextSize(13f);
        cb.setButtonTintList(ctrlTint());
        cb.setMinHeight(dp(38));
        return cb;
    }

    private static SeekBar newSeek(Context c) {
        SeekBar sb = new SeekBar(c);
        sb.setProgressTintList(android.content.res.ColorStateList.valueOf(C_CTRL));
        sb.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(C_TRACK_OFF));
        sb.setThumbTintList(android.content.res.ColorStateList.valueOf(C_CTRL));
        sb.setPadding(0, dp(2), 0, dp(4));
        return sb;
    }

    private static EditText newField(Context c) {
        EditText et = new EditText(c);
        et.setTextColor(C_TEXT);
        et.setHintTextColor(C_HINT);
        et.setTextSize(13f);
        et.setBackground(fieldBg());
        et.setPadding(dp(11), dp(9), dp(11), dp(9));
        return et;
    }

    private static LinearLayout.LayoutParams btnLp(float weight) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(42), weight);
        lp.setMargins(dp(4), 0, dp(4), 0);
        return lp;
    }

    private static final class PillButton extends Button {
        PillButton(Context c) {
            super(c);
            setTextColor(C_TEXT);
            setTextSize(13f);
            setAllCaps(false);
            setGravity(Gravity.CENTER);
            setMinHeight(dp(40));
            setMinimumHeight(dp(40));
            setMinWidth(0);
            setMinimumWidth(0);
            setPadding(dp(6), 0, dp(6), 0);
            setStateListAnimator(null);
            setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            setBackground(pillBg());
        }
        private GradientDrawable pillBg() {
            GradientDrawable g = bg(C_BTN_BG, 20f);
            return g;
        }
        @Override public void setEnabled(boolean enabled) {
            super.setEnabled(enabled);
            setAlpha(enabled ? 1f : 0.42f);
        }
    }

    private static final class MaxHScrollView extends ScrollView {
        private final int maxH;
        MaxHScrollView(Context c, int maxHpx) { super(c); this.maxH = maxHpx; setVerticalScrollBarEnabled(false); }
        @Override protected void onMeasure(int w, int h) {
            super.onMeasure(w, MeasureSpec.makeMeasureSpec(maxH, MeasureSpec.AT_MOST));
        }
    }

    private static final class CleanDialog extends android.app.Dialog {
        CleanDialog(Context c) { super(c); requestWindowFeature(1); }
        @Override public void show() {
            super.show();
            try {
                android.view.Window w = getWindow();
                if (w != null) {
                    w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
                    w.clearFlags(android.view.WindowManager.LayoutParams.FLAG_FULLSCREEN);
                    android.util.DisplayMetrics dm = getContext().getResources().getDisplayMetrics();
                    int width = Math.min(dp(356), dm.widthPixels - dp(36));
                    w.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
                    w.setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
                }
            } catch (Throwable ignored) {}
        }
    }

    private static android.app.Dialog makeDialog(Context c, String title, LinearLayout root, boolean scroll) {
        final android.app.Dialog d = new CleanDialog(c);
        d.setCancelable(true);
        d.setCanceledOnTouchOutside(true);

        LinearLayout outer = new LinearLayout(c);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setPadding(dp(20), dp(18), dp(20), dp(16));
        outer.setBackground(bg(C_BG, 26f));

        LinearLayout head = new LinearLayout(c);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        TextView tvTitle = text(c, title != null ? title : "", 18f, C_TEXT);
        tvTitle.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        tvTitle.setPadding(0, 0, 0, 0);
        head.addView(tvTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView tvX = text(c, "✕", 17f, C_SUB);
        tvX.setPadding(dp(10), dp(4), dp(2), dp(4));
        tvX.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { try { d.dismiss(); } catch (Throwable ignored) {} }
        });
        head.addView(tvX);
        LinearLayout.LayoutParams headLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        headLp.setMargins(0, 0, 0, dp(10));
        outer.addView(head, headLp);

        if (scroll) {
            android.util.DisplayMetrics dm = c.getResources().getDisplayMetrics();
            int maxBody = Math.min(dp(520), (int) (dm.heightPixels * 0.60f));
            MaxHScrollView sv = new MaxHScrollView(c, maxBody);
            sv.addView(root);
            outer.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        } else {
            outer.addView(root);
        }

        d.setContentView(outer);
        return d;
    }

    // ======================= #13 ListenBrainz dialog =======================

    public static void showListenBrainzDialog(final Runnable afterSave) {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) return;
        final LinearLayout root = container(ctx);
        final TextView st = text(ctx, ListenBrainzHub.statusText(), 13f, C_STATUS);
        root.addView(st);

        final EditText apiEt = newField(ctx);
        apiEt.setHint("API 根地址（默认 https://api.listenbrainz.org）");
        apiEt.setText(ListenBrainzHub.apiRoot());
        LinearLayout.LayoutParams flp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        flp.setMargins(0, dp(8), 0, 0);
        root.addView(apiEt, flp);

        final EditText tokEt = newField(ctx);
        tokEt.setHint("粘贴 ListenBrainz User Token（不会明文显示）");
        tokEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.setMargins(0, dp(8), 0, 0);
        root.addView(tokEt, tlp);

        final android.app.Dialog dlg = makeDialog(ctx, "ListenBrainz 听歌上报", root, true);
        LinearLayout row = new LinearLayout(ctx);
        row.setPadding(0, dp(14), 0, 0);
        Button bSave = new PillButton(ctx); bSave.setText("验证并保存");
        Button bClear = new PillButton(ctx); bClear.setText("清除令牌");
        Button bClose = new PillButton(ctx); bClose.setText("关闭");
        row.addView(bSave, btnLp(1.3f));
        row.addView(bClear, btnLp(1f));
        row.addView(bClose, btnLp(0.8f));
        root.addView(row);

        bClose.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { dlg.dismiss(); if (afterSave != null) afterSave.run(); }
        });
        bClear.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                ListenBrainzHub.clearToken();
                ListenBrainzHub.setEnabled(false);
                st.setText("令牌已清除，ListenBrainz 上报已关闭");
                if (afterSave != null) afterSave.run();
            }
        });
        bSave.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                final String api = apiEt.getText().toString().trim();
                final String tok = tokEt.getText().toString().trim();
                st.setText("正在验证令牌…");
                ListenBrainzHub.validateTokenAsync(api.length() > 0 ? api : null, tok.length() > 0 ? tok : null, new ListenBrainzHub.ValidateCallback() {
                    public void onResult(final boolean ok, final String message) {
                        HubEnv.runOnUi(new Runnable() {
                            public void run() {
                                st.setText(message);
                                if (ok) {
                                    ListenBrainzHub.setEnabled(true);
                                    if (afterSave != null) afterSave.run();
                                }
                            }
                        });
                    }
                });
            }
        });
        dlg.show();
    }

    // ======================= Ambient soundscape mixer dialog (light native) =======================

    private interface OnFloatChange { void onVal(float v); }

    private static void addSlider(final Context ctx, LinearLayout root, final String label, float initial, final TextView summaryTv, final OnFloatChange cb) {
        final TextView tv = text(ctx, label + " " + Math.round(initial * 100) + "%", 14f, C_TEXT);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.setMargins(0, dp(8), 0, 0);
        root.addView(tv, tlp);
        SeekBar sb = newSeek(ctx);
        sb.setMax(100);
        sb.setProgress(Math.round(HubEnv.clamp(initial, 0f, 1f) * 100f));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                tv.setText(label + " " + progress + "%");
                cb.onVal(progress / 100f);
                if (summaryTv != null) summaryTv.setText(ambientSummary());
            }
            public void onStartTrackingTouch(SeekBar seekBar) {}
            public void onStopTrackingTouch(SeekBar seekBar) {}
        });
        root.addView(sb);
    }

    private static String ambientSummary() {
        return (AmbientSynth.isEnabled() ? "已开启" : "已关闭")
                + " · 主音量 " + Math.round(AmbientSynth.masterVolume() * 100) + "%";
    }

    public static void showAmbientDialog(final Runnable afterChange) {
        AmbientSheet.showDialog(afterChange, false);
    }

    // ======================= Generic dialogs =======================

    public static void showFloatSliderDialog(String title, String label, float initial, float min, float max, final String prefKey, final float defaultWhenReset) {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) return;
        final LinearLayout root = container(ctx);
        final TextView tv = text(ctx, label + "：" + Math.round(initial * 100) + "%", 14f, C_TEXT);
        root.addView(tv);
        SeekBar sb = newSeek(ctx);
        sb.setMax(100);
        sb.setProgress(Math.round((initial - min) / (max - min) * 100f));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                float v = min + (max - min) * progress / 100f;
                tv.setText(label + "：" + Math.round(v * 100) + "%");
                if (prefKey != null) HubEnv.putFloat(prefKey, v);
            }
            public void onStartTrackingTouch(SeekBar seekBar) {}
            public void onStopTrackingTouch(SeekBar seekBar) {}
        });
        root.addView(sb);
        makeDialog(ctx, title, root, false).show();
    }

    public static void showTextInputDialog(String title, String hint, String initial, final String prefKey) {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) return;
        LinearLayout root = container(ctx);
        final EditText et = newField(ctx);
        et.setHint(hint);
        et.setText(initial);
        et.setTextSize(14f);
        root.addView(et);
        final android.app.Dialog d = makeDialog(ctx, title, root, false);
        LinearLayout row = new LinearLayout(ctx);
        row.setPadding(0, dp(14), 0, 0);
        Button bCancel = new PillButton(ctx); bCancel.setText("取消");
        Button bSave = new PillButton(ctx); bSave.setText("保存");
        row.addView(bCancel, btnLp(1f));
        row.addView(bSave, btnLp(1f));
        root.addView(row);
        bCancel.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { d.dismiss(); }
        });
        bSave.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { HubEnv.putStr(prefKey, et.getText().toString().trim()); d.dismiss(); }
        });
        d.show();
    }

    public static void showInfoDialog(String title, String message) {
        final Context ctx = HubEnv.dialogContext();
        if (ctx == null) return;
        try {
            LinearLayout root = container(ctx);
            TextView body = text(ctx, message != null ? message : "", 14f, C_TEXT);
            body.setLineSpacing(dp(4), 1.0f);
            root.addView(body);
            final android.app.Dialog d = makeDialog(ctx, title, root, true);
            LinearLayout row = new LinearLayout(ctx);
            row.setPadding(0, dp(14), 0, 0);
            Button ok = new PillButton(ctx); ok.setText("知道了");
            row.addView(ok, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42)));
            root.addView(row);
            ok.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            d.show();
        } catch (Throwable t) { HubEnv.toast(title); }
    }

    public static void showSnapshotDialog() {
        String info = SnapshotCache.statsText();
        try {
            final android.app.Activity a = HubEnv.topActivity();
            if (a == null) { showInfoDialog("曲库快照", info); return; }
            a.runOnUiThread(new Runnable() { public void run() {
                try {
                    final Context ctx = HubEnv.dialogContext();
                    if (ctx == null) { showInfoDialog("曲库快照", SnapshotCache.statsText()); return; }
                    LinearLayout root = container(ctx);
                    TextView body = text(ctx, SnapshotCache.statsText() + "\n\n快照用于冷启动与回前台时的本地曲库秒开比对和缓存管理。", 13f, C_SUB);
                    body.setLineSpacing(dp(4), 1.0f);
                    root.addView(body);
                    final android.app.Dialog d = makeDialog(ctx, "曲库快照", root, true);
                    LinearLayout row = new LinearLayout(ctx);
                    row.setOrientation(LinearLayout.VERTICAL);
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42));
                    lp.setMargins(0, dp(8), 0, 0);
                    Button bSave = new PillButton(ctx); bSave.setText("立即保存快照");
                    Button bClear = new PillButton(ctx); bClear.setText("清空缓存");
                    row.addView(bSave, lp);
                    row.addView(bClear, lp);
                    root.addView(row);
                    bSave.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View v) {
                            new Thread(new Runnable() { public void run() {
                                final String msg = SnapshotCache.saveLocalLibrarySnapshot();
                                showInfoDialog("快照结果", msg);
                            } }).start();
                        }
                    });
                    bClear.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View v) { showInfoDialog("已清空", SnapshotCache.clearSnapshots()); }
                    });
                    d.show();
                } catch (Throwable t) { showInfoDialog("曲库快照", SnapshotCache.statsText()); }
            }});
        } catch (Throwable t) { showInfoDialog("曲库快照", info); }
    }
}

