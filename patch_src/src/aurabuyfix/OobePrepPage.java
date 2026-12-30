package aurabuyfix;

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

        g1.addView(buildPermRow(mAudioPerm, OobeStrings.t("audio_perm_title"), OobeStrings.t("audio_perm_hint"), Build.VERSION.SDK_INT >= 33, true));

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
        android.view.View langRow = flow.settingRow(OobeStrings.t("language"), null, OobeStrings.langNativeName(lang), true, new android.view.View.OnClickListener() {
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
            if (a == null) a = aurabuyfix.MotionFx.topActivity();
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
