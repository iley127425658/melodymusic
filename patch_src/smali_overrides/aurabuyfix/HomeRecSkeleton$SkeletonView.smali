.class public final Laurabuyfix/HomeRecSkeleton$SkeletonView;
.super Landroid/view/View;
.source "HomeRecSkeleton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/HomeRecSkeleton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SkeletonView"
.end annotation


# instance fields
.field private attached:Z

.field private final d:F

.field private entered:Z

.field private final pBar:Landroid/graphics/Paint;

.field private final pCard:Landroid/graphics/Paint;

.field private final pSweep:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final t0:J

.field private final tint:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .line 82
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 72
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pCard:Landroid/graphics/Paint;

    .line 73
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    .line 74
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pSweep:Landroid/graphics/Paint;

    .line 75
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    .line 77
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->t0:J

    .line 78
    iput-boolean v0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->attached:Z

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->entered:Z

    .line 83
    invoke-virtual {p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->d:F

    .line 84
    iput p2, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    .line 85
    invoke-virtual {p0, v0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setClickable(Z)V

    .line 86
    invoke-virtual {p0, v0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setFocusable(Z)V

    .line 87
    invoke-virtual {p0, v0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setFocusableInTouchMode(Z)V

    .line 88
    invoke-virtual {p0, v0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setBackgroundColor(I)V

    const/4 p2, 0x2

    .line 89
    invoke-virtual {p0, p2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setImportantForAccessibility(I)V

    .line 91
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private darkTint()Z
    .locals 6

    .line 208
    iget v0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v0, v2

    iget v2, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget p0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-double v2, p0

    const-wide v4, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x4061800000000000L    # 140.0

    cmpl-double p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private dp(F)F
    .locals 0

    .line 94
    iget p0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->d:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static withA(II)I
    .locals 2

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/16 v0, 0xff

    if-le p1, v0, :cond_1

    move p1, v0

    .line 215
    :cond_1
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 101
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->attached:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 106
    iput-boolean v0, p0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->attached:Z

    .line 107
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 45

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 120
    :try_start_0
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 121
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v8, 0x0

    cmpg-float v3, v1, v8

    if-lez v3, :cond_5

    cmpg-float v2, v2, v8

    if-gtz v2, :cond_0

    goto/16 :goto_4

    .line 124
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 125
    iget-wide v2, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->t0:J

    sub-long v4, v9, v2

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v11, v4, v5

    sub-long v2, v9, v2

    long-to-float v2, v2

    const/high16 v3, 0x43aa0000    # 340.0f

    div-float/2addr v2, v3

    const/high16 v12, 0x3f800000    # 1.0f

    .line 128
    invoke-static {v12, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-double v2, v2

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    sub-double v2, v13, v2

    const-wide v5, 0x400199999999999aL    # 2.2

    .line 129
    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    sub-float v2, v12, v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3e800000    # 0.25f

    add-float/2addr v2, v3

    const/high16 v15, 0x437f0000    # 255.0f

    mul-float/2addr v2, v15

    float-to-int v4, v2

    const/high16 v2, 0x41800000    # 16.0f

    .line 132
    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v3

    const v2, 0x425dc28f    # 55.44f

    .line 133
    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v16

    const/high16 v2, 0x41000000    # 8.0f

    .line 134
    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v17

    const v15, 0x4230c28f    # 44.19f

    .line 135
    invoke-direct {v0, v15}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v15

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v20, v3, v2

    sub-float v20, v1, v20

    const v1, 0x3ff33333    # 1.9f

    rem-float v21, v11, v1

    div-float v21, v21, v1

    const/4 v1, 0x3

    new-array v2, v1, [F

    .line 139
    fill-array-data v2, :array_0

    new-array v5, v1, [F

    .line 140
    fill-array-data v5, :array_1

    const/16 v25, 0x0

    move/from16 v6, v25

    :goto_0
    if-ge v6, v1, :cond_4

    int-to-float v1, v6

    const/high16 v26, 0x41e00000    # 28.0f

    mul-float v26, v26, v1

    .line 145
    iget-wide v13, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->t0:J

    sub-long v13, v9, v13

    long-to-float v13, v13

    sub-float v13, v13, v26

    const/high16 v14, 0x43960000    # 300.0f

    div-float/2addr v13, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-static {v8, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    float-to-double v13, v13

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    sub-double v13, v26, v13

    move-wide/from16 v29, v9

    const-wide v8, 0x400199999999999aL    # 2.2

    .line 146
    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v13

    double-to-float v10, v13

    sub-float v10, v12, v10

    add-float v13, v16, v17

    mul-float/2addr v13, v1

    .line 149
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    sub-float v14, v12, v10

    const/high16 v8, 0x41000000    # 8.0f

    .line 150
    invoke-direct {v0, v8}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v9

    mul-float/2addr v14, v9

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v14}, Landroid/graphics/Canvas;->translate(FF)V

    int-to-float v14, v4

    const v19, 0x3f333333    # 0.7f

    mul-float v19, v19, v10

    const v28, 0x3e99999a    # 0.3f

    add-float v19, v19, v28

    mul-float v14, v14, v19

    float-to-int v14, v14

    const/high16 v19, 0x40400000    # 3.0f

    mul-float v19, v19, v11

    const v28, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v28

    sub-float v1, v19, v1

    float-to-double v8, v1

    .line 153
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v1, v8

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v1, v8

    add-float/2addr v1, v8

    .line 154
    invoke-direct/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->darkTint()Z

    move-result v9

    if-eqz v9, :cond_1

    const v9, 0x3de147ae    # 0.11f

    goto :goto_1

    :cond_1
    const v9, 0x3d99999a    # 0.075f

    :goto_1
    invoke-direct/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->darkTint()Z

    move-result v31

    if-eqz v31, :cond_2

    const v31, 0x3d75c28f    # 0.06f

    goto :goto_2

    :cond_2
    const v31, 0x3d3851ec    # 0.045f

    :goto_2
    mul-float v1, v1, v31

    add-float/2addr v9, v1

    int-to-float v1, v14

    mul-float/2addr v1, v9

    float-to-int v1, v1

    const/16 v9, 0xff

    .line 155
    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v14, v1

    const v31, 0x3f970a3d    # 1.18f

    mul-float v12, v14, v31

    float-to-int v12, v12

    .line 156
    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    sub-float v12, v16, v15

    mul-float/2addr v12, v8

    add-float/2addr v12, v13

    .line 161
    iget-object v8, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    move/from16 v32, v4

    add-float v4, v3, v15

    move/from16 v33, v11

    add-float v11, v12, v15

    invoke-virtual {v8, v3, v12, v4, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 162
    iget-object v8, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    iget v11, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    invoke-static {v11, v9}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->withA(II)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    iget-object v8, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v0, v9}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v11

    move/from16 v34, v10

    invoke-direct {v0, v9}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v10

    iget-object v9, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v11, v10, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v8, 0x41200000    # 10.0f

    .line 166
    invoke-direct {v0, v8}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v8

    add-float/2addr v4, v8

    add-float v8, v3, v20

    const/high16 v9, 0x40800000    # 4.0f

    .line 167
    invoke-direct {v0, v9}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v9

    sub-float v9, v8, v9

    const/high16 v10, 0x41c00000    # 24.0f

    .line 168
    invoke-direct {v0, v10}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v10

    sub-float/2addr v9, v4

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 169
    aget v10, v2, v6

    mul-float/2addr v10, v9

    .line 170
    aget v11, v5, v6

    mul-float/2addr v9, v11

    const/high16 v11, 0x41600000    # 14.0f

    .line 172
    invoke-direct {v0, v11}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v11

    move-object/from16 v35, v2

    const/high16 v2, 0x41300000    # 11.0f

    .line 173
    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v2

    move-object/from16 v36, v5

    const/high16 v5, 0x40000000    # 2.0f

    .line 174
    invoke-direct {v0, v5}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v37

    add-float v37, v11, v37

    add-float v37, v37, v2

    sub-float v5, v15, v37

    const/high16 v31, 0x3f000000    # 0.5f

    mul-float v5, v5, v31

    add-float/2addr v12, v5

    .line 176
    iget-object v5, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    add-float/2addr v10, v4

    add-float/2addr v11, v12

    invoke-virtual {v5, v4, v12, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 177
    iget-object v5, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    iget v10, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    invoke-static {v10, v1}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->withA(II)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-direct {v0, v5}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v10

    invoke-direct {v0, v5}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v5

    iget-object v12, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v5, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 180
    iget-object v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v0, v5}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v10

    add-float/2addr v10, v11

    add-float/2addr v9, v4

    invoke-direct {v0, v5}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v12

    add-float/2addr v11, v12

    add-float/2addr v11, v2

    invoke-virtual {v1, v4, v10, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 181
    iget-object v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    iget v2, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->tint:I

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v14, v4

    float-to-int v4, v14

    const/16 v5, 0xa

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v4}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->withA(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    iget-object v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v2, 0x40900000    # 4.5f

    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v4

    invoke-direct {v0, v2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v2

    iget-object v5, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x430c0000    # 140.0f

    .line 185
    invoke-direct {v0, v1}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result v1

    sub-float v2, v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v5, v1, v4

    add-float v5, v20, v5

    mul-float v5, v5, v21

    add-float/2addr v2, v5

    .line 187
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-float v5, v13, v16

    .line 188
    invoke-virtual {v7, v3, v13, v8, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 189
    new-instance v8, Landroid/graphics/LinearGradient;

    const/16 v39, 0x0

    add-float v9, v2, v1

    const/16 v41, 0x0

    const/4 v1, 0x3

    new-array v10, v1, [I

    aput v25, v10, v25

    .line 190
    invoke-direct/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->darkTint()Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x10

    goto :goto_3

    :cond_3
    const/16 v1, 0x1c

    :goto_3
    const/4 v11, -0x1

    invoke-static {v11, v1}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->withA(II)I

    move-result v1

    const/4 v11, 0x1

    aput v1, v10, v11

    const/4 v1, 0x2

    aput v25, v10, v1

    const/4 v1, 0x3

    new-array v11, v1, [F

    fill-array-data v11, :array_2

    sget-object v44, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v37, v8

    move/from16 v38, v2

    move/from16 v40, v9

    move-object/from16 v42, v10

    move-object/from16 v43, v11

    invoke-direct/range {v37 .. v44}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 192
    iget-object v10, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pSweep:Landroid/graphics/Paint;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 193
    iget-object v8, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pSweep:Landroid/graphics/Paint;

    const/high16 v10, 0x437f0000    # 255.0f

    mul-float v11, v34, v10

    float-to-int v11, v11

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 194
    iget-object v8, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pSweep:Landroid/graphics/Paint;

    move v11, v1

    move-object/from16 v1, p1

    move/from16 v18, v4

    move-object/from16 v12, v35

    const/high16 v14, 0x41000000    # 8.0f

    move/from16 v19, v3

    move v3, v13

    move/from16 v13, v32

    move v4, v9

    move-object/from16 v9, v36

    const-wide v22, 0x400199999999999aL    # 2.2

    move/from16 v24, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 195
    iget-object v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->pSweep:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 196
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 198
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v6, v24, 0x1

    move-object v5, v9

    move v1, v11

    move-object v2, v12

    move v4, v13

    move/from16 v3, v19

    move-wide/from16 v13, v26

    move-wide/from16 v9, v29

    move/from16 v11, v33

    const/4 v8, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    goto/16 :goto_0

    .line 201
    :cond_4
    iget-boolean v1, v0, Laurabuyfix/HomeRecSkeleton$SkeletonView;->attached:Z

    if-eqz v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 202
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->postInvalidateOnAnimation()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_5
    :goto_4
    return-void

    :array_0
    .array-data 4
        0x3f0f5c29    # 0.56f
        0x3f2e147b    # 0.68f
        0x3ef0a3d7    # 0.47f
    .end array-data

    :array_1
    .array-data 4
        0x3eb851ec    # 0.36f
        0x3e99999a    # 0.3f
        0x3ed70a3d    # 0.42f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 111
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_0

    .line 112
    invoke-virtual {p0}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_0
    const p2, 0x4336547b    # 182.33f

    .line 115
    invoke-direct {p0, p2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/HomeRecSkeleton$SkeletonView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
