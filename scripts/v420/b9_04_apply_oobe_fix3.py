# -*- coding: utf-8 -*-
import io, hashlib, json, shutil
from pathlib import Path

SRC = Path(r"D:\melody_final_work\b9_work\src\aurabuyfix")
DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
BK = Path(r"D:\melody_final_work\b9_work\backups_oobe_fix3")
BK.mkdir(parents=True, exist_ok=True)

for fn in ["OobeAgreementsPage.java", "OobeFeaturesPage.java", "OobeFlowView.java"]:
    shutil.copy2(str(SRC / fn), str(BK / fn))

# Snapshot b7r2 cold-start mask files in dec_clean to verify they survive untouched
snap = {}
for pat in ["smali_classes3/aurabuyfix/BootMask*.smali", "smali_classes3/aurabuyfix/MotionFx*.smali",
            "smali/btm/m/auraplayer/MainActivity.smali", "res/values/styles.xml", "res/values-night/styles.xml"]:
    for p in DEC.glob(pat):
        snap[str(p.relative_to(DEC)).replace("\\", "/")] = hashlib.sha256(p.read_bytes()).hexdigest()
(BK / "b7r2_files_snapshot.json").write_text(json.dumps(snap, indent=2), encoding="utf-8")
print("snapshot files:", len(snap))

def read(p): return io.open(str(p), encoding="utf-8").read().replace(chr(13)+chr(10), chr(10))
def write(p, t): io.open(str(p), "w", encoding="utf-8", newline="\n").write(t)

# ---- 1. OobeAgreementsPage.buildAgreements() rewrite ----
p1 = SRC / "OobeAgreementsPage.java"
t1 = read(p1)
start = t1.index("    private void buildAgreements() {")
end = t1.index("    private void buildLegalBody() {")
new_build = r'''    private void buildAgreements() {
        LinearLayout rootCol = new LinearLayout(getContext());
        rootCol.setOrientation(LinearLayout.VERTICAL);
        rootCol.setBackgroundColor(mFlow.pageBg());
        addView(rootCol, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        // Fixed top bar (always visible, never covered by status bar or scrolled away)
        rootCol.addView(mFlow.topBar(OobeStrings.t("back"), true, null),
                new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        int pad = mFlow.dp(20);

        // Middle scrollable content (title + agreement group card)
        ScrollView sv = new ScrollView(getContext());
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout col = new LinearLayout(getContext());
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(pad, 0, pad, mFlow.dp(12));
        sv.addView(col, new ScrollView.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        rootCol.addView(sv, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));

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

        // Bottom fixed section in normal flow: checkbox row above button (cannot overlap at any font scale)
        LinearLayout bottomBox = new LinearLayout(getContext());
        bottomBox.setOrientation(LinearLayout.VERTICAL);
        bottomBox.setBackgroundColor(mFlow.pageBg());
        bottomBox.setPadding(pad, mFlow.dp(8), pad, mFlow.dp(34));
        rootCol.addView(bottomBox, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        mChecked = OobeKit.agreed;
        LinearLayout checkRow = new LinearLayout(getContext());
        checkRow.setOrientation(LinearLayout.HORIZONTAL);
        checkRow.setGravity(Gravity.TOP);
        checkRow.setPadding(mFlow.dp(4), mFlow.dp(6), mFlow.dp(4), mFlow.dp(6));
        final CheckCircle circle = new CheckCircle(getContext(), mChecked);
        FrameLayout cWrap = new FrameLayout(getContext());
        cWrap.addView(circle, new FrameLayout.LayoutParams(mFlow.dp(26), mFlow.dp(26), Gravity.CENTER));
        checkRow.addView(cWrap, new LinearLayout.LayoutParams(mFlow.dp(32), mFlow.dp(32)));

        TextView txt = new TextView(getContext());
        txt.setText(OobeStrings.t("agreement_checkbox"));
        txt.setTextSize(13.5f);
        txt.setTextColor(mFlow.textSecondary());
        txt.setLineSpacing(mFlow.dp(2), 1.12f);
        LinearLayout.LayoutParams xlp = new LinearLayout.LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
        xlp.topMargin = mFlow.dp(2);
        xlp.leftMargin = mFlow.dp(6);
        checkRow.addView(txt, xlp);
        bottomBox.addView(checkRow, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        final OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(getContext(), OobeStrings.t("continue"), new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (!OobeKit.agreed) return;
                mFlow.go(OobeKit.STEP_FEATURES);
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        blp.topMargin = mFlow.dp(14);
        bottomBox.addView(btnH.root, blp);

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

        mFlow.animateIn(card, 20L, 10f);
    }

'''
t1 = t1[:start] + new_build + t1[end:]
write(p1, t1)
print("rewrote OobeAgreementsPage.buildAgreements")

# ---- 2. OobeFeaturesPage: no Z shadow, explicit back-to-front order ----
p2 = SRC / "OobeFeaturesPage.java"
t2 = read(p2)
t2 = t2.replace("            for (int i = 0; i < 4; i++) applySlotPose(i, false);\n            onLayoutChanged();",
                "            for (int i = 0; i < 4; i++) applySlotPose(i, false);\n            reorderBySlot();\n            onLayoutChanged();")
t2 = t2.replace("            v.setTranslationZ((4 - s) * 10f);",
                "            v.setElevation(0f);\n            v.setTranslationZ(0f);")
t2 = t2.replace("""        void animateToSlots(boolean anim) {
            for (int i = 0; i < 4; i++) applySlotPose(i, anim, 230L);""",
                """        private void reorderBySlot() {
            // Back-to-front drawing order keeps front card on top without casting Z shadows into corners
            for (int s = 3; s >= 0; s--) {
                for (int i = 0; i < mCards.length; i++) {
                    if (slotOf(i) == s) { bringChildToFront(mCards[i]); break; }
                }
            }
        }

        void animateToSlots(boolean anim) {
            for (int i = 0; i < 4; i++) applySlotPose(i, anim, 230L);
            reorderBySlot();""")
t2 = t2.replace("                outCard.setTranslationZ(60f);", "                bringChildToFront(outCard);")
t2 = t2.replace("                        outCard.setTranslationZ(10f);\n", "")
t2 = t2.replace("                inCard.setTranslationZ(70f);", "                bringChildToFront(inCard);")
t2 = t2.replace("""                        for (int i = 0; i < 4; i++) applySlotPose(i, false, 0L);
                        mExiting = false;""",
                """                        for (int i = 0; i < 4; i++) applySlotPose(i, false, 0L);
                        reorderBySlot();
                        mExiting = false;""")
t2 = t2.replace("""        private void rebound() {
            mDragging = false;
            for (int i = 0; i < 4; i++) applySlotPose(i, true, 220L);""",
                """        private void rebound() {
            mDragging = false;
            for (int i = 0; i < 4; i++) applySlotPose(i, true, 220L);
            reorderBySlot();""")
t2 = t2.replace("            View fv = mCards[front];", "            View fv = mCards[front];\n            bringChildToFront(fv);")
assert "setTranslationZ((4 - s)" not in t2 and "setTranslationZ(60f)" not in t2 and "setTranslationZ(70f)" not in t2 and "setTranslationZ(10f)" not in t2
assert t2.count("reorderBySlot()") >= 5
write(p2, t2)
print("updated OobeFeaturesPage (zero Z shadow, reorderBySlot)")

# ---- 3. OobeFlowView.applySystemBars: show status bar, dark/light icons on both bars, re-apply after host effects ----
p3 = SRC / "OobeFlowView.java"
t3 = read(p3)
old_bar = """    public void applySystemBars() {
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null) return;
            Window w = a.getWindow();
            w.setStatusBarColor(android.graphics.Color.TRANSPARENT);
            if (android.os.Build.VERSION.SDK_INT >= 30 && w.getInsetsController() != null) {
                w.getInsetsController().setSystemBarsAppearance(8, 8);
            }
        } catch (Throwable ignored) {}
    }"""
new_bar = """    public void applySystemBars() {
        try {
            Activity a = findActivity(getContext());
            if (a == null) a = MotionFx.topActivity();
            if (a == null) return;
            Window w = a.getWindow();
            w.setStatusBarColor(android.graphics.Color.TRANSPARENT);
            if (android.os.Build.VERSION.SDK_INT >= 30 && w.getInsetsController() != null) {
                int mask = 8 | 16;
                w.getInsetsController().setSystemBarsAppearance(dark() ? 0 : mask, mask);
                w.getInsetsController().show(android.view.WindowInsets.Type.statusBars());
            }
        } catch (Throwable ignored) {}
    }"""
assert t3.count(old_bar) == 1
t3 = t3.replace(old_bar, new_bar)
old_att = """        applySystemBars();
        registerBackCallback();"""
new_att = """        applySystemBars();
        try {
            mHandler.postDelayed(new Runnable() { @Override public void run() { applySystemBars(); } }, 180L);
            mHandler.postDelayed(new Runnable() { @Override public void run() { applySystemBars(); } }, 650L);
        } catch (Throwable ignored) {}
        registerBackCallback();"""
assert t3.count(old_att) == 1
t3 = t3.replace(old_att, new_att)
write(p3, t3)
print("updated OobeFlowView.applySystemBars")
