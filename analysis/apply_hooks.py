import re
import os

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\apk_decoded'
LS = r'(?:\n\s*\.line \d+)*'

def flex(block):
    # turn an indented instruction block into a regex tolerating .line directives and blank lines between lines
    lines = [l.strip() for l in block.strip().splitlines() if l.strip()]
    out = []
    for l in lines:
        out.append(re.escape(l))
    return r'(?:\s*\n(?:\s*\.line \d+)*\s*\n)*\s*'.join(out)

def apply(path, pattern, repl, label):
    full = os.path.join(ROOT, path)
    t = open(full, encoding='utf-8').read()
    ms = list(re.finditer(pattern, t))
    print(label, 'matches:', len(ms))
    assert len(ms) == 1, f'{path} {label}: expected 1, got {len(ms)}'
    t2 = re.sub(pattern, lambda m: repl, t, count=1)
    open(full, 'w', encoding='utf-8', newline='\n').write(t2)
    print('applied ->', label)

# 2a. fk0.smali: loading branch in case 2 (heartbeat list empty & loading)
fk0_block = '''const-string v0, "loading"
const-string v2, "\\u52a0\\u8f7d\\u4e2d\\u2026"
invoke-static {v0, v2}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
move-result-object v0
goto :goto_c'''
fk0_pat = flex(fk0_block)
fk0_repl = (
    'invoke-static {v5}, Laurabuyfix/HeartbeatLoader;->render(Ljava/lang/Object;)V\n'
    '\n    invoke-virtual {v5, v14}, Lyd2;->q(Z)V\n'
    '\n    goto :goto_f'
)
t = open(os.path.join(ROOT, r'smali\fk0.smali'), encoding='utf-8').read()
if 'Laurabuyfix/HeartbeatLoader;->render' not in t:
    apply(r'smali\fk0.smali', fk0_pat, fk0_repl, 'fk0 loading -> HeartbeatLoader')
else:
    print('fk0 already patched')

# 2b. ph.smali: loading branch in case 12 (guess/heartbeat list empty & loading)
ph_block = '''const-string v0, "loading"
const-string v1, "\\u52a0\\u8f7d\\u4e2d\\u2026"
invoke-static {v0, v1}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
move-result-object v0'''
ph_pat = flex(ph_block)
ph_repl = (
    'invoke-static {v2}, Laurabuyfix/HeartbeatLoader;->render(Ljava/lang/Object;)V\n'
    '\n    const/4 v0, 0x1\n'
    '\n    invoke-virtual {v2, v0}, Lyd2;->q(Z)V\n'
    '\n    goto :goto_1e'
)
t = open(os.path.join(ROOT, r'smali\ph.smali'), encoding='utf-8').read()
if 'Laurabuyfix/HeartbeatLoader;->render' not in t:
    apply(r'smali\ph.smali', ph_pat, ph_repl, 'ph loading -> HeartbeatLoader')
else:
    print('ph already patched')

# 3. LikePl.smali: openDetail() -> LikePlNativeOpener.open()
lp_path = r'smali_classes2\aurabuyfix\LikePl.smali'
lp_full = os.path.join(ROOT, lp_path)
lt = open(lp_full, encoding='utf-8').read()
m = re.search(r'\.method public static openDetail\(\)V\n.*?\n\.end method', lt, re.S)
assert m, 'LikePl.openDetail method not found'
new_method = '''.method public static openDetail()V
    .locals 0

    invoke-static {}, Laurabuyfix/LikePlNativeOpener;->open()V

    return-void
.end method'''
if 'LikePlNativeOpener;->open()' not in lt:
    lt = lt[:m.start()] + new_method + lt[m.end():]
    open(lp_full, 'w', encoding='utf-8', newline='\n').write(lt)
    print('applied -> LikePl.openDetail -> LikePlNativeOpener.open()')
else:
    print('LikePl.openDetail already patched')
