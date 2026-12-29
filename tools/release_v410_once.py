# -*- coding: utf-8 -*-
import base64
import concurrent.futures
import hashlib
import json
import os
import shutil
import subprocess
import urllib.error
import urllib.request
import zipfile
from urllib.parse import urlparse

TOKEN = os.environ["GITHUB_TOKEN"]
OWNER = "iley127425658"
REPO = "melodymusic"
REPO_FULL = OWNER + "/" + REPO
BASE = "https://api.github.com/repos/" + REPO_FULL
UPL_BASE = "https://uploads.github.com/repos/" + REPO_FULL
HEADERS = {
    "Authorization": "Bearer " + TOKEN,
    "Accept": "application/vnd.github+json",
    "User-Agent": "melody-v410-release",
}

FILES = [
    {
        "name": "MelodyMusicV4.1.0-qq.apk",
        "url": "https://aka.doubaocdn.com/s/KbMq5j4TgM",
        "sha256": "3b0b37d78ce25274d322197fa50e43abc8ad6b829cc5920e26a9ae04cd1f4616",
        "size": 36113775,
    },
    {
        "name": "MelodyMusicV4.1.0-coexist.apk",
        "url": "https://aka.doubaocdn.com/s/GdhY2UUKQM",
        "sha256": "824790221f6e4c61bb156b588c648ad7e48d91b4526726c263286253024f1dd8",
        "size": 36113775,
    },
    {
        "name": "sync_main_v410.zip",
        "url": "https://aka.doubaocdn.com/s/RJHOGyyC0X",
        "sha256": "1df8bf37a3b77cc6086ca063f9f7c89eb19e6692a07e334b29b142b95668e51f",
        "size": 191535,
    },
    {
        "name": "index.html",
        "url": "https://aka.doubaocdn.com/s/HQUP4UuIzg",
        "sha256": "5c04d2862cde360001bd3e980529934ae6ec34e5320e7048e0682e759ad16c38",
        "size": 96722,
    },
]

RELEASE_BODY = '## MelodyMusic V4.1.0\n\n### 更新内容\n- **定位当前播放悬浮按钮**：歌单内新增「定位当前播放」悬浮入口，点击平滑滚动至当前播放歌曲并播放内缩圆角细框强调动画；悬浮球采用更通透的浅色半透明材质与轻阴影，点击列表外部或滚动列表时自动收起。\n- **收藏页合并与「我喜欢」横幅**：QQ 音乐「我喜欢的音乐」置顶为顶部横幅主入口，网易云与酷狗喜欢歌单以平台小圆点胶囊角标区分；仅本地喜欢歌单使用专属粉色爱心封面；三平台收藏专辑合并展示，按专辑名与歌手去重且不标平台来源；点击卡片统一走原生一镜展开覆盖转场。\n- **心动页飞入动画**：心动页歌曲加载补齐与首页一致的封面飞入过渡动画，列表滑入与封面展开更连贯。\n- **自研界面字号跟随整体缩放**：自研原生页面与弹窗的文本字号实时跟随「界面整体缩放」设置（滑块与自定义百分比均生效），间距、圆角与图标尺寸保持不变。\n- **应用内自研更新下载器**：替代系统下载服务，支持多镜像并发测速自动选源与手动自定义镜像、4 路 HTTP Range 分块并行下载与断点续传、SHA-256 与文件大小双重校验、前台服务保活与通知栏实时进度、设置页下载进度卡片；下载失败或超时支持重试与「用浏览器打开发布页」兜底，自动引导开启「安装未知应用」权限并通过内置 FileProvider 拉起安装。\n- **云端搜索三平台聚合**：云端搜索固定聚合网易云、QQ 音乐、酷狗三平台结果，并发请求后按歌曲标识合并去重并交错排序，单个平台异常不影响其余平台结果；设置页隐藏「云端搜索源」选项行并在每次搜索前自动持久化「全部」配置。\n\n### 安装包选择\n- **共存版 `MelodyMusicV4.1.0-coexist.apk`（更推荐）**：包名 `com.melodymusic`，可与 QQ 音乐同时安装，应用名 `Melody Music`，versionName `V4.1.0`\n- **主版 `MelodyMusicV4.1.0-qq.apk`**：包名 `com.tencent.qqmusic`，应用名 `QQ音乐`，versionName `V4.1.0-qq`\n\n两版 `versionCode` 均为 `3000206`，采用同一签名证书纯 v3 签名，支持同签名覆盖安装且不丢失数据。\n\n### SHA256 校验\n- `MelodyMusicV4.1.0-coexist.apk`：`824790221f6e4c61bb156b588c648ad7e48d91b4526726c263286253024f1dd8`\n- `MelodyMusicV4.1.0-qq.apk`：`3b0b37d78ce25274d322197fa50e43abc8ad6b829cc5920e26a9ae04cd1f4616`\n'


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


root = "/tmp/v410_publish"
shutil.rmtree(root, ignore_errors=True)
os.makedirs(root + "/dl", exist_ok=True)

KNOWN_IPS = [
    "113.105.156.187", "113.105.156.188", "113.96.130.61", "113.96.130.62",
    "113.96.130.63", "113.96.130.64", "121.14.134.109", "121.14.134.110",
    "14.17.82.53", "14.17.82.54", "14.29.32.68", "14.29.32.69",
    "183.3.203.10", "183.3.203.11", "183.3.203.9", "183.61.236.63",
]
try:
    import socket
    for info in socket.getaddrinfo("aka.doubaocdn.com", 443, socket.AF_INET):
        ip = info[4][0]
        if ip not in KNOWN_IPS:
            KNOWN_IPS.insert(0, ip)
except Exception as e:
    print("DNS resolve warning:", e, flush=True)

probe_url = FILES[0]["url"]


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

for f in FILES:
    dest = root + "/dl/" + f["name"]
    ok = False
    attempts = []
    for ip in good_ips:
        for _ in range(2):
            attempts.append((ip, True))
    attempts = attempts[::2] + attempts[1::2] + [(None, False)] * 6
    for ip, pinned in attempts[:14]:
        if os.path.exists(dest):
            os.remove(dest)
        cmd = ["curl", "-4", "-fsSL", "--connect-timeout", "8", "--max-time", "120", "-o", dest]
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

with zipfile.ZipFile(root + "/dl/sync_main_v410.zip") as z:
    for n in z.namelist():
        assert not n.startswith("/") and ".." not in n.split("/"), n
    z.extractall(m_dir)

mirrors = json.load(open(os.path.join(m_dir, "update_mirrors.json"), encoding="utf-8"))
assert isinstance(mirrors.get("mirrors"), list) and len(mirrors["mirrors"]) >= 3
assert "V4.1.0-qq" in open(os.path.join(m_dir, "README.md"), encoding="utf-8").read()
assert os.path.exists(os.path.join(m_dir, "patch_src/src/aurabuyfix/UpdateDownloader.java"))
assert os.path.exists(os.path.join(m_dir, "patch_src/src/aurabuyfix/UiTextScale.java"))
assert os.path.exists(os.path.join(m_dir, "patch_src/src/SearchLock.java"))
assert os.path.exists(os.path.join(m_dir, "patch_src/smali_overrides/SearchLock.smali"))
for rel in ["scripts/build_v410_both.py", "scripts/patches/patch_v410_tree.py", "scripts/patches/compile_v410_java.py"]:
    full = os.path.join(m_dir, rel.replace("/", os.sep))
    compile(open(full, "rb").read(), full, "exec")

git_push_with_retry(m_dir, "main", "chore: release MelodyMusic V4.1.0 source and README")
sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
main_sha = sh(["git", "rev-parse", "HEAD"], cwd=m_dir).stdout.strip()
print("MAIN updated at commit", main_sha, flush=True)

st, rel = api("GET", BASE + "/releases/tags/V4.1.0", expect=(200, 404))
if st == 404:
    st, rel = api("POST", BASE + "/releases", payload={
        "tag_name": "V4.1.0",
        "target_commitish": main_sha,
        "name": "MelodyMusic V4.1.0",
        "body": RELEASE_BODY,
        "draft": False,
        "prerelease": False,
    }, expect=(201,))
    print("Created Release V4.1.0 id", rel["id"], flush=True)
else:
    st, rel = api("PATCH", BASE + "/releases/" + str(rel["id"]), payload={
        "name": "MelodyMusic V4.1.0",
        "body": RELEASE_BODY,
        "draft": False,
        "prerelease": False,
    }, expect=(200,))
    print("Updated existing Release V4.1.0 id", rel["id"], flush=True)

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

shutil.copy2(root + "/dl/index.html", os.path.join(g_dir, "index.html"))
git_push_with_retry(g_dir, "gh-pages", "deploy MelodyMusic V4.1.0 website index.html")

sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
sh(["git", "rm", "--ignore-unmatch", ".github/workflows/release_v410_once.yml", "tools/release_v410_once.py"], cwd=m_dir, check=False)
if sh(["git", "status", "--porcelain"], cwd=m_dir).stdout.strip():
    sh(["git", "commit", "-m", "chore: cleanup V4.1.0 release workflow"], cwd=m_dir)
    r = sh(["git", "push", "origin", "main"], cwd=m_dir, check=False)
    if r.returncode != 0:
        sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
        sh(["git", "push", "origin", "main"], cwd=m_dir)
    print("Cleaned up temporary workflow files from main", flush=True)

print("V4.1.0 RELEASE, MAIN SYNC AND WEBSITE DEPLOY ALL SUCCEEDED", flush=True)
