.class public final Laurabuyfix/OobeConfetti;
.super Landroid/view/View;
.source "OobeConfetti.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/OobeConfetti$Piece;
    }
.end annotation


# static fields
.field private static final COLORS:[I

.field private static final COUNT:I = 0x4b


# instance fields
.field private mAnim:Landroid/animation/ValueAnimator;

.field private mBottomSafe:F

.field private final mP:Landroid/graphics/Paint;

.field private final mPieces:[Laurabuyfix/OobeConfetti$Piece;

.field private final mR:Landroid/graphics/RectF;

.field private final mRand:Ljava/util/Random;

.field private mStartMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x6

    .line 15
    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Laurabuyfix/OobeConfetti;->COLORS:[I

    return-void

    nop

    :array_a
    .array-data 4
        -0xff8e1d
        -0xcb38a7
        -0x60f6
        -0x50ad22
        -0x29f6
        -0xf57b01
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x4b

    .line 23
    new-array p1, p1, [Laurabuyfix/OobeConfetti$Piece;

    iput-object p1, p0, Laurabuyfix/OobeConfetti;->mPieces:[Laurabuyfix/OobeConfetti$Piece;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/OobeConfetti;->mP:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Laurabuyfix/OobeConfetti;->mR:Landroid/graphics/RectF;

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Laurabuyfix/OobeConfetti;->mStartMs:J

    const/4 p1, 0x0

    .line 28
    iput p1, p0, Laurabuyfix/OobeConfetti;->mBottomSafe:F

    .line 29
    new-instance p1, Ljava/util/Random;

    const-wide/32 v0, 0x135296e

    invoke-direct {p1, v0, v1}, Ljava/util/Random;-><init>(J)V

    iput-object p1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    const/4 p1, 0x0

    .line 33
    invoke-virtual {p0, p1}, Laurabuyfix/OobeConfetti;->setClickable(Z)V

    .line 34
    invoke-virtual {p0, p1}, Laurabuyfix/OobeConfetti;->setFocusable(Z)V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobeConfetti;)V
    .registers 1

    .line 14
    invoke-direct {p0}, Laurabuyfix/OobeConfetti;->removeFromParent()V

    return-void
.end method

.method private cancelInternal()V
    .registers 2

    .line 86
    iget-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_a

    .line 87
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    :cond_a
    return-void
.end method

.method private mPiecesInit(FFF)V
    .registers 8

    const/4 p2, 0x0

    :goto_1
    const/16 v0, 0x4b

    if-ge p2, v0, :cond_9e

    .line 63
    new-instance v0, Laurabuyfix/OobeConfetti$Piece;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/OobeConfetti$Piece;-><init>(Laurabuyfix/OobeConfetti$1;)V

    .line 64
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v2, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v2

    const v2, 0x3e23d70a    # 0.16f

    add-float/2addr v1, v2

    mul-float/2addr v1, p1

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->x0:F

    .line 65
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41900000    # 18.0f

    add-float/2addr v1, v2

    mul-float/2addr v1, p3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->y0:F

    .line 66
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v1, v2

    mul-float/2addr v1, p3

    const/high16 v3, 0x44020000    # 520.0f

    mul-float/2addr v1, v3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->vx:F

    .line 67
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v3, 0x43520000    # 210.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x42f00000    # 120.0f

    add-float/2addr v1, v3

    mul-float/2addr v1, p3

    neg-float v1, v1

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->vy:F

    const/high16 v1, 0x44750000    # 980.0f

    mul-float/2addr v1, p3

    .line 68
    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->g:F

    .line 69
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v3, 0x40c8f5c3    # 6.28f

    mul-float/2addr v1, v3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->phase:F

    .line 70
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v3, 0x41100000    # 9.0f

    mul-float/2addr v1, v3

    add-float/2addr v1, v3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->freq:F

    .line 71
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x41200000    # 10.0f

    add-float/2addr v1, v3

    mul-float/2addr v1, p3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->amp:F

    .line 72
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v1, v3

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->rot0:F

    .line 73
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mRand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    sub-float/2addr v1, v2

    const/high16 v2, 0x44340000    # 720.0f

    mul-float/2addr v1, v2

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->vrot:F

    .line 74
    sget-object v1, Laurabuyfix/OobeConfetti;->COLORS:[I

    array-length v2, v1

    rem-int v2, p2, v2

    aget v1, v1, v2

    iput v1, v0, Laurabuyfix/OobeConfetti$Piece;->color:I

    .line 75
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mPieces:[Laurabuyfix/OobeConfetti$Piece;

    aput-object v0, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_1

    :cond_9e
    return-void
.end method

.method private removeFromParent()V
    .registers 2

    .line 81
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    :cond_11
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 1

    .line 93
    invoke-direct {p0}, Laurabuyfix/OobeConfetti;->cancelInternal()V

    .line 94
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 98
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 99
    iget-wide v0, p0, Laurabuyfix/OobeConfetti;->mStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_c

    return-void

    .line 100
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Laurabuyfix/OobeConfetti;->mStartMs:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_be

    const/high16 v1, 0x3fa00000    # 1.25f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_24

    goto/16 :goto_be

    :cond_24
    const v1, 0x3f99999a    # 1.2f

    div-float v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 102
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 103
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const v4, 0x3f1eb852    # 0.62f

    cmpl-float v5, v1, v4

    if-lez v5, :cond_46

    sub-float/2addr v1, v4

    const v4, 0x3ec28f5c    # 0.38f

    div-float/2addr v1, v4

    sub-float/2addr v2, v1

    .line 105
    :cond_46
    iget-object v1, p0, Laurabuyfix/OobeConfetti;->mPieces:[Laurabuyfix/OobeConfetti$Piece;

    array-length v4, v1

    const/4 v5, 0x0

    :goto_4a
    if-ge v5, v4, :cond_be

    aget-object v6, v1, v5

    if-nez v6, :cond_51

    goto :goto_bb

    .line 107
    :cond_51
    iget v7, v6, Laurabuyfix/OobeConfetti$Piece;->x0:F

    iget v8, v6, Laurabuyfix/OobeConfetti$Piece;->vx:F

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    iget v8, v6, Laurabuyfix/OobeConfetti$Piece;->freq:F

    mul-float/2addr v8, v0

    iget v9, v6, Laurabuyfix/OobeConfetti$Piece;->phase:F

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    iget v9, v6, Laurabuyfix/OobeConfetti$Piece;->amp:F

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    .line 108
    iget v8, v6, Laurabuyfix/OobeConfetti$Piece;->y0:F

    iget v9, v6, Laurabuyfix/OobeConfetti$Piece;->vy:F

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    const/high16 v9, 0x3f000000    # 0.5f

    iget v10, v6, Laurabuyfix/OobeConfetti$Piece;->g:F

    mul-float/2addr v10, v9

    mul-float/2addr v10, v0

    mul-float/2addr v10, v0

    add-float/2addr v8, v10

    .line 109
    iget v9, p0, Laurabuyfix/OobeConfetti;->mBottomSafe:F

    cmpl-float v9, v8, v9

    if-gtz v9, :cond_bb

    const/high16 v9, -0x3e600000    # -20.0f

    cmpg-float v9, v8, v9

    if-gez v9, :cond_82

    goto :goto_bb

    .line 110
    :cond_82
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 111
    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 112
    iget v7, v6, Laurabuyfix/OobeConfetti$Piece;->rot0:F

    iget v8, v6, Laurabuyfix/OobeConfetti$Piece;->vrot:F

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-virtual {p1, v7}, Landroid/graphics/Canvas;->rotate(F)V

    .line 113
    iget-object v7, p0, Laurabuyfix/OobeConfetti;->mP:Landroid/graphics/Paint;

    iget v6, v6, Laurabuyfix/OobeConfetti$Piece;->color:I

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget-object v6, p0, Laurabuyfix/OobeConfetti;->mP:Landroid/graphics/Paint;

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v7, v2

    float-to-int v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v6, v3

    const/high16 v7, 0x40e00000    # 7.0f

    mul-float/2addr v7, v3

    .line 116
    iget-object v8, p0, Laurabuyfix/OobeConfetti;->mR:Landroid/graphics/RectF;

    neg-float v9, v6

    neg-float v10, v7

    invoke-virtual {v8, v9, v10, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 117
    iget-object v6, p0, Laurabuyfix/OobeConfetti;->mR:Landroid/graphics/RectF;

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v3

    iget-object v8, p0, Laurabuyfix/OobeConfetti;->mP:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 118
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_bb
    :goto_bb
    add-int/lit8 v5, v5, 0x1

    goto :goto_4a

    :cond_be
    :goto_be
    return-void
.end method

.method public start()V
    .registers 6

    .line 38
    invoke-direct {p0}, Laurabuyfix/OobeConfetti;->cancelInternal()V

    .line 39
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getWidth()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getWidth()I

    move-result v0

    goto :goto_18

    :cond_e
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_18
    int-to-float v0, v0

    .line 40
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getHeight()I

    move-result v1

    if-lez v1, :cond_24

    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getHeight()I

    move-result v1

    goto :goto_2e

    :cond_24
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    :goto_2e
    int-to-float v1, v1

    .line 41
    invoke-virtual {p0}, Laurabuyfix/OobeConfetti;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v2

    sub-float v3, v1, v3

    .line 42
    iput v3, p0, Laurabuyfix/OobeConfetti;->mBottomSafe:F

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Laurabuyfix/OobeConfetti;->mStartMs:J

    .line 44
    invoke-direct {p0, v0, v1, v2}, Laurabuyfix/OobeConfetti;->mPiecesInit(FFF)V

    const/4 v0, 0x2

    .line 45
    new-array v0, v0, [F

    fill-array-data v0, :array_7e

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x4b0

    .line 46
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 47
    iget-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 48
    iget-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/OobeConfetti$1;

    invoke-direct {v1, p0}, Laurabuyfix/OobeConfetti$1;-><init>(Laurabuyfix/OobeConfetti;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 51
    iget-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/OobeConfetti$2;

    invoke-direct {v1, p0}, Laurabuyfix/OobeConfetti$2;-><init>(Laurabuyfix/OobeConfetti;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 58
    iget-object v0, p0, Laurabuyfix/OobeConfetti;->mAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_7e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
