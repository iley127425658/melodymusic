.class public final Laurabuyfix/OobeFeatureArt;
.super Landroid/view/View;
.source "OobeFeatureArt.java"


# instance fields
.field private final mAccent:I

.field private mActive:Z

.field private mActiveSince:J

.field private mAnim:Landroid/animation/ValueAnimator;

.field private mElapsed:J

.field private mGateListener:Ljava/lang/Runnable;

.field private final mKind:I

.field private mLastTick:J

.field private mListenerAdded:Z

.field private final mP:Landroid/graphics/Paint;

.field private final mPath:Landroid/graphics/Path;

.field private final mRect:Landroid/graphics/RectF;

.field private sLayerP:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 37
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 29
    iput-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mActive:Z

    const-wide/16 v0, 0x0

    .line 30
    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    .line 31
    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mLastTick:J

    .line 32
    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mActiveSince:J

    .line 34
    iput-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mListenerAdded:Z

    .line 38
    iput p2, p0, Laurabuyfix/OobeFeatureArt;->mKind:I

    .line 39
    iput p3, p0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobeFeatureArt;)V
    .registers 1

    .line 22
    invoke-direct {p0}, Laurabuyfix/OobeFeatureArt;->syncAnim()V

    return-void
.end method

.method static synthetic access$100(Laurabuyfix/OobeFeatureArt;)J
    .registers 3

    .line 22
    iget-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mLastTick:J

    return-wide v0
.end method

.method static synthetic access$102(Laurabuyfix/OobeFeatureArt;J)J
    .registers 3

    .line 22
    iput-wide p1, p0, Laurabuyfix/OobeFeatureArt;->mLastTick:J

    return-wide p1
.end method

.method static synthetic access$214(Laurabuyfix/OobeFeatureArt;J)J
    .registers 5

    .line 22
    iget-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    return-wide v0
.end method

.method private dp(F)F
    .registers 3

    .line 107
    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    return p1
.end method

.method private drawAggregateCard(Landroid/graphics/Canvas;FFFFZ)V
    .registers 16

    .line 272
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 273
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    if-eqz p6, :cond_f

    const v1, -0xd3d3d2

    goto :goto_10

    :cond_f
    const/4 v1, -0x1

    :goto_10
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 274
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    add-float/2addr p4, p2

    add-float/2addr p5, p3

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 275
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 276
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 277
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 278
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v1, 0x330071e3

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 279
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 280
    iget-object p4, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p4, 0x0

    move v1, p4

    :goto_5e
    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, 0x3

    const/high16 v4, 0x40a00000    # 5.0f

    if-ge v1, v3, :cond_127

    mul-int/lit8 v3, v1, 0x1c

    add-int/lit8 v3, v3, 0xe

    int-to-float v3, v3

    .line 282
    invoke-direct {p0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    add-float/2addr v3, p3

    .line 283
    iget-object v5, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v6, p0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x33000000

    or-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 284
    iget-object v5, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {p0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    add-float/2addr v2, p2

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    add-float/2addr v6, p2

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {p0, v7}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    add-float/2addr v7, v3

    invoke-virtual {v5, v2, v3, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 285
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {p0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    invoke-direct {p0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    iget-object v6, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 286
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    if-eqz p6, :cond_ac

    const v4, -0xb7b7b6

    goto :goto_af

    :cond_ac
    const v4, -0x2e2e2a

    :goto_af
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v4, 0x42280000    # 42.0f

    invoke-direct {p0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    add-float/2addr v5, p2

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {p0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    add-float/2addr v6, v3

    mul-int/lit8 v7, v1, 0xa

    rsub-int/lit8 v7, v7, 0x70

    int-to-float v7, v7

    invoke-direct {p0, v7}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    add-float/2addr v7, p2

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v8

    add-float/2addr v8, v3

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 288
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v5, 0x40200000    # 2.5f

    invoke-direct {p0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    invoke-direct {p0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    iget-object v7, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 289
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    if-eqz p6, :cond_ef

    const v5, -0xc7c7c6

    goto :goto_f2

    :cond_ef
    const v5, -0x1a1a16

    :goto_f2
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 290
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {p0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    add-float/2addr v4, p2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    add-float/2addr v5, v3

    const/high16 v6, 0x42b40000    # 90.0f

    invoke-direct {p0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    add-float/2addr v6, p2

    invoke-direct {p0, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    add-float/2addr v3, v7

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 291
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-direct {p0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    iget-object v5, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5e

    :cond_127
    const p3, -0x19ffda

    const p6, -0xd35d07

    const v0, -0xce3d84

    .line 293
    filled-new-array {v0, p3, p6}, [I

    move-result-object p3

    :goto_134
    if-ge p4, v3, :cond_159

    .line 295
    iget-object p6, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    aget v0, p3, p4

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setColor(I)V

    mul-int/lit8 p6, p4, 0x10

    add-int/lit8 p6, p6, 0x12

    int-to-float p6, p6

    .line 296
    invoke-direct {p0, p6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result p6

    add-float/2addr p6, p2

    invoke-direct {p0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    sub-float v0, p5, v0

    invoke-direct {p0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    iget-object v5, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, v0, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_134

    :cond_159
    return-void
.end method

.method private drawMergeArt(Landroid/graphics/Canvas;II)V
    .registers 27

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 219
    iget-wide v0, v8, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    const/high16 v2, 0x452f0000    # 2800.0f

    float-to-long v3, v2

    rem-long/2addr v0, v3

    long-to-float v0, v0

    div-float/2addr v0, v2

    const v10, 0x3ea3d70a    # 0.32f

    cmpg-float v1, v0, v10

    const/high16 v11, 0x3f800000    # 1.0f

    if-gez v1, :cond_1e

    div-float/2addr v0, v10

    .line 221
    invoke-static {v0}, Laurabuyfix/OobeFeatureArt;->smooth(F)F

    move-result v0

    :goto_1a
    move v12, v0

    move/from16 v0, p2

    goto :goto_35

    :cond_1e
    const v1, 0x3f23d70a    # 0.64f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_29

    move/from16 v0, p2

    move v12, v11

    goto :goto_35

    :cond_29
    sub-float/2addr v0, v1

    const v1, 0x3eb851ec    # 0.36f

    div-float/2addr v0, v1

    .line 223
    invoke-static {v0}, Laurabuyfix/OobeFeatureArt;->smooth(F)F

    move-result v0

    sub-float v0, v11, v0

    goto :goto_1a

    :goto_35
    int-to-float v0, v0

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float v14, v0, v13

    move/from16 v0, p3

    int-to-float v0, v0

    const v1, 0x3eeb851f    # 0.46f

    mul-float v15, v0, v1

    const/high16 v7, 0x42c00000    # 96.0f

    .line 226
    invoke-direct {v8, v7}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    neg-float v0, v0

    invoke-direct {v8, v7}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    const/high16 v2, 0x42b80000    # 92.0f

    invoke-direct {v8, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    neg-float v2, v2

    const/4 v6, 0x3

    new-array v5, v6, [F

    const/4 v3, 0x0

    aput v0, v5, v3

    const/4 v0, 0x1

    aput v1, v5, v0

    const/4 v1, 0x2

    aput v2, v5, v1

    const/high16 v4, 0x42400000    # 48.0f

    .line 227
    invoke-direct {v8, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    neg-float v2, v2

    const/high16 v13, 0x42300000    # 44.0f

    invoke-direct {v8, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v13

    neg-float v13, v13

    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v8, v7}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    new-array v4, v6, [F

    aput v2, v4, v3

    aput v13, v4, v0

    aput v7, v4, v1

    const v1, -0x19ffda

    const v2, -0xd35d07

    const v7, -0xce3d84

    .line 228
    filled-new-array {v7, v1, v2}, [I

    move-result-object v13

    .line 229
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/OobeFeatureArt;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_9c

    move/from16 v17, v0

    goto :goto_9e

    :cond_9c
    move/from16 v17, v3

    :goto_9e
    move v7, v3

    :goto_9f
    const/16 v3, 0xff

    if-ge v7, v6, :cond_106

    .line 232
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 233
    aget v0, v5, v7

    sub-float v1, v11, v12

    mul-float/2addr v0, v1

    add-float/2addr v0, v14

    .line 234
    aget v2, v4, v7

    mul-float/2addr v2, v1

    add-float/2addr v2, v15

    mul-float v1, v12, v10

    sub-float v1, v11, v1

    .line 236
    invoke-virtual {v9, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 237
    invoke-virtual {v9, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 238
    iget-object v0, v8, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v0, 0x42200000    # 40.0f

    .line 239
    invoke-direct {v8, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    neg-float v2, v0

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {v8, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    neg-float v1, v0

    const/high16 v0, 0x42a00000    # 80.0f

    invoke-direct {v8, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v16

    const/high16 v0, 0x42c00000    # 96.0f

    invoke-direct {v8, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v18

    aget v19, v13, v7

    move/from16 v20, v0

    move-object/from16 v0, p0

    move/from16 v21, v1

    move-object/from16 v1, p1

    move/from16 v22, v3

    move/from16 v3, v21

    move-object/from16 v21, v4

    move/from16 v4, v16

    move-object/from16 v16, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move/from16 v6, v19

    move/from16 v19, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Laurabuyfix/OobeFeatureArt;->drawMiniCard(Landroid/graphics/Canvas;FFFFIZ)V

    .line 240
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v7, v19, 0x1

    move-object/from16 v5, v16

    move/from16 v6, v18

    move-object/from16 v4, v21

    goto :goto_9f

    :cond_106
    const v0, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v12, v0

    if-lez v0, :cond_14a

    .line 245
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 246
    iget-object v0, v8, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v12, v1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v0, 0x43160000    # 150.0f

    .line 247
    invoke-direct {v8, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    const/high16 v0, 0x43040000    # 132.0f

    invoke-direct {v8, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v13, v4, v0

    sub-float v2, v14, v13

    mul-float v13, v5, v0

    sub-float v6, v15, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v7, v3

    move v3, v6

    move/from16 v6, v17

    .line 248
    invoke-direct/range {v0 .. v6}, Laurabuyfix/OobeFeatureArt;->drawAggregateCard(Landroid/graphics/Canvas;FFFFZ)V

    .line 249
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 250
    iget-object v0, v8, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_14a
    return-void
.end method

.method private drawMiniCard(Landroid/graphics/Canvas;FFFFIZ)V
    .registers 23

    move-object v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    .line 255
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 256
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    if-eqz p7, :cond_16

    const v2, -0xd3d3d2

    goto :goto_17

    :cond_16
    const/4 v2, -0x1

    :goto_17
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    add-float v12, v10, p4

    add-float v2, v11, p5

    invoke-virtual {v1, v10, v11, v12, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 258
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 259
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 260
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 261
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-direct {p0}, Laurabuyfix/OobeFeatureArt;->mFlowGray()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 264
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    move/from16 v2, p6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 265
    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float/2addr v1, v10

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    add-float/2addr v2, v11

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 266
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    if-eqz p7, :cond_8d

    const v2, -0xc5c5c4

    goto :goto_90

    :cond_8d
    const v2, -0x1a1a16

    :goto_90
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v2, v10, v1

    const/high16 v1, 0x42100000    # 36.0f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v3, v11, v1

    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    sub-float v4, v12, v1

    const/high16 v1, 0x422c0000    # 43.0f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v5, v11, v1

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {p0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    invoke-direct {p0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    iget-object v8, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 268
    invoke-direct {p0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v2, v10, v1

    const/high16 v1, 0x42480000    # 50.0f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v3, v11, v1

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    sub-float v4, v12, v1

    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {p0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    add-float v5, v11, v1

    invoke-direct {p0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    invoke-direct {p0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v7

    iget-object v8, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawMiniViz(Landroid/graphics/Canvas;IIFLandroid/graphics/LinearGradient;F)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    move-object/from16 v4, p5

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float v5, v5, p6

    float-to-int v5, v5

    const/4 v6, 0x2

    if-gt v5, v6, :cond_13

    return-void

    .line 381
    :cond_13
    iget-object v7, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 382
    iget-object v7, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 383
    iget-object v7, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 384
    iget-object v7, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 385
    iget-object v7, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    move/from16 v7, p3

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    const/high16 v10, 0x40e00000    # 7.0f

    if-nez v2, :cond_9e

    const/high16 v2, 0x41600000    # 14.0f

    .line 388
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v2

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    mul-float/2addr v5, v8

    sub-float/2addr v7, v5

    const/4 v11, 0x0

    :goto_52
    const/4 v5, 0x6

    if-ge v11, v5, :cond_2ab

    const/high16 v5, 0x41d00000    # 26.0f

    .line 392
    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    const/high16 v6, 0x42480000    # 50.0f

    invoke-direct {v0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    iget-wide v12, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v12, v12

    const-wide v14, 0x406b800000000000L    # 220.0

    div-double/2addr v12, v14

    int-to-double v14, v11

    const-wide v16, 0x3feccccccccccccdL    # 0.9

    mul-double v14, v14, v16

    add-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v8

    add-float/2addr v12, v8

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    .line 393
    iget-object v6, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    int-to-float v12, v11

    add-float v13, v2, v4

    mul-float/2addr v12, v13

    add-float/2addr v12, v7

    mul-float/2addr v5, v8

    sub-float v13, v3, v5

    add-float v14, v12, v2

    add-float/2addr v5, v3

    invoke-virtual {v6, v12, v13, v14, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 394
    iget-object v5, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {v0, v10}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v6

    invoke-direct {v0, v10}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v12

    iget-object v13, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_52

    :cond_9e
    const/4 v13, 0x4

    const/high16 v14, 0x40800000    # 4.0f

    const/4 v15, 0x3

    const/high16 v11, 0x40400000    # 3.0f

    const/4 v9, 0x1

    if-ne v2, v9, :cond_109

    const/high16 v2, 0x41500000    # 13.0f

    .line 397
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-direct {v0, v10}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    mul-float/2addr v14, v2

    mul-float v6, v4, v11

    add-float/2addr v14, v6

    mul-float/2addr v14, v8

    sub-float/2addr v7, v14

    sub-float/2addr v3, v14

    .line 400
    iget-wide v8, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    const-wide/16 v16, 0xb4

    div-long v8, v8, v16

    long-to-int v6, v8

    const/4 v8, 0x0

    :goto_c0
    if-ge v8, v13, :cond_2ab

    const/4 v9, 0x0

    :goto_c3
    if-ge v9, v13, :cond_104

    mul-int/lit8 v10, v8, 0x7

    mul-int/lit8 v14, v9, 0xd

    add-int/2addr v10, v14

    mul-int/lit8 v14, v6, 0x3

    add-int/2addr v10, v14

    .line 403
    rem-int/lit8 v10, v10, 0x7

    .line 404
    iget-object v14, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    int-to-float v13, v5

    if-ge v10, v15, :cond_d8

    const v10, 0x3e6147ae    # 0.22f

    goto :goto_da

    :cond_d8
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_da
    mul-float/2addr v13, v10

    float-to-int v10, v13

    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 405
    iget-object v10, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    int-to-float v13, v9

    add-float v14, v2, v4

    mul-float/2addr v13, v14

    add-float/2addr v13, v7

    int-to-float v15, v8

    mul-float/2addr v15, v14

    add-float/2addr v15, v3

    add-float v14, v13, v2

    add-float v12, v15, v2

    invoke-virtual {v10, v13, v15, v14, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 406
    iget-object v10, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v12

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v13

    iget-object v14, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v13, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    const/4 v13, 0x4

    const/4 v15, 0x3

    goto :goto_c3

    :cond_104
    add-int/lit8 v8, v8, 0x1

    const/4 v13, 0x4

    const/4 v15, 0x3

    goto :goto_c0

    :cond_109
    const/high16 v8, 0x44c80000    # 1600.0f

    const-wide/16 v9, 0x640

    if-ne v2, v6, :cond_17e

    .line 410
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 411
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-direct {v0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 412
    iget-wide v12, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    rem-long/2addr v12, v9

    long-to-float v2, v12

    div-float/2addr v2, v8

    const/high16 v4, 0x41f00000    # 30.0f

    .line 413
    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {v0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v8

    mul-float/2addr v8, v2

    add-float/2addr v4, v8

    iget-object v8, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 414
    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    int-to-float v5, v5

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v12, v8, v2

    mul-float/2addr v5, v12

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 415
    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 416
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 417
    invoke-direct {v0, v6}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    iget-wide v5, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v5, v5

    const-wide v8, 0x4072c00000000000L    # 300.0

    div-double/2addr v5, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_2ab

    :cond_17e
    const/4 v5, 0x3

    if-ne v2, v5, :cond_1fc

    .line 419
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 420
    invoke-virtual {v1, v7, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 421
    iget-wide v2, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    rem-long/2addr v2, v9

    long-to-float v2, v2

    div-float/2addr v2, v8

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    const/high16 v2, 0x42400000    # 48.0f

    .line 422
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 423
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 424
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 425
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v3, 0x3f99999a    # 1.2f

    invoke-direct {v0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v2, 0x42180000    # 38.0f

    .line 427
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 428
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 429
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 430
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 431
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v3, v0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 432
    invoke-direct {v0, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 433
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 434
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_2ab

    :cond_1fc
    const/4 v4, 0x4

    if-ne v2, v4, :cond_242

    const/4 v11, 0x0

    :goto_200
    const/16 v2, 0xc

    if-ge v11, v2, :cond_2ab

    int-to-float v2, v11

    const/high16 v4, 0x40b00000    # 5.5f

    sub-float/2addr v2, v4

    div-float/2addr v2, v4

    const/high16 v4, 0x42fa0000    # 125.0f

    .line 438
    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    mul-float/2addr v4, v2

    add-float/2addr v4, v7

    float-to-double v5, v2

    const-wide v8, 0x400999999999999aL    # 3.2

    mul-double/2addr v5, v8

    .line 439
    iget-wide v8, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v8, v8

    const-wide v12, 0x4071800000000000L    # 280.0

    div-double/2addr v8, v12

    sub-double/2addr v5, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v2, v5

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    mul-float/2addr v2, v5

    add-float/2addr v2, v3

    .line 440
    rem-int/lit8 v5, v11, 0x3

    int-to-float v5, v5

    const v6, 0x40866666    # 4.2f

    add-float/2addr v5, v6

    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    iget-object v6, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_200

    .line 443
    :cond_242
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 444
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v4, 0x40600000    # 3.5f

    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 445
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    const/high16 v2, 0x42f00000    # 120.0f

    .line 446
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    sub-float v4, v7, v4

    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    add-float/2addr v7, v2

    const/4 v11, 0x0

    :goto_267
    const/16 v2, 0x28

    if-gt v11, v2, :cond_2a4

    int-to-float v2, v11

    const/high16 v5, 0x42200000    # 40.0f

    div-float/2addr v2, v5

    sub-float v6, v7, v4

    mul-float/2addr v6, v2

    add-float/2addr v6, v4

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    float-to-double v12, v2

    mul-double/2addr v12, v8

    .line 450
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v2, v8

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    mul-double/2addr v12, v8

    .line 451
    iget-wide v8, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v8, v8

    const-wide/high16 v14, 0x406e000000000000L    # 240.0

    div-double/2addr v8, v14

    sub-double/2addr v12, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    mul-float/2addr v8, v5

    mul-float/2addr v8, v2

    add-float v2, v3, v8

    .line 452
    iget-object v5, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    if-nez v11, :cond_29e

    invoke-virtual {v5, v6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2a1

    :cond_29e
    invoke-virtual {v5, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2a1
    add-int/lit8 v11, v11, 0x1

    goto :goto_267

    .line 454
    :cond_2a4
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 456
    :cond_2ab
    :goto_2ab
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 457
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private drawRadioArt(Landroid/graphics/Canvas;II)V
    .registers 24

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p3

    int-to-float v8, v0

    const v0, 0x3ee147ae    # 0.44f

    mul-float v9, v8, v0

    move/from16 v0, p2

    int-to-float v0, v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float v10, v0, v1

    .line 304
    iget-wide v1, v6, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    const-wide/16 v3, 0xe10

    rem-long/2addr v1, v3

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    long-to-double v1, v1

    mul-double/2addr v1, v3

    const-wide v3, 0x40ac200000000000L    # 3600.0

    div-double/2addr v1, v3

    .line 305
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v3, v11

    sub-float v3, v11, v3

    const-wide v4, 0x3ff99999a0000000L    # 1.600000023841858

    add-double/2addr v1, v4

    .line 306
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v11

    sub-float v12, v11, v1

    const v13, 0x3f3851ec    # 0.72f

    mul-float v2, v0, v13

    const/high16 v1, 0x41900000    # 18.0f

    .line 309
    invoke-direct {v6, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    sub-float v4, v9, v1

    const v1, 0x3f59999a    # 0.85f

    mul-float v14, v0, v1

    const/high16 v15, 0x41d00000    # 26.0f

    .line 310
    invoke-direct {v6, v15}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    add-float v16, v9, v0

    const/high16 v0, 0x42300000    # 44.0f

    .line 311
    invoke-direct {v6, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    const v17, 0x3e6147ae    # 0.22f

    mul-float v3, v3, v17

    const v18, 0x3f5c28f6    # 0.86f

    add-float v3, v3, v18

    mul-float v5, v0, v3

    const v19, 0x3e4ccccd    # 0.2f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobeFeatureArt;->drawSoftGlow(Landroid/graphics/Canvas;FFFF)V

    const/high16 v0, 0x42000000    # 32.0f

    .line 312
    invoke-direct {v6, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    mul-float v12, v12, v17

    add-float v12, v12, v18

    mul-float v4, v0, v12

    const v5, 0x3e3851ec    # 0.18f

    move-object/from16 v0, p0

    move v2, v14

    move/from16 v3, v16

    invoke-direct/range {v0 .. v5}, Laurabuyfix/OobeFeatureArt;->drawSoftGlow(Landroid/graphics/Canvas;FFFF)V

    .line 315
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 316
    invoke-virtual {v7, v10, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 317
    iget-wide v0, v6, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    const-wide/16 v2, 0x2ee0

    rem-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x463b8000    # 12000.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float/2addr v0, v1

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->rotate(F)V

    const/high16 v0, 0x42580000    # 54.0f

    .line 318
    invoke-direct {v6, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    .line 319
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 320
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v2, -0xe3e3e2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 321
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 322
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v12, 0x1

    move v1, v12

    :goto_c9
    const/4 v2, 0x4

    if-gt v1, v2, :cond_f9

    .line 324
    iget-object v2, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v3, 0x3f4ccccd    # 0.8f

    invoke-direct {v6, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 325
    iget-object v2, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    rem-int/lit8 v3, v1, 0x2

    if-nez v3, :cond_e2

    const v3, -0xcbcbc9

    goto :goto_e5

    :cond_e2
    const v3, -0xd7d7d5

    :goto_e5
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-int/lit8 v2, v1, 0x7

    int-to-float v2, v2

    .line 326
    invoke-direct {v6, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    sub-float v2, v0, v2

    iget-object v3, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v9, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c9

    .line 329
    :cond_f9
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const v2, 0x22ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 330
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v6, v14}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 331
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    neg-float v2, v0

    mul-float/2addr v2, v13

    mul-float/2addr v0, v13

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 332
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x42280000    # 42.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 334
    iget-object v0, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 335
    iget-object v0, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v1, v6, Laurabuyfix/OobeFeatureArt;->mAccent:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41980000    # 19.0f

    .line 336
    invoke-direct {v6, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 337
    iget-object v0, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x40866666    # 4.2f

    .line 338
    invoke-direct {v6, v0}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 339
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 342
    invoke-direct {v6, v15}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v0

    mul-float/2addr v14, v0

    const/high16 v1, 0x41200000    # 10.0f

    .line 343
    invoke-direct {v6, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    add-float/2addr v14, v2

    mul-float/2addr v14, v11

    sub-float/2addr v10, v14

    const/high16 v2, 0x41800000    # 16.0f

    .line 345
    invoke-direct {v6, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    sub-float/2addr v8, v3

    const/4 v3, 0x0

    :goto_169
    const/4 v4, 0x3

    if-ge v3, v4, :cond_1d8

    .line 347
    invoke-direct {v6, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-direct {v6, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    iget-wide v13, v6, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v13, v13

    const-wide v15, 0x4071800000000000L    # 280.0

    div-double/2addr v13, v15

    int-to-double v1, v3

    const-wide v15, 0x3ff6666666666666L    # 1.4

    mul-double/2addr v1, v15

    add-double/2addr v13, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v1, v11

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    .line 348
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 349
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v2, v6, Laurabuyfix/OobeFeatureArt;->mAccent:I

    const v5, 0xffffff

    and-int/2addr v2, v5

    if-ne v3, v12, :cond_1a2

    const/high16 v5, -0x1000000

    goto :goto_1a4

    :cond_1a2
    const/high16 v5, -0x56000000

    :goto_1a4
    or-int/2addr v2, v5

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 350
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    int-to-float v2, v3

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v6, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v9

    add-float/2addr v9, v0

    mul-float/2addr v9, v2

    add-float/2addr v9, v10

    sub-float v4, v8, v4

    invoke-direct {v6, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v13

    add-float/2addr v13, v0

    mul-float/2addr v2, v13

    add-float/2addr v2, v10

    add-float/2addr v2, v0

    invoke-virtual {v1, v9, v4, v2, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 351
    iget-object v1, v6, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v6, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    invoke-direct {v6, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    iget-object v9, v6, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4, v2, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    move v1, v5

    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_169

    :cond_1d8
    return-void
.end method

.method private drawSoftGlow(Landroid/graphics/Canvas;FFFF)V
    .registers 12

    .line 356
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x5

    :goto_8
    const/4 v1, 0x1

    if-lt v0, v1, :cond_35

    int-to-float v1, v0

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, p5

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v1

    const v4, 0x3f866666    # 1.05f

    sub-float/2addr v4, v3

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 360
    iget-object v3, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v4, p0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    const v5, 0xffffff

    and-int/2addr v4, v5

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, v4

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v1, p4

    .line 361
    iget-object v2, p0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_35
    return-void
.end method

.method private drawSplitArt(Landroid/graphics/Canvas;II)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 143
    iget-wide v1, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    const/high16 v3, 0x457a0000    # 4000.0f

    float-to-long v4, v3

    rem-long/2addr v1, v4

    long-to-float v1, v1

    div-float/2addr v1, v3

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v4, v1

    mul-double/2addr v4, v2

    .line 144
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    sub-float v1, v2, v1

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v1

    add-float/2addr v3, v2

    const/high16 v4, 0x41b00000    # 22.0f

    .line 146
    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    move/from16 v6, p2

    int-to-float v6, v6

    sub-float v8, v6, v5

    sub-float/2addr v8, v4

    mul-float/2addr v8, v3

    add-float/2addr v8, v5

    move/from16 v3, p3

    int-to-float v3, v3

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v9, v3

    const/high16 v3, 0x42c00000    # 96.0f

    .line 150
    invoke-direct {v0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    .line 153
    iget v10, v0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    const v11, 0xffffff

    and-int/2addr v10, v11

    const/high16 v11, 0x59000000

    or-int/2addr v10, v11

    .line 154
    iget-object v11, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 155
    iget-object v11, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v10, 0x7

    int-to-float v11, v10

    const/high16 v12, 0x41000000    # 8.0f

    .line 157
    invoke-direct {v0, v12}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v12

    mul-float/2addr v12, v11

    add-float/2addr v12, v5

    const/high16 v13, 0x41e00000    # 28.0f

    invoke-direct {v0, v13}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v13

    sub-float v13, v8, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    sub-float/2addr v12, v5

    const/4 v13, 0x0

    move v14, v13

    :goto_6f
    const/high16 v15, 0x3f800000    # 1.0f

    if-ge v14, v10, :cond_e7

    int-to-float v10, v14

    add-float/2addr v10, v2

    mul-float/2addr v10, v12

    div-float/2addr v10, v11

    add-float/2addr v10, v5

    move/from16 p3, v3

    .line 161
    iget-wide v2, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v2, v2

    const-wide v17, 0x4080400000000000L    # 520.0

    div-double v2, v2, v17

    move/from16 v17, v11

    move/from16 v18, v12

    int-to-double v11, v14

    const-wide v19, 0x3ff199999999999aL    # 1.1

    mul-double v11, v11, v19

    add-double/2addr v2, v11

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    const v3, 0x3f0ccccd    # 0.55f

    add-float/2addr v2, v3

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v1

    sub-float/2addr v15, v3

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    const v3, 0x3eb33333    # 0.35f

    add-float/2addr v2, v3

    mul-float v3, p3, v2

    mul-float/2addr v3, v15

    .line 164
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v12

    sub-float v12, v10, v12

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v3, v3, v16

    sub-float v15, v9, v3

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v19

    add-float v10, v10, v19

    add-float/2addr v3, v9

    invoke-virtual {v2, v12, v15, v10, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 165
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mRect:Landroid/graphics/RectF;

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    invoke-direct {v0, v11}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v10

    iget-object v11, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    move/from16 v3, p3

    move/from16 v2, v16

    move/from16 v11, v17

    move/from16 v12, v18

    const/4 v10, 0x7

    goto :goto_6f

    :cond_e7
    move/from16 p3, v3

    .line 169
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->reset()V

    .line 170
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 171
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 172
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct {v0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 173
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 174
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 175
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    iget v3, v0, Laurabuyfix/OobeFeatureArt;->mAccent:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 176
    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    add-float/2addr v2, v8

    sub-float/2addr v6, v4

    const/high16 v3, 0x41a00000    # 20.0f

    .line 177
    invoke-direct {v0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    add-float/2addr v3, v2

    cmpl-float v3, v6, v3

    if-lez v3, :cond_18e

    .line 178
    iget-object v3, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    const/high16 v3, 0x41200000    # 10.0f

    .line 180
    invoke-direct {v0, v3}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v5

    const v5, 0x3ecccccd    # 0.4f

    add-float/2addr v1, v5

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    :goto_149
    const/16 v1, 0x1c

    if-gt v13, v1, :cond_187

    int-to-float v4, v13

    int-to-float v1, v1

    div-float/2addr v4, v1

    sub-float v1, v6, v2

    mul-float/2addr v1, v4

    add-float/2addr v1, v2

    const-wide v11, 0x400921fb54442d18L    # Math.PI

    float-to-double v4, v4

    mul-double/2addr v4, v11

    .line 184
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const-wide/high16 v16, 0x4018000000000000L    # 6.0

    mul-double v4, v4, v16

    move v12, v11

    .line 185
    iget-wide v10, v0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-double v10, v10

    const-wide v16, 0x4075400000000000L    # 340.0

    div-double v10, v10, v16

    add-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    mul-float/2addr v4, v12

    add-float/2addr v4, v9

    .line 186
    iget-object v5, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    if-nez v13, :cond_180

    invoke-virtual {v5, v1, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_183

    :cond_180
    invoke-virtual {v5, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_183
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x1

    goto :goto_149

    .line 188
    :cond_187
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 192
    :cond_18e
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 193
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {v0, v2}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 194
    iget-object v1, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/OobeFeatureArt;->mFlowGray()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f147ae1    # 0.58f

    mul-float v3, p3, v1

    sub-float v4, v9, v3

    add-float v5, v9, v3

    .line 195
    iget-object v6, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v8

    move v3, v4

    move v4, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 198
    invoke-direct {v0, v1}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v1

    .line 199
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v2, 0x4

    const/4 v3, 0x1

    :goto_1cb
    if-lt v2, v3, :cond_1ef

    .line 201
    iget-object v4, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v5, 0x10000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, v2

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, v4

    .line 202
    invoke-direct {v0, v5}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v5

    add-float/2addr v5, v9

    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v6

    invoke-direct {v0, v4}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v4

    add-float/2addr v4, v1

    iget-object v6, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v5, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_1cb

    .line 204
    :cond_1ef
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 206
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 207
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-direct {v0, v15}, Laurabuyfix/OobeFeatureArt;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 208
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    const/high16 v3, 0x22000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 209
    iget-object v2, v0, Laurabuyfix/OobeFeatureArt;->mP:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawVizArt(Landroid/graphics/Canvas;II)V
    .registers 24

    move-object/from16 v7, p0

    .line 367
    iget-wide v0, v7, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    long-to-float v0, v0

    const/high16 v1, 0x44c80000    # 1600.0f

    div-float/2addr v0, v1

    float-to-double v1, v0

    .line 368
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    rem-int/lit8 v8, v3, 0x6

    add-int/lit8 v3, v8, 0x1

    .line 369
    rem-int/lit8 v3, v3, 0x6

    .line 370
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    sub-float/2addr v0, v1

    const v1, 0x3f3851ec    # 0.72f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_23

    const/4 v0, 0x0

    goto :goto_2c

    :cond_23
    sub-float/2addr v0, v1

    const v1, 0x3e8f5c29    # 0.28f

    div-float/2addr v0, v1

    .line 371
    invoke-static {v0}, Laurabuyfix/OobeFeatureArt;->smooth(F)F

    move-result v0

    :goto_2c
    move v9, v0

    move/from16 v0, p3

    int-to-float v0, v0

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v10, v0, v1

    .line 373
    new-instance v19, Landroid/graphics/LinearGradient;

    move/from16 v6, p2

    int-to-float v14, v6

    iget v0, v7, Laurabuyfix/OobeFeatureArt;->mAccent:I

    const v17, -0x40a50e

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object/from16 v11, v19

    move/from16 v16, v0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    const v0, 0x3a83126f    # 0.001f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v3

    move/from16 v3, p2

    move v4, v10

    move-object/from16 v5, v19

    move v6, v9

    .line 374
    invoke-direct/range {v0 .. v6}, Laurabuyfix/OobeFeatureArt;->drawMiniViz(Landroid/graphics/Canvas;IIFLandroid/graphics/LinearGradient;F)V

    :cond_60
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v6, v0, v9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move/from16 v3, p2

    move v4, v10

    move-object/from16 v5, v19

    .line 375
    invoke-direct/range {v0 .. v6}, Laurabuyfix/OobeFeatureArt;->drawMiniViz(Landroid/graphics/Canvas;IIFLandroid/graphics/LinearGradient;F)V

    return-void
.end method

.method private enterLayerPaint(F)Landroid/graphics/Paint;
    .registers 4

    .line 135
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->sLayerP:Landroid/graphics/Paint;

    if-nez v0, :cond_b

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Laurabuyfix/OobeFeatureArt;->sLayerP:Landroid/graphics/Paint;

    .line 136
    :cond_b
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->sLayerP:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 137
    iget-object p1, p0, Laurabuyfix/OobeFeatureArt;->sLayerP:Landroid/graphics/Paint;

    return-object p1
.end method

.method private mFlowGray()I
    .registers 3

    .line 213
    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_14

    const v0, -0xb7b7b6

    goto :goto_17

    :cond_14
    const v0, -0x2e2e2a

    :goto_17
    return v0
.end method

.method private static smooth(F)F
    .registers 3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_6

    move p0, v0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_d

    move p0, v0

    :cond_d
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private syncAnim()V
    .registers 4

    .line 64
    iget-boolean v0, p0, Laurabuyfix/OobeFeatureArt;->mActive:Z

    if-eqz v0, :cond_59

    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_59

    invoke-static {}, Laurabuyfix/VisibilityGate;->allowAmbientMotion()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 66
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_45

    const/4 v0, 0x2

    .line 67
    new-array v0, v0, [F

    fill-array-data v0, :array_6c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x3e8

    .line 68
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 69
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 70
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 71
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/OobeFeatureArt$2;

    invoke-direct {v1, p0}, Laurabuyfix/OobeFeatureArt$2;-><init>(Laurabuyfix/OobeFeatureArt;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 81
    :cond_45
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_6b

    .line 82
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mLastTick:J

    .line 83
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_6b

    .line 86
    :cond_59
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_68

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, p0, Laurabuyfix/OobeFeatureArt;->mAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 88
    :cond_68
    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->invalidate()V

    :cond_6b
    :goto_6b
    return-void

    :array_6c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 1

    .line 93
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 94
    invoke-direct {p0}, Laurabuyfix/OobeFeatureArt;->syncAnim()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    .line 98
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFeatureArt;->setActive(Z)V

    .line 99
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 110
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 111
    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/OobeFeatureArt;->getHeight()I

    move-result v1

    if-lez v0, :cond_70

    if-gtz v1, :cond_10

    goto :goto_70

    .line 114
    :cond_10
    iget v2, p0, Laurabuyfix/OobeFeatureArt;->mKind:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4e

    .line 115
    iget-boolean v2, p0, Laurabuyfix/OobeFeatureArt;->mActive:Z

    if-eqz v2, :cond_21

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Laurabuyfix/OobeFeatureArt;->mActiveSince:J

    sub-long/2addr v4, v6

    goto :goto_23

    :cond_21
    const-wide/16 v4, 0x270f

    :goto_23
    long-to-float v2, v4

    const/high16 v4, 0x43e10000    # 450.0f

    div-float/2addr v2, v4

    const/high16 v4, 0x3f800000    # 1.0f

    .line 116
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v2

    const v5, 0x3f6147ae    # 0.88f

    add-float/2addr v4, v5

    .line 119
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v8, v0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v8

    int-to-float v9, v1

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v9

    .line 120
    invoke-virtual {p1, v4, v4, v5, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    const/4 v7, 0x0

    .line 121
    invoke-direct {p0, v2}, Laurabuyfix/OobeFeatureArt;->enterLayerPaint(F)Landroid/graphics/Paint;

    move-result-object v10

    const/4 v6, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    .line 123
    :cond_4e
    iget v2, p0, Laurabuyfix/OobeFeatureArt;->mKind:I

    if-nez v2, :cond_56

    invoke-direct {p0, p1, v0, v1}, Laurabuyfix/OobeFeatureArt;->drawSplitArt(Landroid/graphics/Canvas;II)V

    goto :goto_66

    :cond_56
    const/4 v4, 0x1

    if-ne v2, v4, :cond_5d

    .line 124
    invoke-direct {p0, p1, v0, v1}, Laurabuyfix/OobeFeatureArt;->drawMergeArt(Landroid/graphics/Canvas;II)V

    goto :goto_66

    :cond_5d
    if-ne v2, v3, :cond_63

    .line 125
    invoke-direct {p0, p1, v0, v1}, Laurabuyfix/OobeFeatureArt;->drawRadioArt(Landroid/graphics/Canvas;II)V

    goto :goto_66

    .line 126
    :cond_63
    invoke-direct {p0, p1, v0, v1}, Laurabuyfix/OobeFeatureArt;->drawVizArt(Landroid/graphics/Canvas;II)V

    .line 127
    :goto_66
    iget v0, p0, Laurabuyfix/OobeFeatureArt;->mKind:I

    if-ne v0, v3, :cond_70

    .line 128
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_70
    :goto_70
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 103
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 104
    invoke-direct {p0}, Laurabuyfix/OobeFeatureArt;->syncAnim()V

    return-void
.end method

.method public setActive(Z)V
    .registers 6

    .line 43
    iput-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mActive:Z

    if-eqz p1, :cond_1b

    .line 45
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Laurabuyfix/OobeFeatureArt;->mElapsed:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Laurabuyfix/OobeFeatureArt;->mActiveSince:J

    .line 46
    new-instance p1, Laurabuyfix/OobeFeatureArt$1;

    invoke-direct {p1, p0}, Laurabuyfix/OobeFeatureArt$1;-><init>(Laurabuyfix/OobeFeatureArt;)V

    iput-object p1, p0, Laurabuyfix/OobeFeatureArt;->mGateListener:Ljava/lang/Runnable;

    .line 50
    :try_start_14
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->addListener(Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    .line 51
    iput-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mListenerAdded:Z
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_2c

    goto :goto_2c

    .line 54
    :cond_1b
    iget-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mListenerAdded:Z

    if-eqz p1, :cond_26

    iget-object p1, p0, Laurabuyfix/OobeFeatureArt;->mGateListener:Ljava/lang/Runnable;

    if-eqz p1, :cond_26

    .line 55
    :try_start_23
    invoke-static {p1}, Laurabuyfix/VisibilityGate;->removeListener(Ljava/lang/Runnable;)V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_26

    :catchall_26
    :cond_26
    const/4 p1, 0x0

    .line 57
    iput-boolean p1, p0, Laurabuyfix/OobeFeatureArt;->mListenerAdded:Z

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, Laurabuyfix/OobeFeatureArt;->mGateListener:Ljava/lang/Runnable;

    .line 60
    :catchall_2c
    :goto_2c
    invoke-direct {p0}, Laurabuyfix/OobeFeatureArt;->syncAnim()V

    return-void
.end method
