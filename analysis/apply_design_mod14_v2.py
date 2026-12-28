# -*- coding: utf-8 -*-
"""
mod14 v2: unify design language across native glass headers, cards, tabs, icons,
colors/dark mode, radii, text sizes, ui_scale, press motion, toast, loading and H5.
Only matches method headers in find_method. Uses /range for non-guaranteed registers.
Backs up originals into patch_backup/design_mod14/. Safe to re-run (marker-gated).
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
    print(msg, flush=True)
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
    for m in re.finditer(r'^\.method[^\n]*$', text, re.M):
        if sig_part in m.group(0):
            start = m.start()
            end = text.find('.end method', m.end())
            assert end != -1
            end += len('.end method')
            return start, end, text[start:end]
    raise AssertionError('method header not found: ' + sig_part)


def set_method_body(method_text, body_str):
    header = method_text.split('\n')[0]
    body = body_str.strip('\n')
    if not re.search(r'^\s*\.locals\b', body, re.M):
        vs = [int(x) for x in re.findall(r'\bv(\d+)\b', body)]
        n = (max(vs) + 1) if vs else 0
        body = '    .locals %d\n\n' % n + body
    return header + '\n' + body + '\n.end method'


def replace_body(text, sig_part, body_str):
    st, en, mt = find_method(text, sig_part)
    return text[:st] + set_method_body(mt, body_str) + text[en:]


def bump_locals(method_text, extra):
    m = re.search(r'^    \.locals (\d+)\s*$', method_text, re.M)
    assert m, method_text.split('\n')[0]
    old = int(m.group(1))
    out = method_text[:m.start()] + '    .locals %d' % (old + extra) + method_text[m.end():]
    return out, ['v%d' % (old + i) for i in range(extra)]


def insert_after_directive(mt, block):
    m = re.search(r'^    \.locals \d+\s*$', mt, re.M)
    pos = mt.find('\n', m.end()) + 1
    return mt[:pos] + block + '\n\n' + mt[pos:]


def wrap_static_helper(text, invoke_class_method, new_method_ref):
    """Pure in-place rewrite: invoke-virtual[/range] {same regs} -> invoke-static[/range] new_method_ref.
    new_method_ref must accept the exact same argument word count. Zero new registers."""
    pat = re.compile(r'^(\s*)invoke-virtual(/range)? (\{[^}]*\}), ' + re.escape(invoke_class_method) + r'\s*$', re.M)

    def repl(m):
        return '%sinvoke-static%s %s, %s' % (m.group(1), m.group(2) or '', m.group(3), new_method_ref)

    out, n = pat.subn(repl, text)
    return out, n


def wrap_textview_settextsize(text):
    total = 0
    pieces = re.split(r'(?=^\.method )', text, flags=re.M)
    for k in range(len(pieces)):
        if pieces[k].startswith('.method') and 'Landroid/widget/TextView;->setTextSize(F)V' in pieces[k]:
            pieces[k], c = wrap_static_helper(
                pieces[k], 'Landroid/widget/TextView;->setTextSize(F)V',
                'Laurabuyfix/DesignTokens;->setTextSizeScaled(Landroid/widget/TextView;F)V')
            total += c
    return ''.join(pieces), total


def wrap_corners(text):
    total = 0
    pieces = re.split(r'(?=^\.method )', text, flags=re.M)
    for k in range(len(pieces)):
        if pieces[k].startswith('.method') and '->setCornerRadius(F)V' in pieces[k]:
            pieces[k], c = wrap_static_helper(
                pieces[k], 'Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V',
                'Laurabuyfix/DesignTokens;->setCornerRadiusScaled(Landroid/graphics/drawable/GradientDrawable;F)V')
            total += c
    return ''.join(pieces), total


# ==================================================================
# 1. AuraUiKit delegations + ShimmerView theme colors
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit.smali'
p, s, nl = load(rel)
if 'DesignTokens;->accent' not in s:
    backup(rel)
    for mname in ('accent', 'cardBg', 'divider', 'glassTint', 'pageBg', 'sectionLabel', 'textPrimary', 'textSecondary'):
        s = replace_body(
            s, '.method public static %s(Z)I' % mname,
            '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->%s(Z)I\n\n    move-result p0\n\n    return p0' % mname)
    for mname in ('cardRadiusPx', 'innerRadiusPx'):
        s = replace_body(
            s, '.method public static %s(Landroid/content/Context;)I' % mname,
            '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->%s(Landroid/content/Context;)I\n\n    move-result p0\n\n    return p0' % mname)
    for mname in ('isDark', 'animationsEnabled'):
        s = replace_body(
            s, '.method public static %s(Landroid/content/Context;)Z' % mname,
            '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->%s(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0' % mname)
    s = replace_body(
        s, '.method public static dp(Landroid/content/Context;F)I',
        '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
    s = replace_body(
        s, '.method public static press(Landroid/view/View;F)V',
        '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->press(Landroid/view/View;F)V\n\n    return-void')
    save(p, s, nl)
    log('AuraUiKit: 14 methods delegated to DesignTokens')

rel = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->shimmerBase' not in s:
    backup(rel)
    for m in re.finditer(r'^\.method[^\n]*$', s, re.M):
        a = m.start()
        b = s.find('.end method', a) + len('.end method')
        mt = s[a:b]
        if '->baseColor:I' in mt and '->hlColor:I' in mt:
            mbump, regs = bump_locals(mt, 4)
            r0 = regs[0]  # old .locals = 3 -> v3 (<=15), safe for move-result
            assert int(r0[1:]) < 15
            pat = re.compile(r'if-eqz p2, :cond_0.*?iput\s+\w+, p0, Laurabuyfix/AuraUiKit\$ShimmerView;->hlColor:I', re.S)
            mm = pat.search(mbump)
            assert mm, 'shimmer color block miss'
            blk = mm.group(0)
            rest = mbump[:mm.start()] + mbump[mm.end():]
            newblk = (
                '    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I\n\n'
                '    move-result %s\n\n'
                '    iput %s, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I\n\n'
                '    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I\n\n'
                '    move-result %s\n\n'
                '    iput %s, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'
            ) % (r0, r0, r0, r0)
            extra_labels = []
            for lab in dict.fromkeys(re.findall(r':cond_\d+|:goto_\d+', blk)):
                defs = len(re.findall(r'^\s*' + re.escape(lab) + r'\s*$', rest, re.M))
                refs = len(re.findall(re.escape(lab) + r'\b', rest))
                if refs > defs:
                    extra_labels.append('    ' + lab)
            repl_full = newblk + ('\n\n' + '\n\n'.join(extra_labels) if extra_labels else '')
            mbump = mbump[:mm.start()] + repl_full + mbump[mm.end():]
            s = s[:a] + mbump + s[b:]
            break
    save(p, s, nl)
    log('ShimmerView: theme-derived skeleton base/highlight colors')

# ==================================================================
# 2. TopBlur: no-op sentinel callback, remove 1.5s global pause, blur floor 0.8
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/TopBlur.smali'
p, s, nl = load(rel)
if 'const v2, 0x3f4ccccd    # 0.8f' not in s:
    backup(rel)
    s = replace_body(s, '.method public static onTopBarCompose(Ljava/lang/Object;)V', '    return-void')
    slines = s.split('\n')
    sg_idx = [i for i, l in enumerate(slines) if 'sget-wide' in l and 'sSentinelUntilMs:J' in l]
    assert len(sg_idx) == 1, sg_idx
    si = sg_idx[0]
    assert 'currentTimeMillis' in slines[si - 4], slines[si - 5:si + 8]
    assert 'cmp-long' in slines[si + 2] and 'if-gez' in slines[si + 4] and slines[si + 6].strip() == 'return-void', slines[si - 4:si + 9]
    # keep labels above si-4
    del slines[si - 4:si + 7]
    s = '\n'.join(slines)
    old_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1

    return-void

    :cond_1'''
    new_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_1'''
    assert s.count(old_floor) == 1, 'TopBlur floor count %d' % s.count(old_floor)
    s = s.replace(old_floor, new_floor, 1)
    save(p, s, nl)
    log('TopBlur: removed sentinel 1.5s pause; blur progress floor = 0.8f')

# ==================================================================
# 3. Explicit route skip flag (scoped to ku2.a composition) in ut2/zy
# ==================================================================
rel = 'apk_decoded/smali/ut2.smali'
p, s, nl = load(rel)
if '__aura_buy_inline_glass_no_topbar__' in s:
    backup(rel)
    old = '''    const-string v69, "__aura_buy_inline_glass_no_topbar__"

    invoke-virtual/range {v68 .. v69}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v68'''
    new = '''    invoke-static {}, Laurabuyfix/DesignTokens;->shouldSkipOuterTopBar()Z

    move-result v68'''
    assert s.count(old) == 1
    s = s.replace(old, new, 1)
    save(p, s, nl)
    log('ut2: outer top bar skip via explicit DesignTokens state')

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

    invoke-static/range {v85 .. v85}, Laurabuyfix/DesignTokens;->setSkipOuterTopBar(Z)V

    :cond_111'''
    assert s.count(old) == 1
    s = s.replace(old, new, 1)
    # Scope flag to the synchronous ku2.a(...) composition, then reset to false.
    ka_idx = s.find(', Lku2;->a(', s.find('DesignTokens;->setSkipOuterTopBar'))
    assert ka_idx != -1
    line_end = s.find('\n', ka_idx) + 1
    reset_blk = ('\n    const/16 v85, 0x0\n\n'
                 '    invoke-static/range {v85 .. v85}, Laurabuyfix/DesignTokens;->setSkipOuterTopBar(Z)V\n')
    s = s[:line_end] + reset_blk + s[line_end:]
    save(p, s, nl)
    log('zy: sentinel string removed; route skip flag scoped and reset after ku2.a')

# ==================================================================
# 4. Capture live theme xz0 & root Compose density
# ==================================================================
rel = 'apk_decoded/smali/xz0.smali'
p, s, nl = load(rel)
if 'DesignTokens;->onTheme' not in s:
    backup(rel)
    for m in re.finditer(r'^\.method[^\n]*constructor <init>\([^\n]*$', s, re.M):
        a = m.start()
        b = s.find('.end method', a)
        seg = s[a:b]
        if seg.count('return-void') >= 1 and len(seg) > 3000:
            pos = seg.rfind('return-void')
            seg = seg[:pos] + '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->onTheme(Ljava/lang/Object;)V\n\n' + seg[pos:]
            s = s[:a] + seg + s[b:]
            break
    else:
        raise AssertionError('xz0 main ctor not found')
    save(p, s, nl)
    log('xz0: main ctor captures theme palette into DesignTokens')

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
    s = s[:line_end] + '\n    invoke-static/range {v25 .. v25}, Laurabuyfix/DesignTokens;->onDensity(Ljava/lang/Object;)V\n' + s[line_end:]
    save(p, s, nl)
    log('wm3: root Compose effective density captured into DesignTokens')

# ==================================================================
# 5. v50.O4 -> unified lightweight capsule toast (no modal click)
# ==================================================================
rel = 'apk_decoded/smali/v50.smali'
p, s, nl = load(rel)
if 'DesignTokens;->showToast' not in s:
    backup(rel)
    s = replace_body(
        s, '.method public final O4(Ljava/lang/String;)V',
        '    iget-object p0, p0, Lv50;->b:Lbtm/m/auraplayer/AuraApplication;\n\n'
        '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->showToast(Landroid/content/Context;Ljava/lang/String;)V\n\n'
        '    return-void')
    save(p, s, nl)
    log('v50.O4: modal prompt routed to non-touch-blocking capsule toast')

# ==================================================================
# 6. BackArrowView canonical chevron
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BackArrowView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->drawBackArrow' not in s:
    backup(rel)
    s = replace_body(
        s, '.method protected onDraw(Landroid/graphics/Canvas;)V',
        '    .locals 4\n\n'
        '    move-object/from16 v3, p1\n\n'
        '    invoke-virtual {p0}, Landroid/view/View;->getWidth()I\n\n'
        '    move-result v0\n\n'
        '    invoke-virtual {p0}, Landroid/view/View;->getHeight()I\n\n'
        '    move-result v1\n\n'
        '    iget-object v2, p0, Laurabuyfix/BackArrowView;->mPaint:Landroid/graphics/Paint;\n\n'
        '    invoke-static {v3, v0, v1, v2}, Laurabuyfix/DesignTokens;->drawBackArrow(Landroid/graphics/Canvas;IILandroid/graphics/Paint;)V\n\n'
        '    return-void')
    save(p, s, nl)
    log('BackArrowView: canonical 22dp chevron stroke 2.4')

# ==================================================================
# 7. NativeGlassView: blur 18 default, live theme tint, icons, press, uiScale dp
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/NativeGlassView.smali'
p, s, nl = load(rel)
if 'DesignTokens;->drawStandardIcon' not in s:
    backup(rel)
    old_b = '    const/4 v6, 0x0\n\n    .line 60\n    iput v6, p0, Laurabuyfix/NativeGlassView;->blurDp:F'
    assert s.count(old_b) == 1
    s = s.replace(old_b, '    const/high16 v6, 0x41900000    # 18.0f\n\n    .line 60\n    iput v6, p0, Laurabuyfix/NativeGlassView;->blurDp:F', 1)

    s = replace_body(
        s, '.method private effectiveTint()I',
        '    iget-boolean p0, p0, Laurabuyfix/NativeGlassView;->dark:Z\n\n'
        '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->glassTint(Z)I\n\n'
        '    move-result p0\n\n'
        '    return p0')

    s = replace_body(
        s, '.method private dp(F)F',
        '    .locals 2\n\n'
        '    move/from16 v1, p1\n\n'
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n'
        '    move-result-object v0\n\n'
        '    invoke-static/range {v0 .. v1}, Laurabuyfix/DesignTokens;->dpf(Landroid/content/Context;F)F\n\n'
        '    move-result v0\n\n'
        '    return v0')

    def draw_icon_hook(mt):
        # keep original .locals 10; v0..v5 are dead locals at method entry and all <=15
        block = '\n'.join([
            '    move-object/from16 v0, p1',
            '    iget v1, p0, Laurabuyfix/NativeGlassView;->iconMode:I',
            '    move/from16 v2, p2',
            '    move/from16 v3, p3',
            '    int-to-float v2, v2',
            '    int-to-float v3, v3',
            '    const/high16 v4, 0x40000000    # 2.0f',
            '    div-float v2, v2, v4',
            '    div-float v3, v3, v4',
            '    iget v4, p0, Laurabuyfix/NativeGlassView;->iconColor:I',
            '    iget v5, p0, Laurabuyfix/NativeGlassView;->iconAngle:F',
            '    invoke-static/range {v0 .. v5}, Laurabuyfix/DesignTokens;->drawStandardIcon(Landroid/graphics/Canvas;IFFIF)Z',
            '    move-result v1',
            '    if-eqz v1, :cond_dt_icon_fallback',
            '    return-void',
            '    :cond_dt_icon_fallback',
        ])
        return insert_after_directive(mt, block)
    s = s[:s.index('')][0:0] + s  # no-op keep variable clean
    st, en, mt = find_method(s, '.method private drawIcon(Landroid/graphics/Canvas;II)V')
    s = s[:st] + draw_icon_hook(mt) + s[en:]

    st, en, mt = find_method(s, '.method private animatePress(Z)V')
    guard = '\n'.join([
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '    move-result-object v0',
        '    invoke-static/range {v0 .. v0}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z',
        '    move-result v0',
        '    if-eqz v0, :cond_dt_ng_anim_on',
        '    if-eqz p1, :cond_dt_ng_press_zero',
        '    const/high16 v1, 0x3f800000    # 1.0f',
        '    goto :goto_dt_ng_press',
        '    :cond_dt_ng_press_zero',
        '    const/16 v1, 0x0',
        '    :goto_dt_ng_press',
        '    iput v1, p0, Laurabuyfix/NativeGlassView;->pressT:F',
        '    invoke-virtual {p0}, Landroid/view/View;->invalidate()V',
        '    return-void',
        '    :cond_dt_ng_anim_on',
    ])
    mt = insert_after_directive(mt, guard)
    assert 'const-wide/16 v1, 0xc8' in mt and 'const-wide/16 v1, 0x17c' in mt
    mt = mt.replace('const-wide/16 v1, 0xc8', 'const-wide/16 v1, 0x78')
    mt = mt.replace('const-wide/16 v1, 0x17c', 'const-wide/16 v1, 0xb4')
    old_os = '''    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3faccccd    # 1.35f

    invoke-direct {p1, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V'''
    assert old_os in mt
    mt = mt.replace(old_os, '''    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V''')
    s = s[:st] + mt + s[en:]
    save(p, s, nl)
    log('NativeGlassView: blur 18dp default, live theme glassTint, canonical icons, press 120/180ms, uiScale dp')

# ==================================================================
# 8. FavLibView / LikePlView (+ inner classes, SquircleDrawable, icon tint)
# ==================================================================
for base in ('FavLibView', 'LikePlView'):
    rel_main = 'apk_decoded/smali_classes2/aurabuyfix/%s.smali' % base
    p, s, nl = load(rel_main)
    if 'DesignTokens;->finishActionButton' not in s:
        backup(rel_main)
        s = replace_body(
            s, '.method private static dp(Landroid/content/Context;F)I',
            '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
        s = s.replace('0x41d00000    # 26.0f', '0x41c00000    # 24.0f')

        st, en, mt = find_method(s, '.method private makeButton(')
        mt, regs = bump_locals(mt, 4)  # original .locals 0 -> regs = v0..v3 (all <=15)
        ctx_save = (
            '    move-object/from16 %s, p1\n\n' % regs[3]
        )
        mt = insert_after_directive(mt, ctx_save.rstrip('\n'))
        mr = re.search(r'    return-object (\w+)', mt)
        assert mr
        block = (
            '    move-object/from16 %s, %s\n\n' % (regs[0], mr.group(1)) +
            '    move-object/from16 %s, %s\n\n' % (regs[1], regs[3]) +
            '    move/from16 %s, p4\n\n' % regs[2] +
            '    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->finishActionButton(Landroid/widget/TextView;Landroid/content/Context;I)V\n\n' % (regs[0], regs[2])
        )
        mt = mt[:mr.start()] + block + mt[mr.start():]
        s = s[:st] + mt + s[en:]
        save(p, s, nl)
        log('%s main: uiScale dp, header radius 24dp, unified action buttons' % base)

    files = sorted(glob.glob(os.path.join(ROOT, 'apk_decoded/smali_classes2/aurabuyfix/%s*.smali' % base)))
    tot_sp, tot_rc = 0, 0
    for f in files:
        rel_f = os.path.relpath(f, ROOT).replace('\\', '/')
        p2, txt, nl2 = load(rel_f)
        new_txt, c1 = wrap_textview_settextsize(txt)
        new_txt, c2 = wrap_corners(new_txt)
        if new_txt != txt:
            backup(rel_f)
            save(p2, new_txt, nl2)
            tot_sp += c1
            tot_rc += c2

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
            '    invoke-static/range {v5 .. v5}, Laurabuyfix/DesignTokens;->normRadPxNoCtx(F)F\n\n'
            '    move-result v5\n\n'
            '    move/from16 v6, v5\n\n'
            '    move-object/from16 v0, p1\n\n'
            '    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V\n\n'
            '    return-void'
        ) % (base, base, base)
        sq = replace_body(sq, '.method public draw(Landroid/graphics/Canvas;)V', new_draw)
        save(p3, sq, nl3)
    log('%s*: wrapped %d text sizes & %d corners; Squircle->RoundRect' % (base, tot_sp, tot_rc))

# ==================================================================
# 9. LiquidGlassTabs unified tokens (ctor + applyTabColors + setColors)
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/LiquidGlassTabs.smali'
p, s, nl = load(rel)
if 'DesignTokens;->setGlassTintUniform' not in s:
    backup(rel)
    # init accent/normalColor in ctor (target reg is v1 <=15)
    for fname, helper in (('accent', 'accent'), ('normalColor', 'textSecondary')):
        st, en, mt = find_method(s, '.method public constructor <init>(')
        m_ip = re.search(r'    iput (v\d+), p0, Laurabuyfix/LiquidGlassTabs;->%s:I' % fname, mt)
        assert m_ip and int(m_ip.group(1)[1:]) < 15
        reg = m_ip.group(1)
        blk = ('    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->%s(Z)I\n\n'
               '    move-result %s\n\n') % (helper, reg)
        mt = mt[:m_ip.start()] + blk + mt[m_ip.start():]
        s = s[:st] + mt + s[en:]

    # applyTabColors: refresh accent/normalColor from theme via context at start (v4 local <=15)
    st, en, mt = find_method(s, '.method private applyTabColors()V')
    head = '\n'.join([
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '    move-result-object v4',
        '    invoke-static/range {v4 .. v4}, Laurabuyfix/DesignTokens;->accentForContext(Landroid/content/Context;)I',
        '    move-result v4',
        '    iput v4, p0, Laurabuyfix/LiquidGlassTabs;->accent:I',
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '    move-result-object v4',
        '    invoke-static/range {v4 .. v4}, Laurabuyfix/DesignTokens;->textSecondaryForContext(Landroid/content/Context;)I',
        '    move-result v4',
        '    iput v4, p0, Laurabuyfix/LiquidGlassTabs;->normalColor:I',
    ])
    mt = insert_after_directive(mt, head)
    s = s[:st] + mt + s[en:]

    # setColors(II)V -> ignore custom colors and use unified theme colors
    s = replace_body(s, '.method public setColors(II)V',
        '    invoke-direct {p0}, Laurabuyfix/LiquidGlassTabs;->applyTabColors()V\n\n    return-void')

    s = replace_body(s, '.method private dp(F)F',
        '    .locals 2\n\n'
        '    move/from16 v1, p1\n\n'
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;\n\n'
        '    move-result-object v0\n\n'
        '    invoke-static/range {v0 .. v1}, Laurabuyfix/DesignTokens;->dpf(Landroid/content/Context;F)F\n\n'
        '    move-result v0\n\n'
        '    return v0')

    # setBlurDp -> 12dp; setTintColor -> uniform theme glassTint (drop-in static wrapper)
    st, en, mt = find_method(s, '.method public constructor <init>(')
    lines = mt.split('\n')
    out = []
    for l in lines:
        if 'Laurabuyfix/NativeGlassView;->setBlurDp(F)V' in l and 'invoke-' in l:
            rarg = re.search(r'\{([^}]*)\}', l).group(1).split(',')[-1].strip()
            out.append('    const/high16 %s, 0x41400000    # 12.0f' % rarg)
            out.append('')
        out.append(l)
    mt = '\n'.join(out)
    s = s[:st] + mt + s[en:]
    s, _ = wrap_static_helper(s, 'Laurabuyfix/NativeGlassView;->setTintColor(I)V',
        'Laurabuyfix/DesignTokens;->setGlassTintUniform(Ljava/lang/Object;I)V')
    s, _ = wrap_textview_settextsize(s)
    save(p, s, nl)
    log('LiquidGlassTabs: theme accent/normal colors, tint, blur 12dp, uiScale dp, normalized sp')

# ==================================================================
# 10. ReportUi delegates, wrappers, top scrim unified glass, icon color, skeleton
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi.smali'
p, s, nl = load(rel)
if 'DesignTokens;->isDark' not in s:
    backup(rel)
    s = replace_body(s, '.method private static isDark(Landroid/content/Context;)Z',
        '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0')
    s = replace_body(s, '.method static darkOf(Landroid/content/Context;)Z',
        '    invoke-static/range {p0 .. p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z\n\n    move-result p0\n\n    return p0')
    s = replace_body(s, '.method private static dp(Landroid/content/Context;F)I',
        '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I\n\n    move-result p0\n\n    return p0')
    s = replace_body(s, '.method private static dpf(Landroid/content/Context;F)F',
        '    invoke-static/range {p0 .. p1}, Laurabuyfix/DesignTokens;->dpf(Landroid/content/Context;F)F\n\n    move-result p0\n\n    return p0')
    save(p, s, nl)
    log('ReportUi: isDark/darkOf/dp/dpf delegated')

for f in sorted(glob.glob(os.path.join(ROOT, 'apk_decoded/smali_classes2/aurabuyfix/ReportUi*.smali'))):
    rel_f = os.path.relpath(f, ROOT).replace('\\', '/')
    p2, txt, nl2 = load(rel_f)
    new_txt, c1 = wrap_textview_settextsize(txt)
    new_txt, c2 = wrap_corners(new_txt)
    # uniform icon color on NativeGlassView setIcon(II)V (back/refresh)
    new_txt, c3 = wrap_static_helper(new_txt, 'Laurabuyfix/NativeGlassView;->setIcon(II)V',
        'Laurabuyfix/DesignTokens;->setGlassIconUniform(Ljava/lang/Object;II)V')
    if new_txt != txt:
        backup(rel_f)
        save(p2, new_txt, nl2)
        log('ReportUi file %s: sp=%d corners=%d icons=%d' % (os.path.basename(f), c1, c2, c3))

# Top scrim glass: insert styleReportTopScrim(vGlass) right AFTER addView(glass, lp)
rel = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi$Controller.smali'
p, s, nl = load(rel)
if 'styleReportTopScrim' not in s:
    backup(rel)
    st, en, mt = find_method(s, 'constructor <init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V')
    pos_blur = mt.find('Laurabuyfix/NativeGlassView;->setBlurDp(F)V')
    assert pos_blur != -1
    pos_add = mt.find('Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V', pos_blur)
    assert pos_add != -1
    line_end = mt.find('\n', pos_add) + 1
    # glass view register from addView first arg (v3)
    add_line = mt[mt.rfind('\n', 0, pos_add) + 1:line_end].strip()
    vglass = re.search(r'\{([^}]*)\}', add_line).group(1).split(',')[0].strip()
    inv = ('\n    invoke-static/range {%s .. %s}, Laurabuyfix/DesignTokens;->styleReportTopScrim(Ljava/lang/Object;)V\n'
           % (vglass, vglass))
    mt = mt[:line_end] + inv + mt[line_end:]
    s = s[:st] + mt + s[en:]
    st2, en2, msk = find_method(s, '.method private buildLoadingSkeleton()')
    msk2 = msk.replace('0x41800000    # 16.0f', '0x41c00000    # 24.0f')
    s = s[:st2] + msk2 + s[en2:]
    save(p, s, nl)
    log('ReportUi Controller: top scrim -> 24dp frosted 18dp blur theme tint; skeleton radius 24dp')

# ==================================================================
# 11. BuyGlassNativeHeader.HeaderCtl backdrop, icon color, spin guard
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali'
p, s, nl = load(rel)
if 'addBuyHeaderBackdrop' not in s:
    backup(rel)
    for m in re.finditer(r'^\.method[^\n]*$', s, re.M):
        a = m.start()
        b = s.find('.end method', a) + len('.end method')
        seg = s[a:b]
        if 'Laurabuyfix/NativeGlassView;->setIcon(II)V' in seg and seg.startswith('.method constructor <init>'):
            seg, _ = wrap_static_helper(seg, 'Laurabuyfix/NativeGlassView;->setIcon(II)V',
                'Laurabuyfix/DesignTokens;->setGlassIconUniform(Ljava/lang/Object;II)V')
            pos = seg.rfind('return-void')
            # v0 holds this HeaderCtl (verified never reassigned in ctor)
            seg = seg[:pos] + '    invoke-static/range {v0 .. v0}, Laurabuyfix/DesignTokens;->addBuyHeaderBackdrop(Landroid/widget/FrameLayout;)V\n\n' + seg[pos:]
            s = s[:a] + seg + s[b:]
            break

    st, en, mt = find_method(s, '.method public startSpin()V')
    mt, _ = bump_locals(mt, 4)  # original .locals 4 -> regs[0] = v4 (<=15)
    g = '\n'.join([
        '    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;',
        '    move-result-object v4',
        '    invoke-static/range {v4 .. v4}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z',
        '    move-result v4',
        '    if-nez v4, :cond_dt_spin_ok',
        '    return-void',
        '    :cond_dt_spin_ok',
    ])
    mt = insert_after_directive(mt, g)
    s = s[:st] + mt + s[en:]
    save(p, s, nl)
    log('BuyGlassNativeHeader HeaderCtl: frosted backdrop strip, unified icon color, spin animation switch')

# ==================================================================
# 12. BuyOverlay classic transition curve/duration & scrim
# ==================================================================
rel = 'apk_decoded/smali_classes2/aurabuyfix/BuyOverlay.smali'
p, s, nl = load(rel)
if 'DesignTokens;->scrimColor' not in s:
    backup(rel)
    old_interp = '''    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v2, v4, v4, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;'''
    assert old_interp in s, 'BuyOverlay interp block not found'
    s = s.replace(old_interp, '''    sget-object v1, Laurabuyfix/AuraUiKit;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    sput-object v1, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;''')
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
    log('BuyOverlay: 260ms classic duration, FAST_OUT_SLOW_IN curve, theme scrim')

# ==================================================================
# 13. qqbuy H5 hook -> DesignTokens.patchBuyHtml
# ==================================================================
hits = glob.glob(os.path.join(ROOT, 'apk_decoded/smali*/**/qqbuy.smali'), recursive=True)
assert hits, 'qqbuy.smali not found'
for qf in hits:
    rel_q = os.path.relpath(qf, ROOT).replace('\\', '/')
    p, s, nl = load(rel_q)
    if 'BuyGlassHeader;->patch(Ljava/lang/String;)Ljava/lang/String;' in s and 'DesignTokens;->patchBuyHtml' not in s:
        backup(rel_q)
        s = s.replace('Laurabuyfix/BuyGlassHeader;->patch(Ljava/lang/String;)Ljava/lang/String;',
                      'Laurabuyfix/DesignTokens;->patchBuyHtml(Ljava/lang/String;)Ljava/lang/String;')
        save(p, s, nl)
        log('qqbuy: H5 patch routed through DesignTokens.patchBuyHtml (%s)' % rel_q)

with open(os.path.join(ROOT, 'analysis_tmp', 'design_mod14_v2.log'), 'w', encoding='utf-8') as f:
    f.write('\n'.join(log_lines) + '\n')
print('=== DONE ===')
