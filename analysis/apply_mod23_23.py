# -*- coding: utf-8 -*-
import os
import shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_23_before')

FILES = [
    r'smali\es0.smali',
    r'smali\ht0.smali',
    r'smali\lt0.smali',
    r'smali\yr0.smali',
    r'smali\ik0.smali',
    r'smali\zq.smali',
    r'smali\rp.smali',
    r'smali\btm\m\auraplayer\MainActivity.smali',
]

def read(rel):
    p = os.path.join(DEC, rel)
    with open(p, 'r', encoding='utf-8') as f:
        return f.read()

def write(rel, s):
    p = os.path.join(DEC, rel)
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)

def backup(rel):
    src = os.path.join(DEC, rel)
    dst = os.path.join(BK, rel)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    if not os.path.exists(dst):
        shutil.copy2(src, dst)

for rel in FILES:
    backup(rel)

# ---------------------------------------------------------------- 1) es0.d early return
rel = r'smali\es0.smali'
s = read(rel)
anchor = '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n    .locals 57\n\n    .line 1\n'
assert s.count(anchor) == 1, 'es0 anchor %d' % s.count(anchor)
ins = (
    '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n'
    '    .locals 57\n\n'
    '    # mod23_23: hide home user card completely (all sources)\n'
    '    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z\n\n'
    '    move-result v0\n\n'
    '    if-eqz v0, :mod23_show_home_card\n\n'
    '    sget-object v0, Ltb7;->a:Ltb7;\n\n'
    '    return-object v0\n\n'
    '    :mod23_show_home_card\n\n'
    '    .line 1\n'
)
s = s.replace(anchor, ins, 1)
write(rel, s)

# ---------------------------------------------------------------- 2) skip welcome item registration in 3 home lambdas
def guard_item(rel, old, new):
    s = read(rel)
    assert s.count(old) == 1, '%s anchor count=%d' % (rel, s.count(old))
    write(rel, s.replace(old, new, 1))

# lt0 (qq)
guard_item(
    r'smali\lt0.smali',
    '    const/4 v8, 0x2\n\n    .line 112\n    invoke-static {v0, v7, v6, v8}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n',
    '    const/4 v8, 0x2\n\n'
    '    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z\n\n'
    '    move-result v8\n\n'
    '    if-eqz v8, :mod23_lt0_skip_welcome\n\n'
    '    const/4 v8, 0x2\n\n'
    '    .line 112\n    invoke-static {v0, v7, v6, v8}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n\n'
    '    :mod23_lt0_skip_welcome\n    const/4 v8, 0x2\n'
)

# ht0 (kugou)
guard_item(
    r'smali\ht0.smali',
    '    const/4 v8, 0x2\n\n    .line 113\n    invoke-static {v0, v1, v7, v8}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n',
    '    const/4 v8, 0x2\n\n'
    '    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z\n\n'
    '    move-result v8\n\n'
    '    if-eqz v8, :mod23_ht0_skip_welcome\n\n'
    '    const/4 v8, 0x2\n\n'
    '    .line 113\n    invoke-static {v0, v1, v7, v8}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n\n'
    '    :mod23_ht0_skip_welcome\n    const/4 v8, 0x2\n'
)

# yr0 (netease)
guard_item(
    r'smali\yr0.smali',
    '    const-string v0, "welcome"\n\n    .line 139\n    .line 140\n    invoke-static {v2, v0, v5, v15}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n',
    '    const-string v0, "welcome"\n\n'
    '    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z\n\n'
    '    move-result v15\n\n'
    '    if-eqz v15, :mod23_yr0_skip_welcome\n\n'
    '    const/4 v15, 0x2\n\n'
    '    .line 139\n    .line 140\n    invoke-static {v2, v0, v5, v15}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n\n'
    '    :mod23_yr0_skip_welcome\n    const/4 v15, 0x2\n'
)

# ---------------------------------------------------------------- 3) ik0.e settings rows
rel = r'smali\ik0.smali'
s = read(rel)
old = (
    '    new-instance v42, Laurasmfix/SigRowClick;\n\n'
    '    invoke-direct/range {v42 .. v42}, Laurasmfix/SigRowClick;-><init>()V\n\n'
    '    move-object/from16 v43, v15\n\n'
    '    const/16 v44, 0x6000\n\n'
    '    const/16 v45, 0xc\n\n'
    '    invoke-static/range {v38 .. v45}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V\n'
)
assert s.count(old) == 1, 'ik0 anchor count=%d' % s.count(old)
new_rows = old + r'''
    # --- mod23_23: hide home user card switch ---
    const-string v38, "\u5f7b\u5e95\u9690\u85cf\u9996\u9875\u7528\u6237\u5361"

    const/16 v39, 0x0

    invoke-static {}, Laurabuyfix/ModSwitches;->hideState()Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Lb55;

    if-eqz v47, :mod23_hide_off

    invoke-virtual/range {v47 .. v47}, Lb55;->getValue()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Boolean;

    invoke-virtual/range {v40 .. v40}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v40

    goto :mod23_hide_ready

    :mod23_hide_off
    const/16 v40, 0x0

    :mod23_hide_ready
    const/16 v41, 0x0

    const/16 v46, 0x0

    new-instance v42, Laurabuyfix/ModToggleClick;

    invoke-direct/range {v46 .. v47}, Laurabuyfix/ModToggleClick;-><init>(ILb55;)V

    move-object/from16 v43, v15

    const/16 v44, 0x0

    const/16 v45, 0xa

    invoke-static/range {v38 .. v45}, Lh21;->f(Ljava/lang/String;Ljava/lang/String;ZZLnc2;Lyd2;II)V

    # --- mod23_23: auto resume on start switch ---
    const-string v38, "\u542f\u52a8\u81ea\u52a8\u7eed\u64ad"

    const/16 v39, 0x0

    invoke-static {}, Laurabuyfix/ModSwitches;->resumeState()Ljava/lang/Object;

    move-result-object v47

    check-cast v47, Lb55;

    if-eqz v47, :mod23_resume_off

    invoke-virtual/range {v47 .. v47}, Lb55;->getValue()Ljava/lang/Object;

    move-result-object v40

    check-cast v40, Ljava/lang/Boolean;

    invoke-virtual/range {v40 .. v40}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v40

    goto :mod23_resume_ready

    :mod23_resume_off
    const/16 v40, 0x1

    :mod23_resume_ready
    const/16 v41, 0x0

    const/16 v46, 0x1

    new-instance v42, Laurabuyfix/ModToggleClick;

    invoke-direct/range {v46 .. v47}, Laurabuyfix/ModToggleClick;-><init>(ILb55;)V

    move-object/from16 v43, v15

    const/16 v44, 0x0

    const/16 v45, 0xa

    invoke-static/range {v38 .. v45}, Lh21;->f(Ljava/lang/String;Ljava/lang/String;ZZLnc2;Lyd2;II)V
'''
write(rel, s.replace(old, new_rows, 1))

# ---------------------------------------------------------------- 4) MainActivity.onCreate -> AutoResume
rel = r'smali\btm\m\auraplayer\MainActivity.smali'
s = read(rel)
old = '    invoke-super {p0, p1}, Lu11;->onCreate(Landroid/os/Bundle;)V\n'
assert s.count(old) == 1, 'MainActivity anchor count=%d' % s.count(old)
new = old + '\n    invoke-static {p0}, Laurabuyfix/AutoResume;->onMainCreate(Landroid/content/Context;)V\n'
write(rel, s.replace(old, new, 1))

# ---------------------------------------------------------------- 5) rp.smali case 3: add load-more trigger item before bottom spacer
rel = r'smali\rp.smali'
s = read(rel)
old = (
    '    .line 667\n'
    '    const-string v0, "heartbeat_bottom_space_"\n\n'
    '    .line 668\n'
    '    .line 669\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    .line 670\n'
    '    .line 671\n'
    '    .line 672\n'
    '    move-result-object v0\n\n'
    '    .line 673\n'
    '    sget-object v1, Ld9;->f:Lj21;\n\n'
    '    .line 674\n'
    '    .line 675\n'
    '    invoke-static {v10, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n'
)
assert s.count(old) == 1, 'rp anchor count=%d' % s.count(old)
new = (
    '    const-string v0, "heartbeat_load_more_"\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    new-instance v11, Laurabuyfix/HeartbeatMoreLambda;\n\n'
    '    invoke-direct {v11, v9}, Laurabuyfix/HeartbeatMoreLambda;-><init>(Lim2;)V\n\n'
    '    new-instance v12, Lj21;\n\n'
    '    const v13, 0x5a1c2d3e\n\n'
    '    const/4 v14, 0x1\n\n'
    '    invoke-direct {v12, v13, v14, v11}, Lj21;-><init>(IZLxc2;)V\n\n'
    '    invoke-static {v10, v0, v12, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n\n'
    '    # mod23_23: original bottom space item (8dp)\n'
    '    .line 667\n'
    '    const-string v0, "heartbeat_bottom_space_"\n\n'
    '    .line 668\n'
    '    .line 669\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    .line 670\n'
    '    .line 671\n'
    '    .line 672\n'
    '    move-result-object v0\n\n'
    '    .line 673\n'
    '    sget-object v1, Ld9;->f:Lj21;\n\n'
    '    .line 674\n'
    '    .line 675\n'
    '    invoke-static {v10, v0, v1, v5}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V\n'
)
write(rel, s.replace(old, new, 1))

# ---------------------------------------------------------------- 6) zq.o: append new batches instead of replacing + keep infinite growth
rel = r'smali\zq.smali'
s = read(rel)
start = s.index('    :cond_17\n    const/16 v0, 0x1e\n')
end = s.index('    .line 500\n', start)
old = s[start:end]
assert 'invoke-static {v5, v0}, Lwx0;->s1' in old and 'Lb55;->setValue' in old, 'zq block unexpected'
new = r'''    :cond_17
    # mod23_23: heartbeat infinite load — filter unseen, append to existing list (no 30 total cap)
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_mod_hb_filter
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_mod_hb_filter_done

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lnk6;

    invoke-virtual {v0}, Lnk6;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :goto_mod_hb_filter

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_mod_hb_filter

    :cond_mod_hb_filter_done
    const/16 v0, 0x1e

    invoke-static {v10, v0}, Lwx0;->s1(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v9}, Lb55;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9, v12}, Lb55;->setValue(Ljava/lang/Object;)V

'''
s = s[:start] + new + s[end:]
write(rel, s)

print('apply_mod23_23 OK')


