# -*- coding: utf-8 -*-
"""
mod14: Unify design language across patched native pages, glass headers, colors,
dark mode, icons, radii, text sizes, ui_scale, press motion, toast, loading and H5 tokens.
Backs up every touched smali to patch_backup/design_mod14/. Idempotent via markers.
"""
import glob
import os
import re
import shutil

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
BAK_DIR = os.path.join(ROOT, 'patch_backup', 'design_mod14')
os.makedirs(BAK_DIR, exist_ok=True)

log_lines = []


def log(msg):
    print(msg)
    log_lines.append(msg)


def load(rel):
    p = os.path.join(ROOT, rel)
    with open(p, 'r', encoding='utf-8', newline='') as f:
        raw = f.read()
    nl = '\r\n' if '\r\n' in raw else '\n'
    return p, raw.replace('\r\n', '\n'), nl


def save(p, text, nl):
    text = text.replace('\r\n', '\n')
    with open(p, 'w', encoding='utf-8', newline='') as f:
        f.write(text.replace('\n', nl))


def backup(rel):
    dst = os.path.join(BAK_DIR, rel.replace('/', '__'))
    if not os.path.exists(dst):
        shutil.copy2(os.path.join(ROOT, rel), dst)


def find_method(text, sig_part):
    idx = text.find(sig_part)
    assert idx != -1, 'method not found: ' + sig_part
    # must be at start of a line (method header or inside header)
    start = text.rfind('.method', 0, idx + 1)
    # ensure start is the method containing sig_part
    end = text.find('.end method', idx)
    assert end != -1
    return start, end + len('.end method'), text[start:end + len('.end method')]


def set_method_body(method_text, body_str):
    lines = method_text.split('\n')
    header = lines[0]
    endline = lines[-1]
    return header + '\n\n' + body_str.strip('\n') + '\n\n' + endline


def bump_locals(method_text, extra):
    m = re.search(r'^    \.locals (\d+)\s*$', method_text, re.M)
    assert m, method_text.split('\n')[0]
    old = int(m.group(1))
    new = old + extra
    out = method_text[:m.start()] + '    .locals %d' % new + method_text[m.end():]
    regs = ['v%d' % (old + i) for i in range(extra)]
    return out, regs


def emit_call(arg_specs, method_ref, ret_reg=None):
    """arg_specs: list of (kind, src_reg) where kind is 'obj' or 'word'."""
    n = len(arg_specs)
    # allocate n + 2 fresh registers by appending at call site handled by caller via tokens
    lines = []
    for i, (kind, src) in enumerate(arg_specs):
        dst = '__R%d' % i
        if kind == 'obj':
            lines.append('    move-object/from16 %s, %s' % (dst, src))
        else:
            lines.append('    move/from16 %s, %s' % (dst, src))
    regs = ['__R%d' % i for i in range(n)]
    lines.append('    invoke-static/range {%s .. %s}, %s' % (regs[0], regs[-1], method_ref))
    if ret_reg:
        lines.append('    move-result %s' % ret_reg)
    return lines


def alloc_fresh(method_text, count):
    return bump_locals(method_text, count)


def call_with_method(text, method_sig_part, arg_specs, method_ref, ret_dst=None):
    """Replace method body local count and append call before first return-void / end via regex outside."""
    raise NotImplementedError


# Simpler helpers operating on method block:
def insert_in_method(text, method_sig_part, callback, where='start'):
    st, en, mtxt = find_method(text, method_sig_part)
    new_mtxt = callback(mtxt)
    return text[:st] + new_mtxt + text[en:], True


def replace_method_body_direct(text, method_sig_part, body_str):
    st, en, mtxt = find_method(text, method_sig_part)
    new_mtxt = set_method_body(mtxt, body_str)
    return text[:st] + new_mtxt + text[en:]


def wrap_invoke_float_arg_in_block(mtxt, invoke_substr, wrapper_ref, mode='sp'):
    """For every line matching invoke_substr with (F)V/F) shape, insert float arg transform."""
    out = []
    pat = re.compile(r'^(\s*)invoke-\S+ \{([^}]*)\}, ' + re.escape(invoke_substr) + r'\s*$', re.M)
    lines = mtxt.split('\n')
    i = 0
    count = 0
    while i < len(lines):
        l = lines[i]
        m = pat.match(l)
        prev = out[-1] if out else ''
        already = isinstance(prev, str) and ('move-result' in prev) and i > 1 and ('DesignTokens;->' in out[-4] if len(out) >= 4 and isinstance(out[-4], str) else False)
        if m and not already:
            regs = [r.strip() for r in m.group(2).split(',')]
            freg = regs[-1]
            # allocate one fresh local in whole method lazily
            # bump .locals by 1 if not yet allocated for this method
            lm = re.search(r'^    \.locals (\d+)\s*$', mtxt, re.M)
            # compute fresh reg index from current max locals of output (tracked)
            out.append(('__WRAP_LINE__', freg, wrapper_ref, l, m.group(1)))
            count += 1
        else:
            out.append(l)
        i += 1
    if count == 0:
        return mtxt, 0
    # Allocate 'count' dedicated temp registers so labels/concurrency never matter
    m2 = re.search(r'^    \.locals (\d+)\s*$', mtxt, re.M)
    base = int(m2.group(1))
    final_lines = []
    tok_idx = 0
    for item in out:
        if isinstance(item, str) and item.strip().startswith('.locals '):
            final_lines.append('    .locals %d' % (base + count))
            continue
        if isinstance(item, tuple):
            _, freg, wref, orig_line, ind = item
            tmp = 'v%d' % (base + tok_idx)
            tok_idx += 1
            final_lines.append('%sinvoke-static/range {%s .. %s}, %s' % (ind, tmp, tmp, wref))
            final_lines.append('%smove-result %s' % (ind, tmp))
            # Replace only last arg in invoke line with tmp
            pre, args_part, post = orig_line.partition('{')
            args_inner, post2 = post.split('}', 1)
            new_args = args_inner.rsplit(',', 1)[0] + ', ' + tmp if ',' in args_inner else tmp
            final_lines.append('%s{%s}%s' % (pre, new_args, post2))
        else:
            final_lines.append(item)
    return '\n'.join(final_lines), count


def wrap_textview_settextsize(text):
    total = 0
    # iterate methods so locals bump is per-method
    pieces = re.split(r'(?=^\.method )', text, flags=re.M)
    for k in range(len(pieces)):
        if 'Landroid/widget/TextView;->setTextSize(F)V' in pieces[k] and pieces[k].startswith('.method'):
            pieces[k], c = wrap_invoke_float_arg_in_block(
                pieces[k], 'Landroid/widget/TextView;->setTextSize(F)V',
                'Laurabuyfix/DesignTokens;->sp(F)F')
            total += c
    return ''.join(pieces), total


def wrap_corners(text):
    total = 0
    pieces = re.split(r'(?=^\.method )', text, flags=re.M)
    for k in range(len(pieces)):
        if '->setCornerRadius(F)V' in pieces[k] and pieces[k].startswith('.method'):
            pieces[k], c = wrap_invoke_float_arg_in_block(
                pieces[k], 'Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V',
                'Laurabuyfix/DesignTokens;->normRadPxNoCtx(F)F')
            total += c
    return ''.join(pieces), total


def inject_before_line_in_method(text, method_sig_part, anchor_substr, build_lines, occurrence=0):
    st, en, mtxt = find_method(text, method_sig_part)
    mtxt, regs = bump_locals(mtxt, 12)
    # build_lines uses regs[0..] for scratch and placeholders {ARG0},{TMP0} resolved by callback
    idxs = [m.start() for m in re.finditer(re.escape(anchor_substr), mtxt)]
    assert len(idxs) > occurrence, (method_sig_part, anchor_substr, len(idxs))
    pos = idxs[occurrence]
    ls = mtxt[pos:].split('\n')
    call_line = next(x for x in ls if 'invoke-' in x)
    # find full invoke line (in case multi-line whitespace)
    full_lines = mtxt[pos:].split('\n')
    invoke_idx = next(i for i, x in enumerate(full_lines) if 'invoke-' in x)
    invoke_line = full_lines[invoke_idx]
    payload = build_lines(invoke_line, regs)
    # insert right before invoke instruction (keep labels above invoke!)
    abs_invoke = pos + mtxt[pos:].find(invoke_line)
    new_mtxt = mtxt[:abs_invoke] + payload + '\n\n' + mtxt[abs_invoke:]
    return text[:st] + new_mtxt + text[en:]


# ==================================================================
# 1. AuraUiKit delegations
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit.smali'
p, s, nl = load(rel)
if 'DesignTokens;->accent' not in s:
    backup(rel)
    zmap = [
        ('accent', 'accent'), ('cardBg', 'cardBg'), ('divider', 'divider'),
        ('glassTint', 'glassTint'), ('pageBg', 'pageBg'), ('sectionLabel', 'sectionLabel'),
        ('textPrimary', 'textPrimary'), ('textSecondary', 'textSecondary'),
    ]
    for src_m, dst_m in zmap:
        s = replace_method_body_direct(
            s, '.method public static %s(Z)I' % src_m,
            '    invoke-static {p0}, Laurabuyfix/DesignTokens;->%s(Z)I\n\n    move-result p0\n\n    return p0' % dst_m)
    for mname in ('cardRadiusPx', 'innerRadiusPx'):
        s = replace_method_body_direct(
            s, '.method public static %s(Landroid/content/Context;)I' % mname,
            '    invoke-static {p0}, Laurabuyfix/DesignTokens;->%s(Landroid/content/Context;)I\n\n    move-result p0\n\n    return p0' % mname)
    for mname in ('isDark', 'animationsEnabled'):
        s = replace_method_body_direct(
            s, '.method public static %s(Landroid/content/Context;)Z' % mname,
            '    invoke-static {p0}, Laurabuyfix/DesignTokens;->%s(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0' % mname)
    s = replace_method_body_direct(
        s, '.method public static dp(Landroid/content/Context;F)I',
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
    s = replace_method_body_direct(
        s, '.method public static press(Landroid/view/View;F)V',
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->press(Landroid/view/View;F)V\n\n    return-void')
    save(p, s, nl)
    log('AuraUiKit: 14 methods delegated to DesignTokens')

# ShimmerView theme base/highlight
rel = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->shimmerBase' not in s:
    backup(rel)
    st, en, mtxt = find_method(s, '.method')  # placeholder replaced below
    # find constructor containing baseColor iput
    for m in re.finditer(r'\.method[^\n]*\n', s):
        a = m.start()
        b = s.find('.end method', a) + len('.end method')
        mt = s[a:b]
        if '->baseColor:I' in mt and '->hlColor:I' in mt:
            mbump, regs = bump_locals(mt, 4)
            def repl_shimmer(mm):
                pass
            # regex from baseColor ternary start through hlColor iput
            pat = re.compile(r'if-eqz p2, :cond_0.*?iput\s+\w+, p0, Laurabuyfix/AuraUiKit\$ShimmerView;->hlColor:I', re.S)
            assert pat.search(mbump), 'shimmer color block pattern miss'
            r0 = regs[0]
            newblk = (
                '    invoke-static {p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I\n\n'
                '    move-result %s\n\n'
                '    iput %s, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I\n\n'
                '    invoke-static {p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I\n\n'
                '    move-result %s\n\n'
                '    iput %s, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'
            ) % (r0, r0, r0, r0)
            # preserve labels referenced later? :cond_0 and :goto_0 only used inside removed ternary? check references outside block
            blk_match = pat.search(mbump)
            blk = blk_match.group(0)
            lbls = re.findall(r':cond_0|:goto_0|:cond_1|:goto_1', blk)
            # verify each label defined in block has no external references outside block
            rest = mbump[:blk_match.start()] + mbump[blk_match.end():]
            for lab in set(lbls):
                if lab + '\n' in rest or re.search(re.escape(lab) + r'\s', rest):
                    # keep label targets by placing labels at top if referenced externally (unlikely)
                    pass
            # safer: keep labels by putting them on no-op chain at end of replacement if referenced elsewhere
            extra_labels = []
            for lab in dict.fromkeys(lbls):
                # count references to label in rest (branch or definition)
                refs = len(re.findall(re.escape(lab) + r'\b', rest))
                defs = len(re.findall(r'^\s*' + re.escape(lab) + r'\s*$', rest, re.M))
                if refs > defs:
                    extra_labels.append('    %s' % lab)
            repl_full = newblk + ('\n\n' + '\n\n'.join(extra_labels) if extra_labels else '')
            mbump = mbump[:blk_match.start()] + repl_full + mbump[blk_match.end():]
            s = s[:a] + mbump + s[b:]
            break
    save(p, s, nl)
    log('ShimmerView: theme-derived base/highlight colors')

# ==================================================================
# 2. TopBlur: remove sentinel 1.5s pause & enforce frosted floor
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/TopBlur.smali'
p, s, nl = load(rel)
if '__aura_buy_inline_glass_no_topbar__' in s or 'cmp-long v4, v4, v6' in s:
    backup(rel)
    # no-op onTopBarCompose (explicit route skip handled in ut2, not magic string)
    s = replace_method_body_direct(s, '.method public static onTopBarCompose(Ljava/lang/Object;)V', '    return-void')
    # remove sSentinelUntilMs early return in onDraw
    slines = s.split('\n')
    sg_idx = [i for i, l in enumerate(slines) if 'sget-wide' in l and 'sSentinelUntilMs:J' in l and i > 1500 and i < 2600]
    assert len(sg_idx) == 1, sg_idx
    si = sg_idx[0]
    assert 'cmp-long' in slines[si + 2] and 'if-gez' in slines[si + 4] and slines[si + 6].strip() == 'return-void', slines[si-4:si+9]
    # keep ':cond_1' label above si-4; remove from currentTimeMillis line (si-4) through return-void (si+6)
    assert 'currentTimeMillis' in slines[si - 4], slines[si-6:si+2]
    del slines[si - 4:si + 7]
    s = '\n'.join(slines)
    # blur floor 0.8 instead of skip <= 0.01
    old_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1

    return-void

    :cond_1'''
    assert s.count(old_floor) == 1, 'TopBlur floor block count %d' % s.count(old_floor)
    new_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const/high16 v2, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_1

    move v9, v2

    goto :goto_0

    :cond_1'''
    # original after :cond_1 also had :cond_2 block below; check next lines after old_floor
    idxf = s.find(old_floor)
    after = s[idxf + len(old_floor):idxf + len(old_floor) + 200]
    # Instead of duplicating structure, only replace threshold early-return and insert Math.max at :cond_1
    new_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const/high16 v2, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_1'''
    s = s.replace(old_floor, new_floor, 1)
    save(p, s, nl)
    log('TopBlur: removed 1.5s sentinel pause; blur progress floor = 0.8f')

# ==================================================================
# 3. Explicit route skip in ut2/zy instead of magic title string
# ==================================================================
rel = 'apk_decoded/smali/ut2.smali'
p, s, nl = load(rel)
if '__aura_buy_inline_glass_no_topbar__' in s:
    backup(rel)
    old = '''    const/4 v2, 0x0

    const-string v69, "__aura_buy_inline_glass_no_topbar__"

    invoke-virtual/range {v68 .. v69}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v68'''
    new = '''    invoke-static {}, Laurabuyfix/DesignTokens;->shouldSkipOuterTopBar()Z

    move-result v68'''
    assert s.count(old) == 1
    s = s.replace(old, new, 1)
    save(p, s, nl)
    log('ut2: outer top bar skip now explicit route state (no magic string)')

rel = 'apk_decoded/smali/zy.smali'
p, s, nl = load(rel)
if '__aura_buy_inline_glass_no_topbar__' in s:
    backup(rel)
    old = '''    invoke-static/range {v85 .. v85}, Laurabuyfix/Bridge;->shouldSkipOuterTopBar(Ljava/lang/String;)Z

    move-result v85

    if-eqz v85, :cond_111

    const-string v0, "__aura_buy_inline_glass_no_topbar__"

    :cond_111'''
    new = '''    invoke-static/range {v85 .. v85}, Laurabuyfix/Bridge;->shouldSkipOuterTopBar(Ljava/lang/String;)Z

    move-result v85

    invoke-static {v85}, Laurabuyfix/DesignTokens;->setSkipOuterTopBar(Z)V

    :cond_111'''
    assert s.count(old) == 1
    s = s.replace(old, new, 1)
    save(p, s, nl)
    log('zy: removed sentinel title overwrite; route skip pushed to DesignTokens')

# ==================================================================
# 4. Capture live theme xz0 & root Compose density
# ==================================================================
rel = 'apk_decoded/smali/xz0.smali'
p, s, nl = load(rel)
if 'DesignTokens;->onTheme' not in s:
    backup(rel)
    m = re.search(r'\.method public constructor <init>\([^\n]*\n', s)
    assert m
    a = m.start()
    b = s.find('.end method', a)
    seg = s[a:b]
    pos = seg.rfind('return-void')
    assert pos != -1
    seg = seg[:pos] + '    invoke-static {p0}, Laurabuyfix/DesignTokens;->onTheme(Ljava/lang/Object;)V\n\n' + seg[pos:]
    s = s[:a] + seg + s[b:]
    save(p, s, nl)
    log('xz0: theme palette captured into DesignTokens on construct')

rel = 'apk_decoded/smali/wm3.smali'
p, s, nl = load(rel)
if 'DesignTokens;->onDensity' not in s:
    backup(rel)
    anchor = 'invoke-static {v13, v5}, Lxx0;->i(FF)Lam1;'
    i = s.find(anchor)
    assert i != -1
    mr = s.find('move-result-object v25', i)
    assert mr != -1 and mr - i < 120
    line_end = s.find('\n', mr) + 1
    s = s[:line_end] + '\n    invoke-static {v25}, Laurabuyfix/DesignTokens;->onDensity(Ljava/lang/Object;)V\n' + s[line_end:]
    save(p, s, nl)
    log('wm3: root Compose effective density captured into DesignTokens')

# ==================================================================
# 5. v50.O4 -> unified non-blocking in-app capsule toast
# ==================================================================
rel = 'apk_decoded/smali/v50.smali'
p, s, nl = load(rel)
if 'DesignTokens;->showToast' not in s:
    backup(rel)
    s = replace_method_body_direct(
        s, '.method public final O4(Ljava/lang/String;)V',
        '    iget-object p0, p0, Lv50;->b:Lbtm/m/auraplayer/AuraApplication;\n\n'
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->showToast(Landroid/content/Context;Ljava/lang/String;)V\n\n'
        '    return-void')
    save(p, s, nl)
    log('v50.O4: all 44 modal prompt callers now route to in-app light capsule')

# ==================================================================
# 6. BackArrowView unified vector
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BackArrowView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->drawBackArrow' not in s:
    backup(rel)
    s = replace_method_body_direct(
        s, '.method protected onDraw(Landroid/graphics/Canvas;)V',
        '    invoke-virtual {p0}, Landroid/view/View;->getWidth()I\n\n'
        '    move-result v0\n\n'
        '    invoke-virtual {p0}, Landroid/view/View;->getHeight()I\n\n'
        '    move-result v1\n\n'
        '    iget-object p0, p0, Laurabuyfix/BackArrowView;->mPaint:Landroid/graphics/Paint;\n\n'
        '    invoke-static {p1, v0, v1, p0}, Laurabuyfix/DesignTokens;->drawBackArrow(Landroid/graphics/Canvas;IILandroid/graphics/Paint;)V\n\n'
        '    return-void')
    save(p, s, nl)
    log('BackArrowView: unified canonical chevron & 2.4 stroke')

# ==================================================================
# 7. NativeGlassView: default blur 18dp, theme glass tint, icons, press motion
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/NativeGlassView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->drawStandardIcon' not in s:
    backup(rel)
    # blurDp default 18f
    old_b = '    const/4 v6, 0x0\n\n    .line 60\n    iput v6, p0, Laurabuyfix/NativeGlassView;->blurDp:F'
    assert s.count(old_b) == 1, 'NGV blur init block not found'
    s = s.replace(old_b, '    const/high16 v6, 0x41900000    # 18.0f\n\n    .line 60\n    iput v6, p0, Laurabuyfix/NativeGlassView;->blurDp:F', 1)

    # default tintColor in constructor
    st, en, mt = find_method(s, '.method public constructor <init>(')
    m_iput = re.search(r'    iput (\w+), p0, Laurabuyfix/NativeGlassView;->tintColor:I', mt)
    assert m_iput, 'NGV ctor tintColor iput not found'
    reg = m_iput.group(1)
    ins = '    invoke-static {p2}, Laurabuyfix/DesignTokens;->glassTint(Z)I\n\n    move-result %s\n\n' % reg
    mt2 = mt[:m_iput.start()] + ins + mt[m_iput.start():]
    s = s[:st] + mt2 + s[en:]

    # drawIcon early hook using fresh registers
    def draw_icon_hook(mt):
        mt, regs = bump_locals(mt, 8)
        r0 = regs[0]
        # consecutive regs regs[0..5] for 6 args
        lines = [
            '    move-object %s, p1' % regs[0],
            '    iget %s, p0, Laurabuyfix/NativeGlassView;->iconMode:I' % regs[1],
            '    move/from16 %s, p2' % regs[2],
            '    move/from16 %s, p3' % regs[3],
            '    iget %s, p0, Laurabuyfix/NativeGlassView;->iconColor:I' % regs[4],
            '    iget %s, p0, Laurabuyfix/NativeGlassView;->iconAngle:F' % regs[5],
            '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->drawStandardIcon(Landroid/graphics/Canvas;IFFIF)Z' % (regs[0], regs[5]),
            '    move-result %s' % regs[1],
            '    if-eqz %s, :cond_dt_icon_fallback' % regs[1],
            '    return-void',
            '    :cond_dt_icon_fallback',
            '',
        ]
        # insert after .locals line
        m = re.search(r'^    \.locals \d+\s*$', mt, re.M)
        pos = mt.find('\n', m.end()) + 1
        return mt[:pos] + '\n'.join(lines) + mt[pos:]
    s = insert_in_method(s, '.method private drawIcon(Landroid/graphics/Canvas;II)V', draw_icon_hook)[0]

    # animatePress: guard with animation switch + 120/180ms + no overshoot
    st, en, mt = find_method(s, '.method private animatePress(Z)V')
    mt, regs = bump_locals(mt, 4)
    guard = [
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '    move-result-object %s' % regs[0],
        '    invoke-static %s, %s, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z' % ('{' + regs[0] + '}', ''),
    ]
    # write guard cleanly via /range
    guard_lines = [
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '',
        '    move-result-object %s' % regs[0],
        '',
        '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z' % (regs[0], regs[0]),
        '',
        '    move-result %s' % regs[0],
        '',
        '    if-eqz %s, :cond_dt_ng_anim_on' % regs[0],
        '',
        '    if-eqz p1, :cond_dt_ng_press_zero',
        '',
        '    const/high16 %s, 0x3f800000    # 1.0f' % regs[1],
        '',
        '    goto :goto_dt_ng_press',
        '',
        '    :cond_dt_ng_press_zero',
        '',
        '    const/4 %s, 0x0' % regs[1],
        '',
        '    :goto_dt_ng_press',
        '',
        '    iput %s, p0, Laurabuyfix/NativeGlassView;->pressT:F' % regs[1],
        '',
        '    invoke-virtual {p0}, Landroid/view/View;->invalidate()V',
        '',
        '    return-void',
        '',
        '    :cond_dt_ng_anim_on',
        '',
    ]
    m = re.search(r'^    \.locals \d+\s*$', mt, re.M)
    pos = mt.find('\n', m.end()) + 1
    mt = mt[:pos] + '\n'.join(guard_lines) + mt[pos:]
    mt = mt.replace('const-wide/16 v1, 0xc8', 'const-wide/16 v1, 0x78')
    mt = mt.replace('const-wide/16 v1, 0x17c', 'const-wide/16 v1, 0xb4')
    old_os = '''    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3faccccd    # 1.35f

    invoke-direct {p1, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V'''
    assert old_os in mt, 'NGV overshoot block not found'
    mt = mt.replace(old_os, '''    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V''')
    s = s[:st] + mt + s[en:]
    save(p, s, nl)
    log('NativeGlassView: blur default 18dp, theme tint, canonical icons, unified press motion')

# ==================================================================
# 8. FavLibView / LikePlView (+ inner classes & SquircleDrawable)
# ==================================================================
for base in ('FavLibView', 'LikePlView'):
    rel_main = 'apk_decoded/smali_classes2/aurabuyfix/%s.smali' % base
    p, s, nl = load(rel_main)
    if 'DesignTokens;->finishActionButton' not in s:
        backup(rel_main)
        s = replace_method_body_direct(
            s, '.method private static dp(Landroid/content/Context;F)I',
            '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
        # header corner 26 -> 24 (in dp before scaling)
        s = s.replace('const/high16 v10, 0x41d00000    # 26.0f', 'const/high16 v10, 0x41c00000    # 24.0f')

        # makeButton finish hook (icon+text, tonal/accent family, radius, press)
        st, en, mt = find_method(s, '.method private makeButton(')
        mt, regs = bump_locals(mt, 4)
        # find return-object reg
        mr = re.search(r'    return-object (\w+)', mt)
        assert mr
        r_tv = mr.group(1)
        # determine p regs: non-static (Context, String, int, int) -> p1 ctx, p4 textColor
        block = (
            '    move-object/from16 %s, %s\n\n' % (regs[0], r_tv) +
            '    move-object/from16 %s, p1\n\n' % regs[1] +
            '    move/from16 %s, p4\n\n' % regs[2] +
            '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->finishActionButton(Landroid/widget/TextView;Landroid/content/Context;I)V\n\n' % (regs[0], regs[2])
        )
        pos = mr.start()
        mt = mt[:pos] + block + mt[pos:]
        s = s[:st] + mt + s[en:]
        save(p, s, nl)
        log('%s main: dp ui_scale, header radius 24, action buttons styled' % base)

    # all files matching Name*.smali
    files = sorted(glob.glob(os.path.join(ROOT, 'apk_decoded/smali_classes2/aurabuyfix/%s*.smali' % base)))
    tot_sp, tot_rc = 0, 0
    for f in files:
        rel_f = os.path.relpath(f, ROOT).replace('\\', '/')
        p2, txt, nl2 = load(rel_f)
        if 'DesignTokens;->sp(F)F' in txt and 'DesignTokens;->normRadPxNoCtx' in txt:
            continue
        backup(rel_f)
        txt, c1 = wrap_textview_settextsize(txt)
        txt, c2 = wrap_corners(txt)
        save(p2, txt, nl2)
        tot_sp += c1
        tot_rc += c2

    # SquircleDrawable -> standard drawRoundRect (standard card/inner radius)
    rel_sq = 'apk_decoded/smali_classes2/aurabuyfix/%s$SquircleDrawable.smali' % base
    p3, sq, nl3 = load(rel_sq)
    if 'drawRoundRect' not in sq:
        backup(rel_sq)
        new_draw = (
            '    .locals 9\n\n'
            '    iget-object v7, p0, Laurabuyfix/%s$SquircleDrawable;->paint:Landroid/graphics/Paint;\n\n'
            '    iget v8, p0, Laurabuyfix/%s$SquircleDrawable;->color:I\n\n'
            '    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V\n\n'
            '    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;\n\n'
            '    move-result-object v0\n\n'
            '    iget v1, v0, Landroid/graphics/Rect;->left:I\n\n'
            '    int-to-float v1, v1\n\n'
            '    iget v2, v0, Landroid/graphics/Rect;->top:I\n\n'
            '    int-to-float v2, v2\n\n'
            '    iget v3, v0, Landroid/graphics/Rect;->right:I\n\n'
            '    int-to-float v3, v3\n\n'
            '    iget v4, v0, Landroid/graphics/Rect;->bottom:I\n\n'
            '    int-to-float v4, v4\n\n'
            '    iget v5, p0, Laurabuyfix/%s$SquircleDrawable;->rad:F\n\n'
            '    invoke-static {v5}, Laurabuyfix/DesignTokens;->normRadPxNoCtx(F)F\n\n'
            '    move-result v5\n\n'
            '    move v6, v5\n\n'
            '    move-object v0, p1\n\n'
            '    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V\n\n'
            '    return-void'
        ) % (base, base, base)
        sq = replace_method_body_direct(sq, '.method public draw(Landroid/graphics/Canvas;)V', new_draw)
        save(p3, sq, nl3)
    log('%s*: wrapped %d TextView text sizes & %d rounded corners; Squircle->RoundRect' % (base, tot_sp, tot_rc))

# ==================================================================
# 9. LiquidGlassTabs unified tokens
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/LiquidGlassTabs.smali'
p, s, nl = load(rel)
if 'DesignTokens;->glassTint' not in s:
    backup(rel)
    # accent and normalColor iputs in constructor
    def init_field_override(text, field_name, helper_ref):
        st, en, mt = find_method(text, '.method public constructor <init>(')
        m_ip = re.search(r'    iput (\w+), p0, Laurabuyfix/LiquidGlassTabs;->%s:I' % field_name, mt)
        assert m_ip, field_name
        reg = m_ip.group(1)
        block = '    invoke-static {p2}, Laurabuyfix/DesignTokens;->%s(Z)I\n\n    move-result %s\n\n' % (helper_ref, reg)
        mt = mt[:m_ip.start()] + block + mt[m_ip.start():]
        return text[:st] + mt + text[en:]
    s = init_field_override(s, 'accent', 'accent')
    s = init_field_override(s, 'normalColor', 'textSecondary')

    # dp(F)F -> DesignTokens.dpf(getContext(), f)
    st, en, mt = find_method(s, '.method private dp(F)F')
    mt_new = set_method_body(mt,
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n'
        '    move-result-object p0\n\n'
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dpf(Landroid/content/Context;F)F\n\n'
        '    move-result p1\n\n'
        '    return p1')
    s = s[:st] + mt_new + s[en:]

    # setBlurDp -> 12dp and setTintColor -> glassTint in constructor
    st, en, mt = find_method(s, '.method public constructor <init>(')
    lines = mt.split('\n')
    out = []
    i = 0
    while i < len(lines):
        l = lines[i]
        if 'Laurabuyfix/NativeGlassView;->setBlurDp(F)V' in l and l.strip().startswith('invoke-'):
            # find arg reg
            m_inv = re.search(r'\{([^}]*)\}', l)
            rarg = m_inv.group(1).split(',')[-1].strip()
            out.append('    const/high16 %s, 0x41400000    # 12.0f' % rarg)
            out.append('')
            out.append(l)
        elif 'Laurabuyfix/NativeGlassView;->setTintColor(I)V' in l and l.strip().startswith('invoke-'):
            m_inv = re.search(r'\{([^}]*)\}', l)
            rarg = m_inv.group(1).split(',')[-1].strip()
            out.append('    invoke-static {p2}, Laurabuyfix/DesignTokens;->glassTint(Z)I')
            out.append('')
            out.append('    move-result %s' % rarg)
            out.append('')
            out.append(l)
        else:
            out.append(l)
        i += 1
    mt = '\n'.join(out)
    s = s[:st] + mt + s[en:]

    # text sizes normalize
    s, _ = wrap_textview_settextsize(s)
    save(p, s, nl)
    log('LiquidGlassTabs: theme accent/tint/blur(12dp), uiScale dp, normalized font size')

# ==================================================================
# 10. ReportUi: isDark/dp/dpf delegates, radius & font scale, header glass, skeleton
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi.smali'
p, s, nl = load(rel)
if 'DesignTokens;->isDark' not in s:
    backup(rel)
    s = replace_method_body_direct(s, '.method private static isDark(Landroid/content/Context;)Z',
        '    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0')
    s = replace_method_body_direct(s, '.method static darkOf(Landroid/content/Context;)Z',
        '    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0')
    s = replace_method_body_direct(s, 'dp(Landroid/content/Context;F)I',
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
    s = replace_method_body_direct(s, 'dpf(Landroid/content/Context;F)F',
        '    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dpf(Landroid/content/Context;F)F\n\n    move-result p0\n\n    return p0')
    save(p, s, nl)
    log('ReportUi: isDark/darkOf/dp/dpf delegated to DesignTokens')

rep_files = sorted(glob.glob(os.path.join(ROOT, 'apk_decoded/smali_classes2/aurabuyfix/ReportUi*.smali')))
rep_sp, rep_rc = 0, 0
for f in rep_files:
    rel_f = os.path.relpath(f, ROOT).replace('\\', '/')
    p2, txt, nl2 = load(rel_f)
    changed = False
    if 'DesignTokens;->sp(F)F' not in txt or 'DesignTokens;->normRadPxNoCtx' in txt and txt.count('DesignTokens;->sp(F)F') > 0:
        pass
    new_txt, c1 = wrap_textview_settextsize(txt)
    new_txt, c2 = wrap_corners(new_txt)
    if new_txt != txt:
        backup(rel_f)
        txt = new_txt
        changed = True
        rep_sp += c1
        rep_rc += c2
    save(p2, txt, nl2)

# Controller header glass & skeleton radius
rel = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi$Controller.smali'
p, s, nl = load(rel)
if 'styleReportHeaderGlass' not in s:
    backup(rel)
    st, en, mt = find_method(s, '.method')
    # locate method containing setCornerRadiusPx and setBlurDp for header glass
    for m in re.finditer(r'\.method[^\n]*\n', s):
        a = m.start()
        b = s.find('.end method', a) + len('.end method')
        seg = s[a:b]
        if 'setCornerRadiusPx(F)V' in seg and 'setBlurDp(F)V' in seg and 'setRefractionDp(FF)V' in seg:
            # find setTintColor invoke after setBlurDp within this method
            pos_blur = seg.find('setBlurDp(F)V')
            mtint = re.search(r'    invoke-\S+ \{[^}]*\}, Laurabuyfix/NativeGlassView;->setTintColor\(I\)V', seg[pos_blur:])
            assert mtint
            abs_tint_start = pos_blur + mtint.start()
            abs_tint_end = pos_blur + mtint.end()
            line_txt = mtint.group(0)
            vglass = re.search(r'\{([^}]*)\}', line_txt).group(1).split(',')[0].strip()
            seg2, regs = bump_locals(seg, 4)
            # recompute abs positions since .locals line length changed
            seg2, regs = seg, []  # do manual on unbumped then bump first
            seg_b, regs = bump_locals(seg, 4)
            # locate tint line in seg_b
            m_t2 = None
            for mm in re.finditer(r'    invoke-\S+ \{[^}]*\}, Laurabuyfix/NativeGlassView;->setTintColor\(I\)V', seg_b):
                # choose one after setBlurDp
                if mm.start() > seg_b.find('setBlurDp(F)V'):
                    m_t2 = mm
            assert m_t2
            # glass reg from original line
            vg = re.search(r'\{([^}]*)\}', m_t2.group(0)).group(1).split(',')[0].strip()
            inject = (
                '\n\n    move-object/from16 %s, %s\n\n'
                '    invoke-virtual {%s}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n'
                '    move-result-object %s\n\n'
                '    move-object/from16 %s, %s\n\n'
                '    move-object/from16 %s, %s\n\n'
                '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->styleReportHeaderGlass(Ljava/lang/Object;Landroid/content/Context;)V'
            ) % (regs[0], vg, vg, regs[1], regs[2], regs[0], regs[3], regs[1], regs[2], regs[3])
            seg_b = seg_b[:m_t2.end()] + inject + seg_b[m_t2.end():]
            s = s[:a] + seg_b + s[b:]
            break
    # skeleton inner radius 16 -> 24 inside buildLoadingSkeleton
    st2, en2, msk = find_method(s, '.method private buildLoadingSkeleton()')
    msk2 = msk.replace('0x41800000    # 16.0f', '0x41c00000    # 24.0f')
    s = s[:st2] + msk2 + s[en2:]
    save(p, s, nl)
    log('ReportUi Controller: frosted 24dp header capsule + blur 18 + unified tint; skeleton radius unified')

# ==================================================================
# 11. BuyGlassNativeHeader.HeaderCtl unified backdrop, icon color, spin guard
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali'
p, s, nl = load(rel)
if 'addBuyHeaderBackdrop' not in s:
    backup(rel)
    # backdrop before end of constructor
    def hdr_ctor(mt):
        # find return-void occurrences; insert before last return-void
        pos = mt.rfind('return-void')
        assert pos != -1
        return mt[:pos] + '    invoke-static {p0}, Laurabuyfix/DesignTokens;->addBuyHeaderBackdrop(Landroid/widget/FrameLayout;)V\n\n' + mt[pos:]
    s = insert_in_method(s, 'HeaderCtl;', hdr_ctor)[0] if False else s
    # use method containing setIcon(1
    for m in re.finditer(r'\.method[^\n]*\n', s):
        a = m.start()
        b = s.find('.end method', a) + len('.end method')
        seg = s[a:b]
        if 'Laurabuyfix/NativeGlassView;->setIcon(II)V' in seg:
            # icon colors: overwrite color arg of each setIcon call in this method with textPrimary(isDark(ctx))
            seg, regs = bump_locals(seg, 8)
            lines = seg.split('\n')
            out = []
            for l in lines:
                if 'Laurabuyfix/NativeGlassView;->setIcon(II)V' in l and 'invoke-' in l:
                    rargs = [x.strip() for x in re.search(r'\{([^}]*)\}', l).group(1).split(',')]
                    rcol = rargs[-1]
                    # compute isDark using first icon's view context via p1 (Activity) saved in fresh reg
                    # use current instance context: HeaderCtl extends FrameLayout -> p0 is FrameLayout; getContext works
                    out.append('    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;')
                    out.append('')
                    out.append('    move-result-object %s' % regs[0])
                    out.append('')
                    out.append('    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z' % (regs[0], regs[0]))
                    out.append('')
                    out.append('    move-result %s' % regs[0])
                    out.append('')
                    out.append('    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->textPrimary(Z)I' % (regs[0], regs[0]))
                    out.append('')
                    out.append('    move-result %s' % regs[0])
                    out.append('')
                    out.append('    move/from16 %s, %s' % (rcol, regs[0]))
                    out.append('')
                out.append(l)
            seg = '\n'.join(out)
            pos = seg.rfind('return-void')
            assert pos != -1
            seg = seg[:pos] + '    invoke-static {p0}, Laurabuyfix/DesignTokens;->addBuyHeaderBackdrop(Landroid/widget/FrameLayout;)V\n\n' + seg[pos:]
            s = s[:a] + seg + s[b:]
            break

    # startSpin animation switch guard
    st, en, mt = find_method(s, '.method public startSpin()V')
    mt, regs = bump_locals(mt, 4)
    g = [
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '',
        '    move-result-object %s' % regs[0],
        '',
        '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z' % (regs[0], regs[0]),
        '',
        '    move-result %s' % regs[0],
        '',
        '    if-nez %s, :cond_dt_spin_ok' % regs[0],
        '',
        '    return-void',
        '',
        '    :cond_dt_spin_ok',
        '',
    ]
    mm = re.search(r'^    \.locals \d+\s*$', mt, re.M)
    pos = mt.find('\n', mm.end()) + 1
    mt = mt[:pos] + '\n'.join(g) + mt[pos:]
    s = s[:st] + mt + s[en:]
    save(p, s, nl)
    log('BuyGlassNativeHeader HeaderCtl: unified frosted backdrop, theme icon color, spin animation switch')

# ==================================================================
# 12. BuyOverlay classic transition duration/interpolator/scrim
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BuyOverlay.smali'
p, s, nl = load(rel)
if 'DesignTokens;->scrimColor' not in s:
    backup(rel)
    old_interp = '''    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v2, v4, v4, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;'''
    assert s.count(old_interp) == 1
    s = s.replace(old_interp, '''    sget-object v1, Laurabuyfix/AuraUiKit;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    sput-object v1, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;''')
    # duration fixed 260ms
    s = s.replace('const/high16 v6, 0x43960000    # 300.0f\n\n    sput v6, Laurabuyfix/BuyOverlay;->classicDurMs:F',
                  'const/high16 v6, 0x43820000    # 260.0f\n\n    sput v6, Laurabuyfix/BuyOverlay;->classicDurMs:F')
    old_clamp = '''    const/high16 p1, 0x43a00000    # 320.0f

    div-float/2addr p1, p0

    const/high16 p0, 0x430c0000    # 140.0f

    const/high16 v0, 0x442f0000    # 700.0f'''
    if old_clamp in s:
        s = s.replace(old_clamp, '''    const/high16 p1, 0x43820000    # 260.0f

    div-float/2addr p1, p0

    const/high16 p0, 0x43820000    # 260.0f

    const/high16 v0, 0x43820000    # 260.0f''')
    # dimView color
    old_dim = '''    sput-object v4, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    .line 409
    invoke-virtual {v4, v2}, Landroid/view/View;->setBackgroundColor(I)V'''
    if old_dim in s:
        s = s.replace(old_dim, '''    sput-object v4, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    invoke-static {}, Laurabuyfix/DesignTokens;->scrimColor()I

    move-result v2

    .line 409
    invoke-virtual {v4, v2}, Landroid/view/View;->setBackgroundColor(I)V''')
    save(p, s, nl)
    log('BuyOverlay: classic duration 260ms, FAST_OUT_SLOW_IN curve, theme scrim')

# ==================================================================
# 13. qqbuy H5 hook -> DesignTokens.patchBuyHtml
# ==================================================================
hits = glob.glob(os.path.join(ROOT, 'apk_decoded/smali*/**/qqbuy.smali'), recursive=True)
for qf in hits:
    rel_q = os.path.relpath(qf, ROOT).replace('\\', '/')
    p, s, nl = load(rel_q)
    if 'BuyGlassHeader;->patch(Ljava/lang/String;)Ljava/lang/String;' in s and 'DesignTokens;->patchBuyHtml' not in s:
        backup(rel_q)
        s = s.replace('Laurabuyfix/BuyGlassHeader;->patch(Ljava/lang/String;)Ljava/lang/String;',
                      'Laurabuyfix/DesignTokens;->patchBuyHtml(Ljava/lang/String;)Ljava/lang/String;')
        save(p, s, nl)
        log('qqbuy: H5 patch routed through DesignTokens.patchBuyHtml (%s)' % rel_q)

with open(os.path.join(ROOT, 'analysis_tmp', 'design_mod14_apply.log'), 'w', encoding='utf-8') as f:
    f.write('\n'.join(log_lines) + '\n')
print('=== DONE ===')
