.class public final Laurabuyfix/SwipeNext;
.super Ljava/lang/Object;
.source "SwipeNext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/SwipeNext$Holder;
    }
.end annotation


# static fields
.field private static final GROUP_KEY_BASE:I = 0x5a17c100

.field private static final MAIN:Landroid/os/Handler;

.field private static clsCd2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsLc2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsXk6:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static fMetaArtist:Ljava/lang/reflect/Field; = null

.field private static fMetaTitle:Ljava/lang/reflect/Field; = null

.field private static fNk6Artist:Ljava/lang/reflect/Field; = null

.field private static fNk6Id:Ljava/lang/reflect/Field; = null

.field private static fNk6Title:Ljava/lang/reflect/Field; = null

.field private static fSvcH0:Ljava/lang/reflect/Field; = null

.field private static fSvcU:Ljava/lang/reflect/Field; = null

.field private static fT94Id:Ljava/lang/reflect/Field; = null

.field private static fT94Meta:Ljava/lang/reflect/Field; = null

.field private static fV50App:Ljava/lang/reflect/Field; = null

.field private static fXk6J:Ljava/lang/reflect/Field; = null

.field private static fXk6K:Ljava/lang/reflect/Field; = null

.field private static fXk6L:Ljava/lang/reflect/Field; = null

.field private static mDraggable:Ljava/lang/reflect/Method; = null

.field private static mDrawBehind:Ljava/lang/reflect/Method; = null

.field private static mDrawCtx:Ljava/lang/reflect/Method; = null

.field private static mGraphicsLayer:Ljava/lang/reflect/Method; = null

.field private static mKhL:Ljava/lang/reflect/Method; = null

.field private static mModThen:Ljava/lang/reflect/Method; = null

.field private static mRememberDraggable:Ljava/lang/reflect/Method; = null

.field private static mSize:Ljava/lang/reflect/Method; = null

.field private static mToCanvas:Ljava/lang/reflect/Method; = null

.field private static mTransX:Ljava/lang/reflect/Method; = null

.field private static mXk6A:Ljava/lang/reflect/Method; = null

.field private static mY12Count:Ljava/lang/reflect/Method; = null

.field private static mY12Idx:Ljava/lang/reflect/Method; = null

.field private static mY12Item:Ljava/lang/reflect/Method; = null

.field private static sBgGrad:Landroid/graphics/LinearGradient; = null

.field private static sBgGradC0:I = 0x0

.field private static sBgGradC1:I = 0x0

.field private static sBgGradW:F = 0.0f

.field private static sBroken:Z = false

.field private static sHorizontal:Ljava/lang/Object; = null

.field private static sIconPath:Landroid/graphics/Path; = null

.field private static sLastNextAtMs:J = 0x0L

.field private static sLastNextKey:Ljava/lang/String; = null

.field private static sLastNextQueueSig:Ljava/lang/String; = null

.field private static sLastQueueItem:Ljava/lang/Object; = null

.field private static sLastToastMs:J = 0x0L

.field private static sNoopLc2:Ljava/lang/Object; = null

.field private static sNoopStartCd2:Ljava/lang/Object; = null

.field private static sPaintBadge:Landroid/graphics/Paint; = null

.field private static sPaintBg:Landroid/graphics/Paint; = null

.field private static sPaintIcon:Landroid/graphics/Paint; = null

.field private static sPaintRim:Landroid/graphics/Paint; = null

.field private static sPaintText:Landroid/graphics/Paint; = null

.field private static sQueueRefsTried:Z = false

.field private static final sRect:Landroid/graphics/RectF;

.field private static sRefsTried:Z = false

.field private static final sRoundRect:Landroid/graphics/RectF;

.field private static sStripPath:Landroid/graphics/Path;

.field private static sToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 90
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Laurabuyfix/SwipeNext;->sRect:Landroid/graphics/RectF;

    .line 91
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Laurabuyfix/SwipeNext;->sRoundRect:Landroid/graphics/RectF;

    const/high16 v0, -0x40800000    # -1.0f

    .line 93
    sput v0, Laurabuyfix/SwipeNext;->sBgGradW:F

    .line 97
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/SwipeNext;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 620
    sput-object v0, Laurabuyfix/SwipeNext;->sLastQueueItem:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/SwipeNext$Holder;F)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/SwipeNext;->handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V

    return-void
.end method

.method static synthetic access$1000()Ljava/lang/reflect/Method;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->mDraggable:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/lang/reflect/Method;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->mModThen:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1200(FF)F
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/SwipeNext;->easeOutBack(FF)F

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/SwipeNext;->playNext(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1400(Laurabuyfix/SwipeNext$Holder;FJI)V
    .registers 5

    .line 30
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/SwipeNext;->startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V

    return-void
.end method

.method static synthetic access$200(Laurabuyfix/SwipeNext$Holder;Ljava/lang/Object;)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/SwipeNext;->drawReveal(Laurabuyfix/SwipeNext$Holder;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/reflect/Method;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->mTransX:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$400(Laurabuyfix/SwipeNext$Holder;)V
    .registers 1

    .line 30
    invoke-static {p0}, Laurabuyfix/SwipeNext;->cancelAnim(Laurabuyfix/SwipeNext$Holder;)V

    return-void
.end method

.method static synthetic access$500(Laurabuyfix/SwipeNext$Holder;)F
    .registers 1

    .line 30
    invoke-static {p0}, Laurabuyfix/SwipeNext;->pillWidth(Laurabuyfix/SwipeNext$Holder;)F

    move-result p0

    return p0
.end method

.method static synthetic access$600()Laurabuyfix/SwipeNext$Holder;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    invoke-static {}, Laurabuyfix/SwipeNext;->createHolder()Laurabuyfix/SwipeNext$Holder;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/reflect/Method;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->mRememberDraggable:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/Object;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->sHorizontal:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$900()Ljava/lang/Object;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/SwipeNext;->sNoopStartCd2:Ljava/lang/Object;

    return-object v0
.end method

.method private static cancelAnim(Laurabuyfix/SwipeNext$Holder;)V
    .registers 3

    const/4 v0, 0x0

    .line 554
    :try_start_1
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_c

    .line 555
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 556
    iput-object v0, p0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_c

    .line 561
    :catchall_c
    :cond_c
    :try_start_c
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_17

    .line 562
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 563
    iput-object v0, p0, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_17

    :catchall_17
    :cond_17
    return-void
.end method

.method private static createHolder()Laurabuyfix/SwipeNext$Holder;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    new-instance v0, Laurabuyfix/SwipeNext$Holder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/SwipeNext$Holder;-><init>(Laurabuyfix/SwipeNext$1;)V

    .line 232
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    iput v2, v0, Laurabuyfix/SwipeNext$Holder;->density:F

    const/4 v2, 0x0

    .line 233
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Laurabuyfix/SwipeNext$Holder;->offState:Ljava/lang/Object;

    .line 234
    iget-object v2, v0, Laurabuyfix/SwipeNext$Holder;->offState:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 235
    const-string v3, "getValue"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, v0, Laurabuyfix/SwipeNext$Holder;->mGetVal:Ljava/lang/reflect/Method;

    .line 236
    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setValue"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, v0, Laurabuyfix/SwipeNext$Holder;->mSetVal:Ljava/lang/reflect/Method;

    .line 238
    new-instance v2, Laurabuyfix/SwipeNext$3;

    invoke-direct {v2, v0}, Laurabuyfix/SwipeNext$3;-><init>(Laurabuyfix/SwipeNext$Holder;)V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    .line 245
    new-instance v3, Laurabuyfix/SwipeNext$4;

    invoke-direct {v3, v0}, Laurabuyfix/SwipeNext$4;-><init>(Laurabuyfix/SwipeNext$Holder;)V

    invoke-static {v3}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v3

    .line 254
    sget-object v4, Laurabuyfix/SwipeNext;->mDrawBehind:Ljava/lang/reflect/Method;

    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v5

    filled-new-array {v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Laurabuyfix/SwipeNext$Holder;->bgMod:Ljava/lang/Object;

    .line 255
    sget-object v2, Laurabuyfix/SwipeNext;->mGraphicsLayer:Ljava/lang/reflect/Method;

    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v4

    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/SwipeNext$Holder;->layerMod:Ljava/lang/Object;

    .line 256
    new-instance v1, Laurabuyfix/SwipeNext$5;

    invoke-direct {v1, v0}, Laurabuyfix/SwipeNext$5;-><init>(Laurabuyfix/SwipeNext$Holder;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/SwipeNext$Holder;->deltaCb:Ljava/lang/Object;

    .line 285
    const-string v1, "SwipeNextStop"

    invoke-static {v1, v0}, Laurabuyfix/SwipeNext;->makeCd2Proxy(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/SwipeNext$Holder;->stopCd2:Ljava/lang/Object;

    return-object v0
.end method

.method private static drawReveal(Laurabuyfix/SwipeNext$Holder;Ljava/lang/Object;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 338
    const-string v2, "\u4e0b\u4e00\u9996\u64ad\u653e"

    if-eqz v0, :cond_215

    if-nez v1, :cond_c

    goto/16 :goto_215

    .line 339
    :cond_c
    :try_start_c
    sget-object v3, Laurabuyfix/SwipeNext;->mSize:Ljava/lang/reflect/Method;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/16 v3, 0x20

    ushr-long v7, v5, v3

    long-to-int v3, v7

    .line 340
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    long-to-int v5, v5

    .line 341
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    cmpl-float v6, v3, v6

    if-lez v6, :cond_35

    .line 342
    iput v3, v0, Laurabuyfix/SwipeNext$Holder;->rowW:F

    .line 343
    :cond_35
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SwipeNext$Holder;->getOff()F

    move-result v3

    const/high16 v6, 0x3fc00000    # 1.5f

    cmpg-float v7, v3, v6

    if-lez v7, :cond_215

    const/high16 v7, 0x40000000    # 2.0f

    cmpg-float v8, v5, v7

    if-gtz v8, :cond_47

    goto/16 :goto_215

    .line 347
    :cond_47
    sget-object v8, Laurabuyfix/SwipeNext;->mDrawCtx:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 348
    sget-object v8, Laurabuyfix/SwipeNext;->mKhL:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 349
    sget-object v8, Laurabuyfix/SwipeNext;->mToCanvas:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v8, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 350
    instance-of v8, v1, Landroid/graphics/Canvas;

    if-nez v8, :cond_62

    return-void

    .line 351
    :cond_62
    check-cast v1, Landroid/graphics/Canvas;

    .line 353
    invoke-static/range {p0 .. p0}, Laurabuyfix/SwipeNext;->pillWidth(Laurabuyfix/SwipeNext$Holder;)F

    move-result v8

    cmpl-float v9, v3, v8

    if-lez v9, :cond_6d

    move v3, v8

    .line 355
    :cond_6d
    iget v8, v0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/4 v10, 0x0

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const v11, 0x3c23d70a    # 0.01f

    cmpg-float v11, v8, v11

    if-gtz v11, :cond_82

    return-void

    :cond_82
    const/4 v11, 0x0

    .line 360
    invoke-static {v11}, Laurabuyfix/DesignTokens;->accent(Z)I

    move-result v12

    .line 361
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-float v13, v13

    const v14, 0x3e991687    # 0.299f

    mul-float/2addr v13, v14

    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v14

    int-to-float v14, v14

    const v15, 0x3f1645a2    # 0.587f

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    int-to-float v14, v14

    const v15, 0x3de978d5    # 0.114f

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    const/high16 v14, 0x42d20000    # 105.0f

    cmpl-float v14, v13, v14

    const/16 v15, 0xff

    if-lez v14, :cond_cd

    .line 363
    invoke-static {v9, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    const/high16 v14, 0x42be0000    # 95.0f

    div-float/2addr v14, v13

    .line 364
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v14

    float-to-int v13, v13

    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v14

    float-to-int v6, v6

    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v14

    float-to-int v12, v12

    invoke-static {v15, v13, v6, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    goto :goto_dd

    .line 366
    :cond_cd
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v6

    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v13

    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    invoke-static {v15, v6, v13, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    .line 371
    :goto_dd
    sget-object v12, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    const/high16 v13, 0x41580000    # 13.5f

    invoke-virtual {v0, v13}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 372
    sget-object v12, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    .line 375
    sget-object v13, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 376
    sget-object v4, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 377
    invoke-virtual {v0, v4}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v4

    div-float v4, v3, v4

    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 378
    sget-object v6, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    const/high16 v13, 0x43700000    # 240.0f

    mul-float/2addr v13, v8

    mul-float/2addr v13, v4

    float-to-int v4, v13

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 379
    sget-object v4, Laurabuyfix/SwipeNext;->sRoundRect:Landroid/graphics/RectF;

    invoke-virtual {v4, v10, v10, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 380
    invoke-virtual {v0, v6}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v13

    const/16 v14, 0x8

    .line 381
    new-array v14, v14, [F

    aput v10, v14, v11

    const/4 v11, 0x1

    aput v10, v14, v11

    const/4 v11, 0x2

    aput v13, v14, v11

    const/4 v11, 0x3

    aput v13, v14, v11

    const/4 v11, 0x4

    aput v13, v14, v11

    const/4 v11, 0x5

    aput v13, v14, v11

    const/4 v11, 0x6

    aput v10, v14, v11

    const/4 v11, 0x7

    aput v10, v14, v11

    .line 382
    sget-object v11, Laurabuyfix/SwipeNext;->sStripPath:Landroid/graphics/Path;

    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 383
    sget-object v11, Laurabuyfix/SwipeNext;->sStripPath:Landroid/graphics/Path;

    sget-object v13, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v11, v4, v14, v13}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 384
    sget-object v4, Laurabuyfix/SwipeNext;->sStripPath:Landroid/graphics/Path;

    sget-object v11, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 385
    sget-object v4, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 388
    invoke-static {v0, v12}, Laurabuyfix/SwipeNext;->groupWidth(Laurabuyfix/SwipeNext$Holder;F)F

    move-result v4

    .line 389
    invoke-virtual {v0, v6}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v6

    sub-float v6, v3, v6

    sub-float/2addr v6, v4

    .line 393
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    const/high16 v11, 0x41000000    # 8.0f

    .line 394
    invoke-virtual {v0, v11}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v11

    invoke-virtual {v0, v7}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v7

    sub-float v7, v3, v7

    invoke-virtual {v1, v11, v10, v7, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    const/high16 v7, 0x41400000    # 12.0f

    .line 396
    invoke-virtual {v0, v7}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v7

    div-float/2addr v3, v7

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 397
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v3, v7

    mul-float/2addr v3, v8

    float-to-int v3, v3

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v5, v7

    const v8, 0x40e66666    # 7.2f

    .line 400
    invoke-virtual {v0, v8}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v8

    const v9, 0x400ccccd    # 2.2f

    .line 401
    invoke-virtual {v0, v9}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v9

    const v10, 0x41366666    # 11.4f

    .line 403
    invoke-virtual {v0, v10}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v10

    add-float/2addr v10, v6

    const/high16 v11, 0x3fc00000    # 1.5f

    .line 404
    invoke-virtual {v0, v11}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v11

    add-float/2addr v11, v10

    .line 406
    sget-object v12, Laurabuyfix/SwipeNext;->sPaintBadge:Landroid/graphics/Paint;

    const/4 v14, -0x1

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 407
    sget-object v12, Laurabuyfix/SwipeNext;->sPaintBadge:Landroid/graphics/Paint;

    invoke-virtual {v12, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 408
    sget-object v12, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    .line 409
    sget-object v12, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    sub-float v13, v5, v8

    invoke-virtual {v12, v6, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 410
    sget-object v12, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    invoke-virtual {v12, v10, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 411
    sget-object v10, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    add-float/2addr v8, v5

    invoke-virtual {v10, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 412
    sget-object v10, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    invoke-virtual {v10}, Landroid/graphics/Path;->close()V

    .line 413
    sget-object v10, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    sget-object v12, Laurabuyfix/SwipeNext;->sPaintBadge:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-float v12, v11, v9

    mul-float v16, v9, v7

    .line 414
    sget-object v17, Laurabuyfix/SwipeNext;->sPaintBadge:Landroid/graphics/Paint;

    move-object v9, v1

    move v10, v11

    move v11, v13

    move v13, v8

    move v8, v14

    move/from16 v14, v16

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const/high16 v9, 0x41840000    # 16.5f

    .line 417
    invoke-virtual {v0, v9}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v9

    add-float/2addr v6, v9

    const/high16 v9, 0x40d00000    # 6.5f

    invoke-virtual {v0, v9}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v0

    add-float/2addr v6, v0

    .line 418
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 419
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 420
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 421
    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v0

    mul-float/2addr v3, v7

    sub-float/2addr v5, v3

    .line 422
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v5, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 423
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 424
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_214
    .catchall {:try_start_c .. :try_end_214} :catchall_215

    nop

    :catchall_215
    :cond_215
    :goto_215
    return-void
.end method

.method private static easeOutBack(FF)F
    .registers 8

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    return v0

    :cond_d
    float-to-double v0, p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v2

    float-to-double p0, p1

    add-double v4, p0, v2

    mul-double/2addr v4, v0

    mul-double/2addr v4, v0

    mul-double/2addr v4, v0

    add-double/2addr v4, v2

    mul-double/2addr p0, v0

    mul-double/2addr p0, v0

    add-double/2addr v4, p0

    double-to-float p0, v4

    return p0
.end method

.method private static groupWidth(Laurabuyfix/SwipeNext$Holder;F)F
    .registers 4

    const/high16 v0, 0x41840000    # 16.5f

    .line 542
    invoke-virtual {p0, v0}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v0

    const/high16 v1, 0x40d00000    # 6.5f

    invoke-virtual {p0, v1}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result p0

    add-float/2addr v0, p0

    add-float/2addr v0, p1

    return v0
.end method

.method private static handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V
    .registers 8

    .line 491
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 492
    sget-object v0, Laurabuyfix/SwipeNext;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/SwipeNext$9;

    invoke-direct {v1, p0, p1}, Laurabuyfix/SwipeNext$9;-><init>(Laurabuyfix/SwipeNext$Holder;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 501
    :cond_15
    :try_start_15
    iget v0, p0, Laurabuyfix/SwipeNext$Holder;->gen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->gen:I

    const/4 v2, 0x0

    .line 502
    iput-boolean v2, p0, Laurabuyfix/SwipeNext$Holder;->hapticFired:Z

    .line 503
    invoke-virtual {p0}, Laurabuyfix/SwipeNext$Holder;->getOff()F

    move-result v3

    .line 504
    invoke-static {p0}, Laurabuyfix/SwipeNext;->pillWidth(Laurabuyfix/SwipeNext$Holder;)F

    move-result v4

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v5

    cmpl-float v4, v3, v4

    if-gez v4, :cond_3a

    const/high16 v4, 0x442f0000    # 700.0f

    .line 506
    invoke-virtual {p0, v4}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v4

    cmpl-float p1, p1, v4

    if-lez p1, :cond_39

    goto :goto_3a

    :cond_39
    move v1, v2

    .line 507
    :cond_3a
    :goto_3a
    invoke-static {p0}, Laurabuyfix/SwipeNext;->cancelAnim(Laurabuyfix/SwipeNext$Holder;)V

    if-eqz v1, :cond_76

    .line 509
    iget-object p1, p0, Laurabuyfix/SwipeNext$Holder;->song:Ljava/lang/Object;

    .line 510
    iget-object v1, p0, Laurabuyfix/SwipeNext$Holder;->v50:Ljava/lang/Object;

    .line 511
    sget-object v2, Laurabuyfix/SwipeNext;->MAIN:Landroid/os/Handler;

    new-instance v3, Laurabuyfix/SwipeNext$10;

    invoke-direct {v3, p1, v1}, Laurabuyfix/SwipeNext$10;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/high16 p1, 0x3f800000    # 1.0f

    .line 518
    iput p1, p0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    const/4 p1, 0x2

    .line 519
    new-array p1, p1, [F

    fill-array-data p1, :array_7c

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 520
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v1, 0x140

    .line 521
    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 522
    new-instance v1, Laurabuyfix/SwipeNext$11;

    invoke-direct {v1, v0, p0}, Laurabuyfix/SwipeNext$11;-><init>(ILaurabuyfix/SwipeNext$Holder;)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 530
    iput-object p1, p0, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;

    .line 531
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_7b

    :cond_76
    const-wide/16 v1, 0xbe

    .line 534
    invoke-static {p0, v3, v1, v2, v0}, Laurabuyfix/SwipeNext;->startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V
    :try_end_7b
    .catchall {:try_start_15 .. :try_end_7b} :catchall_7b

    :catchall_7b
    :goto_7b
    return-void

    :array_7c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static declared-synchronized initQueueRefs()V
    .registers 5

    const-class v0, Laurabuyfix/SwipeNext;

    monitor-enter v0

    .line 593
    :try_start_3
    sget-boolean v1, Laurabuyfix/SwipeNext;->sQueueRefsTried:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9c

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 594
    :try_start_a
    sput-boolean v1, Laurabuyfix/SwipeNext;->sQueueRefsTried:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_9c

    const/4 v2, 0x0

    .line 596
    :try_start_d
    const-string v3, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 597
    const-string v4, "H0"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/SwipeNext;->fSvcH0:Ljava/lang/reflect/Field;

    .line 598
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 599
    const-string v4, "u"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->fSvcU:Ljava/lang/reflect/Field;

    .line 600
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 601
    const-string v1, "y12"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 602
    const-string v3, "n0"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mY12Idx:Ljava/lang/reflect/Method;

    .line 603
    const-string v3, "P0"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mY12Count:Ljava/lang/reflect/Method;

    .line 604
    const-string v3, "N0"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SwipeNext;->mY12Item:Ljava/lang/reflect/Method;

    .line 605
    const-string v1, "t94"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 606
    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->fT94Id:Ljava/lang/reflect/Field;

    .line 607
    const-string v3, "d"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SwipeNext;->fT94Meta:Ljava/lang/reflect/Field;

    .line 608
    const-string v1, "aa4"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 609
    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->fMetaTitle:Ljava/lang/reflect/Field;

    .line 610
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SwipeNext;->fMetaArtist:Ljava/lang/reflect/Field;

    .line 611
    const-string v1, "nk6"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 612
    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->fNk6Id:Ljava/lang/reflect/Field;

    .line 613
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->fNk6Title:Ljava/lang/reflect/Field;

    .line 614
    const-string v3, "c"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SwipeNext;->fNk6Artist:Ljava/lang/reflect/Field;
    :try_end_97
    .catchall {:try_start_d .. :try_end_97} :catchall_98

    goto :goto_9a

    .line 616
    :catchall_98
    :try_start_98
    sput-object v2, Laurabuyfix/SwipeNext;->fSvcH0:Ljava/lang/reflect/Field;
    :try_end_9a
    .catchall {:try_start_98 .. :try_end_9a} :catchall_9c

    .line 618
    :goto_9a
    monitor-exit v0

    return-void

    :catchall_9c
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static declared-synchronized initRefs()V
    .registers 14

    const-class v0, Laurabuyfix/SwipeNext;

    monitor-enter v0

    .line 146
    :try_start_3
    sget-boolean v1, Laurabuyfix/SwipeNext;->sRefsTried:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1b9

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 147
    :try_start_a
    sput-boolean v1, Laurabuyfix/SwipeNext;->sRefsTried:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_1b9

    .line 149
    :try_start_c
    const-string v2, "kf4"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 150
    const-string v2, "d"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mModThen:Ljava/lang/reflect/Method;

    .line 151
    const-string v2, "d9"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "F"

    const-string v5, "nc2"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mDrawBehind:Ljava/lang/reflect/Method;

    .line 152
    const-string v2, "t97"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "z"

    const-string v5, "nc2"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mGraphicsLayer:Ljava/lang/reflect/Method;

    .line 153
    const-string v2, "cd2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 154
    const-string v4, "xr1"

    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    const-string v13, "a"

    const-string v4, "zh1"

    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "a25"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v7, "vu6"

    .line 155
    invoke-static {v7}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    move-object v8, v2

    move-object v9, v2

    filled-new-array/range {v3 .. v11}, [Ljava/lang/Class;

    move-result-object v3

    .line 154
    invoke-virtual {v12, v13, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mDraggable:Ljava/lang/reflect/Method;

    .line 156
    const-string v3, "xr1"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "b"

    const-string v5, "nc2"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "yd2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mRememberDraggable:Ljava/lang/reflect/Method;

    .line 157
    const-string v3, "a25"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "j"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->sHorizontal:Ljava/lang/Object;

    .line 158
    sput-object v2, Laurabuyfix/SwipeNext;->clsCd2:Ljava/lang/Class;

    .line 159
    const-string v2, "lc2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->clsLc2:Ljava/lang/Class;

    .line 161
    const-string v2, "ct1"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 162
    const-string v3, "D0"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mDrawCtx:Ljava/lang/reflect/Method;

    .line 163
    const-string v3, "kh"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v5, "L"

    invoke-virtual {v3, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mKhL:Ljava/lang/reflect/Method;

    .line 164
    const-string v3, "z7"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v5, "a"

    const-string v6, "rj0"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/SwipeNext;->mToCanvas:Ljava/lang/reflect/Method;

    .line 165
    const-string v3, "b"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mSize:Ljava/lang/reflect/Method;

    .line 166
    const-string v2, "qz5"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "O0"

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mTransX:Ljava/lang/reflect/Method;

    .line 168
    const-string v2, "xk6"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->clsXk6:Ljava/lang/Class;

    .line 169
    const-string v3, "a"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->mXk6A:Ljava/lang/reflect/Method;

    .line 170
    sget-object v2, Laurabuyfix/SwipeNext;->clsXk6:Ljava/lang/Class;

    const-string v3, "j"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->fXk6J:Ljava/lang/reflect/Field;

    .line 171
    sget-object v2, Laurabuyfix/SwipeNext;->clsXk6:Ljava/lang/Class;

    const-string v3, "k"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->fXk6K:Ljava/lang/reflect/Field;

    .line 172
    sget-object v2, Laurabuyfix/SwipeNext;->clsXk6:Ljava/lang/Class;

    const-string v3, "l"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->fXk6L:Ljava/lang/reflect/Field;

    .line 174
    const-string v2, "v50"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->fV50App:Ljava/lang/reflect/Field;

    .line 176
    sget-object v2, Laurabuyfix/SwipeNext;->clsLc2:Ljava/lang/Class;

    const-string v3, "SwipeNextNoop"

    invoke-static {v2, v3}, Laurabuyfix/SwipeNext;->newNoopProxy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->sNoopLc2:Ljava/lang/Object;

    .line 177
    const-string v2, "SwipeNextStart"

    invoke-static {v2, v4}, Laurabuyfix/SwipeNext;->makeCd2Proxy(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/SwipeNext;->sNoopStartCd2:Ljava/lang/Object;

    .line 179
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Laurabuyfix/SwipeNext;->sPaintBg:Landroid/graphics/Paint;

    .line 180
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Laurabuyfix/SwipeNext;->sPaintRim:Landroid/graphics/Paint;

    .line 181
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 182
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Laurabuyfix/SwipeNext;->sPaintBadge:Landroid/graphics/Paint;

    .line 183
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Laurabuyfix/SwipeNext;->sPaintIcon:Landroid/graphics/Paint;

    const/4 v3, -0x1

    .line 184
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 185
    sget-object v2, Laurabuyfix/SwipeNext;->sPaintIcon:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 186
    new-instance v2, Landroid/graphics/Paint;

    const/16 v3, 0x81

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v2, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    const v3, 0xe3ecf8

    .line 187
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 188
    sget-object v2, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 189
    sget-object v2, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 190
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    sput-object v2, Laurabuyfix/SwipeNext;->sIconPath:Landroid/graphics/Path;

    .line 191
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    sput-object v2, Laurabuyfix/SwipeNext;->sStripPath:Landroid/graphics/Path;
    :try_end_1b4
    .catchall {:try_start_c .. :try_end_1b4} :catchall_1b5

    goto :goto_1b7

    .line 193
    :catchall_1b5
    :try_start_1b5
    sput-boolean v1, Laurabuyfix/SwipeNext;->sBroken:Z
    :try_end_1b7
    .catchall {:try_start_1b5 .. :try_end_1b7} :catchall_1b9

    .line 195
    :goto_1b7
    monitor-exit v0

    return-void

    :catchall_1b9
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static isAlreadyNext(Ljava/lang/Object;)Z
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 631
    :try_start_3
    invoke-static {}, Laurabuyfix/SwipeNext;->initQueueRefs()V

    .line 632
    sget-object v3, Laurabuyfix/SwipeNext;->fNk6Id:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_15

    if-eqz p0, :cond_15

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_108

    goto :goto_16

    :cond_15
    move-object v3, v2

    .line 635
    :goto_16
    :try_start_16
    sget-object v4, Laurabuyfix/SwipeNext;->fSvcH0:Ljava/lang/reflect/Field;

    if-eqz v4, :cond_2b

    sget-object v5, Laurabuyfix/SwipeNext;->fSvcU:Ljava/lang/reflect/Field;

    if-eqz v5, :cond_2b

    .line 636
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_2b

    .line 637
    sget-object v5, Laurabuyfix/SwipeNext;->fSvcU:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_2c

    :cond_2b
    move-object v4, v2

    :goto_2c
    if-eqz v4, :cond_10b

    .line 639
    sget-object v5, Laurabuyfix/SwipeNext;->mY12Idx:Ljava/lang/reflect/Method;

    if-eqz v5, :cond_10b

    sget-object v6, Laurabuyfix/SwipeNext;->mY12Count:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_10b

    .line 640
    invoke-virtual {v5, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 641
    sget-object v6, Laurabuyfix/SwipeNext;->mY12Count:Ljava/lang/reflect/Method;

    invoke-virtual {v6, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 642
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_60
    .catchall {:try_start_16 .. :try_end_60} :catchall_105

    .line 643
    :try_start_60
    sput-object v2, Laurabuyfix/SwipeNext;->sLastQueueItem:Ljava/lang/Object;

    add-int/2addr v5, v1

    if-ge v5, v6, :cond_102

    .line 645
    sget-object v2, Laurabuyfix/SwipeNext;->mY12Item:Ljava/lang/reflect/Method;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_10a

    .line 647
    sput-object v2, Laurabuyfix/SwipeNext;->sLastQueueItem:Ljava/lang/Object;

    .line 649
    sget-object v4, Laurabuyfix/SwipeNext;->fNk6Id:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v4

    .line 650
    sget-object v6, Laurabuyfix/SwipeNext;->fT94Id:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_98

    .line 652
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/SwipeNext;->parseMediaId(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/high16 v10, -0x8000000000000000L

    cmp-long v6, v8, v10

    if-eqz v6, :cond_98

    cmp-long v4, v8, v4

    if-nez v4, :cond_98

    return v1

    .line 656
    :cond_98
    sget-object v4, Laurabuyfix/SwipeNext;->fT94Meta:Ljava/lang/reflect/Field;

    if-eqz v4, :cond_101

    sget-object v5, Laurabuyfix/SwipeNext;->fMetaTitle:Ljava/lang/reflect/Field;

    if-eqz v5, :cond_101

    sget-object v5, Laurabuyfix/SwipeNext;->fNk6Title:Ljava/lang/reflect/Field;

    if-eqz v5, :cond_101

    .line 657
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_101

    .line 659
    sget-object v4, Laurabuyfix/SwipeNext;->fMetaTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 660
    sget-object v5, Laurabuyfix/SwipeNext;->fNk6Title:Ljava/lang/reflect/Field;

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v4, :cond_101

    if-eqz v5, :cond_101

    .line 662
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/SwipeNext;->normStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/SwipeNext;->normStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_101

    .line 663
    sget-object v4, Laurabuyfix/SwipeNext;->fMetaArtist:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 664
    sget-object v4, Laurabuyfix/SwipeNext;->fNk6Artist:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz v2, :cond_100

    if-eqz p0, :cond_100

    .line 665
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_100

    .line 666
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/SwipeNext;->normStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/SwipeNext;->normStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_fe
    .catchall {:try_start_60 .. :try_end_fe} :catchall_106

    if-eqz p0, :cond_101

    :cond_100
    return v1

    :cond_101
    return v0

    :cond_102
    if-lez v6, :cond_10a

    return v0

    :catchall_105
    move-object v7, v2

    :catchall_106
    move-object v2, v3

    goto :goto_109

    :catchall_108
    move-object v7, v2

    :goto_109
    move-object v3, v2

    :cond_10a
    move-object v2, v7

    :cond_10b
    if-eqz v3, :cond_12d

    if-eqz v2, :cond_12d

    .line 686
    :try_start_10f
    sget-object p0, Laurabuyfix/SwipeNext;->sLastNextQueueSig:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12d

    sget-object p0, Laurabuyfix/SwipeNext;->sLastNextKey:Ljava/lang/String;

    .line 687
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12d

    .line 688
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Laurabuyfix/SwipeNext;->sLastNextAtMs:J
    :try_end_125
    .catchall {:try_start_10f .. :try_end_125} :catchall_12d

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1f40

    cmp-long p0, v2, v4

    if-gez p0, :cond_12d

    return v1

    :catchall_12d
    :cond_12d
    return v0
.end method

.method private static lerpColor(IIF)I
    .registers 8

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_d

    return p1

    :cond_d
    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v1, v0

    ushr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v1, v0

    float-to-int v0, v1

    ushr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v2, v1

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    float-to-int v1, v2

    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v3, v2

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float/2addr v2, p2

    add-float/2addr v3, v2

    float-to-int v2, v3

    and-int/lit16 p0, p0, 0xff

    int-to-float v3, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v3, p0

    float-to-int p0, v3

    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 p2, v1, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static makeCd2Proxy(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)Ljava/lang/Object;
    .registers 5

    .line 211
    sget-object v0, Laurabuyfix/SwipeNext;->clsCd2:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Laurabuyfix/SwipeNext;->clsCd2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Laurabuyfix/SwipeNext$2;

    invoke-direct {v2, p0, p1}, Laurabuyfix/SwipeNext$2;-><init>(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static newNoopProxy(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 198
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Class;

    move-result-object p0

    new-instance v1, Laurabuyfix/SwipeNext$1;

    invoke-direct {v1, p1}, Laurabuyfix/SwipeNext$1;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static normStr(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 721
    const-string p0, ""

    goto :goto_15

    :cond_5
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    :goto_15
    return-object p0
.end method

.method private static parseMediaId(Ljava/lang/String;)J
    .registers 10

    const-wide/high16 v0, -0x8000000000000000L

    if-nez p0, :cond_5

    return-wide v0

    .line 698
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 699
    const-string v7, "qq:"

    const-string v8, "kugou:"

    const-string v2, "cloud:qq:"

    const-string v3, "cloud:kugou:"

    const-string v4, "cloud:netease:"

    const-string v5, "cloud:"

    const-string v6, "local:"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1d
    const/4 v5, 0x7

    if-ge v4, v5, :cond_34

    .line 700
    aget-object v5, v2, v4

    .line 701
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_31

    .line 702
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_34

    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 707
    :cond_34
    :goto_34
    :try_start_34
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_39

    return-wide v0

    :catchall_39
    move v2, v3

    .line 712
    :goto_3a
    :try_start_3a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_4d

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_4d

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_4d
    const/4 v4, 0x4

    if-lt v2, v4, :cond_58

    .line 713
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_58
    .catchall {:try_start_3a .. :try_end_58} :catchall_58

    :catchall_58
    :cond_58
    return-wide v0
.end method

.method private static pillWidth(Laurabuyfix/SwipeNext$Holder;)F
    .registers 3

    .line 546
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {p0, v1}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 547
    sget-object v0, Laurabuyfix/SwipeNext;->sPaintText:Landroid/graphics/Paint;

    const-string v1, "\u4e0b\u4e00\u9996\u64ad\u653e"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    .line 549
    invoke-virtual {p0, v1}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v1

    invoke-static {p0, v0}, Laurabuyfix/SwipeNext;->groupWidth(Laurabuyfix/SwipeNext$Holder;F)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result p0

    add-float/2addr v1, p0

    return v1
.end method

.method private static playNext(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    if-eqz p0, :cond_a5

    if-nez p1, :cond_6

    goto/16 :goto_a5

    .line 727
    :cond_6
    :try_start_6
    invoke-static {p0}, Laurabuyfix/SwipeNext;->isAlreadyNext(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 730
    const-string p0, "\u5df2\u662f\u4e0b\u4e00\u9996"

    invoke-static {p1, p0}, Laurabuyfix/SwipeNext;->showLimitedToast(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    .line 734
    :cond_12
    sget-object v0, Laurabuyfix/SwipeNext;->clsXk6:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 735
    sget-object v1, Laurabuyfix/SwipeNext;->fXk6J:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 736
    sget-object v1, Laurabuyfix/SwipeNext;->fXk6K:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 737
    sget-object v1, Laurabuyfix/SwipeNext;->fXk6L:Ljava/lang/reflect/Field;

    sget-object v2, Laurabuyfix/SwipeNext;->sNoopLc2:Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 738
    sget-object v1, Laurabuyfix/SwipeNext;->mXk6A:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_42
    .catchall {:try_start_6 .. :try_end_42} :catchall_a5

    .line 742
    :try_start_42
    sget-object v0, Laurabuyfix/SwipeNext;->fNk6Id:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_a0

    .line 743
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/SwipeNext;->sLastNextKey:Ljava/lang/String;

    .line 744
    sget-object p0, Laurabuyfix/SwipeNext;->fSvcH0:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_9a

    .line 745
    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_61

    .line 746
    sget-object v0, Laurabuyfix/SwipeNext;->fSvcU:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_62

    :cond_61
    move-object p0, v2

    :goto_62
    if-eqz p0, :cond_9a

    .line 747
    sget-object v0, Laurabuyfix/SwipeNext;->mY12Idx:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_9a

    sget-object v1, Laurabuyfix/SwipeNext;->mY12Count:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_9a

    .line 748
    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 749
    sget-object v1, Laurabuyfix/SwipeNext;->mY12Count:Ljava/lang/reflect/Method;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 751
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/SwipeNext;->sLastNextQueueSig:Ljava/lang/String;

    .line 754
    :cond_9a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/SwipeNext;->sLastNextAtMs:J
    :try_end_a0
    .catchall {:try_start_42 .. :try_end_a0} :catchall_a0

    .line 759
    :catchall_a0
    :cond_a0
    :try_start_a0
    const-string p0, "\u5df2\u8bbe\u4e3a\u4e0b\u4e00\u9996\u64ad\u653e"

    invoke-static {p1, p0}, Laurabuyfix/SwipeNext;->showLimitedToast(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_a5
    .catchall {:try_start_a0 .. :try_end_a5} :catchall_a5

    :catchall_a5
    :cond_a5
    :goto_a5
    return-void
.end method

.method private static showLimitedToast(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 8

    .line 580
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 581
    sget-wide v2, Laurabuyfix/SwipeNext;->sLastToastMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x640

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 582
    :cond_f
    sput-wide v0, Laurabuyfix/SwipeNext;->sLastToastMs:J

    .line 584
    :try_start_11
    sget-object v0, Laurabuyfix/SwipeNext;->fV50App:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    .line 585
    :goto_1b
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_24

    .line 586
    check-cast p0, Landroid/content/Context;

    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_11 .. :try_end_24} :catchall_24

    :catchall_24
    :cond_24
    return-void
.end method

.method private static startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V
    .registers 14

    const/high16 v0, 0x3f800000    # 1.0f

    .line 441
    :try_start_2
    invoke-static {p0}, Laurabuyfix/SwipeNext;->cancelAnim(Laurabuyfix/SwipeNext$Holder;)V

    .line 442
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    const/4 v1, 0x2

    .line 443
    new-array v1, v1, [F

    fill-array-data v1, :array_3e

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 444
    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 445
    invoke-virtual {v1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 446
    new-instance v2, Laurabuyfix/SwipeNext$7;

    move-object v3, v2

    move v4, p4

    move-object v5, p0

    move v6, p1

    move-wide v7, p2

    invoke-direct/range {v3 .. v8}, Laurabuyfix/SwipeNext$7;-><init>(ILaurabuyfix/SwipeNext$Holder;FJ)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 467
    new-instance p1, Laurabuyfix/SwipeNext$8;

    invoke-direct {p1, p4, p0}, Laurabuyfix/SwipeNext$8;-><init>(ILaurabuyfix/SwipeNext$Holder;)V

    invoke-virtual {v1, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 482
    iput-object v1, p0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    .line 483
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    goto :goto_3d

    :catchall_37
    const/4 p1, 0x0

    .line 485
    invoke-virtual {p0, p1}, Laurabuyfix/SwipeNext$Holder;->setOff(F)V

    .line 486
    iput v0, p0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    :goto_3d
    return-void

    :array_3e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static wrap(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 291
    :try_start_0
    sget-boolean v0, Laurabuyfix/SwipeNext;->sBroken:Z

    if-nez v0, :cond_2d

    if-eqz p1, :cond_2d

    if-eqz p2, :cond_2d

    if-nez p3, :cond_b

    goto :goto_2d

    .line 292
    :cond_b
    invoke-static {}, Laurabuyfix/SwipeNext;->initRefs()V

    .line 293
    sget-boolean v0, Laurabuyfix/SwipeNext;->sBroken:Z

    if-eqz v0, :cond_13

    return-object p0

    :cond_13
    const/4 v0, 0x1

    .line 295
    new-array v0, v0, [Ljava/lang/Object;

    .line 296
    new-instance v7, Laurabuyfix/SwipeNext$6;

    move-object v1, v7

    move-object v2, p3

    move-object v3, p1

    move-object v4, p2

    move-object v5, p0

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Laurabuyfix/SwipeNext$6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;)V

    const p1, 0x5a17c100

    invoke-static {p3, p1, v7}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    const/4 p1, 0x0

    .line 330
    aget-object p1, v0, p1
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2d

    if-eqz p1, :cond_2d

    move-object p0, p1

    :catchall_2d
    :cond_2d
    :goto_2d
    return-object p0
.end method
