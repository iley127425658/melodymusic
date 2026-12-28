import os
import re
import shutil
import subprocess
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
JAVA8 = r'C:\Program Files\Java\jdk1.8.0_321\bin'
ANDROID_JAR = r'D:/iyaee/Documents/harness/tools/android-sdk/platforms/android-35/android.jar'


def compile_java():
    stub_dir = os.path.join(ROOT, 'patch_build', 'stub_classes')
    cls_dir = os.path.join(ROOT, 'patch_build', 'classes')
    dex_dir = os.path.join(ROOT, 'patch_build', 'dex')
    for d in (stub_dir, cls_dir, dex_dir):
        if os.path.exists(d):
            shutil.rmtree(d)
        os.makedirs(d)

    stubs = [os.path.join(ROOT, 'patch_src', 'stubs', 'aurabuyfix', n)
             for n in ('CRef.java', 'HomeRecSkeleton.java')
             if os.path.exists(os.path.join(ROOT, 'patch_src', 'stubs', 'aurabuyfix', n))]
    if stubs:
        r = subprocess.run([os.path.join(JAVA8, 'javac.exe'), '-encoding', 'utf-8', '-source', '1.8', '-target', '1.8',
                            '-bootclasspath', ANDROID_JAR, '-d', stub_dir] + stubs, capture_output=True)
        if r.returncode != 0:
            print(r.stderr.decode('gbk', errors='replace'))
            sys.exit(1)

    src_dir = os.path.join(ROOT, 'patch_src', 'src', 'aurabuyfix')
    srcs = [os.path.join(src_dir, n) for n in os.listdir(src_dir) if n.endswith('.java')]
    r = subprocess.run([os.path.join(JAVA8, 'javac.exe'), '-encoding', 'utf-8', '-source', '1.8', '-target', '1.8',
                        '-bootclasspath', ANDROID_JAR, '-cp', stub_dir, '-d', cls_dir] + srcs, capture_output=True)
    if r.returncode != 0:
        print(r.stdout.decode('gbk', errors='replace'))
        print(r.stderr.decode('gbk', errors='replace'))
        sys.exit(1)

    classes = []
    for root, _, files in os.walk(cls_dir):
        for f in files:
            if f.endswith('.class'):
                classes.append(os.path.relpath(os.path.join(root, f), ROOT).replace('\\', '/'))
    cmd = [os.path.join(JAVA8, 'java.exe'), '-cp', 'tools/r8-java8.jar', 'com.android.tools.r8.D8',
           '--min-api', '33', '--lib', ANDROID_JAR, '--output', 'patch_build/dex'] + classes
    r = subprocess.run(cmd, cwd=ROOT, capture_output=True)
    print('D8 rc=', r.returncode)
    err = r.stderr.decode('utf-8', errors='replace')
    if err:
        print('D8 stderr:', err[-1500:])
    if r.returncode != 0:
        sys.exit(1)
    print('dex size:', os.path.getsize(os.path.join(dex_dir, 'classes.dex')))


def apply_clean_from_backup(rel):
    bk = os.path.join(ROOT, 'patch_backup_diag', os.path.basename(rel) + '.bak')
    dst = os.path.join(ROOT, rel)
    assert os.path.exists(bk), 'missing backup ' + bk
    shutil.copy2(bk, dst)


def inject_after_locals(path, method_sig, call_line, bump_locals):
    txt = open(path, encoding='utf-8').read()
    idx = txt.find(method_sig)
    assert idx != -1, 'method not found: ' + method_sig
    end = txt.find('.end method', idx)
    body = txt[idx:end]
    m = re.search(r'    \.locals (\d+)\n', body)
    assert m is not None
    locs = int(m.group(1))
    new_locs = max(locs, bump_locals)
    header_end = m.end()
    new_body = body[:m.start()] + '    .locals %d\n\n    %s\n' % (new_locs, call_line) + body[header_end:]
    txt = txt[:idx] + new_body + txt[end:]
    open(path, 'w', encoding='utf-8').write(txt)
    print('hooked:', method_sig, 'in', os.path.basename(path))


def apply_diag_smali():
    apply_clean_from_backup('apk_decoded/smali/v50.smali')
    apply_clean_from_backup('apk_decoded/smali/xw0.smali')
    v50 = os.path.join(ROOT, 'apk_decoded/smali/v50.smali')
    xw0 = os.path.join(ROOT, 'apk_decoded/smali/xw0.smali')

    inject_after_locals(v50, '.method public final M3(Lxi4;Lxw0;)V',
                        'invoke-static/range {p1 .. p2}, Laurabuyfix/PLDiag;->onM3(Ljava/lang/Object;Ljava/lang/Object;)V', 4)
    inject_after_locals(v50, '.method public final l3(Lww0;)V',
                        'invoke-static/range {p1 .. p1}, Laurabuyfix/PLDiag;->onL3(Ljava/lang/Object;)V', 10)
    inject_after_locals(v50, '.method public final Z3(Ltx0;Z)V',
                        'invoke-static/range {p1 .. p2}, Laurabuyfix/PLDiag;->onZ3(Ljava/lang/Object;Z)V', 7)
    inject_after_locals(v50, '.method public final J2(Lxw0;ZLnc2;Z)V',
                        'invoke-static/range {p1 .. p2}, Laurabuyfix/PLDiag;->onJ2(Ljava/lang/Object;Z)V', 14)
    inject_after_locals(v50, '.method public final M4(Lxi4;)V',
                        'invoke-static/range {p1 .. p1}, Laurabuyfix/PLDiag;->onM4(Ljava/lang/Object;)V', 6)
    inject_after_locals(v50, '.method public final E4(Lxw0;)V',
                        'invoke-static/range {p1 .. p1}, Laurabuyfix/PLDiag;->onE4(Ljava/lang/Object;)V', 6)
    inject_after_locals(v50, '.method public final C3(Ljava/util/List;ILxw0;)V',
                        'invoke-static/range {p1 .. p3}, Laurabuyfix/PLDiag;->onC3(Ljava/lang/Object;ILjava/lang/Object;)V', 6)
    inject_after_locals(xw0, '.method public final q(Ljava/util/List;)V',
                        'invoke-static/range {p0 .. p1}, Laurabuyfix/PLDiag;->onQ(Ljava/lang/Object;Ljava/lang/Object;)V', 2)

    # Hook b55.setValue (read-only passive) for all direct song-list state writes
    b55p = os.path.join(ROOT, 'apk_decoded/smali/b55.smali')
    btxt = open(b55p, encoding='utf-8').read()
    bsig = '.method public final setValue(Ljava/lang/Object;)V'
    if 'PLDiag;->onStateSet' not in btxt:
        idx = btxt.find(bsig)
        assert idx != -1, 'b55.setValue not found'
        end = btxt.find('.end method', idx)
        body = btxt[idx:end]
        m = re.search(r'    \.locals (\d+)\n', body)
        assert m is not None
        new_body = body[:m.end()] + '\n    invoke-static/range {p0 .. p1}, Laurabuyfix/PLDiag;->onStateSet(Ljava/lang/Object;Ljava/lang/Object;)V\n' + body[m.end():]
        btxt = btxt[:idx] + new_body + btxt[end:]
        open(b55p, 'w', encoding='utf-8').write(btxt)
        print('hooked b55.setValue')
    else:
        print('b55.setValue already hooked')

    # Hook tk3.f entry (fingerprint diff of all list inputs)
    tkp = os.path.join(ROOT, 'apk_decoded/smali/tk3.smali')
    ttxt = open(tkp, encoding='utf-8').read()
    tsig = '.method public static final f(Lv50;Li35;Lxi4;Lxw0;Ljava/lang/String;ZFLyn2;ZLlc2;Lfm6;ZZLjava/util/Set;Lnc2;Lnc2;Llc2;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lyd2;I)V'
    if 'PLDiag;->onTk3(' not in ttxt:
        idx = ttxt.find(tsig)
        assert idx != -1, 'tk3.f not found'
        end = ttxt.find('.end method', idx)
        body = ttxt[idx:end]
        m = re.search(r'    \.locals (\d+)\n', body)
        assert m is not None and int(m.group(1)) == 70, 'unexpected tk3.f locals: ' + m.group(0)
        snippet = (
            '    .locals 80\n\n'
            '    move-object/from16 v70, p0\n'
            '    move-object/from16 v71, p2\n'
            '    move-object/from16 v72, p3\n'
            '    move-object/from16 v73, p10\n'
            '    move-object/from16 v74, p4\n'
            '    move-object/from16 v75, p17\n'
            '    move-object/from16 v76, p18\n'
            '    move-object/from16 v77, p19\n'
            '    invoke-static/range {v70 .. v77}, Laurabuyfix/PLDiag;->onTk3(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n'
        )
        new_body = body[:m.start()] + snippet + body[m.end():]
        ttxt = ttxt[:idx] + new_body + ttxt[end:]
        open(tkp, 'w', encoding='utf-8').write(ttxt)
        print('hooked tk3.f entry')
    else:
        print('tk3.f already hooked')


if __name__ == '__main__':
    compile_java()
    apply_diag_smali()
