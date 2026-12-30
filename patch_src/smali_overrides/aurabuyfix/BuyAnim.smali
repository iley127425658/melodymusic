.class public final Laurabuyfix/BuyAnim;
.super Ljava/lang/Object;
.source "BuyAnim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BuyAnim$BackCb;
    }
.end annotation


# static fields
.field private static final ANCHOR_X_RATIO:F = 0.878f

.field private static final ANCHOR_Y_RATIO:F = 0.5804f

.field private static final DEFAULT_DIM:F = 0.32f

.field private static final END_SCALE:F = 0.075f

.field private static final ENTER_DURATION_MS:J = 0x1ccL

.field private static final EXIT_DURATION_MS:J = 0x168L

.field private static final LOCK:Ljava/lang/Object;

.field private static final WEB_READY_HARD_LIMIT_MS:J = 0x1f40L

.field private static final WEB_READY_TIMEOUT_MS:J = 0x640L

.field private static backActRef:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static backActive:Z = false

.field private static backInvokedHandled:Z = false

.field private static cardRootRef:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static curAnim:Landroid/animation/ValueAnimator; = null

.field private static curP:F = 0.0f

.field private static curRadiusScreen:F = 0.0f

.field private static dimMaxVal:F = 0.32f

.field private static dimView:Landroid/view/View; = null

.field private static dxFull:F = 0.0f

.field private static dyFull:F = 0.0f

.field private static enterStarted:Z = false

.field private static fh:Ljava/lang/reflect/Field; = null

.field private static fi:Ljava/lang/reflect/Field; = null

.field private static finishingNow:Z = false

.field private static fj:Ljava/lang/reflect/Field; = null

.field private static fk:Ljava/lang/reflect/Field; = null

.field private static fl:Ljava/lang/reflect/Field; = null

.field private static geoH:F = 0.0f

.field private static geoRootRef:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static geoW:F = 0.0f

.field private static lastCaptureMs:J = 0x0L

.field private static lastRawX:F = -1.0f

.field private static lastRawY:F = -1.0f

.field private static mt:Ljava/lang/reflect/Method; = null

.field private static mx:Ljava/lang/reflect/Method; = null

.field private static playToken:I = 0x0

.field private static refInit:Z = false

.field private static registeredCallback:Landroid/window/OnBackInvokedCallback; = null

.field private static registeredDispatcher:Landroid/window/OnBackInvokedDispatcher; = null

.field private static speedVal:F = 1.0f

.field private static webRevealed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()F
    .locals 1

    .line 40
    sget v0, Laurabuyfix/BuyAnim;->curP:F

    return v0
.end method

.method static synthetic access$100(Landroid/view/View;FZ)V
    .locals 0

    .line 40
    invoke-static {p0, p1, p2}, Laurabuyfix/BuyAnim;->applyProgress(Landroid/view/View;FZ)V

    return-void
.end method

.method static synthetic access$1000()Ljava/lang/Object;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1100()V
    .locals 0

    .line 40
    invoke-static {}, Laurabuyfix/BuyAnim;->stopAnim()V

    return-void
.end method

.method static synthetic access$1200(Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->computeGeometry(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-static {p0, p1}, Laurabuyfix/BuyAnim;->prepareWindowAndOverlay(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/view/View;)Landroid/webkit/WebView;
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->findWebView(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500()Landroid/view/View;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$1600(Landroid/app/Activity;)V
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1700(Landroid/app/Activity;)V
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNow(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1800()Z
    .locals 1

    .line 40
    sget-boolean v0, Laurabuyfix/BuyAnim;->backActive:Z

    return v0
.end method

.method static synthetic access$1802(Z)Z
    .locals 0

    .line 40
    sput-boolean p0, Laurabuyfix/BuyAnim;->backActive:Z

    return p0
.end method

.method static synthetic access$1900()Z
    .locals 1

    .line 40
    sget-boolean v0, Laurabuyfix/BuyAnim;->backInvokedHandled:Z

    return v0
.end method

.method static synthetic access$1902(Z)Z
    .locals 0

    .line 40
    sput-boolean p0, Laurabuyfix/BuyAnim;->backInvokedHandled:Z

    return p0
.end method

.method static synthetic access$200()Landroid/animation/ValueAnimator;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/BuyAnim;->curAnim:Landroid/animation/ValueAnimator;

    return-object v0
.end method

.method static synthetic access$2000()F
    .locals 1

    .line 40
    sget v0, Laurabuyfix/BuyAnim;->speedVal:F

    return v0
.end method

.method static synthetic access$202(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 40
    sput-object p0, Laurabuyfix/BuyAnim;->curAnim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$2100(Landroid/content/Context;F)V
    .locals 0

    .line 40
    invoke-static {p0, p1}, Laurabuyfix/BuyAnim;->refreshSettings(Landroid/content/Context;F)V

    return-void
.end method

.method static synthetic access$2200(Landroid/content/Context;)Z
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->predictiveEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Landroid/content/Context;)Z
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->seamlessEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Landroid/content/Context;)F
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->maxProgressSetting(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 40
    invoke-static/range {p0 .. p7}, Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Landroid/app/Activity;Landroid/view/View;J)V
    .locals 0

    .line 40
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/BuyAnim;->completeBack(Landroid/app/Activity;Landroid/view/View;J)V

    return-void
.end method

.method static synthetic access$300(Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-static {p0}, Laurabuyfix/BuyAnim;->resetCardFull(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$400()I
    .locals 1

    .line 40
    sget v0, Laurabuyfix/BuyAnim;->playToken:I

    return v0
.end method

.method static synthetic access$500()Z
    .locals 1

    .line 40
    sget-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    return v0
.end method

.method static synthetic access$600(Landroid/webkit/WebView;I)V
    .locals 0

    .line 40
    invoke-static {p0, p1}, Laurabuyfix/BuyAnim;->revealWeb(Landroid/webkit/WebView;I)V

    return-void
.end method

.method static synthetic access$700()Z
    .locals 1

    .line 40
    sget-boolean v0, Laurabuyfix/BuyAnim;->enterStarted:Z

    return v0
.end method

.method static synthetic access$702(Z)Z
    .locals 0

    .line 40
    sput-boolean p0, Laurabuyfix/BuyAnim;->enterStarted:Z

    return p0
.end method

.method static synthetic access$800(ILandroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-static {p0, p1, p2}, Laurabuyfix/BuyAnim;->startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$900(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V
    .locals 0

    .line 40
    invoke-static/range {p0 .. p5}, Laurabuyfix/BuyAnim;->pollWebReady(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V

    return-void
.end method

.method private static animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    .line 330
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 331
    invoke-virtual {p1, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    if-eqz p5, :cond_0

    .line 332
    invoke-virtual {p1, p5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 333
    :cond_0
    new-instance p2, Laurabuyfix/BuyAnim$2;

    invoke-direct {p2, p0, p6}, Laurabuyfix/BuyAnim$2;-><init>(Landroid/view/View;Z)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 341
    new-instance p0, Laurabuyfix/BuyAnim$3;

    invoke-direct {p0, p7}, Laurabuyfix/BuyAnim$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 353
    sput-object p1, Laurabuyfix/BuyAnim;->curAnim:Landroid/animation/ValueAnimator;

    .line 354
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-object p1
.end method

.method private static applyProgress(Landroid/view/View;FZ)V
    .locals 5

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 281
    :try_start_0
    invoke-static {p1, v0, v1}, Laurabuyfix/BuyAnim;->clamp(FFF)F

    move-result p1

    .line 282
    sput p1, Laurabuyfix/BuyAnim;->curP:F

    const v2, 0x3f6ccccd    # 0.925f

    mul-float/2addr v2, p1

    sub-float v2, v1, v2

    .line 284
    sget v3, Laurabuyfix/BuyAnim;->geoW:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0, v3}, Landroid/view/View;->setPivotX(F)V

    .line 285
    sget v3, Laurabuyfix/BuyAnim;->geoH:F

    div-float/2addr v3, v4

    invoke-virtual {p0, v3}, Landroid/view/View;->setPivotY(F)V

    .line 286
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 287
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleY(F)V

    .line 288
    sget v2, Laurabuyfix/BuyAnim;->dxFull:F

    mul-float/2addr v2, p1

    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 289
    sget v2, Laurabuyfix/BuyAnim;->dyFull:F

    mul-float/2addr v2, p1

    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 291
    sget v2, Laurabuyfix/BuyAnim;->geoW:F

    sget v3, Laurabuyfix/BuyAnim;->geoH:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, p1

    div-float/2addr v2, v4

    sput v2, Laurabuyfix/BuyAnim;->curRadiusScreen:F

    const v2, 0x3b03126f    # 0.002f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 293
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z

    move-result v3

    if-eq v3, v2, :cond_1

    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 294
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    if-eqz p2, :cond_2

    :goto_1
    move p2, v1

    goto :goto_2

    :cond_2
    const p2, 0x3f5c28f6    # 0.86f

    cmpg-float p2, p1, p2

    if-gtz p2, :cond_3

    goto :goto_1

    :cond_3
    sub-float p2, v1, p1

    const v2, 0x3e0f5c29    # 0.14f

    div-float/2addr p2, v2

    .line 300
    invoke-static {p2, v0, v1}, Laurabuyfix/BuyAnim;->clamp(FFF)F

    move-result p2

    .line 302
    :goto_2
    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    .line 304
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    if-eqz p0, :cond_4

    sget p2, Laurabuyfix/BuyAnim;->dimMaxVal:F

    sub-float/2addr v1, p1

    mul-float/2addr p2, v1

    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method public static captureBehind(Landroid/app/Activity;Landroid/view/MotionEvent;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 190
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/Bridge;->appContext:Landroid/content/Context;

    :cond_0
    if-eqz p1, :cond_1

    .line 191
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    if-nez p0, :cond_1

    .line 192
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Laurabuyfix/BuyAnim;->lastCaptureMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private static clamp(FFF)F
    .locals 1

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static completeBack(Landroid/app/Activity;Landroid/view/View;J)V
    .locals 2

    if-eqz p0, :cond_4

    .line 553
    :try_start_0
    sget-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 554
    :cond_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->seamlessEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 555
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    .line 558
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    return-void

    .line 559
    :cond_2
    sget v0, Laurabuyfix/BuyAnim;->curP:F

    const v1, 0x3f7ae148    # 0.98f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_3

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 p3, 0x0

    .line 561
    invoke-static {p1, p2, p3}, Laurabuyfix/BuyAnim;->applyProgress(Landroid/view/View;FZ)V

    .line 562
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    return-void

    .line 565
    :cond_3
    invoke-static {p0, p1, v0, p2, p3}, Laurabuyfix/BuyAnim;->makeCompleteAnim(Landroid/app/Activity;Landroid/view/View;FJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 567
    :catchall_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNow(Landroid/app/Activity;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private static computeGeometry(Landroid/view/View;)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    .line 255
    :cond_0
    sget-object v0, Laurabuyfix/BuyAnim;->geoRootRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    sget v0, Laurabuyfix/BuyAnim;->geoW:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    sget v0, Laurabuyfix/BuyAnim;->geoH:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    return-void

    .line 256
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 258
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 259
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    if-eqz v2, :cond_3

    .line 260
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_2

    :cond_3
    move v2, v3

    :goto_2
    if-lez v0, :cond_4

    if-gtz v1, :cond_5

    :cond_4
    move v1, v2

    move v0, v4

    :cond_5
    if-lez v0, :cond_6

    if-lez v1, :cond_6

    if-lez v4, :cond_6

    if-gtz v2, :cond_a

    .line 263
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    if-gtz v0, :cond_7

    .line 264
    iget v0, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_7
    if-gtz v1, :cond_8

    .line 265
    iget v1, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    :cond_8
    if-gtz v4, :cond_9

    .line 266
    iget v4, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_9
    if-gtz v2, :cond_a

    .line 267
    iget v2, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    :cond_a
    const/4 v5, 0x2

    new-array v5, v5, [I

    .line 270
    :try_start_1
    invoke-virtual {p0, v5}, Landroid/view/View;->getLocationOnScreen([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    int-to-float v0, v0

    .line 271
    sput v0, Laurabuyfix/BuyAnim;->geoW:F

    int-to-float v1, v1

    sput v1, Laurabuyfix/BuyAnim;->geoH:F

    const v6, 0x3f60c49c    # 0.878f

    int-to-float v4, v4

    mul-float/2addr v4, v6

    aget v3, v5, v3

    int-to-float v3, v3

    sub-float/2addr v4, v3

    const v3, 0x3f149518    # 0.5804f

    int-to-float v2, v2

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v5, v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float/2addr v4, v0

    .line 274
    sput v4, Laurabuyfix/BuyAnim;->dxFull:F

    div-float/2addr v1, v3

    sub-float/2addr v2, v1

    .line 275
    sput v2, Laurabuyfix/BuyAnim;->dyFull:F

    .line 276
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/BuyAnim;->geoRootRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static dp(Landroid/content/Context;F)F
    .locals 0

    .line 174
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static findWebView(Landroid/view/View;)Landroid/webkit/WebView;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 362
    :cond_0
    instance-of v1, p0, Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/webkit/WebView;

    return-object p0

    .line 363
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 364
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 365
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 366
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/BuyAnim;->findWebView(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private static finishNow(Landroid/app/Activity;)V
    .locals 1

    .line 521
    sget-object v0, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static finishNowLocked(Landroid/app/Activity;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    .line 526
    :cond_0
    sget-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 527
    sput-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    const/4 v1, 0x0

    .line 528
    sput-boolean v1, Laurabuyfix/BuyAnim;->backActive:Z

    .line 529
    sget v2, Laurabuyfix/BuyAnim;->playToken:I

    add-int/2addr v2, v0

    sput v2, Laurabuyfix/BuyAnim;->playToken:I

    .line 530
    invoke-static {}, Laurabuyfix/BuyAnim;->stopAnim()V

    .line 531
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyAnim;->unregisterBackCallback()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 533
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    if-eqz v2, :cond_2

    :try_start_2
    const-string v3, "exiting"

    .line 536
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 537
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 538
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_2

    invoke-virtual {v3, p0, v0}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 541
    :catch_0
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 545
    :catchall_1
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 546
    :catchall_2
    :try_start_5
    invoke-virtual {p0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    return-void
.end method

.method private static initReflection(Landroid/content/Context;)V
    .locals 5

    .line 86
    sget-boolean v0, Laurabuyfix/BuyAnim;->refInit:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 87
    sput-boolean v0, Laurabuyfix/BuyAnim;->refInit:Z

    .line 89
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 91
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "x"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    .line 92
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "t"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    .line 95
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 97
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 98
    sput-object v0, Laurabuyfix/BuyAnim;->mx:Ljava/lang/reflect/Method;

    sput-object v1, Laurabuyfix/BuyAnim;->mt:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    const-string v0, "j"

    .line 99
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyAnim;->fj:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    const-string v0, "k"

    .line 100
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyAnim;->fk:Ljava/lang/reflect/Field;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :try_start_3
    const-string v0, "l"

    .line 101
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyAnim;->fl:Ljava/lang/reflect/Field;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    :try_start_4
    const-string v0, "h"

    .line 102
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyAnim;->fh:Ljava/lang/reflect/Field;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    :try_start_5
    const-string v0, "i"

    .line 103
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Laurabuyfix/BuyAnim;->fi:Ljava/lang/reflect/Field;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_1

    :catchall_4
    const/4 p0, 0x0

    .line 107
    sput-object p0, Laurabuyfix/BuyAnim;->mx:Ljava/lang/reflect/Method;

    sput-object p0, Laurabuyfix/BuyAnim;->mt:Ljava/lang/reflect/Method;

    :catchall_5
    :cond_2
    :goto_1
    return-void
.end method

.method public static installBackHandler(Landroid/app/Activity;)V
    .locals 5

    if-eqz p0, :cond_4

    const/4 v0, 0x0

    .line 700
    :try_start_0
    sget-object v1, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 701
    :try_start_1
    sget-object v2, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    if-eqz v2, :cond_0

    sget-object v2, Laurabuyfix/BuyAnim;->backActRef:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_0

    monitor-exit v1

    return-void

    .line 702
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->unregisterBackCallback()V

    .line 703
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Laurabuyfix/BuyAnim;->backActRef:Ljava/lang/ref/WeakReference;

    const v2, 0x1020002

    .line 704
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 705
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 706
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 707
    :cond_2
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Laurabuyfix/BuyAnim;->cardRootRef:Ljava/lang/ref/WeakReference;

    .line 708
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v3

    .line 709
    invoke-static {p0}, Laurabuyfix/BuyAnim;->seamlessEnabled(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 710
    new-instance v2, Laurabuyfix/BuyAnim$9;

    invoke-direct {v2, p0}, Laurabuyfix/BuyAnim$9;-><init>(Landroid/app/Activity;)V

    .line 715
    invoke-interface {v3, v0, v2}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 716
    sput-object v2, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    .line 717
    sput-object v3, Laurabuyfix/BuyAnim;->registeredDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 718
    monitor-exit v1

    return-void

    .line 720
    :cond_3
    sput-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    .line 721
    sput-boolean v0, Laurabuyfix/BuyAnim;->backActive:Z

    .line 722
    sput-boolean v0, Laurabuyfix/BuyAnim;->backInvokedHandled:Z

    .line 723
    new-instance v4, Laurabuyfix/BuyAnim$BackCb;

    invoke-direct {v4, p0, v2}, Laurabuyfix/BuyAnim$BackCb;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    .line 724
    invoke-interface {v3, v0, v4}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 725
    sput-object v4, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    .line 726
    sput-object v3, Laurabuyfix/BuyAnim;->registeredDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 727
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 731
    :catchall_1
    :try_start_3
    new-instance v1, Laurabuyfix/BuyAnim$10;

    invoke-direct {v1, p0}, Laurabuyfix/BuyAnim$10;-><init>(Landroid/app/Activity;)V

    .line 736
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    .line 737
    invoke-interface {p0, v0, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 738
    sput-object v1, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    .line 739
    sput-object p0, Laurabuyfix/BuyAnim;->registeredDispatcher:Landroid/window/OnBackInvokedDispatcher;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    :cond_4
    :goto_1
    return-void
.end method

.method private static makeCompleteAnim(Landroid/app/Activity;Landroid/view/View;FJ)V
    .locals 8

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    const-wide/16 v3, 0x78

    .line 572
    invoke-static {p3, p4, v0, v3, v4}, Laurabuyfix/ReportUi;->remainMs(JFJ)J

    move-result-wide p3

    long-to-float p3, p3

    const p4, 0x3e99999a    # 0.3f

    sget v0, Laurabuyfix/BuyAnim;->speedVal:F

    invoke-static {p4, v0}, Ljava/lang/Math;->max(FF)F

    move-result p4

    div-float/2addr p3, p4

    float-to-long p3, p3

    const-wide/16 v0, 0x50

    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    sget-object v5, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    const/4 v6, 0x0

    new-instance v7, Laurabuyfix/BuyAnim$8;

    invoke-direct {v7, p0}, Laurabuyfix/BuyAnim$8;-><init>(Landroid/app/Activity;)V

    move-object v0, p1

    move v1, p2

    invoke-static/range {v0 .. v7}, Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;

    return-void
.end method

.method private static maxProgressSetting(Landroid/content/Context;)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 141
    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 142
    sget-object v1, Laurabuyfix/BuyAnim;->fi:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_2

    .line 143
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    :cond_0
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_2

    const v1, 0x3f866666    # 1.05f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    return p0

    :catchall_0
    :cond_2
    :goto_0
    return v0
.end method

.method public static playIn(Landroid/app/Activity;Landroid/view/View;FF)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 450
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    sput-object p3, Laurabuyfix/Bridge;->appContext:Landroid/content/Context;

    .line 451
    invoke-static {p0, p2}, Laurabuyfix/BuyAnim;->refreshSettings(Landroid/content/Context;F)V

    .line 452
    sget-object p2, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 453
    :try_start_1
    sget p3, Laurabuyfix/BuyAnim;->playToken:I

    add-int/lit8 p3, p3, 0x1

    sput p3, Laurabuyfix/BuyAnim;->playToken:I

    const/4 v0, 0x0

    .line 454
    sput-boolean v0, Laurabuyfix/BuyAnim;->enterStarted:Z

    .line 455
    sput-boolean v0, Laurabuyfix/BuyAnim;->webRevealed:Z

    .line 456
    sput-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    .line 457
    sput-boolean v0, Laurabuyfix/BuyAnim;->backActive:Z

    .line 458
    sput-boolean v0, Laurabuyfix/BuyAnim;->backInvokedHandled:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 459
    sput v0, Laurabuyfix/BuyAnim;->curP:F

    const/4 v0, 0x0

    .line 460
    sput-object v0, Laurabuyfix/BuyAnim;->geoRootRef:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    .line 461
    sput v0, Laurabuyfix/BuyAnim;->geoW:F

    sput v0, Laurabuyfix/BuyAnim;->geoH:F

    .line 462
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 465
    :try_start_2
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 466
    new-instance p2, Laurabuyfix/BuyAnim$6;

    invoke-direct {p2, p3, p1, p0}, Laurabuyfix/BuyAnim$6;-><init>(ILandroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 462
    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 487
    :catchall_1
    invoke-static {p1}, Laurabuyfix/BuyAnim;->resetCardFull(Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static playOutAndFinish(Landroid/app/Activity;Landroid/view/View;FF)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    .line 494
    :cond_0
    :try_start_0
    sget-object p3, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    monitor-enter p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 495
    :try_start_1
    sget-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    if-eqz v0, :cond_1

    monitor-exit p3

    return-void

    .line 496
    :cond_1
    sget v0, Laurabuyfix/BuyAnim;->playToken:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Laurabuyfix/BuyAnim;->playToken:I

    if-eqz p1, :cond_4

    .line 497
    invoke-static {p0}, Laurabuyfix/BuyAnim;->seamlessEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 498
    :cond_2
    invoke-static {p0, p2}, Laurabuyfix/BuyAnim;->refreshSettings(Landroid/content/Context;F)V

    .line 499
    invoke-static {}, Laurabuyfix/BuyAnim;->stopAnim()V

    .line 500
    invoke-static {p0, p1}, Laurabuyfix/BuyAnim;->prepareWindowAndOverlay(Landroid/app/Activity;Landroid/view/View;)V

    .line 501
    invoke-static {p1}, Laurabuyfix/BuyAnim;->computeGeometry(Landroid/view/View;)V

    .line 502
    sget v2, Laurabuyfix/BuyAnim;->curP:F

    const p2, 0x3f7eb852    # 0.995f

    cmpl-float p2, v2, p2

    if-ltz p2, :cond_3

    .line 503
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    monitor-exit p3

    return-void

    :cond_3
    const/4 p2, 0x0

    .line 504
    invoke-static {p1, v2, p2}, Laurabuyfix/BuyAnim;->applyProgress(Landroid/view/View;FZ)V

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, v2

    const-wide/16 v0, 0x96

    const-wide/16 v3, 0x168

    .line 505
    invoke-static {v3, v4, p2, v0, v1}, Laurabuyfix/ReportUi;->remainMs(JFJ)J

    move-result-wide v0

    long-to-float p2, v0

    .line 506
    sget v0, Laurabuyfix/BuyAnim;->speedVal:F

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p2, v0

    float-to-long v0, p2

    const/high16 v3, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x78

    .line 507
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sget-object v6, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    const/4 v7, 0x0

    new-instance v8, Laurabuyfix/BuyAnim$7;

    invoke-direct {v8, p1, p0}, Laurabuyfix/BuyAnim$7;-><init>(Landroid/view/View;Landroid/app/Activity;)V

    move-object v1, p1

    invoke-static/range {v1 .. v8}, Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;

    .line 514
    monitor-exit p3

    goto :goto_1

    .line 497
    :cond_4
    :goto_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNowLocked(Landroid/app/Activity;)V

    monitor-exit p3

    return-void

    :catchall_0
    move-exception p1

    .line 514
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 516
    :catchall_1
    invoke-static {p0}, Laurabuyfix/BuyAnim;->finishNow(Landroid/app/Activity;)V

    :goto_1
    return-void
.end method

.method private static pollWebReady(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V
    .locals 14

    move v9, p0

    move-object/from16 v10, p3

    .line 404
    sget v0, Laurabuyfix/BuyAnim;->playToken:I

    if-ne v9, v0, :cond_5

    sget-boolean v0, Laurabuyfix/BuyAnim;->finishingNow:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 405
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long v5, v0, p4

    const/4 v11, 0x1

    if-nez v10, :cond_2

    .line 407
    sget-boolean v0, Laurabuyfix/BuyAnim;->enterStarted:Z

    if-nez v0, :cond_1

    sput-boolean v11, Laurabuyfix/BuyAnim;->enterStarted:Z

    invoke-static/range {p0 .. p2}, Laurabuyfix/BuyAnim;->startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V

    :cond_1
    return-void

    :cond_2
    const-wide/16 v0, 0x1f40

    cmp-long v0, v5, v0

    if-lez v0, :cond_4

    .line 411
    invoke-static {v10, p0}, Laurabuyfix/BuyAnim;->revealWeb(Landroid/webkit/WebView;I)V

    .line 412
    sget-boolean v0, Laurabuyfix/BuyAnim;->enterStarted:Z

    if-nez v0, :cond_3

    sput-boolean v11, Laurabuyfix/BuyAnim;->enterStarted:Z

    invoke-static/range {p0 .. p2}, Laurabuyfix/BuyAnim;->startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    :try_start_0
    const-string v12, "(function(){try{return document.getElementById(\'rf\')?1:0}catch(e){return 0}})()"

    .line 416
    new-instance v13, Laurabuyfix/BuyAnim$5;

    move-object v0, v13

    move v1, p0

    move-object/from16 v2, p3

    move-object v3, p1

    move-object/from16 v4, p2

    move-wide/from16 v7, p4

    invoke-direct/range {v0 .. v8}, Laurabuyfix/BuyAnim$5;-><init>(ILandroid/webkit/WebView;Landroid/app/Activity;Landroid/view/View;JJ)V

    invoke-virtual {v10, v12, v13}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 441
    :catchall_0
    invoke-static {v10, p0}, Laurabuyfix/BuyAnim;->revealWeb(Landroid/webkit/WebView;I)V

    .line 442
    sget-boolean v0, Laurabuyfix/BuyAnim;->enterStarted:Z

    if-nez v0, :cond_5

    sput-boolean v11, Laurabuyfix/BuyAnim;->enterStarted:Z

    invoke-static/range {p0 .. p2}, Laurabuyfix/BuyAnim;->startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V

    :cond_5
    :goto_0
    return-void
.end method

.method private static predictiveEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 133
    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 134
    sget-object v0, Laurabuyfix/BuyAnim;->fh:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static prepareWindowAndOverlay(Landroid/app/Activity;Landroid/view/View;)V
    .locals 7

    .line 201
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    .line 202
    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 203
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x2

    .line 204
    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    const/4 v3, 0x0

    .line 205
    invoke-virtual {v0, v3}, Landroid/view/Window;->setDimAmount(F)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 207
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    .line 208
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    if-nez v3, :cond_1

    const v3, 0x1020002

    .line 210
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    :cond_1
    if-eqz v3, :cond_5

    .line 213
    sget-object v4, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    const/4 v5, -0x1

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eq v4, v3, :cond_2

    goto :goto_1

    .line 226
    :cond_2
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 227
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 214
    :cond_3
    :goto_1
    sget-object v4, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    .line 215
    :try_start_0
    sget-object v4, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    sget-object v6, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :catchall_0
    :cond_4
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v4, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    .line 218
    invoke-virtual {v4, v1}, Landroid/view/View;->setClickable(Z)V

    .line 219
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 220
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    const/high16 v4, -0x1000000

    invoke-virtual {p0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 221
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    sget v4, Laurabuyfix/BuyAnim;->dimMaxVal:F

    invoke-virtual {p0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 222
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 224
    sget-object v4, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    invoke-virtual {v3, v4, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 230
    :goto_2
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    sget v1, Laurabuyfix/BuyAnim;->dimMaxVal:F

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Laurabuyfix/BuyAnim;->curP:F

    sub-float/2addr v3, v4

    mul-float/2addr v1, v3

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_5
    if-eqz p1, :cond_6

    .line 234
    new-instance p0, Laurabuyfix/BuyAnim$1;

    invoke-direct {p0}, Laurabuyfix/BuyAnim$1;-><init>()V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 249
    invoke-virtual {p1, v2, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_6
    return-void
.end method

.method private static readLoh(Landroid/content/Context;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    .line 113
    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->initReflection(Landroid/content/Context;)V

    .line 114
    sget-object v1, Laurabuyfix/BuyAnim;->mx:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    sget-object v1, Laurabuyfix/BuyAnim;->mt:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 116
    sget-object v1, Laurabuyfix/BuyAnim;->mx:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 117
    :cond_1
    sget-object v1, Laurabuyfix/BuyAnim;->mt:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static recordTouch(Landroid/view/MotionEvent;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 181
    :try_start_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 182
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sput v0, Laurabuyfix/BuyAnim;->lastRawX:F

    .line 183
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    sput p0, Laurabuyfix/BuyAnim;->lastRawY:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static refreshSettings(Landroid/content/Context;F)V
    .locals 5

    const/high16 v0, 0x40800000    # 4.0f

    const v1, 0x3e99999a    # 0.3f

    const v2, 0x3d4ccccd    # 0.05f

    .line 154
    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 156
    sget-object v3, Laurabuyfix/BuyAnim;->fl:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_0

    .line 157
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_0

    const v4, 0x3f4ccccd    # 0.8f

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_0

    .line 158
    sput v3, Laurabuyfix/BuyAnim;->dimMaxVal:F

    .line 160
    :cond_0
    sget-object v3, Laurabuyfix/BuyAnim;->fk:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_1

    .line 161
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    cmpl-float v3, p0, v2

    if-lez v3, :cond_1

    .line 162
    invoke-static {p0, v1, v0}, Laurabuyfix/BuyAnim;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/BuyAnim;->speedVal:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    cmpl-float p0, p1, v2

    if-lez p0, :cond_2

    .line 166
    invoke-static {p1, v1, v0}, Laurabuyfix/BuyAnim;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/BuyAnim;->speedVal:F

    :cond_2
    return-void
.end method

.method private static resetCardFull(Landroid/view/View;)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 310
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    const/4 v1, 0x0

    .line 311
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 312
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    .line 313
    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 314
    sput v1, Laurabuyfix/BuyAnim;->curRadiusScreen:F

    .line 315
    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    .line 316
    sget-object p0, Laurabuyfix/BuyAnim;->dimView:Landroid/view/View;

    if-eqz p0, :cond_0

    sget v0, Laurabuyfix/BuyAnim;->dimMaxVal:F

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 317
    :cond_0
    sput v1, Laurabuyfix/BuyAnim;->curP:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static revealWeb(Landroid/webkit/WebView;I)V
    .locals 3

    if-eqz p0, :cond_1

    .line 374
    sget-boolean v0, Laurabuyfix/BuyAnim;->webRevealed:Z

    if-nez v0, :cond_1

    sget v0, Laurabuyfix/BuyAnim;->playToken:I

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 375
    sput-boolean p1, Laurabuyfix/BuyAnim;->webRevealed:Z

    const/high16 p1, 0x3f800000    # 1.0f

    .line 377
    :try_start_0
    invoke-virtual {p0}, Landroid/webkit/WebView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    .line 378
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 379
    invoke-virtual {p0}, Landroid/webkit/WebView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 381
    :catchall_0
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->setAlpha(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    :goto_0
    return-void
.end method

.method private static seamlessEnabled(Landroid/content/Context;)Z
    .locals 1

    .line 125
    :try_start_0
    invoke-static {p0}, Laurabuyfix/BuyAnim;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 126
    sget-object v0, Laurabuyfix/BuyAnim;->fj:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V
    .locals 9

    .line 386
    sget-object v0, Laurabuyfix/BuyAnim;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 387
    :try_start_0
    sget v1, Laurabuyfix/BuyAnim;->playToken:I

    if-ne p0, v1, :cond_1

    sget-boolean p0, Laurabuyfix/BuyAnim;->finishingNow:Z

    if-eqz p0, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->stopAnim()V

    .line 389
    invoke-static {p2}, Laurabuyfix/BuyAnim;->computeGeometry(Landroid/view/View;)V

    .line 390
    invoke-static {p1, p2}, Laurabuyfix/BuyAnim;->prepareWindowAndOverlay(Landroid/app/Activity;Landroid/view/View;)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 391
    sput p0, Laurabuyfix/BuyAnim;->curP:F

    const/4 p1, 0x1

    .line 392
    invoke-static {p2, p0, p1}, Laurabuyfix/BuyAnim;->applyProgress(Landroid/view/View;FZ)V

    .line 393
    invoke-virtual {p2, p0}, Landroid/view/View;->setAlpha(F)V

    .line 394
    sget p0, Laurabuyfix/BuyAnim;->speedVal:F

    const p1, 0x3e99999a    # 0.3f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x43e60000    # 460.0f

    div-float/2addr p1, p0

    float-to-long p0, p1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const-wide/16 v4, 0xdc

    .line 395
    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sget-object v6, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    const/4 v7, 0x1

    new-instance v8, Laurabuyfix/BuyAnim$4;

    invoke-direct {v8, p2}, Laurabuyfix/BuyAnim$4;-><init>(Landroid/view/View;)V

    move-object v1, p2

    invoke-static/range {v1 .. v8}, Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;

    .line 399
    monitor-exit v0

    return-void

    .line 387
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 399
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static stopAnim()V
    .locals 1

    .line 322
    sget-object v0, Laurabuyfix/BuyAnim;->curAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 323
    :try_start_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 324
    sput-object v0, Laurabuyfix/BuyAnim;->curAnim:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method private static unregisterBackCallback()V
    .locals 2

    .line 689
    :try_start_0
    sget-object v0, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_0

    sget-object v1, Laurabuyfix/BuyAnim;->registeredDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v1, :cond_0

    .line 690
    invoke-interface {v1, v0}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 693
    sput-object v0, Laurabuyfix/BuyAnim;->registeredCallback:Landroid/window/OnBackInvokedCallback;

    .line 694
    sput-object v0, Laurabuyfix/BuyAnim;->registeredDispatcher:Landroid/window/OnBackInvokedDispatcher;

    return-void
.end method
