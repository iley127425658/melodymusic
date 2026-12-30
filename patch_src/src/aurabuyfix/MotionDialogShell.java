package aurabuyfix;

import android.app.Dialog;
import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/** Native dialog shell: MotionFx enter/exit animations and swipe-down follow-close. */
public final class MotionDialogShell {
    private static Method mShow4Raw;
    private static Method mShow5Raw;
    private static final WeakHashMap<View, Boolean> sWrapped = new WeakHashMap<>();

    private MotionDialogShell() {}

    private static void initRaw() {
        if (mShow4Raw != null || mShow5Raw != null) return;
        try {
            Class<?> nu = Class.forName("aurabuyfix.NativeUi");
            mShow4Raw = nu.getDeclaredMethod("showLightDialog4Raw", Context.class, String.class, LinearLayout.class, boolean.class);
            mShow4Raw.setAccessible(true);
            mShow5Raw = nu.getDeclaredMethod("showLightDialog5Raw", Context.class, String.class, LinearLayout.class, boolean.class, Runnable.class);
            mShow5Raw.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static Dialog show4(Context ctx, String title, LinearLayout root, boolean scroll) {
        initRaw();
        try {
            if (mShow4Raw != null) {
                Object d = mShow4Raw.invoke(null, ctx, title, root, scroll);
                if (d instanceof Dialog) {
                    wrap((Dialog) d, root, scroll);
                    return (Dialog) d;
                }
            }
        } catch (Throwable t) {
            Throwable c = t.getCause();
            if (c instanceof RuntimeException) throw (RuntimeException) c;
            throw new RuntimeException(t);
        }
        return null;
    }

    public static Dialog show5(final Context ctx, String title, LinearLayout root, boolean scroll, final Runnable onDismiss) {
        initRaw();
        try {
            if (mShow5Raw != null) {
                Runnable wrapped = new Runnable() {
                    @Override public void run() {
                        try { if (onDismiss != null) onDismiss.run(); } catch (Throwable ignored) {}
                    }
                };
                Object d = mShow5Raw.invoke(null, ctx, title, root, scroll, wrapped);
                if (d instanceof Dialog) {
                    wrap((Dialog) d, root, scroll);
                    return (Dialog) d;
                }
            }
        } catch (Throwable t) {
            Throwable c = t.getCause();
            if (c instanceof RuntimeException) throw (RuntimeException) c;
            throw new RuntimeException(t);
        }
        return null;
    }

    public static void wrap(Dialog d, View root, boolean scroll) {
        if (d == null || root == null) return;
        synchronized (sWrapped) {
            if (sWrapped.containsKey(root)) return;
            sWrapped.put(root, Boolean.TRUE);
        }
        final View animTarget;
        DragContainer dc = null;
        try {
            if (root.getParent() instanceof ViewGroup) {
                ViewGroup parent = (ViewGroup) root.getParent();
                int idx = parent.indexOfChild(root);
                ViewGroup.LayoutParams oldLp = root.getLayoutParams();
                parent.removeView(root);
                dc = new DragContainer(root.getContext(), d);
                dc.setScrollable(scroll);
                parent.addView(dc, idx, oldLp);
                FrameLayout.LayoutParams ilp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                dc.addView(root, ilp);
                animTarget = dc;
            } else {
                animTarget = root;
            }
        } catch (Throwable t) {
            dc = null;
            // Use root directly
            animRootFallback(d, root);
            return;
        }

        applyEnter(animTarget);
        try {
            DragContainer dcf = dc;
            if (dcf != null) dcf.setAnimTarget(animTarget);
        } catch (Throwable ignored) {}
        NativeBackFx.attachDialogBack(d, animTarget);
    }

    private static void animRootFallback(Dialog d, View root) {
        applyEnter(root);
        NativeBackFx.attachDialogBack(d, root);
        root.setOnTouchListener(new SwipeFallback(d, root));
    }

    private static void applyEnter(View target) {
        try {
            target.animate().cancel();
            int lv = MotionFx.effectiveLevel();
            if (lv == 2) {
                target.setAlpha(1f); target.setScaleX(1f); target.setScaleY(1f); target.setTranslationY(0f);
                return;
            }
            if (lv == 1) {
                target.setScaleX(1f); target.setScaleY(1f);
                target.setAlpha(0f);
                target.animate().alpha(1f).setDuration(120).setInterpolator(MotionFx.EASE_STANDARD).start();
            } else {
                target.setAlpha(0f); target.setScaleX(0.94f); target.setScaleY(0.94f);
                target.animate().alpha(1f).scaleX(1f).scaleY(1f).setDuration(300)
                        .setInterpolator(MotionFx.EASE_EMPHASIZED).start();
            }
        } catch (Throwable ignored) {}
    }

    public static void closeDialogAnimated(final Dialog d, View target) {
        try {
            if (d == null) return;
            View v = target != null ? target : d.getWindow().getDecorView();
            int lv = MotionFx.effectiveLevel();
            if (lv == 2 || !d.isShowing()) {
                try { d.dismiss(); } catch (Throwable ignored) {}
                return;
            }
            long dur = lv == 1 ? 120L : 250L;
            v.animate().cancel();
            v.animate().alpha(0f).setDuration(dur).setInterpolator(MotionFx.EASE_STANDARD)
                    .withEndAction(new Runnable() {
                        @Override public void run() {
                            try { d.dismiss(); } catch (Throwable ignored) {}
                        }
                    }).start();
        } catch (Throwable ignored) {
            try { d.dismiss(); } catch (Throwable t2) {}
        }
    }

    private static boolean atScrollTop(View v) {
        if (v instanceof ScrollView) return ((ScrollView) v).getScrollY() <= 0;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View ch = g.getChildAt(i);
                if (ch instanceof ScrollView && !atScrollTop(ch)) return false;
            }
        }
        return true;
    }

    private static final class DragContainer extends FrameLayout {
        private final Dialog dialog;
        private View animTarget;
        private boolean scrollable;
        private boolean tracking;
        private boolean intercepted;
        private float downX, downY;
        private VelocityTracker vt;
        private final int slop;

        DragContainer(Context ctx, Dialog dlg) {
            super(ctx);
            this.dialog = dlg;
            slop = ViewConfiguration.get(ctx).getScaledTouchSlop();
            setBackgroundColor(0x00000000);
        }

        void setScrollable(boolean s) { scrollable = s; }
        void setAnimTarget(View t) { animTarget = t; }

        private View target() { return animTarget != null ? animTarget : this; }

        @Override public boolean onInterceptTouchEvent(MotionEvent ev) {
            int a = ev.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                downX = ev.getX(); downY = ev.getY();
                tracking = true;
                intercepted = false;
                recycleVt();
                vt = VelocityTracker.obtain();
                vt.addMovement(ev);
                return false;
            }
            if (!tracking) return false;
            if (vt != null) vt.addMovement(ev);
            if (a == MotionEvent.ACTION_MOVE) {
                float dy = ev.getY() - downY;
                float dx = ev.getX() - downX;
                float topZone = UiScale.dp(getContext(), 60f);
                boolean zoneOk = downY <= topZone || atScrollTop(target());
                if (scrollable && downY > topZone && !atScrollTop(target())) zoneOk = false;
                if (!intercepted && dy > slop && Math.abs(dy) > Math.abs(dx) * 1.2f && zoneOk) {
                    intercepted = true;
                    return true;
                }
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                tracking = false;
            }
            return false;
        }

        @Override public boolean onTouchEvent(MotionEvent ev) {
            if (!intercepted) return super.onTouchEvent(ev);
            if (vt != null) vt.addMovement(ev);
            int a = ev.getActionMasked();
            if (a == MotionEvent.ACTION_MOVE) {
                float dy = ev.getY() - downY;
                float off = dy >= 0 ? dy : dy * 0.2f;
                if (MotionFx.isLite()) off = off > 0 ? off * 0.35f : off * 0.1f;
                if (!MotionFx.isOff()) target().setTranslationY(off);
                return true;
            }
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                float dy = ev.getY() - downY;
                float velY = 0f;
                if (vt != null) {
                    vt.computeCurrentVelocity(1000);
                    velY = vt.getYVelocity() / 1000f;
                }
                float h = target().getHeight();
                if (h <= 0) h = getHeight();
                boolean close = a == MotionEvent.ACTION_UP && (dy >= h * 0.25f || velY >= 1.2f) && dy > slop;
                tracking = false;
                intercepted = false;
                recycleVt();
                if (close) {
                    MotionDialogShell.closeDialogAnimated(dialog, target());
                } else {
                    View t = target();
                    if (MotionFx.isFull()) {
                        t.animate().translationY(0f).setDuration(260).setInterpolator(MotionFx.SPRING_SOFT).start();
                    } else {
                        t.setTranslationY(0f);
                    }
                }
                return true;
            }
            return true;
        }

        private void recycleVt() {
            if (vt != null) { vt.recycle(); vt = null; }
        }
    }

    private static final class SwipeFallback implements View.OnTouchListener {
        private final Dialog d;
        private final View root;
        private float downY;
        private boolean active;
        SwipeFallback(Dialog d, View r) { this.d = d; this.root = r; }
        @Override public boolean onTouch(View v, MotionEvent ev) {
            if (ev.getActionMasked() == MotionEvent.ACTION_DOWN) {
                downY = ev.getY(); active = ev.getY() < UiScale.dp(root.getContext(), 60f); return false;
            }
            if (!active) return false;
            if (ev.getActionMasked() == MotionEvent.ACTION_MOVE) {
                float dy = ev.getY() - downY;
                if (dy > 10 && MotionFx.isFull()) root.setTranslationY(dy);
                return true;
            }
            if (ev.getActionMasked() == MotionEvent.ACTION_UP) {
                float dy = ev.getY() - downY;
                active = false;
                if (dy > root.getHeight() * 0.25f) { closeDialogAnimated(d, root); return true; }
                root.animate().translationY(0f).setDuration(MotionFx.dur(200)).start();
            }
            return false;
        }
    }
}
