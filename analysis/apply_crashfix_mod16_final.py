# -*- coding: utf-8 -*-
import re

def read_norm(p):
    return open(p, encoding='utf-8', newline='').read().replace('\r\n', '\n')

def write_preserve(p, s):
    orig = open(p, 'rb').read()
    s = s.replace('\r\n', '\n')
    if b'\r\n' in orig:
        s = s.replace('\n', '\r\n')
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))

def replace_body(text, header_sub, new_body):
    for m in re.finditer(r'^\.method[^\n]*\n.*?^\.end method', text, re.S | re.M):
        if header_sub in m.group(0).split('\n')[0]:
            hdr = m.group(0).split('\n')[0]
            assert '.locals' in new_body
            rep = hdr + '\n' + new_body + '\n.end method'
            return text[:m.start()] + rep + text[m.end():]
    raise AssertionError('method not found: ' + header_sub)

# 1. ShimmerView constructor fix
p = 'apk_decoded/smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali'
s = read_norm(p)
old = '''    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I

    move-result v3

    iput v3, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I

    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I

    move-result v3

    iput v3, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'''
new = '''    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I

    move-result p1

    iput p1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I

    invoke-static/range {p2 .. p2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I

    move-result p2

    iput p2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I'''
if old in s:
    s = s.replace(old, new)
    write_preserve(p, s)
    print('Fixed ShimmerView baseColor->p1, hlColor->p2')
else:
    assert new in s
    print('ShimmerView already fixed')

# 2. Restore v50.O4 original body
v50p = 'apk_decoded/smali/v50.smali'
orig_v50 = read_norm('patch_backup/design_mod14/apk_decoded__smali__v50.smali')
m = re.search(r'^\.method public final O4\(Ljava/lang/String;\)V\n(.*?)^\.end method', orig_v50, re.S | re.M)
assert m
orig_body = m.group(1).strip('\n')
assert '->setValue(' in orig_body
v = read_norm(v50p)
v = replace_body(v, '.method public final O4(Ljava/lang/String;)V', orig_body)
write_preserve(v50p, v)
print('Restored v50.O4 to original v50.z.setValue')

# 3. Restore TopBlur onTopBarCompose + drawOut 0.01f guard
tbp = 'apk_decoded/smali_classes2/aurabuyfix/TopBlur.smali'
orig_tb = read_norm('patch_backup/design_mod14/apk_decoded__smali_classes2__aurabuyfix__TopBlur.smali')
m = re.search(r'^\.method public static onTopBarCompose\(Ljava/lang/Object;\)V\n(.*?)^\.end method', orig_tb, re.S | re.M)
assert m
tb_body = m.group(1).strip('\n')
t = read_norm(tbp)
t = replace_body(t, '.method public static onTopBarCompose(Ljava/lang/Object;)V', tb_body)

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
if old_floor in db:
    db2 = db.replace(old_floor, new_floor)
    t = t[:m2.start()] + db2 + t[m2.end():]
elif new_floor not in db:
    raise AssertionError('TopBlur floor block neither patched nor original')
write_preserve(tbp, t)
print('Restored TopBlur onTopBarCompose and drawOut early return')

# 4. ReportUi$Controller styleReportTopScrim target v3
rcp = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi$Controller.smali'
r = read_norm(rcp)
old_call = 'invoke-static/range {v8 .. v8}, Laurabuyfix/DesignTokens;->styleReportTopScrim(Ljava/lang/Object;)V'
new_call = 'invoke-static/range {v3 .. v3}, Laurabuyfix/DesignTokens;->styleReportTopScrim(Ljava/lang/Object;)V'
if old_call in r:
    r = r.replace(old_call, new_call)
    write_preserve(rcp, r)
    print('Fixed styleReportTopScrim target to v3')
else:
    assert new_call in r
    print('styleReportTopScrim already fixed')
