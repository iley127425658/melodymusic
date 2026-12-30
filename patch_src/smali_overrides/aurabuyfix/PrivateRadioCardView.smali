.class public final Laurabuyfix/PrivateRadioCardView;
.super Landroid/view/View;
.source "PrivateRadioCardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/PrivateRadioCardView$Listener;
    }
.end annotation


# static fields
.field private static sGlow:Landroid/graphics/Bitmap; = null

.field private static sIc:Landroid/graphics/Bitmap; = null

.field private static sPause:Landroid/graphics/Bitmap; = null

.field private static sPlay:Landroid/graphics/Bitmap; = null

.field private static sTriedAssets:Z = false

.field private static sVinyl:Landroid/graphics/Bitmap;


# instance fields
.field private attached:Z

.field private final borderPaint:Landroid/graphics/Paint;

.field private busy:Z

.field private final clip:Landroid/graphics/Path;

.field private discOffsetX:F

.field private downAt:J

.field private downMode:I

.field private downX:F

.field private downY:F

.field private final dp:F

.field private dragBaseEx:F

.field private dragBaseOff:F

.field private final gateListenerRunnable:Ljava/lang/Runnable;

.field private final gatePollRunnable:Ljava/lang/Runnable;

.field private hasCustomColor:Z

.field private hasInDiscColor:Z

.field private inDiscColor:I

.field private final labelColor:I

.field private lastPlayTarget:Z

.field private listener:Laurabuyfix/PrivateRadioCardView$Listener;

.field private morphAnim:Landroid/animation/ValueAnimator;

.field private final morphP1:Landroid/graphics/Path;

.field private final morphP2:Landroid/graphics/Path;

.field private morphT:F

.field private outDiscActive:Z

.field private outDiscColor:I

.field private outDiscExtraDeg:F

.field private outDiscOffsetX:F

.field private final p:Landroid/graphics/Paint;

.field private pendingDir:I

.field private playing:Z

.field private final rCard:Landroid/graphics/RectF;

.field private final rEnd:Landroid/graphics/RectF;

.field private final rPlay:Landroid/graphics/RectF;

.field private radioActive:Z

.field private final ringPaint:Landroid/graphics/Paint;

.field private rotDeg:F

.field private seedColor:I

.field private seedLine:Ljava/lang/String;

.field private final sp:F

.field private spin:Landroid/animation/ValueAnimator;

.field private spinPaused:Z

.field private spinStarted:Z

.field private stateInited:Z

.field private final subColor:I

.field private swipeAnim:Landroid/animation/ValueAnimator;

.field private swipeExtraDeg:F

.field private swipeReady:Z

.field private final textPaint:Landroid/text/TextPaint;

.field private final titleColor:I

.field private transAnim:Landroid/animation/ValueAnimator;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 12

    .line 92
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    const/4 v1, 0x0

    .line 76
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->lastPlayTarget:Z

    .line 77
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->stateInited:Z

    .line 79
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseOff:F

    .line 80
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseEx:F

    .line 82
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    .line 83
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    .line 450
    new-instance v2, Laurabuyfix/PrivateRadioCardView$2;

    invoke-direct {v2, p0}, Laurabuyfix/PrivateRadioCardView$2;-><init>(Laurabuyfix/PrivateRadioCardView;)V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->gatePollRunnable:Ljava/lang/Runnable;

    .line 455
    new-instance v2, Laurabuyfix/PrivateRadioCardView$3;

    invoke-direct {v2, p0}, Laurabuyfix/PrivateRadioCardView$3;-><init>(Laurabuyfix/PrivateRadioCardView;)V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->gateListenerRunnable:Ljava/lang/Runnable;

    .line 93
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    .line 94
    new-instance v2, Landroid/text/TextPaint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    .line 95
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    .line 96
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    .line 97
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    .line 98
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    .line 99
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->rPlay:Landroid/graphics/RectF;

    .line 100
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->clip:Landroid/graphics/Path;

    .line 101
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->rotDeg:F

    const/4 v5, 0x0

    .line 102
    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    .line 103
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->spinStarted:Z

    .line 104
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    .line 105
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    .line 106
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    .line 107
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->playing:Z

    .line 108
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->busy:Z

    .line 109
    const-string v6, ""

    iput-object v6, p0, Laurabuyfix/PrivateRadioCardView;->seedLine:Ljava/lang/String;

    const v6, -0x276596

    .line 110
    iput v6, p0, Laurabuyfix/PrivateRadioCardView;->seedColor:I

    .line 111
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->hasCustomColor:Z

    .line 112
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 113
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    .line 114
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->downY:F

    const-wide/16 v7, 0x0

    .line 115
    iput-wide v7, p0, Laurabuyfix/PrivateRadioCardView;->downAt:J

    .line 116
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    .line 117
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->pendingDir:I

    .line 118
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 119
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    .line 120
    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    .line 121
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    .line 122
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    .line 123
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    .line 124
    iput v6, p0, Laurabuyfix/PrivateRadioCardView;->outDiscColor:I

    .line 125
    iput v6, p0, Laurabuyfix/PrivateRadioCardView;->inDiscColor:I

    .line 126
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    .line 127
    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    .line 128
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    .line 129
    iput-object v5, p0, Laurabuyfix/PrivateRadioCardView;->morphAnim:Landroid/animation/ValueAnimator;

    .line 130
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    .line 131
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->sp:F

    const/4 v1, 0x2

    .line 132
    invoke-virtual {p0, v1, v5}, Laurabuyfix/PrivateRadioCardView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 133
    invoke-virtual {p0, v3}, Laurabuyfix/PrivateRadioCardView;->setClickable(Z)V

    .line 134
    const-string v1, "\u79c1\u4eba\u7535\u53f0"

    invoke-virtual {p0, v1}, Laurabuyfix/PrivateRadioCardView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 135
    sget-boolean v1, Laurabuyfix/PrivateRadioCardView;->sTriedAssets:Z

    if-nez v1, :cond_d4

    .line 136
    sput-boolean v3, Laurabuyfix/PrivateRadioCardView;->sTriedAssets:Z

    .line 137
    invoke-static {p1}, Laurabuyfix/PrivateRadioCardView;->loadAssets(Landroid/content/Context;)V

    .line 139
    :cond_d4
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 140
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, -0x66000001

    .line 141
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 142
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    .line 143
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, 0x33ffffff

    .line 144
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p2, :cond_104

    const p1, -0x595954

    goto :goto_107

    :cond_104
    const p1, -0x949490

    .line 145
    :goto_107
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->labelColor:I

    if-eqz p2, :cond_10f

    const p1, -0xd0d0c

    goto :goto_112

    :cond_10f
    const p1, -0xeeeeed

    .line 146
    :goto_112
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->titleColor:I

    if-eqz p2, :cond_11a

    const p1, -0x71716c

    goto :goto_11d

    :cond_11a
    const p1, -0x858580

    .line 147
    :goto_11d
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->subColor:I

    return-void
.end method

.method static synthetic access$002(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    return p1
.end method

.method static synthetic access$100(Laurabuyfix/PrivateRadioCardView;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    return p0
.end method

.method static synthetic access$200(Laurabuyfix/PrivateRadioCardView;)V
    .registers 1

    .line 24
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->syncSpin()V

    return-void
.end method

.method static synthetic access$302(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->rotDeg:F

    return p1
.end method

.method static synthetic access$402(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    return p1
.end method

.method static synthetic access$502(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    return p1
.end method

.method static synthetic access$602(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    return p1
.end method

.method static synthetic access$702(Laurabuyfix/PrivateRadioCardView;F)F
    .registers 2

    .line 24
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    return p1
.end method

.method static synthetic access$802(Laurabuyfix/PrivateRadioCardView;Z)Z
    .registers 2

    .line 24
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    return p1
.end method

.method static synthetic access$902(Laurabuyfix/PrivateRadioCardView;Z)Z
    .registers 2

    .line 24
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    return p1
.end method

.method private animatePlayMorph(F)V
    .registers 6

    .line 210
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->morphAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 211
    :cond_7
    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    const/4 v1, 0x2

    .line 212
    new-array v1, v1, [F

    fill-array-data v1, :array_34

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0xd2

    .line 213
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 214
    new-instance v2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 215
    new-instance v2, Laurabuyfix/PrivateRadioCardView$1;

    invoke-direct {v2, p0, v0, p1}, Laurabuyfix/PrivateRadioCardView$1;-><init>(Laurabuyfix/PrivateRadioCardView;FF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 222
    iput-object v1, p0, Laurabuyfix/PrivateRadioCardView;->morphAnim:Landroid/animation/ValueAnimator;

    .line 223
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    goto :goto_33

    .line 225
    :catchall_2e
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    .line 226
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    :goto_33
    return-void

    :array_34
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private animateSwipeRelease(ZIFF)V
    .registers 7

    if-eqz p1, :cond_6

    .line 577
    invoke-direct {p0, p2, p3, p4}, Laurabuyfix/PrivateRadioCardView;->startSwipeTransition(IFF)V

    return-void

    .line 580
    :cond_6
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->cancelAnimatorsOnly()V

    const/4 p1, 0x0

    .line 581
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    .line 582
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    const/4 p1, 0x2

    .line 584
    :try_start_f
    new-array p1, p1, [F

    fill-array-data p1, :array_40

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0x12c

    .line 585
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 586
    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const v0, 0x3f59999a    # 0.85f

    invoke-direct {p2, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 589
    new-instance p2, Laurabuyfix/PrivateRadioCardView$5;

    invoke-direct {p2, p0, p3, p4}, Laurabuyfix/PrivateRadioCardView$5;-><init>(Laurabuyfix/PrivateRadioCardView;FF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 597
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    .line 598
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_35
    .catchall {:try_start_f .. :try_end_35} :catchall_36

    goto :goto_3e

    :catchall_36
    const/4 p1, 0x0

    .line 600
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 601
    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    .line 602
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    :goto_3e
    return-void

    nop

    :array_40
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private cancelAnimatorsOnly()V
    .registers 2

    .line 548
    :try_start_0
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 549
    :cond_7
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_e

    :catchall_e
    :cond_e
    const/4 v0, 0x0

    .line 552
    iput-object v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    .line 553
    iput-object v0, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    return-void
.end method

.method private cancelSwipeAnim()V
    .registers 3

    .line 557
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->cancelAnimatorsOnly()V

    const/4 v0, 0x0

    .line 558
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    const/4 v1, 0x0

    .line 559
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    .line 560
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    .line 561
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    return-void
.end method

.method private curDiscColor()I
    .registers 2

    .line 176
    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->hasCustomColor:Z

    if-eqz v0, :cond_7

    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->seedColor:I

    goto :goto_a

    :cond_7
    const v0, -0x276596

    :goto_a
    return v0
.end method

.method private disallowParentIntercept(Z)V
    .registers 3

    .line 659
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_4
    if-eqz v0, :cond_e

    .line 661
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 662
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    goto :goto_4

    :catchall_e
    :cond_e
    return-void
.end method

.method private drawDisc(Landroid/graphics/Canvas;FFFIF)V
    .registers 16

    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p4, v0

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, p4

    .line 346
    iget-object v3, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 347
    iget-object v3, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 348
    iget-object v3, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 349
    iget-object v3, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 351
    sget-object v3, Laurabuyfix/PrivateRadioCardView;->sVinyl:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_62

    .line 352
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 353
    iget v3, p0, Laurabuyfix/PrivateRadioCardView;->rotDeg:F

    add-float/2addr v3, p6

    invoke-virtual {p1, v3, p2, p3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 354
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {p5}, Laurabuyfix/PrivateRadioCardView;->vinylBodyTint(I)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p6, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 355
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 356
    sget-object p6, Laurabuyfix/PrivateRadioCardView;->sVinyl:Landroid/graphics/Bitmap;

    move-object v3, v4

    check-cast v3, Landroid/graphics/Rect;

    new-instance v3, Landroid/graphics/RectF;

    sub-float v6, p2, v1

    sub-float v7, p3, v1

    add-float v8, p2, v1

    add-float/2addr v1, p3

    invoke-direct {v3, v6, v7, v8, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, v4, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 357
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p6, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 358
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_6f

    .line 360
    :cond_62
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const v3, -0xe3e3e0

    invoke-virtual {p6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 361
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v1, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 364
    :goto_6f
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 365
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-static {p5}, Laurabuyfix/PrivateRadioCardView;->labelShade(I)I

    move-result p5

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v2, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 368
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    const p6, 0x3affffff

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    iget p6, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr p6, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p6}, Ljava/lang/Math;->max(FF)F

    move-result p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p5, 0x3f570a3d    # 0.84f

    mul-float/2addr p5, v2

    .line 370
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 371
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    const/high16 p6, 0x2b000000

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3ee66666    # 0.45f

    mul-float/2addr p5, v2

    .line 372
    iget-object p6, p0, Laurabuyfix/PrivateRadioCardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 374
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const p6, 0x16ffffff

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3e8f5c29    # 0.28f

    mul-float/2addr p5, v2

    sub-float p6, p2, p5

    sub-float p5, p3, p5

    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v1

    .line 377
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, p5, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 378
    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const p6, -0xd9d9d6    # -2.2085E38f

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3d3851ec    # 0.045f

    mul-float/2addr p4, p5

    .line 379
    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    iget-object p5, p0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawMorphButton(Landroid/graphics/Canvas;FF)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 400
    iget v2, v0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    const/4 v3, 0x0

    cmpg-float v4, v2, v3

    if-gez v4, :cond_c

    move v2, v3

    :cond_c
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v3

    if-lez v4, :cond_13

    move v2, v3

    :cond_13
    mul-float v3, v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v2, v4

    const/high16 v4, 0x40400000    # 3.0f

    sub-float/2addr v4, v2

    mul-float/2addr v3, v4

    .line 406
    iget v2, v0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const v4, 0x3f911111

    mul-float/2addr v2, v4

    const v4, 0x40966666    # 4.7f

    mul-float/2addr v4, v2

    sub-float v4, p2, v4

    const v5, 0x40f9999a    # 7.8f

    mul-float/2addr v5, v2

    add-float v5, p2, v5

    const v6, 0x41066666    # 8.4f

    mul-float/2addr v6, v2

    sub-float v7, p3, v6

    add-float v6, p3, v6

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v8, v2

    sub-float v8, p3, v8

    sub-float v9, v5, v4

    const v10, 0x3ee66666    # 0.45f

    mul-float/2addr v9, v10

    add-float/2addr v9, v4

    sub-float v11, v8, v7

    mul-float/2addr v11, v10

    add-float/2addr v11, v7

    sub-float v12, v8, v6

    mul-float/2addr v12, v10

    add-float/2addr v12, v6

    const v10, 0x40be6666    # 5.95f

    mul-float/2addr v10, v2

    sub-float v13, p2, v10

    const v14, 0x40333333    # 2.8f

    mul-float/2addr v14, v2

    sub-float v14, p2, v14

    const v15, 0x400ccccd    # 2.2f

    mul-float/2addr v2, v15

    add-float v2, p2, v2

    add-float v10, p2, v10

    .line 416
    invoke-static {v4, v13, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v4

    .line 417
    invoke-static {v9, v14, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v13

    invoke-static {v11, v7, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v11

    .line 418
    invoke-static {v12, v6, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v12

    .line 421
    invoke-static {v9, v2, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v2

    .line 422
    invoke-static {v5, v10, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v5

    invoke-static {v8, v7, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v9

    .line 423
    invoke-static {v8, v6, v3}, Laurabuyfix/PrivateRadioCardView;->lerp1(FFF)F

    move-result v3

    .line 426
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 427
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 428
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const v10, -0xeeeeed

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 429
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/16 v10, 0xff

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 430
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->reset()V

    .line 431
    iget-object v8, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v8, v4, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 432
    iget-object v7, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v7, v13, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 433
    iget-object v7, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v7, v13, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 434
    iget-object v7, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v7, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 435
    iget-object v4, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 436
    iget-object v4, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 437
    iget-object v4, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v4, v2, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 438
    iget-object v4, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 439
    iget-object v4, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 440
    iget-object v3, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 441
    iget-object v2, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 442
    iget-object v2, v0, Laurabuyfix/PrivateRadioCardView;->morphP1:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 443
    iget-object v2, v0, Laurabuyfix/PrivateRadioCardView;->morphP2:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static labelShade(I)I
    .registers 4

    const/4 v0, 0x3

    .line 393
    new-array v0, v0, [F

    .line 394
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {v1, v2, p0, v0}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    const/4 p0, 0x2

    .line 395
    aget v1, v0, p0

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v2

    const v2, 0x3e23d70a    # 0.16f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    aput v1, v0, p0

    .line 396
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method

.method private static lerp1(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static loadAssets(Landroid/content/Context;)V
    .registers 2

    .line 152
    :try_start_0
    const-string v0, "radio_glow"

    invoke-static {p0, v0}, Laurabuyfix/PrivateRadioCardView;->loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadioCardView;->sGlow:Landroid/graphics/Bitmap;

    .line 153
    const-string v0, "radio_vinyl"

    invoke-static {p0, v0}, Laurabuyfix/PrivateRadioCardView;->loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadioCardView;->sVinyl:Landroid/graphics/Bitmap;

    .line 154
    const-string v0, "radio_ic"

    invoke-static {p0, v0}, Laurabuyfix/PrivateRadioCardView;->loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadioCardView;->sIc:Landroid/graphics/Bitmap;

    .line 155
    const-string v0, "radio_play"

    invoke-static {p0, v0}, Laurabuyfix/PrivateRadioCardView;->loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadioCardView;->sPlay:Landroid/graphics/Bitmap;

    .line 156
    const-string v0, "radio_pause"

    invoke-static {p0, v0}, Laurabuyfix/PrivateRadioCardView;->loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    sput-object p0, Laurabuyfix/PrivateRadioCardView;->sPause:Landroid/graphics/Bitmap;
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_28

    :catchall_28
    return-void
.end method

.method private static loadBmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 6

    const/4 v0, 0x0

    .line 163
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_12

    return-object v0

    .line 165
    :cond_12
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1b

    return-object p0

    :catchall_1b
    return-object v0
.end method

.method private startSwipeTransition(IFF)V
    .registers 14

    .line 608
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->cancelAnimatorsOnly()V

    .line 609
    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 610
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->curDiscColor()I

    move-result v1

    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscColor:I

    .line 611
    iput p2, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    .line 612
    iput p3, p0, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    const/4 v1, 0x1

    .line 613
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    .line 614
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->curDiscColor()I

    move-result v2

    iput v2, p0, Laurabuyfix/PrivateRadioCardView;->inDiscColor:I

    .line 615
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    const/4 v1, 0x2

    .line 617
    :try_start_28
    new-array v1, v1, [F

    fill-array-data v1, :array_6e

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0x1a4

    .line 618
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 619
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-float v2, p1

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v3

    mul-float v6, v2, v0

    neg-int v2, p1

    int-to-float v2, v2

    mul-float v9, v2, v0

    .line 624
    new-instance v0, Laurabuyfix/PrivateRadioCardView$6;

    move-object v3, v0

    move-object v4, p0

    move v5, p2

    move v7, p3

    move v8, p1

    invoke-direct/range {v3 .. v9}, Laurabuyfix/PrivateRadioCardView$6;-><init>(Laurabuyfix/PrivateRadioCardView;FFFIF)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 641
    iput-object v1, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    .line 642
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_5e
    .catchall {:try_start_28 .. :try_end_5e} :catchall_5f

    goto :goto_6c

    :catchall_5f
    const/4 p1, 0x0

    .line 644
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    const/4 p2, 0x0

    .line 645
    iput p2, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    .line 646
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    .line 647
    iput p2, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 648
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    :goto_6c
    return-void

    nop

    :array_6e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private syncSpin()V
    .registers 5

    .line 465
    :try_start_0
    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_77

    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->playing:Z

    if-eqz v0, :cond_77

    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    if-eqz v0, :cond_77

    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_77

    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_77

    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_77

    invoke-static {p0}, Laurabuyfix/VisibilityGate;->isViewVisible(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 466
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_54

    const/4 v0, 0x2

    .line 467
    new-array v0, v0, [F

    fill-array-data v0, :array_9e

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x36b0

    .line 468
    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 469
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 470
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 471
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    new-instance v2, Laurabuyfix/PrivateRadioCardView$4;

    invoke-direct {v2, p0}, Laurabuyfix/PrivateRadioCardView$4;-><init>(Laurabuyfix/PrivateRadioCardView;)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 481
    :cond_54
    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->spinStarted:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_6d

    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 482
    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    if-eqz v0, :cond_6c

    .line 483
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->resume()V

    .line 484
    iput-boolean v2, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    :cond_6c
    return-void

    .line 488
    :cond_6d
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 489
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->spinStarted:Z

    .line 490
    iput-boolean v2, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    goto :goto_88

    .line 491
    :cond_77
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_88

    iget-boolean v2, p0, Laurabuyfix/PrivateRadioCardView;->spinStarted:Z

    if-eqz v2, :cond_88

    iget-boolean v2, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    if-nez v2, :cond_88

    .line 492
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->pause()V

    .line 493
    iput-boolean v1, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    .line 495
    :cond_88
    :goto_88
    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    if-eqz v0, :cond_9c

    iget-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    if-eqz v0, :cond_9c

    .line 497
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->gatePollRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Laurabuyfix/PrivateRadioCardView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 498
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->gatePollRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Laurabuyfix/PrivateRadioCardView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_9c
    .catchall {:try_start_0 .. :try_end_9c} :catchall_9c

    :catchall_9c
    :cond_9c
    return-void

    nop

    :array_9e
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method private updateDragVisual(F)V
    .registers 5

    .line 565
    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, v1

    .line 567
    iget v1, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseOff:F

    add-float/2addr v1, p1

    cmpl-float v2, v1, v0

    if-lez v2, :cond_1b

    move v1, v0

    :cond_1b
    neg-float v0, v0

    cmpg-float v2, v1, v0

    if-gez v2, :cond_21

    move v1, v0

    .line 570
    :cond_21
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 571
    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseEx:F

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    .line 572
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method

.method private static vinylBodyTint(I)I
    .registers 4

    const/4 v0, 0x3

    .line 384
    new-array v0, v0, [F

    .line 385
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {v1, v2, p0, v0}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    const p0, 0x3e851eb8    # 0.26f

    const/4 v1, 0x1

    .line 386
    aget v2, v0, v1

    invoke-static {p0, v2}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const v2, 0x3f051eb8    # 0.52f

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    aput p0, v0, v1

    const/4 p0, 0x2

    const v1, 0x3f75c28f    # 0.96f

    .line 387
    aput v1, v0, p0

    .line 388
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 506
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 507
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    .line 508
    :try_start_6
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->gateListenerRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Laurabuyfix/VisibilityGate;->addListener(Ljava/lang/Runnable;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_b

    .line 509
    :catchall_b
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->syncSpin()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    const/4 v0, 0x0

    .line 513
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->attached:Z

    .line 514
    :try_start_3
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->gateListenerRunnable:Ljava/lang/Runnable;

    invoke-static {v1}, Laurabuyfix/VisibilityGate;->removeListener(Ljava/lang/Runnable;)V

    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->gatePollRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Laurabuyfix/PrivateRadioCardView;->removeCallbacks(Ljava/lang/Runnable;)Z
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_d

    .line 516
    :catchall_d
    :try_start_d
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->spin:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 517
    :cond_14
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 518
    :cond_1b
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 519
    :cond_22
    iget-object v1, p0, Laurabuyfix/PrivateRadioCardView;->morphAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_29

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_29

    :catchall_29
    :cond_29
    const/4 v1, 0x0

    .line 522
    iput-object v1, p0, Laurabuyfix/PrivateRadioCardView;->swipeAnim:Landroid/animation/ValueAnimator;

    .line 523
    iput-object v1, p0, Laurabuyfix/PrivateRadioCardView;->transAnim:Landroid/animation/ValueAnimator;

    .line 524
    iput-object v1, p0, Laurabuyfix/PrivateRadioCardView;->morphAnim:Landroid/animation/ValueAnimator;

    .line 525
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    const/4 v1, 0x0

    .line 526
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    .line 527
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    .line 528
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    .line 529
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 530
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    .line 531
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->spinStarted:Z

    .line 532
    iput-boolean v0, p0, Laurabuyfix/PrivateRadioCardView;->spinPaused:Z

    .line 533
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 238
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 239
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/PrivateRadioCardView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 240
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/PrivateRadioCardView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_2e5

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1c

    goto/16 :goto_2e5

    .line 243
    :cond_1c
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float v5, v3, v4

    const/high16 v6, 0x40800000    # 4.0f

    mul-float v9, v3, v6

    mul-float/2addr v4, v3

    sub-float/2addr v0, v4

    mul-float/2addr v3, v6

    sub-float/2addr v1, v3

    invoke-virtual {v2, v5, v9, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 244
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v9, 0x41f00000    # 30.0f

    mul-float v10, v0, v9

    .line 245
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v11

    .line 246
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    .line 247
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v12, v1, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x3

    :goto_46
    const/4 v13, 0x1

    const/16 v14, 0xff

    const/4 v15, 0x0

    if-lt v1, v13, :cond_ab

    .line 249
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 250
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 251
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 252
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x6000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, v1

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v2

    .line 255
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget v6, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v6, v3

    sub-float/2addr v5, v6

    iget-object v6, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    const v13, 0x3f19999a    # 0.6f

    mul-float/2addr v13, v2

    iget v14, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v13, v14

    sub-float/2addr v6, v13

    const v13, 0x3f4ccccd    # 0.8f

    mul-float/2addr v13, v2

    mul-float/2addr v13, v14

    add-float/2addr v6, v13

    iget-object v13, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->right:F

    iget v14, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v3, v14

    add-float/2addr v13, v3

    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const v14, 0x3fcccccd    # 1.6f

    mul-float/2addr v14, v2

    iget v15, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v14, v15

    add-float/2addr v3, v14

    invoke-direct {v4, v5, v6, v13, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float v5, v3, v2

    add-float/2addr v5, v10

    mul-float/2addr v2, v3

    add-float/2addr v2, v10

    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v5, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_46

    .line 257
    :cond_ab
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 258
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 259
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 260
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const v2, -0x3d000001    # -127.99999f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 261
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 262
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 263
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->clip:Landroid/graphics/Path;

    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v10, v10, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 264
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 265
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->clip:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 266
    sget-object v1, Laurabuyfix/PrivateRadioCardView;->sGlow:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_116

    const v1, 0x3f866666    # 1.05f

    mul-float/2addr v1, v0

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v11

    add-float/2addr v2, v12

    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr v0, v3

    .line 270
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v0

    const v5, 0x3f51eb85    # 0.82f

    mul-float/2addr v5, v11

    add-float/2addr v5, v2

    iget-object v6, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v0

    add-float/2addr v6, v1

    invoke-direct {v3, v2, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 271
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 272
    sget-object v0, Laurabuyfix/PrivateRadioCardView;->sGlow:Landroid/graphics/Bitmap;

    move-object v1, v15

    check-cast v1, Landroid/graphics/Rect;

    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v15, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_116
    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v11

    add-float v16, v12, v0

    .line 277
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    const v0, 0x3f1eb852    # 0.62f

    mul-float v18, v11, v0

    .line 279
    iget-boolean v0, v7, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    if-eqz v0, :cond_13e

    .line 280
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F

    add-float v2, v16, v0

    iget v5, v7, Laurabuyfix/PrivateRadioCardView;->outDiscColor:I

    iget v6, v7, Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Laurabuyfix/PrivateRadioCardView;->drawDisc(Landroid/graphics/Canvas;FFFIF)V

    .line 282
    :cond_13e
    iget-boolean v0, v7, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    if-eqz v0, :cond_149

    iget-boolean v0, v7, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    if-eqz v0, :cond_149

    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->inDiscColor:I

    goto :goto_14d

    :cond_149
    invoke-direct/range {p0 .. p0}, Laurabuyfix/PrivateRadioCardView;->curDiscColor()I

    move-result v0

    :goto_14d
    move v5, v0

    .line 283
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    add-float v2, v16, v0

    iget v6, v7, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Laurabuyfix/PrivateRadioCardView;->drawDisc(Landroid/graphics/Canvas;FFFIF)V

    .line 285
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    const v1, -0x66000001

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 287
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 290
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v0, v2

    add-float/2addr v0, v12

    .line 291
    iget-object v2, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 292
    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 294
    iget-boolean v3, v7, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    if-eqz v3, :cond_211

    .line 295
    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v3, v9

    .line 296
    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget v6, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v4, v6

    sub-float/2addr v5, v4

    .line 297
    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    const/high16 v9, 0x42940000    # 74.0f

    mul-float/2addr v9, v6

    sub-float v9, v5, v9

    const/high16 v10, 0x40a00000    # 5.0f

    mul-float v16, v6, v10

    sub-float v15, v2, v16

    mul-float/2addr v6, v10

    sub-float v6, v2, v6

    add-float/2addr v6, v3

    invoke-virtual {v4, v9, v15, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 298
    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const v5, -0x17000001

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 299
    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 300
    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 302
    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    iget-object v6, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 303
    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x22000000

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 304
    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    iget-object v6, v7, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 305
    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 306
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->sp:F

    const/high16 v5, 0x41580000    # 13.5f

    mul-float/2addr v3, v5

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 307
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    const v3, -0xc5c5c0

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 308
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    const-string v5, "\u7ed3\u675f\u7535\u53f0"

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    div-float/2addr v3, v4

    sub-float/2addr v1, v3

    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v4, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const v6, 0x40966666    # 4.7f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    iget-object v4, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v8, v5, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_216

    .line 310
    :cond_211
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 314
    :goto_216
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 315
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v13}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 316
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->sp:F

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 317
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    iget v3, v7, Laurabuyfix/PrivateRadioCardView;->titleColor:I

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 318
    iget v1, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v3, 0x42240000    # 41.0f

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    iget-object v3, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    const-string v4, "\u79c1\u4eba\u7535\u53f0"

    invoke-virtual {v8, v4, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 319
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->textPaint:Landroid/text/TextPaint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr v11, v0

    add-float/2addr v12, v11

    .line 322
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v1, 0x42c20000    # 97.0f

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    .line 323
    iget-object v1, v7, Laurabuyfix/PrivateRadioCardView;->rPlay:Landroid/graphics/RectF;

    const/high16 v3, 0x41880000    # 17.0f

    mul-float v4, v0, v3

    sub-float v4, v12, v4

    mul-float v5, v0, v3

    sub-float v5, v2, v5

    mul-float v6, v0, v3

    add-float/2addr v6, v12

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    invoke-virtual {v1, v4, v5, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 324
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 325
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 326
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 327
    iget-boolean v0, v7, Laurabuyfix/PrivateRadioCardView;->busy:Z

    if-eqz v0, :cond_2e2

    iget-boolean v0, v7, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    if-nez v0, :cond_2e2

    .line 328
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 329
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    iget v1, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const v3, 0x402ccccd    # 2.7f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 330
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 331
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const v1, -0xeeeeed

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v3, 0x384

    rem-long/2addr v0, v3

    long-to-double v0, v0

    const-wide v3, 0x4076800000000000L    # 360.0

    mul-double/2addr v0, v3

    const-wide v3, 0x408c200000000000L    # 900.0

    div-double/2addr v0, v3

    double-to-float v3, v0

    .line 333
    iget v0, v7, Laurabuyfix/PrivateRadioCardView;->dp:F

    const v1, 0x41233333    # 10.2f

    mul-float/2addr v0, v1

    .line 334
    new-instance v1, Landroid/graphics/RectF;

    sub-float v4, v12, v0

    sub-float v5, v2, v0

    add-float/2addr v12, v0

    add-float/2addr v2, v0

    invoke-direct {v1, v4, v5, v12, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    iget-object v5, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    move-object/from16 v0, p1

    move v2, v3

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 335
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 336
    iget-object v0, v7, Laurabuyfix/PrivateRadioCardView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 337
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/PrivateRadioCardView;->postInvalidateOnAnimation()V

    goto :goto_2e5

    .line 339
    :cond_2e2
    invoke-direct {v7, v8, v12, v2}, Laurabuyfix/PrivateRadioCardView;->drawMorphButton(Landroid/graphics/Canvas;FF)V

    :cond_2e5
    :goto_2e5
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 231
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_10

    .line 232
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 233
    :cond_10
    iget p2, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v0, 0x43280000    # 168.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/PrivateRadioCardView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 15

    .line 669
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 670
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 671
    iget-object v2, p0, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float v2, v0, v2

    .line 672
    iget-object v3, p0, Laurabuyfix/PrivateRadioCardView;->rCard:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 673
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v4, :cond_70

    .line 676
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->cancelAnimatorsOnly()V

    .line 677
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    .line 678
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    .line 679
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseOff:F

    .line 680
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    iput p1, p0, Laurabuyfix/PrivateRadioCardView;->dragBaseEx:F

    .line 681
    iput v0, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    .line 682
    iput v1, p0, Laurabuyfix/PrivateRadioCardView;->downY:F

    .line 683
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iput-wide v9, p0, Laurabuyfix/PrivateRadioCardView;->downAt:J

    .line 684
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    .line 685
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->pendingDir:I

    .line 686
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 687
    iget-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    if-eqz p1, :cond_52

    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 688
    iput v5, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    return v7

    .line 690
    :cond_52
    iget-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    if-eqz p1, :cond_64

    const p1, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, p1

    cmpl-float p1, v2, v3

    if-ltz p1, :cond_61

    .line 692
    iput v6, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    return v7

    .line 695
    :cond_61
    iput v7, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    return v7

    :cond_64
    const p1, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p1

    cmpg-float p1, v2, v3

    if-gez p1, :cond_6f

    .line 698
    iput v7, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    return v7

    :cond_6f
    return v8

    :cond_70
    const/4 v2, -0x1

    const/high16 v3, 0x40c00000    # 6.0f

    if-ne v4, v5, :cond_127

    .line 704
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    sub-float/2addr v0, p1

    .line 705
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downY:F

    sub-float/2addr v1, p1

    .line 706
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 707
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 708
    iget v9, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    const/4 v10, 0x0

    const/high16 v11, 0x41c00000    # 24.0f

    if-ne v9, v6, :cond_d6

    .line 709
    iget v1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v1

    cmpg-float v5, p1, v5

    if-gez v5, :cond_b1

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v1

    cmpl-float v5, v4, v5

    if-lez v5, :cond_b1

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, p1

    cmpl-float v4, v4, v5

    if-lez v4, :cond_b1

    .line 710
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 711
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    .line 712
    invoke-direct {p0, v8}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 713
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    invoke-direct {p0, v8, v8, p1, v0}, Laurabuyfix/PrivateRadioCardView;->animateSwipeRelease(ZIFF)V

    return v8

    :cond_b1
    mul-float/2addr v1, v3

    cmpl-float v1, p1, v1

    if-lez v1, :cond_b9

    .line 716
    invoke-direct {p0, v7}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 717
    :cond_b9
    invoke-direct {p0, v0}, Laurabuyfix/PrivateRadioCardView;->updateDragVisual(F)V

    .line 718
    iget v1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v11, v1

    cmpl-float v3, p1, v11

    if-lez v3, :cond_c4

    move v8, v7

    :cond_c4
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v1, v3

    cmpl-float p1, p1, v1

    if-lez p1, :cond_d5

    cmpg-float p1, v0, v10

    if-gez p1, :cond_d2

    goto :goto_d3

    :cond_d2
    move v2, v7

    .line 719
    :goto_d3
    iput v2, p0, Laurabuyfix/PrivateRadioCardView;->pendingDir:I

    :cond_d5
    return v7

    :cond_d6
    if-ne v9, v7, :cond_122

    .line 723
    iget-boolean v5, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    if-eqz v5, :cond_108

    iget v5, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v9, 0x41200000    # 10.0f

    mul-float/2addr v5, v9

    cmpl-float v5, p1, v5

    if-lez v5, :cond_108

    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v4, v5

    cmpl-float v4, p1, v4

    if-lez v4, :cond_108

    .line 724
    iput v6, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 725
    invoke-direct {p0, v7}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 726
    invoke-direct {p0, v0}, Laurabuyfix/PrivateRadioCardView;->updateDragVisual(F)V

    .line 727
    iget v1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr v1, v11

    cmpl-float p1, p1, v1

    if-lez p1, :cond_fd

    move v8, v7

    :cond_fd
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    cmpg-float p1, v0, v10

    if-gez p1, :cond_104

    goto :goto_105

    :cond_104
    move v2, v7

    .line 728
    :goto_105
    iput v2, p0, Laurabuyfix/PrivateRadioCardView;->pendingDir:I

    return v7

    :cond_108
    float-to-double v4, v0

    float-to-double v0, v1

    .line 731
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr p1, v3

    float-to-double v2, p1

    cmpl-double p1, v0, v2

    if-lez p1, :cond_11b

    .line 732
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 733
    invoke-direct {p0, v8}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 735
    :cond_11b
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    if-eqz p1, :cond_120

    goto :goto_121

    :cond_120
    move v7, v8

    :goto_121
    return v7

    :cond_122
    if-ne v9, v5, :cond_125

    goto :goto_126

    :cond_125
    move v7, v8

    :goto_126
    return v7

    :cond_127
    if-ne v4, v7, :cond_1d0

    .line 739
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 740
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 741
    invoke-direct {p0, v8}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 742
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iget-wide v11, p0, Laurabuyfix/PrivateRadioCardView;->downAt:J

    sub-long/2addr v9, v11

    const-wide/16 v11, 0x4b0

    cmp-long v4, v9, v11

    if-lez v4, :cond_13f

    move v4, v7

    goto :goto_140

    :cond_13f
    move v4, v8

    :goto_140
    if-ne p1, v5, :cond_157

    .line 744
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->rEnd:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_156

    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    if-eqz p1, :cond_156

    .line 745
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->performClick()Z

    .line 746
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    invoke-interface {p1}, Laurabuyfix/PrivateRadioCardView$Listener;->onEndRadio()V

    :cond_156
    return v7

    :cond_157
    if-ne p1, v7, :cond_17c

    .line 750
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    sub-float/2addr v0, p1

    float-to-double v5, v0

    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->downY:F

    sub-float/2addr v1, p1

    float-to-double v0, v1

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    mul-float/2addr p1, v3

    float-to-double v2, p1

    cmpg-double p1, v0, v2

    if-gez p1, :cond_17b

    if-nez v4, :cond_17b

    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    if-eqz p1, :cond_17b

    .line 751
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->performClick()Z

    .line 752
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    invoke-interface {p1}, Laurabuyfix/PrivateRadioCardView$Listener;->onStartOrToggle()V

    :cond_17b
    return v7

    :cond_17c
    if-ne p1, v6, :cond_1cf

    .line 756
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    .line 757
    iget v3, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    .line 758
    iget v4, p0, Laurabuyfix/PrivateRadioCardView;->pendingDir:I

    if-eqz v4, :cond_188

    move v2, v4

    goto :goto_190

    :cond_188
    iget v4, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    cmpg-float v4, v0, v4

    if-gez v4, :cond_18f

    goto :goto_190

    :cond_18f
    move v2, v7

    .line 759
    :goto_190
    iget-boolean v4, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    if-eqz v4, :cond_1ba

    iget v4, p0, Laurabuyfix/PrivateRadioCardView;->downX:F

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v4, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v4, v5

    cmpl-float v0, v0, v4

    if-lez v0, :cond_1ba

    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->downY:F

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Laurabuyfix/PrivateRadioCardView;->dp:F

    const/high16 v4, 0x42700000    # 60.0f

    mul-float/2addr v1, v4

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1ba

    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    if-eqz v0, :cond_1ba

    move v0, v7

    goto :goto_1bb

    :cond_1ba
    move v0, v8

    .line 760
    :goto_1bb
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    if-eqz v0, :cond_1cb

    .line 762
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->performClick()Z

    .line 763
    invoke-direct {p0, v7, v2, p1, v3}, Laurabuyfix/PrivateRadioCardView;->animateSwipeRelease(ZIFF)V

    .line 764
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    invoke-interface {p1, v2}, Laurabuyfix/PrivateRadioCardView$Listener;->onSwipeTrack(I)V

    goto :goto_1ce

    .line 766
    :cond_1cb
    invoke-direct {p0, v8, v8, p1, v3}, Laurabuyfix/PrivateRadioCardView;->animateSwipeRelease(ZIFF)V

    :goto_1ce
    return v7

    :cond_1cf
    return v8

    :cond_1d0
    if-ne v4, v6, :cond_1e1

    .line 773
    iput v8, p0, Laurabuyfix/PrivateRadioCardView;->downMode:I

    .line 774
    iput-boolean v8, p0, Laurabuyfix/PrivateRadioCardView;->swipeReady:Z

    .line 775
    invoke-direct {p0, v8}, Laurabuyfix/PrivateRadioCardView;->disallowParentIntercept(Z)V

    .line 776
    iget p1, p0, Laurabuyfix/PrivateRadioCardView;->discOffsetX:F

    iget v0, p0, Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F

    invoke-direct {p0, v8, v8, p1, v0}, Laurabuyfix/PrivateRadioCardView;->animateSwipeRelease(ZIFF)V

    return v8

    .line 779
    :cond_1e1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    .line 542
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 543
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->syncSpin()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 537
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 538
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->syncSpin()V

    return-void
.end method

.method public performClick()Z
    .registers 2

    .line 653
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setListener(Laurabuyfix/PrivateRadioCardView$Listener;)V
    .registers 2

    .line 172
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView;->listener:Laurabuyfix/PrivateRadioCardView$Listener;

    return-void
.end method

.method public setState(ZZZLjava/lang/String;Ljava/lang/Integer;)V
    .registers 6

    .line 180
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->radioActive:Z

    .line 181
    iput-boolean p2, p0, Laurabuyfix/PrivateRadioCardView;->playing:Z

    .line 182
    iput-boolean p3, p0, Laurabuyfix/PrivateRadioCardView;->busy:Z

    if-eqz p4, :cond_a

    .line 183
    iput-object p4, p0, Laurabuyfix/PrivateRadioCardView;->seedLine:Ljava/lang/String;

    :cond_a
    const/4 p3, 0x1

    if-eqz p5, :cond_25

    .line 185
    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p4

    .line 186
    iget p5, p0, Laurabuyfix/PrivateRadioCardView;->seedColor:I

    if-ne p4, p5, :cond_19

    iget-boolean p5, p0, Laurabuyfix/PrivateRadioCardView;->hasCustomColor:Z

    if-nez p5, :cond_25

    .line 187
    :cond_19
    iget-boolean p5, p0, Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z

    if-eqz p5, :cond_21

    .line 188
    iput p4, p0, Laurabuyfix/PrivateRadioCardView;->inDiscColor:I

    .line 189
    iput-boolean p3, p0, Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z

    .line 191
    :cond_21
    iput p4, p0, Laurabuyfix/PrivateRadioCardView;->seedColor:I

    .line 192
    iput-boolean p3, p0, Laurabuyfix/PrivateRadioCardView;->hasCustomColor:Z

    :cond_25
    if-eqz p1, :cond_2b

    if-eqz p2, :cond_2b

    move p1, p3

    goto :goto_2c

    :cond_2b
    const/4 p1, 0x0

    .line 196
    :goto_2c
    iget-boolean p2, p0, Laurabuyfix/PrivateRadioCardView;->stateInited:Z

    const/high16 p4, 0x3f800000    # 1.0f

    const/4 p5, 0x0

    if-nez p2, :cond_3e

    .line 197
    iput-boolean p3, p0, Laurabuyfix/PrivateRadioCardView;->stateInited:Z

    if-eqz p1, :cond_38

    goto :goto_39

    :cond_38
    move p4, p5

    .line 198
    :goto_39
    iput p4, p0, Laurabuyfix/PrivateRadioCardView;->morphT:F

    .line 199
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->lastPlayTarget:Z

    goto :goto_4b

    .line 200
    :cond_3e
    iget-boolean p2, p0, Laurabuyfix/PrivateRadioCardView;->lastPlayTarget:Z

    if-eq p1, p2, :cond_4b

    .line 201
    iput-boolean p1, p0, Laurabuyfix/PrivateRadioCardView;->lastPlayTarget:Z

    if-eqz p1, :cond_47

    goto :goto_48

    :cond_47
    move p4, p5

    .line 202
    :goto_48
    invoke-direct {p0, p4}, Laurabuyfix/PrivateRadioCardView;->animatePlayMorph(F)V

    .line 204
    :cond_4b
    :goto_4b
    invoke-direct {p0}, Laurabuyfix/PrivateRadioCardView;->syncSpin()V

    .line 205
    invoke-virtual {p0}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method
