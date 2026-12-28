# -*- coding: utf-8 -*-
import os, re

def read(p):
    return open(p, encoding='utf-8', newline='').read().replace('\r\n', '\n')

def write(p, s):
    nl = '\r\n' if '\r\n' in s else '\n'
    with open(p, 'w', encoding='utf-8', newline='') as f:
        f.write(s.replace('\n', nl).replace('\r\n\r\n', '\r\n') if False else s)
    # preserve original newline style explicitly:
    raw = open(p, 'rb').read() if False else None

def write_preserve(p, s):
    orig = open(p, 'rb').read()
    crlf = b'\r\n' in orig
    if crlf:
        s_norm = s.replace('\r\n', '\n').replace('\n', '\r\n')
        with open(p, 'wb') as f:
            f.write(s_norm.encode('utf-8'))
    else:
        with open(p, 'wb') as f:
            f.write(s.replace('\r\n', '\n').encode('utf-8'))

def replace_body(text, header_sub, new_body):
    for m in re.finditer(r'^\.method[^\n]*\n.*?^\.end method', text, re.S | re.M):
        if header_sub in m.group(0).split('\n')[0]:
            hdr = m.group(0).split('\n')[0]
            assert '.locals' in new_body
            rep = hdr + '\n' + new_body + '\n.end method'
            return text[:m.start()] + rep + text[m.end():]
    raise AssertionError('method not found: ' + header_sub)

# 1. ShimmerView constructor fix: write baseColor into p1 and hlColor into p2
p = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali'
s = read(p)
old = '''    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I

    move-result v3

    iput v3, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I

    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I

    move-result v3

    iput v3, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'''
if old not in s:/n    assert 'move-result p1' in s and 'shimmerBase' in s
    print('ShimmerView already fixed')
else:/n    pass
new = '''    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I

    move-result p1

    iput p1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I

    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I

    move-result p2

    iput p2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'''
if old in s:/n    s = s.replace(old, new)
    write_preserve(p, s)
print('Fixed ShimmerView baseColor->p1, hlColor->p2')

# 2. Restore v50.O4 original body from backup (built-in non-modal Compose toast state)
v50p = 'apk_decoded/smali/v50.smali'
orig_v50 = read('patch_backup/design_mod14/apk_decoded__smali__v50.smali')
m = re.search(r'^\.method public final O4\(Ljava/lang/String;\)V\n(.*?)^\.end method', orig_v50, re.S | re.M)
assert m
orig_body = m.group(1).replace('\r\n', '\n').strip('\n')
assert '->setValue(' in orig_body
v = read(v50p)
v = replace_body(v, '.method public final O4(Ljava/lang/String;)V', orig_body)
write_preserve(v50p, v)
print('Restored v50.O4 to original v50.z.setValue')

# 3. Restore TopBlur onTopBarCompose + drawOut 0.01f guard (keep sentinel 1.5s pause removal in onDraw)
tbp = 'apk_decoded/smali_classes2/aurabuyfix/TopBlur.smali'
orig_tb = read('patch_backup/design_mod14/apk_decoded__smali_classes2__aurabuyfix__TopBlur.smali')
m = re.search(r'^\.method public static onTopBarCompose\(Ljava/lang/Object;\)V\n(.*?)^\.end method', orig_tb, re.S | re.M)
assert m
tb_body = m.group(1).replace('\r\n', '\n').strip('\n')
t = read(tbp)
t = replace_body(t, '.method public static onTopBarCompose(Ljava/lang/Object;)V', tb_body)

# drawOut: restore early return when sGlassProgress <= 0.01f
m2 = re.search(r'^\.method private static drawOut\([^\n]*\n.*?^\.end method', t, re.S | re.M)
db = m2.group(0)
old_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_1'''
new_floor = '''    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1

    return-void

    :cond_1'''
assert old_floor in db, 'TopBlur floor block not found'
db2 = db.replace(old_floor, new_floor)
t = t[:m2.start()] + db2 + t[m2.end():]
write_preserve(tbp, t)
print('Restored TopBlur onTopBarCompose progress sync and drawOut 0.01f early return')

# 4. ReportUi$Controller: styleReportTopScrim on v3 (the NativeGlassView scrim) instead of v8 (container FrameLayout)
rcp = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi$Controller.smali'
r = read(rcp)
old_call = 'invoke-static/range {v8 .. v8}, Laurabuyfix/DesignTokens;->styleReportTopScrim(Ljava/lang/Object;)V'
assert old_call in r
r = r.replace(old_call, 'invoke-static/range {v3 .. v3}, Laurabuyfix/DesignTokens;->styleReportTopScrim(Ljava/lang/Object;)V')
write_preserve(rcp, r)
print('Fixed styleReportTopScrim target to v3 (NativeGlassView scrim)')
