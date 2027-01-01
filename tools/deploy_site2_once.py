# -*- coding: utf-8 -*-
import base64
import hashlib
import os
import shutil
import subprocess

TOKEN = os.environ["GITHUB_TOKEN"]
OWNER = "iley127425658"
REPO = "melodymusic"
REPO_FULL = OWNER + "/" + REPO
MANIFEST = [{"name": "index.html", "url": "https://aka.doubaocdn.com/s/KmrVmJaasR", "sha256": "4992a1d36a373cc3eb6f252b6916dda336c58c18ff8c977f6e03e638d7694f75", "size": 164198}]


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


root = "/tmp/site_deploy2"
shutil.rmtree(root, ignore_errors=True)
os.makedirs(root + "/dl", exist_ok=True)

for f in MANIFEST:
    dest = root + "/dl/" + f["name"]
    ok = False
    for attempt in range(1, 9):
        if os.path.exists(dest):
            os.remove(dest)
        cmd = ["curl", "-4", "-fsSL", "--connect-timeout", "15", "--max-time", "180", "-o", dest, f["url"]]
        r = subprocess.run(cmd, capture_output=True, text=True)
        if r.returncode == 0 and os.path.exists(dest):
            s = os.path.getsize(dest)
            if s == f["size"] and sha256_of(dest) == f["sha256"]:
                print("Downloaded & verified", f["name"], s, flush=True)
                ok = True
                break
        print("Download attempt", attempt, "failed for", f["name"], "rc", r.returncode, r.stderr[-300:], flush=True)
    assert ok, ("Failed to download with verified SHA256", f["name"])

public_url = "https://github.com/" + REPO_FULL + ".git"
basic_auth = base64.b64encode(("x-access-token:" + TOKEN).encode("utf-8")).decode("ascii")
auth_cfg = "http.extraheader=AUTHORIZATION: Basic " + basic_auth
g_dir = root + "/gh_repo"
m_dir = root + "/main_repo"

sh(["git", "-c", auth_cfg, "clone", "--branch", "gh-pages", "--depth", "5", public_url, g_dir])
sh(["git", "config", "user.name", "github-actions[bot]"], cwd=g_dir)
sh(["git", "config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com"], cwd=g_dir)
sh(["git", "config", "http.extraheader", "AUTHORIZATION: Basic " + basic_auth], cwd=g_dir)
shutil.copy2(root + "/dl/index.html", os.path.join(g_dir, "index.html"))
sh(["git", "add", "-A"], cwd=g_dir)
if sh(["git", "status", "--porcelain"], cwd=g_dir).stdout.strip():
    sh(["git", "commit", "-m", "deploy MelodyMusic website remove all snap and smooth scroll"], cwd=g_dir)
    r = sh(["git", "push", "origin", "gh-pages"], cwd=g_dir, check=False)
    if r.returncode != 0:
        sh(["git", "pull", "--rebase", "origin", "gh-pages"], cwd=g_dir)
        sh(["git", "push", "origin", "gh-pages"], cwd=g_dir)
    print("gh-pages updated", flush=True)
else:
    print("no change for gh-pages", flush=True)

sh(["git", "-c", auth_cfg, "clone", "--branch", "main", "--depth", "5", public_url, m_dir])
sh(["git", "config", "user.name", "github-actions[bot]"], cwd=m_dir)
sh(["git", "config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com"], cwd=m_dir)
sh(["git", "config", "http.extraheader", "AUTHORIZATION: Basic " + basic_auth], cwd=m_dir)
sh(["git", "rm", "--ignore-unmatch", ".github/workflows/deploy_site2_once.yml", "tools/deploy_site2_once.py"], cwd=m_dir, check=False)
if sh(["git", "status", "--porcelain"], cwd=m_dir).stdout.strip():
    sh(["git", "commit", "-m", "chore: cleanup website deploy v2 workflow"], cwd=m_dir)
    r = sh(["git", "push", "origin", "main"], cwd=m_dir, check=False)
    if r.returncode != 0:
        sh(["git", "pull", "--rebase", "origin", "main"], cwd=m_dir)
        sh(["git", "push", "origin", "main"], cwd=m_dir)
    print("Cleaned up temporary workflow files from main", flush=True)

print("WEBSITE NO-SNAP DEPLOY V2 SUCCEEDED", flush=True)
