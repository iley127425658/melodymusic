.class public Laurabuyfix/NativeGlassView;
.super Landroid/view/View;
.source "NativeGlassView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/NativeGlassView$SwStrip;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraGlass"

.field private static sBnCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sBnInst:Ljava/lang/Object;

.field private static sBnMethod:Ljava/lang/reflect/Method;

.field private static sBnTried:Z

.field private static sLensAgls:Ljava/lang/String;

.field private static sLensTried:Z

.field private static final sStripLock:Ljava/lang/Object;

.field private static final sStrips:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Laurabuyfix/NativeGlassView$SwStrip;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSwBgDrawing:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private backdropSource:Landroid/view/View;

.field private bgCheckMs:J

.field private bgHasSurface:Z

.field private blurDp:F

.field private final clipPath:Landroid/graphics/Path;

.field private cornerRadius:F

.field private dark:Z

.field private final density:F

.field private downX:F

.field private downY:F

.field private drawRim:Z

.field private final fillPaint:Landroid/graphics/Paint;

.field private iconAngle:F

.field private final iconArcRect:Landroid/graphics/RectF;

.field private iconColor:I

.field private iconMode:I

.field private final iconPaint:Landroid/graphics/Paint;

.field private final iconPath:Landroid/graphics/Path;

.field private lastSrcScrollY:F

.field private lastSwCapMs:J

.field private lensShader:Landroid/graphics/RuntimeShader;

.field private liveBackdrop:Z

.field private movedOut:Z

.field private node:Landroid/graphics/RenderNode;

.field private nodeH:I

.field private nodeW:I

.field private preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private pressAnim:Landroid/animation/ValueAnimator;

.field private pressScaleEnabled:Z

.field private pressT:F

.field private final rect:Landroid/graphics/RectF;

.field private refAmountDp:F

.field private refHeightDp:F

.field private final srcCropRect:Landroid/graphics/Rect;

.field private final strokePaint:Landroid/graphics/Paint;

.field private swBmp:Landroid/graphics/Bitmap;

.field private swBmpH:I

.field private swBmpPaint:Landroid/graphics/Paint;

.field private swBmpW:I

.field private swCanvas:Landroid/graphics/Canvas;

.field private final swScale:F

.field private tintColor:I

.field private final tmpRect:Landroid/graphics/RectF;

.field private final touchSlop:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 191
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Laurabuyfix/NativeGlassView;->sSwBgDrawing:Ljava/lang/ThreadLocal;

    .line 230
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/NativeGlassView;->sStripLock:Ljava/lang/Object;

    .line 231
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/NativeGlassView;->sStrips:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 8

    .line 79
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    .line 44
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    .line 45
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    .line 46
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, p0, Laurabuyfix/NativeGlassView;->clipPath:Landroid/graphics/Path;

    .line 47
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    .line 48
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    .line 49
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Laurabuyfix/NativeGlassView;->iconArcRect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    .line 51
    iput-object v4, p0, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    .line 52
    iput-object v4, p0, Laurabuyfix/NativeGlassView;->lensShader:Landroid/graphics/RuntimeShader;

    const/4 v5, -0x1

    .line 53
    iput v5, p0, Laurabuyfix/NativeGlassView;->nodeW:I

    iput v5, p0, Laurabuyfix/NativeGlassView;->nodeH:I

    .line 55
    iput-object v4, p0, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    const/high16 v5, -0x40800000    # -1.0f

    .line 57
    iput v5, p0, Laurabuyfix/NativeGlassView;->cornerRadius:F

    .line 58
    iput-boolean v1, p0, Laurabuyfix/NativeGlassView;->drawRim:Z

    const/4 v5, 0x0

    .line 59
    iput v5, p0, Laurabuyfix/NativeGlassView;->tintColor:I

    const/4 v6, 0x0

    .line 60
    iput v6, p0, Laurabuyfix/NativeGlassView;->blurDp:F

    const/high16 v7, 0x41200000    # 10.0f

    .line 61
    iput v7, p0, Laurabuyfix/NativeGlassView;->refHeightDp:F

    const/high16 v7, 0x41400000    # 12.0f

    .line 62
    iput v7, p0, Laurabuyfix/NativeGlassView;->refAmountDp:F

    .line 63
    iput-boolean v1, p0, Laurabuyfix/NativeGlassView;->pressScaleEnabled:Z

    .line 64
    iput-boolean v5, p0, Laurabuyfix/NativeGlassView;->liveBackdrop:Z

    .line 66
    iput v5, p0, Laurabuyfix/NativeGlassView;->iconMode:I

    .line 67
    iput v5, p0, Laurabuyfix/NativeGlassView;->iconColor:I

    .line 68
    iput v6, p0, Laurabuyfix/NativeGlassView;->iconAngle:F

    .line 70
    iput v6, p0, Laurabuyfix/NativeGlassView;->pressT:F

    .line 71
    iput-object v4, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    .line 74
    iput-boolean v5, p0, Laurabuyfix/NativeGlassView;->movedOut:Z

    const v1, -0x368bdc10    # -999999.0f

    .line 75
    iput v1, p0, Laurabuyfix/NativeGlassView;->lastSrcScrollY:F

    const/high16 v1, 0x3f000000    # 0.5f

    .line 199
    iput v1, p0, Laurabuyfix/NativeGlassView;->swScale:F

    .line 238
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Laurabuyfix/NativeGlassView;->srcCropRect:Landroid/graphics/Rect;

    .line 421
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Laurabuyfix/NativeGlassView;->tmpRect:Landroid/graphics/RectF;

    .line 80
    iput-boolean p2, p0, Laurabuyfix/NativeGlassView;->dark:Z

    .line 81
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Laurabuyfix/NativeGlassView;->density:F

    .line 82
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Laurabuyfix/NativeGlassView;->touchSlop:I

    .line 83
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 84
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p1, 0x3f4ccccd    # 0.8f

    .line 85
    invoke-direct {p0, p1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 86
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 87
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 88
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const p1, 0x4019999a    # 2.4f

    .line 89
    invoke-direct {p0, p1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 90
    invoke-virtual {p0, v5}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    .line 91
    invoke-virtual {p0, v5}, Laurabuyfix/NativeGlassView;->setFocusable(Z)V

    .line 92
    invoke-virtual {p0, v5, v4}, Laurabuyfix/NativeGlassView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 93
    invoke-direct {p0}, Laurabuyfix/NativeGlassView;->initPreDrawTracking()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/NativeGlassView;)Landroid/view/View;
    .locals 0

    .line 32
    iget-object p0, p0, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Laurabuyfix/NativeGlassView;)F
    .locals 0

    .line 32
    iget p0, p0, Laurabuyfix/NativeGlassView;->lastSrcScrollY:F

    return p0
.end method

.method static synthetic access$102(Laurabuyfix/NativeGlassView;F)F
    .locals 0

    .line 32
    iput p1, p0, Laurabuyfix/NativeGlassView;->lastSrcScrollY:F

    return p1
.end method

.method static synthetic access$300(Laurabuyfix/NativeGlassView;)F
    .locals 0

    .line 32
    iget p0, p0, Laurabuyfix/NativeGlassView;->pressT:F

    return p0
.end method

.method static synthetic access$302(Laurabuyfix/NativeGlassView;F)F
    .locals 0

    .line 32
    iput p1, p0, Laurabuyfix/NativeGlassView;->pressT:F

    return p1
.end method

.method static synthetic access$400(Laurabuyfix/NativeGlassView;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Laurabuyfix/NativeGlassView;->pressScaleEnabled:Z

    return p0
.end method

.method private animatePressOrig(Z)V
    .locals 4

    .line 509
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 510
    :cond_0
    iget v0, p0, Laurabuyfix/NativeGlassView;->pressT:F

    if-eqz p1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    sub-float v2, v0, v1

    .line 512
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    return-void

    :cond_2
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    .line 513
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3

    const-wide/16 v1, 0xc8

    goto :goto_1

    :cond_3
    const-wide/16 v1, 0x17c

    .line 514
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 515
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_4

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    goto :goto_2

    :cond_4
    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3faccccd    # 1.35f

    invoke-direct {p1, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    :goto_2
    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 516
    iget-object p1, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Laurabuyfix/NativeGlassView$2;

    invoke-direct {v0, p0}, Laurabuyfix/NativeGlassView$2;-><init>(Laurabuyfix/NativeGlassView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 525
    iget-object p0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private containsSurfaceOrWebView(Landroid/view/View;I)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const/16 v1, 0xe

    if-le p2, v1, :cond_0

    goto :goto_2

    .line 203
    :cond_0
    instance-of v1, p1, Landroid/webkit/WebView;

    const/4 v2, 0x1

    if-nez v1, :cond_5

    instance-of v1, p1, Landroid/view/SurfaceView;

    if-eqz v1, :cond_1

    goto :goto_1

    .line 204
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "WebView"

    .line 205
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_5

    const-string v3, "SurfaceView"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2

    goto :goto_1

    .line 206
    :cond_2
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    .line 207
    check-cast p1, Landroid/view/ViewGroup;

    move v1, v0

    .line 208
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 209
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    add-int/lit8 v4, p2, 0x1

    .line 210
    invoke-direct {p0, v3, v4}, Laurabuyfix/NativeGlassView;->containsSurfaceOrWebView(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return v0

    :cond_5
    :goto_1
    return v2

    :cond_6
    :goto_2
    return v0
.end method

.method private dp(F)F
    .locals 0

    .line 96
    iget p0, p0, Laurabuyfix/NativeGlassView;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private drawIcon(Landroid/graphics/Canvas;II)V
    .locals 10

    .line 424
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    iget v1, p0, Laurabuyfix/NativeGlassView;->iconColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 425
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 427
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 428
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40100000    # 2.25f

    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 429
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    iget v1, p0, Laurabuyfix/NativeGlassView;->iconColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 430
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    int-to-float p3, p3

    div-float/2addr p3, v0

    .line 432
    iget v1, p0, Laurabuyfix/NativeGlassView;->iconAngle:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v1, p2, p3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 433
    :cond_0
    iget v1, p0, Laurabuyfix/NativeGlassView;->iconMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const v0, 0x40cccccd    # 6.4f

    .line 434
    invoke-direct {p0, v0}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v0

    .line 435
    iget-object v1, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 436
    iget-object v1, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v0

    add-float/2addr v2, p2

    sub-float v3, p3, v0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 437
    iget-object v1, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v0

    sub-float/2addr p2, v3

    invoke-virtual {v1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 438
    iget-object p2, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    add-float/2addr p3, v0

    invoke-virtual {p2, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 439
    iget-object p2, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    iget-object p0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 442
    iget-object v1, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x41ac0000    # 21.5f

    .line 443
    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float v2, v1, v2

    .line 445
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    div-float/2addr v1, v0

    sub-float/2addr p2, v1

    sub-float/2addr p3, v1

    .line 446
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 447
    invoke-virtual {p1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 448
    iget-object p2, p0, Laurabuyfix/NativeGlassView;->iconPath:Landroid/graphics/Path;

    .line 449
    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    const p3, 0x40cb3333    # 6.35f

    const v0, 0x418d3333    # 17.65f

    .line 450
    invoke-virtual {p2, v0, p3}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x4181999a    # 16.2f

    const v5, 0x409ccccd    # 4.9f

    const v6, 0x41635c29    # 14.21f

    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x40800000    # 4.0f

    move-object v3, p2

    .line 451
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v4, 0x40f28f5c    # 7.58f

    const/high16 v5, 0x40800000    # 4.0f

    const v6, 0x408051ec    # 4.01f

    const v7, 0x40f28f5c    # 7.58f

    const v8, 0x408051ec    # 4.01f

    const/high16 v9, 0x41400000    # 12.0f

    .line 452
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v4, 0x408051ec    # 4.01f

    const v5, 0x41835c29    # 16.42f

    const v6, 0x40f28f5c    # 7.58f

    const/high16 v7, 0x41a00000    # 20.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x41a00000    # 20.0f

    .line 453
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v4, 0x417bae14    # 15.73f

    const/high16 v5, 0x41a00000    # 20.0f

    const v6, 0x4196b852    # 18.84f

    const v7, 0x418b999a    # 17.45f

    const v8, 0x419dd70a    # 19.73f

    const/high16 v9, 0x41600000    # 14.0f

    .line 454
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 p3, 0x41600000    # 14.0f

    .line 455
    invoke-virtual {p2, v0, p3}, Landroid/graphics/Path;->lineTo(FF)V

    const v4, 0x4186a3d7    # 16.83f

    const v5, 0x4182a3d7    # 16.33f

    const v6, 0x4169c28f    # 14.61f

    const/high16 v7, 0x41900000    # 18.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x41900000    # 18.0f

    .line 456
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v4, 0x410b0a3d    # 8.69f

    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v6, 0x40c00000    # 6.0f

    const v7, 0x4174f5c3    # 15.31f

    const/high16 v8, 0x40c00000    # 6.0f

    const/high16 v9, 0x41400000    # 12.0f

    .line 457
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v4, 0x40c00000    # 6.0f

    const v5, 0x410b0a3d    # 8.69f

    const v6, 0x410b0a3d    # 8.69f

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x40c00000    # 6.0f

    .line 458
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v4, 0x415a8f5c    # 13.66f

    const/high16 v5, 0x40c00000    # 6.0f

    const v6, 0x41723d71    # 15.14f

    const v7, 0x40d6147b    # 6.69f

    const v8, 0x4181c28f    # 16.22f

    const v9, 0x40f8f5c3    # 7.78f

    .line 459
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 p3, 0x41500000    # 13.0f

    const/high16 v0, 0x41300000    # 11.0f

    .line 460
    invoke-virtual {p2, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 p3, 0x41a00000    # 20.0f

    .line 461
    invoke-virtual {p2, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 462
    invoke-virtual {p2, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 463
    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 464
    iget-object p3, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 465
    iget-object p0, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 466
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne v1, v0, :cond_3

    const v0, 0x40eccccd    # 7.4f

    .line 468
    invoke-direct {p0, v0}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    .line 469
    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v7

    const v1, 0x412ccccd    # 10.8f

    .line 470
    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v8

    .line 471
    iget-object v1, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v3, p3, v7

    sub-float v5, p3, v8

    .line 472
    iget-object v6, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v4, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, p3, v7

    add-float v5, p3, v8

    .line 473
    iget-object v6, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, p2, v7

    sub-float v4, p2, v8

    .line 474
    iget-object v6, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    move v3, p3

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, p2, v7

    add-float v4, p2, v8

    .line 475
    iget-object v6, p0, Laurabuyfix/NativeGlassView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x40166666    # 2.35f

    .line 476
    invoke-direct {p0, v0}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v0

    iget-object p0, p0, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 478
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawSoftwareBgInto(Landroid/graphics/RecordingCanvas;II[I[I)V
    .locals 18

    move-object/from16 v0, p0

    .line 241
    iget-object v1, v0, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    .line 242
    iget-object v2, v0, Laurabuyfix/NativeGlassView;->swBmpPaint:Landroid/graphics/Paint;

    if-nez v2, :cond_0

    .line 243
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Laurabuyfix/NativeGlassView;->swBmpPaint:Landroid/graphics/Paint;

    .line 245
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v2, :cond_b

    if-gtz v3, :cond_1

    goto/16 :goto_7

    .line 247
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/high16 v6, 0x43390000    # 185.0f

    .line 248
    iget v7, v0, Laurabuyfix/NativeGlassView;->density:F

    mul-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/16 v7, 0x258

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v6, 0x0

    .line 249
    aget v7, p4, v6

    aget v8, p5, v6

    sub-int/2addr v7, v8

    const/4 v8, 0x1

    aget v9, p4, v8

    aget v10, p5, v8

    sub-int/2addr v9, v10

    if-ltz v9, :cond_b

    if-ltz v7, :cond_b

    add-int v10, v7, p2

    if-gt v10, v2, :cond_b

    add-int v11, v9, p3

    if-le v11, v3, :cond_2

    goto/16 :goto_7

    .line 253
    :cond_2
    sget-object v12, Laurabuyfix/NativeGlassView;->sStripLock:Ljava/lang/Object;

    monitor-enter v12

    .line 254
    :try_start_0
    sget-object v13, Laurabuyfix/NativeGlassView;->sStrips:Ljava/util/WeakHashMap;

    invoke-virtual {v13, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Laurabuyfix/NativeGlassView$SwStrip;

    if-nez v14, :cond_3

    .line 255
    new-instance v14, Laurabuyfix/NativeGlassView$SwStrip;

    const/4 v15, 0x0

    invoke-direct {v14, v15}, Laurabuyfix/NativeGlassView$SwStrip;-><init>(Laurabuyfix/NativeGlassView$1;)V

    invoke-virtual {v13, v1, v14}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    :cond_3
    iget-object v13, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    if-eqz v13, :cond_5

    iget-object v13, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v13

    if-nez v13, :cond_5

    iget v13, v14, Laurabuyfix/NativeGlassView$SwStrip;->srcW:I

    if-ne v13, v2, :cond_5

    iget v13, v14, Laurabuyfix/NativeGlassView$SwStrip;->srcH:I

    if-eq v13, v3, :cond_4

    goto :goto_0

    :cond_4
    move/from16 p2, v10

    move/from16 p3, v11

    goto :goto_1

    :cond_5
    :goto_0
    int-to-float v13, v2

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v13, v15

    .line 257
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/16 v8, 0x10

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v6, v3

    mul-float/2addr v6, v15

    .line 258
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 259
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v6, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    .line 260
    new-instance v6, Landroid/graphics/Canvas;

    iget-object v8, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    invoke-direct {v6, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v6, v14, Laurabuyfix/NativeGlassView$SwStrip;->canvas:Landroid/graphics/Canvas;

    .line 261
    iput v2, v14, Laurabuyfix/NativeGlassView$SwStrip;->srcW:I

    iput v3, v14, Laurabuyfix/NativeGlassView$SwStrip;->srcH:I

    move/from16 p2, v10

    move/from16 p3, v11

    const-wide/16 v10, 0x0

    .line 262
    iput-wide v10, v14, Laurabuyfix/NativeGlassView$SwStrip;->lastMs:J

    const/4 v6, 0x1

    .line 265
    :goto_1
    monitor-exit v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 267
    monitor-enter v12

    if-nez v6, :cond_7

    .line 268
    :try_start_1
    iget-wide v10, v14, Laurabuyfix/NativeGlassView$SwStrip;->lastMs:J

    sub-long v10, v4, v10

    const-wide/16 v16, 0x28

    cmp-long v6, v10, v16

    if-ltz v6, :cond_6

    goto :goto_2

    :cond_6
    const/4 v8, 0x0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    :cond_7
    :goto_2
    const/4 v8, 0x1

    :goto_3
    if-eqz v8, :cond_8

    .line 270
    iput-wide v4, v14, Laurabuyfix/NativeGlassView$SwStrip;->lastMs:J

    .line 271
    iget-object v4, v14, Laurabuyfix/NativeGlassView$SwStrip;->canvas:Landroid/graphics/Canvas;

    .line 272
    sget-object v5, Laurabuyfix/NativeGlassView;->sSwBgDrawing:Ljava/lang/ThreadLocal;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v6}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    :try_start_2
    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    .line 275
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v8, 0x0

    invoke-virtual {v4, v8, v6}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 276
    iget-object v6, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    int-to-float v8, v2

    div-float/2addr v6, v8

    iget-object v8, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    int-to-float v10, v3

    div-float/2addr v8, v10

    invoke-virtual {v4, v6, v8}, Landroid/graphics/Canvas;->scale(FF)V

    .line 277
    invoke-virtual {v1, v4}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 278
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 282
    :try_start_3
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v5, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    .line 280
    :catchall_1
    :try_start_4
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 282
    :catchall_2
    :try_start_5
    sget-object v1, Laurabuyfix/NativeGlassView;->sSwBgDrawing:Ljava/lang/ThreadLocal;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 285
    :cond_8
    :goto_4
    monitor-exit v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 286
    iget-object v1, v14, Laurabuyfix/NativeGlassView$SwStrip;->bmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_a

    .line 287
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_5

    .line 288
    :cond_9
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    int-to-float v2, v2

    div-float/2addr v4, v2

    .line 289
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 290
    iget-object v3, v0, Laurabuyfix/NativeGlassView;->srcCropRect:Landroid/graphics/Rect;

    int-to-float v5, v7

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-float v6, v9

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    move/from16 v7, p2

    int-to-float v7, v7

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v9, p3

    int-to-float v7, v9

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v3, v5, v6, v4, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 291
    iget-object v2, v0, Laurabuyfix/NativeGlassView;->srcCropRect:Landroid/graphics/Rect;

    iget-object v3, v0, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Laurabuyfix/NativeGlassView;->swBmpPaint:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual {v4, v1, v2, v3, v0}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_a
    :goto_5
    return-void

    .line 285
    :goto_6
    :try_start_6
    monitor-exit v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0

    :catchall_3
    move-exception v0

    .line 265
    :try_start_7
    monitor-exit v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0

    :cond_b
    :goto_7
    return-void
.end method

.method private effectiveTint()I
    .locals 1

    .line 302
    iget v0, p0, Laurabuyfix/NativeGlassView;->tintColor:I

    if-eqz v0, :cond_0

    return v0

    .line 303
    :cond_0
    iget-boolean p0, p0, Laurabuyfix/NativeGlassView;->dark:Z

    if-eqz p0, :cond_1

    const p0, 0x33ffffff

    goto :goto_0

    :cond_1
    const p0, 0x26ffffff

    :goto_0
    return p0
.end method

.method private ensureShader()Landroid/graphics/RuntimeShader;
    .locals 2

    .line 185
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->lensShader:Landroid/graphics/RuntimeShader;

    if-nez v0, :cond_0

    .line 186
    new-instance v0, Landroid/graphics/RuntimeShader;

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/NativeGlassView;->loadLensAgls(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->lensShader:Landroid/graphics/RuntimeShader;

    .line 188
    :cond_0
    iget-object p0, p0, Laurabuyfix/NativeGlassView;->lensShader:Landroid/graphics/RuntimeShader;

    return-object p0
.end method

.method private static initBn()V
    .locals 5

    .line 171
    sget-boolean v0, Laurabuyfix/NativeGlassView;->sBnTried:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 172
    sput-boolean v0, Laurabuyfix/NativeGlassView;->sBnTried:Z

    :try_start_0
    const-string v1, "bn"

    .line 174
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Laurabuyfix/NativeGlassView;->sBnCls:Ljava/lang/Class;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 175
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/NativeGlassView;->sBnInst:Ljava/lang/Object;

    .line 176
    sget-object v1, Laurabuyfix/NativeGlassView;->sBnCls:Ljava/lang/Class;

    const-string v3, "c"

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v1, v4, v2

    const-class v2, Landroid/graphics/Canvas;

    aput-object v2, v4, v0

    const-class v0, Landroid/graphics/RectF;

    const/4 v2, 0x2

    aput-object v0, v4, v2

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x3

    aput-object v0, v4, v2

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x4

    aput-object v0, v4, v2

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x5

    aput-object v0, v4, v2

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x6

    aput-object v0, v4, v2

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/NativeGlassView;->sBnMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bn.c reflect err "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraGlass"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 180
    sput-object v0, Laurabuyfix/NativeGlassView;->sBnMethod:Ljava/lang/reflect/Method;

    :goto_0
    return-void
.end method

.method private initPreDrawTracking()V
    .locals 1

    .line 99
    new-instance v0, Laurabuyfix/NativeGlassView$1;

    invoke-direct {v0, p0}, Laurabuyfix/NativeGlassView$1;-><init>(Laurabuyfix/NativeGlassView;)V

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 112
    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Laurabuyfix/NativeGlassView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method private static loadLensAgls(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 143
    sget-boolean v0, Laurabuyfix/NativeGlassView;->sLensTried:Z

    if-eqz v0, :cond_0

    sget-object p0, Laurabuyfix/NativeGlassView;->sLensAgls:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    .line 144
    sput-boolean v0, Laurabuyfix/NativeGlassView;->sLensTried:Z

    .line 146
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "aura_lens.agls"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 147
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x800

    new-array v1, v1, [B

    .line 150
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 151
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    const-string p0, "UTF-8"

    .line 152
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/NativeGlassView;->sLensAgls:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "load lens asset err "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraGlass"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :goto_1
    sget-object p0, Laurabuyfix/NativeGlassView;->sLensAgls:Ljava/lang/String;

    if-eqz p0, :cond_2

    const-string v0, "chromaticAberration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    :cond_2
    const-string p0, "uniform shader content;\nuniform float2 size;\nuniform float2 offset;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\nuniform float chromaticAberration;\nfloat sdR(float2 c, float2 hs, float r){float2 q=abs(c)-(hs-float2(r));return length(max(q,0.0))-r+min(max(q.x,q.y),0.0);}\nhalf4 main(float2 coord){float2 hs=size*0.5;float2 cc=(coord+offset)-hs;float r=min(cornerRadii.x,hs.y);float sd=min(sdR(cc,hs,r),0.0);float x=clamp(1.0+sd/max(refractionHeight,1.0),0.0,1.0);float d=(1.0-sqrt(max(0.0,1.0-x*x)))*refractionAmount;float2 g=normalize(cc+float2(0.0001))+float2(0.0001);float2 rc=coord+d*g;half4 c=content.eval(rc);c.rgb=mix(c.rgb,content.eval(rc+d*g*0.12*chromaticAberration).rgb,0.35);return c;}"

    .line 157
    sput-object p0, Laurabuyfix/NativeGlassView;->sLensAgls:Ljava/lang/String;

    .line 167
    :cond_3
    sget-object p0, Laurabuyfix/NativeGlassView;->sLensAgls:Ljava/lang/String;

    return-object p0
.end method

.method private needSoftwareBg()Z
    .locals 8

    .line 217
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 219
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 220
    iget-wide v4, p0, Laurabuyfix/NativeGlassView;->bgCheckMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xfa

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    .line 221
    iput-wide v2, p0, Laurabuyfix/NativeGlassView;->bgCheckMs:J

    .line 222
    :try_start_0
    invoke-direct {p0, v0, v1}, Laurabuyfix/NativeGlassView;->containsSurfaceOrWebView(Landroid/view/View;I)Z

    move-result v0

    iput-boolean v0, p0, Laurabuyfix/NativeGlassView;->bgHasSurface:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Laurabuyfix/NativeGlassView;->bgHasSurface:Z

    .line 225
    :cond_1
    :goto_0
    iget-boolean p0, p0, Laurabuyfix/NativeGlassView;->bgHasSurface:Z

    return p0
.end method


# virtual methods
.method public getIconAngle()F
    .locals 0

    .line 140
    iget p0, p0, Laurabuyfix/NativeGlassView;->iconAngle:F

    return p0
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 116
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 117
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    if-eqz v0, :cond_0

    .line 118
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/NativeGlassView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    :catchall_0
    :cond_0
    iget-object v0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->pressAnim:Landroid/animation/ValueAnimator;

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 307
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->getWidth()I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->getHeight()I

    move-result v10

    if-lez v9, :cond_11

    if-gtz v10, :cond_0

    goto/16 :goto_b

    .line 309
    :cond_0
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    int-to-float v11, v9

    int-to-float v12, v10

    const/4 v13, 0x0

    invoke-virtual {v0, v13, v13, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 310
    iget v0, v7, Laurabuyfix/NativeGlassView;->cornerRadius:F

    cmpl-float v1, v0, v13

    const/high16 v14, 0x3f000000    # 0.5f

    if-ltz v1, :cond_1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v14

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_1
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v14

    :goto_0
    move v15, v0

    .line 313
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 314
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 315
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->clipPath:Landroid/graphics/Path;

    iget-object v1, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v15, v15, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 316
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/4 v6, 0x4

    const/16 v16, 0x3

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x2

    const/16 v17, 0x1

    const/4 v3, 0x0

    .line 319
    const/4 v0, 0x0
    iput-object v0, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    :try_start_0
    const/4 v0, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_9

    .line 320
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 321
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    if-nez v0, :cond_2

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "aura-glass"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    .line 322
    :cond_2
    iget v0, v7, Laurabuyfix/NativeGlassView;->nodeW:I

    if-ne v0, v9, :cond_3

    iget v0, v7, Laurabuyfix/NativeGlassView;->nodeH:I

    if-eq v0, v10, :cond_4

    .line 323
    :cond_3
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v3, v3, v9, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 324
    iput v9, v7, Laurabuyfix/NativeGlassView;->nodeW:I

    iput v10, v7, Laurabuyfix/NativeGlassView;->nodeH:I

    .line 326
    :cond_4
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v9, v10}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 328
    :try_start_1
    invoke-virtual {v2, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    new-array v0, v4, [I

    new-array v1, v4, [I

    .line 330
    invoke-virtual {v7, v0}, Laurabuyfix/NativeGlassView;->getLocationOnScreen([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 331
    :try_start_2
    iget-object v3, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 332
    invoke-direct/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->needSoftwareBg()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v3, :cond_5

    move-object/from16 v19, v1

    move-object/from16 v1, p0

    const/16 v18, 0x0

    move v3, v9

    move v14, v4

    move v4, v10

    move v14, v5

    move-object v5, v0

    move-object/from16 v6, v19

    .line 333
    :try_start_3
    invoke-direct/range {v1 .. v6}, Laurabuyfix/NativeGlassView;->drawSoftwareBgInto(Landroid/graphics/RecordingCanvas;II[I[I)V

    goto :goto_1

    :cond_5
    move-object/from16 v19, v1

    move v14, v5

    const/16 v18, 0x0

    .line 335
    invoke-virtual {v2}, Landroid/graphics/RecordingCanvas;->save()I

    aget v1, v19, v18

    aget v3, v0, v18

    sub-int/2addr v1, v3

    int-to-float v1, v1

    aget v3, v19, v17

    aget v0, v0, v17

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 336
    invoke-virtual {v2, v1, v0}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 337
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 338
    invoke-virtual {v2}, Landroid/graphics/RecordingCanvas;->restore()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 341
    :goto_1
    :try_start_4
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 344
    iget v0, v7, Laurabuyfix/NativeGlassView;->pressT:F

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v0, v1

    add-float/2addr v0, v14

    .line 345
    invoke-direct/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->ensureShader()Landroid/graphics/RuntimeShader;

    move-result-object v1

    const-string v2, "size"

    .line 346
    invoke-virtual {v1, v2, v11, v12}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    const-string v2, "offset"

    .line 347
    invoke-virtual {v1, v2, v13, v13}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v2, 0x4

    :try_start_5
    new-array v3, v2, [F

    aput v15, v3, v18

    aput v15, v3, v17

    const/4 v4, 0x2

    aput v15, v3, v4

    aput v15, v3, v16

    const-string v4, "cornerRadii"

    .line 349
    invoke-virtual {v1, v4, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;[F)V

    const-string v3, "refractionHeight"

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v12

    .line 350
    iget v5, v7, Laurabuyfix/NativeGlassView;->refHeightDp:F

    invoke-direct {v7, v5}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v5

    mul-float/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v3, "refractionAmount"

    .line 351
    iget v5, v7, Laurabuyfix/NativeGlassView;->refAmountDp:F

    invoke-direct {v7, v5}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v5

    mul-float/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    neg-float v0, v0

    invoke-virtual {v1, v3, v0}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "depthEffect"

    .line 352
    invoke-virtual {v1, v0, v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "chromaticAberration"

    .line 353
    invoke-virtual {v1, v0, v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const-string v0, "content"

    .line 354
    invoke-static {v1, v0}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v0

    .line 355
    iget v1, v7, Laurabuyfix/NativeGlassView;->blurDp:F

    const v3, 0x3d4ccccd    # 0.05f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_6

    .line 356
    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    iget v3, v7, Laurabuyfix/NativeGlassView;->pressT:F

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v4

    add-float/2addr v3, v14

    mul-float/2addr v1, v3

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 357
    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, v1, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    .line 358
    iget-object v3, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-static {v0, v1}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    goto :goto_2

    .line 360
    :cond_6
    iget-object v1, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 362
    :goto_2
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    move/from16 v3, v17

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    const/4 v2, 0x4

    goto/16 :goto_4

    :catchall_1
    move-exception v0

    const/4 v2, 0x4

    goto :goto_3

    :catchall_2
    move-exception v0

    move v14, v5

    move v2, v6

    const/16 v18, 0x0

    goto :goto_3

    :catchall_3
    move-exception v0

    move/from16 v18, v3

    move v14, v5

    move v2, v6

    .line 341
    :goto_3
    iget-object v1, v7, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 342
    throw v0

    :cond_7
    move/from16 v18, v3

    move v14, v5

    move v2, v6

    .line 366
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Laurabuyfix/NativeGlassView;->sSwBgDrawing:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 368
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    iget-object v1, v7, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v15, v15, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_8
    const/4 v1, 0x2

    new-array v0, v1, [I

    new-array v3, v1, [I

    .line 371
    invoke-virtual {v7, v0}, Laurabuyfix/NativeGlassView;->getLocationOnScreen([I)V

    .line 372
    iget-object v1, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 373
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    aget v1, v3, v18

    aget v4, v0, v18

    sub-int/2addr v1, v4

    int-to-float v1, v1

    aget v3, v3, v17

    aget v0, v0, v17

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 374
    invoke-virtual {v8, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 375
    :try_start_6
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 376
    :catchall_4
    :try_start_7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    goto :goto_4

    :cond_9
    move/from16 v18, v3

    move v14, v5

    move v2, v6

    goto :goto_5

    :catchall_6
    move-exception v0

    move/from16 v18, v3

    move v14, v5

    move v2, v6

    .line 381
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "lens draw fallback: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraGlass"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    move/from16 v3, v18

    :goto_6
    if-nez v3, :cond_b

    .line 385
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    if-nez v0, :cond_b

    .line 386
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    iget-boolean v1, v7, Laurabuyfix/NativeGlassView;->dark:Z

    if-eqz v1, :cond_a

    const v1, -0xd9d9d4

    goto :goto_7

    :cond_a
    const v1, -0xe0d0a

    :goto_7
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 387
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    iget-object v1, v7, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v15, v15, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 389
    :cond_b
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->effectiveTint()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 390
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    iget-object v1, v7, Laurabuyfix/NativeGlassView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v15, v15, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 391
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 393
    iget-boolean v0, v7, Laurabuyfix/NativeGlassView;->drawRim:Z

    if-eqz v0, :cond_10

    .line 395
    invoke-static {}, Laurabuyfix/NativeGlassView;->initBn()V

    .line 396
    sget-object v0, Laurabuyfix/NativeGlassView;->sBnMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_c

    sget-object v0, Laurabuyfix/NativeGlassView;->sBnInst:Ljava/lang/Object;

    if-eqz v0, :cond_c

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 398
    :try_start_8
    sget-object v0, Laurabuyfix/NativeGlassView;->sBnMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v3, Laurabuyfix/NativeGlassView;->sBnInst:Ljava/lang/Object;

    aput-object v3, v1, v18

    aput-object v8, v1, v17

    iget-object v3, v7, Laurabuyfix/NativeGlassView;->rect:Landroid/graphics/RectF;

    const/4 v4, 0x2

    aput-object v3, v1, v4

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v16

    iget v3, v7, Laurabuyfix/NativeGlassView;->density:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_8

    :catchall_7
    :cond_c
    move/from16 v17, v18

    :goto_8
    if-nez v17, :cond_e

    .line 403
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    iget-boolean v1, v7, Laurabuyfix/NativeGlassView;->dark:Z

    if-eqz v1, :cond_d

    const v1, 0x30ffffff

    goto :goto_9

    :cond_d
    const v1, -0x66000001

    :goto_9
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 404
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    const v1, 0x3f99999a    # 1.2f

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 405
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->tmpRect:Landroid/graphics/RectF;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v2

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v3

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v4

    sub-float v4, v11, v4

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v5

    sub-float v5, v12, v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 406
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->tmpRect:Landroid/graphics/RectF;

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v2

    sub-float v2, v15, v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    sub-float v1, v15, v1

    invoke-static {v13, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v3, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 409
    :cond_e
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    iget-boolean v1, v7, Laurabuyfix/NativeGlassView;->dark:Z

    if-eqz v1, :cond_f

    const v1, 0x16ffffff

    goto :goto_a

    :cond_f
    const/high16 v1, 0x26000000

    :goto_a
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    const v1, 0x3f333333    # 0.7f

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 411
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->tmpRect:Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v2

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v3

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v4

    sub-float/2addr v11, v4

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v4

    sub-float/2addr v12, v4

    invoke-virtual {v0, v2, v3, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 412
    iget-object v0, v7, Laurabuyfix/NativeGlassView;->tmpRect:Landroid/graphics/RectF;

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v2

    sub-float v2, v15, v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-direct {v7, v1}, Laurabuyfix/NativeGlassView;->dp(F)F

    move-result v1

    sub-float/2addr v15, v1

    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v3, v7, Laurabuyfix/NativeGlassView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 415
    :cond_10
    invoke-direct {v7, v8, v9, v10}, Laurabuyfix/NativeGlassView;->drawIcon(Landroid/graphics/Canvas;II)V

    .line 416
    iget-boolean v0, v7, Laurabuyfix/NativeGlassView;->liveBackdrop:Z

    if-eqz v0, :cond_11

    iget-object v0, v7, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    if-eqz v0, :cond_11

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    .line 417
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/NativeGlassView;->postInvalidateOnAnimation()V

    :cond_11
    :goto_b
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 295
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 296
    iget-object p3, p0, Laurabuyfix/NativeGlassView;->node:Landroid/graphics/RenderNode;

    if-eqz p3, :cond_0

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    const/4 p4, 0x0

    .line 297
    :try_start_0
    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iput p1, p0, Laurabuyfix/NativeGlassView;->nodeW:I

    iput p2, p0, Laurabuyfix/NativeGlassView;->nodeH:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 482
    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->isClickable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 483
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    .line 505
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    .line 502
    :cond_1
    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->animatePress(Z)V

    return v2

    .line 491
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Laurabuyfix/NativeGlassView;->downX:F

    sub-float/2addr v0, v3

    float-to-double v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Laurabuyfix/NativeGlassView;->downY:F

    sub-float/2addr p1, v0

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    iget p1, p0, Laurabuyfix/NativeGlassView;->touchSlop:I

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_3

    .line 492
    iget-boolean p1, p0, Laurabuyfix/NativeGlassView;->movedOut:Z

    if-nez p1, :cond_3

    iput-boolean v2, p0, Laurabuyfix/NativeGlassView;->movedOut:Z

    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->animatePress(Z)V

    :cond_3
    return v2

    .line 496
    :cond_4
    invoke-direct {p0, v1}, Laurabuyfix/NativeGlassView;->animatePress(Z)V

    .line 497
    iget-boolean v0, p0, Laurabuyfix/NativeGlassView;->movedOut:Z

    if-nez v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_5

    .line 498
    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->performClick()Z

    :cond_5
    return v2

    .line 486
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Laurabuyfix/NativeGlassView;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Laurabuyfix/NativeGlassView;->downY:F

    .line 487
    iput-boolean v1, p0, Laurabuyfix/NativeGlassView;->movedOut:Z

    .line 488
    invoke-direct {p0, v2}, Laurabuyfix/NativeGlassView;->animatePress(Z)V

    return v2
.end method

.method public setBackdropSource(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/NativeGlassView;->backdropSource:Landroid/view/View;

    const p1, -0x368bdc10

    iput p1, p0, Laurabuyfix/NativeGlassView;->lastSrcScrollY:F

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setBlurDp(F)V
    .locals 0

    .line 128
    iput p1, p0, Laurabuyfix/NativeGlassView;->blurDp:F

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setCornerRadiusPx(F)V
    .locals 0

    .line 125
    iput p1, p0, Laurabuyfix/NativeGlassView;->cornerRadius:F

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setDark(Z)V
    .locals 0

    .line 123
    iput-boolean p1, p0, Laurabuyfix/NativeGlassView;->dark:Z

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setDrawRim(Z)V
    .locals 0

    .line 126
    iput-boolean p1, p0, Laurabuyfix/NativeGlassView;->drawRim:Z

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setIcon(II)V
    .locals 0

    .line 134
    iput p1, p0, Laurabuyfix/NativeGlassView;->iconMode:I

    .line 135
    iput p2, p0, Laurabuyfix/NativeGlassView;->iconColor:I

    .line 136
    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setIconAngle(F)V
    .locals 0

    .line 139
    iput p1, p0, Laurabuyfix/NativeGlassView;->iconAngle:F

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setLiveBackdrop(Z)V
    .locals 0

    .line 131
    iput-boolean p1, p0, Laurabuyfix/NativeGlassView;->liveBackdrop:Z

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setPressScaleEnabled(Z)V
    .locals 0

    .line 130
    iput-boolean p1, p0, Laurabuyfix/NativeGlassView;->pressScaleEnabled:Z

    return-void
.end method

.method public setRefractionDp(FF)V
    .locals 0

    .line 129
    iput p1, p0, Laurabuyfix/NativeGlassView;->refHeightDp:F

    iput p2, p0, Laurabuyfix/NativeGlassView;->refAmountDp:F

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method public setTintColor(I)V
    .locals 0

    .line 127
    iput p1, p0, Laurabuyfix/NativeGlassView;->tintColor:I

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method

.method private animatePress(Z)V
    .locals 0
    invoke-static {p0, p1}, Laurabuyfix/CapsulePressOpt;->nativeGlass(Landroid/view/View;Z)V
    return-void
.end method

