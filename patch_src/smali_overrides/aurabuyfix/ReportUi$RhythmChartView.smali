.class final Laurabuyfix/ReportUi$RhythmChartView;
.super Landroid/view/View;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RhythmChartView"
.end annotation


# instance fields
.field private final accent:I

.field public animProgress:F

.field private counts:[J

.field private final dark:Z

.field private final divider:I

.field private final p:Landroid/graphics/Paint;

.field private peak:I

.field private final textSec:I


# direct methods
.method constructor <init>(Landroid/content/Context;IIIZ)V
    .locals 1

    .line 1022
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 1015
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    const/4 p1, 0x6

    new-array p1, p1, [J

    .line 1018
    iput-object p1, p0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    const/4 p1, -0x1

    .line 1019
    iput p1, p0, Laurabuyfix/ReportUi$RhythmChartView;->peak:I

    .line 1023
    iput p2, p0, Laurabuyfix/ReportUi$RhythmChartView;->textSec:I

    iput p3, p0, Laurabuyfix/ReportUi$RhythmChartView;->divider:I

    iput p4, p0, Laurabuyfix/ReportUi$RhythmChartView;->accent:I

    iput-boolean p5, p0, Laurabuyfix/ReportUi$RhythmChartView;->dark:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Laurabuyfix/ReportUi$RhythmChartView;->animProgress:F

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 1031
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    .line 1032
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v9, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 1033
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr v2, v8

    sub-float v10, v1, v2

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float v11, v8, v1

    .line 1035
    iget-object v1, v0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    array-length v2, v1

    const-wide/16 v3, 0x1

    const/4 v12, 0x0

    move-wide v13, v3

    move v3, v12

    :goto_0
    if-ge v3, v2, :cond_1

    aget-wide v4, v1, v3

    cmp-long v6, v4, v13

    if-lez v6, :cond_0

    move-wide v13, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1036
    :cond_1
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v15, 0x40c00000    # 6.0f

    div-float v16, v1, v15

    const/high16 v1, 0x42080000    # 34.0f

    mul-float/2addr v1, v8

    const v2, 0x3f051eb8    # 0.52f

    mul-float v2, v2, v16

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 1038
    iget-object v1, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    iget v2, v0, Laurabuyfix/ReportUi$RhythmChartView;->divider:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    .line 1039
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v1, v8

    add-float v5, v10, v1

    iget-object v6, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const-string v18, "0-4"

    const-string v19, "4-8"

    const-string v20, "8-12"

    const-string v21, "12-16"

    const-string v22, "16-20"

    const-string v23, "20-24"

    .line 1041
    filled-new-array/range {v18 .. v23}, [Ljava/lang/String;

    move-result-object v1

    :goto_1
    const/4 v2, 0x6

    if-ge v12, v2, :cond_8

    int-to-float v2, v12

    mul-float v2, v2, v16

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v16, v3

    add-float/2addr v2, v4

    .line 1044
    iget-object v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    aget-wide v4, v4, v12

    long-to-float v6, v4

    long-to-float v15, v13

    div-float/2addr v6, v15

    sub-float v15, v10, v11

    mul-float/2addr v6, v15

    const-wide/16 v19, 0x0

    cmp-long v4, v4, v19

    const/high16 v5, 0x40a00000    # 5.0f

    if-lez v4, :cond_2

    mul-float v4, v8, v5

    cmpg-float v15, v6, v4

    if-gez v15, :cond_2

    move v6, v4

    .line 1046
    :cond_2
    iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->animProgress:F

    mul-float v6, v6, v4

    iget-object v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    iget v15, v0, Laurabuyfix/ReportUi$RhythmChartView;->peak:I

    if-ne v12, v15, :cond_3

    invoke-static {}, Laurabuyfix/ReportPatch;->accentColor()I

    move-result v15

    goto :goto_2

    :cond_3
    invoke-static {}, Laurabuyfix/ReportPatch;->barSoftColor()I

    move-result v15

    :goto_2
    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v4, v6, v4

    if-lez v4, :cond_4

    .line 1047
    new-instance v4, Landroid/graphics/RectF;

    div-float v15, v17, v3

    sub-float v3, v2, v15

    sub-float v5, v10, v6

    add-float/2addr v15, v2

    invoke-direct {v4, v3, v5, v15, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float v5, v8, v3

    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v5, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1049
    :cond_4
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->peak:I

    if-ne v12, v4, :cond_5

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_5
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1050
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->peak:I

    if-ne v12, v4, :cond_6

    invoke-static {}, Laurabuyfix/ReportPatch;->accentColor()I

    move-result v4

    goto :goto_4

    :cond_6
    iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->textSec:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1051
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    aget-wide v3, v3, v12

    cmp-long v3, v3, v19

    const/high16 v4, 0x41300000    # 11.0f

    if-lez v3, :cond_7

    .line 1052
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    mul-float v5, v9, v4

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1053
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    aget-wide v19, v3, v12

    move-object/from16 v21, v0

    invoke-static/range {v19 .. v21}, Laurabuyfix/ChartRoll;->scaledBarText(JLjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1054
    iget-object v5, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    const/high16 v15, 0x40000000    # 2.0f

    div-float/2addr v5, v15

    sub-float v5, v2, v5

    sub-float v6, v10, v6

    const/high16 v15, 0x40c00000    # 6.0f

    mul-float v18, v8, v15

    sub-float v6, v6, v18

    iget-object v15, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v5, v6, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1056
    :cond_7
    iget-object v3, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    mul-float/2addr v4, v9

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1057
    aget-object v3, v1, v12

    iget-object v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v2, v4

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/ReportUi$RhythmChartView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v8

    sub-float/2addr v4, v5

    iget-object v5, v0, Laurabuyfix/ReportUi$RhythmChartView;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    const/high16 v15, 0x40c00000    # 6.0f

    goto/16 :goto_1

    :cond_8
    return-void
.end method

.method setData([JI)V
    .locals 3

    if-eqz p1, :cond_0

    .line 1026
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Laurabuyfix/ReportUi$RhythmChartView;->counts:[J

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1027
    :cond_0
    iput p2, p0, Laurabuyfix/ReportUi$RhythmChartView;->peak:I

    .line 1028
    invoke-virtual {p0}, Laurabuyfix/ReportUi$RhythmChartView;->invalidate()V

    return-void
.end method
