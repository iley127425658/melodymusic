import os
import shutil

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))

def read(p):
    with open(p, encoding='utf-8') as f:
        return f.read()

def write(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)

def backup_once(rel):
    src = os.path.join(ROOT, rel)
    bk = os.path.join(ROOT, 'patch_backup', os.path.basename(rel) + '.pre_viz.bak')
    if not os.path.exists(bk):
        shutil.copy2(src, bk)
        print('backed up', rel)

# 1. ht.smali PCM hook alongside AudioViz (keeps AuraProgress level source intact)
ht_rel = 'apk_decoded/smali/ht.smali'
ht_path = os.path.join(ROOT, ht_rel)
ht = read(ht_path)
pcm_old = '    invoke-static {p0, p4}, Laurabuyfix/AudioViz;->onPcm(Ljava/lang/Object;Ljava/lang/Object;)V\n'
pcm_new_call = '    invoke-static {p0, p4}, Laurabuyfix/AuraViz;->onPcm(Ljava/lang/Object;Ljava/lang/Object;)V\n'
if pcm_new_call not in ht:
    assert ht.count(pcm_old) == 1, 'ht onPcm hook count mismatch: %d' % ht.count(pcm_old)
    backup_once(ht_rel)
    ht = ht.replace(pcm_old, pcm_old + pcm_new_call, 1)
    write(ht_path, ht)
    print('patched ht.smali PCM hook')

# 2. ge5.smali overlay mount -> AuraViz.render
ge5_rel = 'apk_decoded/smali/ge5.smali'
ge5_path = os.path.join(ROOT, ge5_rel)
ge5 = read(ge5_path)
render_old = '    invoke-static {v8}, Laurabuyfix/AudioViz;->render(Ljava/lang/Object;)V\n'
render_new = '    invoke-static {v8}, Laurabuyfix/AuraViz;->render(Ljava/lang/Object;)V\n'
if render_new not in ge5:
    assert ge5.count(render_old) == 1, 'ge5 render hook count mismatch'
    backup_once(ge5_rel)
    ge5 = ge5.replace(render_old, render_new, 1)
    write(ge5_path, ge5)
    print('patched ge5.smali render -> AuraViz')

# 3. hv4.smali settings + summary text
hv4_rel = 'apk_decoded/smali/hv4.smali'
hv4_path = os.path.join(ROOT, hv4_rel)
hv4 = read(hv4_path)
rs_old = '    invoke-static {v15}, Laurabuyfix/AudioViz;->renderSettings(Ljava/lang/Object;)V\n'
rs_new = '    invoke-static {v15}, Laurabuyfix/AuraViz;->renderSettings(Ljava/lang/Object;)V\n'
old_summary = '在正在播放页底部显示随音乐起伏的流动双曲线波形'
new_summary = '实时 FFT 频谱与波形律动，支持频谱柱、流光波形、极光流体、节拍光点，跟随封面配色'
old_esc = ''.join('\\u%04x' % ord(ch) if ord(ch) > 127 else ch for ch in old_summary)
new_esc = ''.join('\\u%04x' % ord(ch) if ord(ch) > 127 else ch for ch in new_summary)
changed = False
if rs_new not in hv4:
    assert hv4.count(rs_old) == 1, 'hv4 renderSettings hook mismatch'
    hv4 = hv4.replace(rs_old, rs_new, 1)
    changed = True
if old_summary in hv4:
    hv4 = hv4.replace(old_summary, new_summary, 1)
    changed = True
if old_esc in hv4:
    hv4 = hv4.replace(old_esc, new_esc, 1)
    changed = True
if changed:
    backup_once(hv4_rel)
    write(hv4_path, hv4)
    print('patched hv4.smali settings & summary')

# 4. qh5.smali method f: anchor modifier tags before Q/V/W/p (3 variants each)
qh5_rel = 'apk_decoded/smali/qh5.smali'
qh5_path = os.path.join(ROOT, qh5_rel)
qh5 = read(qh5_path)
if 'Laurabuyfix/AuraViz;->tagQ(' not in qh5:
    m_start = qh5.find('.method public static final f(Lic2;')
    assert m_start != -1, 'qh5.f not found'
    m_end = qh5.find('.end method', m_start)
    seg = qh5[m_start:m_end]

    targets = [
        ('Q', 'invoke-static/range {v2 .. v18}, Lqh5;->Q(', 'v15', 'tagQ'),
        ('V', 'invoke-static/range {v2 .. v9}, Lqh5;->V(', 'v7', 'tagV'),
        ('W', 'invoke-static/range {v2 .. v8}, Lqh5;->W(', 'v5', 'tagW'),
        ('p', 'invoke-static/range {v2 .. v16}, Lqh5;->p(', 'v13', 'tagP'),
    ]
    for name, anchor, reg, mname in targets:
        cnt = seg.count(anchor)
        assert cnt == 3, 'qh5.f %s count expected 3, got %d' % (name, cnt)
        hook = ('    invoke-static {%s}, Laurabuyfix/AuraViz;->%s(Ljava/lang/Object;)Ljava/lang/Object;\n'
                '    move-result-object %s\n\n' % (reg, mname, reg))
        seg = seg.replace(anchor, hook + anchor)

    backup_once(qh5_rel)
    qh5 = qh5[:m_start] + seg + qh5[m_end:]
    write(qh5_path, qh5)
    print('patched qh5.smali f: 12 anchor hooks inserted')
else:
    print('qh5 anchor hooks already present')

print('AuraViz smali hooks all applied.')
