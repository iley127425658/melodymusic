import sys, os, re
BASE = r'D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41/jadx_out/sources'
pattern = sys.argv[1]
max_files = int(sys.argv[2]) if len(sys.argv) > 2 else 25
ctx = int(sys.argv[3]) if len(sys.argv) > 3 else 2
rx = re.compile(pattern)
count = 0
for pkg in ['defpackage', 'btm', 'aurabuyfix', 'aurasmfix', 'com']:
    for r, _, fs in os.walk(os.path.join(BASE, pkg)):
        for f in sorted(fs):
            if not f.endswith('.java'): continue
            p = os.path.join(r, f)
            txt = open(p, encoding='utf-8', errors='ignore').read()
            ms = list(rx.finditer(txt))
            if ms:
                print(f'--- {os.path.relpath(p, BASE)} ({len(ms)} matches) ---')
                for m in ms[:4]:
                    s = max(0, m.start()-100*ctx)
                    e = min(len(txt), m.end()+150*ctx)
                    print(txt[s:e].replace('\n', ' ')[:600])
                count += 1
                if count >= max_files:
                    sys.exit(0)
