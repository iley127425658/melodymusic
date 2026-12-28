# -*- coding: utf-8 -*-
import io, os, re, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_41_before')
os.makedirs(BK, exist_ok=True)

def p(rel):
    return os.path.join(DEC, rel.replace('/', os.sep))

for rel in ['smali/vk0.smali', 'smali/pz4.smali']:
    dst = os.path.join(BK, rel.replace('/', '__') + '.orig')
    src = p(rel)
    if not os.path.exists(dst):
        shutil.copy2(src, dst)
    else:
        shutil.copy2(dst, src)

def read(rel):
    return io.open(p(rel), encoding='utf-8', newline='').read().replace('\r\n', '\n')

def write(rel, txt):
    io.open(p(rel), 'w', encoding='utf-8', newline='\n').write(txt)
    print('updated', rel)

# 1. Fix vk0 register clobber
rel = 'smali/vk0.smali'
lines = read(rel).splitlines()

inv_idx = [i for i, l in enumerate(lines) if l.strip() == 'invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V']
assert len(inv_idx) == 1, inv_idx
i_inv = inv_idx[0]

br_idx = next(i for i in range(i_inv, min(len(lines), i_inv + 10))
              if lines[i].strip() == 'invoke-static/range {v12 .. v18}, Lbr;->j(Lkf4;FJLyd2;II)V')
wide_idx = max(i for i in range(max(0, i_inv - 20), i_inv)
               if lines[i].strip() == 'move-wide v14, v9')

# replace lines [wide_idx .. br_idx] with clean wide + invoke
clean_pre = [
    '    move-wide v14, v9',
    '',
    '    invoke-static/range {v12 .. v18}, Lbr;->j(Lkf4;FJLyd2;II)V',
]
new_lines = lines[:wide_idx] + clean_pre + lines[br_idx + 1:]

# now find first 'move-object/from16 v15, v16' after our br.j call (original restoration of composer)
br_new_idx = next(i for i, l in enumerate(new_lines)
                  if i >= wide_idx and l.strip() == 'invoke-static/range {v12 .. v18}, Lbr;->j(Lkf4;FJLyd2;II)V')
restore_idx = next(i for i in range(br_new_idx + 1, br_new_idx + 20)
                   if new_lines[i].strip() == 'move-object/from16 v15, v16')
insert_at = restore_idx + 1
new_lines = new_lines[:insert_at] + [
    '',
    '    invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V',
] + new_lines[insert_at:]

write(rel, '\n'.join(new_lines) + '\n')

# 2. Welcome brand name
rel = 'smali/pz4.smali'
t = read(rel)
old_s = 'const-string v0, "AliveSmusic"'
assert t.count(old_s) == 1
write(rel, t.replace(old_s, 'const-string v0, "MelodyMusic"', 1))

print('FIX_VK0_AND_PZ4_DONE')
