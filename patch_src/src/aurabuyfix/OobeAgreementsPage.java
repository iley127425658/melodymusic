package aurabuyfix;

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
