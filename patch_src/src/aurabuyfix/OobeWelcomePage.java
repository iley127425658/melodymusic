package aurabuyfix;

import android.graphics.Color;
import android.view.Gravity;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Step 1: Welcome screen. */
public final class OobeWelcomePage extends FrameLayout {
    public OobeWelcomePage(final OobeFlowView flow) {
        super(flow.getContext());
        setBackgroundColor(flow.cleanBg());
        int sw = getResources().getDisplayMetrics().widthPixels;
        int sh = getResources().getDisplayMetrics().heightPixels;

        LinearLayout col = new LinearLayout(flow.getContext());
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.START);
        int pad = flow.dp(24);
        col.setPadding(pad, 0, pad, 0);

        LinearLayout.LayoutParams sp1 = new LinearLayout.LayoutParams(1, (int) (sh * 0.22f));
        col.addView(new android.view.View(flow.getContext()), sp1);

        TextView title = new TextView(flow.getContext());
        title.setText(OobeStrings.t("welcome_title"));
        title.setTextSize(34f);
        title.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        title.setTextColor(flow.textPrimary());
        col.addView(title);

        TextView brand = new TextView(flow.getContext());
        brand.setText(OobeStrings.t("brand"));
        brand.setTextSize(44f);
        brand.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        brand.setTextColor(flow.accent());
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.topMargin = flow.dp(2);
        col.addView(brand, blp);

        TextView tag = new TextView(flow.getContext());
        tag.setText(OobeStrings.t("welcome_tagline"));
        tag.setTextSize(21f);
        tag.setTextColor(flow.textSecondary());
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = flow.dp(20);
        col.addView(tag, tlp);

        addView(col, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START));

        OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(flow.getContext(), OobeStrings.t("continue"), new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) {
                flow.go(OobeKit.STEP_PREP);
            }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = pad;
        flp.rightMargin = pad;
        flp.bottomMargin = flow.dp(56);
        addView(btnH.root, flp);

        flow.animateIn(title, 40L, 12f);
        flow.animateIn(brand, 110L, 12f);
        flow.animateIn(tag, 180L, 12f);
        flow.animateIn(btnH.root, 260L, 8f);
    }
}
