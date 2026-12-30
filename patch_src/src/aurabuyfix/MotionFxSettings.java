package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.ViewParent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/** Settings row and three-tier selector dialog for MotionFx. */
public final class MotionFxSettings {
    private static final int[] LABELS = {0, 1, 2};

    private static Dialog sLastDialog;

    private MotionFxSettings() {}

    public static void renderRow(Object composer) {
        if (composer == null) return;
        NativeRow.row(composer, 0x5b7a2101, "动效强度", summary(), new Runnable() {
            @Override public void run() {
                try { showOptions(); } catch (Throwable ignored) {}
            }
        });
    }

    public static String summary() {
        int l = MotionFx.level();
        String base = l == 1 ? "精简" : (l == 2 ? "关闭" : "完整");
        Context ctx = MotionFx.appContext();
        if (ctx != null && MotionFx.effectiveLevel() != l) {
            base = base + " · 省电中按精简运行";
        }
        return base;
    }

    private static void showOptions() {
        Activity act = MotionFx.topActivity();
        if (act == null || act.isFinishing()) return;
        final Context ctx = act;
        final int cur = MotionFx.level();
        final Dialog dlg;
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = UiScale.dp(ctx, 20);
        box.setPadding(pad, UiScale.dp(ctx, 4), pad, UiScale.dp(ctx, 12));

        String[] names = {"完整", "精简", "关闭"};
        String[] descs = {
            "全部动效按统一参数执行",
            "去掉回弹、视差、缩放与跟手预览，保留短淡化",
            "转场与入场瞬时完成，常驻动态照常运行"
        };
        final List<TextView> checks = new ArrayList<>();
        final List<LinearLayout> rows = new ArrayList<>();

        for (int i = 0; i < 3; i++) {
            final int idx = i;
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(UiScale.dp(ctx, 14), UiScale.dp(ctx, 12), UiScale.dp(ctx, 14), UiScale.dp(ctx, 12));
            row.setClickable(true);
            row.setFocusable(true);

            LinearLayout texts = new LinearLayout(ctx);
            texts.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
            row.addView(texts, tlp);

            TextView title = new TextView(ctx);
            title.setText(names[i]);
            title.setTextColor(UiScale.isDark(ctx) ? 0xFFF5F5F7 : 0xFF1D1D1F);
            UiScale.setText(title, 16f);
            texts.addView(title);

            TextView sub = new TextView(ctx);
            sub.setText(descs[i]);
            sub.setTextColor(UiScale.isDark(ctx) ? 0xFF98989D : 0xFF6E6E73);
            sub.setPadding(0, UiScale.dp(ctx, 3), 0, 0);
            UiScale.setText(sub, 12.5f);
            texts.addView(sub);

            TextView check = new TextView(ctx);
            check.setText("✓");
            check.setTextColor(0xFF0071E3);
            check.setTypeface(Typeface.DEFAULT_BOLD);
            UiScale.setText(check, 18f);
            check.setVisibility(i == cur ? View.VISIBLE : View.INVISIBLE);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            clp.leftMargin = UiScale.dp(ctx, 12);
            row.addView(check, clp);
            checks.add(check);

            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(UiScale.dp(ctx, 14));
            gd.setColor(i == cur ? (UiScale.isDark(ctx) ? 0x242B7DE9 : 0x1A0071E3) : (UiScale.isDark(ctx) ? 0xFF1C1C1E : 0xFFF5F5F7));
            row.setBackground(gd);
            rows.add(row);

            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            rlp.topMargin = i == 0 ? 0 : UiScale.dp(ctx, 8);
            box.addView(row, rlp);

            row.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    try {
                        v.performHapticFeedback(1);
                        MotionFx.setLevel(LABELS[idx]);
                        for (int k = 0; k < checks.size(); k++) {
                            checks.get(k).setVisibility(k == idx ? View.VISIBLE : View.INVISIBLE);
                        }
                        dismissDialogLater(v);
                    } catch (Throwable ignored) {}
                }
            });
        }

        Dialog shown = null;
        try {
            Object d = NativeUi.showLightDialog(ctx, "动效强度", box, true, null);
            if (d instanceof Dialog) shown = (Dialog) d;
        } catch (Throwable ignored) {}
        if (shown != null) sLastDialog = shown;
    }

    private static void dismissDialogLater(final View v) {
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override public void run() {
                try {
                    if (sLastDialog != null && sLastDialog.isShowing()) sLastDialog.dismiss();
                } catch (Throwable ignored) {}
            }
        }, 220L);
    }
}
