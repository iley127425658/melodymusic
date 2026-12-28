import os, shutil

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))

def read(rel):
    with open(os.path.join(ROOT, rel), encoding='utf-8') as f:
        return f.read()

def write(rel, s):
    with open(os.path.join(ROOT, rel), 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)

def backup(rel, suffix):
    dst = os.path.join(ROOT, 'patch_backup', os.path.basename(rel) + '.' + suffix + '.bak')
    if not os.path.exists(dst):
        shutil.copy2(os.path.join(ROOT, rel), dst)
        print('backup ->', dst)

# ---- 1. pv.smali ----
rel_pv = 'apk_decoded/smali/pv.smali'
pv = read(rel_pv)
changed = False

if 'Laurabuyfix/MixPreload;' not in pv:
    backup(rel_pv, 'mix11')
    # a) P0: remove MixPace.refine (3 places)
    blk_mp = '    invoke-static {v2, v3, v1}, Laurabuyfix/MixPace;->refine(JLjava/lang/Object;)J\n    move-result-wide v2\n\n'
    assert pv.count(blk_mp) == 3, 'MixPace block count mismatch'
    pv = pv.replace(blk_mp, '')
    changed = True

    # b) c0 edits inside method body only
    s_idx = pv.index('.method public final c0(')
    e_idx = pv.index('.end method', s_idx)
    c0 = pv[s_idx:e_idx]

    assert c0.count('    .locals 48\n') == 1
    pass  # keep .locals 48, use dead low reg v8

    assert c0.count('const-wide/32 v8, 0x1000000') == 1
    c0 = c0.replace('const-wide/32 v8, 0x1000000', 'const-wide/32 v8, 0x3000000', 1)

    h_old = '    iget v1, v0, Lpv;->H:I\n\n    const/4 v3, 0x2\n\n    if-ge v1, v3, :cond_30\n'
    assert c0.count(h_old) == 1
    c0 = c0.replace(h_old, h_old.replace('const/4 v3, 0x2', 'const/4 v3, 0x5'), 1)

    i_old = '    iget v1, v0, Lpv;->I:I\n\n    const/4 v3, 0x6\n\n    if-lt v1, v3, :cond_1c\n'
    assert c0.count(i_old) == 1
    c0 = c0.replace(i_old, i_old.replace('const/4 v3, 0x6', 'const/16 v3, 0xc'), 1)

    anchor = '    add-int/2addr v3, v7\n\n    int-to-long v11, v3\n'
    assert c0.count(anchor) == 1
    inject = (
        '    add-int/2addr v3, v7\n\n'
        '    iget v8, v0, Lpv;->H:I\n\n'
        '    invoke-static {v1, v8}, Laurabuyfix/MixPreload;->extraFrames(II)I\n\n'
        '    move-result v8\n\n'
        '    add-int v7, v7, v8\n\n'
        '    div-int/lit8 v3, v1, 0x2\n\n'
        '    add-int/2addr v3, v7\n\n'
        '    int-to-long v11, v3\n'
    )
    c0 = c0.replace(anchor, inject, 1)
    pv = pv[:s_idx] + c0 + pv[e_idx:]
    write(rel_pv, pv)
    print('patched pv.smali (c0 progressive margin, caps, P0 MixPace removed)')
elif 'Laurabuyfix/MixPace;' not in pv:
    print('pv.smali already patched, skipping')
else:
    raise SystemExit('pv.smali partially patched; aborting for manual check')

# ---- 2. st.smali: remove T writes in st.c so gain smooths via st.h ----
rel_st = 'apk_decoded/smali/st.smali'
st = read(rel_st)
s_idx = st.index('.method')
sc_start = st.find(' c(Las;)V')
# find method header line start
m_start = st.rfind('.method', 0, sc_start)
m_end = st.index('.end method', sc_start)
sc = st[m_start:m_end]
import re
t_lines = re.findall(r'    iput-wide v\d+, v\d+, Lst;->T:D\n', sc)
if t_lines:
    assert len(t_lines) == 3, 'expected 3 st.T writes in st.c, got %d' % len(t_lines)
    backup(rel_st, 'mix11')
    sc_new = sc
    for line in set(t_lines):
        sc_new = sc_new.replace(line, '')
    assert sc_new.count('Lst;->U:D') == sc.count('Lst;->U:D') == 3
    st = st[:m_start] + sc_new + st[m_end:]
    write(rel_st, st)
    print('patched st.smali st.c: removed direct st.T writes (smooth follow via st.h)')
else:
    print('st.c already free of st.T writes')

# ---- 3. hv4.smali summary text for new visualizer ----
rel_hv4 = 'apk_decoded/smali/hv4.smali'
hv4 = read(rel_hv4)
new_summary = '参考主流音乐软件的实时频谱与律动波形，跟随封面取色，支持紧贴进度条或播放控件显示'
new_esc = ''.join('\\u%04x' % ord(ch) if ord(ch) > 127 else ch for ch in new_summary)
old_sum1 = '实时 FFT 频谱与波形律动，支持频谱柱、流光波形、极光流体、节拍光点，跟随封面配色'
old_sum0 = '在正在播放页底部显示随音乐起伏的流动双曲线波形'
old_all = [old_sum1, old_sum0,
           ''.join('\\u%04x' % ord(ch) if ord(ch) > 127 else ch for ch in old_sum1),
           ''.join('\\u%04x' % ord(ch) if ord(ch) > 127 else ch for ch in old_sum0)]
if new_summary not in hv4 and new_esc not in hv4:
    hit = False
    for o in old_all:
        if o in hv4:
            hv4 = hv4.replace(o, new_esc if '\\u' in o else new_summary, 1)
            hit = True
    assert hit, 'hv4 summary text not found'
    backup(rel_hv4, 'viz2')
    write(rel_hv4, hv4)
    print('patched hv4.smali summary text')
