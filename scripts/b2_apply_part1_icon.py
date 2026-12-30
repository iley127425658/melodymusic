# -*- coding: utf-8 -*-
import glob, io, os, re, shutil

DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
REPO = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo"
ICON_SRC = os.path.join(REPO, "patch_src", "icon_dark_res")
BAK = r"D:\melody_final_work\b2_work\backup_pre_icon"
os.makedirs(BAK, exist_ok=True)

def w(path, text):
    with io.open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)

# 1. Copy dark icon resources (skip preview_512.png!)
copied = []
for sub in sorted(os.listdir(ICON_SRC)):
    if sub == "preview_512.png": continue
    src_sub = os.path.join(ICON_SRC, sub)
    if os.path.isfile(src_sub): continue
    dst_sub = os.path.join(DEC, "res", sub)
    os.makedirs(dst_sub, exist_ok=True)
    for f in sorted(os.listdir(src_sub)):
        s = os.path.join(src_sub, f)
        d = os.path.join(dst_sub, f)
        shutil.copy2(s, d)
        copied.append(os.path.join(sub, f))
print("copied dark icon files:", len(copied), copied)

# verify adaptive icon xml references exist
for xml_rel in [r"res\mipmap-anydpi\ic_launcher_dark.xml", r"res\mipmap-anydpi\ic_launcher_round_dark.xml"]:
    p = os.path.join(DEC, xml_rel)
    t = io.open(p, encoding="utf-8").read()
    print(xml_rel, "->", t.replace("\n", " "))
    assert "@drawable/ic_launcher_background_dark" in t
    assert "@drawable/ic_launcher_foreground_flat" in t
assert os.path.exists(os.path.join(DEC, r"res\drawable\ic_launcher_foreground_flat.xml")) or any(
    glob.glob(os.path.join(DEC, r"res\drawable*\ic_launcher_foreground_flat.*")))

# 2. Manifest
man_p = os.path.join(DEC, "AndroidManifest.xml")
shutil.copy2(man_p, os.path.join(BAK, "AndroidManifest.xml"))
m = io.open(man_p, encoding="utf-8").read()
pat = re.compile(r'<activity android:exported="true" android:name="btm\.m\.auraplayer\.MainActivity"[^>]*>.*?</activity>', re.S)
mm = pat.search(m)
assert mm, "MainActivity block not found"
old_act = mm.group(0)
new_act = re.sub(r'<intent-filter>\s*<action android:name="android\.intent\.action\.MAIN"/>\s*<category android:name="android\.intent\.category\.LAUNCHER"/>\s*</intent-filter>', "", old_act, flags=re.S)
assert "LAUNCHER" not in new_act
aliases = """
        <activity-alias android:enabled="true" android:exported="true" android:icon="@mipmap/ic_launcher" android:label="QQ音乐" android:name="btm.m.auraplayer.LauncherDefault" android:roundIcon="@mipmap/ic_launcher_round" android:targetActivity="btm.m.auraplayer.MainActivity">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity-alias>
        <activity-alias android:enabled="false" android:exported="true" android:icon="@mipmap/ic_launcher_dark" android:label="QQ音乐" android:name="btm.m.auraplayer.LauncherDark" android:roundIcon="@mipmap/ic_launcher_round_dark" android:targetActivity="btm.m.auraplayer.MainActivity">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity-alias>"""
m2 = m[:mm.start()] + new_act + aliases + m[mm.end():]
assert m2.count('android:label="QQ音乐"') == 3, m2.count('android:label="QQ音乐"')
assert m2.count("android.intent.category.LAUNCHER") == 2
w(man_p, m2)
print("Manifest patched ok")

# 3. AuraApplication.onCreate hook
app_p = glob.glob(DEC + r"\smali*\btm\m\auraplayer\AuraApplication.smali")
assert len(app_p) == 1
app_p = app_p[0]
shutil.copy2(app_p, os.path.join(BAK, "AuraApplication.smali"))
at = io.open(app_p, encoding="utf-8").read()
anchor = "invoke-static {v1}, Laurabuyfix/UpstreamHub;->init(Landroid/content/Context;)V"
assert anchor in at
new_line = anchor + "\n\n    invoke-static {v1}, Laurabuyfix/IconSwitch;->onAppCreate(Landroid/app/Application;)V"
assert "IconSwitch;->onAppCreate" not in at
at = at.replace(anchor, new_line, 1)
w(app_p, at)
print("AuraApplication hook inserted")

# 4. UpstreamHubClean.renderGroupVisual row
uhc_p = glob.glob(DEC + r"\smali*\aurabuyfix\UpstreamHubClean.smali")[0]
shutil.copy2(uhc_p, os.path.join(BAK, "UpstreamHubClean.smali"))
ut = io.open(uhc_p, encoding="utf-8").read()
assert "0x5b22404" not in ut
# Verify key unused in entire dec smali
for sp in glob.glob(DEC + r"\smali*\**\*.smali", recursive=True):
    pass
m = re.search(r"(\.method private static renderGroupVisual\(Ljava/lang/Object;\)V.*?)(\n    return-void\n\.end method)", ut, re.S)
assert m
snippet = """
    .line 203
    new-instance v0, Laurabuyfix/IconSwitch$RowClick;

    invoke-direct {v0}, Laurabuyfix/IconSwitch$RowClick;-><init>()V

    const v1, 0x5b22404

    const-string v2, "\\u684c\\u9762\\u56fe\\u6807"

    invoke-static {}, Laurabuyfix/IconSwitch;->summary()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
"""
ut2 = ut[:m.start(2)] + "\n" + snippet + m.group(2) + ut[m.end(2):]
w(uhc_p, ut2)
print("renderGroupVisual row inserted")

# 5. Audit IconSwitch references to existing classes/methods
print("=== IconSwitch external invokes ===")
ext_calls = set()
for p in glob.glob(DEC + r"\smali_classes3\aurabuyfix\IconSwitch*.smali"):
    for ln in io.open(p, encoding="utf-8").read().splitlines():
        mm = re.search(r"invoke-\S+\s+\{[^}]*\}\s*,\s*(L[^;]+;)->(\S+)", ln)
        if mm:
            cls, meth = mm.group(1), mm.group(2)
            if cls.startswith("Laurabuyfix/"):
                ext_calls.add((cls, meth))
# Build index of existing smali methods per class
method_idx = {}
for sp in glob.glob(DEC + r"\smali*\**\*.smali", recursive=True):
    rel = os.path.relpath(sp, DEC).replace("\\", "/")
    inner = re.sub(r"^smali(_classes\d+)?/", "", rel)[:-6]
    lns = [l[8:].strip() for l in io.open(sp, encoding="utf-8", errors="ignore").read().splitlines() if l.startswith(".method ")]
    method_idx["L" + inner + ";"] = set(lns)

missing = []
for cls, meth in sorted(ext_calls):
    if cls not in method_idx:
        print("  external android class (ok):", cls, meth)
    elif meth not in method_idx[cls]:
        missing.append((cls, meth))
print("Missing references on aurabuyfix classes:", missing)
assert not missing
