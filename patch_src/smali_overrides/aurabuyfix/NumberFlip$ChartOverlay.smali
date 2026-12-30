.class public final Laurabuyfix/NumberFlip$ChartOverlay;
.super Landroid/view/View;
.source "NumberFlip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/NumberFlip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ChartOverlay"
.end annotation


# instance fields
.field public accent:I

.field private anim:Landroid/animation/ValueAnimator;

.field private barVals:[J

.field public dark:Z

.field public holeColor:I

.field public isPie:Z

.field laidOut:Z

.field private lastWpH:I

.field private lastWpW:I

.field private final p:Landroid/graphics/Paint;

.field public palette:[I

.field private progress:F

.field private final rf:Landroid/graphics/RectF;

.field private sliceLabels:[Ljava/lang/String;

.field private sliceWeights:[F

.field public stats:Ljava/lang/Object;

.field public targetRef:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z[IIIZ)V
    .registers 8

    .line 198
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 187
    iput p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    .line 189
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    .line 190
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/4 p1, 0x6

    .line 191
    new-array p1, p1, [J

    iput-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    const/4 p1, 0x0

    .line 192
    new-array v0, p1, [Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceLabels:[Ljava/lang/String;

    .line 193
    new-array v0, p1, [F

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    const/4 v0, -0x1

    .line 194
    iput v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpW:I

    iput v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpH:I

    .line 195
    iput-boolean p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->laidOut:Z

    .line 199
    iput-boolean p2, p0, Laurabuyfix/NumberFlip$ChartOverlay;->isPie:Z

    .line 200
    iput-object p3, p0, Laurabuyfix/NumberFlip$ChartOverlay;->palette:[I

    .line 201
    iput p4, p0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    .line 202
    iput p5, p0, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    .line 203
    iput-boolean p6, p0, Laurabuyfix/NumberFlip$ChartOverlay;->dark:Z

    .line 204
    invoke-virtual {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->setWillNotDraw(Z)V

    .line 205
    invoke-virtual {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->setClickable(Z)V

    .line 206
    invoke-virtual {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->setFocusable(Z)V

    return-void
.end method

.method static synthetic access$102(Laurabuyfix/NumberFlip$ChartOverlay;F)F
    .registers 2

    .line 180
    iput p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    return p1
.end method

.method private drawBar(Landroid/graphics/Canvas;)V
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 370
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getHeight()I

    move-result v2

    if-lez v1, :cond_25e

    if-gtz v2, :cond_12

    goto/16 :goto_25e

    .line 372
    :cond_12
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v8, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float v9, v8, v3

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v8

    int-to-float v10, v2

    sub-float v2, v10, v3

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v11, v8, v3

    sub-float v12, v2, v11

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, v8

    sub-float v13, v12, v2

    const/high16 v2, 0x41a00000    # 20.0f

    cmpg-float v2, v13, v2

    if-gez v2, :cond_38

    return-void

    .line 379
    :cond_38
    iget-object v2, v0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    array-length v3, v2

    const-wide/16 v4, 0x1

    move-wide v5, v4

    const/4 v4, 0x0

    :goto_3f
    if-ge v4, v3, :cond_4b

    aget-wide v15, v2, v4

    cmp-long v17, v15, v5

    if-lez v17, :cond_48

    move-wide v5, v15

    :cond_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_4b
    int-to-float v1, v1

    sub-float v4, v1, v9

    sub-float v1, v4, v9

    const/high16 v15, 0x40c00000    # 6.0f

    div-float v16, v1, v15

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, v8

    const v2, 0x3f0f5c29    # 0.56f

    mul-float v2, v2, v16

    .line 383
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 386
    iget-object v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->reset()V

    .line 387
    iget-object v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 388
    iget-object v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 389
    iget-object v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v2, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    iget v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    const v14, 0x3f3851ec    # 0.72f

    # invokes: Laurabuyfix/NumberFlip;->blend(IIF)I
    invoke-static {v2, v3, v14}, Laurabuyfix/NumberFlip;->access$200(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v8

    add-float v14, v12, v1

    .line 390
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move-object/from16 v18, v3

    move v3, v12

    move/from16 v20, v10

    move/from16 v21, v11

    move-wide v10, v5

    move v5, v14

    move-object/from16 v6, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 392
    iget v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const v2, 0x3f0ccccd    # 0.55f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 393
    iget v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const v4, 0x3e6147ae    # 0.22f

    sub-float/2addr v3, v4

    const v4, 0x3f47ae14    # 0.78f

    div-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/4 v14, 0x0

    :goto_b6
    const/4 v4, 0x6

    if-ge v14, v4, :cond_25e

    int-to-float v4, v14

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float v4, v4, v16

    add-float/2addr v4, v9

    .line 397
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    aget-wide v5, v6, v14

    long-to-float v2, v5

    long-to-float v15, v10

    div-float/2addr v2, v15

    mul-float/2addr v2, v13

    const-wide/16 v23, 0x0

    cmp-long v5, v5, v23

    const/high16 v6, 0x40000000    # 2.0f

    if-lez v5, :cond_d5

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v15, v8, v5

    goto :goto_d9

    :cond_d5
    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v15, v8, v6

    .line 399
    :goto_d9
    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v15, v2, v1

    const/high16 v19, 0x3f800000    # 1.0f

    cmpl-float v22, v15, v19

    if-lez v22, :cond_121

    .line 404
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 405
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 406
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 407
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v8

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 408
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 409
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v25, v17, v6

    sub-float v6, v4, v25

    sub-float v15, v12, v15

    move/from16 v26, v9

    add-float v9, v4, v25

    invoke-virtual {v5, v6, v15, v9, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 410
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    move/from16 v9, v21

    invoke-virtual {v7, v5, v9, v9, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_125

    :cond_121
    move/from16 v26, v9

    move/from16 v9, v21

    .line 414
    :goto_125
    # getter for: Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;
    invoke-static {}, Laurabuyfix/NumberFlip;->access$000()Landroid/view/animation/PathInterpolator;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v5

    mul-float/2addr v5, v2

    const/high16 v6, 0x3f000000    # 0.5f

    cmpl-float v15, v5, v6

    if-lez v15, :cond_19f

    .line 416
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->reset()V

    .line 417
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 418
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 419
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v15, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 420
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float v21, v17, v15

    sub-float v15, v4, v21

    move/from16 v25, v3

    add-float v3, v15, v8

    sub-float v5, v12, v5

    move-wide/from16 v27, v10

    add-float v10, v4, v21

    sub-float v11, v10, v8

    move/from16 v21, v13

    sub-float v13, v12, v8

    invoke-virtual {v6, v3, v5, v11, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 421
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v8

    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v3, 0x3f733333    # 0.95f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_1a5

    .line 424
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 425
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v8

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 426
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 427
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    sub-float v5, v12, v2

    invoke-virtual {v3, v15, v5, v10, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 428
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v9, v9, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_1a5

    :cond_19f
    move/from16 v25, v3

    move-wide/from16 v27, v10

    move/from16 v21, v13

    .line 433
    :cond_1a5
    :goto_1a5
    iget v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v6, v3, v5

    if-lez v6, :cond_24b

    sub-float/2addr v3, v5

    const v5, 0x3ecccccd    # 0.4f

    div-float/2addr v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    .line 434
    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v3, v6

    float-to-int v3, v3

    .line 435
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->reset()V

    .line 436
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 437
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 438
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 439
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v13, 0x41200000    # 10.0f

    mul-float/2addr v11, v13

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 440
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 441
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    shl-int/lit8 v3, v3, 0x18

    iget v11, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    const v15, 0xffffff

    and-int/2addr v11, v15

    or-int/2addr v11, v3

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 442
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    aget-wide v18, v6, v14

    cmp-long v6, v18, v23

    const/high16 v11, 0x40a00000    # 5.0f

    if-lez v6, :cond_215

    invoke-static/range {v18 .. v19}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    sub-float v2, v12, v2

    mul-float v18, v8, v11

    sub-float v2, v2, v18

    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 443
    :cond_215
    iget-object v2, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 444
    iget-object v2, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v5, v13

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 445
    iget-boolean v2, v0, Laurabuyfix/NumberFlip$ChartOverlay;->dark:Z

    if-eqz v2, :cond_234

    const v2, -0x33000001    # -1.3421772E8f

    goto :goto_237

    :cond_234
    const v2, -0x99999a

    .line 446
    :goto_237
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    and-int/2addr v2, v15

    or-int/2addr v2, v3

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 447
    sget-object v2, Laurabuyfix/NumberFlip;->SLOT_SHORT:[Ljava/lang/String;

    aget-object v2, v2, v14

    mul-float/2addr v11, v8

    sub-float v3, v20, v11

    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_24c

    :cond_24b
    const/4 v10, 0x1

    :goto_24c
    add-int/lit8 v14, v14, 0x1

    move/from16 v13, v21

    move/from16 v3, v25

    move-wide/from16 v10, v27

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v15, 0x40c00000    # 6.0f

    move/from16 v21, v9

    move/from16 v9, v26

    goto/16 :goto_b6

    :cond_25e
    :goto_25e
    return-void
.end method

.method private drawPie(Landroid/graphics/Canvas;)V
    .registers 24

    move-object/from16 v0, p0

    .line 305
    iget-object v1, v0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    array-length v1, v1

    if-nez v1, :cond_8

    return-void

    .line 307
    :cond_8
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getHeight()I

    move-result v3

    if-lez v2, :cond_19b

    if-gtz v3, :cond_16

    goto/16 :goto_19b

    :cond_16
    int-to-float v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    int-to-float v6, v3

    mul-float v12, v6, v5

    .line 310
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_2d

    return-void

    :cond_2d
    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, v2

    .line 315
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    array-length v7, v6

    const/4 v9, 0x0

    move v13, v9

    const/4 v10, 0x0

    :goto_37
    if-ge v10, v7, :cond_43

    aget v11, v6, v10

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    add-float/2addr v13, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_37

    :cond_43
    cmpg-float v6, v13, v9

    if-gtz v6, :cond_48

    return-void

    .line 319
    :cond_48
    iget v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const v7, 0x3ee66666    # 0.45f

    div-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v14, 0x43b40000    # 360.0f

    mul-float v18, v6, v14

    cmpl-float v6, v18, v7

    const/4 v10, 0x1

    if-lez v6, :cond_a5

    .line 321
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->reset()V

    .line 322
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 323
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 324
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sub-float v11, v2, v3

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 325
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v11, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    iget v15, v0, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    const v8, 0x3eb33333    # 0.35f

    # invokes: Laurabuyfix/NumberFlip;->blend(IIF)I
    invoke-static {v11, v15, v8}, Laurabuyfix/NumberFlip;->access$200(IIF)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 326
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    add-float v8, v2, v3

    mul-float/2addr v8, v5

    sub-float v5, v4, v8

    sub-float v11, v12, v8

    add-float v15, v4, v8

    add-float/2addr v8, v12

    invoke-virtual {v6, v5, v11, v15, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 328
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/16 v19, 0x0

    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    const/high16 v17, -0x3d4c0000    # -90.0f

    move-object/from16 v15, p1

    move-object/from16 v16, v5

    move-object/from16 v20, v6

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 332
    :cond_a5
    iget v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const v6, 0x3f666666    # 0.9f

    div-float/2addr v5, v6

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v5, v14

    .line 334
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->reset()V

    .line 335
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 336
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 337
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    sub-float v7, v4, v2

    sub-float v8, v12, v2

    add-float v11, v4, v2

    add-float v15, v12, v2

    invoke-virtual {v6, v7, v8, v11, v15}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v7, 0x0

    const/high16 v8, -0x3d4c0000    # -90.0f

    :goto_d1
    if-ge v7, v1, :cond_115

    const v11, 0x3e4ccccd    # 0.2f

    cmpl-float v11, v5, v11

    if-lez v11, :cond_115

    .line 339
    iget-object v11, v0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    aget v11, v11, v7

    div-float/2addr v11, v13

    mul-float/2addr v11, v14

    .line 340
    invoke-static {v11, v5}, Ljava/lang/Math;->min(FF)F

    move-result v21

    cmpl-float v15, v21, v9

    if-lez v15, :cond_115

    .line 342
    iget-object v15, v0, Laurabuyfix/NumberFlip$ChartOverlay;->palette:[I

    if-eqz v15, :cond_f5

    array-length v6, v15

    if-lez v6, :cond_f5

    array-length v6, v15

    rem-int v6, v7, v6

    aget v6, v15, v6

    goto :goto_f7

    :cond_f5
    iget v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    .line 343
    :goto_f7
    iget-object v15, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->rf:Landroid/graphics/RectF;

    const/16 v19, 0x1

    iget-object v15, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    move-object/from16 v20, v15

    move-object/from16 v15, p1

    move-object/from16 v16, v6

    move/from16 v17, v8

    move/from16 v18, v21

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    sub-float v5, v5, v21

    add-float/2addr v8, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_d1

    .line 352
    :cond_115
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->reset()V

    .line 353
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 354
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 355
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 356
    iget-object v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v4, v12, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 358
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 359
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v5, v6

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 360
    iget-object v3, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    iget v5, v0, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, -0x3d4c0000    # -90.0f

    const/4 v5, 0x0

    :goto_15e
    if-ge v5, v1, :cond_19b

    .line 363
    iget-object v6, v0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    aget v6, v6, v5

    div-float/2addr v6, v13

    mul-float v16, v6, v14

    float-to-double v6, v3

    .line 364
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    add-float v9, v2, v11

    mul-float/2addr v8, v9

    add-float v10, v4, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v9

    add-float v17, v12, v6

    iget-object v9, v0, Laurabuyfix/NumberFlip$ChartOverlay;->p:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    move v7, v4

    move v8, v12

    move-object/from16 v18, v9

    move v9, v10

    move/from16 v10, v17

    move/from16 v17, v11

    move-object/from16 v11, v18

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v3, v16

    add-int/lit8 v5, v5, 0x1

    move/from16 v11, v17

    goto :goto_15e

    :cond_19b
    :goto_19b
    return-void
.end method

.method private loadData()V
    .registers 9

    .line 256
    :try_start_0
    iget-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->stats:Ljava/lang/Object;

    if-nez v0, :cond_5

    return-void

    .line 258
    :cond_5
    iget-boolean v1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->isPie:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_80

    .line 259
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "genres"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 260
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 261
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 262
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_57

    .line 264
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 265
    instance-of v5, v4, [Ljava/lang/String;

    if-eqz v5, :cond_2a

    .line 266
    check-cast v4, [Ljava/lang/String;

    .line 267
    array-length v5, v4

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2a

    const/4 v5, 0x1

    .line 268
    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    const/4 v6, 0x0

    cmpl-float v6, v5, v6

    if-lez v6, :cond_2a

    .line 269
    aget-object v4, v4, v2

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 275
    :cond_57
    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceLabels:[Ljava/lang/String;

    .line 276
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [F

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    .line 277
    :goto_69
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_be

    iget-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->sliceWeights:[F

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    aput v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_69

    .line 279
    :cond_80
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "slotCounts"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 280
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 281
    instance-of v1, v0, [J

    const-wide/16 v3, 0x0

    const/4 v5, 0x6

    if-eqz v1, :cond_a7

    .line 282
    check-cast v0, [J

    :goto_97
    if-ge v2, v5, :cond_be

    .line 283
    iget-object v1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    array-length v6, v0

    if-ge v2, v6, :cond_a1

    aget-wide v6, v0, v2

    goto :goto_a2

    :cond_a1
    move-wide v6, v3

    :goto_a2
    aput-wide v6, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_97

    .line 284
    :cond_a7
    instance-of v1, v0, [I

    if-eqz v1, :cond_be

    .line 285
    check-cast v0, [I

    :goto_ad
    if-ge v2, v5, :cond_be

    .line 286
    iget-object v1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->barVals:[J

    array-length v6, v0

    if-ge v2, v6, :cond_b8

    aget v6, v0, v2

    int-to-long v6, v6

    goto :goto_b9

    :cond_b8
    move-wide v6, v3

    :goto_b9
    aput-wide v6, v1, v2
    :try_end_bb
    .catchall {:try_start_0 .. :try_end_bb} :catchall_be

    add-int/lit8 v2, v2, 0x1

    goto :goto_ad

    :catchall_be
    :cond_be
    return-void
.end method


# virtual methods
.method public layoutOverlayToTarget(Landroid/view/View;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    .line 211
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v0, :cond_57

    if-gtz v1, :cond_10

    goto :goto_57

    :cond_10
    const/4 v2, 0x2

    .line 213
    new-array v3, v2, [I

    .line 214
    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 215
    new-array p1, v2, [I

    .line 216
    invoke-virtual {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_29

    invoke-virtual {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/view/View;->getLocationInWindow([I)V

    :cond_29
    const/4 v2, 0x0

    .line 217
    aget v4, v3, v2

    aget v2, p1, v2

    sub-int/2addr v4, v2

    const/4 v2, 0x1

    aget v3, v3, v2

    aget p1, p1, v2

    sub-int/2addr v3, p1

    .line 218
    invoke-virtual {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_4a

    .line 220
    iget v5, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v5, v0, :cond_43

    iget v5, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v5, v1, :cond_4a

    .line 221
    :cond_43
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 222
    :try_start_47
    invoke-virtual {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4a

    :catchall_4a
    :cond_4a
    add-int p1, v4, v0

    add-int v5, v3, v1

    .line 225
    invoke-virtual {p0, v4, v3, p1, v5}, Laurabuyfix/NumberFlip$ChartOverlay;->layout(IIII)V

    .line 226
    iput v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpW:I

    iput v1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpH:I

    .line 227
    iput-boolean v2, p0, Laurabuyfix/NumberFlip$ChartOverlay;->laidOut:Z

    :cond_57
    :goto_57
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 299
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 300
    iget-boolean v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->isPie:Z

    if-eqz v0, :cond_b

    invoke-direct {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->drawPie(Landroid/graphics/Canvas;)V

    goto :goto_e

    .line 301
    :cond_b
    invoke-direct {p0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->drawBar(Landroid/graphics/Canvas;)V

    :goto_e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 293
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 294
    iget p3, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpW:I

    if-ne p1, p3, :cond_b

    iget p3, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpH:I

    if-eq p2, p3, :cond_e

    :cond_b
    invoke-direct {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->loadData()V

    .line 295
    :cond_e
    iput p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpW:I

    iput p2, p0, Laurabuyfix/NumberFlip$ChartOverlay;->lastWpH:I

    return-void
.end method

.method public startSweep(JJ)V
    .registers 8

    .line 231
    invoke-direct {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->loadData()V

    .line 232
    iget-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    :cond_d
    const/4 v0, 0x0

    .line 233
    iput v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->progress:F

    const/4 v0, 0x2

    .line 234
    new-array v0, v0, [F

    fill-array-data v0, :array_50

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x0

    .line 235
    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 236
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 237
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    # getter for: Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;
    invoke-static {}, Laurabuyfix/NumberFlip;->access$000()Landroid/view/animation/PathInterpolator;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 238
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Laurabuyfix/NumberFlip$ChartOverlay$1;

    invoke-direct {p2, p0}, Laurabuyfix/NumberFlip$ChartOverlay$1;-><init>(Laurabuyfix/NumberFlip$ChartOverlay;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 244
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Laurabuyfix/NumberFlip$ChartOverlay$2;

    invoke-direct {p2, p0}, Laurabuyfix/NumberFlip$ChartOverlay$2;-><init>(Laurabuyfix/NumberFlip$ChartOverlay;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 250
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 251
    invoke-virtual {p0}, Laurabuyfix/NumberFlip$ChartOverlay;->invalidate()V

    return-void

    :array_50
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
