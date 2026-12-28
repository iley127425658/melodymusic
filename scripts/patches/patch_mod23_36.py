# -*- coding: utf-8 -*-
import io, os, re, shutil, struct, sys

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
D1 = os.path.join(DEC, 'smali')
D2A = os.path.join(DEC, 'smali_classes2', 'aurabuyfix')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_36_before')
os.makedirs(BK, exist_ok=True)

# Idempotent re-run: restore any previously backed-up files from .orig snapshots before applying again
for _fn in os.listdir(BK):
    if _fn.endswith('.orig'):
        _rel_key = _fn[:-len('.orig')]
        _orig_fp = os.path.join(BK, _fn)
        # map by scanning tree only for our known modified prefixes via reverse find later; skip auto if ambiguous
# We'll explicitly restore using mapping built from backups manifest if present; fallback direct list below.
RESTORE_LIST = [
    'smali/uu0.smali', 'smali/pv.smali', 'smali/st.smali',
    'smali_classes2/aurabuyfix/MssSingBridge.smali', 'smali_classes2/aurabuyfix/SingCapsuleView.smali',
    'smali/pn4.smali', 'smali/ei7.smali', 'smali/ci7.smali', 'smali/gu1.smali', 'smali/qh5.smali', 'smali/yl2.smali',
    'smali_classes2/aurabuyfix/SpeedCapsule$CapsuleView.smali', 'smali_classes2/aurabuyfix/SharedArtCache.smali',
    'smali/k20.smali', 'smali/h21.smali', 'smali/n74.smali', 'smali/v50.smali', 'smali/qr0.smali',
    'smali/btm/m/auraplayer/AuraApplication.smali', 'smali/fl4.smali', 'smali/yb6.smali', 'smali/kw0.smali', 'smali/ft0.smali',
]
for _rel in RESTORE_LIST:
    _orig_txt = os.path.join(BK, _rel.replace('/', '__') + '.orig')
    if os.path.exists(_orig_txt):
        with io.open(_orig_txt, encoding='utf-8') as _f:
            _txt = _f.read()
        with io.open(os.path.join(DEC, _rel.replace('/', os.sep)), 'w', encoding='utf-8', newline='\n') as _f:
            _f.write(_txt)
print('Restored %d backed-up originals for clean re-run' % len(RESTORE_LIST))

NEW_JAVA = ['CapsulePress', 'HapticFx', 'LyricTitleFix', 'LyricHttpCache', 'TrafficGuard', 'SettingsDedup', 'LoginVault', 'SourceSync']
for n in NEW_JAVA:
    assert not os.path.exists(os.path.join(D2A, n + '.smali')), 'class collision in classes2: ' + n
    assert not os.path.exists(os.path.join(D1, n + '.smali')), 'class collision in classes: ' + n

PROTECTED = set([
    'smali/qqbuy.smali', 'smali/ut2.smali', 'smali/wm3.smali', 'smali/zy.smali',
    'smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali',
    'smali_classes2/aurabuyfix/AuraUiKit.smali',
    'smali_classes2/aurabuyfix/BackArrowView.smali',
    'smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali',
    'smali_classes2/aurabuyfix/BuyOverlay.smali',
    'smali_classes2/aurabuyfix/FavLibView$Adapter.smali',
    'smali_classes2/aurabuyfix/FavLibView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/FavLibView.smali',
    'smali_classes2/aurabuyfix/LikePlView$Adapter.smali',
    'smali_classes2/aurabuyfix/LikePlView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/LikePlView.smali',
    'smali_classes2/aurabuyfix/LiquidGlassTabs.smali',
    'smali_classes2/aurabuyfix/NativeGlassView.smali',
    'smali_classes2/aurabuyfix/ReportUi$Controller.smali',
    'smali_classes2/aurabuyfix/ReportUi.smali',
    'smali_classes2/aurabuyfix/TopBlur.smali',
])

backed = set()
cache_orig = {}

def path_of(rel):
    return os.path.join(DEC, rel.replace('/', os.sep))

def do_backup(rel):
    if rel in backed:
        return
    assert not rel in PROTECTED, 'protected smali: ' + rel
    p = path_of(rel)
    dst = os.path.join(BK, rel.replace('/', '__').replace('\\', '__'))
    if not os.path.exists(dst):
        shutil.copy2(p, dst)
    orig_txt = os.path.join(BK, rel.replace('/', '__') + '.orig')
    if not os.path.exists(orig_txt):
        io.open(orig_txt, 'w', encoding='utf-8', newline='\n').write(read(p))
    backed.add(rel)

def read(p):
    with io.open(p, encoding='utf-8', newline=None) as f:
        return f.read()

def write_file(rel, new_text):
    # normalize our custom labels to column 0 standalone lines
    new_text = re.sub(r'^[ \t]+(:mod36_[A-Za-z0-9_]+)[ \t]*$', r'\1', new_text, flags=re.M)
    do_backup(rel)
    p = path_of(rel)
    with io.open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(new_text)

def get_method(text, header_exact):
    idx = text.find(header_exact)
    assert idx >= 0, 'method header not found: ' + header_exact
    # ensure exact line start
    ls = text.rfind('\n', 0, idx) + 1
    le = text.find('\n', idx)
    hdr = text[ls:le].strip()
    assert hdr == header_exact.strip(), 'header mismatch: %r vs %r' % (hdr, header_exact)
    ms = text.rfind('.method', 0, ls + 1)
    # use ls directly since header_exact is the .method line
    me = text.index('.end method', ls) + len('.end method')
    return ls, me, text[ls:me]

def put_method(text, span, new_body):
    s, e, _ = span
    return text[:s] + new_body + text[e:]

def bump_locals(body, delta):
    m = re.search(r'^[ \t]*\.locals[ \t]+(\d+)[ \t]*$', body, re.M)
    assert m, 'no .locals in method'
    old = int(m.group(1))
    assert old + delta < 245, 'locals too high: %d' % (old + delta)
    nb = body[:m.start()] + m.group(0).replace(str(old), str(old + delta), 1) + body[m.end():]
    # verify .locals replaced cleanly
    nb = body[:m.start()] + ('.locals %d' % (old + delta)) + body[m.end():]
    return nb, old

def seq_regex(lines):
    sep = r'\n(?:[ \t]*\n|[ \t]*\.line[^\n]*\n)*[ \t]*'
    return r'[ \t]*' + sep.join(re.escape(l.strip()) for l in lines) + r'(?:[ \t]+#[^\n]*)?[ \t]*(?=\n)'

def rep_seq(text, lines, new_text, expected=1):
    pat = re.compile(seq_regex(lines))
    ms = list(pat.finditer(text))
    assert len(ms) == expected, 'rep_seq expected %d got %d for %r' % (expected, len(ms), lines[:3])
    out = []
    last = 0
    for m in ms:
        out.append(text[last:m.start()])
        out.append(new_text)
        last = m.end()
    out.append(text[last:])
    return ''.join(out)

def d_hex(val):
    q = struct.unpack('>q', struct.pack('>d', val))[0]
    return ('0x%xL' % q) if q >= 0 else ('-0x%xL' % (-q))

# Non-range invoke register audit (compare before vs after per file)
PARAM_CACHE = {}
def method_param_slots(hdr):
    # returns list of param starting slots and count of params (excluding return type)
    m = re.search(r'\(([^)]*)\)', hdr)
    params_s = m.group(1)
    slots = []
    s = 0
    i = 0
    while i < len(params_s):
        c = params_s[i]
        if c == '[':
            while i < len(params_s) and params_s[i] == '[':
                i += 1
            if i < len(params_s) and params_s[i] == 'L':
                j = params_s.index(';', i)
                i = j + 1
            else:
                i += 1
            slots.append(s); s += 1
        elif c == 'L':
            j = params_s.index(';', i)
            i = j + 1
            slots.append(s); s += 1
        elif c in ('J', 'D'):
            slots.append(s); s += 2; i += 1
        else:
            slots.append(s); s += 1; i += 1
    # mapping p0..pN symbolic index used by apktool equals param ordinal or slot?
    # In apktool smali, p labels correspond to parameter SLOT positions (wide second half skipped).
    slot_to_pnum = {}
    for k, sl in enumerate(slots):
        slot_to_pnum[k] = sl
    return slots, s

def audit_nonrange_violations(text):
    bad = []
    for m in re.finditer(r'^\.method[^\n]*', text, re.M):
        ms = m.start()
        me = text.index('.end method', ms) + len('.end method')
        body = text[ms:me]
        lm = re.search(r'\.locals\s+(\d+)', body)
        locs = int(lm.group(1)) if lm else 0
        # map symbolic p labels: collect all pN used and compute from slot mapping
        slots, total_slots = method_param_slots(m.group(0))
        static = ' static ' in (' ' + m.group(0) + ' ')
        base_reg = locs
        # In apktool, pN is named by SLOT index from start of parameter area (p0 is first slot).
        # Numeric register of p<slot> is locs + slot. (For non-static, p0 is this at slot 0 -> locs+0.)
        slot_base = 0
        if not static:
            # p0 = this at slot 0
            pass
        for im in re.finditer(r'^[ \t]*invoke-[a-z0-9/-]+[ \t]+\{([^}]*)\}', body, re.M):
            opcode = im.group(0).strip().split()[0]
            if opcode.endswith('/range'):
                continue
            regs = im.group(1).strip()
            if not regs:
                continue
            for tok in regs.split(','):
                tok = tok.strip()
                if '..' in tok:
                    bad.append((im.group(0).strip(), 'range token in non-range'))
                    continue
                rn = None
                if tok.startswith('v') and tok[1:].isdigit():
                    rn = int(tok[1:])
                elif tok.startswith('p') and tok[1:].isdigit():
                    slot = int(tok[1:])
                    rn = locs + slot
                if rn is not None and rn > 15:
                    bad.append((body[:im.start()].count('\n'), im.group(0).strip()[:120], tok, rn))
    return bad

# Pre-check Java new classes do not collide with existing patch_src
print('=== Starting mod23_36 smali patches ===')

# ---------------- 0. Gradient ends in transparent ----------------
rel = 'smali/uu0.smali'
t = read(path_of(rel))
do_backup(rel)
orig0 = read(os.path.join(BK, rel.replace('/', '__') + '.orig'))
old_lines = [
    'const/4 v1, 0x1',
    'aget-wide v23, v28, v1',
    'invoke-static/range {v23 .. v24}, Ldy0;->a(J)Ldy0;',
    'move-result-object v1',
    'filled-new-array {v0, v1}, [Ldy0;',
]
new_block = '''    const/4 v1, 0x1
    aget-wide v23, v28, v1
    invoke-static/range {v23 .. v24}, Ldy0;->a(J)Ldy0;
    move-result-object v1
    const/4 v5, 0x2
    aget-wide v21, v28, v5
    invoke-static/range {v21 .. v22}, Ldy0;->a(J)Ldy0;
    move-result-object v4
    filled-new-array {v0, v1, v4}, [Ldy0;'''
t2 = rep_seq(t, old_lines, new_block, 1)
assert t2.count('return-object v2') >= 1
write_file(rel, t2)
print('[0] uu0.b 3-color tail-to-transparent patched')

# ---------------- 1. Mix transition loudness & limiter ----------------
rel = 'smali/pv.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final g0(Lrq;)Ljava/lang/Double;')
b = sp[2]
# v4 cap 6.0 -> 3.0
b = rep_seq(b, ['const-wide/high16 v4, 0x4018000000000000L'], '    const-wide/high16 v4, ' + d_hex(3.0), 1)
b = rep_seq(b, ['const-wide/high16 v6, -0x3fd8000000000000L'], '    const-wide/high16 v6, ' + d_hex(-9.0), 1)
b = rep_seq(b, ['const-wide/high16 v8, 0x4018000000000000L'], '    const-wide/high16 v8, ' + d_hex(3.0), 1)
t = put_method(t, sp, b)
# also handoff t() display clamp range [-12,6] -> [-9,3] for consistency
sp2 = get_method(t, '.method public final t(Lh87;Lt94;Ljava/lang/String;Ljava/lang/String;I)V')
b2 = sp2[2]
b2 = rep_seq(b2, ['const-wide/high16 v34, -0x3fd8000000000000L'], '    const-wide/high16 v34, ' + d_hex(-9.0), 1)
b2 = rep_seq(b2, ['const-wide/high16 v36, 0x4018000000000000L'], '    const-wide/high16 v36, ' + d_hex(3.0), 1)
t = put_method(t, sp2, b2)
write_file(rel, t)

rel = 'smali/st.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static x(D)D')
b = sp[2]
b = rep_seq(b, ['const-wide v5, 0x3fec28f5c28f5c29L'], '    const-wide v5, ' + d_hex(0.78), 1)
b = rep_seq(b, ['const-wide v5, 0x3fef5c28f5c28f5cL'], '    const-wide v5, ' + d_hex(0.94), 1)
t = put_method(t, sp, b)
write_file(rel, t)
print('[1] pv.g0/pv.t loudness clamp & st.x soft limiter patched')

# ---------------- 2. Vocal/accompaniment smooth per-sample lerp + press feedback ----------------
rel = 'smali_classes2/aurabuyfix/MssSingBridge.smali'
t = read(path_of(rel))
assert t.count('0x3f4624c4') == 1
step_hex = '0x%08x' % struct.unpack('>I', struct.pack('>f', 0.04))[0]
t = t.replace('const v1, 0x3f4624c4', 'const v1, ' + step_hex, 1)

sp = get_method(t, '.method private static runEngineBlock(Laurabuyfix/MssSingBridge$StreamState;)V')
b = sp[2]
b, L0 = bump_locals(b, 18)  # orig locals 32 -> new 32..49
r = 'Laurabuyfix/MssSingBridge$StreamState;'
# Replace entire stepRamps + load block atomically with pre-snapshot (low regs) + copy to high v32..v34 + deltas
step_block = '''    # mod36: load pre-step ramp weights into low v7/v8/v14 (overwritten right after) then copy to v32..v34
    iget v7, v1, ''' + r + '''->rampedRatio:F
    iget v8, v1, ''' + r + '''->rampedMix:F
    iget v14, v1, ''' + r + '''->rampedVocalWeight:F
    move/from16 v32, v7
    move/from16 v33, v8
    move/from16 v34, v14
    const/16 v7, 0x1000
    invoke-static {v1, v7}, Laurabuyfix/MssSingBridge;->stepRamps(Laurabuyfix/MssSingBridge$StreamState;I)V
    iget v7, v1, ''' + r + '''->rampedRatio:F
    iget v8, v1, ''' + r + '''->rampedMix:F
    iget v14, v1, ''' + r + '''->rampedVocalWeight:F
    # mod36: deltas in high regs (23x 3-operand float ops allow 8-bit regs)
    sub-float v35, v7, v32
    sub-float v36, v8, v33
    sub-float v37, v14, v34'''
b = rep_seq(b, [
    'const/16 v7, 0x1000',
    'invoke-static {v1, v7}, Laurabuyfix/MssSingBridge;->stepRamps(Laurabuyfix/MssSingBridge$StreamState;I)V',
    'iget v7, v1, ' + r + '->rampedRatio:F',
    'iget v8, v1, ' + r + '->rampedMix:F',
    'iget v14, v1, ' + r + '->rampedVocalWeight:F',
], step_block, 1)
# Insert per-sample lerp right after :try_start_2 label definition inside loop
m_lbl = re.search(r'^[ \t]*:try_start_2[ \t]*$', b, re.M)
assert m_lbl, 'try_start_2 not found'
lerp_block = '''
    # mod36: sample-interpolated weights (v2/v30 overwritten before read in original loop body -> safe low scratch)
    int-to-float v2, v5
    const/high16 v30, 0x38000000
    mul-float v2, v2, v30
    mul-float v41, v35, v2
    add-float v7, v32, v41
    mul-float v41, v36, v2
    add-float v8, v33, v41
    mul-float v41, v37, v2
    add-float v14, v34, v41
    const/high16 v30, 0x3f800000
    sub-float v25, v30, v14
    sub-float v26, v30, v7
    sub-float v27, v30, v8'''
b = b[:m_lbl.end()] + '\n' + lerp_block + b[m_lbl.end():]
t = put_method(t, sp, b)
write_file(rel, t)
print('[2] MssSingBridge step 0.04 + per-sample weight interpolation patched')

# SingCapsuleView press feedback
rel = 'smali_classes2/aurabuyfix/SingCapsuleView.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public onTouchEvent(Landroid/view/MotionEvent;)Z')
b = sp[2]
b, L0 = bump_locals(b, 4)  # 16 -> 20, fresh v16..v19
m3 = re.search(r'^[ \t]*:cond_3[ \t]*$', b, re.M)
assert m3
b = b[:m3.end()] + '''
    move-object/from16 v16, p0
    const/16 v17, 0x1
    invoke-static/range {v16 .. v17}, Laurabuyfix/CapsulePress;->state(Ljava/lang/Object;Z)V''' + b[m3.end():]

m13 = re.search(r'^[ \t]*:cond_13[ \t]*$', b, re.M)
assert m13
b = b[:m13.end()] + '''
    move-object/from16 v16, p0
    const/16 v17, 0x0
    invoke-static/range {v16 .. v17}, Laurabuyfix/CapsulePress;->state(Ljava/lang/Object;Z)V''' + b[m13.end():]
t = put_method(t, sp, b)
write_file(rel, t)
print('[2/4] SingCapsuleView press/release scale+alpha+haptic patched')

# ---------------- 3 & 5. Foreign title preserved + lyric HTTP/cache TTL ----------------
rel = 'smali/pn4.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static d(Lf74;)Lnn4;')
b = sp[2]
# Do NOT bump .locals: original .locals 15 puts p0 at v15 (<=15) so non-range invoke stays valid.
b = rep_seq(b, ['invoke-static {v0, v1}, Lpn4;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;'], '''    invoke-static {p0, v0}, Laurabuyfix/LyricTitleFix;->pickTitleFromHolder(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, v1}, Lpn4;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;''', 1)
t = put_method(t, sp, b)
assert t.count('0x1d4c0') == 1
t = t.replace('0x1d4c0', '0x927c0', 1)
write_file(rel, t)

rel = 'smali/ei7.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static e(Lf74;Lci7;)Ldi7;')
b = sp[2]
b, L0 = bump_locals(b, 4)  # 26 -> 30, fresh v26..v27
b = rep_seq(b, ['invoke-static {v4, v9}, Lpn4;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;'], '''    move-object/from16 v27, v4
    iget-object v4, v0, Lf74;->c:Ljava/lang/Object;
    check-cast v4, Ljava/lang/String;
    move-object/from16 v26, v4
    invoke-static/range {v26 .. v27}, Laurabuyfix/LyricTitleFix;->pickTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4, v9}, Lpn4;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;''', 1)
t = put_method(t, sp, b)
write_file(rel, t)

# ci7.a 10-minute lyric HTTP response cache
rel = 'smali/ci7.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final a(Ljava/lang/String;)Lis2;')
b = sp[2]
b, L0 = bump_locals(b, 8)  # 6 -> 14, fresh v6..v13, save URL in v10
# insert after .locals line
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
cache_entry = '''    # mod36: lyric HTTP cache lookup (original url saved in v10)
    move-object/from16 v10, p1
    invoke-static {v10}, Laurabuyfix/LyricHttpCache;->get(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    if-eqz v7, :mod36_lhc_miss
    new-instance v8, Lis2;
    const/16 v9, 0xc8
    invoke-direct {v8, v7, v9}, Lis2;-><init>(Ljava/lang/String;I)V
    return-object v8
    :mod36_lhc_miss'''
b = b[:m_lm.end()] + '\n' + cache_entry + b[m_lm.end():]
b = rep_seq(b, ['return-object p1'], '''    # mod36: store successful HTTP 200 body into lyric cache
    iget v8, p1, Lis2;->b:I
    const/16 v9, 0xc8
    if-ne v8, v9, :mod36_lhc_put_done
    iget-object v8, p1, Lis2;->a:Ljava/lang/String;
    if-eqz v8, :mod36_lhc_put_done
    move-object/from16 v11, v10
    iget-object v12, p1, Lis2;->a:Ljava/lang/String;
    invoke-static/range {v11 .. v12}, Laurabuyfix/LyricHttpCache;->put(Ljava/lang/String;Ljava/lang/String;)V
    :mod36_lhc_put_done
    return-object p1''', 1)
t = put_method(t, sp, b)
write_file(rel, t)
print('[3/5] pn4/ei7 original foreign title preserved, lyric HTTP cache & TTL patched')

# ---------------- 4. Playback buttons & resident capsule haptics ----------------
# gu1 <init>: wrap p4 (Llc2) before iput-object p4
rel = 'smali/gu1.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public constructor <init>(Ljava/lang/String;ZZLlc2;Lj21;I)V')
b = sp[2]
b, L0 = bump_locals(b, 4)  # 2 -> 6, p4 = v10 <=15, v2..v5 fresh
b = rep_seq(b, ['iput-object p4, p0, Lgu1;->d:Llc2;'], '''    invoke-static/range {p4 .. p4}, Laurabuyfix/HapticFx;->wrap(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Llc2;
    move-object p4, v2
    iput-object p4, p0, Lgu1;->d:Llc2;''', 1)
t = put_method(t, sp, b)
write_file(rel, t)

# qh5.q bottom round icon button: wrap p6 (Llc2) at method start
rel = 'smali/qh5.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static final q(ILjava/lang/String;JFFLlc2;Lyd2;I)V')
b = sp[2]
b, L0 = bump_locals(b, 4)  # 24 -> 28, fresh v24..v27, p6 = v30 -> use from16
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
b = b[:m_lm.end()] + '''
    invoke-static/range {p6 .. p6}, Laurabuyfix/HapticFx;->wrap(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v24
    check-cast v24, Llc2;
    move-object/from16 p6, v24''' + b[m_lm.end():]
t = put_method(t, sp, b)
write_file(rel, t)

# yl2.h settings/playback row with Llc2 onClick at slot 11 (p11) - no .locals bump, overwrite p11 in place via /range
rel = 'smali/yl2.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static final h(Lnd5;ZLq90;Lq90;JLxy2;Ljava/lang/String;Ljava/lang/String;ZLqe6;Llc2;Lyd2;II)V')
b = sp[2]
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
b = b[:m_lm.end()] + '''
    invoke-static/range {p11 .. p11}, Laurabuyfix/HapticFx;->wrap(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p11
    check-cast p11, Llc2;''' + b[m_lm.end():]
t = put_method(t, sp, b)
write_file(rel, t)

# SpeedCapsule bounce haptic
rel = 'smali_classes2/aurabuyfix/SpeedCapsule$CapsuleView.smali'
t = read(path_of(rel))
sp = get_method(t, '.method private bounce()V')
b = sp[2]
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
b = b[:m_lm.end()] + '''
    invoke-static/range {p0 .. p0}, Laurabuyfix/HapticFx;->tickView(Ljava/lang/Object;)V''' + b[m_lm.end():]
t = put_method(t, sp, b)
write_file(rel, t)
print('[4] gu1 (17 playback action buttons), qh5.q round buttons, yl2.h rows, SpeedCapsule haptics patched')

# ---------------- 5. Traffic & cache: gate bulk cover warm on metered networks ----------------
rel = 'smali_classes2/aurabuyfix/SharedArtCache.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public static warmSongs(Ljava/lang/Object;)V')
b = sp[2]
m_ts = re.search(r'^[ \t]*:try_start_0[ \t]*$', b, re.M)
assert m_ts
guard_block = '''
    invoke-static {}, Laurabuyfix/TrafficGuard;->allowArtWarm()Z
    move-result v0
    if-eqz v0, :mod36_warm_allow
    return-void
    :mod36_warm_allow
'''
b = b[:m_ts.start()] + guard_block + b[m_ts.start():]
t = put_method(t, sp, b)
write_file(rel, t)
print('[5] SharedArtCache.warmSongs metered-network guard patched')

# ---------------- 6. Settings search location & collapse animation ----------------
rel = 'smali/k20.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final o(Ljava/lang/Object;)Ljava/lang/Object;')
b = sp[2]
# locate the exact sequence intValue -> iput o -> iput n -> const-wide/16 v7, 0x3c inside default branch
b = rep_seq(b, [
    'move-result v3',
    'iput-object v0, v4, Lk20;->o:Ljava/lang/Object;',
    'iput v3, v4, Lk20;->n:I',
], '''    move-result v3
    if-gez v3, :mod36_k20_idx_ok
    const/4 v3, 0x0
    :mod36_k20_idx_ok
    iput-object v0, v4, Lk20;->o:Ljava/lang/Object;
    iput v3, v4, Lk20;->n:I''', 1)
# locate const-wide/16 v7, 0x3c within window around Lfh3;->f(
pos_f = b.find('Lfh3;->f(')
win_s = b.rfind('const-wide/16 v7, 0x3c', 0, pos_f)
assert win_s >= 0 and pos_f - win_s < 1500, '0x3c window not found near fh3.f'
b = b[:win_s] + 'const-wide/16 v7, 0xa0' + b[win_s + len('const-wide/16 v7, 0x3c'):]
t = put_method(t, sp, b)
write_file(rel, t)

rel = 'smali/h21.smali'
t = read(path_of(rel))
assert t.count('const/16 v14, 0xdc') == 1
t = t.replace('const/16 v14, 0xdc', 'const/16 v14, 0x104', 1)
write_file(rel, t)
print('[6] Settings search index guard + 160ms settle delay + fold tween 260ms patched')

# ---------------- 7. Settings dedup & source unification ----------------
rel = 'smali/n74.smali'
t = read(path_of(rel))
old = '''invoke-static/range {v2 .. v2}, Laurabuyfix/SettingsMenu;->transform(Ljava/lang/Object;)Ljava/lang/Object;'''
idx = t.find(old)
assert idx >= 0
seg_after = t[idx:idx+300]
m_chk = re.search(r'move-result-object v2\s*\n\s*check-cast v2, Lfn3;', seg_after)
assert m_chk
abs_pos = idx + m_chk.start()
end_pos = idx + m_chk.end()
rep = '''move-result-object v2
    invoke-static/range {v2 .. v2}, Laurabuyfix/SettingsDedup;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lfn3;'''
t = t[:abs_pos] + rep + t[end_pos:]
write_file(rel, t)

# v50.A4 -> SourceSync.onMainSource after S5
rel = 'smali/v50.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final A4(Ljava/lang/String;)V')
b = sp[2]
b = rep_seq(b, ['invoke-virtual {p0, v7}, Lv50;->S5(Lnc2;)V'], '''    invoke-virtual {p0, v7}, Lv50;->S5(Lnc2;)V
    invoke-static/range {p0 .. p1}, Laurabuyfix/SourceSync;->onMainSource(Ljava/lang/Object;Ljava/lang/String;)V''', 1)
t = put_method(t, sp, b)
write_file(rel, t)

# qr0.b case 13 (cloud_search_source onSelect) -> SourceSync.onSearchSource before return-object v16
rel = 'smali/qr0.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final b(Ljava/lang/Object;)Ljava/lang/Object;')
b = sp[2]
b, L0 = bump_locals(b, 6)
# find case 13 via packed-switch table
pm = re.search(r'\.packed-switch[^\n]*\n(.*?)end packed-switch', b, re.S)
assert pm
targets = re.findall(r':[A-Za-z0-9_]+', pm.group(1))
t13 = targets[13]
m13 = re.search(r'^[ \t]*' + re.escape(t13) + r'[ \t]*$', b, re.M)
assert m13
# case 13 ends at next label definition line
nm = re.search(r'\n[ \t]*:[A-Za-z0-9_]+[ \t]*\n', b[m13.end():])
assert nm
c_end = m13.end() + nm.start()
cbody = b[m13.end():c_end]
assert 'invoke-virtual {v1, v3}, Lv50;->S5(Lnc2;)V' in cbody and 'return-object v16' in cbody
H0, H1, H2 = L0, L0+1, L0+2
new_ret = '''    move-object/from16 v%d, v1
    move-object/from16 v%d, v0
    move/from16 v%d, v2
    invoke-static/range {v%d .. v%d}, Laurabuyfix/SourceSync;->onSearchSource(Ljava/lang/Object;Ljava/lang/Object;I)V
    return-object v16''' % (H0, H1, H2, H0, H2)
cbody_new = rep_seq(cbody, ['return-object v16'], new_ret, 1)
b = b[:m13.end()] + cbody_new + b[c_end:]
t = put_method(t, sp, b)
write_file(rel, t)
print('[7] SettingsDedup + cloudSource/cloudSearchSource bidirectional sync patched')

# ---------------- 8. Long-term login state vault ----------------
cls = 'Lbtm/m/auraplayer/AuraApplication;'
rel = 'smali/btm/m/auraplayer/AuraApplication.smali'
t = read(path_of(rel))
# b() guard
sp = get_method(t, '.method public final b()V')
b, L0 = bump_locals(sp[2], 2)  # 8 -> 10, v8 scratch
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
b = b[:m_lm.end()] + '''
    const-string v8, "netease"
    invoke-static/range {v8 .. v8}, Laurabuyfix/LoginVault;->allowClear(Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :mod36_aa_allow_b
    return-void
    :mod36_aa_allow_b''' + b[m_lm.end():]
t = put_method(t, sp, b)

# c() guard
sp = get_method(t, '.method public final c()V')
b, L0 = bump_locals(sp[2], 2)
m_lm = re.search(r'^[ \t]*\.locals \d+[ \t]*$', b, re.M)
b = b[:m_lm.end()] + '''
    const-string v8, "qq"
    invoke-static/range {v8 .. v8}, Laurabuyfix/LoginVault;->allowClear(Ljava/lang/String;)Z
    move-result v8
    if-nez v8, :mod36_aa_allow_c
    return-void
    :mod36_aa_allow_c''' + b[m_lm.end():]
t = put_method(t, sp, b)

# A(Lbi4;) capture before each return-void (2 occurrences)
sp = get_method(t, '.method public final A(Lbi4;)V')
b, L0 = bump_locals(sp[2], 4)  # 2 -> 6, scratch v2, v3 (original A uses v0, v1 only)
A_blk = '''    move-object/from16 v2, p0
    const-string v3, "netease"
    invoke-static/range {v2 .. v3}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V
    return-void'''
b = rep_seq(b, ['return-void'], A_blk, 2)
t = put_method(t, sp, b)

# B(Lbi4;) capture before return-void (1 occurrence) - original B uses locals check
sp = get_method(t, '.method public final B(Lbi4;)V')
b, L0 = bump_locals(sp[2], 4)
s0, s1 = L0, L0+1
B_blk = '''    move-object/from16 v%d, p0
    const-string v%d, "qq"
    invoke-static/range {v%d .. v%d}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V
    return-void''' % (s0, s1, s0, s1)
b = rep_seq(b, ['return-void'], B_blk, 1)
t = put_method(t, sp, b)

# E(String) kugou capture before return-void
sp = get_method(t, '.method public final E(Ljava/lang/String;)V')
b, L0 = bump_locals(sp[2], 4)
s0, s1 = L0, L0+1
E_blk = '''    move-object/from16 v%d, p0
    const-string v%d, "kugou"
    invoke-static/range {v%d .. v%d}, Laurabuyfix/LoginVault;->captureNow(Ljava/lang/Object;Ljava/lang/String;)V
    return-void''' % (s0, s1, s0, s1)
b = rep_seq(b, ['return-void'], E_blk, 1)
t = put_method(t, sp, b)

# onCreate restore right after H:po3 field initialized
needle = 'iput-object v0, v2, ' + cls + '->H:Lpo3;'
assert t.count(needle) == 1
t = t.replace(needle, needle + '\n    invoke-static/range {v2 .. v2}, Laurabuyfix/LoginVault;->onAppCreate(Ljava/lang/Object;)V', 1)
write_file(rel, t)

# fl4 explicit netease logout
rel = 'smali/fl4.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final a()Ljava/lang/Object;')
b, L0 = bump_locals(sp[2], 4)
s0 = L0
blk = '''    const-string v%d, "netease"
    invoke-static/range {v%d .. v%d}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V
    invoke-virtual {v0}, ''' + cls + '''->b()V'''
b = rep_seq(b, ['invoke-virtual {v0}, ' + cls + '->b()V'], blk % (s0, s0, s0), 1)
t = put_method(t, sp, b)
write_file(rel, t)

# yb6 explicit qq logout
rel = 'smali/yb6.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final a()Ljava/lang/Object;')
b, L0 = bump_locals(sp[2], 4)
s0 = L0
blk = '''    const-string v%d, "qq"
    invoke-static/range {v%d .. v%d}, Laurabuyfix/LoginVault;->beginExplicitTag(Ljava/lang/String;)V
    invoke-virtual {v0}, ''' + cls + '''->c()V'''
b = rep_seq(b, ['invoke-virtual {v0}, ' + cls + '->c()V'], blk % (s0, s0, s0), 1)
t = put_method(t, sp, b)
write_file(rel, t)

# kw0 explicit kugou logout - zero-arg helper, no .locals bump
rel = 'smali/kw0.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final a()Ljava/lang/Object;')
b = sp[2]
old_call = 'invoke-virtual {v1, v0}, ' + cls + '->E(Ljava/lang/String;)V'
assert b.count(old_call) == 1
blk = '    invoke-static {}, Laurabuyfix/LoginVault;->explicitKg()V\n    ' + old_call
b = b.replace(old_call, blk, 1)
t = put_method(t, sp, b)
write_file(rel, t)

# ft0 explicit account list edits (A/B in ft0.a) - zero-arg helpers, no .locals bump
rel = 'smali/ft0.smali'
t = read(path_of(rel))
sp = get_method(t, '.method public final a()Ljava/lang/Object;')
b = sp[2]
count_hits = [0]
def repl_ft0(m):
    meth = m.group(1)
    helper = 'explicitNe' if meth == 'A' else 'explicitQq'
    count_hits[0] += 1
    return ('invoke-static {}, Laurabuyfix/LoginVault;->' + helper + '()V\n    ' + m.group(0).strip())
b = re.sub(r'invoke-virtual\s+\{[^}]*\},\s+' + re.escape(cls) + r'->([AB])\(Lbi4;\)V', repl_ft0, b)
assert count_hits[0] == 4, 'ft0 A/B hits=%d' % count_hits[0]
t = put_method(t, sp, b)
write_file(rel, t)

# ---------------- Static audits ----------------
# Check protected files untouched so far is verified by verify_build; also audit non-range invokes on all modified files
print('\n=== Static non-range invoke register audit ===')
for rel in sorted(backed):
    p = path_of(rel)
    cur = read(p)
    orig_path = os.path.join(BK, rel.replace('/', '__') + '.orig')
    orig = read(orig_path)
    b_viol = audit_nonrange_violations(orig)
    c_viol = audit_nonrange_violations(cur)
    if len(c_viol) > len(b_viol):
        new_ones = [v for v in c_viol if v not in b_viol]
        raise AssertionError('New non-range invoke register >15 in %s: %s' % (rel, new_ones[:5]))
    # check duplicate labels within each method
    for m in re.finditer(r'^\.method[^\n]*', cur, re.M):
        ms = m.start(); me = cur.index('.end method', ms) + 11
        mb = cur[ms:me]
        defs = re.findall(r'^:([A-Za-z0-9_]+)[ \t]*$', mb, re.M)
        if len(defs) != len(set(defs)):
            from collections import Counter
            dups = [k for k, v in Counter(defs).items() if v > 1]
            raise AssertionError('Duplicate label defs in %s %s: %s' % (rel, m.group(0)[:50], dups))
    # check all referenced :mod36_ labels are defined in same method
    for m in re.finditer(r'^\.method[^\n]*', cur, re.M):
        ms = m.start(); me = cur.index('.end method', ms) + 11
        mb = cur[ms:me]
        defs = set(re.findall(r'^:([A-Za-z0-9_]+)[ \t]*$', mb, re.M))
        refs = set(re.findall(r':mod36_[A-Za-z0-9_]+', mb))
        refs = set(r[1:] for r in refs)
        missing = refs - defs
        assert not missing, 'Missing mod36 labels in %s: %s' % (rel, missing)

print('Backups and audits OK. Modified smali files: %d' % len(backed))

# create run_mod23_36.py
r35 = read(os.path.join(ROOT, 'analysis_tmp', 'run_mod23_35.py'))
r36 = r35.replace('mod23_35', 'mod23_36')
with io.open(os.path.join(ROOT, 'analysis_tmp', 'run_mod23_36.py'), 'w', encoding='utf-8', newline='\n') as f:
    f.write(r36)
print('Created analysis_tmp/run_mod23_36.py')
