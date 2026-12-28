# -*- coding: utf-8 -*-
import io, os, shutil, sys

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_37_before')
os.makedirs(BK, exist_ok=True)

TARGETS = [
    'smali/btm/m/auraplayer/AuraApplication.smali',
    'smali/jx2.smali',
    'smali/xh.smali',
    'smali/j66.smali',
    'smali/ad6.smali',
    'smali_classes2/aurabuyfix/MssSingBridge.smali',
    'smali_classes2/aurabuyfix/MssSingBridge$StreamState.smali',
]

# Backup once from current (mod23_36) tree, then restore from that snapshot for idempotency.
for rel in TARGETS:
    dst = os.path.join(BK, rel.replace('/', '__') + '.orig')
    src = os.path.join(DEC, rel.replace('/', os.sep))
    if not os.path.exists(dst):
        shutil.copy2(src, dst)
        print('backed up', rel)
    else:
        shutil.copy2(dst, src)

def load(rel):
    return io.open(os.path.join(DEC, rel.replace('/', os.sep)), encoding='utf-8').read()

def save(rel, txt):
    io.open(os.path.join(DEC, rel.replace('/', os.sep)), 'w', encoding='utf-8', newline='\n').write(txt)
    print('saved', rel)

def method_span(txt, sig):
    ms = txt.index(sig)
    me = txt.index('.end method', ms) + len('.end method')
    return ms, me

def get_label_block(method_txt, label):
    # label at start of line (ignoring leading whitespace)
    lines = method_txt.splitlines(keepends=True)
    pos = 0
    start = None
    for i, l in enumerate(lines):
        if l.strip() == label:
            start = pos
            break
        pos += len(l)
    assert start is not None, 'label not found: ' + label
    # end at next :pswitch_ label or end of method
    end = len(method_txt)
    pos2 = start + len(lines[lines.index(l)]) if False else start
    # find next line starting with :pswitch_ after start
    rest = method_txt[start + len(label):]
    import re
    m = re.search(r'^[ \t]*:pswitch_[0-9a-z]+\s*$', rest, re.M)
    if m:
        end = start + len(label) + m.start()
    return start, end

# ---------- A. AuraApplication: force defaults on prefs/JSON load ----------
rel_aa = TARGETS[0]
t = load(rel_aa)

def force_after_move(t, key, op_call_substr, result_line_exact, insert_instr):
    key_idx = t.index('const-string', t.index('"' + key + '"') - 40 if t.index('"' + key + '"') > 40 else 0)
    # safer: find exact const-string line containing "<key>"
    import re
    m = re.search(r'^[ \t]*const-string [^\n]*"' + re.escape(key) + r'"[^\n]*$', t, re.M)
    assert m, 'key not found: ' + key
    seg_start = m.end()
    call_idx = t.index(op_call_substr, seg_start)
    assert call_idx - seg_start < 600, 'call too far from key: ' + key
    rpos = t.index(result_line_exact, call_idx)
    assert rpos - call_idx < 200, 'move-result not close: ' + key
    line_end = t.index('\n', rpos) + 1
    ind = re.match(r'^[ \t]*', t[rpos:line_end]).group(0)
    return t[:line_end] + ind + insert_instr + '\n' + t[line_end:]

t = force_after_move(t, 'navigationOffsetDp', 'SharedPreferences;->getInt(', 'move-result v0', 'const/4 v0, 0x0')
t = force_after_move(t, 'backMaximum', 'SharedPreferences;->getFloat(', 'move-result v0', 'const v0, 0x3f666666')
t = force_after_move(t, 'seamlessSpeed', 'SharedPreferences;->getFloat(', 'move-result v0', 'const v0, 0x3f800000')
t = force_after_move(t, 'seamlessDim', 'SharedPreferences;->getFloat(', 'move-result v0', 'const v0, 0x3ea3d70a')
t = force_after_move(t, 'fullScreenBlurPercent', 'JSONObject;->optInt(', 'move-result v108', 'const/16 v108, 0x0')
t = force_after_move(t, 'fullScreenOpacityPercent', 'JSONObject;->optInt(', 'move-result v109', 'const/16 v109, 0x0')
t = force_after_move(t, 'fullScreenDarkenPercent', 'JSONObject;->optInt(', 'move-result v110', 'const/16 v110, 0x1e')
save(rel_aa, t)

# ---------- B. jx2.e: hide nav_vertical_offset and back_maximum ----------
rel_jx = 'smali/jx2.smali'
t = load(rel_jx)
ms, me = method_span(t, '.method private final e(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
mbody = t[ms:me]
for lbl, key, newlbl in [(':pswitch_4', 'back_maximum', ':mod37_jx_skip4'), (':pswitch_7', 'nav_vertical_offset', ':mod37_jx_skip7')]:
    s, e = get_label_block(mbody, lbl)
    blk = mbody[s:e]
    # find slider const-string
    cstr = [l for l in blk.splitlines(True) if ('"' + key + '"') in l and 'const-string' in l]
    assert len(cstr) == 1, (lbl, key, len(cstr))
    c_line = cstr[0]
    q_line = 'invoke-virtual {v12, v1}, Lyd2;->q(Z)V'
    assert blk.count(q_line) == 1, ('q count', lbl, blk.count(q_line))
    assert blk.index(c_line) < blk.index(q_line)
    # ensure d0 before c_line
    assert 'Lyd2;->d0(I)V' in blk[:blk.index(c_line)]
    blk_new = blk.replace(c_line, '    goto ' + newlbl + '\n' + c_line, 1)
    blk_new = blk_new.replace(q_line, newlbl + '\n    ' + q_line, 1)
    mbody = mbody[:s] + blk_new + mbody[e:]
t = t[:ms] + mbody + t[me:]
save(rel_jx, t)

# ---------- C. xh.k: hide seamless_dim and seamless_speed ----------
rel_xh = 'smali/xh.smali'
t = load(rel_xh)
ms, me = method_span(t, '.method public final k(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
mbody = t[ms:me]
for lbl, br in [(':pswitch_3', 'if-eqz v4, :cond_1e'), (':pswitch_4', 'if-eqz v3, :cond_26')]:
    s, e = get_label_block(mbody, lbl)
    blk = mbody[s:e]
    assert blk.count(br) == 1, (lbl, br, blk.count(br))
    assert '"seamless_' in blk, 'wrong block for ' + lbl
    blk_new = blk.replace(br, 'goto ' + br.split(', ')[1], 1)
    mbody = mbody[:s] + blk_new + mbody[e:]
t = t[:ms] + mbody + t[me:]
save(rel_xh, t)

# ---------- D. j66.d: hide appearance section card with 3 fullscreen sliders ----------
rel_j66 = 'smali/j66.smali'
t = load(rel_j66)
ms, me = method_span(t, '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
mbody = t[ms:me]
# default fall-through branch before :pswitch_1 contains :pswitch_0 label? find "appearance" section block by :cond_3
# In this method, :pswitch_0 is the 3rd packed-switch target at line ~224.
s0, e0 = get_label_block(mbody, ':pswitch_0')
b0 = mbody[s0:e0]
assert '"appearance"' in b0, 'pswitch_0 not appearance card'
assert b0.count('if-eqz v2, :cond_3') == 1
b0_new = b0.replace('if-eqz v2, :cond_3', 'goto :cond_3', 1)
mbody = mbody[:s0] + b0_new + mbody[e0:]

s1, e1 = get_label_block(mbody, ':pswitch_1')
b1 = mbody[s1:e1]
assert 'search_fullscreen_background_blur' in b1 and 'search_fullscreen_background_darken' in b1
assert b1.count('if-eqz v3, :cond_b') == 1, b1.count('if-eqz v3, :cond_b')
b1_new = b1.replace('if-eqz v3, :cond_b', 'goto :cond_b', 1)
mbody = mbody[:s1] + b1_new + mbody[e1:]
t = t[:ms] + mbody + t[me:]
save(rel_j66, t)

# ---------- E. ad6.c: filter 7 items from search index result ----------
rel_ad = 'smali/ad6.smali'
t = load(rel_ad)
ms, me = method_span(t, '.method public static final c(Loh;Llm1;Lir3;Lfd1;Z)Lfn3;')
mbody = t[ms:me]
ret = 'return-object v0'
assert mbody.count(ret) >= 1, ('ad6.c return-object v0 count', mbody.count(ret))
# patch final return only
last_r = mbody.rindex(ret)
line_end = mbody.index('\n', last_r) + 1 if '\n' in mbody[last_r:] else len(mbody)
repl = ('    invoke-static {v0}, Laurabuyfix/SettingsDedup;->apply(Ljava/lang/Object;)Ljava/lang/Object;\n'
        '    move-result-object v0\n'
        '    check-cast v0, Lfn3;\n'
        + mbody[last_r:line_end].rstrip('\n'))
mbody_new = mbody[:last_r] + repl + mbody[line_end:]
t = t[:ms] + mbody_new + t[me:]
save(rel_ad, t)

# ---------- F. StreamState.clearBuffers: reset MssSepGuard primed state ----------
rel_ss = 'smali_classes2/aurabuyfix/MssSingBridge$StreamState.smali'
t = load(rel_ss)
ms = t.index('.method clearBuffers()V')
me = t.index('.end method', ms) + len('.end method')
mbody = t[ms:me]
loc_idx = mbody.index('.locals 3') + len('.locals 3')
ins = '\n    invoke-static {p0}, Laurabuyfix/MssSepGuard;->markUnprimed(Ljava/lang/Object;)V'
mbody_new = mbody[:loc_idx] + ins + mbody[loc_idx:]
t = t[:ms] + mbody_new + t[me:]
save(rel_ss, t)

# ---------- G. MssSingBridge: route emit through MssSepGuard and tag zero/good blocks ----------
rel_mss = 'smali_classes2/aurabuyfix/MssSingBridge.smali'
t = load(rel_mss)
old_emit = 'invoke-static/range {v1 .. v6}, Laurabuyfix/MssSingBridge;->emitFifoToBuf(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V'
assert t.count(old_emit) == 1
t = t.replace(old_emit, 'invoke-static/range {v1 .. v6}, Laurabuyfix/MssSepGuard;->emitSafe(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V', 1)

# in runEngineBlock
ms, me = method_span(t, 'runEngineBlock(Laurabuyfix/MssSingBridge$StreamState;)V')
mbody = t[ms:me]
import re
def insert_after_label(body, lbl, instr):
    m = re.search(r'(?m)^[ \t]*' + re.escape(lbl) + r'[ \t]*\r?\n', body)
    assert m, 'label not found: ' + lbl
    return body[:m.end()] + instr + '\n' + body[m.end():]
mbody = insert_after_label(mbody, ':cond_e', '    invoke-static {v1}, Laurabuyfix/MssSepGuard;->markZeroBlock(Ljava/lang/Object;)V')
mbody = insert_after_label(mbody, ':cond_15', '    invoke-static {v1}, Laurabuyfix/MssSepGuard;->markGoodBlock(Ljava/lang/Object;)V')

# line-based locate pushFifo inside :goto_8 region
gidx = next(i for i, l in enumerate(mbody.splitlines(True)) if l.strip() == ':goto_8')
mlines = mbody.splitlines(True)
push_i = next(i for i in range(gidx+1, min(len(mlines), gidx+30)) if 'pushFifo(' in mlines[i])
new_seg = [
    '    :goto_8\n',
    '    invoke-static {v1}, Laurabuyfix/MssSepGuard;->shouldPushFifo(Ljava/lang/Object;)Z\n',
    '    move-result v2\n',
    '    if-eqz v2, :mod37_skip_fifo_push\n',
    '    const/16 v2, 0x1000\n',
    mlines[push_i],
    '    :mod37_skip_fifo_push\n',
]
mlines[gidx:push_i+1] = new_seg
mbody = ''.join(mlines)

t = t[:ms] + mbody + t[me:]
save(rel_mss, t)

print('PATCH_MOD23_37_APPLIED_OK')
