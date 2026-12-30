package aurabuyfix;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.WeakHashMap;

/** Native ScrollView edge stretch & rebound and big-title parallax for MotionFx tiers. */
public final class ScrollFeel {
    private static final WeakHashMap<View, Boolean> sAttached = new WeakHashMap<>();

    private ScrollFeel() {}

    public static void attachActivity(Activity act) {
        if (act == null || act.isFinishing()) return;
        try {
            View decor = act.getWindow().getDecorView();
            walk(decor, 0);
        } catch (Throwable ignored) {}
    }

    private static void walk(View v, int depth) {
        if (v == null || depth > 12) return;
        if (v instanceof ScrollView) attachScroll((ScrollView) v);
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            int n = g.getChildCount();
            if (n > 40) n = 40;
            for (int i = 0; i < n; i++) walk(g.getChildAt(i), depth + 1);
        }
    }

    private static void attachScroll(final ScrollView sv) {
        synchronized (sAttached) {
            if (sAttached.containsKey(sv)) return;
            sAttached.put(sv, Boolean.TRUE);
        }
        try {
            sv.setOnTouchListener(new View.OnTouchListener() {
                private float downY;
                private boolean edge;
                private float sign;
                @Override public boolean onTouch(View v, MotionEvent ev) {
                    try {
                        if (MotionFx.isOff()) {
                            sv.setOverScrollMode(View.OVER_SCROLL_ALWAYS);
                            if (sv.getTranslationY() != 0f) sv.setTranslationY(0f);
                            return false;
                        }
                        int a = ev.getActionMasked();
                        if (a == MotionEvent.ACTION_DOWN) {
                            downY = ev.getY(); edge = false;
                            sv.setOverScrollMode(View.OVER_SCROLL_NEVER);
                        } else if (a == MotionEvent.ACTION_MOVE) {
                            float dy = ev.getY() - downY;
                            float maxD = UiScale.dp(sv.getContext(), 14f);
                            if (!edge) {
                                if (dy > UiScale.dp(sv.getContext(), 10f) && sv.getScrollY() <= 0) { edge = true; sign = 1f; }
                                else if (dy < -UiScale.dp(sv.getContext(), 10f) && !sv.canScrollVertically(1)) { edge = true; sign = -1f; }
                            }
                            if (edge) {
                                float mag = Math.abs(dy) * 0.14f;
                                if (mag > maxD) mag = maxD;
                                sv.setTranslationY(sign * mag);
                            }
                        } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                            if (edge || sv.getTranslationY() != 0f) {
                                long dur = MotionFx.isFull() ? 260L : 120L;
                                sv.animate().translationY(0f).setDuration(dur)
                                        .setInterpolator(MotionFx.isFull() ? MotionFx.SPRING_SOFT : MotionFx.EASE_STANDARD).start();
                            }
                            edge = false;
                            sv.setOverScrollMode(View.OVER_SCROLL_NEVER);
                        }
                    } catch (Throwable ignored) {}
                    return false;
                }
            });

            sv.setOnScrollChangeListener(new View.OnScrollChangeListener() {
                private float lastY = 0f;
                @Override public void onScrollChange(View v, int scrollX, int scrollY, int oldScrollX, int oldScrollY) {
                    try {
                        if (!MotionFx.isFull()) return;
                        TextView title = findTitle(sv, 0);
                        if (title != null) {
                            float maxShift = UiScale.dp(sv.getContext(), 8f);
                            float shift = Math.min(maxShift, scrollY * 0.18f);
                            title.setTranslationY(-shift);
                            float alpha = 1f - Math.min(0.45f, scrollY / (float) Math.max(1, UiScale.dp(sv.getContext(), 220f)));
                            title.setAlpha(alpha);
                        }
                        lastY = scrollY;
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static TextView findTitle(View v, int depth) {
        if (depth > 8) return null;
        if (v instanceof TextView) {
            TextView t = (TextView) v;
            if (t.getTextSize() >= UiScale.textPx(v.getContext(), 22f)) return t;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                TextView r = findTitle(g.getChildAt(i), depth + 1);
                if (r != null) return r;
            }
        }
        return null;
    }
}
