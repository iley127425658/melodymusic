# -*- coding: utf-8 -*-
"""mod23_16:
1) Fix listening stats patches not applying: ReportUi.active is only set by ReportActivity.setup,
   whereas ReportNav opens route/inline controllers via createRouteController/createInlineController.
   Register every controller with ReportPatch.registerController from non-protected hosts.
2) Hook ReportActivity.onCreate -> ReportPatch.schedule for immediate guard pass.
Does NOT touch any of the 20 protected files. Idempotent.
"""
import os
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

PROTECTED = [
    'smali/qqbuy.smali', 'smali/ut2.smali', 'smali/wm3.smali', 'smali/zy.smali',
    'smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali',
    'smali_classes2/aurabuyfix/AuraUiKit.smali',
    'smali_classes2/aurabuyfix/BackArrowView.smali',
    'smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali',
    'smali_classes2/aurabuyfix/BuyOverlay.smali',
    'smali_classes2/aurabuyfix/FavLibView$Adapter.smali',
    'smali_classes2/aurabuyfix/FavLibView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/FavLibView.smali',
    'smali_classes2/aurabuyfix/LikePlView$Adapter.smali',
    'smali_classes2/aurabuyfix/LikePlView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/LikePlView.smali',
    'smali_classes2/aurabuyfix/LiquidGlassTabs.smali',
    'smali_classes2/aurabuyfix/NativeGlassView.smali',
    'smali_classes2/aurabuyfix/ReportUi$Controller.smali',
    'smali_classes2/aurabuyfix/ReportUi.smali',
    'smali_classes2/aurabuyfix/TopBlur.smali',
]


def read_lf(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def verify_protected():
    base = os.path.join(ROOT, 'analysis_tmp', 'mod13_dec')
    mism = []
    for rel in PROTECTED:
        p1 = os.path.join(ROOT, 'apk_decoded', rel.replace('/', os.sep))
        p2 = os.path.join(base, rel.replace('/', os.sep))
        assert os.path.exists(p1) and os.path.exists(p2), rel
        if read_lf(p1) != read_lf(p2):
            mism.append(rel)
    assert not mism, 'Protected files changed: %r' % mism
    print('20 protected files verified identical to mod13 baseline.')


def apply_hooks():
    hook1 = '    invoke-static {p1}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V\n'
    p1 = os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportRoutePage$ReportBox.smali')
    s = read_lf(p1)
    anchor = ('    invoke-static {p1, p2, v0}, Laurabuyfix/ReportUi;->createRouteController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;\n\n'
              '    move-result-object p1\n')
    assert s.count(anchor) == 1, 'ReportBox anchor count %d' % s.count(anchor)
    if hook1.strip() not in s:
        s = s.replace(anchor, anchor + '\n' + hook1.rstrip('\n') + '\n', 1)
        write_lf(p1, s)
        print('Patched ReportRoutePage$ReportBox.smali')
    else:
        print('ReportRoutePage$ReportBox already hooked')

    hook2 = '    invoke-static {v0}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V\n'
    p2 = os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportInline$HostFrame.smali')
    s = read_lf(p2)
    anchor = ('    invoke-static {v0, v3, v4}, Laurabuyfix/ReportUi;->createInlineController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;\n\n'
              '    move-result-object v0\n')
    assert s.count(anchor) == 1, 'HostFrame anchor count %d' % s.count(anchor)
    if hook2.strip() not in s:
        s = s.replace(anchor, anchor + '\n' + hook2.rstrip('\n') + '\n', 1)
        write_lf(p2, s)
        print('Patched ReportInline$HostFrame.smali')
    else:
        print('ReportInline$HostFrame already hooked')

    p3 = os.path.join(ROOT, 'apk_decoded', 'smali', 'btm', 'm', 'auraplayer', 'qqbuy', 'ReportActivity.smali')
    s = read_lf(p3)
    anchor = '    invoke-static {p0}, Laurabuyfix/ReportUi;->setup(Landroid/app/Activity;)V\n'
    add = '\n    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V\n'
    assert s.count(anchor) == 1
    if 'ReportPatch;->schedule()V' not in s:
        s = s.replace(anchor, anchor + add, 1)
        write_lf(p3, s)
        print('Patched ReportActivity.smali')
    else:
        print('ReportActivity already hooked')


if __name__ == '__main__':
    verify_protected()
    apply_hooks()
    verify_protected()
