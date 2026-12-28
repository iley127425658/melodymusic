# -*- coding: utf-8 -*-
"""mod23_17 non-Java patches:
1. App label -> MelodyMusic (AndroidManifest android:label) + visible brand strings.
2. Settings -> About GitHub repository address -> https://github.com/iley127425658
   (t13 display text + pn1 :pswitch_7 click URL).
Does NOT touch any of the 20 protected smali files or data-marker strings.
"""
import glob
import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEC = os.path.join(ROOT, 'apk_decoded')
BACKUP = os.path.join(ROOT, 'patch_backup', 'mod23_17_before')
GH_USER = 'iley127425658'


def patch_file(rel, pairs):
    path = os.path.join(DEC, rel)
    raw = open(path, 'rb').read()
    text = raw.decode('utf-8')
    orig = text
    for old, new, expected in pairs:
        cnt = text.count(old)
        if cnt == expected:
            text = text.replace(old, new)
            print('  [patched] %s: %s -> %s (%d)' % (rel, old, new, cnt))
        elif cnt == 0 and new in text:
            print('  [already] %s: %s' % (rel, new))
        else:
            raise RuntimeError('Unexpected count %d (expected %d) in %s for %r' % (cnt, expected, rel, old))
    if text != orig:
        os.makedirs(BACKUP, exist_ok=True)
        bak = os.path.join(BACKUP, os.path.basename(rel) + '.orig')
        if not os.path.exists(bak):
            with open(bak, 'wb') as f:
                f.write(raw)
        with open(path, 'wb') as f:
            f.write(text.encode('utf-8'))


def main():
    patch_file('AndroidManifest.xml', [
        ('android:label="QQ音乐"', 'android:label="MelodyMusic"', 1),
    ])
    patch_file('smali/t13.smali', [
        ('"github.com/1989930042-pixel/AliveSmusic"', '"github.com/%s"' % GH_USER, 1),
    ])
    patch_file('smali/pn1.smali', [
        ('"https://github.com/1989930042-pixel/AliveSmusic"', '"https://github.com/%s"' % GH_USER, 1),
    ])
    patch_file('smali/tz4.smali', [
        ('"AliveSmusic"', '"MelodyMusic"', 1),
    ])
    patch_file('smali/gk6.smali', [
        ('"AliveSmusic v"', '"MelodyMusic v"', 1),
    ])
    patch_file('smali/btm/m/auraplayer/playback/PlaybackService.smali', [
        ('"AliveSmusic Playback"', '"MelodyMusic Playback"', 1),
    ])
    for p in sorted(glob.glob(os.path.join(DEC, 'res', 'values*', 'strings.xml'))):
        s = open(p, encoding='utf-8').read()
        if 'AliveSmusic' in s:
            rel = os.path.relpath(p, DEC).replace('\\', '/')
            cnt = s.count('AliveSmusic')
            bak = os.path.join(BACKUP, rel.replace('/', '_') + '.orig')
            if not os.path.exists(bak):
                shutil.copyfile(p, bak)
            open(p, 'w', encoding='utf-8').write(s.replace('AliveSmusic', 'MelodyMusic'))
            print('  [patched] %s (%d strings)' % (rel, cnt))

    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import apply_mod23_16 as m16
    m16.verify_protected()
    print('mod23_17 smali/manifest/strings patches applied & 20 protected files verified.')


if __name__ == '__main__':
    main()
