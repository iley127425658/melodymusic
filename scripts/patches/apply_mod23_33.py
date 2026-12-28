# -*- coding: utf-8 -*-
import io, os, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
BACK = os.path.join(ROOT, 'patch_backup', 'mod23_33_before')
os.makedirs(BACK, exist_ok=True)

def patch(rel, pairs):
    p = os.path.join(ROOT, rel)
    bak = os.path.join(BACK, rel.replace('/', '_'))
    if not os.path.exists(bak):
        shutil.copy2(p, bak)
    t = io.open(p, encoding='utf-8').read()
    for old, new, cnt in pairs:
        c = t.count(old)
        assert c == cnt, 'count mismatch in %s: got %d want %d for:\n%s' % (rel, c, cnt, old[:120])
        t = t.replace(old, new)
    with io.open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(t)
    print('patched', rel)

# 1. RhythmChartView
patch('apk_decoded/smali_classes2/aurabuyfix/ReportUi$RhythmChartView.smali', [
    ('.field private final accent:I\n',
     '.field private final accent:I\n\n.field public animProgress:F\n', 1),
    ('    iput-boolean p5, p0, Laurabuyfix/ReportUi$RhythmChartView;->dark:Z\n\n    return-void',
     '    iput-boolean p5, p0, Laurabuyfix/ReportUi$RhythmChartView;->dark:Z\n\n    const/high16 v0, 0x3f800000\n\n    iput v0, p0, Laurabuyfix/ReportUi$RhythmChartView;->animProgress:F\n\n    return-void', 1),
    (':cond_2\n    iget-object v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;',
     ':cond_2\n    iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->animProgress:F\n\n    mul-float v6, v6, v4\n\n    iget-object v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;', 1),
    ('invoke-static/range {v19 .. v20}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;',
     'move-object v21, v0\n\n    invoke-static/range {v19 .. v21}, Laurabuyfix/ChartRoll;->scaledBarText(JLjava/lang/Object;)Ljava/lang/String;', 1),
])

# 2. GenrePieView
patch('apk_decoded/smali_classes2/aurabuyfix/ReportUi$GenrePieView.smali', [
    ('.field private final dark:Z\n',
     '.field private final dark:Z\n\n.field public animProgress:F\n', 1),
    ('    iput-boolean p4, p0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z\n\n    return-void',
     '    iput-boolean p4, p0, Laurabuyfix/ReportUi$GenrePieView;->dark:Z\n\n    const/high16 v0, 0x3f800000\n\n    iput v0, p0, Laurabuyfix/ReportUi$GenrePieView;->animProgress:F\n\n    return-void', 1),
    ('    mul-float v18, v18, v1\n',
     '    mul-float v18, v18, v1\n\n    invoke-static {v18, v0}, Laurabuyfix/ChartRoll;->scaleAngle(FLjava/lang/Object;)F\n\n    move-result v18\n', 1),
    ('    mul-float v16, v2, v18\n',
     '    invoke-static {v2, v0}, Laurabuyfix/ChartRoll;->fractionAngle(FLjava/lang/Object;)F\n\n    move-result v16\n', 1),
    ('    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;\n\n    move-result-object v11\n\n    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;',
     '    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;\n\n    move-result-object v11\n\n    invoke-static {v11, v0}, Laurabuyfix/ChartRoll;->scaledIntObj(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Integer;\n\n    move-result-object v11\n\n    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;', 1),
])

# 3. run script
r = io.open(os.path.join(ROOT, 'analysis_tmp/run_mod23_32.py'), encoding='utf-8').read().replace('mod23_32', 'mod23_33')
with io.open(os.path.join(ROOT, 'analysis_tmp/run_mod23_33.py'), 'w', encoding='utf-8', newline='\n') as f:
    f.write(r)
print('PATCH_DONE')
