package aurabuyfix;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.WeakHashMap;

/**
 * Listening report (ReportUi) non-protected tweaks.
 * Covers ALL controller creation paths:
 *   - ReportUi.setup() (ReportActivity) -> ReportUi.active
 *   - ReportRoutePage$ReportBox -> registerController (route page from ReportNav)
 *   - ReportInline$HostFrame   -> registerController (inline stats on My page)
 * Fixes:
 *   1. Genre footer caption -> "基于本音乐的听歌流派统计" (persistent OnPreDraw guard).
 *   2. Unified LiquidGlassTabs backdrop blur (20dp for both bg & indicator glass).
 *   3. Remove "Other" / "其他" from Stats.genres / genrePct, normalize %, and refresh pie/card.
 *   4. Add header glass-circle share button right next to the refresh button (shares NativeGlassView style).
 */
public final class ReportPatch implements ViewTreeObserver.OnPreDrawListener {
    private static final String NEW_FOOTER = "基于本音乐的听歌流派统计";
    private static final String OLD_FOOTER_PREFIX = "基于你常听歌曲";
    private static final int TAG_GUARD = 0x5A5A31C2;
    private static final int TAG_EXPORT_BAR = 0x5A5A31C3;
    private static final float TAB_BLUR_DP = 20.0f;
    private static final long PREDRAW_THROTTLE_MS = 200L;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ReportPatch INSTANCE = new ReportPatch();
    private static final ArrayList<WeakReference<Object>> sCtrls = new ArrayList<WeakReference<Object>>();

    private static Field sActiveField;
    private static Field sBlurDpField;
    private static Field sBackdropSourceField;
    private static long sLastPreDrawApplyMs = 0L;

    private static final Runnable TASK = new Runnable() {
        @Override
        public void run() {
            applySafe();
        }
    };

    private ReportPatch() {
    }

    /** Called from non-protected smali hooks whenever a Controller is created. */
    public static void registerController(final Object ctrl) {
        try {
            if (ctrl == null) return;
            synchronized (sCtrls) {
                boolean exists = false;
                Iterator<WeakReference<Object>> it = sCtrls.iterator();
                while (it.hasNext()) {
                    Object o = it.next().get();
                    if (o == null) { it.remove(); continue; }
                    if (o == ctrl) exists = true;
                }
                if (!exists) sCtrls.add(new WeakReference<Object>(ctrl));
            }
            schedule();
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { applyForControllerSafe(ctrl); }
            }, 300L);
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { applyForControllerSafe(ctrl); }
            }, 1200L);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    public static void schedule() {
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                applySafe();
            }
            MAIN.removeCallbacks(TASK);
            MAIN.postDelayed(TASK, 80L);
            MAIN.postDelayed(TASK, 300L);
            MAIN.postDelayed(TASK, 800L);
            MAIN.postDelayed(TASK, 1800L);
            MAIN.postDelayed(TASK, 3600L);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static ArrayList<Object> collectControllers() {
        ArrayList<Object> out = new ArrayList<Object>();
        try {
            Object active = activeFromUi();
            if (active != null && !isDisposed(active)) out.add(active);
        } catch (Throwable ignored) {
        }
        synchronized (sCtrls) {
            Iterator<WeakReference<Object>> it = sCtrls.iterator();
            while (it.hasNext()) {
                Object o = it.next().get();
                if (o == null || isDisposed(o)) { it.remove(); continue; }
                if (!out.contains(o)) out.add(o);
            }
        }
        return out;
    }

    private static Object activeFromUi() {
        try {
            Class<?> uiCls = Class.forName("aurabuyfix.ReportUi");
            if (sActiveField == null) {
                sActiveField = uiCls.getDeclaredField("active");
                sActiveField.setAccessible(true);
            }
            return sActiveField.get(null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isDisposed(Object ctrl) {
        try {
            Object v = getField(ctrl, "disposed");
            if (v instanceof Boolean && ((Boolean) v).booleanValue()) return true;
        } catch (Throwable ignored) {
        }
        try {
            Object act = getField(ctrl, "act");
            if (act instanceof android.app.Activity) {
                android.app.Activity a = (android.app.Activity) act;
                if (a.isFinishing() || a.isDestroyed()) return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static void applySafe() {
        ArrayList<Object> list = collectControllers();
        for (int i = 0; i < list.size(); i++) {
            applyForControllerSafe(list.get(i));
        }
    }

    private static void applyForControllerSafe(Object ctrl) {
        if (ctrl == null || isDisposed(ctrl)) return;
        try {
            attachOnFieldView(ctrl, "root");
            attachOnFieldView(ctrl, "genreCardBox");
            attachOnFieldView(ctrl, "liquidTabs");
            applyFooterAndStats(ctrl);
            applyTabBlur(ctrl);
            ensureExportButton(ctrl);
            Object cObj = getFieldQuiet(ctrl, "content");
            View rObj = getFieldQuiet(ctrl, "root") instanceof View ? (View) getFieldQuiet(ctrl, "root") : null;
            if (cObj instanceof ViewGroup) {
                Object rmObj = getFieldQuiet(ctrl, "rangeMode");
                int curM = rmObj instanceof Number ? ((Number) rmObj).intValue() : currentMode(ctrl);
                Object dkO = getFieldQuiet(ctrl, "dark");
                int mainNow = mainForMode(curM, dkO instanceof Boolean && (Boolean) dkO);
                applyExtraStatsUI(ctrl, (ViewGroup) cObj, curM, mainNow);
                ReportChartTap.attach(ctrl, rObj instanceof ViewGroup ? (ViewGroup) rObj : (ViewGroup) cObj, (ViewGroup) cObj);
                ReportRowNav.attach((ViewGroup) cObj, ctrl);
                ShareCardBuilder.attachButtons(ctrl, (ViewGroup) cObj, mainNow);
            }
        } catch (Throwable t) {
            logErr(t);
        }
        try {
            applySkinAndMotion(ctrl);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    // ---- mod23_29: per-tab palette (琥珀金 / 灰绿 / 砖红) & staggered number/chart entrance ----
    private static final int AMBER = 0xFF9B7EE0;   // 浅紫（替代原琥珀金）
    private static final int GREEN = 0xFF3B85F5;   // 相近蓝（替代原灰绿）
    private static final int BRICK = 0xFFB55B57;   // 砖红
    private static final int TAG_SKIN_ACCENT = 0x5A5A31D1;
    private static int sCurrentAccent = AMBER;
    private static Field sPiePalLight;
    private static Field sPiePalDark;
    private static final WeakHashMap<Object, SkinState> sSkinStates = new WeakHashMap<Object, SkinState>();

    private static final class SkinState {
        String lastSig = "";
        int gen = 0;
    }

    public static int accentColor() {
        return sCurrentAccent;
    }

    public static int barSoftColor() {
        return 0x55000000 | (sCurrentAccent & 0x00FFFFFF);
    }

    public static int mainForMode(int mode, boolean dark) {
        if (dark) {
            if (mode == 2) return 0xFF3D6DB8;
            if (mode == 3) return 0xFF9A4E4B;
            return 0xFF8B74C9;
        }
        if (mode == 1) return AMBER;
        if (mode == 2) return GREEN;
        return BRICK;
    }

    private static int mainForMode(int mode) {
        return mainForMode(mode, false);
    }

    private static boolean isAnyMainColor(int c) {
        return c == AMBER || c == GREEN || c == BRICK || c == 0xFF8B74C9 || c == 0xFF3D6DB8 || c == 0xFF9A4E4B;
    }

    private static int blendColor(int c1, int c2, float t) {
        int a = Math.round(((c1 >>> 24) & 0xFF) * (1f - t) + ((c2 >>> 24) & 0xFF) * t);
        int r = Math.round(((c1 >>> 16) & 0xFF) * (1f - t) + ((c2 >>> 16) & 0xFF) * t);
        int g = Math.round(((c1 >>> 8) & 0xFF) * (1f - t) + ((c2 >>> 8) & 0xFF) * t);
        int b = Math.round((c1 & 0xFF) * (1f - t) + (c2 & 0xFF) * t);
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    private static void updatePiePalette(int mode, int main, Object ctrl) {
        try {
            if (sPiePalLight == null || sPiePalDark == null) {
                Class<?> pieCls = Class.forName("aurabuyfix.ReportUi$GenrePieView");
                sPiePalLight = pieCls.getDeclaredField("PAL_LIGHT");
                sPiePalDark = pieCls.getDeclaredField("PAL_DARK");
                sPiePalLight.setAccessible(true);
                sPiePalDark.setAccessible(true);
            }
            float[] tLight = new float[]{0f, 0.15f, 0.30f, 0.45f, 0.60f, 0.74f};
            float[] tDark = new float[]{0f, 0.14f, 0.28f, 0.42f, 0.56f, 0.70f};
            int[] stepsLight = new int[6];
            int[] stepsDark = new int[6];
            boolean darkBg = false;
            try { Object dk = getFieldQuiet(ctrl, "dark"); darkBg = dk instanceof Boolean && ((Boolean) dk).booleanValue(); } catch (Throwable ignored) {}
            for (int i = 0; i < 6; i++) {
                stepsLight[i] = blendColor(main, 0xFFFFFFFF, tLight[i]);
                stepsDark[i] = darkBg ? blendColor(main, 0xFF1E1E26, 0.06f + i * 0.16f)
                        : blendColor(main, 0xFFFFFFFF, tDark[i]);
            }
            boolean changed = writeIntArrayIfDiff(sPiePalLight, stepsLight)
                    | writeIntArrayIfDiff(sPiePalDark, stepsDark);
            if (changed) {
                Object gc = getFieldQuiet(ctrl, "genreCardBox");
                if (gc instanceof ViewGroup) {
                    View pie = findViewByClassName((ViewGroup) gc, "aurabuyfix.ReportUi$GenrePieView");
                    if (pie != null) pie.invalidate();
                }
            }
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static boolean writeIntArrayIfDiff(Field f, int[] values) throws Exception {
        int[] arr = (int[]) f.get(null);
        if (arr == null) return false;
        boolean diff = false;
        for (int i = 0; i < arr.length && i < values.length; i++) {
            if (arr[i] != values[i]) { arr[i] = values[i]; diff = true; }
        }
        return diff;
    }

    private static int currentMode(Object ctrl) {
        Integer m = toInt(getFieldQuiet(ctrl, "rangeMode"));
        return m != null ? m.intValue() : 1;
    }

    private static int origAccentOf(Object ctrl) {
        Integer a = toInt(getFieldQuiet(ctrl, "accent"));
        return a != null ? a.intValue() : 0xFF2E8CF6;
    }

    private static Integer toInt(Object o) {
        return o instanceof Integer ? (Integer) o : null;
    }

    private static boolean hasDigit(String s) {
        for (int i = 0; i < s.length(); i++) {
            if (Character.isDigit(s.charAt(i))) return true;
        }
        return false;
    }

    private static boolean isNumericLabel(String s) {
        if (s.length() == 0 || s.length() > 12 || !hasDigit(s)) return false;
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (!(ch >= '0' && ch <= '9' || ch == '.' || ch == ',' || ch == '%')) return false;
        }
        return true;
    }

    private static void collectSkinViews(View v, int main, int origAccent,
                                         HashSet<View> tabSet, Object sumTv,
                                         ArrayList<View> nums, ArrayList<View> charts) {
        if (v == null) return;
        if (v.getTag(TAG_EXPORT_BAR) != null) return;
        String cls = v.getClass().getName();
        if ("aurabuyfix.ReportUi$RhythmChartView".equals(cls)
                || "aurabuyfix.ReportUi$GenrePieView".equals(cls)
                || "aurabuyfix.ReportUi$WordCloudView".equals(cls)) {
            if (v.getVisibility() == View.VISIBLE) charts.add(v);
            return;
        }
        if (v.getTag(TAG_STAT_EXTRA) != null) return;
        if (v instanceof TextView) {
            if (!tabSet.contains(v) && v.getVisibility() == View.VISIBLE) {
                TextView tv = (TextView) v;
                int c = tv.getCurrentTextColor();
                String s = tv.getText() != null ? tv.getText().toString().trim() : "";
                boolean accentNum = (c == origAccent || isAnyMainColor(c));
                boolean pureNum = isNumericLabel(s);
                if (accentNum || pureNum) {
                    if (c != main) tv.setTextColor(main);
                    nums.add(tv);
                } else if (v == sumTv) {
                    if (c != main) tv.setTextColor(main);
                    nums.add(tv);
                }
            }
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            int n = g.getChildCount();
            for (int i = 0; i < n; i++) {
                collectSkinViews(g.getChildAt(i), main, origAccent, tabSet, sumTv, nums, charts);
            }
        }
    }

    private static void sortByScreenTop(ArrayList<View> list) {
        Collections.sort(list, new Comparator<View>() {
            @Override public int compare(View a, View b) {
                int[] la = new int[2], lb = new int[2];
                a.getLocationOnScreen(la);
                b.getLocationOnScreen(lb);
                return la[1] != lb[1] ? Integer.compare(la[1], lb[1]) : Integer.compare(a.getTop(), b.getTop());
            }
        });
    }

    private static void playStagger(ArrayList<View> nums, ArrayList<View> charts, View root, final SkinState ss, final int gen) {
        final ArrayList<View> nv = new ArrayList<View>();
        final ArrayList<View> cv = new ArrayList<View>();
        for (View v : nums) if (v != null && v.getParent() != null) nv.add(v);
        for (View v : charts) if (v != null && v.getParent() != null) cv.add(v);
        sortByScreenTop(nv);
        sortByScreenTop(cv);

        float density = root.getResources().getDisplayMetrics().density;
        android.view.animation.PathInterpolator interp =
                new android.view.animation.PathInterpolator(0.20f, 0.78f, 0.25f, 1.0f);

        for (int i = 0; i < nv.size(); i++) {
            View v = nv.get(i);
            long delay = Math.min(i * 65L, 520L);
            v.animate().cancel();
            v.setAlpha(1f);
            v.setTranslationY(0f);
            NumberFlip.flip(v, delay, 460L, gen);
        }
        // 图表错峰延迟（首个 170ms 基准 + 每项 150ms 间隔）保留给非覆盖层图表（如词云）做级联进入
        int nonOvIdx = 0;
        for (int j = 0; j < cv.size(); j++) {
            View v = cv.get(j);
            if (isOverlayManagedChart(v)) continue;
            long delay = 170L + nonOvIdx * 150L;
            nonOvIdx++;
            v.animate().cancel();
            v.setAlpha(0f);
            v.setTranslationY(28f * density);
            v.animate().alpha(1f).translationY(0f)
                    .setStartDelay(delay).setDuration(480L).setInterpolator(interp);
        }
        // Safety finalize so interrupted views never stay invisible (guarded by generation).
        root.postDelayed(new Runnable() {
            @Override public void run() {
                try {
                    synchronized (sSkinStates) {
                        if (ss.gen != gen) return;
                    }
                    for (View v : nv) {
                        if (v.getParent() != null) {
                            v.setAlpha(1f);
                            v.setTranslationY(0f);
                        }
                    }
                    for (View v : cv) {
                        if (v.getParent() != null && !isOverlayManagedChart(v)) {
                            v.setAlpha(1f);
                            v.setTranslationY(0f);
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
        }, 1600L);
    }

    private static void applySkinAndMotion(Object ctrl) {
        try {
            int mode = currentMode(ctrl);
            Object dkObj = getFieldQuiet(ctrl, "dark");
            boolean dkNow = dkObj instanceof Boolean && ((Boolean) dkObj).booleanValue();
            int main = mainForMode(mode, dkNow);
            sCurrentAccent = main;
            updatePiePalette(mode, main, ctrl);

            SkinState ss;
            synchronized (sSkinStates) {
                ss = sSkinStates.get(ctrl);
                if (ss == null) {
                    ss = new SkinState();
                    sSkinStates.put(ctrl, ss);
                }
            }

            Object rootObj = getFieldQuiet(ctrl, "root");
            if (!(rootObj instanceof View)) return;
            final View root = (View) rootObj;
            final Object ctrlRef = ctrl;

            Object tms = getFieldQuiet(ctrl, "tabModes");
            Object tvs = getFieldQuiet(ctrl, "tabTvs");
            if (tms instanceof int[] && tvs instanceof TextView[]) {
                int[] modes = (int[]) tms;
                TextView[] arr = (TextView[]) tvs;
                for (int i = 0; i < modes.length && i < arr.length; i++) {
                    if (modes[i] == mode && arr[i] != null && arr[i].getCurrentTextColor() != main) {
                        arr[i].setTextColor(main);
                    }
                }
            }

            HashSet<View> tabSet = new HashSet<View>();
            if (tvs instanceof TextView[]) {
                for (TextView t : (TextView[]) tvs) if (t != null) tabSet.add(t);
            }
            ArrayList<View> nums = new ArrayList<View>();
            ArrayList<View> charts = new ArrayList<View>();
            collectSkinViews(root, main, origAccentOf(ctrl), tabSet, getFieldQuiet(ctrl, "summaryTv"), nums, charts);

            Object rv = getFieldQuiet(ctrl, "rhythmView");
            if (rv instanceof View) {
                View rvView = (View) rv;
                Integer prev = (Integer) rvView.getTag(TAG_SKIN_ACCENT);
                if (prev == null || prev.intValue() != main) {
                    rvView.setTag(TAG_SKIN_ACCENT, Integer.valueOf(main));
                    rvView.invalidate();
                }
            }

            Object stats = getFieldQuiet(ctrl, "lastStats");
            if (stats == null) return;
            // Wait until loading overlay is gone so we animate final data views, not stale ones.
            Object loading = getFieldQuiet(ctrl, "loadingBox");
            if (loading instanceof View && ((View) loading).getVisibility() == View.VISIBLE) return;

            Object content = getFieldQuiet(ctrl, "content");
            int childCount = content instanceof ViewGroup ? ((ViewGroup) content).getChildCount() : 0;
            final String sig = mode + ":" + System.identityHashCode(stats) + ":" + childCount;
            final int gen;
            synchronized (sSkinStates) {
                if (sig.equals(ss.lastSig)) return;
                ss.lastSig = sig;
                ss.gen = ss.gen + 1;
                gen = ss.gen;
            }
            root.postDelayed(new Runnable() {
                @Override public void run() {
                    try {
                        synchronized (sSkinStates) {
                            SkinState cur = sSkinStates.get(ctrlRef);
                            if (cur == null || !sig.equals(cur.lastSig) || cur.gen != gen) return;
                        }
                        if (isDisposed(ctrlRef)) return;
                        HashSet<View> ts = new HashSet<View>();
                        Object tvsO = getFieldQuiet(ctrlRef, "tabTvs");
                        if (tvsO instanceof TextView[]) {
                            for (TextView t : (TextView[]) tvsO) if (t != null) ts.add(t);
                        }
                        ArrayList<View> ns = new ArrayList<View>();
                        ArrayList<View> cs = new ArrayList<View>();
                        collectSkinViews(root, main, origAccentOf(ctrlRef), ts,
                                getFieldQuiet(ctrlRef, "summaryTv"), ns, cs);
                        View barV = null;
                        View pieV = null;
                        try {
                            Object rvO = getFieldQuiet(ctrlRef, "rhythmView");
                            barV = (rvO instanceof View) ? (View) rvO : null;
                            Object gcO = getFieldQuiet(ctrlRef, "genreCardBox");
                            if (gcO instanceof ViewGroup) {
                                pieV = findViewByClassName((ViewGroup) gcO, "aurabuyfix.ReportUi$GenrePieView");
                            }
                            TextView subTv = null;
                            Object subO = getFieldQuiet(ctrlRef, "rhythmSubTv");
                            if (subO instanceof TextView) subTv = (TextView) subO;
                            ChartRoll.rollAll(barV, pieV, subTv);
                        } catch (Throwable ignored) {}
                        Object dkO2 = getFieldQuiet(ctrlRef, "dark");
                        boolean darkNow = dkO2 instanceof Boolean && (Boolean) dkO2;
                        applyChartOverlays(ctrlRef, mode, main, darkNow, barV, pieV, gen);
                        playStagger(ns, cs, root, ssOf(ctrlRef), gen);
                    } catch (Throwable t) {
                        logErr(t);
                    }
                }
            }, 90L);
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static SkinState ssOf(Object ctrl) {
        synchronized (sSkinStates) {
            return sSkinStates.get(ctrl);
        }
    }

    private static void attachOnFieldView(Object ctrl, String fieldName) {
        try {
            Object v = getField(ctrl, fieldName);
            if (v instanceof View) attachListener((View) v);
        } catch (Throwable ignored) {
        }
    }

    private static void attachListener(View v) {
        try {
            if (v.getTag(TAG_GUARD) != null) return;
            ViewTreeObserver obs = v.getViewTreeObserver();
            if (obs != null && obs.isAlive()) {
                obs.addOnPreDrawListener(INSTANCE);
                v.setTag(TAG_GUARD, Boolean.TRUE);
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public boolean onPreDraw() {
        long now = System.currentTimeMillis();
        if (now - sLastPreDrawApplyMs < PREDRAW_THROTTLE_MS) return true;
        sLastPreDrawApplyMs = now;
        try {
            applySafe();
        } catch (Throwable t) {
            logErr(t);
        }
        return true;
    }

    private static void applyFooterAndStats(Object ctrl) {
        Object st = null;
        try {
            st = getField(ctrl, "lastStats");
        } catch (Throwable ignored) {
        }
        boolean changed = false;
        try {
            changed = cleanStatsInternal(st);
        } catch (Throwable t) {
            logErr(t);
        }

        Object gc = getFieldQuiet(ctrl, "genreCardBox");
        if (gc instanceof ViewGroup) {
            fixFooterTree((ViewGroup) gc);
            // Refresh pie slices in place as well so genre list changes never show a stale slice.
            if (changed) {
                View pie = findViewByClassName((ViewGroup) gc, "aurabuyfix.ReportUi$GenrePieView");
                if (pie != null && st != null) {
                    try {
                        Object genres = getField(st, "genres");
                        Method sm = pie.getClass().getDeclaredMethod("setGenres", java.util.List.class);
                        sm.setAccessible(true);
                        sm.invoke(pie, genres);
                        pie.invalidate();
                    } catch (Throwable t) {
                        logErr(t);
                    }
                }
            }
        }
    }

    private static View findViewByClassName(ViewGroup group, String clsName) {
        int n = group.getChildCount();
        for (int i = 0; i < n; i++) {
            View c = group.getChildAt(i);
            if (c.getClass().getName().equals(clsName)) return c;
            if (c instanceof ViewGroup) {
                View r = findViewByClassName((ViewGroup) c, clsName);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static void fixFooterTree(ViewGroup box) {
        int n = box.getChildCount();
        for (int i = 0; i < n; i++) {
            View child = box.getChildAt(i);
            if (child instanceof TextView) {
                CharSequence cs = ((TextView) child).getText();
                if (cs != null) {
                    String s = cs.toString();
                    if (s.startsWith(OLD_FOOTER_PREFIX) && !NEW_FOOTER.equals(s)) {
                        ((TextView) child).setText(NEW_FOOTER);
                    }
                }
            } else if (child instanceof ViewGroup) {
                fixFooterTree((ViewGroup) child);
            }
        }
        // Fallback: last TextView in genreCardBox is the footer caption.
        for (int i = n - 1; i >= 0; i--) {
            View child = box.getChildAt(i);
            if (child instanceof TextView) {
                CharSequence cs = ((TextView) child).getText();
                if (cs != null) {
                    String s = cs.toString();
                    if (s.startsWith(OLD_FOOTER_PREFIX) || s.equals(NEW_FOOTER)) {
                        if (!NEW_FOOTER.equals(s)) ((TextView) child).setText(NEW_FOOTER);
                    }
                }
                break;
            }
        }
    }

    private static boolean isOtherGenre(String label) {
        if (label == null) return false;
        String t = label.trim();
        return "Other".equalsIgnoreCase(t) || "Others".equalsIgnoreCase(t) || "其他".equals(t);
    }

    public static void cleanStats(Object stats) {
        try {
            cleanStatsInternal(stats);
        } catch (Throwable t) {
            logErr(t);
        }
        // compute() calls this on a worker thread; ensure UI guard runs right after data lands.
        try { schedule(); } catch (Throwable ignored) {}
    }

    @SuppressWarnings("unchecked")
    private static boolean cleanStatsInternal(Object stats) throws Exception {
        if (stats == null) return false;
        Field gf = findField(stats.getClass(), "genres");
        gf.setAccessible(true);
        Object gObj = gf.get(stats);
        if (!(gObj instanceof ArrayList)) return false;
        ArrayList<Object> genres = (ArrayList<Object>) gObj;
        if (genres.isEmpty()) return false;

        ArrayList<Integer> keepIdx = new ArrayList<Integer>();
        ArrayList<String[]> keepRows = new ArrayList<String[]>();
        boolean foundOther = false;
        for (int i = 0; i < genres.size(); i++) {
            Object row = genres.get(i);
            if (row instanceof String[]) {
                String[] sa = (String[]) row;
                String label = sa.length > 0 && sa[0] != null ? sa[0].trim() : null;
                if (isOtherGenre(label)) {
                    foundOther = true;
                    continue;
                }
                keepRows.add(sa);
                keepIdx.add(Integer.valueOf(i));
            }
        }
        if (!foundOther) return false;

        Field pf = findField(stats.getClass(), "genrePct");
        pf.setAccessible(true);
        Object pObj = pf.get(stats);
        ArrayList<Object> oldPcts = pObj instanceof ArrayList ? (ArrayList<Object>) pObj : null;
        ArrayList<Integer> newRelPcts = new ArrayList<Integer>();
        int topRel = 100;
        if (oldPcts != null && !keepIdx.isEmpty()) {
            Object firstOld = oldPcts.get(keepIdx.get(0).intValue() < oldPcts.size() ? keepIdx.get(0).intValue() : 0);
            if (firstOld instanceof Number) topRel = Math.max(1, ((Number) firstOld).intValue());
        }
        for (int k = 0; k < keepIdx.size(); k++) {
            int idx = keepIdx.get(k).intValue();
            int pv = 0;
            if (oldPcts != null && idx < oldPcts.size() && oldPcts.get(idx) instanceof Number) {
                pv = ((Number) oldPcts.get(idx)).intValue();
            }
            int rel = Math.round(pv * 100f / (float) Math.max(1, topRel));
            if (rel < 0) rel = 0;
            if (rel > 100) rel = 100;
            newRelPcts.add(Integer.valueOf(rel));
        }

        // Recompute clean share percentages from relative weights so sum == 100.
        int[] raw = new int[keepRows.size()];
        int sum = 0;
        for (int k = 0; k < keepRows.size(); k++) {
            int pv = 0;
            String[] sa = keepRows.get(k);
            if (sa.length > 1 && sa[1] != null) {
                try { pv = Integer.parseInt(sa[1].trim()); } catch (Throwable ignored) {}
            }
            if (pv <= 0 && oldPcts != null) {
                int idx = keepIdx.get(k).intValue();
                if (idx < oldPcts.size() && oldPcts.get(idx) instanceof Number) {
                    pv = ((Number) oldPcts.get(idx)).intValue();
                }
            }
            if (pv < 0) pv = 0;
            raw[k] = pv;
            sum += pv;
        }
        int[] norm = new int[keepRows.size()];
        if (sum > 0 && keepRows.size() > 0) {
            float[] exact = new float[keepRows.size()];
            int used = 0;
            for (int k = 0; k < keepRows.size(); k++) {
                exact[k] = raw[k] * 100f / (float) sum;
                norm[k] = (int) Math.floor(exact[k]);
                used += norm[k];
            }
            int remaining = 100 - used;
            int guard = 0;
            while (remaining > 0 && guard++ < 500) {
                int best = 0;
                float bestRem = -1f;
                for (int k = 0; k < keepRows.size(); k++) {
                    float r = exact[k] - (float) Math.floor(exact[k]);
                    if (r >= bestRem) { bestRem = r; best = k; }
                }
                norm[best]++;
                remaining--;
            }
            guard = 0;
            while (remaining < 0 && guard++ < 500) {
                int best = -1, maxV = -1;
                for (int k = 0; k < keepRows.size(); k++) {
                    if (norm[k] > maxV) { maxV = norm[k]; best = k; }
                }
                if (best < 0 || norm[best] <= 0) break;
                norm[best]--;
                remaining++;
            }
        }

        genres.clear();
        for (int k = 0; k < keepRows.size(); k++) {
            String[] sa = keepRows.get(k);
            if (sa.length > 1) sa[1] = String.valueOf(norm[k]);
            genres.add(sa);
        }
        if (pObj instanceof ArrayList) {
            ((ArrayList<Object>) pObj).clear();
            ((ArrayList<Object>) pObj).addAll(newRelPcts);
        }
        try {
            Field tf = findField(stats.getClass(), "topGenreLabel");
            tf.setAccessible(true);
            tf.set(stats, keepRows.isEmpty() ? null : keepRows.get(0)[0]);
        } catch (Throwable ignored) {}
        return true;
    }

    private static void applyTabBlur(Object ctrl) {
        try {
            Object ltObj = getFieldQuiet(ctrl, "liquidTabs");
            if (!(ltObj instanceof View)) return;

            Method bgM = ltObj.getClass().getMethod("getBackgroundGlass");
            Method indM = ltObj.getClass().getMethod("getIndicatorGlass");
            Object bg = bgM.invoke(ltObj);
            Object ind = indM.invoke(ltObj);

            Class<?> glassCls = Class.forName("aurabuyfix.NativeGlassView");
            Method setBlur = glassCls.getMethod("setBlurDp", Float.TYPE);
            Method setSource = glassCls.getMethod("setBackdropSource", View.class);
            if (sBlurDpField == null) {
                sBlurDpField = glassCls.getDeclaredField("blurDp");
                sBlurDpField.setAccessible(true);
            }
            if (sBackdropSourceField == null) {
                sBackdropSourceField = glassCls.getDeclaredField("backdropSource");
                sBackdropSourceField.setAccessible(true);
            }

            View safeBackdrop = null;
            Object bv = getFieldQuiet(ctrl, "backdropView");
            if (bv instanceof View) safeBackdrop = (View) bv;

            Object[] glasses = new Object[]{bg, ind};
            for (int i = 0; i < glasses.length; i++) {
                if (!(glasses[i] instanceof View)) continue;
                View g = (View) glasses[i];
                float curBlur = sBlurDpField.getFloat(g);
                if (Math.abs(curBlur - TAB_BLUR_DP) > 0.05f) {
                    setBlur.invoke(g, Float.valueOf(TAB_BLUR_DP));
                }
                if (safeBackdrop != null) {
                    Object curSrc = sBackdropSourceField.get(g);
                    if (curSrc != safeBackdrop && !isAncestor(g, safeBackdrop)) {
                        setSource.invoke(g, safeBackdrop);
                    }
                }
            }
        } catch (Throwable t) {
            logErr(t);
        }
    }

    /** Top-right glass share button placed immediately left of the refresh icon. */
    private static void ensureExportButton(final Object ctrl) {
        try {
            Object rootObj = getFieldQuiet(ctrl, "root");
            if (!(rootObj instanceof ViewGroup)) return;

            // Clean up any legacy pill button below liquidTabs from older instances.
            Object ltObj = getFieldQuiet(ctrl, "liquidTabs");
            if (ltObj instanceof View && ((View) ltObj).getParent() instanceof ViewGroup) {
                ViewGroup lp0 = (ViewGroup) ((View) ltObj).getParent();
                for (int i = 0; i < lp0.getChildCount(); i++) {
                    View ch = lp0.getChildAt(i);
                    if (ch.getTag(TAG_EXPORT_BAR) != null && !(ch instanceof FrameLayout)) {
                        lp0.removeViewAt(i);
                        i--;
                    }
                }
            }

            View refresh = findViewByContentDesc((ViewGroup) rootObj, "刷新");
            if (refresh == null) return;
            ViewParent vp = refresh.getParent();
            if (!(vp instanceof FrameLayout)) return;
            final ViewGroup parent = (ViewGroup) vp;

            if (!(refresh.getLayoutParams() instanceof FrameLayout.LayoutParams)) return;
            FrameLayout.LayoutParams refLp = (FrameLayout.LayoutParams) refresh.getLayoutParams();
            int btnSize = refLp.width > 0 ? refLp.width : dp(refresh.getContext(), 44);
            int desiredRightMargin = refLp.rightMargin + btnSize + dp(refresh.getContext(), 10);

            // Already inserted: keep position in sync and stop.
            int cnt = parent.getChildCount();
            for (int i = 0; i < cnt; i++) {
                View c = parent.getChildAt(i);
                if (c.getTag(TAG_EXPORT_BAR) != null) {
                    if (c.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                        FrameLayout.LayoutParams cur = (FrameLayout.LayoutParams) c.getLayoutParams();
                        if (cur.rightMargin != desiredRightMargin || cur.topMargin != refLp.topMargin
                                || cur.gravity != refLp.gravity || cur.width != refLp.width || cur.height != refLp.height) {
                            FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(refLp);
                            nlp.rightMargin = desiredRightMargin;
                            c.setLayoutParams(nlp);
                        }
                    }
                    return;
                }
            }

            final Context ctx = refresh.getContext();
            Object darkObj = getFieldQuiet(ctrl, "dark");
            boolean dark = darkObj instanceof Boolean && (Boolean) darkObj;
            Object accentObj = getFieldQuiet(ctrl, "accent");
            int accent = accentObj instanceof Integer ? (Integer) accentObj : 0xFF2E8CF6;

            // Share icon color: same accent color used by refresh icon (setIcon(2, accent)).
            FrameLayout holder = new FrameLayout(ctx);
            holder.setTag(TAG_EXPORT_BAR, Boolean.TRUE);
            holder.setContentDescription("分享听歌海报");

            View glass;
            Class<?> glassCls = Class.forName("aurabuyfix.NativeGlassView");
            glass = (View) glassCls.getConstructor(Context.class, boolean.class).newInstance(ctx, dark);
            Method setIcon = glassCls.getMethod("setIcon", int.class, int.class);
            setIcon.invoke(glass, Integer.valueOf(0), Integer.valueOf(accent));

            // Use exact same backdrop source as the refresh glass button.
            View backdrop = null;
            try {
                if (sBackdropSourceField == null) {
                    sBackdropSourceField = glassCls.getDeclaredField("backdropSource");
                    sBackdropSourceField.setAccessible(true);
                }
                Object src = sBackdropSourceField.get(refresh);
                if (src instanceof View) backdrop = (View) src;
            } catch (Throwable ignored) {}
            if (backdrop == null && getFieldQuiet(ctrl, "backdropView") instanceof View) {
                backdrop = (View) getFieldQuiet(ctrl, "backdropView");
            }
            if (backdrop != null) {
                Method setSource = glassCls.getMethod("setBackdropSource", View.class);
                setSource.invoke(glass, backdrop);
            }

            glass.setClickable(true);
            glass.setContentDescription("分享听歌海报");
            glass.setBackgroundColor(Color.TRANSPARENT);

            final View btnRef = glass;
            View.OnClickListener click = new View.OnClickListener() {
                @Override public void onClick(View v) {
                    openFullPoster(ctrl, btnRef);
                }
            };
            glass.setOnClickListener(click);
            holder.setOnClickListener(click);

            holder.addView(glass, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            // Share glyph overlay: non-clickable so touch events fall through to glass below.
            ShareIconView icon = new ShareIconView(ctx, accent);
            icon.setClickable(false);
            icon.setFocusable(false);
            icon.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            holder.addView(icon, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(refLp);
            lp.rightMargin = desiredRightMargin;
            parent.addView(holder, lp);
            holder.bringToFront();
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static View findViewByContentDesc(ViewGroup group, String desc) {
        int n = group.getChildCount();
        for (int i = 0; i < n; i++) {
            View c = group.getChildAt(i);
            CharSequence cd = c.getContentDescription();
            if (cd != null && desc.contentEquals(cd)) return c;
            if (c instanceof ViewGroup) {
                View r = findViewByContentDesc((ViewGroup) c, desc);
                if (r != null) return r;
            }
        }
        return null;
    }

    /** Crisp 3-node Android share symbol drawn in the same accent color as the refresh icon. */
    private static final class ShareIconView extends View {
        private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        ShareIconView(Context ctx, int color) {
            super(ctx);
            strokePaint.setColor(color);
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeCap(Paint.Cap.ROUND);
            fillPaint.setColor(color);
            fillPaint.setStyle(Paint.Style.FILL);
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth(), h = getHeight();
            if (w < 4f || h < 4f) return;
            float cx = w * 0.5f, cy = h * 0.5f;
            float u = Math.min(w, h) / 44.0f; // dp-like unit inside the 44dp glass circle
            float r = 2.55f * u;

            strokePaint.setStrokeWidth(1.85f * u);
            canvas.drawLine(cx - 4.1f * u, cy - 1.2f * u, cx + 3.9f * u, cy - 4.7f * u, strokePaint);
            canvas.drawLine(cx - 4.1f * u, cy + 1.2f * u, cx + 3.9f * u, cy + 4.7f * u, strokePaint);

            canvas.drawCircle(cx + 6.4f * u, cy - 6.0f * u, r, fillPaint);
            canvas.drawCircle(cx - 6.6f * u, cy, r, fillPaint);
            canvas.drawCircle(cx + 6.4f * u, cy + 6.0f * u, r, fillPaint);
        }
    }

    private static boolean isAncestor(View child, View candidate) {
        if (child == candidate) return true;
        ViewParent p = child.getParent();
        while (p != null) {
            if (p == candidate) return true;
            p = p.getParent();
        }
        return false;
    }

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private static Object getFieldQuiet(Object obj, String name) {
        try { return getField(obj, name); } catch (Throwable t) { return null; }
    }

    private static Object getField(Object obj, String name) throws Exception {
        Field f = findField(obj.getClass(), name);
        f.setAccessible(true);
        return f.get(obj);
    }

    private static Field findField(Class<?> cls, String name) throws NoSuchFieldException {
        Class<?> c = cls;
        while (c != null) {
            try { return c.getDeclaredField(name); } catch (NoSuchFieldException ignored) {}
            c = c.getSuperclass();
        }
        throw new NoSuchFieldException(name);
    }

    private static void logErr(Throwable t) {
        try {
            StartupGuard.logHookError(t);
        } catch (Throwable ignored) {
        }
    }

    private static final int TAG_STAT_EXTRA = 0x5A5A32E1;
    private static final int TAG_DAILY_TV = 0x5A5A32E2;
    private static final int TAG_DISCOVER_CARD = 0x5A5A32E3;
    private static final int TAG_OVERLAY_PIE = 0x5A5A32E4;
    private static final int TAG_OVERLAY_BAR = 0x5A5A32E5;

    private static boolean isOverlayManagedChart(View v) {
        if (v == null) return false;
        String cls = v.getClass().getName();
        return "aurabuyfix.ReportUi$GenrePieView".equals(cls) || "aurabuyfix.ReportUi$RhythmChartView".equals(cls);
    }

    private static void openFullPoster(Object ctrl, View btn) {
        try {
            Class<?> ap = Class.forName("aurabuyfix.AuraPoster");
            Method m = ap.getMethod("export", Object.class, View.class);
            m.invoke(null, ctrl, btn);
        } catch (Throwable t) {
            try { ReportPoster.export(ctrl, btn); } catch (Throwable e) { logErr(e); }
        }
    }

    private static void applyChartOverlays(Object ctrl, int mode, int main, boolean dark, View barV, View pieV, int gen) {
        try {
            int accent = main;
            float[] ts = {0f, 0.16f, 0.32f, 0.48f, 0.64f, 0.80f};
            int[] pal = new int[6];
            for (int i = 0; i < 6; i++) pal[i] = blendColor(main, dark ? 0xFF22222B : 0xFFFFFFFF, ts[i]);
            int hole = 0xFFFFFFFF;
            try { hole = DesignTokens.cardBgForContext(pieV != null ? pieV.getContext() : (barV != null ? barV.getContext() : null)); }
            catch (Throwable ignored) { hole = dark ? 0xFF1E1E26 : 0xFFFFFFFF; }

            if (pieV instanceof ViewGroup) {
                // rare
            }
            if (pieV != null && pieV.getParent() instanceof ViewGroup) {
                ViewGroup p = (ViewGroup) pieV.getParent();
                // ChartOverlay 嵌在原位包裹容器内；整卡根到覆盖层走查时 playStagger 不会改原 View alpha
                NumberFlip.ChartOverlay ov = NumberFlip.installOverlay(ctrl, p, pieV, true, pal, accent, hole, dark, 80L, 950L);
                if (ov != null) pieV.setTag(TAG_OVERLAY_PIE, ov);
            }
            if (barV != null && barV.getParent() instanceof ViewGroup) {
                ViewGroup p = (ViewGroup) barV.getParent();
                NumberFlip.ChartOverlay ov = NumberFlip.installOverlay(ctrl, p, barV, false, pal, accent, hole, dark, 220L, 1050L);
                if (ov != null) barV.setTag(TAG_OVERLAY_BAR, ov);
            }
            if (pieV != null && pieV.getTag(TAG_OVERLAY_PIE) != null || barV != null && barV.getTag(TAG_OVERLAY_BAR) != null) {
                ReportChartTap.attach(ctrl, pieV != null ? findTopGroup(pieV) : null, pieV != null ? findTopGroup(pieV) : null);
            }
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static ViewGroup findTopGroup(View v) {
        View cur = v;
        ViewGroup last = cur.getParent() instanceof ViewGroup ? (ViewGroup) cur.getParent() : null;
        while (cur.getParent() instanceof ViewGroup) {
            ViewGroup p = (ViewGroup) cur.getParent();
            if (p.getChildCount() <= 12) last = p;
            cur = p;
        }
        return last;
    }

    private static void applyExtraStatsUI(final Object ctrl, final ViewGroup content, final int mode, final int main) {
        try {
            ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
            if (ex == null) return;
            Object dkO = getFieldQuiet(ctrl, "dark");
            final boolean dark = dkO instanceof Boolean && (Boolean) dkO;

            // b4r4: do not scatter loose TextViews into random containers; keep metrics inside one native-style card.
            View strayDaily = findTagged(content, TAG_DAILY_TV);
            if (strayDaily != null && strayDaily.getParent() instanceof ViewGroup) {
                ((ViewGroup) strayDaily.getParent()).removeView(strayDaily);
            }

            View cardV = findTagged(content, TAG_DISCOVER_CARD);
            ViewGroup card;
            if (cardV instanceof ViewGroup) {
                card = (ViewGroup) cardV;
            } else {
                card = new LinearLayout(content.getContext());
                ((LinearLayout) card).setOrientation(LinearLayout.VERTICAL);
                card.setTag(TAG_STAT_EXTRA, Boolean.TRUE);
                card.setTag(TAG_DISCOVER_CARD, Boolean.TRUE);
                TextView line1 = new TextView(content.getContext());
                line1.setTag(TAG_STAT_EXTRA, Boolean.TRUE);
                line1.setTag(0x5A5A32E6, Boolean.TRUE);
                TextView line2 = new TextView(content.getContext());
                line2.setTag(TAG_STAT_EXTRA, Boolean.TRUE);
                line2.setTag(0x5A5A32E7, Boolean.TRUE);
                card.addView(line1);
                LinearLayout.LayoutParams l2lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                l2lp.topMargin = dp(content.getContext(), 6f);
                card.addView(line2, l2lp);
            }

            // Native card background color from controller.cardBg when available; fully opaque.
            int cardBgColor = dark ? 0xFF1C1C1E : 0xFFFFFFFF;
            try {
                Object cbO = getFieldQuiet(ctrl, "cardBg");
                if (cbO instanceof Integer) cardBgColor = (Integer) cbO;
            } catch (Throwable ignored) {}
            android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable();
            bg.setColor(cardBgColor);
            bg.setCornerRadius(dp(content.getContext(), 16f));
            card.setBackground(bg);
            card.setPadding(dp(content.getContext(), 16f), dp(content.getContext(), 13f),
                    dp(content.getContext(), 16f), dp(content.getContext(), 13f));

            // Position: right below summaryTv block (or before artistsCardBox fallback), aligned to artistsCardBox margins.
            int targetIndex = -1;
            View summaryV = getFieldQuiet(ctrl, "summaryTv") instanceof View ? (View) getFieldQuiet(ctrl, "summaryTv") : null;
            if (summaryV != null) {
                View cur = summaryV;
                while (cur != null && cur.getParent() != content) cur = cur.getParent() instanceof View ? (View) cur.getParent() : null;
                if (cur != null && cur.getParent() == content) targetIndex = content.indexOfChild(cur) + 1;
            }
            if (targetIndex < 0) {
                Object ab = getFieldQuiet(ctrl, "artistsCardBox");
                if (ab instanceof View && ((View) ab).getParent() == content) targetIndex = content.indexOfChild((View) ab);
            }
            if (targetIndex < 0) targetIndex = content.getChildCount();
            targetIndex = Math.max(0, Math.min(targetIndex, content.getChildCount()));

            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            Object ab2 = getFieldQuiet(ctrl, "artistsCardBox");
            if (ab2 instanceof View && ((View) ab2).getParent() == content && ((View) ab2).getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) ((View) ab2).getLayoutParams();
                clp.leftMargin = mlp.leftMargin;
                clp.rightMargin = mlp.rightMargin;
            }
            clp.topMargin = dp(content.getContext(), 4f);
            clp.bottomMargin = dp(content.getContext(), 12f);

            int curIdx = card.getParent() == content ? content.indexOfChild(card) : -1;
            if (card.getParent() == null) {
                content.addView(card, targetIndex, clp);
            } else if (curIdx >= 0 && curIdx != targetIndex && card.getParent() instanceof ViewGroup) {
                ViewGroup pg = (ViewGroup) card.getParent();
                pg.removeView(card);
                content.addView(card, targetIndex, clp);
            } else if (card.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams lp0 = (ViewGroup.MarginLayoutParams) card.getLayoutParams();
                lp0.leftMargin = clp.leftMargin;
                lp0.rightMargin = clp.rightMargin;
            }

            View line1 = findTagged((ViewGroup) cardV_safe(card), 0x5A5A32E6);
            View line2 = findTagged((ViewGroup) cardV_safe(card), 0x5A5A32E7);
            if (line1 instanceof TextView) {
                ((TextView) line1).setText("本期新发现  " + ex.newSongs + " 首新歌 · " + ex.newArtists + " 位新歌手");
                ((TextView) line1).setTextSize(14.5f);
                ((TextView) line1).setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                ((TextView) line1).setTextColor(dark ? 0xFFF2F2F5 : 0xFF1C1C1E);
            }
            if (line2 instanceof TextView) {
                ((TextView) line2).setText("日均 " + durZhShort(ex.dailyAvg) + "  ·  歌手 " + ex.artistCount + " 位  ·  专辑 " + ex.albumCount + " 张");
                ((TextView) line2).setTextSize(12.5f);
                ((TextView) line2).setTypeface(android.graphics.Typeface.DEFAULT);
                ((TextView) line2).setTextColor(dark ? 0xFF9A9AA2 : 0xFF66666C);
            }
        } catch (Throwable t) {
            logErr(t);
        }
    }

    private static View cardV_safe(View v) {
        return v;
    }

    private static View findTagged(ViewGroup root, int key) {
        if (root == null) return null;
        for (int i = 0; i < root.getChildCount(); i++) {
            View ch = root.getChildAt(i);
            if (ch == null) continue;
            if (ch.getTag(key) != null) return ch;
            if (ch instanceof ViewGroup) {
                View r = findTagged((ViewGroup) ch, key);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static TextView findTextViewContainsLocal(ViewGroup g, String key) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch instanceof TextView) {
                CharSequence cs = ((TextView) ch).getText();
                if (cs != null && cs.toString().contains(key) && cs.length() <= 10) return (TextView) ch;
            }
            if (ch instanceof ViewGroup) {
                TextView r = findTextViewContainsLocal((ViewGroup) ch, key);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static TextView findTextViewExactLocal(ViewGroup g, String s) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch instanceof TextView && s.contentEquals(((TextView) ch).getText())) return (TextView) ch;
            if (ch instanceof ViewGroup) {
                TextView r = findTextViewExactLocal((ViewGroup) ch, s);
                if (r != null) return r;
            }
        }
        return null;
    }

    private static String durZhShort(long sec) {
        if (sec <= 0L) return "0 分钟";
        long h = sec / 3600L, m = (sec % 3600L) / 60L;
        if (h > 0) return m > 0 ? h + " 小时 " + m + " 分" : h + " 小时";
        return m > 0 ? m + " 分钟" : Math.max(1L, sec) + " 秒";
    }
}
