# -*- coding: utf-8 -*-
import io, os

BASE = r"D:\melody_final_work\b4_work\src\aurabuyfix"

def edit(fn, pairs):
    p = os.path.join(BASE, fn)
    t = io.open(p, encoding="utf-8").read()
    for idx, (old, new) in enumerate(pairs):
        cnt = t.count(old)
        if cnt != 1:
            raise RuntimeError(f"{fn} pair #{idx}: expected 1, got {cnt}:\n{old[:180]}")
        t = t.replace(old, new, 1)
    io.open(p, "w", encoding="utf-8", newline="\n").write(t)
    print(f"[OK] {fn}: {len(pairs)} pairs")

# 1. Add flipSwapText to NumberFlip before final closing brace
nf_path = os.path.join(BASE, "NumberFlip.java")
tn = io.open(nf_path, encoding="utf-8").read().rstrip()
assert tn.endswith("}")
tn = tn[:-1] + r'''
    public static void flipSwapText(final TextView tv, final String finalText, long delayMs, long durationMs) {
        if (tv == null) return;
        try {
            tv.setCameraDistance(Math.max(800f, tv.getHeight() * 10f));
            ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
            va.setStartDelay(Math.max(0L, delayMs));
            va.setDuration(Math.max(240L, durationMs));
            va.setInterpolator(INTERP);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                private boolean swapped = false;
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    float t = ((Float) animation.getAnimatedValue()).floatValue();
                    float rot, sy;
                    if (t < 0.5f) {
                        float p = t / 0.5f;
                        rot = p * 90f;
                        sy = 1f - 0.14f * p;
                    } else {
                        if (!swapped) { swapped = true; try { tv.setText(finalText); } catch (Throwable ignored) {} }
                        float p = (t - 0.5f) / 0.5f;
                        rot = -90f + p * 90f;
                        sy = 0.86f + 0.14f * p;
                    }
                    tv.setRotationX(rot);
                    tv.setScaleY(sy);
                }
            });
            va.addListener(new AnimatorListenerAdapter() {
                @Override public void onAnimationCancel(Animator animation) {
                    tv.setRotationX(0f); tv.setScaleY(1f); tv.setText(finalText);
                }
                @Override public void onAnimationEnd(Animator animation) {
                    tv.setRotationX(0f); tv.setScaleY(1f); tv.setText(finalText);
                }
            });
            va.start();
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }
}
'''
io.open(nf_path, "w", encoding="utf-8", newline="\n").write(tn)
print("[OK] NumberFlip.flipSwapText added")

# 2. ChartRoll animateSubSongs replace via slice from method start to next method end
crp = os.path.join(BASE, "ChartRoll.java")
tcr = io.open(crp, encoding="utf-8").read()
mstart = tcr.index("    private static void animateSubSongs(final TextView tv, long delay, long dur")
mend = tcr.index("\n    }", mstart) + len("\n    }")
new_sub = '''    private static void animateSubSongs(final TextView tv, long delay, long dur, android.view.animation.Interpolator interp) {
        if (tv == null) return;
        final String full;
        try {
            CharSequence cs = tv.getText();
            full = cs != null ? cs.toString() : "";
        } catch (Throwable t) {
            return;
        }
        synchronized (sTextAnims) {
            ValueAnimator old = sTextAnims.remove(tv);
            if (old != null) { try { old.cancel(); } catch (Throwable ignored) {} }
        }
        // 新形式：rotationX 0->90 换字后 ->0 配 scaleY，保留 220/1050 调用延迟与时长节奏由外部传入
        NumberFlip.flipSwapText(tv, full, delay, Math.max(420L, Math.min(dur, 480L)));
    }'''
tcr = tcr[:mstart] + new_sub + tcr[mend:]
io.open(crp, "w", encoding="utf-8", newline="\n").write(tcr)
print("[OK] ChartRoll.animateSubSongs rewritten")

# 3. UpstreamHub edits (same as before)
uh_pairs = [
(
'''            if (!initialized.compareAndSet(false, true)) return;
            HubEnv.init(ctx);''',
'''            try { ListenStatTracker.start(ctx); } catch (Throwable t) { try { StartupGuard.logHookError(t); } catch (Throwable ignored) {} }
            if (!initialized.compareAndSet(false, true)) return;
            HubEnv.init(ctx);'''
),
(
'''        addStrStateClick(obj, posterKeyState(), new Runnable() { public void run() { HubDialogs.showInfoDialog("海报模板", "在听歌统计页导出海报后，点击预览弹窗中的「切换模板」即可实时在三种模板间循环切换：经典海湾蓝 / 上游周期配色（5 套）/ 暗夜极光玻璃。"); } });''',
'''        addStrStateClick(obj, posterKeyState(), new Runnable() { public void run() { HubDialogs.showInfoDialog("海报模板", "在听歌统计页导出海报后，点击预览弹窗中的「切换模板」即可在 5 套模板间循环切换：经典海湾蓝 / 上游周期配色 / 暗夜极光玻璃 / 浅色极简 / 深色玻璃；预览弹窗还支持勾选模块自动顺排与 QQ/微信渠道分享。"); } });'''
),
(
'''    private static void addStrStateClick(Object obj, String stateKey, final Runnable action) throws Throwable {
        Object st = getStrState(stateKey, HubEnv.prefs().getInt("poster_template_mode", 1) == 0 ? "经典海湾蓝" : (HubEnv.prefs().getInt("poster_template_mode", 1) == 2 ? "暗夜极光玻璃" : "上游周期配色"));
        final String[] vals = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃"};
        final Object finalSt = st;
        Object cb = CRef.f0(new CRef.Cb0() {
            public Object run() {
                int cur = HubEnv.prefs().getInt("poster_template_mode", 1);
                int next = (cur + 1) % 3;
                HubEnv.prefs().edit().putInt("poster_template_mode", next).apply();
                try { CRef.stSet(finalSt, vals[next]); } catch (Throwable ignored) {}
                if (action != null) {}
                return CRef.unit();
            }
        });
        String curVal = vals[HubEnv.prefs().getInt("poster_template_mode", 1) % 3];
        CRef.stSet(st, curVal);
        Object val = CRef.stGet(st);
        mH21B.invoke(null, "听歌海报模板（#6）", "包含上游 5 套周期配色模板与暗夜极光模板；预览页亦可一键切换", String.valueOf(val), cb, null, obj, Integer.valueOf(0), Integer.valueOf(0x10));
    }''',
'''    private static void addStrStateClick(Object obj, String stateKey, final Runnable action) throws Throwable {
        final String[] vals = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃", "浅色极简", "深色玻璃"};
        int initMode = HubEnv.prefs().getInt("poster_template_mode", 1);
        if (initMode < 0 || initMode >= 5) initMode = 1;
        Object st = getStrState(stateKey, vals[initMode]);
        final Object finalSt = st;
        Object cb = CRef.f0(new CRef.Cb0() {
            public Object run() {
                int cur = HubEnv.prefs().getInt("poster_template_mode", 1);
                if (cur < 0 || cur >= 5) cur = 1;
                int next = (cur + 1) % 5;
                HubEnv.prefs().edit().putInt("poster_template_mode", next).apply();
                try { CRef.stSet(finalSt, vals[next]); } catch (Throwable ignored) {}
                if (action != null) {}
                return CRef.unit();
            }
        });
        int cm = HubEnv.prefs().getInt("poster_template_mode", 1);
        if (cm < 0 || cm >= 5) cm = 1;
        String curVal = vals[cm];
        CRef.stSet(st, curVal);
        Object val = CRef.stGet(st);
        mH21B.invoke(null, "听歌海报模板", "5 套模板：经典海湾蓝 / 上游周期配色 / 暗夜极光玻璃 / 浅色极简 / 深色玻璃；预览页可一键循环切换并勾选模块", String.valueOf(val), cb, null, obj, Integer.valueOf(0), Integer.valueOf(0x10));
    }'''
)
]
edit("UpstreamHub.java", uh_pairs)
print("DONE part 2")
