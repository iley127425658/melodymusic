import io, re, shutil
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
BK = Path(r"D:\melody_final_work\b7_work\backup_smali")
BK.mkdir(parents=True, exist_ok=True)
PREQ = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix\PageReqCache.java").read_text(encoding="utf-8")
m = re.search(r"public static\s+([\w.]+)\s+getHq4\s*\(([^)]*)\)", PREQ)
assert m, "getHq4 sig not found"
print("getHq4 java sig:", m.group(1), m.group(2))
assert m.group(1) == "org.json.JSONObject", "unexpected getHq4 return"

B7 = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix\B7Init.java").read_text(encoding="utf-8")

def locate(rel):
    for i in range(1, 7):
        r = "smali" if i == 1 else f"smali_classes{i}"
        p = DEC / r / rel
        if p.exists():
            return Path(r) / rel
    raise RuntimeError("cannot locate " + rel)

def backup(rel_path):
    src = DEC / rel_path
    dst = BK / rel_path
    if not dst.exists():
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(str(src), str(dst))

def save(rel_path, txt):
    io.open(str(DEC / rel_path), "w", encoding="utf-8", newline="\n").write(txt)

def rename_m(txt, full_sig, new_name):
    pat = re.compile(r"(?m)^(\.method\s+[^\n]*?\s)" + re.escape(full_sig.split("(",1)[0] + "(") + r"([^\n]*)$")
    ms = list(pat.finditer(txt))
    assert len(ms) == 1, f"rename {full_sig}: expected 1, got {len(ms)}"
    mm = ms[0]
    new_hdr = mm.group(1) + new_name + "(" + mm.group(2)
    return txt[:mm.start()] + new_hdr + txt[mm.end():]

def replace_method(txt, full_sig, block):
    sig_part = re.escape(full_sig.split("(",1)[0] + "(" + full_sig.split("(",1)[1])
    pat = re.compile(r"(?ms)^\.method\s+[^\n]*\b" + sig_part + r"\n.*?^\.end method")
    ms = list(pat.finditer(txt))
    assert len(ms) == 1, f"replace {full_sig}: expected 1, got {len(ms)}"
    return txt[:ms[0].start()] + block + txt[ms[0].end():]

def append_method(txt, block):
    # Insert after last .end method
    idx = txt.rfind(".end method")
    assert idx != -1
    end = idx + len(".end method")
    return txt[:end] + "\n\n" + block.rstrip() + "\n" + txt[end:]

def make_v(ret_kind, hdr, call_desc, args):
    # ret_kind: V, Z, OBJ
    reg_str = ", ".join("p%d" % i for i in range(args)) if args <= 5 else "{p0 .. p%d}" % (args - 1)
    if args <= 5:
        inv = "invoke-static {%s}, %s" % (reg_str, call_desc)
    else:
        inv = "invoke-static/range {p0 .. p%d}, %s" % (args - 1, call_desc)
    if ret_kind == "V":
        body = ".locals 0\n    " + inv + "\n    return-void"
    elif ret_kind == "Z" or ret_kind == "F":
        body = ".locals 1\n    " + inv + "\n    move-result v0\n    return v0"
    else:
        cls = ret_kind.split("|")[1] if "|" in ret_kind else None
        cast = ("\n    check-cast v0, " + cls) if cls else ""
        body = ".locals 1\n    " + inv + "\n    move-result-object v0" + cast + "\n    return-object v0"
    return hdr + "\n    " + body + "\n.end method"

# 1. AuraApplication.onCreate
rel = locate("btm/m/auraplayer/AuraApplication.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
m = re.search(r"(?ms)^\.method\s+public final onCreate\(\)V\n.*?^\.end method", txt)
assert m, "onCreate not found"
body = m.group(0)
n_ret = body.count("return-void")
last_ret = body.rfind("return-void")
ins = "invoke-static {p0}, Laurabuyfix/B7Init;->onAppCreate(Landroid/app/Application;)V\n    "
body2 = body[:last_ret] + ins + body[last_ret:]
txt = txt[:m.start()] + body2 + txt[m.end():]
save(rel, txt)
print(f"[1 OK] AuraApplication.onCreate return-void count={n_ret}")

# 2. DesignTokens
rel = locate("aurabuyfix/DesignTokens.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = replace_method(txt, "animationsEnabled(Landroid/content/Context;)Z", make_v("Z", ".method public static animationsEnabled(Landroid/content/Context;)Z", "Laurabuyfix/MotionFx;->animationsEnabled(Landroid/content/Context;)Z", 1))
txt = replace_method(txt, "press(Landroid/view/View;F)V", make_v("V", ".method public static press(Landroid/view/View;F)V", "Laurabuyfix/MotionFx;->press(Landroid/view/View;F)V", 2))
txt = rename_m(txt, "onTheme(Ljava/lang/Object;)V", "onThemeOrig")
txt = append_method(txt, ".method public static onTheme(Ljava/lang/Object;)V\n    .locals 0\n    invoke-static {p0}, Laurabuyfix/ThemeFade;->hookTheme(Ljava/lang/Object;)V\n    invoke-static {p0}, Laurabuyfix/DesignTokens;->onThemeOrig(Ljava/lang/Object;)V\n    return-void\n.end method")
save(rel, txt); print("[2 OK] DesignTokens")

# 3. CapsulePress
rel = locate("aurabuyfix/CapsulePress.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = replace_method(txt, "state(Ljava/lang/Object;Z)V", make_v("V", ".method public static state(Ljava/lang/Object;Z)V", "Laurabuyfix/CapsulePressOpt;->state(Ljava/lang/Object;Z)V", 2))
save(rel, txt); print("[3 OK] CapsulePress")

# 4. NativeGlassView
rel = locate("aurabuyfix/NativeGlassView.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = rename_m(txt, "animatePress(Z)V", "animatePressOrig")
txt = append_method(txt, ".method private animatePress(Z)V\n    .locals 0\n    invoke-static {p0, p1}, Laurabuyfix/CapsulePressOpt;->nativeGlass(Landroid/view/View;Z)V\n    return-void\n.end method")
save(rel, txt); print("[4 OK] NativeGlassView")

# 5. ArtFx
rel = locate("aurabuyfix/ArtFx.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
txt = rename_m(txt, sig, "staggerRowFull")
txt = append_method(txt, make_v("OBJ", ".method public static " + sig, "Laurabuyfix/ArtFxOpt;->staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", 3))
save(rel, txt); print("[5 OK] ArtFx")

# 6. FavTabMotion
rel = locate("aurabuyfix/FavTabMotion.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "favTabTransitionSpec()Ljava/lang/Object;"
txt = rename_m(txt, sig, "favTabTransitionSpecOrig")
txt = append_method(txt, make_v("OBJ", ".method public static " + sig, "Laurabuyfix/MotionSeamless;->favTabSpec()Ljava/lang/Object;", 0))
save(rel, txt); print("[6 OK] FavTabMotion")

# 7. SeamlessPlus
rel = locate("aurabuyfix/SeamlessPlus.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = rename_m(txt, "allowPush(Ljava/lang/String;ZZZ)Z", "allowPushOrig")
txt = append_method(txt, make_v("Z", ".method public static allowPush(Ljava/lang/String;ZZZ)Z", "Laurabuyfix/MotionSeamless;->allowPush(Ljava/lang/String;ZZZ)Z", 4))
txt = rename_m(txt, "expandScope(Ljava/lang/String;Z)Z", "expandScopeOrig")
txt = append_method(txt, make_v("Z", ".method public static expandScope(Ljava/lang/String;Z)Z", "Laurabuyfix/MotionSeamless;->expandScope(Ljava/lang/String;Z)Z", 2))
save(rel, txt); print("[7 OK] SeamlessPlus")

# 8. VisualFixes
rel = locate("aurabuyfix/VisualFixes.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = rename_m(txt, "seamlessDim(FF)F", "seamlessDimOrig")
txt = append_method(txt, make_v("F", ".method public static seamlessDim(FF)F", "Laurabuyfix/MotionSeamless;->seamlessDim(FF)F", 2))
save(rel, txt); print("[8 OK] VisualFixes")

# 9. SettingsDedup
rel = locate("aurabuyfix/SettingsDedup.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
for nm in ("apply", "applyIndex"):
    sig = nm + "(Ljava/lang/Object;)Ljava/lang/Object;"
    txt = rename_m(txt, sig, nm + "Orig")
    txt = append_method(txt, make_v("OBJ", ".method public static " + sig, "Laurabuyfix/SettingsCleanPatch;->" + nm + "(Ljava/lang/Object;)Ljava/lang/Object;", 1))
save(rel, txt); print("[9 OK] SettingsDedup")

# 10. AdvancedSettingsPage.buildAnim -> no-op
rel = locate("aurabuyfix/AdvancedSettingsPage.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
txt = replace_method(txt, "buildAnim(Ljava/lang/Object;)V", ".method private static buildAnim(Ljava/lang/Object;)V\n    .locals 0\n    return-void\n.end method")
save(rel, txt); print("[10 OK] AdvancedSettingsPage.buildAnim")

# 11. UpstreamHubClean.renderGroupVisual
rel = locate("aurabuyfix/UpstreamHubClean.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
m = re.search(r"(?ms)^\.method\s+private static renderGroupVisual\(Ljava/lang/Object;\)V\n.*?^\.end method", txt)
assert m, "renderGroupVisual not found"
body = m.group(0)
assert body.count("return-void") == 1
body2 = body.replace("return-void", "invoke-static {p0}, Laurabuyfix/MotionFxSettings;->renderRow(Ljava/lang/Object;)V\n    return-void")
txt = txt[:m.start()] + body2 + txt[m.end():]
save(rel, txt); print("[11 OK] UpstreamHubClean.renderGroupVisual")

# 12. NativeUi
rel = locate("aurabuyfix/NativeUi.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig4 = "showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;"
sig5 = "showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;"
txt = rename_m(txt, sig4, "showLightDialog4Raw")
txt = rename_m(txt, sig5, "showLightDialog5Raw")
txt = append_method(txt, make_v("OBJ|Landroid/app/Dialog;", ".method public static " + sig4, "Laurabuyfix/MotionDialogShell;->show4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;", 4))
txt = append_method(txt, make_v("OBJ|Landroid/app/Dialog;", ".method public static " + sig5, "Laurabuyfix/MotionDialogShell;->show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;", 5))
save(rel, txt); print("[12 OK] NativeUi")

# 13. ci7.a -> aRaw
rel = locate("ci7.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "a(Ljava/lang/String;)Lis2;"
txt = rename_m(txt, sig, "aRaw")
txt = append_method(txt, make_v("OBJ|Lis2;", ".method public final " + sig, "Laurabuyfix/LyricFetchOpt;->fetch(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;", 2))
# wrapper is non-static: args p0(this) and p1(String), so replace generated {p0,p1} -> correct for non-static (p0=ci7 this, p1=url)
# LyricFetchOpt.fetch(Object ci7Obj, String url) takes {p0, p1}: p0=ci7 instance -> exact!
save(rel, txt); print("[13 OK] ci7.aRaw")

# 14. hq4.T
rel = locate("hq4.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "T(Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;"
txt = rename_m(txt, sig, "TOrig")
# non-static T: p0=hq4 this (maps to Object repo), p1=String ep, p2=Map params, p3=boolean flag -> {p0,p1,p2,p3} matches getHq4(Object,String,Map,Z)
txt = append_method(txt, make_v("OBJ|Lorg/json/JSONObject;", ".method public final " + sig, "Laurabuyfix/PageReqCache;->getHq4(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;", 4))
save(rel, txt); print("[14 OK] hq4.T")

# 15. SmartSwapEngine.shortlist
rel = locate("aurabuyfix/SmartSwapEngine.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "shortlist(Ljava/util/List;)Ljava/util/List;"
txt = rename_m(txt, sig, "shortlistOrig")
txt = append_method(txt, make_v("OBJ|Ljava/util/List;", ".method public static " + sig, "Laurabuyfix/StreamTrialOpt;->shortlist(Ljava/util/List;)Ljava/util/List;", 1))
save(rel, txt); print("[15 OK] SmartSwapEngine.shortlist")

# 16. PlaybackProbe.current
rel = locate("aurabuyfix/PlaybackProbe.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "current()Laurabuyfix/PlaybackProbe$Track;"
txt = rename_m(txt, sig, "currentOriginal")
blk = """.method public static current()Laurabuyfix/PlaybackProbe$Track;
    .locals 1
    :try_start_qs
    invoke-static {}, Laurabuyfix/QueueSnap;->current()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :qs_null
    check-cast v0, Laurabuyfix/PlaybackProbe$Track;
    return-object v0
    :qs_null
    :try_end_qs
    .catchall {:try_start_qs .. :try_end_qs} :qs_catch
    invoke-static {}, Laurabuyfix/PlaybackProbe;->currentOriginal()Laurabuyfix/PlaybackProbe$Track;
    move-result-object v0
    return-object v0
    :qs_catch
    move-exception v0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->currentOriginal()Laurabuyfix/PlaybackProbe$Track;
    move-result-object v0
    return-object v0
.end method"""
txt = append_method(txt, blk)
save(rel, txt); print("[16 OK] PlaybackProbe.current")

# 17. HomeRefresh.startRefresh
rel = locate("aurabuyfix/HomeRefresh.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "startRefresh(Laurabuyfix/HomeRefresh$Holder;)V"
txt = rename_m(txt, sig, "startRefreshOrig")
blk = ".method private static " + sig + "\n    .locals 0\n    invoke-static {}, Laurabuyfix/PageReqCache;->onManualRefresh()V\n    invoke-static {p0}, Laurabuyfix/HomeRefresh;->startRefreshOrig(Laurabuyfix/HomeRefresh$Holder;)V\n    return-void\n.end method"
txt = append_method(txt, blk)
save(rel, txt); print("[17 OK] HomeRefresh.startRefresh")

# 18. sn7 lyric cache row
rel = locate("sn7.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
m = re.search(r"invoke-static/(range)\s+\{(v\d+)\s+\.\.\s+(v\d+)\}\s*,\s*Lh21;->d\(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II\)V", txt)
assert m, "sn7 h21.d invoke not matched"
assert int(m.group(2)[1:]) + 5 <= 255
composer_reg = "v" + str(int(m.group(2)[1:]) + 5)
end_idx = m.end()
txt = txt[:end_idx] + "\n    invoke-static {" + composer_reg + "}, Laurabuyfix/LyricCacheRow;->render(Ljava/lang/Object;)V" + txt[end_idx:]
save(rel, txt); print(f"[18 OK] sn7 lyric cache row via {composer_reg}")

# 19. LyricStyleFx.onWordDraw
rel = locate("aurabuyfix/LyricStyleFx.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "onWordDraw(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z"
txt = rename_m(txt, sig, "onWordDrawOrig")
# 14 params -> {p0 .. p13}
blk = (".method public static " + sig + "\n    .locals 1\n"
       "    invoke-static {}, Laurabuyfix/VisibilityGate;->allowAmbientMotion()Z\n"
       "    move-result v0\n"
       "    if-eqz v0, :owd_run\n"
       "    const/4 v0, 0x0\n"
       "    return v0\n"
       "    :owd_run\n"
       "    invoke-static/range {p0 .. p13}, Laurabuyfix/LyricStyleFx;->onWordDrawOrig(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z\n"
       "    move-result v0\n"
       "    return v0\n.end method")
txt = append_method(txt, blk)
save(rel, txt); print("[19 OK] LyricStyleFx.onWordDraw")

# 20. c05.j
rel = locate("c05.smali"); backup(rel); txt = (DEC / rel).read_text(encoding="utf-8")
sig = "j(Lv50;Llc2;Lyd2;I)V"
txt = rename_m(txt, sig, "jOrig")
blk = """.method public static final j(Lv50;Llc2;Lyd2;I)V
    .locals 1
    :try_start_oobe
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/OobeKit;->render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_oobe
    .catchall {:try_start_oobe .. :try_end_oobe} :catch_all_oobe
    return-void
    :catch_all_oobe
    move-exception v0
    invoke-static {p0, p1, p2, p3}, Lc05;->jOrig(Lv50;Llc2;Lyd2;I)V
    return-void
.end method"""
txt = append_method(txt, blk)
save(rel, txt); print("[20 OK] c05.j")

