package aurabuyfix;

import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.util.Log;
import android.view.Choreographer;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;

/**
 * 歌单详情页「定位当前播放」悬浮按钮（方案 Q1–Q21 定稿）。
 *
 * 注入点：
 *   aw.smali  aw.i(...) 入口                      -> PlaylistLocate.onHost(p0)
 *   tk3.smali tk3.f(...) 构造完 bj3 之后          -> PlaylistLocate.onContent(v0)
 *   zy.smali  zy.d(...) 根 pages 创建/恢复之后    -> PlaylistLocate.setPages(v47)
 */
public final class PlaylistLocate {
    private static final String TAG = "PlaylistLocate";
    private static final boolean DBG = false;

    // ===== 已定参数 =====
    private static final float DP_SIZE = 40f;         // Q18 直径
    private static final float DP_RIGHT = 16f;        // 距右
    private static final float DP_GAP = 12f;          // 距迷你播放器上沿
    private static final float DP_NAV_FIX = 0f;       // 真机微调（见方案 §3.3）
    private static final float DP_STROKE = 1.5f;      // 描边粗
    private static final int MS_FADE = 150;           // 出现/消失
    private static final int MS_RING = 680;           // 描边时长
    private static final long NS_SCROLL_MAX = 900L * 1000000L;
    private static final float FAR_SPEED_DP = 2200f;  // 远距离匀速 dp/s
    private static final double NEAR_TAU = 0.07;      // 近距离指数缓动时间常数 s

    private static final int C_ACCENT = 0xFF0071E3;   // Q11/Q12
    private static final int C_RING = 0xFF8E8E93;     // Q17 中性灰
    private static final int C_SURFACE = 0xF7FFFFFF;  // Q9 浅色表面 97% 白
    private static final int C_HAIRLINE = 0x1F000000; // 表面 1dp 细描边

    private PlaylistLocate() {}

    // ================= 上下文与状态 =================
    static final class Ctx {
        Object fh3;            // fh3 LazyListState
        String route;          // "collection:..."
        Object aw;             // aw
        Object bj;             // bj3
        Object model;          // v50
        Object padding;        // i35
        Object searchQ;        // State<String> (aw.U)
        Object searchExp;      // State<Boolean> (aw.V)
        Object tracksRef;      // 缓存 displayTracks 身份
        HashMap<String, Integer> trackIndex;
    }

    static final class Anim {
        Object fh3; int targetIndex; long startNs; long lastNs;
    }

    private static final Map<Object, Ctx> BY_STATE = new HashMap<Object, Ctx>();
    private static final Map<String, Ctx> BY_ROUTE = new HashMap<String, Ctx>();
    private static volatile Object sAw;
    private static volatile Object sPages;    // lj6（SnapshotStateList<String>）

    private static Activity sAct;
    private static OverlayView sView;
    private static float sDensity = 3f;
    private static Ctx sActive;
    private static int sTargetIndex = -1;
    private static Anim sAnim;

    private static float sFabAlpha, sFabFrom, sFabTo;
    private static long sFabStartNs;
    private static boolean sPressed;
    private static float sFabCenterY = -1000f;

    private static int sRingIndex = -1;
    private static long sRingStartNs;
    private static float sRingAlpha, sRingTop = -1f, sRingBottom = -1f;
    private static float sRingInsetPx = 0f;

    private static boolean sFramePosted;
    private static boolean sLoggedPagesOk;

    // ================= hook A：aw.i 入口 =================
    public static void onHost(Object aw) {
        try {
            if (aw == null) return;
            sAw = aw;
            if (sPages == null) sPages = findPages(aw);
            if (sPages != null && !sLoggedPagesOk) {
                sLoggedPagesOk = true;
                Log.i(TAG, "pages ok, route=" + strFld(aw, "n"));
            } else if (DBG) {
                Log.d(TAG, "pages state=" + (sPages != null));
            }
            ensureFrame();
        } catch (Throwable t) { Log.w(TAG, "onHost", t); }
    }

    /** 由 zy.d 根 pages 创建处直传（方案 §9.1 兜底），确保 pages 引用精确可靠。 */
    public static void setPages(Object pages) {
        try {
            if (pages instanceof List) {
                sPages = pages;
                if (!sLoggedPagesOk) {
                    sLoggedPagesOk = true;
                    Log.i(TAG, "pages ok via setPages size=" + ((List) pages).size());
                }
                ensureFrame();
            }
        } catch (Throwable t) { Log.w(TAG, "setPages", t); }
    }

    // ================= hook B：tk3.f 造好 bj3 =================
    public static void onContent(Object bj) {
        try {
            if (bj == null) return;
            Object fh3 = fld(bj, "r");
            if (fh3 == null) return;
            Ctx c = BY_STATE.get(fh3);
            if (c == null) {
                c = new Ctx();
                c.fh3 = fh3;
                Object aw = sAw;                    // 首次创建在 aw.i -> tk3.f 链里
                c.aw = aw;
                if (aw != null) {
                    c.route = strFld(aw, "n");
                    c.searchQ = fld(aw, "U");
                    c.searchExp = fld(aw, "V");
                }
                BY_STATE.put(fh3, c);
                if (c.route != null) BY_ROUTE.put(c.route, c);
                Log.i(TAG, "new ctx route=" + c.route);
            }
            c.bj = bj;
            c.model = fld(bj, "B");
            c.padding = fld(bj, "s");
            ensureFrame();
        } catch (Throwable t) { Log.w(TAG, "onContent", t); }
    }

    // ================= 主循环（Choreographer） =================
    private static final Choreographer.FrameCallback FRAME = new Choreographer.FrameCallback() {
        @Override public void doFrame(long ns) {
            try {
                Activity act = topActivity();
                if (act == null) {
                    if (sView != null) detachView();
                } else {
                    if (act != sAct || sView == null || !sView.isAttachedToWindow()) attach(act);
                    if (sView != null) tick(ns);
                }
            } catch (Throwable t) { Log.w(TAG, "frame", t); }
            Choreographer.getInstance().postFrameCallback(this);
        }
    };

    private static void ensureFrame() {
        if (sFramePosted) return;
        try {
            sFramePosted = true;
            Choreographer.getInstance().postFrameCallback(FRAME);
        } catch (Throwable t) {
            sFramePosted = false;
            Log.w(TAG, "ensureFrame", t);
        }
    }

    private static void attach(Activity act) {
        detachView();
        try {
            ViewGroup content = (ViewGroup) act.findViewById(android.R.id.content);
            if (content == null) return;
            sDensity = act.getResources().getDisplayMetrics().density;
            OverlayView v = new OverlayView(act);
            content.addView(v, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
            sAct = act; sView = v;
            ensureFrame();
        } catch (Throwable t) { Log.w(TAG, "attach", t); }
    }

    private static void detachView() {
        try {
            if (sView != null && sView.getParent() instanceof ViewGroup) {
                ((ViewGroup) sView.getParent()).removeView(sView);
            }
        } catch (Throwable ignore) {}
        sView = null; sAct = null;
        sPressed = false; sAnim = null; sRingIndex = -1; sRingAlpha = 0f;
        sFabAlpha = 0f; sFabTo = 0f;
    }

    // ================= 每帧 =================
    private static void tick(long ns) {
        OverlayView v = sView;
        if (v == null) return;
        boolean dirty = false;
        Ctx c = activeCtx();
        sActive = c;

        if (c == null) {
            sAnim = null; sTargetIndex = -1;
            if (sRingIndex >= 0) { sRingIndex = -1; sRingAlpha = 0f; dirty = true; }
            dirty |= fadeFab(false, ns);
            if (dirty) v.invalidate();
            return;
        }

        // ---- 硬门禁：搜索 / 多选 ----
        boolean blocked = searchActive(c) || selectionOn(c);
        Object cur = blocked ? null : callNoArg(c.model, "g1");
        int ti = -1;
        List tracks = null;
        if (cur != null) {
            tracks = tracksOf(c);
            ti = tracks != null ? indexOfSong(c, tracks, songKey(cur)) : -1;
        }
        if (blocked || ti < 0) {
            sAnim = null; sTargetIndex = -1;
            if (sRingIndex >= 0) { sRingIndex = -1; sRingAlpha = 0f; dirty = true; }
            dirty |= fadeFab(false, ns);
            if (dirty) v.invalidate();
            return;
        }

        Object info = callNoArg(c.fh3, "j");
        List vis = info != null ? (List) fld(info, "n") : null;
        if (vis == null) { dirty |= fadeFab(false, ns); if (dirty) v.invalidate(); return; }

        int vpStart = intFld(info, "o");
        int vpEnd = intFld(info, "p");
        int base = resolveBase(c, vis, tracks);
        if (base < 0) base = 1;                       // 兜底：只有 hero 可见
        int targetIndex = base + ti;
        if (targetIndex < 0) targetIndex = 0;
        sTargetIndex = targetIndex;

        // ---- 滚动动画 ----
        if (sAnim != null) {
            if (sAnim.fh3 != c.fh3) {
                sAnim = null;
            } else if (stepScroll(c, vis, vpStart, vpEnd, ns)) {
                sAnim = null;
                fadeFab(false, ns);                   // Q20：到位直接淡出
                startRing(targetIndex, ns);
            }
        }

        // ---- FAB 显隐（Q4 / Q21 / Q3） ----
        if (sAnim == null) {
            Object tw = findItem(vis, targetIndex);
            boolean fully = false;
            if (tw != null) {
                int top = intFld(tw, "n");
                int sz = sizeOf(tw);
                fully = top >= vpStart && top + sz <= vpEnd;
            }
            dirty |= fadeFab(!fully, ns);
        }

        // ---- 描边（Q6/Q7/Q17/Q19） ----
        dirty |= updateRing(vis, ns);

        // ---- FAB 垂直锚点 ----
        float bottomDp = c.padding != null ? floatFld(c.padding, "d") : 0f;
        sFabCenterY = v.getHeight() - (bottomDp + DP_GAP + DP_NAV_FIX) * sDensity - DP_SIZE * sDensity / 2f;

        if (dirty) v.invalidate();
    }

    @SuppressWarnings("unchecked")
    private static List<Object> tracksOf(Ctx c) {
        Object a = fld(c.bj, "A");
        if (a instanceof List) return (List<Object>) a;
        Object aw = c.aw != null ? c.aw : sAw;
        String[] names = {"B", "C", "D"};
        for (int i = 0; i < names.length; i++) {
            Object r = fld(aw, names[i]);
            if (r instanceof List && !((List) r).isEmpty()) return (List<Object>) r;
        }
        return a instanceof List ? (List<Object>) a : null;
    }

    private static Ctx activeCtx() {
        Object pl = sPages;
        if (!(pl instanceof List)) return null;
        List pages = (List) pl;
        if (pages.isEmpty()) return null;
        Object top;
        try { top = pages.get(pages.size() - 1); } catch (Throwable t) { return null; }
        if (!(top instanceof String)) return null;
        String route = (String) top;
        if (!route.startsWith("collection:")) return null;
        Ctx c = BY_ROUTE.get(route);
        if (c == null || c.bj == null || c.fh3 == null) return null;
        return c;
    }

    private static boolean searchActive(Ctx c) {
        Object exp = stateVal(c.searchExp);
        if (Boolean.TRUE.equals(exp)) return true;
        Object q = stateVal(c.searchQ);
        return q instanceof String && ((String) q).length() > 0;
    }

    private static boolean selectionOn(Ctx c) {
        Object b = fld(c.bj, "i");
        return Boolean.TRUE.equals(b);
    }

    // ================= 滚动动画 =================
    private static void triggerLocate() {
        Ctx c = sActive;
        if (sView == null || c == null || sTargetIndex < 0 || sAnim != null) return;
        try { sView.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK); } catch (Throwable ignore) {}
        Anim a = new Anim();
        a.fh3 = c.fh3; a.targetIndex = sTargetIndex;
        sAnim = a;
    }

    /** @return true = 已到位/结束 */
    private static boolean stepScroll(Ctx c, List vis, int vpStart, int vpEnd, long ns) {
        Anim a = sAnim;
        if (a.startNs == 0L) { a.startNs = ns; a.lastNs = ns; }
        long dtNs = ns - a.lastNs;
        a.lastNs = ns;
        if (dtNs <= 0L) dtNs = 16000000L;
        double dt = dtNs / 1e9;

        Object tw = findItem(vis, a.targetIndex);
        if (tw != null) {
            int top = intFld(tw, "n");
            int sz = sizeOf(tw);
            int center = (vpStart + vpEnd) / 2;
            int desired = center - sz / 2;
            int rem = top - desired;
            if (Math.abs(rem) <= 1) return true;
            double alpha = 1.0 - Math.exp(-dt / NEAR_TAU);
            float step = (float) (rem * alpha);
            if (Math.abs(step) < 0.5f) step = rem;
            float consumed = dispatchDelta(c.fh3, step);
            if (Math.abs(consumed) < 0.01f) {
                snapTo(c.fh3, a.targetIndex, desired, vpStart, vpEnd);
                return true;
            }
        } else {
            int first = vis.isEmpty() ? 0 : intFld(vis.get(0), "a");
            int last = vis.isEmpty() ? 0 : intFld(vis.get(vis.size() - 1), "a");
            int dir = a.targetIndex > last ? 1 : (a.targetIndex < first ? -1 : 1);
            float step = (float) (dir * FAR_SPEED_DP * sDensity * dt);
            if (Math.abs(step) < 0.5f) step = dir;
            float consumed = dispatchDelta(c.fh3, step);
            if (Math.abs(consumed) < 0.01f) {
                snapTo(c.fh3, a.targetIndex, -1, vpStart, vpEnd);
                return true;
            }
        }
        if (ns - a.startNs > NS_SCROLL_MAX) {
            snapTo(c.fh3, a.targetIndex, -1, vpStart, vpEnd);
            return true;
        }
        return false;
    }

    private static void snapTo(Object fh3, int index, int desiredTop, int vpStart, int vpEnd) {
        try {
            int offset = desiredTop >= 0 ? -(desiredTop - vpStart)
                    : -( ((vpEnd - vpStart) / 2) - 40 );   // 兜底估算
            Method m = methodOf(fh3, "m", int.class, int.class, boolean.class);
            if (m != null) m.invoke(fh3, index, offset, Boolean.TRUE);
        } catch (Throwable t) { Log.w(TAG, "snap", t); }
    }

    private static float dispatchDelta(Object fh3, float d) {
        try {
            Method m = methodOf(fh3, "e", float.class);
            if (m == null) return 0f;
            Object r = m.invoke(fh3, d);
            return r instanceof Number ? ((Number) r).floatValue() : 0f;
        } catch (Throwable t) { return 0f; }
    }

    // ================= FAB 淡入淡出 =================
    /** @return true = 当前帧 alpha 有变化，需要重绘 */
    private static boolean fadeFab(boolean show, long ns) {
        float to = show ? 1f : 0f;
        if (sFabTo != to) {                           // 目标变了：记下起点重新开始
            sFabFrom = sFabAlpha; sFabTo = to; sFabStartNs = ns;
            return true;
        }
        if (sFabAlpha == sFabTo) return false;        // 已在目标值
        float p = (ns - sFabStartNs) / (MS_FADE * 1000000f);
        if (p >= 1f) { sFabAlpha = sFabTo; return true; }
        if (p < 0f) p = 0f;
        sFabAlpha = sFabFrom + (sFabTo - sFabFrom) * p;
        return true;
    }

    // ================= 描边 =================
    private static void startRing(int index, long ns) {
        sRingIndex = index; sRingStartNs = ns; sRingAlpha = 0f; sRingTop = -1f; sRingBottom = -1f;
        if (sView != null) sView.invalidate();
    }

    private static boolean updateRing(List vis, long ns) {
        if (sRingIndex < 0) return false;
        long dtMs = (ns - sRingStartNs) / 1000000L;
        if (dtMs > MS_RING) { sRingIndex = -1; sRingAlpha = 0f; return true; }
        Object tw = findItem(vis, sRingIndex);
        if (tw == null) { sRingIndex = -1; sRingAlpha = 0f; return true; }
        float a;
        if (dtMs < 80) a = dtMs / 80f;
        else if (dtMs < 420) a = 1f;
        else a = 1f - (dtMs - 420f) / 260f;
        if (a < 0f) a = 0f; if (a > 1f) a = 1f;
        float p = dtMs < 160 ? (dtMs / 160f) : 1f;
        float ease = 1f - (1f - p) * (1f - p);
        float marginDp = 26f - 14f * ease;
        sRingInsetPx = marginDp * sDensity;
        int top = intFld(tw, "n");
        sRingTop = top; sRingBottom = top + sizeOf(tw);
        sRingAlpha = a;
        return true;
    }

    // ================= 列表 / 下标工具 =================
    private static int indexOfSong(Ctx c, List tracks, String key) {
        if (tracks == null || key == null) return -1;
        if (c.tracksRef != tracks) {
            HashMap<String, Integer> m = new HashMap<String, Integer>(tracks.size() * 2 + 1);
            for (int i = 0; i < tracks.size(); i++) {
                String k = songKey(tracks.get(i));
                if (k != null && !m.containsKey(k)) m.put(k, i);
            }
            c.tracksRef = tracks; c.trackIndex = m;
        }
        Integer idx = c.trackIndex.get(key);
        return idx == null ? -1 : idx.intValue();
    }

    private static int resolveBase(Ctx c, List vis, List tracks) {
        int footerBase = Integer.MIN_VALUE;
        for (int i = 0; i < vis.size(); i++) {
            Object w = vis.get(i);
            Object key = fld(w, "j");
            if (!(key instanceof String)) continue;
            String s = (String) key;
            int idx = intFld(w, "a");
            if ("cloud_song_paging".equals(s)) footerBase = idx - tracks.size();
            String songKey = s.startsWith("rank-") ? s.substring(5) : s;
            int ti = indexOfSong(c, tracks, songKey);
            if (ti >= 0) return idx - ti;
        }
        return footerBase == Integer.MIN_VALUE ? -1 : footerBase;
    }

    private static Object findItem(List vis, int index) {
        if (vis == null) return null;
        for (int i = 0; i < vis.size(); i++) {
            Object w = vis.get(i);
            if (intFld(w, "a") == index) return w;
        }
        return null;
    }

    private static int sizeOf(Object wg3) {
        Object r = callNoArg(wg3, "b");
        return r instanceof Number ? ((Number) r).intValue() : 0;
    }

    private static String songKey(Object song) {
        Object r = callNoArg(song, "g");
        return r instanceof String ? (String) r : null;
    }

    // ================= pages 反射兜底 =================
    private static Object findPages(Object aw) {
        Object[] cands = { fld(aw, "k"), fld(aw, "l"), fld(aw, "p") };   // open / back / onEnterOobe 闭包
        for (int i = 0; i < cands.length; i++) {
            Object r = findLj6(cands[i], 0, new IdentityHashMap<Object, Boolean>());
            if (r != null) return r;
        }
        try {
            Field[] fs = aw.getClass().getDeclaredFields();
            IdentityHashMap<Object, Boolean> seen = new IdentityHashMap<Object, Boolean>();
            for (int i = 0; i < fs.length; i++) {
                try {
                    fs[i].setAccessible(true);
                    Object r = findLj6(fs[i].get(aw), 0, seen);
                    if (r != null) return r;
                } catch (Throwable ignore) {}
            }
        } catch (Throwable ignore) {}
        return null;
    }

    private static Object findLj6(Object o, int depth, IdentityHashMap<Object, Boolean> seen) {
        if (o == null || depth > 2 || seen.put(o, Boolean.TRUE) != null) return null;
        Class<?> c = o.getClass();
        if ("lj6".equals(c.getName())) return o;
        if (o instanceof String || o instanceof Number || o instanceof Boolean || o instanceof List) return null;
        String cn = c.getName();
        if (cn.startsWith("java.") || cn.startsWith("android.") || cn.startsWith("androidx.") || cn.startsWith("kotlin.")) return null;
        try {
            Field[] fs = c.getDeclaredFields();
            for (int i = 0; i < fs.length; i++) {
                try {
                    fs[i].setAccessible(true);
                    Object v = fs[i].get(o);
                    if (v == null) continue;
                    if ("lj6".equals(v.getClass().getName())) return v;
                    if (depth < 2) {
                        Object r = findLj6(v, depth + 1, seen);
                        if (r != null) return r;
                    }
                } catch (Throwable ignore) {}
            }
        } catch (Throwable ignore) {}
        return null;
    }

    // ================= 反射工具 =================
    private static final Map<String, Field> FIELDS = new HashMap<String, Field>();
    private static final Map<String, Method> METHODS = new HashMap<String, Method>();

    private static Field fieldOf(Object o, String name) {
        if (o == null) return null;
        Class<?> c = o.getClass();
        String k = c.getName() + '#' + name;
        Field f = FIELDS.get(k);
        if (f != null) return f;
        for (Class<?> x = c; x != null; x = x.getSuperclass()) {
            try { f = x.getDeclaredField(name); f.setAccessible(true); FIELDS.put(k, f); return f; }
            catch (Throwable ignore) {}
        }
        return null;
    }

    private static Object fld(Object o, String name) {
        Field f = fieldOf(o, name);
        if (f == null) return null;
        try { return f.get(o); } catch (Throwable t) { return null; }
    }
    private static int intFld(Object o, String name) {
        Object v = fld(o, name);
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }
    private static float floatFld(Object o, String name) {
        Object v = fld(o, name);
        return v instanceof Number ? ((Number) v).floatValue() : 0f;
    }
    private static String strFld(Object o, String name) {
        Object v = fld(o, name);
        return v instanceof String ? (String) v : null;
    }

    private static Method methodOf(Object o, String name, Class<?>... args) {
        if (o == null) return null;
        Class<?> c = o.getClass();
        StringBuilder sb = new StringBuilder(c.getName()).append('#').append(name).append('(');
        for (int i = 0; i < args.length; i++) sb.append(args[i].getName()).append(',');
        String key = sb.append(')').toString();
        Method m = METHODS.get(key);
        if (m != null) return m;
        try {
            m = c.getMethod(name, args);
            m.setAccessible(true);
            METHODS.put(key, m);
            return m;
        } catch (Throwable ignore) {}
        for (Class<?> x = c; x != null; x = x.getSuperclass()) {
            try { m = x.getDeclaredMethod(name, args); m.setAccessible(true); METHODS.put(key, m); return m; }
            catch (Throwable ignore) {}
        }
        return null;
    }

    private static Object callNoArg(Object o, String name) {
        try {
            Method m = methodOf(o, name);
            return m == null ? null : m.invoke(o);
        } catch (Throwable t) { return null; }
    }

    private static Object stateVal(Object st) {
        if (st == null) return null;
        try { return CRef.stGet(st); } catch (Throwable t) {
            return callNoArg(st, "getValue");
        }
    }

    private static Activity topActivity() {
        try {
            Class<?> c = Class.forName("aurabuyfix.HubEnv");
            Object a = c.getMethod("topActivity").invoke(null);
            return a instanceof Activity ? (Activity) a : null;
        } catch (Throwable t) { return null; }
    }

    // ================= 悬浮层 View =================
    static final class OverlayView extends View {
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint icon = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shadow = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);

        OverlayView(Activity act) {
            super(act);
            setWillNotDraw(false);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setColor(C_RING);
            icon.setStyle(Paint.Style.STROKE);
            icon.setColor(C_ACCENT);
            icon.setStrokeWidth(1.6f * sDensity);
            icon.setStrokeCap(Paint.Cap.ROUND);
            dot.setStyle(Paint.Style.FILL);
            dot.setColor(C_ACCENT);
        }

        @Override protected void onDraw(Canvas canvas) {
            int w = getWidth();
            if (w <= 0) return;

            // 1) 选项②：内缩圆角细框（深灰 1.5dp，不透明度约 42%，内缩 12dp）
            if (sRingAlpha > 0.003f && sRingBottom > sRingTop) {
                float sw = DP_STROKE * sDensity;
                stroke.setStrokeWidth(sw);
                stroke.setColor(0xFF28282D);
                stroke.setAlpha(Math.round(107f * sRingAlpha));
                float m = sRingInsetPx;
                float padV = 3f * sDensity;
                float topR = sRingTop + padV;
                float botR = sRingBottom - padV;
                float rad = 13f * sDensity;
                if (botR > topR + 2f * rad) {
                    canvas.drawRoundRect(m, topR, w - m, botR, rad, rad, stroke);
                } else {
                    canvas.drawRoundRect(m, sRingTop + 1f * sDensity, w - m, sRingBottom - 1f * sDensity, rad, rad, stroke);
                }
            }

            // 2) FAB
            if (sFabAlpha <= 0.003f || sFabCenterY < -100f) return;
            float half = DP_SIZE * sDensity / 2f;
            float r = sPressed ? half * 0.92f : half;
            float cx = w - DP_RIGHT * sDensity - half;
            float cy = sFabCenterY;
            int ai = Math.round(255f * sFabAlpha);

            // 轻阴影（径向渐变近似）
            float sr = r + 5f * sDensity;
            shadow.setShader(new RadialGradient(cx, cy + 1.5f * sDensity, sr,
                    new int[]{0x1F000000, 0x14000000, 0x00000000},
                    new float[]{0f, 0.8f, 1f}, Shader.TileMode.CLAMP));
            shadow.setAlpha(ai);
            canvas.drawCircle(cx, cy + 1.5f * sDensity, sr, shadow);

            // 表面
            fill.setStyle(Paint.Style.FILL);
            fill.setColor(C_SURFACE);
            fill.setAlpha(Math.round(0xA6 * sFabAlpha));
            canvas.drawCircle(cx, cy, r, fill);

            // 1dp 细描边
            fill.setStyle(Paint.Style.STROKE);
            fill.setStrokeWidth(1f * sDensity);
            fill.setColor(C_HAIRLINE);
            fill.setAlpha(Math.round(0x2E * sFabAlpha));
            canvas.drawCircle(cx, cy, r - 0.5f * sDensity, fill);

            // 准星图标：圆环 + 四向刻线 + 中心点
            float L = 9f * sDensity;          // 图标外径一半（18dp）
            float rr = L * 0.58f;
            icon.setAlpha(ai);
            canvas.drawCircle(cx, cy, rr, icon);
            canvas.drawLine(cx - L, cy, cx - rr, cy, icon);
            canvas.drawLine(cx + rr, cy, cx + L, cy, icon);
            canvas.drawLine(cx, cy - L, cx, cy - rr, icon);
            canvas.drawLine(cx, cy + rr, cx, cy + L, icon);
            dot.setAlpha(ai);
            canvas.drawCircle(cx, cy, 1.3f * sDensity, dot);
        }

        @Override public boolean onTouchEvent(MotionEvent e) {
            if (sFabAlpha < 0.5f || sFabCenterY < -100f) {
                if (e.getActionMasked() == MotionEvent.ACTION_DOWN) sAnim = null; // 方案 §9.4：用户触摸打断自动滚动
                return false;
            }
            float half = DP_SIZE * sDensity / 2f;
            float cx = getWidth() - DP_RIGHT * sDensity - half;
            float cy = sFabCenterY;
            float hit = half + 6f * sDensity;
            float dx = e.getX() - cx, dy = e.getY() - cy;
            float d2 = dx * dx + dy * dy;
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    if (d2 <= hit * hit) { sPressed = true; invalidate(); return true; }
                    sAnim = null;           // 方案 §9.4：点到按钮外打断自动滚动，不拦截事件
                    return false;
                case MotionEvent.ACTION_MOVE:
                    if (sPressed && d2 > hit * hit * 1.5f) { sPressed = false; invalidate(); }
                    return sPressed;
                case MotionEvent.ACTION_CANCEL:
                    sPressed = false; invalidate(); return true;
                case MotionEvent.ACTION_UP: {
                    boolean was = sPressed;
                    sPressed = false; invalidate();
                    if (was) triggerLocate();
                    return was;
                }
            }
            return false;
        }
    }
}
