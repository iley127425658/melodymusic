from pathlib import Path
import io, re, subprocess

dec = Path(r'D:\melody_final_work\singfix_v3\dec_clean')
bak = Path(r'D:\melody_final_work\b6_work\b6_adv_backup\aw.smali')
awp = dec / 'smali/aw.smali'

# 1. Restore clean b5 aw.smali baseline
base = io.open(str(bak), encoding='utf-8', newline='').read().replace('\r\n', '\n')
assert ':cond_b5_adv_not_main' in base  # backup is b5 with adv routes; remove b5's inline adv blocks cleanly by replacing whole span with setShizukuOnly tail
# Remove b5's inline advanced_settings + advanced_shizuku_settings blocks between :cond_8 and :cond_b5_adv_not_shz body tail
m_start = re.search(r'(?m)^\s*:cond_8\s*\n', base)
assert m_start
tail_marker = '    const/16 v36, 0x0\n    invoke-static/range {v36 .. v36}, Laurabuyfix/SettingsModPatch;->setShizukuOnly(Z)V\n    sparse-switch v17, :sswitch_data_0'
t_idx = base.index(tail_marker, m_start.start())
clean_seg = '    :cond_8\n'
base = base[:m_start.start()] + clean_seg + base[t_idx:]
assert 'advanced_shizuku_settings' not in base and '"advanced_settings"' not in base

# 2. Insert sparse-switch entry sorted ascending
key_line = '        -0x57c87a67 -> :sswitch_39\n'
assert key_line in base
assert '-0x56a97460' not in base
base = base.replace(key_line, key_line + '        -0x56a97460 -> :sswitch_b6_adv\n', 1)

# 3. Insert handler block right before :sswitch_data_0 label (outside linear flow, only entered via switch table)
label_line = '    :sswitch_data_0\n'
assert label_line in base
assert ':cond_b6_adv_ok' not in base and '\n    :sswitch_b6_adv\n' not in base
handler = '''    :sswitch_b6_adv
    move-object/from16 v4, p4

    const-string v1, "advanced_settings"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b6_adv_ok

    move v10, v0

    goto/16 :goto_7

    :cond_b6_adv_ok
    const v1, 0x6b5100b6

    invoke-virtual {v8, v1}, Lyd2;->d0(I)V

    iget-object v2, v0, Law;->k:Lnc2;

    move-object v1, v2

    move-object v2, v8

    move-object v3, v4

    invoke-static {v1, v2, v3}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v0}, Laurabuyfix/SettingsModPatch;->setShizukuOnly(Z)V

    invoke-virtual {v8, v0}, Lyd2;->q(Z)V

    return-object v12

'''
base = base.replace(label_line, handler + label_line, 1)
io.open(str(awp), 'w', encoding='utf-8', newline='\n').write(base)

# Verify standalone assemble
java = r'D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin\java.exe'
cp = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\jadx\lib\*'
clean = '\n'.join(ln for ln in base.splitlines() if not ln.strip().startswith('.line '))
tp = Path(r'C:\Users\iyaee\AppData\Local\Temp\aw_sw_test.smali')
io.open(str(tp), 'w', encoding='utf-8', newline='\n').write(clean)
r = subprocess.run([java, '-cp', cp, 'org.jf.smali.Main', 'assemble', '-a', '26', str(tp), '-o', str(tp.with_suffix('.dex'))], capture_output=True, text=True)
print('aw standalone assemble rc=', r.returncode, r.stdout, r.stderr)
assert r.returncode == 0

# Verify sparse-switch keys sorted & unique, labels defined once
sp_block = base[base.index('.sparse-switch'):base.index('.end sparse-switch')]
keys = [int(l.strip().split(' -> ')[0], 16) for l in sp_block.splitlines() if '->' in l]
assert keys == sorted(keys) and len(keys) == len(set(keys))
labels = re.findall(r'(?m)^\s*:([\w$]+)\s*$', base)
dups = [l for l in set(labels) if labels.count(l) > 1]
# smali local labels are method-scoped so dups across methods are normal; check our labels in method i only
mi = base[base.index('.method public final i('):base.index('.end method', base.index('.method public final i('))]
ml = re.findall(r'(?m)^\s*:([\w$]+)\s*$', mi)
assert ml.count('sswitch_b6_adv') == 1 and ml.count('cond_b6_adv_ok') == 1 and ml.count('cond_8') == 1
print('AW_SWITCH_CASE_OK, sparse entries:', len(keys))
