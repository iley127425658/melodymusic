package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/** Step 4: Explore features with infinite 4-card stack deck, dots & Canvas art cards. */
public final class OobeFeaturesPage extends FrameLayout {
    private static final int[] ACCENTS = {0xFF0071E3, 0xFF34C759, 0xFFFF9F0A, 0xFFAF52DE};
    private final OobeFlowView mFlow;
    private final DeckLayout mDeck;
    private final List<TextView> mDotViews = new ArrayList<>();

    public OobeFeaturesPage(final OobeFlowView flow) {
        super(flow.getContext());
        mFlow = flow;
        setBackgroundColor(flow.cleanBg());
        ContextHolder.ch = getContext();

        // Top bar
        View bar = flow.topBar(OobeStrings.t("back"), true, null);
        addView(bar, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP));

        TextView title = OobeFlowView.bigTitle(getContext(), OobeStrings.t("features_title"), flow.dark(), Gravity.CENTER);
        TextView sub = new TextView(getContext());
        sub.setText(OobeStrings.t("features_subtitle"));
        sub.setTextSize(15f);
        sub.setTextColor(flow.textSecondary());
        sub.setGravity(Gravity.CENTER);

        LinearLayout header = new LinearLayout(getContext());
        header.setOrientation(LinearLayout.VERTICAL);
        header.addView(title);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        slp.topMargin = flow.dp(6);
        header.addView(sub, slp);
        FrameLayout.LayoutParams hlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP);
        hlp.topMargin = flow.dp(82);
        addView(header, hlp);

        // Deck container
        mDeck = new DeckLayout(getContext(), flow);
        FrameLayout.LayoutParams dlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, flow.dp(372), Gravity.CENTER);
        dlp.leftMargin = flow.dp(16);
        dlp.rightMargin = flow.dp(16);
        dlp.topMargin = flow.dp(12);
        addView(mDeck, dlp);

        // Indicator dots
        LinearLayout dotRow = new LinearLayout(getContext());
        dotRow.setOrientation(LinearLayout.HORIZONTAL);
        dotRow.setGravity(Gravity.CENTER);
        for (int i = 0; i < 4; i++) {
            final int idx = i;
            TextView dot = new TextView(getContext());
            dot.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { mDeck.jumpTo(idx); }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(flow.dp(i == OobeKit.cardIndex ? 22 : 7), flow.dp(7));
            lp.leftMargin = flow.dp(4);
            lp.rightMargin = flow.dp(4);
            dotRow.addView(dot, lp);
            mDotViews.add(dot);
        }
        FrameLayout.LayoutParams drlp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        drlp.bottomMargin = flow.dp(188);
        addView(dotRow, drlp);

        TextView hint = new TextView(getContext());
        hint.setText(OobeStrings.t("features_hint"));
        hint.setTextSize(12.5f);
        hint.setTextColor(flow.textSecondary());
        hint.setAlpha(0.78f);
        hint.setGravity(Gravity.CENTER);
        FrameLayout.LayoutParams hilp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        hilp.bottomMargin = flow.dp(144);
        addView(hint, hilp);

        OobeFlowView.ButtonViewHolder btnH = OobeFlowView.pillButton(getContext(), OobeStrings.t("continue"), new View.OnClickListener() {
            @Override public void onClick(View v) { flow.go(OobeKit.STEP_COMPLETE); }
        });
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        flp.leftMargin = flow.dp(24);
        flp.rightMargin = flow.dp(24);
        flp.bottomMargin = flow.dp(48);
        addView(btnH.root, flp);

        mDeck.onLayoutChanged();
        mFlow.post(new Runnable() {
            @Override public void run() { mDeck.animateToSlots(false); }
        });
        refreshDots();
    }

    private static class ContextHolder { static android.content.Context ch; }

    private void refreshDots() {
        int accent = ACCENTS[((OobeKit.cardIndex % 4) + 4) % 4];
        for (int i = 0; i < mDotViews.size(); i++) {
            TextView d = mDotViews.get(i);
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            g.setColor(i == OobeKit.cardIndex ? accent : (accent & 0x00FFFFFF | 0x55000000));
            d.setBackground(g);
            LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) d.getLayoutParams();
            lp.width = mFlow.dp(i == OobeKit.cardIndex ? 22 : 7);
            lp.height = mFlow.dp(7);
            d.setLayoutParams(lp);
        }
    }

    private static final class DeckLayout extends FrameLayout {
        private final OobeFlowView mFlow;
        private final View[] mCards = new View[4];
        private final OobeFeatureArt[] mArts = new OobeFeatureArt[4];
        private float mStartX, mDownX, mDownY;
        private boolean mDragging = false;
        private boolean mExiting = false;
        private long mDownTime = 0L;

        DeckLayout(android.content.Context ctx, OobeFlowView flow) {
            super(ctx);
            mFlow = flow;
            setClipChildren(false);
            for (int i = 0; i < 4; i++) {
                View card = buildCard(i);
                mCards[i] = card;
                addView(card, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
            }
            for (int i = 0; i < 4; i++) applySlotPose(i, false);
            reorderBySlot();
            onLayoutChanged();
        }

        private View buildCard(int idx) {
            int accent = ACCENTS[idx];
            FrameLayout card = new FrameLayout(getContext());
            card.setClipToOutline(true);
            card.setOutlineProvider(new ViewOutlineProvider() {
                @Override public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), mFlow.dp(28));
                }
            });
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(mFlow.dark() ? 0xFF1C1C1E : Color.WHITE);
            bg.setCornerRadius(mFlow.dp(28));
            bg.setStroke(1, mFlow.dark() ? 0xFF2C2C2E : 0xFFE5E5EA);
            card.setBackground(bg);

            TextView badge = new TextView(getContext());
            badge.setText(OobeStrings.t("feat" + (idx + 1) + "_badge"));
            badge.setTextSize(12f);
            badge.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            badge.setTextColor(accent);
            badge.setGravity(Gravity.CENTER);
            GradientDrawable bb = new GradientDrawable();
            bb.setCornerRadius(mFlow.dp(12));
            bb.setColor((accent & 0x00FFFFFF) | 0x1E000000);
            badge.setBackground(bb);
            badge.setPadding(mFlow.dp(11), mFlow.dp(5), mFlow.dp(11), mFlow.dp(5));
            FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            blp.leftMargin = mFlow.dp(20);
            blp.topMargin = mFlow.dp(20);
            card.addView(badge, blp);

            TextView title = new TextView(getContext());
            title.setText(OobeStrings.t("feat" + (idx + 1) + "_title"));
            title.setTextSize(22f);
            title.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            title.setTextColor(mFlow.textPrimary());
            FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            tlp.leftMargin = mFlow.dp(20);
            tlp.rightMargin = mFlow.dp(20);
            tlp.topMargin = mFlow.dp(58);
            card.addView(title, tlp);

            TextView desc = new TextView(getContext());
            desc.setText(OobeStrings.t("feat" + (idx + 1) + "_desc"));
            desc.setTextSize(14.5f);
            desc.setTextColor(mFlow.textSecondary());
            desc.setLineSpacing(mFlow.dp(3), 1.1f);
            FrameLayout.LayoutParams dlp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
            dlp.leftMargin = mFlow.dp(20);
            dlp.rightMargin = mFlow.dp(20);
            dlp.topMargin = mFlow.dp(94);
            card.addView(desc, dlp);

            OobeFeatureArt art = new OobeFeatureArt(getContext(), idx, accent);
            mArts[idx] = art;
            FrameLayout.LayoutParams alp = new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, mFlow.dp(200), Gravity.BOTTOM);
            alp.bottomMargin = mFlow.dp(6);
            card.addView(art, alp);

            card.setContentDescription(OobeStrings.t("feat" + (idx + 1) + "_title"));
            return card;
        }

        private int slotOf(int cardIdx) {
            int s = (cardIdx - OobeKit.cardIndex) % 4;
            if (s < 0) s += 4;
            return s;
        }

        private static int dp(android.content.Context c, float v) { return UiScale.dp(c, v); }
        private void applySlotPose(int cardIdx, boolean anim) { applySlotPose(cardIdx, anim, 230L); }
        private void applySlotPose(int cardIdx, boolean anim, long dur) {
            View v = mCards[cardIdx];
            float w = getWidth() > 0 ? getWidth() : dp(getContext(), 360);
            int s = slotOf(cardIdx);
            float tx = 0f, ty = 0f, rot = 0f, scale = 1f, alpha = 1f;
            if (s == 1) { tx = dp(getContext(), 6); ty = dp(getContext(), 6); rot = 2.6f; scale = 0.955f; alpha = 0.90f; }
            else if (s == 2) { tx = -dp(getContext(), 7); ty = dp(getContext(), 11); rot = -3.2f; scale = 0.91f; alpha = 0.76f; }
            else if (s == 3) { tx = dp(getContext(), 8); ty = dp(getContext(), 13); rot = 4.0f; scale = 0.875f; alpha = 0f; }
            v.setPivotX(w * 0.5f);
            v.setPivotY(getHeight() * 0.5f);
            v.setElevation(0f);
            v.setTranslationZ(0f);
            if (!anim) {
                v.animate().cancel();
                v.setTranslationX(tx); v.setTranslationY(ty); v.setRotation(rot);
                v.setScaleX(scale); v.setScaleY(scale); v.setAlpha(alpha);
            } else {
                v.animate().translationX(tx).translationY(ty).rotation(rot).scaleX(scale).scaleY(scale).alpha(alpha)
                        .setDuration(dur).setInterpolator(EASE_DECK).setListener(null).start();
            }
        }

        private static final android.view.animation.Interpolator EASE_DECK = new DecelerateInterpolator();

        void onLayoutChanged() {
            updateArtActive();
        }

        void updateArtActive() {
            for (int i = 0; i < 4; i++) {
                boolean on = (i == OobeKit.cardIndex && !mDragging && !mExiting);
                mArts[i].setActive(on);
            }
        }

        void jumpTo(int target) {
            int idx = ((target % 4) + 4) % 4;
            if (mExiting) return;
            OobeKit.cardIndex = idx;
            animateToSlots(true);
        }

        private void reorderBySlot() {
            // Back-to-front drawing order keeps front card on top without casting Z shadows into corners
            for (int s = 3; s >= 0; s--) {
                for (int i = 0; i < mCards.length; i++) {
                    if (slotOf(i) == s) { bringChildToFront(mCards[i]); break; }
                }
            }
        }

        void animateToSlots(boolean anim) {
            for (int i = 0; i < 4; i++) applySlotPose(i, anim, 230L);
            reorderBySlot();
            ((OobeFeaturesPage) getParentRef()).refreshDots();
            updateArtActive();
        }

        private OobeFeaturesPage getParentRef() {
            return (OobeFeaturesPage) getParent();
        }

        private void next() { turn(+1); }
        private void prev() { turn(-1); }

        private void turn(final int delta) {
            if (mExiting) return;
            mExiting = true;
            final int oldIdx = OobeKit.cardIndex;
            final int w = getWidth() > 0 ? getWidth() : dp(getContext(), 360);
            final View outCard = mCards[oldIdx];

            if (delta > 0) {
                // out card flies left & fades while others promote to their new slots
                outCard.animate().cancel();
                bringChildToFront(outCard);
                outCard.animate().translationX(-w * 0.55f).alpha(0f).rotation(-10f)
                        .setDuration(200L).setInterpolator(EASE_DECK).start();
                OobeKit.cardIndex = ((oldIdx + 1) % 4);
                for (int i = 0; i < 4; i++) {
                    if (i != oldIdx) applySlotPose(i, true, 230L);
                }
                postDelayed(new Runnable() {
                    @Override public void run() {
                        applySlotPose(oldIdx, false, 0L);
                        mExiting = false;
                        ((OobeFeaturesPage) getParentRef()).refreshDots();
                        updateArtActive();
                    }
                }, 230L);
            } else {
                // last card comes in from left to front; current front goes to back-1
                int newIdx = ((oldIdx - 1) % 4 + 4) % 4;
                final View inCard = mCards[newIdx];
                inCard.setPivotX(w * 0.5f);
                bringChildToFront(inCard);
                inCard.setTranslationX(-w * 0.45f);
                inCard.setRotation(-9f);
                inCard.setAlpha(0f);
                inCard.animate().translationX(0f).alpha(1f).rotation(0f).scaleX(1f).scaleY(1f)
                        .setDuration(230L).setInterpolator(EASE_DECK).start();
                OobeKit.cardIndex = newIdx;
                for (int i = 0; i < 4; i++) {
                    if (i != newIdx) applySlotPose(i, true, 230L);
                }
                postDelayed(new Runnable() {
                    @Override public void run() {
                        for (int i = 0; i < 4; i++) applySlotPose(i, false, 0L);
                        reorderBySlot();
                        mExiting = false;
                        ((OobeFeaturesPage) getParentRef()).refreshDots();
                        updateArtActive();
                    }
                }, 230L);
            }
            updateArtActive();
        }

        private void rebound() {
            mDragging = false;
            for (int i = 0; i < 4; i++) applySlotPose(i, true, 220L);
            reorderBySlot();
            updateArtActive();
        }

        @Override public boolean onTouchEvent(MotionEvent e) { return true; }

        @Override public boolean onInterceptTouchEvent(MotionEvent e) {
            return true;
        }

        @Override public boolean dispatchTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            int slop = dp(getContext(), 8);
            if (action == MotionEvent.ACTION_DOWN) {
                mStartX = e.getX();
                mDownX = mStartX;
                mDownY = e.getY();
                mDownTime = System.currentTimeMillis();
                mDragging = false;
                return true;
            }
            if (mExiting) return true;
            if (action == MotionEvent.ACTION_MOVE) {
                float dx = e.getX() - mStartX;
                if (!mDragging && Math.abs(dx) > slop) {
                    mDragging = true;
                    updateArtActive();
                }
                if (mDragging) {
                    applyDragPose(dx);
                }
                return true;
            }
            if (action == MotionEvent.ACTION_UP) {
                float dx = e.getX() - mStartX;
                float th = dp(getContext(), 56);
                if (!mDragging && Math.abs(dx) < slop && (System.currentTimeMillis() - mDownTime) < 400L) {
                    float w = getWidth() > 0 ? getWidth() : 360f;
                    if (mDownX < w * 0.5f) prev(); else next();
                } else if (dx < -th) {
                    next();
                } else if (dx > th) {
                    prev();
                } else {
                    rebound();
                }
                mDragging = false;
                return true;
            }
            if (action == MotionEvent.ACTION_CANCEL) {
                rebound();
                return true;
            }
            return true;
        }

        private void applyDragPose(float dx) {
            float w = getWidth() > 0 ? getWidth() : 360f;
            int front = OobeKit.cardIndex;
            View fv = mCards[front];
            bringChildToFront(fv);
            fv.setPivotX(w * 0.5f);
            fv.setTranslationX(dx);
            fv.setRotation((dx / w) * 5.5f);
            float s = 1f + 0.012f * Math.min(1f, Math.abs(dx) / (float) dp(getContext(), 60));
            fv.setScaleX(s); fv.setScaleY(s);

            float p = Math.min(1f, Math.abs(dx) / (w * 0.45f));
            for (int i = 0; i < 4; i++) {
                if (i == front) continue;
                int slot = slotOf(i);
                if (slot > 2) continue;
                View bv = mCards[i];
                bv.setPivotX(w * 0.5f);
                if (slot == 1) {
                    float tx1 = dp(getContext(), 6) + Math.abs(dx) * 0.06f * (dx >= 0 ? 1f : -1f);
                    float rot1 = 2.6f + (dx / w) * 14f;
                    // blend toward front pose by p
                    bv.setTranslationX(tx1 * (1f - p * 0.6f));
                    bv.setTranslationY(dp(getContext(), 6) * (1f - p * 0.6f));
                    bv.setRotation(rot1 * (1f - p * 0.5f));
                    float sc = 0.955f + (1f - 0.955f) * p * 0.5f;
                    bv.setScaleX(sc); bv.setScaleY(sc);
                } else if (slot == 2) {
                    float tx2 = -dp(getContext(), 7) - Math.abs(dx) * 0.05f * (dx >= 0 ? 1f : -1f);
                    float rot2 = -3.2f + (dx / w) * 10f;
                    bv.setTranslationX(tx2);
                    bv.setTranslationY(dp(getContext(), 11));
                    bv.setRotation(rot2);
                }
            }
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (mDeck != null) mDeck.updateArtActive();
    }
}
