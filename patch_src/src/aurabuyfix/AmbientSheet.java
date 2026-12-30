package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

public final class AmbientSheet {
    private AmbientSheet() {}

    private static Method sRowMethod = null;
    private static Method sIconConvMethod = null;
    private static Object[] sAltIcons = null;
    private static volatile Method sMf0 = null;
    private static Object sAmbientIcon = null;
    private static boolean sAmbientIconTried = false;

    private interface OnVal { void onVal(float v); }

    private static final class SliderHolder {
        TextView valTv;
        CleanSlider bar;
        String label;
        OnVal setter;
    }

    private static float dpF(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }

    private static int dp(Context c, float v) {
        return Math.round(dpF(c, v));
    }

    private static boolean isNight(Context c) {
        return (c.getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
            == android.content.res.Configuration.UI_MODE_NIGHT_YES;
    }

    private static GradientDrawable roundBg(int color, float radiusPx) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(radiusPx);
        return g;
    }

    private static TextView makeText(Context c, String s, float sp, int color, boolean bold) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setIncludeFontPadding(true);
        return t;
    }

    // Clean self-drawn slider: thumb is always fully inside the view, including at 0% and 100%.
    public static final class CleanSlider extends View {
        private final Paint pInactive = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pActive = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pThumb = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pRing = new Paint(Paint.ANTI_ALIAS_FLAG);
        private float progress;
        private OnVal listener;

        public CleanSlider(Context c, float initProgress) {
            super(c);
            setProgress(initProgress);
            pInactive.setStyle(Paint.Style.FILL);
            pActive.setStyle(Paint.Style.FILL);
            pThumb.setStyle(Paint.Style.FILL);
            pRing.setStyle(Paint.Style.FILL);
            boolean night = isNight(c);
            pInactive.setColor(night ? 0xFF3E3B3C : 0xFFDED4CB);
            pActive.setColor(night ? 0xFFCFC6BE : 0xFF4A423C);
            pThumb.setColor(night ? 0xFFE8E0D8 : 0xFF3B3430);
            pRing.setColor(night ? 0xFF242224 : 0xFFF3E8DF);
        }

        public void setProgress(float p) {
            if (p < 0f) p = 0f;
            if (p > 1f) p = 1f;
            progress = p;
            invalidate();
        }

        public float getProgressVal() { return progress; }

        public void setListener(OnVal l) { listener = l; }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth();
            float h = getHeight();
            if (w <= dpF(getContext(), 32)) return;
            float pad = dpF(getContext(), 14);
            float cy = h * 0.5f;
            float trackR = dpF(getContext(), 2f);
            float cx = pad + (w - 2f * pad) * progress;
            canvas.drawRoundRect(pad, cy - trackR, w - pad, cy + trackR, trackR, trackR, pInactive);
            if (cx > pad + 0.5f) {
                canvas.drawRoundRect(pad, cy - trackR, cx, cy + trackR, trackR, trackR, pActive);
            }
            canvas.drawCircle(cx, cy, dpF(getContext(), 11f), pRing);
            canvas.drawCircle(cx, cy, dpF(getContext(), 9.5f), pThumb);
        }

        private void updateFromX(float x) {
            float pad = dpF(getContext(), 14);
            float w = getWidth();
            if (w <= 2 * pad) return;
            float p = (x - pad) / (w - 2 * pad);
            if (p < 0f) p = 0f;
            if (p > 1f) p = 1f;
            setProgress(p);
            if (listener != null) listener.onVal(p);
        }

        @Override public boolean onTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                try { if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true); } catch (Throwable ignored) {}
                updateFromX(e.getX());
                return true;
            } else if (action == MotionEvent.ACTION_MOVE) {
                updateFromX(e.getX());
                return true;
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                try { if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false); } catch (Throwable ignored) {}
                return true;
            }
            return super.onTouchEvent(e);
        }
    }

    private static final class MaxHScrollView extends ScrollView {
        private final int maxH;
        MaxHScrollView(Context c, int maxHpx) {
            super(c);
            maxH = maxHpx;
            setVerticalScrollBarEnabled(false);
        }
        @Override protected void onMeasure(int w, int h) {
            super.onMeasure(w, MeasureSpec.makeMeasureSpec(maxH, MeasureSpec.AT_MOST));
        }
    }

    // ---- Native row bridge called directly from yl2.j right after the original 音效 row ----

    public static void renderAmbientRow(Object nd5, boolean z1, Object q90a, Object q90b, long j,
                                        Object icon, String title, String sub, boolean z2,
                                        Object qe6, Object lc2, Object comp, int flags, int mask) {
        if (comp == null) return;
        try {
            ensureRefl();
            if (sRowMethod == null || sMf0 == null) return;
            final Object fNd5 = nd5;
            final boolean fZ1 = z1, fZ2 = z2;
            final Object fQa = q90a, fQb = q90b, fQe6 = qe6;
            final long fJ = j;
            final Object fIcon = getAmbientIcon(icon), fComp = comp;
            final int fFlags = flags, fMask = mask;

            CRef.group(comp, 0x5a10c01, new CRef.Body() {
                public void run() {
                    invokeRowSafe(fNd5, fZ1, fQa, fQb, fJ, fIcon, "伴听氛围声", ambientRowSummary(),
                        fZ2, fQe6, makeClickCallback(new Runnable() {
                            public void run() { showDialog(null, true); }
                        }), fComp, fFlags, fMask);
                }
            });
        } catch (Throwable t) {
            try {
                Class.forName("aurabuyfix.StartupGuard").getMethod("logHookError", Throwable.class).invoke(null, t);
            } catch (Throwable ignored) {}
        }
    }

    private static String ambientRowSummary() {
        try {
            if (AmbientSynth.isEnabled()) {
                return "已开启 · 主音量 " + Math.round(AmbientSynth.masterVolume() * 100) + "%";
            }
        } catch (Throwable ignored) {}
        return "环境声与背景音";
    }

    private static void ensureRefl() throws Exception {
        if (sRowMethod == null) {
            Class<?> cls = Class.forName("yl2");
            Method[] ms = cls.getDeclaredMethods();
            for (int i = 0; i < ms.length; i++) {
                if ("h".equals(ms[i].getName()) && ms[i].getParameterTypes().length == 14
                        && "nd5".equals(ms[i].getParameterTypes()[0].getName())) {
                    sRowMethod = ms[i];
                    sRowMethod.setAccessible(true);
                    break;
                }
            }
        }
        if (sMf0 == null) {
            Method[] ms = Class.forName("aurabuyfix.CRef").getDeclaredMethods();
            for (int i = 0; i < ms.length; i++) {
                if ("f0".equals(ms[i].getName()) && ms[i].getParameterTypes().length == 1) {
                    sMf0 = ms[i];
                    sMf0.setAccessible(true);
                    break;
                }
            }
        }
    }

    private static Object makeClickCallback(Runnable r) {
        try {
            ensureRefl();
            Constructor cbCtor = Class.forName("aurabuyfix.UpstreamHub$18").getDeclaredConstructor(Runnable.class);
            cbCtor.setAccessible(true);
            Object cbObj = cbCtor.newInstance(r);
            return sMf0.invoke(null, cbObj);
        } catch (Throwable t) { return null; }
    }

    // Dedicated SoundWave waveform icon for 伴听氛围声 (distinct from VolumeUp speaker icon).
    private static Object getAmbientIcon(Object fallback) {
        if (sAmbientIcon != null) return sAmbientIcon;
        if (sAmbientIconTried) return fallback;
        sAmbientIconTried = true;
        try {
            Class<?> ge7Cls = Class.forName("ge7");
            Class<?> iv6Cls = Class.forName("iv6");
            Class<?> xy2Cls = Class.forName("xy2");
            Object styleJ = iv6Cls.getDeclaredField("j").get(null);
            Constructor<?> ctor = ge7Cls.getDeclaredConstructor(String.class, iv6Cls, String.class, int.class, int.class);
            ctor.setAccessible(true);
            Object ge7Inst = ctor.newInstance("__SW_NAME_TOKEN__", styleJ, "__SW_ENC_TOKEN__", Integer.valueOf(0), Integer.valueOf(4088));
            Class<?> jv6 = Class.forName("jv6");
            Method conv = null;
            Method[] jms = jv6.getDeclaredMethods();
            for (int i = 0; i < jms.length; i++) {
                if (jms[i].getParameterTypes().length == 1 && jms[i].getParameterTypes()[0] == ge7Cls
                        && jms[i].getReturnType() == xy2Cls) {
                    conv = jms[i];
                    conv.setAccessible(true);
                    break;
                }
            }
            if (conv != null) {
                Object x = conv.invoke(null, ge7Inst);
                if (x != null) {
                    sAmbientIcon = x;
                    return x;
                }
            }
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static Object getAltIcon(int idx, Object fallback) {
        try {
            if (sAltIcons == null) {
                Class<?> ql2 = Class.forName("ql2");
                Class<?> ge7 = Class.forName("ge7");
                Class<?> xy2 = Class.forName("xy2");
                Class<?> jv6 = Class.forName("jv6");
                Method conv = null;
                Method[] jms = jv6.getDeclaredMethods();
                for (int i = 0; i < jms.length; i++) {
                    if (jms[i].getParameterTypes().length == 1 && jms[i].getParameterTypes()[0] == ge7
                            && jms[i].getReturnType() == xy2) {
                        conv = jms[i];
                        conv.setAccessible(true);
                        break;
                    }
                }
                if (conv == null) return fallback;
                sIconConvMethod = conv;
                List<Object> icons = new ArrayList<Object>();
                Method[] ms = ql2.getDeclaredMethods();
                for (int i = 0; i < ms.length; i++) {
                    try {
                        if (ms[i].getParameterTypes().length == 0 && ms[i].getReturnType() == ge7
                                && java.lang.reflect.Modifier.isStatic(ms[i].getModifiers())) {
                            Object ge = ms[i].invoke(null);
                            Object x = conv.invoke(null, ge);
                            if (x != null) icons.add(x);
                            if (icons.size() >= 8) break;
                        }
                    } catch (Throwable ignored) {}
                }
                sAltIcons = icons.toArray(new Object[0]);
            }
            if (sAltIcons.length > idx * 2 + 1) return sAltIcons[idx * 2 + 1];
            if (sAltIcons.length > idx) return sAltIcons[idx];
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static void invokeRowSafe(Object nd5, boolean z1, Object q90a, Object q90b, long j, Object icon,
                                      String title, String sub, boolean z2, Object qe6, Object lc2,
                                      Object comp, int flags, int mask) {
        try {
            ensureRefl();
            if (sRowMethod == null || lc2 == null) return;
            int safeMask = mask & ~0x4; // never mask out subtitle
            sRowMethod.invoke(null, nd5, Boolean.valueOf(z1), q90a, q90b, Long.valueOf(j), icon, title, sub,
                Boolean.valueOf(z2), qe6, lc2, comp, Integer.valueOf(flags), Integer.valueOf(safeMask));
        } catch (Throwable t) {
            try {
                Class.forName("aurabuyfix.StartupGuard").getMethod("logHookError", Throwable.class).invoke(null, t);
            } catch (Throwable ignored) {}
        }
    }

    // ---- Native warm beige bottom sheet UI ----

    public static void showDialog(final Runnable afterChange, boolean fromPlayerMenu) {
        Runnable task = new Runnable() {
            public void run() { buildAndShow(afterChange); }
        };
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) task.run();
            else HubEnv.runOnUi(task);
        } catch (Throwable t) {
            task.run();
        }
    }

    private static void buildAndShow(final Runnable afterChange) {
        try {
            final Context ctx = HubEnv.dialogContext();
            if (ctx == null) return;
            final boolean night = isNight(ctx);
            final int cBg = night ? 0xFF252324 : 0xFFF3E8DF;
            final int cCard = night ? 0xFF2F2C2D : 0xFFECE1D7;
            final int cText = night ? 0xFFF2ECE6 : 0xFF241F1E;
            final int cSub = night ? 0xFFAFA5A0 : 0xFF7A716B;
            final int cDiv = night ? 0xFF383536 : 0xFFE4DAD1;
            final int cPillOnBg = night ? 0xFFE8E0D8 : 0xFF3B3430;
            final int cPillOnFg = night ? 0xFF262324 : 0xFFFFFFFF;
            final int cPillOffBg = night ? 0xFF332F31 : 0xFFE8DED5;
            final int cPillOffFg = night ? 0xFFE2DAD2 : 0xFF332D2A;
            final int cThumb = night ? 0xFFE8E0D8 : 0xFFFFFFFF;
            final int cTrackOn = night ? 0xFF9E9289 : 0xFF5B524C;
            final int cTrackOff = night ? 0xFF454043 : 0xFFD3C8BF;
            final int cWarn = night ? 0xFFE0A878 : 0xFF9A5A2C;

            final Dialog dlg = new Dialog(ctx, android.R.style.Theme_Dialog);
            dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dlg.setCancelable(true);
            dlg.setCanceledOnTouchOutside(true);

            LinearLayout outer = new LinearLayout(ctx);
            outer.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable sheetBg = new GradientDrawable();
            sheetBg.setColor(cBg);
            float r = dp(ctx, 28);
            sheetBg.setCornerRadii(new float[] {r, r, r, r, 0, 0, 0, 0});
            outer.setBackground(sheetBg);
            outer.setPadding(dp(ctx, 24), dp(ctx, 8), dp(ctx, 24), dp(ctx, 16));

            // Handle bar
            LinearLayout handleWrap = new LinearLayout(ctx);
            handleWrap.setGravity(Gravity.CENTER_HORIZONTAL);
            View handle = new View(ctx);
            handle.setBackground(roundBg(night ? 0xFF4A4547 : 0xFFD2C7BE, dp(ctx, 2)));
            handleWrap.addView(handle, new LinearLayout.LayoutParams(dp(ctx, 38), dp(ctx, 4)));
            LinearLayout.LayoutParams hwLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hwLp.setMargins(0, dp(ctx, 2), 0, dp(ctx, 14));
            outer.addView(handleWrap, hwLp);

            // Header: title + close X
            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = makeText(ctx, "伴听氛围声", 20f, cText, true);
            head.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView closeX = makeText(ctx, "✕", 19f, cSub, false);
            closeX.setGravity(Gravity.CENTER);
            closeX.setPadding(dp(ctx, 8), dp(ctx, 2), 0, dp(ctx, 2));
            closeX.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { dlg.dismiss(); }
            });
            head.addView(closeX, new LinearLayout.LayoutParams(dp(ctx, 34), dp(ctx, 34)));
            outer.addView(head);

            final TextView statusTv = makeText(ctx, "", 13f, cSub, false);
            statusTv.setPadding(0, dp(ctx, 4), 0, dp(ctx, 6));
            outer.addView(statusTv);

            final TextView warnTv = makeText(ctx, "音频通道被其他输出占用（如 USB DAC 独占输出），环境声暂时无法播放", 12.5f, cWarn, false);
            warnTv.setPadding(0, 0, 0, dp(ctx, 8));
            warnTv.setVisibility(View.GONE);
            outer.addView(warnTv);

            // Master switch row (clean native row, no card border)
            LinearLayout swRow = new LinearLayout(ctx);
            swRow.setOrientation(LinearLayout.HORIZONTAL);
            swRow.setGravity(Gravity.CENTER_VERTICAL);
            swRow.setMinimumHeight(dp(ctx, 50));
            TextView swLabel = makeText(ctx, "开启伴听氛围声", 15f, cText, false);
            swRow.addView(swLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            final Switch masterSw = new Switch(ctx);
            masterSw.setChecked(AmbientSynth.isEnabled());
            masterSw.setThumbTintList(android.content.res.ColorStateList.valueOf(cThumb));
            masterSw.setTrackTintList(new android.content.res.ColorStateList(
                new int[][] { new int[] { android.R.attr.state_checked }, new int[] {} },
                new int[] { cTrackOn, cTrackOff }));
            swRow.addView(masterSw, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            outer.addView(swRow);

            View div1 = new View(ctx);
            div1.setBackgroundColor(cDiv);
            outer.addView(div1, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 1)));

            // Scrollable middle content
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            MaxHScrollView sv = new MaxHScrollView(ctx, (int) (dm.heightPixels * 0.56f));
            LinearLayout body = new LinearLayout(ctx);
            body.setOrientation(LinearLayout.VERTICAL);
            body.setPadding(0, dp(ctx, 8), 0, 0);
            sv.addView(body);

            final List<SliderHolder> holders = new ArrayList<SliderHolder>();
            addSliderRow(ctx, body, holders, "主音量", AmbientSynth.masterVolume(), new OnVal() {
                public void onVal(float v) { AmbientSynth.setMasterVolume(v); }
            });
            final String[] layerNames = {"黑胶底噪", "细雨声", "壁炉火焰", "海浪声"};
            float[] cur = {AmbientSynth.vinylLevel(), AmbientSynth.rainLevel(), AmbientSynth.fireLevel(), AmbientSynth.oceanLevel()};
            for (int i = 0; i < 4; i++) {
                final int li = i;
                addSliderRow(ctx, body, holders, layerNames[i], cur[i], new OnVal() {
                    public void onVal(float v) { AmbientSynth.setLayer(li, v); }
                });
            }

            // Follow playback row
            LinearLayout fRow = new LinearLayout(ctx);
            fRow.setOrientation(LinearLayout.HORIZONTAL);
            fRow.setGravity(Gravity.CENTER_VERTICAL);
            fRow.setMinimumHeight(dp(ctx, 56));
            fRow.setPadding(0, dp(ctx, 6), 0, dp(ctx, 2));
            LinearLayout fTexts = new LinearLayout(ctx);
            fTexts.setOrientation(LinearLayout.VERTICAL);
            TextView fTitle = makeText(ctx, "跟随音乐播放", 15f, cText, false);
            TextView fSub = makeText(ctx, "音乐暂停时环境声平滑淡出，播放时淡入", 12.5f, cSub, false);
            fSub.setPadding(0, dp(ctx, 3), 0, 0);
            fTexts.addView(fTitle);
            fTexts.addView(fSub);
            fRow.addView(fTexts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            final Switch fSw = new Switch(ctx);
            fSw.setChecked(AmbientSynth.isFollowPlayback());
            fSw.setThumbTintList(android.content.res.ColorStateList.valueOf(cThumb));
            fSw.setTrackTintList(new android.content.res.ColorStateList(
                new int[][] { new int[] { android.R.attr.state_checked }, new int[] {} },
                new int[] { cTrackOn, cTrackOff }));
            fRow.addView(fSw);
            body.addView(fRow);

            // Scene presets in screenshot order: 黑胶, 雨夜, 冬日, 深海
            TextView pLabel = makeText(ctx, "场景预设", 14f, cText, true);
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            plp.setMargins(0, dp(ctx, 10), 0, dp(ctx, 10));
            body.addView(pLabel, plp);

            final String[] kw = {"黑胶", "雨夜", "冬日", "深海"};
            final int[] pMap = new int[4];
            for (int i = 0; i < 4; i++) {
                pMap[i] = i;
                try {
                    String[] names = AmbientSynth.PRESET_NAMES;
                    for (int j = 0; j < names.length; j++) {
                        if (names[j] != null && names[j].indexOf(kw[i]) >= 0) { pMap[i] = j; break; }
                    }
                } catch (Throwable ignored) {}
            }

            LinearLayout pRow = new LinearLayout(ctx);
            pRow.setOrientation(LinearLayout.HORIZONTAL);
            final TextView[] pBtns = new TextView[4];
            final boolean[] refreshGuard = new boolean[1];
            final Runnable[] refreshFn = new Runnable[1];

            for (int i = 0; i < 4; i++) {
                final int idx = i;
                TextView b = makeText(ctx, kw[i], 13.5f, cPillOffFg, true);
                b.setGravity(Gravity.CENTER);
                b.setMinHeight(dp(ctx, 42));
                b.setBackground(roundBg(cPillOffBg, dp(ctx, 21)));
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(0, dp(ctx, 42), 1f);
                if (i > 0) blp.setMargins(dp(ctx, 8), 0, 0, 0);
                pRow.addView(b, blp);
                pBtns[i] = b;
                b.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        try {
                            AmbientSynth.applyPreset(pMap[idx]);
                            AmbientSynth.setEnabled(true);
                            if (refreshFn[0] != null) refreshFn[0].run();
                        } catch (Throwable ignored) {}
                    }
                });
            }
            body.addView(pRow);

            masterSw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    if (refreshGuard[0]) return;
                    try { AmbientSynth.setEnabled(on); } catch (Throwable ignored) {}
                    if (refreshFn[0] != null) refreshFn[0].run();
                }
            });
            fSw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    if (refreshGuard[0]) return;
                    try { AmbientSynth.setFollowPlayback(on); } catch (Throwable ignored) {}
                    if (refreshFn[0] != null) refreshFn[0].run();
                }
            });

            outer.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // Bottom finish button
            TextView doneBtn = makeText(ctx, "完成", 15f, cText, true);
            doneBtn.setGravity(Gravity.CENTER);
            doneBtn.setBackground(roundBg(cCard, dp(ctx, 23)));
            doneBtn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { dlg.dismiss(); }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 46));
            dlp.setMargins(0, dp(ctx, 16), 0, dp(ctx, 2));
            outer.addView(doneBtn, dlp);

            refreshFn[0] = new Runnable() {
                public void run() {
                    refreshGuard[0] = true;
                    try {
                        boolean on = AmbientSynth.isEnabled();
                        masterSw.setChecked(on);
                        fSw.setChecked(AmbientSynth.isFollowPlayback());
                        statusTv.setText(on ? ("已开启 · 主音量 " + Math.round(AmbientSynth.masterVolume() * 100) + "% · 正在轻柔播放")
                                            : ("未开启 · 主音量 " + Math.round(AmbientSynth.masterVolume() * 100) + "%"));
                        warnTv.setVisibility(AmbientBlockHelper.isBlocked() ? View.VISIBLE : View.GONE);
                        float[] vals = {AmbientSynth.masterVolume(), AmbientSynth.vinylLevel(), AmbientSynth.rainLevel(), AmbientSynth.fireLevel(), AmbientSynth.oceanLevel()};
                        for (int i = 0; i < holders.size() && i < vals.length; i++) {
                            SliderHolder h = holders.get(i);
                            h.valTv.setText(Math.round(vals[i] * 100) + "%");
                            h.bar.setProgress(vals[i]);
                        }
                        String activeId = null;
                        try { activeId = AmbientSynth.activePresetId(); } catch (Throwable ignored) {}
                        for (int i = 0; i < 4; i++) {
                            boolean sel = false;
                            try { sel = activeId != null && activeId.equals(AmbientSynth.PRESET_IDS[pMap[i]]); } catch (Throwable ignored) {}
                            pBtns[i].setBackground(roundBg(sel ? cPillOnBg : cPillOffBg, dp(ctx, 21)));
                            pBtns[i].setTextColor(sel ? cPillOnFg : cPillOffFg);
                        }
                    } catch (Throwable ignored) {}
                    refreshGuard[0] = false;
                }
            };

            dlg.setContentView(outer);
            dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                public void onDismiss(android.content.DialogInterface d) {
                    if (afterChange != null) {
                        try { afterChange.run(); } catch (Throwable ignored) {}
                    }
                }
            });
            // Periodic live status refresh while visible
            final Handler hdl = new Handler(Looper.getMainLooper());
            final Runnable tick = new Runnable() {
                public void run() {
                    if (!dlg.isShowing()) return;
                    if (refreshFn[0] != null) refreshFn[0].run();
                    hdl.postDelayed(this, 1500L);
                }
            };
            dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                public void onDismiss(android.content.DialogInterface d) {
                    try { hdl.removeCallbacks(tick); } catch (Throwable ignored) {}
                    if (afterChange != null) {
                        try { afterChange.run(); } catch (Throwable ignored) {}
                    }
                }
            });

            dlg.show();
            try {
                Window w = dlg.getWindow();
                if (w != null) {
                    w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                    w.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
                    w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
                    WindowManager.LayoutParams lp = w.getAttributes();
                    lp.gravity = Gravity.BOTTOM;
                    lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    lp.dimAmount = 0.38f;
                    w.setAttributes(lp);
                    w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
                    w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                }
            } catch (Throwable ignored) {}
            refreshFn[0].run();
            hdl.postDelayed(tick, 1500L);
        } catch (Throwable t) {
            try { HubEnv.toast("无法打开伴听面板"); } catch (Throwable ignored) {}
        }
    }

    private static void addSliderRow(Context ctx, LinearLayout body, List<SliderHolder> holders,
                                     String label, float initial, OnVal cb) {
        final SliderHolder h = new SliderHolder();
        h.label = label;
        h.setter = cb;
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(0, dp(ctx, 5), 0, dp(ctx, 2));

        LinearLayout top = new LinearLayout(ctx);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        TextView nameTv = makeText(ctx, label, 14.5f, isNight(ctx) ? 0xFFF2ECE6 : 0xFF2A2523, false);
        TextView valTv = makeText(ctx, Math.round(initial * 100) + "%", 13f, isNight(ctx) ? 0xFFAFA5A0 : 0xFF7A716B, false);
        top.addView(nameTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        top.addView(valTv);
        wrap.addView(top);

        CleanSlider bar = new CleanSlider(ctx, initial);
        bar.setListener(new OnVal() {
            public void onVal(float v) {
                h.valTv.setText(Math.round(v * 100) + "%");
                h.setter.onVal(v);
            }
        });
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 34));
        barLp.setMargins(0, dp(ctx, 2), 0, 0);
        wrap.addView(bar, barLp);
        body.addView(wrap);

        h.valTv = valTv;
        h.bar = bar;
        holders.add(h);
    }
}
