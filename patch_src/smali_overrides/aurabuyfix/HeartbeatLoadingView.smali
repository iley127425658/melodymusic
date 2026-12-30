.class public Laurabuyfix/HeartbeatLoadingView;
.super Landroid/view/View;
.source "HeartbeatLoadingView.java"


# instance fields
.field private final mAccent:I

.field private mAnimator:Landroid/animation/ValueAnimator;

.field private final mArcMatrix:Landroid/graphics/Matrix;

.field private final mArcPaint:Landroid/graphics/Paint;

.field private final mArcRect:Landroid/graphics/RectF;

.field private final mBarPaint:Landroid/graphics/Paint;

.field private final mDark:Z

.field private final mDiscPaint:Landroid/graphics/Paint;

.field private final mDotPaint:Landroid/graphics/Paint;

.field private final mGlowPaint:Landroid/graphics/Paint;

.field private mPhase:F

.field private final mRingPaint:Landroid/graphics/Paint;

.field private final mShadowPaint:Landroid/graphics/Paint;

.field private mSweepCx:F

.field private mSweepCy:F

.field private mSweepShader:Landroid/graphics/SweepGradient;

.field private final mTmpRect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 4

    .line 47
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 30
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/HeartbeatLoadingView;->mGlowPaint:Landroid/graphics/Paint;

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    .line 32
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/HeartbeatLoadingView;->mDiscPaint:Landroid/graphics/Paint;

    .line 33
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/HeartbeatLoadingView;->mShadowPaint:Landroid/graphics/Paint;

    .line 34
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/HeartbeatLoadingView;->mArcPaint:Landroid/graphics/Paint;

    .line 35
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/HeartbeatLoadingView;->mBarPaint:Landroid/graphics/Paint;

    .line 36
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/HeartbeatLoadingView;->mDotPaint:Landroid/graphics/Paint;

    .line 37
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mTmpRect:Landroid/graphics/RectF;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mArcRect:Landroid/graphics/RectF;

    .line 39
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mArcMatrix:Landroid/graphics/Matrix;

    .line 41
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Laurabuyfix/HeartbeatLoadingView;->mSweepCx:F

    .line 42
    iput v0, p0, Laurabuyfix/HeartbeatLoadingView;->mSweepCy:F

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Laurabuyfix/HeartbeatLoadingView;->mPhase:F

    .line 48
    iput p2, p0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    .line 49
    iput-boolean p3, p0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    .line 51
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 52
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 56
    const p1, 0x4059999a    # 3.4f

    invoke-direct {p0, p1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 58
    if-eqz p3, :cond_0

    const/high16 p1, 0x33000000

    goto :goto_0

    :cond_0
    const/high16 p1, 0x14000000

    :goto_0
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    const/4 p1, 0x2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Laurabuyfix/HeartbeatLoadingView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 61
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Laurabuyfix/HeartbeatLoadingView;->setClickable(Z)V

    .line 62
    invoke-virtual {p0, p1}, Laurabuyfix/HeartbeatLoadingView;->setWillNotDraw(Z)V

    .line 63
    return-void
.end method

.method static synthetic access$002(Laurabuyfix/HeartbeatLoadingView;F)F
    .locals 0

    .line 27
    iput p1, p0, Laurabuyfix/HeartbeatLoadingView;->mPhase:F

    return p1
.end method

.method private static clamp01(F)F
    .locals 3

    .line 74
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    cmpl-float v0, p0, v2

    if-lez v0, :cond_1

    move p0, v2

    :cond_1
    :goto_0
    return p0
.end method

.method private dp(F)F
    .locals 1

    .line 66
    invoke-virtual {p0}, Laurabuyfix/HeartbeatLoadingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    return p1
.end method

.method private startAnim()V
    .locals 3

    .line 179
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    return-void

    .line 182
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    .line 183
    const-wide/16 v1, 0x708

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 184
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 185
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 186
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/HeartbeatLoadingView$1;

    invoke-direct {v1, p0}, Laurabuyfix/HeartbeatLoadingView$1;-><init>(Laurabuyfix/HeartbeatLoadingView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 193
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 194
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stopAnim()V
    .locals 1

    .line 197
    iget-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 199
    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/HeartbeatLoadingView;->mAnimator:Landroid/animation/ValueAnimator;

    .line 201
    :cond_0
    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 70
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 205
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 206
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->startAnim()V

    .line 207
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 211
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->stopAnim()V

    .line 212
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 213
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    .line 88
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 89
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatLoadingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 90
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatLoadingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 91
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_c

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto/16 :goto_9

    .line 94
    :cond_0
    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v6, v1, v8

    .line 95
    mul-float/2addr v2, v8

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    sub-float v5, v2, v1

    .line 96
    iget v1, v0, Laurabuyfix/HeartbeatLoadingView;->mPhase:F

    const v2, 0x40c90fdb

    mul-float/2addr v1, v2

    .line 99
    float-to-double v3, v1

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    mul-double v17, v3, v1

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v1, v17, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v8

    add-float/2addr v1, v8

    .line 100
    const/high16 v2, 0x42840000    # 66.0f

    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v2

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v9

    mul-float/2addr v9, v1

    add-float/2addr v2, v9

    .line 101
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mGlowPaint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const/4 v14, 0x2

    new-array v13, v14, [I

    iget v9, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    iget-boolean v10, v0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    const/16 v16, 0x2a

    if-eqz v10, :cond_1

    move/from16 v10, v16

    goto :goto_0

    :cond_1
    const/16 v10, 0x22

    .line 102
    :goto_0
    invoke-static {v9, v10}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v9

    const/4 v12, 0x0

    aput v9, v13, v12

    iget v9, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    invoke-static {v9, v12}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v9

    const/16 v19, 0x1

    aput v9, v13, v19

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v9, v15

    move v10, v6

    move v11, v5

    move v8, v12

    move v12, v2

    move/from16 v22, v14

    move-object/from16 v14, v20

    move-object v8, v15

    move-object/from16 v15, v21

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 101
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 104
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mGlowPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v5, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    const/4 v12, 0x0

    :goto_1
    const/high16 v1, 0x3fc00000    # 1.5f

    const/high16 v2, 0x40400000    # 3.0f

    const/4 v8, 0x3

    if-ge v12, v8, :cond_3

    .line 108
    iget v8, v0, Laurabuyfix/HeartbeatLoadingView;->mPhase:F

    int-to-float v9, v12

    div-float/2addr v9, v2

    add-float/2addr v8, v9

    const/high16 v2, 0x3f800000    # 1.0f

    rem-float/2addr v8, v2

    .line 109
    sub-float v9, v2, v8

    mul-float v10, v9, v9

    sub-float v10, v2, v10

    .line 110
    const/high16 v11, 0x42000000    # 32.0f

    invoke-direct {v0, v11}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v13

    const/high16 v14, 0x42940000    # 74.0f

    invoke-direct {v0, v14}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v14

    invoke-direct {v0, v11}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v11

    sub-float/2addr v14, v11

    mul-float/2addr v14, v10

    add-float/2addr v13, v14

    .line 111
    const/high16 v10, 0x40a00000    # 5.0f

    mul-float/2addr v8, v10

    invoke-static {v8}, Laurabuyfix/HeartbeatLoadingView;->clamp01(F)F

    move-result v8

    mul-float/2addr v8, v9

    .line 112
    iget-object v10, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    const v11, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v11}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v11

    mul-float/2addr v11, v9

    add-float/2addr v1, v11

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 113
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    iget v9, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    const/high16 v10, 0x429c0000    # 78.0f

    mul-float/2addr v8, v10

    iget-boolean v10, v0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    if-eqz v10, :cond_2

    const v2, 0x3f933333    # 1.15f

    :cond_2
    mul-float/2addr v8, v2

    float-to-int v2, v8

    invoke-static {v9, v2}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v5, v13, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 117
    :cond_3
    const/high16 v9, 0x41f80000    # 31.0f

    invoke-direct {v0, v9}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v15

    .line 120
    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v2

    add-float/2addr v2, v5

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    add-float/2addr v1, v15

    iget-object v9, v0, Laurabuyfix/HeartbeatLoadingView;->mShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v2, v1, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 121
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mDiscPaint:Landroid/graphics/Paint;

    iget-boolean v2, v0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    if-eqz v2, :cond_4

    const v2, -0xdad6ce

    goto :goto_2

    :cond_4
    const/4 v2, -0x1

    :goto_2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mDiscPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 123
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mDiscPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v5, v15, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 124
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    iget v2, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    iget-boolean v9, v0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    if-eqz v9, :cond_5

    const/16 v16, 0x46

    :cond_5
    move/from16 v9, v16

    invoke-static {v2, v9}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    const v2, 0x3f99999a    # 1.2f

    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 126
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mRingPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v5, v15, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 129
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepShader:Landroid/graphics/SweepGradient;

    const/4 v14, 0x5

    if-eqz v1, :cond_7

    iget v1, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepCx:F

    cmpl-float v1, v1, v6

    if-nez v1, :cond_7

    iget v1, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepCy:F

    cmpl-float v1, v1, v5

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    const/16 v20, 0x0

    goto :goto_4

    .line 130
    :cond_7
    :goto_3
    iput v6, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepCx:F

    .line 131
    iput v5, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepCy:F

    .line 132
    iget v1, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v1

    .line 133
    iget v2, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    const/16 v9, 0x2d

    invoke-static {v2, v9}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v2

    .line 134
    iget v9, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    const/16 v10, 0x96

    invoke-static {v9, v10}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v9

    .line 135
    new-instance v10, Landroid/graphics/SweepGradient;

    new-array v11, v14, [I

    const/16 v20, 0x0

    aput v1, v11, v20

    aput v2, v11, v19

    aput v9, v11, v22

    iget v2, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    aput v2, v11, v8

    const/4 v2, 0x4

    aput v1, v11, v2

    new-array v1, v14, [F

    fill-array-data v1, :array_0

    invoke-direct {v10, v6, v5, v11, v1}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v10, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepShader:Landroid/graphics/SweepGradient;

    .line 139
    :goto_4
    const/high16 v1, 0x40600000    # 3.5f

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    add-float/2addr v1, v15

    .line 140
    iget-object v2, v0, Laurabuyfix/HeartbeatLoadingView;->mArcRect:Landroid/graphics/RectF;

    sub-float v9, v6, v1

    sub-float v10, v5, v1

    add-float v11, v6, v1

    add-float/2addr v1, v5

    invoke-virtual {v2, v9, v10, v11, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 141
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mArcMatrix:Landroid/graphics/Matrix;

    iget v2, v0, Laurabuyfix/HeartbeatLoadingView;->mPhase:F

    const/high16 v9, 0x43b40000    # 360.0f

    mul-float/2addr v2, v9

    invoke-virtual {v1, v2, v6, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 142
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepShader:Landroid/graphics/SweepGradient;

    iget-object v2, v0, Laurabuyfix/HeartbeatLoadingView;->mArcMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 143
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mArcPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Laurabuyfix/HeartbeatLoadingView;->mSweepShader:Landroid/graphics/SweepGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 144
    iget-object v2, v0, Laurabuyfix/HeartbeatLoadingView;->mArcRect:Landroid/graphics/RectF;

    const/4 v9, 0x0

    const/high16 v10, 0x43b40000    # 360.0f

    const/4 v11, 0x0

    iget-object v12, v0, Laurabuyfix/HeartbeatLoadingView;->mArcPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-wide/from16 v22, v3

    move v3, v9

    move v4, v10

    move/from16 v19, v5

    move v5, v11

    move/from16 v21, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 147
    const v1, 0x40cccccd    # 6.4f

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    .line 148
    const v2, 0x41233333    # 10.2f

    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v2

    .line 149
    const v3, 0x40266666    # 2.6f

    invoke-direct {v0, v3}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v3

    .line 150
    iget-object v4, v0, Laurabuyfix/HeartbeatLoadingView;->mBarPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 151
    iget-object v4, v0, Laurabuyfix/HeartbeatLoadingView;->mBarPaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    sub-float v11, v19, v2

    add-float v13, v19, v2

    iget-boolean v6, v0, Laurabuyfix/HeartbeatLoadingView;->mDark:Z

    if-eqz v6, :cond_8

    const v9, -0x703d01

    goto :goto_5

    :cond_8
    const v9, -0xd48001

    :goto_5
    move/from16 v16, v9

    if-eqz v6, :cond_9

    const v6, -0xb16a01

    goto :goto_6

    :cond_9
    const v6, -0xcb7d01

    :goto_6
    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v9, v5

    move/from16 v10, v21

    move/from16 v12, v21

    move v8, v14

    move/from16 v14, v16

    move/from16 v25, v15

    move v15, v6

    move-object/from16 v16, v24

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 153
    move/from16 v12, v20

    :goto_7
    if-ge v12, v8, :cond_a

    .line 154
    const v4, 0x3e99999a    # 0.3f

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    mul-double v5, v5, v22

    int-to-double v9, v12

    const-wide v13, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v13, v9

    add-double/2addr v5, v13

    .line 155
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v5, v4

    const v4, 0x3e4ccccd    # 0.2f

    const-wide/high16 v13, 0x4014000000000000L    # 5.0

    mul-double v13, v13, v22

    const-wide v15, 0x3ff5eb851eb851ecL    # 1.37

    mul-double/2addr v9, v15

    sub-double/2addr v13, v9

    const-wide v9, 0x3ff199999999999aL    # 1.1

    add-double/2addr v13, v9

    .line 156
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v6, v9

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 157
    invoke-static {v5}, Laurabuyfix/HeartbeatLoadingView;->clamp01(F)F

    move-result v4

    .line 158
    sub-float v5, v2, v3

    mul-float/2addr v5, v4

    add-float/2addr v5, v3

    .line 159
    add-int/lit8 v4, v12, -0x2

    int-to-float v4, v4

    mul-float/2addr v4, v1

    add-float v6, v21, v4

    .line 160
    iget-object v4, v0, Laurabuyfix/HeartbeatLoadingView;->mTmpRect:Landroid/graphics/RectF;

    const v9, 0x3fe66666    # 1.8f

    invoke-direct {v0, v9}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v10

    sub-float v10, v6, v10

    sub-float v11, v19, v5

    invoke-direct {v0, v9}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v9

    add-float/2addr v6, v9

    add-float v5, v19, v5

    invoke-virtual {v4, v10, v11, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 161
    iget-object v4, v0, Laurabuyfix/HeartbeatLoadingView;->mTmpRect:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v6

    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v5

    iget-object v9, v0, Laurabuyfix/HeartbeatLoadingView;->mBarPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v6, v5, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 153
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 163
    :cond_a
    iget-object v1, v0, Laurabuyfix/HeartbeatLoadingView;->mBarPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 166
    add-float v5, v19, v25

    const/high16 v1, 0x41d80000    # 27.0f

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    add-float/2addr v5, v1

    .line 167
    const/high16 v1, 0x41300000    # 11.0f

    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v1

    .line 168
    move/from16 v12, v20

    :goto_8
    const/4 v2, 0x3

    if-ge v12, v2, :cond_b

    .line 169
    int-to-double v3, v12

    const-wide v8, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v3, v8

    sub-double v3, v17, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr v3, v4

    .line 170
    const v6, 0x40066666    # 2.1f

    invoke-direct {v0, v6}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v6

    const v8, 0x3f666666    # 0.9f

    invoke-direct {v0, v8}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result v8

    mul-float/2addr v8, v3

    add-float/2addr v6, v8

    .line 171
    const/high16 v8, 0x42a00000    # 80.0f

    const/high16 v9, 0x432f0000    # 175.0f

    mul-float/2addr v3, v9

    add-float/2addr v3, v8

    float-to-int v3, v3

    .line 172
    iget-object v8, v0, Laurabuyfix/HeartbeatLoadingView;->mDotPaint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    iget-object v8, v0, Laurabuyfix/HeartbeatLoadingView;->mDotPaint:Landroid/graphics/Paint;

    iget v9, v0, Laurabuyfix/HeartbeatLoadingView;->mAccent:I

    invoke-static {v9, v3}, Laurabuyfix/HeartbeatLoadingView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    add-int/lit8 v3, v12, -0x1

    int-to-float v3, v3

    mul-float/2addr v3, v1

    add-float v3, v21, v3

    iget-object v8, v0, Laurabuyfix/HeartbeatLoadingView;->mDotPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v5, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 168
    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 176
    :cond_b
    return-void

    .line 92
    :cond_c
    :goto_9
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f1eb852    # 0.62f
        0x3f5c28f6    # 0.86f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 79
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 80
    if-gtz p1, :cond_1

    .line 81
    const/high16 p1, 0x43700000    # 240.0f

    invoke-direct {p0, p1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result p2

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_0

    invoke-direct {p0, p1}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result p1

    float-to-int p1, p1

    goto :goto_0

    :cond_0
    const/16 p1, 0x190

    .line 83
    :cond_1
    :goto_0
    const/high16 p2, 0x434e0000    # 206.0f

    invoke-direct {p0, p2}, Laurabuyfix/HeartbeatLoadingView;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/HeartbeatLoadingView;->setMeasuredDimension(II)V

    .line 84
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 217
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 218
    if-nez p2, :cond_0

    invoke-virtual {p0}, Laurabuyfix/HeartbeatLoadingView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 219
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->startAnim()V

    goto :goto_0

    .line 221
    :cond_0
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->stopAnim()V

    .line 223
    :goto_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 227
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 228
    if-nez p1, :cond_0

    .line 229
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->startAnim()V

    goto :goto_0

    .line 231
    :cond_0
    invoke-direct {p0}, Laurabuyfix/HeartbeatLoadingView;->stopAnim()V

    .line 233
    :goto_0
    return-void
.end method
