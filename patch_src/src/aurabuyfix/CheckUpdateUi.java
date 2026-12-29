package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * 1. Renders a soft pastel pill button "检查更新" on the right side of the About MelodyMusic card
 *    (embedded via Compose AndroidView through CRef bridge, same mechanism as AuraViz / HeartbeatLoader).
 * 2. Opens a pastel-styled in-app update dialog: GitHub check -> versionName comparison -> in-app APK
 *    download with live progress -> automatic system installer prompt.
 */
public final class CheckUpdateUi {
    private static final int GROUP_KEY = 0x4d4d5551; // 'MMQU' - stable Compose group key

    private static final int C_BG = 0xFFFBF9FF;
    private static final int C_CARD = 0xFFFFFFFF;
    private static final int C_TEXT = 0xFF262238;
    private static final int C_SUB = 0xFF7D7892;
    private static final int C_ACCENT = 0xFF4B465E;
    private static final int C_ACCENT_DARK = 0xFF262238;
    private static final int C_ACCENT_SOFT = 0xFFF0EEF6;
    private static final int C_GREEN = 0xFF4B465E;
    private static final int C_RED = 0xFF4B465E;
    private static final int C_BTN_BG = 0xFFF0EEF6;
    private static final int C_BORDER = 0xFFE6E2F0;

    private static Dialog sDialog = null;
    private static Handler sHandler = new Handler(Looper.getMainLooper());
    private static long sActiveDownloadId = -1L;
    private static UpdateDownloader.Listener sDlListener = null;
    private static GhUpdater.Info sLastInfo = null;
    private static String sActiveRepo = "iley127425658";
    private static boolean sInstallAutoFired = false;

    private CheckUpdateUi() {}

    // =====================================================================
    // Compose pill button (right side of About MelodyMusic card)
    // =====================================================================

    public static void render(final Object composer) {
        if (composer == null) return;
        try {
            CRef.group(composer, GROUP_KEY, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    Object mod = CRef.hf4();
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx == null) return new View(null);
                            return buildPillButton(ctx);
                        }
                    }), mod, CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) {
                            return null;
                        }
                    }), composer, 0);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static TextView buildPillButton(Context ctx) {
        TextView tv = new TextView(ctx);
        tv.setText("检查更新");
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tv.setTextColor(C_TEXT);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        int padH = dp(ctx, 13);
        int padV = dp(ctx, 7);
        tv.setPadding(padH, padV, padH, padV);

        GradientDrawable bg = new GradientDrawable();
        bg.setColor(C_BTN_BG);
        bg.setCornerRadius(dp(ctx, 18));
        bg.setStroke(1, C_BORDER);
        tv.setBackground(bg);

        tv.setMinimumHeight(dp(ctx, 32));
        tv.setClickable(true);
        tv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Context c = v.getContext();
                if (c != null) openDialog(c);
            }
        });
        return tv;
    }

    /** Entry callback for the whole card click (replaces upstream Coolapk link). */
    public static void onEntryClick(Context ctx) {
        if (ctx == null) return;
        try {
            openDialog(ctx);
        } catch (Throwable ignored) {
        }
    }

    // =====================================================================
    // In-app check update dialog
    // =====================================================================

    public static synchronized void openDialog(Context context) {
        final Context ctx = context;
        if (ctx instanceof Activity && ((Activity) ctx).isFinishing()) return;
        try {
            GhUpdater.initContext(ctx);
            if (sDialog != null && sDialog.isShowing()) {
                return;
            }

            final Dialog dialog = new Dialog(ctx);
            sDialog = dialog;
            dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);

            final LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(dp(ctx, 22), dp(ctx, 20), dp(ctx, 22), dp(ctx, 20));
            GradientDrawable rootBg = new GradientDrawable();
            rootBg.setColor(C_BG);
            rootBg.setCornerRadius(dp(ctx, 26));
            root.setBackground(rootBg);

            dialog.setContentView(root);
            Window w = dialog.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            }

            // Header
            final LinearLayout header = new LinearLayout(ctx);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = new TextView(ctx);
            title.setText("检查更新");
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
            title.setTextColor(C_TEXT);
            title.setTypeface(null, 1);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            header.addView(title, tlp);

            final TextView closeBtn = textAction(ctx, "✕", C_SUB, false);
            closeBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            closeBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try { dialog.dismiss(); } catch (Throwable ignored) {}
                }
            });
            header.addView(closeBtn);
            root.addView(header);

            final LinearLayout body = new LinearLayout(ctx);
            body.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.topMargin = dp(ctx, 14);
            root.addView(body, blp);

            dialog.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(android.content.DialogInterface d) {
                    synchronized (CheckUpdateUi.class) {
                        if (sDialog == dialog) {
                            sDialog = null;
                        }
                    }
                    // Download continues in background with notification progress; only detach UI callbacks.
                    sHandler.removeCallbacksAndMessages(dialog);
                    if (sDlListener != null) {
                        UpdateDownloader.detachListener(sDlListener);
                        sDlListener = null;
                    }
                }
            });

            dialog.show();
            Window dw = dialog.getWindow();
            if (dw != null) {
                WindowManager.LayoutParams lp = dw.getAttributes();
                int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
                lp.width = Math.min(screenW - dp(ctx, 64), dp(ctx, 480));
                lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
                dw.setAttributes(lp);
            }

            if (UpdateDownloader.isRunning() && sLastInfo != null) {
                attachDownloadUi(ctx, body, sLastInfo, false);
            } else {
                startCheckUi(ctx, body);
            }
        } catch (Throwable t) {
            t.printStackTrace();
        }
    }

    private static void clearBody(final LinearLayout body) {
        body.removeAllViews();
    }

    private static boolean alive(Dialog d) {
        return d != null && d.isShowing() && sDialog == d;
    }

    private static void startCheckUi(final Context ctx, final LinearLayout body) {
        Dialog dialog = sDialog;
        if (!alive(dialog)) return;

        clearBody(body);
        TextView cur = label(ctx, "当前版本：" + AppVer.currentVersionName(ctx), 13, C_SUB);
        body.addView(cur);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(ctx, 16);
        rlp.bottomMargin = dp(ctx, 8);

        ProgressBar spinner = new ProgressBar(ctx);
        spinner.setIndeterminate(true);
        LinearLayout.LayoutParams splp = new LinearLayout.LayoutParams(dp(ctx, 26), dp(ctx, 26));
        splp.rightMargin = dp(ctx, 12);
        row.addView(spinner, splp);

        TextView checking = label(ctx, "正在从 GitHub 检查版本更新…", 14, C_TEXT);
        row.addView(checking, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        body.addView(row, rlp);

        TextView src = label(ctx, "更新源：github.com/" + sActiveRepo, 11.5f, C_SUB);
        body.addView(src);

        GhUpdater.checkAsync(ctx, new GhUpdater.CheckCallback() {
            @Override
            public void onResult(GhUpdater.Info info, String errorMessage) {
                Dialog d = sDialog;
                if (!alive(d) || body.getParent() == null) return;
                if (info != null) {
                    if (info.repoFullName != null) sActiveRepo = info.repoFullName;
                    if (info.newer) {
                        showUpdateAvailable(ctx, body, info);
                    } else {
                        showLatest(ctx, body, info);
                    }
                } else {
                    showError(ctx, body, errorMessage);
                }
            }
        });
    }

    private static void showLatest(final Context ctx, final LinearLayout body, final GhUpdater.Info info) {
        clearBody(body);

        TextView ok = label(ctx, "✓  当前已是最新版本", 17, C_GREEN);
        ok.setTypeface(null, 1);
        body.addView(ok);

        TextView infoTv = label(ctx, "当前版本：" + info.currentVersion + "\n最新版本：" + info.versionName
                + "\n来源：" + info.repoFullName + "（GitHub Releases）", 13, C_SUB);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ilp.topMargin = dp(ctx, 10);
        body.addView(infoTv, ilp);

        body.addView(spacer(ctx, 18));
        body.addView(primaryButton(ctx, "完成", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        }), btnLp(ctx, 0));
    }

    private static void showUpdateAvailable(final Context ctx, final LinearLayout body, final GhUpdater.Info info) {
        clearBody(body);

        TextView title = label(ctx, "发现新版本  " + info.versionName, 17, C_ACCENT_DARK);
        title.setTypeface(null, 1);
        body.addView(title);

        String sizeTxt = info.apkSize > 0 ? ("   大小：" + mb(info.apkSize) + " MB") : "";
        TextView sub = label(ctx, "当前版本：" + info.currentVersion + sizeTxt + "\n版本渠道：" + ("com.melodymusic".equals(ctx.getPackageName()) ? "共存版" : "主版"), 12, C_SUB);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(ctx, 6);
        body.addView(sub, slp);

        // Release notes card
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));
        GradientDrawable cbg = new GradientDrawable();
        cbg.setColor(C_CARD);
        cbg.setCornerRadius(dp(ctx, 16));
        card.setBackground(cbg);

        TextView nt = label(ctx, "更新内容", 12.5f, C_TEXT);
        nt.setTypeface(null, 1);
        card.addView(nt);

        TextView notes = label(ctx, info.notes != null && info.notes.length() > 0 ? info.notes : ("新版本 " + info.versionName), 13, C_SUB);
        notes.setLineSpacing(0, 1.2f);
        notes.setTextIsSelectable(true);

        final ScrollView sv = new ScrollView(ctx) {
            @Override
            protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
                int maxH = Math.min(dp(ctx, 180), (int) (ctx.getResources().getDisplayMetrics().heightPixels * 0.22));
                int spec = MeasureSpec.makeMeasureSpec(maxH, MeasureSpec.AT_MOST);
                super.onMeasure(widthMeasureSpec, spec);
            }
        };
        sv.addView(notes);
        LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        svlp.topMargin = dp(ctx, 6);
        card.addView(sv, svlp);

        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.topMargin = dp(ctx, 14);
        body.addView(card, clp);

        // Buttons row: 稍后 / 立即下载
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(ctx, 18);
        body.addView(row, rlp);

        TextView later = textAction(ctx, "稍后", C_SUB, false);
        later.setPadding(dp(ctx, 14), dp(ctx, 8), dp(ctx, 14), dp(ctx, 8));
        later.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        });
        row.addView(later);

        TextView dl = primaryButton(ctx, "立即下载", null);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.leftMargin = dp(ctx, 12);
        row.addView(dl, dlp);

        dl.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                beginDownload(ctx, body, info);
            }
        });
    }

    private static void beginDownload(final Context ctx, final LinearLayout body, final GhUpdater.Info info) {
        sLastInfo = info;
        sInstallAutoFired = false;
        attachDownloadUi(ctx, body, info, true);
    }

    private static void attachDownloadUi(final Context ctx, final LinearLayout body, final GhUpdater.Info info, boolean startNow) {
        clearBody(body);
        final TextView head = label(ctx, "正在准备下载 " + info.versionName + "…", 16, C_TEXT);
        head.setTypeface(null, 1);
        body.addView(head);

        final ProgressBar bar = new ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100);
        bar.setProgress(0);
        try {
            bar.setProgressTintList(android.content.res.ColorStateList.valueOf(C_TEXT));
            bar.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(C_BTN_BG));
        } catch (Throwable ignored) {}
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 8));
        barLp.topMargin = dp(ctx, 18);
        barLp.bottomMargin = dp(ctx, 12);
        body.addView(bar, barLp);

        final TextView pct = label(ctx, "0%   ·   0.0 / " + mb(info.apkSize) + " MB", 13, C_ACCENT_DARK);
        body.addView(pct);

        final TextView speedTv = label(ctx, "", 11.5f, C_SUB);
        LinearLayout.LayoutParams slp2 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp2.topMargin = dp(ctx, 6);
        body.addView(speedTv, slp2);

        TextView tip = label(ctx, "内置多源下载器自动测速与断点续传，完成后校验 SHA-256。关闭弹窗后仍会后台下载。", 11.5f, C_SUB);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = dp(ctx, 10);
        body.addView(tip, tlp);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(ctx, 14);
        body.addView(row, rlp);

        TextView bgBtn = textAction(ctx, "后台下载", C_SUB, false);
        bgBtn.setPadding(dp(ctx, 14), dp(ctx, 8), dp(ctx, 14), dp(ctx, 8));
        bgBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        });
        row.addView(bgBtn);

        final TextView cancelBtn = textAction(ctx, "取消下载", C_SUB, false);
        cancelBtn.setPadding(dp(ctx, 14), dp(ctx, 8), dp(ctx, 14), dp(ctx, 8));
        cancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                UpdateDownloader d = UpdateDownloader.current();
                if (d != null) d.cancel();
                head.setText("正在取消…");
                cancelBtn.setEnabled(false);
            }
        });
        row.addView(cancelBtn);

        UpdateDownloader.Listener lis = new UpdateDownloader.Listener() {
            @Override public void onProgress(long downloaded, long total, int percent, long bytesPerSec, String phase) {
                Dialog d = sDialog;
                if (!alive(d) || body.getParent() == null) return;
                bar.setProgress(percent);
                String totStr = total > 0 ? mb(total) : mb(info.apkSize);
                pct.setText(percent + "%   ·   " + mb(downloaded) + " / " + totStr + " MB");
                if (phase != null && phase.length() > 0) head.setText(phase);
                if (bytesPerSec > 0) {
                    String eta = "";
                    if (total > 0 && downloaded < total) {
                        long rem = (total - downloaded) / Math.max(1L, bytesPerSec);
                        eta = rem < 60 ? ("  ·  约剩 " + rem + " 秒") : ("  ·  约剩 " + (rem / 60) + " 分钟");
                    }
                    speedTv.setText("速度 " + mb(bytesPerSec) + " MB/s" + eta);
                } else {
                    speedTv.setText("");
                }
            }

            @Override public void onDone(final java.io.File file) {
                Dialog d = sDialog;
                if (!alive(d) || body.getParent() == null) return;
                bar.setProgress(100);
                pct.setText("100%   ·   校验通过，下载完成");
                speedTv.setText("");
                if (!sInstallAutoFired) {
                    sInstallAutoFired = true;
                    try {
                        UpdateDownloader.installApk(ctx, file);
                    } catch (Exception e) {
                        handleInstallError(ctx, e);
                    }
                }
                showDownloadedActions(ctx, body, file, info);
            }

            @Override public void onFailed(String reason) {
                Dialog d = sDialog;
                if (!alive(d) || body.getParent() == null) return;
                showDownloadFailed(ctx, body, info, reason);
            }
        };
        if (sDlListener != null) UpdateDownloader.detachListener(sDlListener);
        sDlListener = lis;
        if (startNow) {
            try {
                UpdateDownloader.start(ctx, info, lis);
            } catch (Exception e) {
                showDownloadFailed(ctx, body, info, "启动下载失败：" + e.getMessage());
            }
        } else {
            UpdateDownloader d = UpdateDownloader.current();
            if (d != null) d.attach(lis);
        }
    }

    private static void handleInstallError(Context ctx, Exception e) {
        String m = e.getMessage();
        if ("NEED_INSTALL_PERM".equals(m)) {
            UpdateDownloader.openInstallPermSettings(ctx);
            android.widget.Toast.makeText(ctx, "请先开启「允许安装未知应用」，授权后回来点「立即安装」", android.widget.Toast.LENGTH_LONG).show();
        } else {
            android.widget.Toast.makeText(ctx, "打开安装器失败：" + m, android.widget.Toast.LENGTH_LONG).show();
        }
    }

    private static void openReleasePage(Context ctx, GhUpdater.Info info) {
        try {
            String url = info != null ? info.htmlUrl : null;
            if (url == null || url.length() == 0) {
                String repo = (info != null && info.repoFullName != null && info.repoFullName.contains("/"))
                        ? info.repoFullName : ("iley127425658/MelodyMusic");
                url = "https://github.com/" + repo + "/releases";
            }
            Intent it = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Exception e) {
            android.widget.Toast.makeText(ctx, "无法打开浏览器：" + e.getMessage(), android.widget.Toast.LENGTH_SHORT).show();
        }
    }

    private static void showDownloadFailed(final Context ctx, final LinearLayout body, final GhUpdater.Info info, String reason) {
        clearBody(body);
        TextView t = label(ctx, "下载未完成", 16, C_RED);
        t.setTypeface(null, 1);
        body.addView(t);

        TextView m = label(ctx, reason != null && reason.length() > 0 ? reason : "网络中断或服务器响应异常，请检查网络后重试。", 12.5f, C_SUB);
        m.setLineSpacing(0, 1.25f);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        mlp.topMargin = dp(ctx, 10);
        body.addView(m, mlp);

        body.addView(spacer(ctx, 16));
        body.addView(primaryButton(ctx, "用浏览器打开发布页", new View.OnClickListener() {
            @Override public void onClick(View v) {
                openReleasePage(ctx, info);
            }
        }), btnLp(ctx, 0));

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(ctx, 12);
        TextView close = textAction(ctx, "关闭", C_SUB, false);
        close.setPadding(dp(ctx, 14), dp(ctx, 8), dp(ctx, 14), dp(ctx, 8));
        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        });
        row.addView(close);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = dp(ctx, 12);
        row.addView(primaryButton(ctx, "重试下载", new View.OnClickListener() {
            @Override public void onClick(View v) {
                beginDownload(ctx, body, info);
            }
        }), blp);
        body.addView(row, rlp);
    }


    private static void doInstall(final Context ctx, final LinearLayout body, final java.io.File file) {
        try { UpdateDownloader.installApk(ctx, file); } catch (Exception e) { handleInstallError(ctx, e); }
    }

    private static void showDownloadedActions(final Context ctx, final LinearLayout body, final java.io.File file, final GhUpdater.Info info) {
        clearBody(body);
        TextView t = label(ctx, "安装包已下载完成", 16, C_GREEN);
        t.setTypeface(null, 1);
        body.addView(t);
        TextView s = label(ctx, "SHA-256 与大小校验已通过。如未自动弹出安装界面或系统拦截了安装，请点击下方「立即安装」。", 12.5f, C_SUB);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(ctx, 8);
        body.addView(s, slp);

        body.addView(spacer(ctx, 16));
        body.addView(primaryButton(ctx, "立即安装", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    UpdateDownloader.installApk(ctx, file);
                } catch (Exception e) {
                    handleInstallError(ctx, e);
                }
            }
        }), btnLp(ctx, 0));

        LinearLayout.LayoutParams closeLp = btnLp(ctx, 8);
        TextView close = textAction(ctx, "完成", C_SUB, false);
        close.setGravity(Gravity.CENTER);
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        });
        body.addView(close, closeLp);
    }

    private static void showError(final Context ctx, final LinearLayout body, final String msg) {
        clearBody(body);
        TextView t = label(ctx, "暂时无法获取更新", 16, C_RED);
        t.setTypeface(null, 1);
        body.addView(t);

        TextView m = label(ctx, msg != null ? msg : "网络请求失败，请稍后再试。", 12.5f, C_SUB);
        m.setLineSpacing(0, 1.25f);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        mlp.topMargin = dp(ctx, 10);
        body.addView(m, mlp);

        body.addView(spacer(ctx, 18));
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);

        TextView close = textAction(ctx, "关闭", C_SUB, false);
        close.setPadding(dp(ctx, 14), dp(ctx, 8), dp(ctx, 14), dp(ctx, 8));
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (sDialog != null) sDialog.dismiss();
            }
        });
        row.addView(close);

        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = dp(ctx, 12);
        row.addView(primaryButton(ctx, "重新检查", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startCheckUi(ctx, body);
            }
        }), blp);

        body.addView(row);
        final String repoUrl = "https://github.com/" + sActiveRepo + "/releases";
        body.addView(spacer(ctx, 10));
        TextView br = textAction(ctx, "用浏览器打开发布页", C_SUB, false);
        br.setGravity(Gravity.CENTER);
        br.setPadding(0, dp(ctx, 8), 0, dp(ctx, 4));
        br.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    Intent it = new Intent(Intent.ACTION_VIEW, Uri.parse(repoUrl));
                    it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    ctx.startActivity(it);
                } catch (Throwable ignored) {}
            }
        });
        body.addView(br);
    }

    // =====================================================================
    // View styling helpers (light pastel capsule style)
    // =====================================================================

    private static int dp(Context ctx, int value) {
        return (int) (value * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static String mb(long bytes) {
        if (bytes <= 0) return "0.0";
        return String.format(java.util.Locale.US, "%.1f", bytes / 1048576.0);
    }

    private static TextView label(Context ctx, String text, float sp, int color) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTextColor(color);
        return tv;
    }

    private static View spacer(Context ctx, int dpH) {
        View v = new View(ctx);
        v.setLayoutParams(new LinearLayout.LayoutParams(1, dp(ctx, dpH)));
        return v;
    }

    private static TextView textAction(Context ctx, String text, int color, boolean bold) {
        TextView tv = label(ctx, text, 14, color);
        if (bold) tv.setTypeface(null, 1);
        return tv;
    }

    private static TextView primaryButton(Context ctx, String text, View.OnClickListener listener) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        tv.setTextColor(C_TEXT);
        tv.setTypeface(null, 1);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setPadding(dp(ctx, 24), dp(ctx, 10), dp(ctx, 24), dp(ctx, 10));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(C_BTN_BG);
        bg.setCornerRadius(dp(ctx, 22));
        bg.setStroke(1, C_BORDER);
        tv.setBackground(bg);
        tv.setMinimumHeight(dp(ctx, 40));
        if (listener != null) tv.setOnClickListener(listener);
        return tv;
    }

    private static LinearLayout.LayoutParams btnLp(Context ctx, int topMarginDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(ctx, topMarginDp);
        return lp;
    }
}
