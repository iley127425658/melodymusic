# -*- coding: utf-8 -*-
import io, os, re, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
SM = os.path.join(ROOT, 'apk_decoded', 'smali')
BACK = os.path.join(ROOT, 'patch_backup', 'mod23_34_before')
os.makedirs(BACK, exist_ok=True)

PROTECTED = {
    'qqbuy.smali', 'ut2.smali', 'wm3.smali', 'zy.smali'
}

def rd(p):
    return io.open(p, encoding='utf-8').read()

def wr(p, t):
    io.open(p, 'w', encoding='utf-8', newline='\n').write(t)

def backup_rel(rel):
    src = os.path.join(os.path.dirname(SM), rel)
    assert os.path.exists(src), 'missing ' + src
    dst = os.path.join(BACK, rel.replace('/', '__'))
    if not os.path.exists(dst):
        shutil.copy2(src, dst)
    return src

def method_block(text, sig_substr):
    s = text.index(sig_substr)
    ms = text.rfind('.method', 0, s)
    me = text.index('.end method', s) + len('.end method')
    return text[ms:me], ms, me

def replace_in_method(text, sig_substr, old, new):
    mb, ms, me = method_block(text, sig_substr)
    assert mb.count(old) == 1, 'count %d for %r in %s' % (mb.count(old), old[:80], sig_substr)
    nb = mb.replace(old, new)
    return text[:ms] + nb + text[me:]

# 0. sanity: protected files untouched by us
for fn in PROTECTED:
    assert os.path.exists(os.path.join(SM, fn))

# 1. Restore original switch styles from clean backup
for name in ['y44.smali', 'mc0.smali', 'av6.smali']:
    bk = os.path.join(ROOT, 'patch_backup', 'mod23_29_before', 'apk_decoded_smali_' + name)
    assert os.path.exists(bk), 'missing switch backup ' + bk
    cur = rd(bk)
    assert 'SettingsPalette' not in cur, 'backup polluted: ' + name
    dst = os.path.join(SM, name)
    backup_rel('smali/' + name)
    wr(dst, cur)
    print('[OK] restored switch style', name)

# 2. Clean old mod23_29 b0 block in n74.smali and restore .locals
n74p = backup_rel('smali/n74.smali')
n74 = rd(n74p)
mb, ms, me = method_block(n74, '.method public static final b0(')
if 'ArtTitle' in mb or 'applyFont' in mb:
    # remove from '# mod23_29' comment or 'ArtTitle' related block
    i = mb.find('ArtTitle')
    assert i != -1
    # locate block start: line start of preceding comment or move/invoke chain; find last '\n\n' before marker or const
    ls = mb.rfind('\n', 0, mb.rfind('#', 0, i) if '#' in mb[max(0, i-300):i] and mb.rfind('#', 0, i) > mb.rfind('\n\n', 0, i) else i)
    # safer: regex match exact contiguous instructions from iput-boolean v3, v0, Lml5;->r:Z to applyFont call
    pat = re.compile(r'(iput-boolean v3, v0, Lml5;->r:Z\s*\n)(.*?ArtTitle;->applyFont\(Ljava/lang/Object;Ljava/lang/Object;\)V\s*\n)', re.S)
    m = pat.search(mb)
    if m:
        assert 'Lml5;' in m.group(2) or 'v38' in m.group(2) or 'v39' in m.group(2), m.group(2)[:500]
        new_mb = mb[:m.start()] + m.group(1) + mb[m.end():]
        # check leftover v38/v39 in method
        rem38 = len(re.findall(r'\bv38\b', new_mb))
        rem39 = len(re.findall(r'\bv39\b', new_mb))
        if rem38 == 0 and rem39 == 0:
            new_mb = new_mb.replace('    .locals 40\n', '    .locals 38\n', 1)
            print('[OK] removed b0 ArtTitle block and restored .locals 38')
        else:
            print('[WARN] v38/v39 still used elsewhere in b0, keep .locals 40:', rem38, rem39)
        n74 = n74[:ms] + new_mb + n74[me:]
        wr(n74p, n74)
    else:
        print('[INFO] b0 ArtTitle pattern not matched, check manually')
else:
    print('[INFO] n74 b0 has no ArtTitle hook (already clean)')

# 3. Art title hook in an2.f right before 'move-object/from16 p8, v15'
an2p = backup_rel('smali/an2.smali')
an2 = rd(an2p)
assert 'ArtTitle;->pickFontFamily' not in an2
anchor = 'move-object/from16 p8, v15'
assert an2.count(anchor) == 1, 'anchor count %d' % an2.count(anchor)
an2 = replace_in_method(an2, '.method public static final f(Ljava/lang/String;Lkf4;', '    .locals 42\n', '    .locals 46\n')
hook = (
    'move-object/from16 v42, p0\n\n'
    '    move-object/from16 v43, v15\n\n'
    '    move-wide/from16 v44, v10\n\n'
    '    invoke-static/range {v42 .. v45}, Laurabuyfix/ArtTitle;->pickFontFamily(Ljava/lang/String;Ljava/lang/Object;J)Ljava/lang/Object;\n\n'
    '    move-result-object v15\n\n'
    '    check-cast v15, Lia2;\n\n    '
    + anchor
)
an2 = an2.replace(anchor, hook, 1)
wr(an2p, an2)
print('[OK] patched an2.f fontFamily final slot')

# 4. Source tab pill 3-color gradient in uu0.b default branch
uu0p = backup_rel('smali/uu0.smali')
uu0 = rd(uu0p)
assert 'SourcePill' not in uu0
# verify y50.z & ct1.Q exact signatures from uu0 / ct1
assert 'Ly50;->z(Ljava/util/List;FFI)Lem3;' in uu0, 'y50.z ref missing in uu0'
ct1 = rd(os.path.join(SM, 'ct1.smali'))
assert '.method public static final Q(Lct1;Leg0;JJJLbb4;I)V' in ct1 or 'Lct1;->Q(Lct1;Leg0;JJJLbb4;I)V' in uu0 or '(Lct1;Leg0;JJJLbb4;I)V' in ct1, 'ct1 Q signature check'
# find signature containing Leg0 and (Lct1;Leg0;
qm = re.search(r'\.method[^\n]*\((?:Lct1;)?Leg0;JJJLbb4;I\)V', ct1) or re.search(r'\(Lct1;Leg0;JJJLbb4;I\)V', ct1)
if qm:
    print('[INFO] ct1 Q signature found:', qm.group(0))

b_old = ('    .locals 21\n', '.method public final b(Ljava/lang/Object;)Ljava/lang/Object;')
uu0 = replace_in_method(uu0, '.method public final b(Ljava/lang/Object;)Ljava/lang/Object;', '    .locals 21\n', '    .locals 27\n')

old_tail_anchor = 'move-wide v11, v8'
d1_call = 'invoke-static/range {v10 .. v20}, Lct1;->d1(Lct1;JJJJLgs6;I)V'
# Restrict to default branch (not :pswitch_0) — find method, find non-pswitch branch by locating 'goto :cond_' structure:
# In uu0.b packed-switch has pswitch_0 first; d1 appears possibly multiple times. Find ALL d1 occurrences and pick the one inside default branch.
mb, ms, me = method_block(uu0, '.method public final b(Ljava/lang/Object;)Ljava/lang/Object;')
d1_positions = [m.start() for m in re.finditer(re.escape(d1_call), mb)]
print('[INFO] d1 call count in uu0.b:', len(d1_positions))
# default branch: find the d1 that is followed by 'return-object' within 120 chars and preceded by 'move-wide v11, v8'
target_pos = -1
for dp in d1_positions:
    before = mb[max(0, dp-120):dp]
    after = mb[dp:dp+160]
    if 'move-wide v11, v8' in before and 'return-object' in after and 'd1' in before or ('move-wide v11, v8' in before and 'return-object' in after):
        # choose last one if multiple (default branch is main body before packed-switch data or after pswitch_0)
        target_pos = dp
assert target_pos != -1, 'default d1 target not found'
# choose first occurrence after :pswitch_0 block (default branch sits right after pswitch_0 return) -> verify all matches
cands = []
for dp in d1_positions:
    if 'move-wide v11, v8' in mb[max(0, dp-150):dp] and 'return-object' in mb[dp:dp+180]:
        cands.append(dp)
print('[INFO] candidate default d1 positions:', cands)
assert len(cands) >= 1
# Prefer the LAST one (default branch is last block before packed-switch table / method end in earlier dump)
tp = cands[-1]
# span from '    move-wide v11, v8' before tp to end of d1 line
ms_span = mb.rfind('move-wide v11, v8', 0, tp)
assert ms_span != -1
me_span = mb.index('\n', tp) + 1
old_block = mb[ms_span:me_span]
assert 'd1' in old_block

grad_code = (
    '    # m34: selected source pill three-color gradient (netease deep red / qq green / kugou deep blue)\n'
    '    move-object/from16 v0, p0\n'
    '    iget-object v0, v0, Luu0;->m:Lee;\n\n'
    '    invoke-virtual {v0}, Lee;->getValue()Ljava/lang/Object;\n\n'
    '    move-result-object v0\n'
    '    check-cast v0, Ljava/lang/Number;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F\n\n'
    '    move-result v0\n'
    '    invoke-static {v0}, Laurabuyfix/SourcePill;->colorsJ(F)[J\n\n'
    '    move-result-object v6\n'
    '    const/4 v1, 0x0\n'
    '    aget-wide v2, v6, v1\n'
    '    invoke-static {v2, v3}, Ldy0;->a(J)Ldy0;\n\n'
    '    move-result-object v4\n'
    '    const/4 v1, 0x1\n'
    '    aget-wide v2, v6, v1\n'
    '    invoke-static {v2, v3}, Ldy0;->a(J)Ldy0;\n\n'
    '    move-result-object v5\n'
    '    filled-new-array {v4, v5}, [Ldy0;\n\n'
    '    move-result-object v0\n'
    '    invoke-static {v0}, Lxx0;->T([Ljava/lang/Object;)Ljava/util/List;\n\n'
    '    move-result-object v1\n'
    '    const/4 v2, 0x0\n'
    '    const/4 v3, 0x0\n'
    '    const/16 v4, 0xe\n'
    '    invoke-static {v1, v2, v3, v4}, Ly50;->z(Ljava/util/List;FFI)Lem3;\n\n'
    '    move-result-object v4\n'
    '    move-wide/from16 v21, v13\n'
    '    move-wide/from16 v23, v15\n'
    '    move-wide/from16 v25, v17\n'
    '    move-object v0, v10\n'
    '    move-object v1, v4\n'
    '    move-wide/from16 v2, v21\n'
    '    move-wide/from16 v4, v23\n'
    '    move-wide/from16 v6, v25\n'
    '    const/16 v8, 0x0\n'
    '    const/16 v9, 0xf0\n'
    '    invoke-static/range {v0 .. v9}, Lct1;->Q(Lct1;Leg0;JJJLbb4;I)V\n'
)
new_mb = mb[:ms_span] + grad_code + mb[me_span:]
uu0 = uu0[:ms] + new_mb + uu0[me:]
wr(uu0p, uu0)
print('[OK] patched uu0.b default branch gradient pill')

# 5. Lock screen lyrics: default ON + remove settings row
ev4p = backup_rel('smali/ev4.smali')
ev4 = rd(ev4p)
if 'const/4 p1, 0x1\n\n    .line 61\n    iput-boolean p1, p0, Lev4;->h0:Z' not in ev4:
    pat = re.compile(r'move/from16 p1, p60(\s*\.line \d+\s*)iput-boolean p1, p0, Lev4;->h0:Z')
    assert len(pat.findall(ev4)) == 1, 'ev4 h0 pattern count mismatch'
    ev4 = pat.sub(lambda m: 'const/4 p1, 0x1' + m.group(1) + 'iput-boolean p1, p0, Lev4;->h0:Z', ev4)
    wr(ev4p, ev4)
    print('[OK] forced Ev4.h0 = true in constructor')

kv4p = backup_rel('smali/kv4.smali')
kv4 = rd(kv4p)
start_s = 'const-string v6, "player_coloros_lyrics"'
end_s = 'const-string v6, "player_lyrics_awake"'
assert kv4.count(start_s) == 1 and kv4.count(end_s) == 1
s0 = kv4.index(start_s)
s1 = kv4.index(end_s)
assert s0 < s1
fh_pos = kv4.index('Lh21;->f(', s0)
m_pos = kv4.index('move-object/from16 v14, v16', fh_pos)
assert m_pos < s1
seg_del = kv4[s0:m_pos]
labels_in = re.findall(r'^\s*(:[\w\d_]+)\s*$', seg_del, re.M)
print('[INFO] labels inside deleted kv4 span:', labels_in)
rest = kv4[:s0] + kv4[m_pos:]
for lb in labels_in:
    # check jumps outside to this label
    jumps_out = re.findall(r'(?:goto\S*|if-\w+)\s+[^\n]*' + re.escape(lb) + r'\b', rest)
    assert len(jumps_out) == 0, 'external jumps to %s: %s' % (lb, jumps_out[:3])
kv4 = kv4[:s0] + kv4[m_pos:]
wr(kv4p, kv4)
print('[OK] removed ColorOS lockscreen lyrics row from kv4')

# 6. Vivo bridge hooks: ab4.d, ab4.e, ua4.onCustomAction, PlaybackService.c0
ab4p = backup_rel('smali/ab4.smali')
ab4 = rd(ab4p)
assert 'VivoIslandBridge' not in ab4
meta_old = 'invoke-virtual {p0, p1}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V'
meta_new = (
    'invoke-static {p1}, Laurabuyfix/VivoIslandBridge;->enrichMetadata(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;\n\n'
    '    move-result-object p1\n\n'
    '    ' + meta_old + '\n\n'
    '    invoke-static {p0, p1}, Laurabuyfix/VivoIslandBridge;->onMetaUpdated(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V'
)
ab4 = replace_in_method(ab4, '.method public final d(Lba4;)V', meta_old, meta_new)
pb_old = 'invoke-virtual {p0, p1}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V'
pb_new = pb_old + '\n\n    invoke-static {p0, p1}, Laurabuyfix/VivoIslandBridge;->onPlaybackUpdated(Landroid/media/session/MediaSession;Landroid/media/session/PlaybackState;)V'
ab4 = replace_in_method(ab4, '.method public final e(Lhb5;)V', pb_old, pb_new)
wr(ab4p, ab4)
print('[OK] hooked ab4.d and ab4.e for vivo bridge')

ua4p = backup_rel('smali/ua4.smali')
ua4 = rd(ua4p)
assert 'VivoIslandBridge' not in ua4
mb, ms, me = method_block(ua4, '.method public final onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V')
assert ':m34_vivo_passthrough' not in mb
locm = re.search(r'(\n    \.locals \d+\n)', mb)
assert locm
ins = locm.group(1) + (
    '\n    invoke-static/range {p1 .. p2}, Laurabuyfix/VivoIslandBridge;->onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)Z\n\n'
    '    move-result v0\n\n'
    '    if-eqz v0, :m34_vivo_passthrough\n\n'
    '    return-void\n\n'
    '    :m34_vivo_passthrough\n'
)
new_mb = mb[:locm.end()] + ins + mb[locm.end():]
ua4 = ua4[:ms] + new_mb + ua4[me:]
wr(ua4p, ua4)
print('[OK] hooked ua4.onCustomAction')

ps_rel = 'smali/btm/m/auraplayer/playback/PlaybackService.smali'
psp = backup_rel(ps_rel)
ps = rd(psp)
assert 'VivoIslandBridge' not in ps
mb, ms, me = method_block(ps, '.method public final c0(Ljava/lang/String;Ljava/lang/String;)V')
locm = re.search(r'(\n    \.locals \d+\n)', mb)
assert locm
ins = locm.group(1) + '\n    invoke-static/range {p1 .. p1}, Laurabuyfix/VivoIslandBridge;->onLyricJson(Ljava/lang/String;)V\n'
new_mb = mb[:locm.end()] + ins + mb[locm.end():]
ps = ps[:ms] + new_mb + ps[me:]
wr(psp, ps)
print('[OK] hooked PlaybackService.c0 lyric json cache')

print('ALL PATCHES APPLIED')
