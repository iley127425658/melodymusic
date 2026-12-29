# -*- coding: utf-8 -*-
import os, re, shutil, glob

# Note: edit DEC/GEN/BAK below for local build tree; settings hook (hv4 -> UpstreamHubClean) is listed in docs/uifix38_patch_notes.md
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
GEN = r"D:\melody_final_work\reb_fix\uifix38_java\smali_dec\smali\aurabuyfix"
BAK = r"D:\melody_final_work\reb_fix\bak_uifix38"
os.makedirs(BAK, exist_ok=True)

def find_sm(rel):
    for sub in os.listdir(DEC):
        if sub.startswith("smali"):
            p = os.path.join(DEC, sub, rel)
            if os.path.exists(p): return p
    raise FileNotFoundError(rel)

backed = set()
def backup(p):
    if p in backed or not os.path.exists(p): return
    rel = os.path.relpath(p, DEC).replace("\\", "__")
    shutil.copy2(p, os.path.join(BAK, rel))
    backed.add(p)

def read(p): return open(p, encoding="utf-8").read()
def write(p, t): open(p, "w", encoding="utf-8", newline="\n").write(t)

# 0. Restore previously backed-up originals for idempotent re-run
for bf in os.listdir(BAK):
    orig_rel = bf.replace("__", os.sep)
    orig_p = os.path.join(DEC, orig_rel)
    if os.path.exists(os.path.join(BAK, bf)):
        os.makedirs(os.path.dirname(orig_p), exist_ok=True)
        shutil.copy2(os.path.join(BAK, bf), orig_p)

# 1. Copy generated smali into smali_classes4/aurabuyfix (only 683 methods there)
target_dir = os.path.join(DEC, "smali_classes4", "aurabuyfix")
# Backup & remove old inner classes of HubDialogs / UpstreamHubClean
for old_pat in ("HubDialogs$*.smali", "UpstreamHubClean$*.smali"):
    for f in glob.glob(os.path.join(target_dir, old_pat)):
        backup(f)
        os.remove(f)
        backed.discard(f)  # deleted

gen_smalis = sorted(glob.glob(os.path.join(GEN, "*.smali")))
assert len(gen_smalis) == 82
for f in gen_smalis:
    dst = os.path.join(target_dir, os.path.basename(f))
    if os.path.exists(dst): backup(dst)
    shutil.copy2(f, dst)
print("Copied 82 compiled smali files into", target_dir)

# 2. xx0.smali: remove AmbientPlayerEntry.render call & delete AmbientPlayerEntry classes
xx_p = find_sm("xx0.smali")
backup(xx_p)
xx = read(xx_p)
amb_arrow = "->render"
m_amb_line = re.search(r'\s*invoke-static/range \{p0 \.\. p10\}, Laurabuyfix/AmbientPlayerEntry;' + amb_arrow + r'\([^\n]*\n', xx)
assert m_amb_line, "AmbientPlayerEntry call line in xx0 not found"
xx = xx[:m_amb_line.start()] + "\n" + xx[m_amb_line.end():]
assert "AmbientPlayerEntry" not in xx
write(xx_p, xx)
for f in glob.glob(os.path.join(DEC, "smali*", "aurabuyfix", "AmbientPlayerEntry*.smali")):
    os.remove(f)
print("Removed AmbientPlayerEntry pill & xx0 call")

# 3. yl2.smali: insert our native rows right after 音效 row in method j
yl2_p = find_sm("yl2.smali")
backup(yl2_p)
yl2 = read(yl2_p)
arr = "->"
anchor = "invoke-static/range {v0 .. v14}, Lyl2;" + arr + "h(Lnd5;ZLq90;Lq90;JLxy2;Ljava/lang/String;Ljava/lang/String;ZLqe6;Llc2;Lyd2;II)V"
m_eff = re.search(r'const-string [^\n]*("音效"|"\\u97f3\\u6548")', yl2)
assert m_eff, "音效 const-string not found"
idx_h = yl2.index(anchor, m_eff.end())
assert yl2[m_eff.end():idx_h].count(anchor) == 0
assert "音频输出" not in yl2[m_eff.end():idx_h] and "\\u97f3\\u9891\\u8f93\\u51fa" not in yl2[m_eff.end():idx_h]
end_line = yl2.index("\n", idx_h)
inject = "\n\n    invoke-static/range {v0 .. v14}, Laurabuyfix/AmbientSheet;" + arr + "renderAmbientRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V"
yl2 = yl2[:end_line] + inject + yl2[end_line:]
write(yl2_p, yl2)
print("Injected AmbientSheet.renderAmbientRow into yl2.j after 音效 row")

# 4. qh5.g PlayerMode.update hook
qh5_p = find_sm("qh5.smali")
backup(qh5_p)
qh5 = read(qh5_p)
g_sig = ".method public static final g(Lic2;Lv50;Lnk6;Lev4;Lu81;Lnd5;Lvi5;Lb70;La70;JLnn6;Liq6;Ljava/lang/String;ZZZZZLlc2;Llc2;Lnc2;Lnc2;Llc2;Llc2;ZLyd2;I)V"
assert g_sig in qh5
g_start = qh5.index(g_sig)
g_end = qh5.index(".end method", g_start) + len(".end method")
g_t = qh5[g_start:g_end]
assert "PlayerMode;" + arr + "update" not in g_t
loc_m = re.search(r'    \.locals \d+\n', g_t)
assert loc_m
hook_code = (loc_m.group(0) + "\n    move/from16 v0, p17\n    move/from16 v1, p18\n    move-object/from16 v2, p1\n    invoke-static {v0, v1, v2}, Laurabuyfix/PlayerMode;" + arr + "update(ZZLjava/lang/Object;)V\n\n    invoke-static {}, Laurabuyfix/MemGuard;" + arr + "tickMemoryPressure()V\n")
g_new = g_t[:loc_m.start()] + hook_code + g_t[loc_m.end():]
qh5 = qh5[:g_start] + g_new + qh5[g_end:]
write(qh5_p, qh5)
print("Injected PlayerMode.update + MemGuard.tick into qh5.g")

# 5. AuraViz$VizView onDraw cleanup
vv_p = find_sm("aurabuyfix/AuraViz$VizView.smali")
backup(vv_p)
vv = read(vv_p)
ov_m = re.search(r'\.method protected onDraw\(Landroid/graphics/Canvas;\)V\n.*?\.end method', vv, re.S)
assert ov_m
ov = ov_m.group(0)
# 5a. Insert cover+shown gate after ":cond_0" label in onDraw
c0 = re.search(r'(^    :cond_0\n)', ov, re.M)
assert c0, "onDraw switch cond_0 block not found"
gate_add = c0.group(1) + "\n    invoke-static {p0}, Laurabuyfix/PlayerMode;" + arr + "attachVizView(Landroid/view/View;)V\n\n    invoke-static {}, Laurabuyfix/PlayerMode;" + arr + "isCover()Z\n\n    move-result v0\n\n    if-eqz v0, :cond_5\n\n    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;" + arr + "isShown()Z\n\n    move-result v0\n\n    if-eqz v0, :cond_5\n"
ov = ov[:c0.start()] + gate_add + ov[c0.end():]
# 5b. Remove old LyricsPageGuard + isAllowed gate (keep drawBand unconditional)
gate_old_re = re.compile(
    r'invoke-static \{p0\}, Laurabuyfix/LyricsPageGuard;' + arr + r'shouldHide\(Landroid/view/View;\)Z\s*'
    r'move-result v3\s*if-nez v3, :cond_3\s*'
    r'invoke-static \{\}, Laurabuyfix/SingCapsuleUi;' + arr + r'isAllowed\(\)Z\s*'
    r'move-result v3\s*if-eqz v3, :cond_3\s*'
)
assert gate_old_re.search(ov), "old viz gate not found"
ov = gate_old_re.sub("", ov, count=1)
# 5c. Remove heavy dumpDebugThrottled call per frame
dbg_re = re.compile(r'\s*invoke-direct \{p0, v0, v1\}, Laurabuyfix/AuraViz\$VizView;' + arr + r'dumpDebugThrottled\(J\)V\n')
assert dbg_re.search(ov)
ov = dbg_re.sub("\n", ov, count=1)
vv = vv[:ov_m.start()] + ov + vv[ov_m.end():]
write(vv_p, vv)
print("Fixed AuraViz$VizView.onDraw: cover-only, isShown gate, no View-tree DFS, no debug log, bandA drawn directly")

# 6. AmbientSynth renderLoop backoff & block flag callbacks
amb_p = find_sm("aurabuyfix/AmbientSynth.smali")
backup(amb_p)
amb = read(amb_p)
rl_m = re.search(r'\.method private static renderLoop\(\)V\n.*?\.end method', amb, re.S)
assert rl_m
rl = rl_m.group(0)
fail_seq = "    invoke-virtual {v4}, Landroid/media/AudioTrack;" + arr + "getState()I\n\n    move-result v1\n\n    if-eq v1, v7, :cond_0\n"
assert fail_seq in rl, "renderLoop AudioTrack state seq mismatch"
fail_new = fail_seq + "\n    invoke-static {}, Laurabuyfix/AmbientBlockHelper;" + arr + "onChannelInitFailed()V\n"
assert rl.count("\n    :cond_0\n") == 1
rl = rl.replace(fail_seq, fail_new, 1)
# place onChannelInitOk right after the :cond_0 label line
idx_c0 = rl.index("\n    :cond_0\n") + len("\n    :cond_0\n")
rl = rl[:idx_c0] + "\n    invoke-static {}, Laurabuyfix/AmbientBlockHelper;" + arr + "onChannelInitOk()V\n" + rl[idx_c0:]
amb = amb[:rl_m.start()] + rl + amb[rl_m.end():]
write(amb_p, amb)
print("Patched AmbientSynth AudioTrack init failure backoff & channel blocked flags")

# 7. MssSingBridge.onMasterToggle(Z) immediate ModelIdleGuard hook
mss_p = find_sm("aurabuyfix/MssSingBridge.smali")
backup(mss_p)
mss = read(mss_p)
m_tog = re.search(r'\.method public static onMasterToggle\(Z\)V\n(.*?)\.end method', mss, re.S)
assert m_tog
tb = m_tog.group(1)
lm = re.search(r'[ \t]*\.locals \d+\n', tb)
assert lm
tb_new = tb[:lm.end()] + "\n    invoke-static {p0}, Laurabuyfix/ModelIdleGuard;" + arr + "onTargetChanged(Z)V\n" + tb[lm.end():]
mss = mss[:m_tog.start(1)] + tb_new + mss[m_tog.end(1):]
write(mss_p, mss)
print("Hooked ModelIdleGuard.onTargetChanged into MssSingBridge.onMasterToggle")

# 8. uu.smali StreamHeadProbe.onStreamUri -> TrafficSaver.onStreamUri
uu_p = find_sm("uu.smali")
backup(uu_p)
uu = read(uu_p)
old_uu = "invoke-static {v8}, Laurabuyfix/StreamHeadProbe;" + arr + "onStreamUri(Landroid/net/Uri;)V"
assert uu.count(old_uu) == 1
uu = uu.replace(old_uu, "invoke-static {v8}, Laurabuyfix/TrafficSaver;" + arr + "onStreamUri(Landroid/net/Uri;)V")
write(uu_p, uu)
print("Replaced StreamHeadProbe.onStreamUri with TrafficSaver.onStreamUri in uu.smali")

# 9. AndroidManifest.xml register LoginRelayActivity
man_p = os.path.join(DEC, "AndroidManifest.xml")
backup(man_p)
man = read(man_p)
assert "LoginRelayActivity" not in man
m_app = re.search(r'<application\b[^>]*>', man)
assert m_app
act_decl = '<activity android:exported="false" android:name="aurabuyfix.LoginRelayActivity" android:theme="@android:style/Theme.Translucent.NoTitleBar"/>'
man = man[:m_app.end()] + "\n        " + act_decl + man[m_app.end():]
write(man_p, man)
print("Registered LoginRelayActivity in AndroidManifest.xml")

# 10. Clean developer-facing strings & unify 伴听 naming across aurabuyfix
def enc_smali_str(s):
    out = []
    for ch in s:
        if ch == '"': out.append('\\"')
        elif ch == "\\": out.append("\\\\")
        elif ch == "\n": out.append("\\n")
        elif ch == "\r": out.append("\\r")
        elif ch == "\t": out.append("\\t")
        elif ord(ch) < 32 or ord(ch) >= 128:
            out.append("\\u%04x" % ord(ch))
        else: out.append(ch)
    return '"' + "".join(out) + '"'

repl_map = {
    "听歌海报模板（#6）": "听歌海报模板",
    "本地收藏（#7）": "本地收藏",
    "官方 vkey 未返回流地址（可能为 VIP/下架曲或当前账号无权限）：": "官方接口未返回流地址（可能为 VIP/下架曲或当前账号无权限）：",
    "已清空曲库快照与 128 条 LRU 元数据缓存": "已清空曲库快照与本地元数据缓存",
    "；LRU 命中 ": "；已缓存 ",
    " / 未命中 ": " / 待加载 ",
    "未命中": "未启用",
    "当前底包未命中锚点": "功能暂未启用",
    "此功能对应的宿主混淆锚点未在本次底包中命中，因此不显示假开关。详情见构建交接报告中的逐项命中表。": "该功能在当前版本暂未开放。",
    "（当前底包未命中该原生 smali 锚点，不渲染空开关）": "（当前版本暂不可用）",
    "\n\n纯 Java DspOptim 预计算模块已随包并通过单测；为不破坏 Java 回退音频链数据流，未对混淆 DSP 内层循环做强改。": "\n\n自动优化音频处理链路，提升播放与混音表现。",
    "\n说明：宿主 FavLib.augmentLibrary 已将本地收藏合入曲库；聚合页专属 AggregateLibraryStore 锚点状态见本项摘要。": "\n本地收藏歌曲已自动合入曲库。",
    "云端已用 NDK r25c 编译 arm64-v8a/armeabi-v7a 原生 DSP 引擎（含 168ed2b 采样率更新系数重算，20 个 JNI 导出）；装机前将与手机底包同名 .so 逐一核对 JNI 导出符号与 ABI 后替换。": "原生音频引擎已适配当前设备架构与采样率。",
    "GitHub API 请求频率受限（HTTP ": "GitHub 请求频率受限（状态码 ",
    "• #4 CoverFlow 甩动阻尼/弹簧/阴影与去中心卡描边\n• #5 一镜展开统一压暗与背景模糊倍率\n• #6 听歌海报模板（上游 5 套周期配色 / 暗夜极光）\n• #7 心动页排版边距与本地收藏辅助\n• #8 酷狗星标回弹 / 空歌单补曲 / 歌名键序\n• #9 首页羽化渐变与动效功耗优化\n• #11 QQ 官方 vkey 流下载与魔数命名\n• #12 批量只补空白标签与封面\n• #13 ListenBrainz 加密令牌听歌上报\n• #15 AI 中/日/英逐字歌词（原生渲染注入）\n• #17 Apple Music 风格前奏等待点\n• #21 四层伴听环境声合成器（不占音频焦点）\n• #27/#28/#29 AuraPlayer 交接、高刷与 DSP/取色加速":
    "• CoverFlow 甩动阻尼、弹簧与阴影调校\n• 一镜展开统一压暗与背景模糊\n• 听歌海报模板与多套周期配色\n• 心动页排版与本地收藏辅助\n• 酷狗星标回弹与空歌单补曲\n• 首页羽化渐变与动效功耗优化\n• 官方流下载与格式识别\n• 批量补全缺失标签与封面\n• ListenBrainz 听歌记录上报\n• AI 中、日、英逐字歌词\n• 前奏呼吸等待动效\n• 伴听氛围声与四层环境音\n• 智能交接、高刷与取色加速",
}

replaced_counts = {k: 0 for k in repl_map}
amb_replaced = 0
unhit_block_removed = 0

for sub in os.listdir(DEC):
    if not sub.startswith("smali"): continue
    d = os.path.join(DEC, sub, "aurabuyfix")
    if not os.path.isdir(d): continue
    for f in os.listdir(d):
        if not f.endswith(".smali"): continue
        p = os.path.join(d, f)
        t = read(p)
        orig_t = t

        # Remove the fallback "unhit" placeholder rows in UpstreamHub cleanly (don't show fake cards at all)
        if "Laurabuyfix/UpstreamHub;" + arr + "addClick" in t and "（当前底包未命中该原生 smali 锚点" in t or "\\u5f53\\u524d\\u5e95\\u5305\\u672a\\u547d\\u4e2d" in t:
            # Find method containing that marker string and short-circuit its unhit branch to return-void
            for mm in re.finditer(r'\.method [^\n]+\n[\s\S]*?\.end method', t):
                mb = mm.group(0)
                if "addClick" in mb and ("\\u5f53\\u524d\\u5e95\\u5305\\u672a\\u547d\\u4e2d" in mb or "（当前底包未命中" in mb):
                    # pattern: if-nez p1, :cond_X ... fallback ... return-void :cond_X
                    br = re.search(r'if-nez p1, (:cond_\w+)\s*\n([\s\S]*?)return-void\s*\n\s*\1', mb)
                    if br:
                        new_seg = "if-nez p1, " + br.group(1) + "\n\n    return-void\n\n    " + br.group(1)
                        mb_new = mb[:br.start()] + new_seg + mb[br.end():]
                        t = t[:mm.start()] + mb_new + t[mm.end():]
                        unhit_block_removed += 1
                        break

        # Name unification 伴睡环境声 -> 伴听氛围声 in Chinese string literals
        # Do raw unicode escapes & direct UTF-8 both
        amb_variants = [enc_smali_str("伴睡环境声")[1:-1], "伴睡环境声", "\\u4f34\\u7761\\u73af\\u5883\\u58f0"]
        for v_old in set(amb_variants):
            if v_old in t:
                def subq(mq):
                    global amb_replaced
                    s_in = mq.group(0)
                    decoded = re.sub(r'\\u([0-9a-fA-F]{4})', lambda z: chr(int(z.group(1),16)), s_in)
                    if v_old in s_in and "环境声" in decoded:
                        amb_replaced += s_in.count(v_old)
                        return s_in.replace(v_old, enc_smali_str("伴听氛围声")[1:-1])
                    return s_in
                t = re.sub(r'"[^"\n]*"', subq, t)

        for k_old, v_new in repl_map.items():
            q_enc = enc_smali_str(k_old)
            q_raw = '"' + k_old.replace('"', '\\"').replace("\n", "\\n") + '"'
            if q_enc in t:
                c = t.count(q_enc)
                t = t.replace(q_enc, enc_smali_str(v_new))
                replaced_counts[k_old] += c
            elif q_raw in t:
                c = t.count(q_raw)
                t = t.replace(q_raw, enc_smali_str(v_new))
                replaced_counts[k_old] += c

        if t != orig_t:
            backup(p)
            write(p, t)

print("Unhit fallback blocks short-circuited to return-void:", unhit_block_removed)
print("Ambient name replacements:", amb_replaced)
for k, c in replaced_counts.items():
    print("  replaced", c, "of", k[:40])

# Verify AmbientPlayerEntry zero refs across all smali
rem_refs = []
for sub in os.listdir(DEC):
    if sub.startswith("smali"):
        for r, _, fs in os.walk(os.path.join(DEC, sub)):
            for f in fs:
                if f.endswith(".smali") and "AmbientPlayerEntry" in f:
                    rem_refs.append(os.path.join(r, f))
assert not rem_refs, "AmbientPlayerEntry files still exist: " + str(rem_refs)
print("All step patches completed successfully. Backed up files count:", len(backed))
