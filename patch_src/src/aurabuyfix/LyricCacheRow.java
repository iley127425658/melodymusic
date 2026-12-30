package aurabuyfix;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.text.format.Formatter;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class LyricCacheRow {
    private LyricCacheRow() {}

    public static String summary() {
        try {
            Context ctx = MotionFx.appContext();
            long sz = LyricDiskCache.sizeBytes();
            if (ctx != null) return Formatter.formatFileSize(ctx, sz) + " · 点击单独清除";
            return (sz / 1024) + " KB";
        } catch (Throwable ignored) { return "0 KB"; }
    }

    public static void render(Object composer) {
        if (composer == null) return;
        NativeRow.row(composer, 0x5b7d2001, "歌词缓存", summary(), new Runnable() {
            @Override public void run() { try { confirmClear(); } catch (Throwable ignored) {} }
        });
    }

    private static void confirmClear() {
        Activity act = MotionFx.topActivity();
        if (act == null || act.isFinishing()) return;
        final Context ctx = act;
        final Dialog[] holder = new Dialog[1];
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = UiScale.dp(ctx, 20);
        box.setPadding(pad, UiScale.dp(ctx, 4), pad, UiScale.dp(ctx, 12));

        TextView tv = new TextView(ctx);
        tv.setText("当前占用 " + summary() + "\n将同时清空磁盘缓存与内存歌词缓存，不影响歌曲与下载文件。");
        tv.setTextColor(UiScale.isDark(ctx) ? 0xFF98989D : 0xFF6E6E73);
        UiScale.setText(tv, 14f);
        box.addView(tv);

        Button btn = NativeUi.pillBtn(ctx, "清除歌词缓存");
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.topMargin = UiScale.dp(ctx, 20);
        box.addView(btn, blp);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    v.performHapticFeedback(1);
                    LyricHttpCache.clearAll();
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        @Override public void run() {
                            try { android.widget.Toast.makeText(ctx, "歌词缓存已清除", android.widget.Toast.LENGTH_SHORT).show(); } catch (Throwable ignored) {}
                            try { if (holder[0] != null) holder[0].dismiss(); } catch (Throwable ignored) {}
                        }
                    }, 80L);
                } catch (Throwable ignored) {}
            }
        });

        Object d = NativeUi.showLightDialog(ctx, "歌词缓存", box, true, null);
        if (d instanceof Dialog) holder[0] = (Dialog) d;
    }
}
