# -*- coding: utf-8 -*-
import base64
import hashlib
import socket
import json
import os
import shutil
import subprocess
import time
import urllib.error
import urllib.request
import zipfile

TOKEN = os.environ["GITHUB_TOKEN"]
OWNER = "iley127425658"
REPO = "melodymusic"
REPO_FULL = OWNER + "/" + REPO
BASE = "https://api.github.com/repos/" + REPO_FULL
UPL_BASE = "https://uploads.github.com/repos/" + REPO_FULL
HEADERS = {
    "Authorization": "Bearer " + TOKEN,
    "Accept": "application/vnd.github+json",
    "User-Agent": "melody-v402-release",
}

FILES = [
    {
        "name": "MelodyMusicV4.0.2-qq.apk",
        "url": "https://aka.doubaocdn.com/s/f5DwIKuuHQ",
        "sha256": "a377ff2008aaa4b239302abbb2e65cdc9fb89a17fe34c91ec73e175d9b808c38",
        "size": 36044007,
    },
    {
        "name": "MelodyMusicV4.0.2-coexist.apk",
        "url": "https://aka.doubaocdn.com/s/0xAONbZuIb",
        "sha256": "358a83a4fa6de77577ce5e2293a093e77e8066ce35e1dc2d24362b2b4a68a832",
        "size": 36044007,
    },
    {
        "name": "sync_main_v402.zip",
        "url": "https://aka.doubaocdn.com/s/YnckuoQK96",
        "sha256": "f9fa6ea9da9667ef248176e2c3be8621544213584a1293a45c971c4afd611b4d",
        "size": 247787,
    },
    {
        "name": "index.html",
        "url": "https://aka.doubaocdn.com/s/FUXk4NxKoo",
        "sha256": "71be4d0a294c8e9cf4bcbd72eb0bdaa6cdcd736f73e1c0ece5f992c77966ae86",
        "size": 95230,
    },
]

RELEASE_BODY = '## MelodyMusic V4.0.2\n\n### 更新内容\n- **智能混音增强算法**：新增「混音与音效」分组，提供智能混音增强开关与增益调节，精细优化混音过渡曲线与尾音衔接\n- **切歌预热与队列加速**：切歌时提前预取相邻歌曲封面并进行弱网判断，提升切歌与封面加载流畅度，支持开关\n- **启动自动续播**：自动记忆上次播放会话并在启动时恢复播放，可在「播放与队列」分组中开关\n- **登录健康与异常记录**：新增三平台登录状态巡检与异常记录面板，登录失效时给出明确提示，同步保留原始歌名以提升歌词检索准确度\n- **伴听氛围声入口去重**：伴听氛围声统一收归「歌词与伴听」分组，主设置页只保留一处入口\n- **设置分组整理**：新增与调整功能按「播放与队列」「歌词与伴听」「音源与登录」「外观与动效」「混音与音效」五组原生浅色卡片归类展示\n- **界面精简**：移除「音量条显示位置」「随机模式取色封面遮罩」「当前播放队列管理」「切歌与起播耗时统计」入口及相关逻辑\n- **检查更新与弹窗体验**：检查更新弹窗统一为浅色原生样式，自动匹配当前安装版本的安装包附件，更新说明仅展示功能要点\n- **稳定性修复**：修复部分设置与播放器页面的显示状态闭合异常导致的连续启动闪退问题\n\n### 安装包选择\n- **共存版 `MelodyMusicV4.0.2-coexist.apk`（更推荐）**：包名 `com.melodymusic`，可与 QQ 音乐同时安装，应用名 `Melody Music`，versionName `V4.0.2`\n- **主版 `MelodyMusicV4.0.2-qq.apk`**：包名 `com.tencent.qqmusic`，应用名 `QQ音乐`，versionName `V4.0.2-qq`\n\n两版 `versionCode` 均为 `3000206`，采用同一签名证书纯 v3 签名，支持同签名覆盖安装且不丢失数据。\n\n### SHA256 校验\n- `MelodyMusicV4.0.2-coexist.apk`：`358a83a4fa6de77577ce5e2293a093e77e8066ce35e1dc2d24362b2b4a68a832`\n- `MelodyMusicV4.0.2-qq.apk`：`a377ff2008aaa4b239302abbb2e65cdc9fb89a17fe34c91ec73e175d9b808c38`\n'


def sha256_of(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def sh(args, cwd=None, check=True):
    r = subprocess.run([str(a) for a in args], cwd=cwd, capture_output=True, text=True)
    if check and r.returncode != 0:
        safe_args = [str(a).replace(TOKEN, "***") for a in args]
        print("FAILED CMD:", safe_args, flush=True)
        print("OUT:", r.stdout[-3000:].replace(TOKEN, "***"), flush=True)
        print("ERR:", r.stderr[-3000:].replace(TOKEN, "***"), flush=True)
        raise RuntimeError("cmd failed rc=%d" % r.returncode)
    return r


def api(method, url, payload=None, raw=None, ctype="application/json", expect=(200, 201, 204)):
    data = raw if raw is not None else (json.dumps(payload, ensure_ascii=False).encode("utf-8") if payload is not None else None)
    hdrs = dict(HEADERS)
    if data is not None:
        hdrs["Content-Type"] = ctype
    req = urllib.request.Request(url, data=data, headers=hdrs, method=method)
    try:
        with urllib.request.urlopen(req, timeout=180) as resp:
            b = resp.read()
            return resp.status, (json.loads(b.decode("utf-8")) if b else {})
    except urllib.error.HTTPError as e:
        body_b = e.read().decode("utf-8", errors="replace")
        if e.code in expect:
            try:
                return e.code, json.loads(body_b) if body_b else {}
            except Exception:
                return e.code, {"raw": body_b}
        print("API ERROR", method, url, e.code, body_b[:2000], flush=True)
        raise


def git_push_with_retry(repo_dir, branch, msg):
    sh(["git", "add", "-A"], cwd=repo_dir)
    st = sh(["git", "status", "--porcelain"], cwd=repo_dir).stdout.strip()
    if not st:
        print("No git changes to commit on", branch, flush=True)
        return False
    sh(["git", "commit", "-m", msg], cwd=repo_dir)
    r = sh(["git", "push", "origin", branch], cwd=repo_dir, check=False)
    if r.returncode != 0:
        sh(["git", "pull", "--rebase", "origin", branch], cwd=repo_dir)
        sh(["git", "push", "origin", branch], cwd=repo_dir)
    print("Pushed to", branch, msg, flush=True)
    return True


root = "/tmp/v402_publish"
shutil.rmtree(root, ignore_errors=True)
os.makedirs(root + "/dl", exist_ok=True)

# 1. Download & verify CDN payloads (pin reachable edge IP to avoid dead CDN nodes)
KNOWN_IPS = [
    "113.105.156.187", "113.105.156.188", "113.96.130.61", "113.96.130.62",
    "113.96.130.63", "113.96.130.64", "121.14.134.109", "121.14.134.110",
    "14.17.82.53", "14.17.82.54", "14.29.32.68", "14.29.32.69",
    "183.3.203.10", "183.3.203.11", "183.3.203.9", "183.61.236.63",
]
try:
    for info in socket.getaddrinfo("aka.doubaocdn.com", 443, socket.AF_INET):
        ip = info[4][0]
        if ip not in KNOWN_IPS:
            KNOWN_IPS.insert(0, ip)
except Exception as e:
    print("DNS resolve warning:", e, flush=True)

probe_url = FILES[0]["url"]
import concurrent.futures
from urllib.parse import urlparse


def probe_one(ip):
    r = subprocess.run(
        ["curl", "-4", "-sSL", "-o", "/dev/null", "-w", "%{http_code} %{url_effective}",
         "--connect-timeout", "5", "--max-time", "18",
         "--resolve", "aka.doubaocdn.com:443:" + ip,
         "-r", "0-1023", probe_url],
        capture_output=True, text=True)
    return ip, r.stdout.strip()


probed = []
with concurrent.futures.ThreadPoolExecutor(max_workers=20) as ex:
    for ip, info in ex.map(probe_one, KNOWN_IPS):
        parts = info.split(" ", 1)
        code = parts[0] if parts else ""
        final_host = urlparse(parts[1]).netloc if len(parts) > 1 and parts[1].startswith("http") else ""
        print("Probe IP", ip, "->", code, "final_host:", final_host, flush=True)
        if code in ("200", "206"):
            probed.append((ip, final_host))

good_ips = [ip for ip, _ in probed]
print("Reachable CDN IPs (end-to-end):", good_ips, flush=True)
if not good_ips:
    good_ips = KNOWN_IPS
assert good_ips, "No reachable CDN edge IP found!"

for f in FILES:
    dest = root + "/dl/" + f["name"]
    ok = False
    attempts = []
    for ip in good_ips:
        for _ in range(2):
            attempts.append((ip, True))
    attempts = attempts[::2] + attempts[1::2] + [(None, False)] * 4
    for ip, pinned in attempts[:12]:
        if os.path.exists(dest):
            os.remove(dest)
        cmd = ["curl", "-4", "-fsSL", "--connect-timeout", "8", "--max-time", "90", "-o", dest]
        if pinned and ip:
            cmd += ["--resolve", "aka.doubaocdn.com:443:" + ip]
        cmd.append(f["url"])
        r = subprocess.run(cmd, capture_output=True, text=True)
        if r.returncode == 0 and os.path.exists(dest):
            sz = os.path.getsize(dest)
            sha = sha256_of(dest)
            if sz == f["size"] and sha == f["sha256"]:
                print("Downloaded", f["name"], "via IP", ip, "size", sz, "sha256", sha, flush=True)
                ok = True
                break
        print("Retry download failed via", ip, "rc", r.returncode, r.stderr[-200:], flush=True)
    assert ok, ("Failed to download with verified SHA256", f["name"])
print("ALL CDN PAYLOADS SHA256 VERIFIED", flush=True)

# 2. Clone main and gh-pages
public_url = "https://github.com/" + REPO_FULL + ".git"
m_dir = root + "/main_repo"
g_dir = root + "/gh_repo"
basic_auth = base64.b64encode(("x-access-token:" + TOKEN).encode("utf-8")).decode("ascii")
auth_cfg = "http.extraheader=AUTHORIZATION: Basic " + basic_auth
sh(["git", "-c", auth_cfg, "clone", "--branch", "main", "--depth", "5", public_url, m_dir])
sh(["git", "-c", auth_cfg, "clone", "--branch", "gh-pages", "--depth", "5", public_url, g_dir])
for d in (m_dir, g_dir):
    sh(["git", "config", "user.name", "github-actions[bot]"], cwd=d)
    sh(["git", "config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com"], cwd=d)
    sh(["git", "config", "http.extraheader", "AUTHORIZATION: Basic " + basic_auth], cwd=d)

# 3. Apply source sync zip to main and push
with zipfile.ZipFile(root + "/dl/sync_main_v402.zip") as z:
    for n in z.namelist():
        assert not n.startswith("/") and ".." not in n.split("/"), n
    z.extractall(m_dir)

qt = os.path.join(m_dir, "patch_src", "src", "aurabuyfix", "QueueTools.java")
if os.path.exists(qt):
    os.remove(qt)
    print("Removed QueueTools.java from main", flush=True)

for rel in ["scripts/build_v402_both.py", "scripts/patches/apply_v402_smali.py"]:
    full = os.path.join(m_dir, rel.replace("/", os.sep))
    compile(open(full, "rb").read(), full, "exec")
json.load(open(os.path.join(m_dir, "scripts/patches/v402_host_methods.json"), encoding="utf-8"))
assert "V4.0.2-qq" in open(os.path.join(m_dir, "patch_src/src/aurabuyfix/GhUpdater.java"), encoding="utf-8").read()
assert "V4.0.2" in open(os.path.join(m_dir, "README.md"), encoding="utf-8").read()
git_push_with_retry(m_dir, "main", "chore: release MelodyMusic V4.0.2 source and README")
sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
main_sha = sh(["git", "rev-parse", "HEAD"], cwd=m_dir).stdout.strip()
print("MAIN updated at commit", main_sha, flush=True)

# 4. Create Release V4.0.2 and upload APK assets
st, rel = api("GET", BASE + "/releases/tags/V4.0.2", expect=(200, 404))
if st == 404:
    st, rel = api("POST", BASE + "/releases", payload={
        "tag_name": "V4.0.2",
        "target_commitish": main_sha,
        "name": "MelodyMusic V4.0.2",
        "body": RELEASE_BODY,
        "draft": False,
        "prerelease": False,
    }, expect=(201,))
    print("Created Release V4.0.2 id", rel["id"], flush=True)
else:
    st, rel = api("PATCH", BASE + "/releases/" + str(rel["id"]), payload={
        "name": "MelodyMusic V4.0.2",
        "body": RELEASE_BODY,
        "draft": False,
        "prerelease": False,
    }, expect=(200,))
    print("Updated existing Release V4.0.2 id", rel["id"], flush=True)

rel_id = rel["id"]
for f in [x for x in FILES if x["name"].endswith(".apk")]:
    _, rel_fresh = api("GET", BASE + "/releases/" + str(rel_id), expect=(200,))
    for a in rel_fresh.get("assets", []):
        if a["name"] == f["name"]:
            api("DELETE", BASE + "/releases/assets/" + str(a["id"]), expect=(204,))
            print("Deleted stale asset", f["name"], flush=True)
    local_apk = root + "/dl/" + f["name"]
    raw = open(local_apk, "rb").read()
    st, asset = api("POST", UPL_BASE + "/releases/" + str(rel_id) + "/assets?name=" + f["name"],
                    raw=raw, ctype="application/vnd.android.package-archive", expect=(201,))
    assert asset.get("state") == "uploaded", asset
    assert asset.get("size") == f["size"], (asset.get("size"), f["size"])
    print("Uploaded asset", asset["name"], asset["size"], asset["browser_download_url"], flush=True)
    verify_dl = root + "/verify_" + f["name"]
    sh(["curl", "-fsSL", "--connect-timeout", "20", "--max-time", "300", "--retry", "3", "-L", "-o", verify_dl, asset["browser_download_url"]])
    vsha = sha256_of(verify_dl)
    assert vsha == f["sha256"], (f["name"], vsha, f["sha256"])
    print("Round-trip download SHA256 verified for", f["name"], flush=True)
    os.remove(verify_dl)

# 5. Deploy gh-pages index.html
shutil.copy2(root + "/dl/index.html", os.path.join(g_dir, "index.html"))
sh(["git", "rm", "--ignore-unmatch", ".github/workflows/site401_tmp.yml"], cwd=g_dir, check=False)
git_push_with_retry(g_dir, "gh-pages", "deploy MelodyMusic V4.0.2 website index.html")

# 6. Cleanup temporary workflow & helper script on main
sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
sh(["git", "rm", "--ignore-unmatch", ".github/workflows/release_v402_once.yml", "tools/release_v402_once.py"], cwd=m_dir)
if sh(["git", "status", "--porcelain"], cwd=m_dir).stdout.strip():
    sh(["git", "commit", "-m", "chore: cleanup V4.0.2 release workflow"], cwd=m_dir)
    sh(["git", "push", "origin", "main"], cwd=m_dir)
    print("Cleaned up temporary workflow files from main", flush=True)

print("V4.0.2 RELEASE, MAIN SYNC AND WEBSITE DEPLOY ALL SUCCEEDED", flush=True)
