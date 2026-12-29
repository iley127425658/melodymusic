# -*- coding: utf-8 -*-
import glob, io, json, os, re

DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
WORK = r"D:\melody_final_work\v410_work"
REPO = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo"


def read(p):
    return io.open(p, "r", encoding="utf-8").read().replace("\r\n", "\n")


def write(p, s):
    io.open(p, "w", encoding="utf-8", newline="\n").write(s)


def sub_once(s, old, new):
    cnt = s.count(old)
    assert cnt == 1, "expected 1, got %d for %r" % (cnt, old[:100])
    return s.replace(old, new, 1)


def find_file(rel):
    matches = glob.glob(os.path.join(DEC, "smali*", rel.replace("/", "\\")))
    matches = [m for m in matches if os.path.isfile(m)]
    assert len(matches) >= 1, "not found: " + rel
    return matches[0]


# ---------- 1. SearchLock: oh.<init> J field lock ----------
oh_p = find_file("oh.smali")
oh = read(oh_p)
target_init = "    iput-object p1, p0, Loh;->J:Ljava/lang/String;"
cnt = oh.count(target_init)
assert cnt >= 1, "iput J count " + str(cnt)
# choose occurrence inside constructor (followed by move/from16 p1, p37)
lines = oh.split("\n")
patched_oh = False
for i, ln in enumerate(lines):
    if ln.strip() == target_init.strip():
        nxt = "\n".join(lines[i + 1:i + 4])
        if "p1" in nxt and "move" in nxt:
            if 'const-string p1, "all"' in nxt:
                patched_oh = True
                break
            lines[i + 1:i + 1] = [
                '    const-string p1, "all"',
                '    iput-object p1, p0, Loh;->J:Ljava/lang/String;'
            ]
            patched_oh = True
            break
assert patched_oh, "oh init anchor not patched"
write(oh_p, "\n".join(lines))
print("oh.<init> J='all' lock patched")

# ---------- 2. SearchLock: v50.i bridge intercept ----------
v50_p = find_file("v50.smali")
v50 = read(v50_p)
header = ".method public static final i(Lv50;Ljava/lang/String;Lc66;ILjava/lang/String;Llu6;)Ljava/lang/Object;"
assert header in v50, "v50.i header missing"
m_start = v50.index(header)
m_end = v50.index(".end method", m_start) + len(".end method")
body = v50[m_start:m_end]
if "LSearchLock;->intercept" not in body:
    assert ".locals 9\n" in body
    old_head = header + "\n    .locals 9\n"
    assert body.startswith(old_head), repr(body[:len(old_head) + 80])
    after_head = body[len(old_head):]
    first_code = next(l.strip() for l in after_head.split("\n") if l.strip() and not l.strip().startswith(".line"))
    print("v50.i first code after locals:", first_code)
    assert first_code.startswith("iget-object v0,"), "v0 must be overwritten first: " + first_code
    inject = (
        "    invoke-static/range {p0 .. p5}, LSearchLock;->intercept(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;\n"
        "    move-result-object v0\n"
        "    if-eqz v0, :cond_sl_skip\n"
        "    return-object v0\n"
        "    :cond_sl_skip\n"
    )
    body_new = old_head + inject + after_head
    v50 = v50[:m_start] + body_new + v50[m_end:]
    write(v50_p, v50)
print("v50.i SearchLock.intercept hook ready")

# ---------- 3. SearchLock: hide cloud search source row in i66 ----------
i66_p = find_file("i66.smali")
i66 = read(i66_p)
if "SearchLock;->hideRow" not in i66:
    anchor = "    if-nez p2, :cond_c"
    assert i66.count(anchor) == 1, "i66 anchor count " + str(i66.count(anchor))
    new_anchor = (
        "    invoke-static {}, LSearchLock;->hideRow()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_c"
    )
    i66 = i66.replace(anchor, new_anchor, 1)
    assert ":cond_c" in i66
    write(i66_p, i66)
print("i66 cloud search source row hidden via SearchLock.hideRow")

# ---------- 4. UiTextScale.watch hooks ----------
# 4a. Dialog/Activity setContentView and WindowManager.addView in all aurabuyfix smali (skip UiTextScale itself)
hooked_setcv = 0
hooked_addview = 0
watch_after_super = 0

re_setcv = re.compile(r"^(\s*)invoke-\S+\s+\{([^}]+)\},\s+L[^;]+;->setContentView\(Landroid/view/View;\)V\s*$")
re_addview = re.compile(r"^(\s*)invoke-\S+\s+\{([^}]+)\},\s+Landroid/view/WindowManager[^;]*;->addView\(Landroid/view/View;Landroid/view/ViewGroup\$LayoutParams;\)V\s*$")
re_ctor = re.compile(r"^(\s*)invoke-direct\s+\{([^}]+)\},\s+(Landroid/[^;]+);-><init>\(([^)]*)\)V\s*$")


def invoke_watch(indent, reg_tok):
    tok = reg_tok.strip()
    if tok.startswith("v"):
        num = int(tok[1:])
        if num < 16:
            return indent + "invoke-static {" + tok + "}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V"
    return indent + "invoke-static/range {" + tok + " .. " + tok + "}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V"


aur_files = []
for sd in os.listdir(DEC):
    if not sd.startswith("smali"): continue
    d = os.path.join(DEC, sd, "aurabuyfix")
    if os.path.isdir(d):
        aur_files += [os.path.join(d, fn) for fn in os.listdir(d) if fn.endswith(".smali")]

for fp in sorted(aur_files):
    bn = os.path.basename(fp)
    if bn.startswith("UiTextScale"):
        continue
    txt = read(fp)
    orig_txt = txt
    out_lines = []
    in_init = False
    is_view_sub = bool(re.search(r"^\.super Landroid/(view|widget)/", txt, flags=re.M))
    lines = txt.split("\n")
    out = []
    for idx, ln in enumerate(lines):
        s = ln.strip()
        if s.startswith(".method"):
            in_init = s.startswith(".method") and "<init>(" in s
        elif s.startswith(".end method"):
            in_init = False

        m1 = re_setcv.match(ln)
        if m1:
            args = [a.strip() for a in m1.group(2).split(",")]
            if len(args) >= 2:
                out.append(invoke_watch(m1.group(1), args[1]))
                hooked_setcv += 1
            out.append(ln)
            continue

        m2 = re_addview.match(ln)
        if m2:
            args = [a.strip() for a in m2.group(2).split(",")]
            if len(args) >= 2:
                out.append(invoke_watch(m2.group(1), args[1]))
                hooked_addview += 1
            out.append(ln)
            continue

        # after super constructor call in View subclass <init> (receiver token must contain p0/this)
        if is_view_sub and in_init and s.startswith("invoke-direct {"):
            m3 = re_ctor.match(ln)
            if m3:
                first_arg = m3.group(2).split(",")[0].strip()
                sup = m3.group(3)
                if sup.startswith("Landroid/view/") or sup.startswith("Landroid/widget/"):
                    out.append(ln)
                    out.append(invoke_watch(m3.group(1), first_arg))
                    watch_after_super += 1
                    continue
        out.append(ln)
    if out != lines:
        write(fp, "\n".join(out))

print("UiTextScale watch injected: setContentView=%d, addView=%d, afterSuperInit=%d" % (hooked_setcv, hooked_addview, watch_after_super))

# ---------- 5. Manifest provider ----------
mf_p = os.path.join(DEC, "AndroidManifest.xml")
mf = read(mf_p)
assert "aurabuyfix.UpdateFileProvider" not in mf
prov_xml = ('<provider android:authorities="com.tencent.qqmusic.aurafiles" android:exported="false" '
            'android:grantUriPermissions="true" android:name="aurabuyfix.UpdateFileProvider">'
            '<meta-data android:name="android.support.FILE_PROVIDER_PATHS" android:resource="@xml/aurabuy_update_paths"/>'
            '</provider>')
prov_pat = re.compile(r'<provider\b[^>]*?(?:/>|>.*?</provider>)', re.S)
pm = prov_pat.search(mf)
assert pm, "no existing provider found in manifest"
mf = mf[:pm.end()] + prov_xml + mf[pm.end():]
write(mf_p, mf)
print("Manifest UpdateFileProvider added")

# XML paths matching UpdateDownloader workDir: externalFilesDir(DIRECTORY_DOWNLOADS)/updates + filesDir/updates
xml_p = os.path.join(DEC, "res", "xml", "aurabuy_update_paths.xml")
write(xml_p,
      '<?xml version="1.0" encoding="utf-8"?>\n'
      '<paths xmlns:android="http://schemas.android.com/apk/res/android">'
      '<external-files-path name="dl_updates" path="Download/updates/" />'
      '<external-files-path name="files_updates_ext" path="updates/" />'
      '<files-path name="internal_updates" path="updates/" />'
      '</paths>\n')
print("res/xml/aurabuy_update_paths.xml written")

# Local update_mirrors.json (repo root only, not pushed)
mirrors_obj = {"mirrors": ["https://ghfast.top/", "https://gh-proxy.com/", "https://ghproxy.net/", "https://mirror.ghproxy.com/"]}
io.open(os.path.join(REPO, "update_mirrors.json"), "w", encoding="utf-8", newline="\n").write(
    json.dumps(mirrors_obj, ensure_ascii=False, indent=2) + "\n")
print("update_mirrors.json written to local repo")

# ---------- 6. versionName V4.1.0 ----------
yml_p = os.path.join(DEC, "apktool.yml")
yml = read(yml_p)
yml = sub_once(yml, "versionName: V4.0.2-qq", "versionName: V4.1.0-qq")
write(yml_p, yml)

changed = []
for f in glob.glob(os.path.join(DEC, "smali*", "**", "*.smali"), recursive=True):
    t = read(f)
    if "V4.0.2" in t:
        nt = t.replace("V4.0.2-qq", "V4.1.0-qq")
        # any remaining standalone V4.0.2 in const-string lines
        nlines = []
        for ln in nt.split("\n"):
            if "const-string" in ln and "V4.0.2" in ln:
                ln = ln.replace("V4.0.2", "V4.1.0")
            nlines.append(ln)
        nt = "\n".join(nlines)
        write(f, nt)
        changed.append((os.path.relpath(f, DEC), t.count("V4.0.2-qq"), nt.count("V4.0.2")))
print("versionName patched files:")
for c in changed:
    print("  ", c)
print("remaining V4.0.2 across smali:", sum(c[2] for c in changed))
