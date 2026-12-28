import sys, os, re
BASE = r'D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41/jadx_out/sources'
str_re = re.compile(r'"((?:[^"\\]|\\.)*)"')
cn_re = re.compile(r'[\u4e00-\u9fff]')
for rel in sys.argv[1:]:
    p = os.path.join(BASE, rel.replace('/', os.sep))
    txt = open(p, encoding='utf-8', errors='ignore').read()
    ss = []
    for s in str_re.findall(txt):
        if cn_re.search(s) and s not in ss and len(s) < 150:
            ss.append(s)
    print('======', rel, f'({len(ss)} strings, {len(txt)//1024}KB) ======')
    print(' | '.join(ss))
    print()
