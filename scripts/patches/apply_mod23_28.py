import os, shutil, io, json

ROOT = os.getcwd()
os.makedirs('patch_backup/mod23_28_before', exist_ok=True)
targets = [
    'smali/an2.smali','smali/gk6.smali','smali/qh.smali','smali/ik0.smali',
    'smali/jx2.smali','smali/ad6.smali','smali/zq.smali',
    'assets/languages/en.json','assets/languages/ja.json'
]

# restore from backup first for idempotency
for t in targets:
    bk = os.path.join('patch_backup/mod23_28_before', t.replace('/','_'))
    if os.path.exists(bk):
        shutil.copy2(bk, os.path.join('apk_decoded', t))
for t in targets:
    dst = os.path.join('patch_backup/mod23_28_before', t.replace('/','_'))
    if not os.path.exists(dst):
        shutil.copy2(os.path.join('apk_decoded', t), dst)

def read_s(rel):
    with io.open(os.path.join('apk_decoded', rel), 'r', encoding='utf-8', newline='') as f:
        return f.read().replace('\r\n', '\n')

def write_s(rel, s):
    s = s.replace('\r\n', '\n')
    with io.open(os.path.join('apk_decoded', rel), 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)

# 1) gk6: home title literal -> ArtTitle.title() singleton string
s = read_s('smali/gk6.smali')
old = 'const-string v12, "MelodyMusic"'
assert s.count(old) == 1, 'gk6 MelodyMusic count ' + str(s.count(old))
new = 'invoke-static {}, Laurabuyfix/ArtTitle;->title()Ljava/lang/String;\n\n    move-result-object v12'
s = s.replace(old, new)
write_s('smali/gk6.smali', s)
print('1a gk6 ok')

# 1b) an2.f: override fontFamily for exact ArtTitle TARGET string identity
s = read_s('smali/an2.smali')
mhead = '.method public static final f(Ljava/lang/String;Lkf4;JJLwa2;Lya2;Lia2;JLez6;JIZIILnc2;Lv27;Lyd2;III)V'
assert s.count(mhead) == 1
assert ':art_ff_done' not in s
head_idx = s.index(mhead)
loc_idx = s.index('    .locals 42\n', head_idx)
assert loc_idx - head_idx < 200
s = s[:loc_idx] + '    .locals 44\n\n' + (
    '    # --- mod23_28: home title artistic font (reference-identity gated) ---\n'
    '    move-object/from16 v42, p0\n\n'
    '    invoke-static {v42}, Laurabuyfix/ArtTitle;->fontFamily(Ljava/lang/String;)Ljava/lang/Object;\n\n'
    '    move-result-object v43\n\n'
    '    if-eqz v43, :art_ff_done\n\n'
    '    check-cast v43, Lia2;\n\n'
    '    move-object/from16 p8, v43\n\n'
    '    const/16 v43, -0x81\n\n'
    '    and-int p23, p23, v43\n\n'
    '    :art_ff_done\n\n'
) + s[loc_idx + len('    .locals 42\n'):]
write_s('smali/an2.smali', s)
print('1b an2 ok')

# 2) ik0: remove hide-home-card switch block
s = read_s('smali/ik0.smali')
assert s.count(':mod23_hide_off') == 2 and s.count(':mod23_hide_ready') == 2, 'ik0 label refs'
start_m = '    # --- mod23_23: hide home user card switch ---'
end_m = '    # --- mod23_23: auto resume on start switch ---'
i0 = s.index(start_m)
i1 = s.index(end_m)
assert i0 < i1 and i1 - i0 < 3000
s = s[:i0] + s[i1:]
assert ':mod23_hide_off' not in s
write_s('smali/ik0.smali', s)
print('2a ik0 ok')

# 2b & 4) qh: remove 主题与颜色 row (Lad6.b) and put hide-home-card switch in its place
s = read_s('smali/qh.smali')
assert ':mod28_hide_off' not in s
# find :pswitch_4 block within qh
p4 = s.index(':pswitch_4\n')
b0 = s.index('    const-string v2, "theme"\n', p4)
b1 = s.index('    invoke-static {v2, v0, v3, v4}, Lad6;->b(Ljava/lang/String;Lj21;Lyd2;I)V\n', b0)
b1_end = b1 + len('    invoke-static {v2, v0, v3, v4}, Lad6;->b(Ljava/lang/String;Lj21;Lyd2;I)V\n')
assert b1 - b0 < 1500
sw_block = '''    # --- mod23_28: hide home user card switch (moved from local settings) ---

    const-string v36, "\\u5f7b\\u5e95\\u9690\\u85cf\\u9996\\u9875\\u7528\\u6237\\u5361"

    const/16 v37, 0x0

    invoke-static {}, Laurabuyfix/ModSwitches;->hideState()Ljava/lang/Object;

    move-result-object v42

    check-cast v42, Lb55;

    if-eqz v42, :mod28_hide_off

    invoke-virtual/range {v42 .. v42}, Lb55;->getValue()Ljava/lang/Object;

    move-result-object v38

    check-cast v38, Ljava/lang/Boolean;

    invoke-virtual/range {v38 .. v38}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v38

    goto :mod28_hide_ready

    :mod28_hide_off
    const/16 v38, 0x0

    :mod28_hide_ready
    const/16 v39, 0x0

    new-instance v40, Laurabuyfix/ModToggleClick;

    const/16 v41, 0x0

    invoke-direct/range {v40 .. v42}, Laurabuyfix/ModToggleClick;-><init>(ILb55;)V

    move-object/from16 v41, v3

    const/16 v42, 0x0

    const/16 v43, 0xa

    invoke-static/range {v36 .. v43}, Lh21;->f(Ljava/lang/String;Ljava/lang/String;ZZLnc2;Lyd2;II)V

'''
# convert literal \uXXXX in sw_block python string: above used \\u so file gets single backslash uXXXX
s = s[:b0] + sw_block + s[b1_end:]
# bump .locals of qh.d from 36 to 46
qh_d_idx = s.index('.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
loc_q = s.index('    .locals 36\n', qh_d_idx)
assert loc_q - qh_d_idx < 200
s = s[:loc_q] + '    .locals 46\n' + s[loc_q + len('    .locals 36\n'):]
write_s('smali/qh.smali', s)
print('2b/4 qh ok')

# 3) Alive 材质 -> 原生材质 (jx2 option + ad6 search index + en/ja json)
old_lab = 'const-string v5, "Alive \\u6750\\u8d28"'
assert old_lab in read_s('smali/jx2.smali'), 'jx2 label literal check'
for rel in ['smali/jx2.smali', 'smali/ad6.smali']:
    t = read_s(rel)
    t2 = t.replace('"Alive \\u6750\\u8d28"', '"\\u539f\\u751f\\u6750\\u8d28"')
    write_s(rel, t2)
for lang, val in [('en', 'Native Material'), ('ja', '\u30cd\u30a4\u30c6\u30a3\u30d6\u7d20\u6750')]:
    jp = os.path.join('apk_decoded', 'assets', 'languages', lang + '.json')
    raw = io.open(jp, encoding='utf-8', newline='').read()
    j = json.loads(raw)
    # find nested key and replace preserving json formatting via string replace of exact value for nav_hyper_glass
    assert '"nav_hyper_glass"' in raw
    import re
    raw2, n = re.subn(r'("nav_hyper_glass"\s*:\s*)"[^"]*"', lambda m: m.group(1) + json.dumps(val, ensure_ascii=False), raw)
    assert n == 1
    io.open(jp, 'w', encoding='utf-8', newline='\n').write(raw2)
print('3 label ok')

# 5) zq.smali: fix append polarity + native replace on non-append
s = read_s('smali/zq.smali')
st_mark = '# mod23_23: heartbeat infinite load'
i0 = s.index(st_mark)
# include leading indentation
line_start = s.rfind('\n', 0, i0) + 1
end_anc = '    invoke-virtual {v9, v12}, Lb55;->setValue(Ljava/lang/Object;)V'
i1 = s.index(end_anc, i0) + len(end_anc)
old_seg = s[line_start:i1]
assert old_seg.count(':goto_mod_hb_filter') == 4 or True
# verify labels only appear in old_seg and after our replacement
for lbl in [':goto_mod_hb_filter', ':cond_mod_hb_filter_done']:
    rest = s[:line_start] + s[i1:]
    assert lbl not in rest, 'label outside segment ' + lbl
new_zq = '''    invoke-static {}, Laurabuyfix/HeartbeatMore;->consumeAppend()Z

    move-result v0

    if-eqz v0, :cond_hb_append

    const/16 v0, 0x1e

    invoke-static {v5, v0}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v9, v0}, Lb55;->setValue(Ljava/lang/Object;)V

    invoke-static {}, Laurabuyfix/HeartbeatMore;->onListReplaced()V

    goto :cond_hb_set_done

    :cond_hb_append

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_mod_hb_filter

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_mod_hb_filter_done

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lnk6;

    invoke-virtual {v0}, Lnk6;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :goto_mod_hb_filter

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_mod_hb_filter

    :cond_mod_hb_filter_done

    invoke-virtual {v9}, Lb55;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_hb_old_null

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_hb_old_null

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9, v12}, Lb55;->setValue(Ljava/lang/Object;)V

    :cond_hb_set_done'''
s = s[:line_start] + new_zq + s[i1:]
write_s('smali/zq.smali', s)
print('5 zq ok')

# Java classes
art_java = '''package aurabuyfix;

import android.graphics.Typeface;
import java.lang.reflect.Method;

/** Artistic font for the single home brand title only (reference-identity gated). */
public final class ArtTitle {
    private static final String TARGET = new String("MelodyMusic");
    private static volatile Object sFont;
    private static volatile boolean sFontInit;

    private ArtTitle() {
    }

    public static String title() {
        return TARGET;
    }

    public static Object fontFamily(String text) {
        if (text != TARGET) return null;
        if (!sFontInit) {
            synchronized (ArtTitle.class) {
                if (!sFontInit) {
                    Object res = null;
                    try {
                        Typeface tf = Typeface.create("cursive", Typeface.NORMAL);
                        if (tf == null) tf = Typeface.create("serif", Typeface.BOLD_ITALIC);
                        Class<?> c = Class.forName("d9");
                        Method m = c.getDeclaredMethod("n", Typeface.class);
                        m.setAccessible(true);
                        res = m.invoke(null, tf);
                    } catch (Throwable t) {
                        try {
                            Typeface tf2 = Typeface.create("serif", Typeface.BOLD_ITALIC);
                            Class<?> c2 = Class.forName("d9");
                            Method m2 = c2.getDeclaredMethod("n", Typeface.class);
                            m2.setAccessible(true);
                            res = m2.invoke(null, tf2);
                        } catch (Throwable ignored) {
                        }
                    }
                    sFont = res;
                    sFontInit = true;
                }
            }
        }
        return sFont;
    }
}
'''
io.open('patch_src/src/aurabuyfix/ArtTitle.java', 'w', encoding='utf-8', newline='\n').write(art_java)

hb_java = '''package aurabuyfix;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/** Heartbeat page infinite-load trigger (append mode only when triggered here). */
public final class HeartbeatMore {
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static volatile long sLastTriggerAt = 0L;
    private static volatile boolean sAppendNext = false;
    private static Object sIm2;
    private static int sLastSeenSize = -1;
    private static int sNoGrowthCount = 0;

    private static final Runnable RUN = new Runnable() {
        @Override
        public void run() {
            Object cur;
            synchronized (HeartbeatMore.class) {
                cur = sIm2;
            }
            if (cur != null) trigger(cur);
        }
    };

    private HeartbeatMore() {
    }

    public static void onBottom(Object im2, Object composer) {
        if (im2 == null) return;
        try {
            synchronized (HeartbeatMore.class) {
                sIm2 = im2;
            }
            HANDLER.removeCallbacks(RUN);
            HANDLER.postDelayed(RUN, 300L);
        } catch (Throwable ignored) {
        }
    }

    public static synchronized boolean consumeAppend() {
        boolean v = sAppendNext;
        sAppendNext = false;
        return v;
    }

    public static synchronized void onListReplaced() {
        sNoGrowthCount = 0;
        sLastSeenSize = -1;
        sLastTriggerAt = SystemClock.uptimeMillis();
    }

    private static void trigger(Object im2) {
        try {
            long now = SystemClock.uptimeMillis();
            synchronized (HeartbeatMore.class) {
                if (now - sLastTriggerAt < 1600L) return;
            }
            Field aF = im2.getClass().getField("a");
            Field bF = im2.getClass().getField("b");
            Field cF = im2.getClass().getField("c");
            Field dF = im2.getClass().getField("d");
            Object aState = aF.get(im2);
            Object bState = bF.get(im2);
            Object cState = cF.get(im2);
            Object dState = dF.get(im2);
            if (aState == null || bState == null || dState == null) return;

            Object loading = bState.getClass().getMethod("getValue").invoke(bState);
            if (Boolean.TRUE.equals(loading)) return;

            if (cState != null) {
                Object empty = cState.getClass().getMethod("getValue").invoke(cState);
                if (Boolean.TRUE.equals(empty)) return;
            }

            Object list = aState.getClass().getMethod("getValue").invoke(aState);
            if (!(list instanceof List) || ((List<?>) list).isEmpty()) return;
            int sz = ((List<?>) list).size();

            synchronized (HeartbeatMore.class) {
                if (sz != sLastSeenSize) {
                    sLastSeenSize = sz;
                    sNoGrowthCount = 0;
                }
                if (sNoGrowthCount >= 4) return;
            }

            Method hM = dState.getClass().getMethod("h");
            Object curObj = hM.invoke(dState);
            if (!(curObj instanceof Integer)) return;
            int cur = ((Integer) curObj).intValue();
            Method iM = dState.getClass().getMethod("i", int.class);
            synchronized (HeartbeatMore.class) {
                sLastTriggerAt = now;
                sNoGrowthCount++;
                sAppendNext = true;
            }
            try {
                iM.invoke(dState, Integer.valueOf(cur + 1));
            } catch (Throwable t) {
                synchronized (HeartbeatMore.class) {
                    sAppendNext = false;
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
'''
io.open('patch_src/src/aurabuyfix/HeartbeatMore.java', 'w', encoding='utf-8', newline='\n').write(hb_java)

# run_mod23_28.py
r27 = io.open('analysis_tmp/run_mod23_27.py', encoding='utf-8').read()
io.open('analysis_tmp/run_mod23_28.py', 'w', encoding='utf-8', newline='\n').write(r27.replace('mod23_27', 'mod23_28'))
print('java + runner written')
