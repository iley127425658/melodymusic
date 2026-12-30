package aurabuyfix;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Ambient soundscape dialog in unified native light style with MotionDialogShell animations. */
public final class AmbientDialogUi {
    private static final int BLUE = 0xFF3482FF;
    private static final int CARD = 0xFFFFFFFF;
    private static final int TXT = 0xFF111111;
    private static final int SUB = 0xFF626262;
    private static final int GROUP = 0xFF8A8EA5;
    private static final int TRACK_OFF = 0xFFE9EAF0;
    private static final int LIGHT_BLUE = 0xFFE8F1FF;

    private static final String[] LAYER_NAMES = {"黑胶", "雨声", "篝火", "海洋潮汐"};

    private AmbientDialogUi() {}

    public static void show(final Runnable afterChange, boolean fromPlayerMenu) {
        try { AmbientSynth.init(); } catch (Throwable ignored) {}
        if (Looper.myLooper() != Looper.getMainLooper()) {
            try {
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override public void run() { showInternal(afterChange); }
                });
                return;
            } catch (Throwable ignored) {}
        }
        showInternal(afterChange);
    }

    private static Context getCtx() {
        try {
            Object act = Class.forName("aurabuyfix.HubEnv").getMethod("topActivity").invoke(null, new Object[0]);
            if (act instanceof Activity && !((Activity) act).isFinishing()) return (Context) act;
        } catch (Throwable ignored) {}
        try {
            Object dc = Class.forName("aurabuyfix.HubEnv").getMethod("dialogContext").invoke(null, new Object[0]);
            if (dc instanceof Context) return (Context) dc;
        } catch (Throwable ignored) {}
        try {
            Object app = Class.forName("aurabuyfix.Bridge").getMethod("getAppContext").invoke(null, new Object[0]);
            if (app instanceof Context) return (Context) app;
        } catch (Throwable ignored) {}
        return null;
    }

    private static void notifyChanged(Runnable afterChange) {
        if (afterChange != null) {
            try { afterChange.run(); } catch (Throwable ignored) {}
        }
    }

    private static void showInternal(final Runnable afterChange) {
        final Context ctx = getCtx();
        if (ctx == null) return;
        try { AmbientSynth.init(); } catch (Throwable ignored) {}

        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---------- Top control card ----------
        final LinearLayout mainCard = card(ctx, root, 0f);

        final TextView[] statusHolder = new TextView[1];
        final BlueSwitch[] masterSw = new BlueSwitch[1];
        final BlueSwitch[] followSw = new BlueSwitch[1];

        LinearLayout masterRow = row(ctx, mainCard);
        LinearLayout masterTexts = texts(ctx, "开启伴听氛围声", "");
        statusHolder[0] = (TextView) masterTexts.getChildAt(1);
        masterRow.addView(masterTexts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        masterSw[0] = new BlueSwitch(ctx);
        masterSw[0].setChecked(AmbientSynth.isEnabled(), false);
        masterSw[0].setOnChange(new BlueSwitch.OnChange() {
            @Override public void onChanged(boolean v) {
                AmbientSynth.setEnabled(v);
                if (v && !AmbientSynth.hasAnyLevel()) {
                    try { AmbientSynth.applyPreset(0); } catch (Throwable ignored) {}
                }
                notifyChanged(afterChange);
            }
        });
        masterRow.addView(masterSw[0], lpSwitch(ctx));
        masterRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { masterSw[0].toggle(); }
        });
        addToCard(mainCard, masterRow);

        // Master volume slider
        LinearLayout volWrap = new LinearLayout(ctx);
        volWrap.setOrientation(LinearLayout.VERTICAL);
        volWrap.setPadding(dp(ctx, 16f), dp(ctx, 4f), dp(ctx, 16f), dp(ctx, 10f));
        final LinearLayout volHead = new LinearLayout(ctx);
        volHead.setOrientation(LinearLayout.HORIZONTAL);
        volHead.setGravity(Gravity.CENTER_VERTICAL);
        TextView volTitle = label(ctx, "主音量", 15f, TXT, true);
        volHead.addView(volTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final TextView volVal = label(ctx, pct(AmbientSynth.masterVolume()), 13f, SUB, false);
        volHead.addView(volVal);
        volWrap.addView(volHead);
        final BlueSlider volSlider = new BlueSlider(ctx);
        volSlider.setValue(AmbientSynth.masterVolume(), false);
        volSlider.setListener(new BlueSlider.Listener() {
            @Override public void onChanging(float v) {
                volVal.setText(pct(v));
                AmbientSynth.setMasterVolume(v);
            }
            @Override public void onFinished() { notifyChanged(afterChange); }
        });
        volWrap.addView(volSlider, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 32f)));
        addToCard(mainCard, volWrap);

        // Follow playback row
        LinearLayout followRow = row(ctx, mainCard);
        followRow.addView(texts(ctx, "跟随音乐播放", "暂停音乐时自动收起环境声"), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        followSw[0] = new BlueSwitch(ctx);
        followSw[0].setChecked(AmbientSynth.isFollowPlayback(), false);
        followSw[0].setOnChange(new BlueSwitch.OnChange() {
            @Override public void onChanged(boolean v) {
                AmbientSynth.setFollowPlayback(v);
                notifyChanged(afterChange);
            }
        });
        followRow.addView(followSw[0], lpSwitch(ctx));
        followRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { followSw[0].toggle(); }
        });
        addToCard(mainCard, followRow);

        // ---------- Presets 2x2 ----------
        groupTitle(ctx, root, "场景预设", 16f);
        final View[] presetCards = new View[4];
        final TextView[] presetSubs = new TextView[4];
        for (int rowIdx = 0; rowIdx < 2; rowIdx++) {
            LinearLayout gridRow = new LinearLayout(ctx);
            gridRow.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams grLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            grLp.leftMargin = dp(ctx, 14f);
            grLp.rightMargin = dp(ctx, 14f);
            grLp.topMargin = rowIdx == 0 ? 0 : dp(ctx, 10f);
            root.addView(gridRow, grLp);
            for (int colIdx = 0; colIdx < 2; colIdx++) {
                final int idx = rowIdx * 2 + colIdx;
                LinearLayout pc = new LinearLayout(ctx);
                pc.setOrientation(LinearLayout.VERTICAL);
                pc.setPadding(dp(ctx, 14f), dp(ctx, 13f), dp(ctx, 14f), dp(ctx, 13f));
                TextView name = label(ctx, AmbientSynth.PRESET_NAMES[idx], 15f, TXT, true);
                pc.addView(name);
                TextView sub = label(ctx, "", 11.5f, SUB, false);
                LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                sLp.topMargin = dp(ctx, 4f);
                pc.addView(sub, sLp);
                presetCards[idx] = pc;
                presetSubs[idx] = sub;
                LinearLayout.LayoutParams pcLp = new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (colIdx == 0) pcLp.rightMargin = dp(ctx, 5f); else pcLp.leftMargin = dp(ctx, 5f);
                gridRow.addView(pc, pcLp);
                pc.setClickable(true);
                pc.setOnTouchListener(new View.OnTouchListener() {
                    @Override public boolean onTouch(View v, MotionEvent e) {
                        int a = e.getActionMasked();
                        if (a == MotionEvent.ACTION_DOWN) {
                            v.animate().scaleX(0.96f).scaleY(0.96f).setDuration(110).start();
                        } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                            v.animate().scaleX(1f).scaleY(1f).setDuration(180).start();
                        }
                        return false;
                    }
                });
                pc.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        try {
                            AmbientSynth.applyPreset(idx);
                            if (!AmbientSynth.isEnabled()) AmbientSynth.setEnabled(true);
                        } catch (Throwable ignored) {}
                        notifyChanged(afterChange);
                    }
                });
            }
        }

        // ---------- Layers card ----------
        groupTitle(ctx, root, "声音分层", 18f);
        LinearLayout layerCard = card(ctx, root, 0f);
        final TextView[] layerVals = new TextView[4];
        final BlueSlider[] layerSliders = new BlueSlider[4];
        for (int i = 0; i < 4; i++) {
            final int li = i;
            LinearLayout wrap = new LinearLayout(ctx);
            wrap.setOrientation(LinearLayout.VERTICAL);
            wrap.setPadding(dp(ctx, 16f), dp(ctx, 8f), dp(ctx, 16f), i == 3 ? dp(ctx, 10f) : dp(ctx, 4f));
            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            head.addView(label(ctx, LAYER_NAMES[i], 15f, TXT, false), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            final float lv = layerLevel(i);
            layerVals[i] = label(ctx, pct(lv), 13f, SUB, false);
            head.addView(layerVals[i]);
            wrap.addView(head);
            layerSliders[i] = new BlueSlider(ctx);
            layerSliders[i].setValue(lv, false);
            final TextView valRef = layerVals[i];
            layerSliders[i].setListener(new BlueSlider.Listener() {
                @Override public void onChanging(float v) {
                    valRef.setText(pct(v));
                    AmbientSynth.setLayer(li, v);
                }
                @Override public void onFinished() { notifyChanged(afterChange); }
            });
            wrap.addView(layerSliders[i], new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 30f)));
            addToCard(layerCard, wrap);
        }

        // ---------- Done button ----------
        TextView done = label(ctx, "完成", 16f, BLUE, true);
        done.setGravity(Gravity.CENTER);
        GradientDrawable doneBg = new GradientDrawable();
        doneBg.setColor(LIGHT_BLUE);
        doneBg.setCornerRadius(dp(ctx, 22f));
        done.setBackground(doneBg);
        done.setClickable(true);
        final Dialog[] dRef = new Dialog[1];
        done.setOnTouchListener(new View.OnTouchListener() {
            @Override public boolean onTouch(View v, MotionEvent e) {
                int a = e.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) v.setAlpha(0.7f);
                else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) v.setAlpha(1f);
                return false;
            }
        });
        done.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dRef[0] != null) {
                    MotionDialogShell.closeDialogAnimated(dRef[0], root);
                }
            }
        });
        LinearLayout.LayoutParams doneLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 44f));
        doneLp.leftMargin = dp(ctx, 16f);
        doneLp.rightMargin = dp(ctx, 16f);
        doneLp.topMargin = dp(ctx, 18f);
        root.addView(done, doneLp);

        // ---------- Refresh runnable ----------
        final Handler handler = new Handler(Looper.getMainLooper());
        final Runnable refresh = new Runnable() {
            @Override public void run() {
                try {
                    boolean en = AmbientSynth.isEnabled();
                    masterSw[0].setChecked(en, true);
                    followSw[0].setChecked(AmbientSynth.isFollowPlayback(), true);
                    String st;
                    if (!en) st = "已关闭";
                    else if (AmbientSynth.isOutputting()) st = "正在轻柔播放";
                    else st = "已开启 · 随音乐响起";
                    statusHolder[0].setText(st);
                    volVal.setText(pct(AmbientSynth.masterVolume()));
                    volSlider.setValue(AmbientSynth.masterVolume(), true);
                    for (int i = 0; i < 4; i++) {
                        float v = layerLevel(i);
                        layerVals[i].setText(pct(v));
                        layerSliders[i].setValue(v, true);
                    }
                    String activeId = AmbientSynth.activePresetId();
                    for (int i = 0; i < 4; i++) {
                        boolean sel = activeId != null && activeId.equals(AmbientSynth.PRESET_IDS[i]);
                        stylePreset(ctx, presetCards[i], presetSubs[i], sel);
                    }
                } catch (Throwable ignored) {}
            }
        };
        final boolean[] alive = {true};
        final Runnable stopper = new Runnable() {
            @Override public void run() {
                alive[0] = false;
                handler.removeCallbacks(refresh);
            }
        };
        // periodic refresh loop
        final Runnable tick = new Runnable() {
            @Override public void run() {
                if (!alive[0]) return;
                try { refresh.run(); } catch (Throwable ignored) {}
                handler.postDelayed(this, 1000L);
            }
        };

        Runnable onDismiss = new Runnable() {
            @Override public void run() {
                try { stopper.run(); } catch (Throwable ignored) {}
                notifyChanged(afterChange);
            }
        };

        Dialog d = null;
        try {
            d = MotionDialogShell.show5(ctx, "伴听氛围声", root, true, onDismiss);
        } catch (Throwable t) {
            d = null;
        }
        if (d == null) {
            try {
                d = MotionDialogShell.show4(ctx, "伴听氛围声", root, true);
            } catch (Throwable ignored) {}
        }
        if (d == null) return;
        dRef[0] = d;
        refresh.run();
        handler.postDelayed(tick, 1000L);
    }

    private static float layerLevel(int i) {
        switch (i) {
            case 0: return AmbientSynth.vinylLevel();
            case 1: return AmbientSynth.rainLevel();
            case 2: return AmbientSynth.fireLevel();
            default: return AmbientSynth.oceanLevel();
        }
    }

    private static void stylePreset(Context ctx, View card, TextView sub, boolean selected) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(selected ? LIGHT_BLUE : CARD);
        gd.setCornerRadius(dp(ctx, 14f));
        card.setBackground(gd);
        TextView title = (TextView) ((LinearLayout) card).getChildAt(0);
        title.setTextColor(selected ? BLUE : TXT);
        sub.setText(selected ? "当前使用 · 点击重新应用" : "点击应用此组合");
        sub.setTextColor(selected ? BLUE : SUB);
    }

    private static String pct(float v) {
        int p = Math.round(v * 100f);
        if (p < 0) p = 0;
        if (p > 100) p = 100;
        return p + "%";
    }

    private static int dp(Context ctx, float v) {
        return Math.round(ctx.getResources().getDisplayMetrics().density * v);
    }

    private static LinearLayout card(Context ctx, LinearLayout parent, float topDp) {
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(CARD);
        gd.setCornerRadius(dp(ctx, 16f));
        card.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = dp(ctx, 16f);
        lp.rightMargin = dp(ctx, 16f);
        lp.topMargin = dp(ctx, topDp);
        parent.addView(card, lp);
        return card;
    }

    private static void addToCard(LinearLayout card, View v) {
        card.addView(v, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private static LinearLayout row(Context ctx, LinearLayout card) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(ctx, 16f), dp(ctx, 11f), dp(ctx, 16f), dp(ctx, 11f));
        return row;
    }

    private static LinearLayout texts(Context ctx, String title, String sub) {
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.addView(label(ctx, title, 16f, TXT, false));
        TextView s = label(ctx, sub, 12.5f, SUB, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(ctx, 3f);
        col.addView(s, lp);
        return col;
    }

    private static TextView label(Context ctx, String text, float sp, int color, boolean medium) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTextColor(color);
        tv.setTypeface(Typeface.create(medium ? "sans-serif-medium" : "sans-serif", Typeface.NORMAL));
        tv.setIncludeFontPadding(false);
        return tv;
    }

    private static void groupTitle(Context ctx, LinearLayout root, String text, float topDp) {
        TextView tv = label(ctx, text, 12.5f, GROUP, true);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = dp(ctx, 22f);
        lp.topMargin = dp(ctx, topDp);
        lp.bottomMargin = dp(ctx, 7f);
        root.addView(tv, lp);
    }

    private static LinearLayout.LayoutParams lpSwitch(Context ctx) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, 48f), dp(ctx, 28f));
        lp.leftMargin = dp(ctx, 12f);
        return lp;
    }

    /** Blue animated capsule switch matching app palette. */
    public static final class BlueSwitch extends View {
        public interface OnChange { void onChanged(boolean v); }
        private boolean checked;
        private float t;
        private OnChange onChange;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private ValueAnimator anim;
        private final float d;

        BlueSwitch(Context ctx) {
            super(ctx);
            d = ctx.getResources().getDisplayMetrics().density;
            setClickable(true);
        }
        void setOnChange(OnChange c) { onChange = c; }
        void setChecked(boolean v, boolean animate) {
            if (checked == v && t == (v ? 1f : 0f)) return;
            checked = v;
            if (anim != null) anim.cancel();
            if (!animate) {
                t = v ? 1f : 0f;
                invalidate();
                return;
            }
            anim = ValueAnimator.ofFloat(t, v ? 1f : 0f);
            anim.setDuration(170);
            anim.setInterpolator(new DecelerateInterpolator());
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator a) {
                    t = (Float) a.getAnimatedValue();
                    invalidate();
                }
            });
            anim.start();
        }
        void toggle() {
            setChecked(!checked, true);
            if (onChange != null) onChange.onChanged(checked);
            performClick();
        }
        @Override public boolean performClick() { super.performClick(); return true; }
        @Override protected void onDraw(Canvas c) {
            super.onDraw(c);
            float w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float r = h / 2f;
            rect.set(0, 0, w, h);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(blend(TRACK_OFF, BLUE, t));
            c.drawRoundRect(rect, r, r, paint);
            float kr = r - d * 2.5f;
            float kx = r + (w - 2f * r) * t;
            paint.setColor(Color.WHITE);
            c.drawCircle(kx, r, kr, paint);
        }
        private static int blend(int a, int b, float f) {
            if (f <= 0f) return a;
            if (f >= 1f) return b;
            int ar = (a >> 16) & 0xff, ag = (a >> 8) & 0xff, ab = a & 0xff;
            int br = (b >> 16) & 0xff, bg = (b >> 8) & 0xff, bb = b & 0xff;
            return 0xFF000000 | (Math.round(ar + (br - ar) * f) << 16)
                    | (Math.round(ag + (bg - ag) * f) << 8) | Math.round(ab + (bb - ab) * f);
        }
        @Override public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                disallowParents(true);
                return true;
            }
            if (a == MotionEvent.ACTION_UP) {
                disallowParents(false);
                if (e.getX() >= -d * 8 && e.getX() <= getWidth() + d * 8) toggle();
                return true;
            }
            if (a == MotionEvent.ACTION_CANCEL) {
                disallowParents(false);
                return true;
            }
            return true;
        }
        private void disallowParents(boolean b) {
            ViewParent p = getParent();
            while (p != null) {
                try { p.requestDisallowInterceptTouchEvent(b); } catch (Throwable ignored) {}
                p = p.getParent();
            }
        }
    }

    /** Smooth blue slider with fine track and white ring thumb. */
    public static final class BlueSlider extends View {
        public interface Listener { void onChanging(float v); void onFinished(); }
        private float value;
        private Listener listener;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private final float d;

        BlueSlider(Context ctx) {
            super(ctx);
            d = ctx.getResources().getDisplayMetrics().density;
        }
        void setListener(Listener l) { listener = l; }
        void setValue(float v, boolean animate) {
            float nv = Math.max(0f, Math.min(1f, v));
            if (Math.abs(nv - value) < 0.001f) { value = nv; invalidate(); return; }
            if (animate) {
                final float start = value;
                final float diff = nv - start;
                ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
                va.setDuration(120);
                va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override public void onAnimationUpdate(ValueAnimator a) {
                        if (!dragging) {
                            float f = (Float) a.getAnimatedValue();
                            value = start + diff * f;
                            invalidate();
                        }
                    }
                });
                va.start();
            } else {
                value = nv;
                invalidate();
            }
        }
        private boolean dragging;
        private float fromX(float x) {
            float pad = 10f * d;
            float usable = Math.max(1f, getWidth() - 2f * pad);
            return Math.max(0f, Math.min(1f, (x - pad) / usable));
        }
        @Override protected void onDraw(Canvas c) {
            super.onDraw(c);
            float cy = getHeight() / 2f;
            float pad = 10f * d;
            float x0 = pad, x1 = getWidth() - pad;
            float tx = x0 + (x1 - x0) * value;
            p.setStyle(Paint.Style.FILL);
            p.setColor(TRACK_OFF);
            r.set(x0, cy - 2f * d, x1, cy + 2f * d);
            c.drawRoundRect(r, 2f * d, 2f * d, p);
            p.setColor(BLUE);
            r.set(x0, cy - 2f * d, Math.max(x0 + 2f * d, tx), cy + 2f * d);
            c.drawRoundRect(r, 2f * d, 2f * d, p);
            p.setColor(BLUE);
            c.drawCircle(tx, cy, 10.5f * d, p);
            p.setColor(Color.WHITE);
            c.drawCircle(tx, cy, 8f * d, p);
        }
        @Override public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                dragging = true;
                disallowParents(true);
                value = fromX(e.getX());
                invalidate();
                if (listener != null) listener.onChanging(value);
                return true;
            }
            if (a == MotionEvent.ACTION_MOVE && dragging) {
                value = fromX(e.getX());
                invalidate();
                if (listener != null) listener.onChanging(value);
                return true;
            }
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                if (dragging) {
                    dragging = false;
                    value = fromX(e.getX());
                    invalidate();
                    if (listener != null) {
                        if (a == MotionEvent.ACTION_UP) listener.onChanging(value);
                        listener.onFinished();
                    }
                }
                disallowParents(false);
                return true;
            }
            return dragging;
        }
        private void disallowParents(boolean b) {
            ViewParent p = getParent();
            while (p != null) {
                try { p.requestDisallowInterceptTouchEvent(b); } catch (Throwable ignored) {}
                p = p.getParent();
            }
        }
    }
}
