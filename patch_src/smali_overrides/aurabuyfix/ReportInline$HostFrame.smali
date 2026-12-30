.class final Laurabuyfix/ReportInline$HostFrame;
.super Landroid/widget/FrameLayout;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportInline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HostFrame"
.end annotation


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field private backRegistered:Z

.field private backToken:Landroid/window/OnBackInvokedCallback;

.field contentCreated:Z

.field contentView:Landroid/view/View;

.field ctrl:Ljava/lang/Object;

.field curH:I

.field expanded:Z

.field gestureBaseH:I

.field private final layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field final owner:Laurabuyfix/ReportInline$CardInlineBox;

.field token:I

.field final underlay:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Laurabuyfix/ReportInline$CardInlineBox;)V
    .locals 2

    .line 377
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 367
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    .line 368
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    .line 369
    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    .line 370
    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    const/4 v1, 0x0

    .line 371
    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    .line 372
    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    .line 373
    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    .line 374
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    .line 435
    new-instance v1, Laurabuyfix/ReportInline$HostFrame$2;

    invoke-direct {v1, p0}, Laurabuyfix/ReportInline$HostFrame$2;-><init>(Laurabuyfix/ReportInline$HostFrame;)V

    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 378
    iput-object p2, p0, Laurabuyfix/ReportInline$HostFrame;->owner:Laurabuyfix/ReportInline$CardInlineBox;

    const/4 p2, 0x1

    .line 379
    invoke-virtual {p0, p2}, Laurabuyfix/ReportInline$HostFrame;->setClipChildren(Z)V

    .line 380
    invoke-virtual {p0, p2}, Laurabuyfix/ReportInline$HostFrame;->setClipToPadding(Z)V

    .line 381
    new-instance p2, Laurabuyfix/ReportInline$HostFrame$1;

    invoke-direct {p2, p0, p1}, Laurabuyfix/ReportInline$HostFrame$1;-><init>(Laurabuyfix/ReportInline$HostFrame;Landroid/content/Context;)V

    iput-object p2, p0, Laurabuyfix/ReportInline$HostFrame;->underlay:Landroid/view/View;

    const/16 p1, 0x4b0

    .line 396
    invoke-virtual {p2, v0, v0, p1, p1}, Landroid/view/View;->layout(IIII)V

    .line 397
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p1 .. p1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p1}, Laurabuyfix/ReportInline$HostFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0x8

    .line 398
    invoke-virtual {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    .line 399
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p1}, Laurabuyfix/ReportInline;->access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic access$400(Laurabuyfix/ReportInline$HostFrame;)I
    .locals 0

    .line 362
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->measureFullH()I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Laurabuyfix/ReportInline$HostFrame;IJ)V
    .locals 0

    .line 362
    invoke-direct {p0, p1, p2, p3}, Laurabuyfix/ReportInline$HostFrame;->animateTo(IJ)V

    return-void
.end method

.method static synthetic access$700(Laurabuyfix/ReportInline$HostFrame;F)I
    .locals 0

    .line 362
    invoke-direct {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$900(Laurabuyfix/ReportInline$HostFrame;I)V
    .locals 0

    .line 362
    invoke-direct {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->applyHeight(I)V

    return-void
.end method

.method private animateTo(IJ)V
    .locals 8

    .line 560
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    const/4 v1, 0x1

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    .line 561
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 562
    :try_start_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 563
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    .line 565
    :cond_0
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    const/4 v2, 0x0

    if-ne v0, p1, :cond_3

    .line 567
    invoke-direct {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->applyHeight(I)V

    if-gtz p1, :cond_1

    .line 568
    iget-boolean p2, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez p2, :cond_1

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    .line 569
    invoke-virtual {p0, v2}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void

    .line 572
    :cond_3
    invoke-virtual {p0, v2}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    .line 573
    filled-new-array {v0, p1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 574
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    .line 575
    invoke-virtual {v0, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 576
    invoke-static {}, Laurabuyfix/ReportInline;->access$800()Landroid/view/animation/Interpolator;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-array v4, v1, [Z

    aput-boolean v2, v4, v2

    .line 578
    new-instance p2, Laurabuyfix/ReportInline$HostFrame$5;

    invoke-direct {p2, p0, v5}, Laurabuyfix/ReportInline$HostFrame$5;-><init>(Laurabuyfix/ReportInline$HostFrame;I)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 585
    new-instance p2, Laurabuyfix/ReportInline$HostFrame$6;

    move-object v2, p2

    move-object v3, p0

    move-object v6, v0

    move v7, p1

    invoke-direct/range {v2 .. v7}, Laurabuyfix/ReportInline$HostFrame$6;-><init>(Laurabuyfix/ReportInline$HostFrame;[ZILandroid/animation/ValueAnimator;I)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 595
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private applyHeight(I)V
    .locals 2

    const/4 v0, 0x0

    .line 487
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    .line 488
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 489
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v1, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    if-eq v0, v1, :cond_0

    .line 490
    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 491
    invoke-virtual {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 493
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->requestLayout()V

    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 0

    .line 660
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Laurabuyfix/ReportInline;->access$100(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private measureFullH()I
    .locals 4

    .line 479
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 480
    :cond_0
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->resolveWidth()I

    move-result v0

    .line 481
    iget-object v2, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 482
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 481
    invoke-virtual {v2, v0, v1}, Landroid/view/View;->measure(II)V

    .line 483
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    return p0
.end method

.method private registerBack()V
    .locals 4

    .line 626
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 628
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/ReportInline;->access$200(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 630
    :cond_1
    invoke-virtual {v1}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    .line 631
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v2, v3, :cond_2

    .line 632
    new-instance v2, Laurabuyfix/InlineBackCb;

    invoke-direct {v2, p0}, Laurabuyfix/InlineBackCb;-><init>(Laurabuyfix/ReportInline$HostFrame;)V

    iput-object v2, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    goto :goto_0

    .line 634
    :cond_2
    new-instance v2, Laurabuyfix/ReportInline$HostFrame$7;

    invoke-direct {v2, p0}, Laurabuyfix/ReportInline$HostFrame$7;-><init>(Laurabuyfix/ReportInline$HostFrame;)V

    iput-object v2, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    .line 638
    :goto_0
    iget-object v2, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v1, v0, v2}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    const/4 v1, 0x1

    .line 639
    iput-boolean v1, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    const-string v2, "AuraReportInline"

    const-string v3, "registerBack err"

    .line 641
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 642
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    const/4 v0, 0x0

    .line 643
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    :goto_1
    return-void
.end method

.method private resolveWidth()I
    .locals 3

    .line 468
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getWidth()I

    move-result v0

    .line 469
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :goto_0
    if-gtz v0, :cond_0

    .line 470
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_0

    .line 471
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 472
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_0

    :cond_0
    if-gtz v0, :cond_1

    const/high16 v0, 0x43480000    # 200.0f

    .line 474
    invoke-direct {p0, v0}, Laurabuyfix/ReportInline$HostFrame;->dp(F)I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v2, 0x42800000    # 64.0f

    invoke-direct {p0, v2}, Laurabuyfix/ReportInline$HostFrame;->dp(F)I

    move-result p0

    sub-int/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_1
    return v0
.end method

.method private unregisterBack()V
    .locals 4

    .line 648
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    if-nez v0, :cond_0

    goto :goto_0

    .line 650
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ReportInline;->access$200(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 652
    invoke-virtual {v0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    .line 653
    iget-object v3, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v3}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 656
    :catchall_0
    :cond_1
    iput-boolean v2, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    .line 657
    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    return-void

    .line 648
    :cond_2
    :goto_0
    iput-boolean v2, p0, Laurabuyfix/ReportInline$HostFrame;->backRegistered:Z

    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->backToken:Landroid/window/OnBackInvokedCallback;

    return-void
.end method


# virtual methods
.method collapse()V
    .locals 3

    .line 552
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_0

    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 553
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    .line 554
    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->owner:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-virtual {v1, v0}, Laurabuyfix/ReportInline$CardInlineBox;->onExpandStateChanged(Z)V

    .line 555
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->unregisterBack()V

    const-wide/16 v1, 0x168

    .line 556
    invoke-direct {p0, v0, v1, v2}, Laurabuyfix/ReportInline$HostFrame;->animateTo(IJ)V

    return-void
.end method

.method disposeContent()V
    .locals 2

    .line 421
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    if-eqz v0, :cond_1

    .line 423
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 424
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 425
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    invoke-virtual {p0, v0}, Laurabuyfix/ReportInline$HostFrame;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 428
    :catchall_0
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->ctrl:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/ReportUi;->disposeInlineController(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 429
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->ctrl:Ljava/lang/Object;

    .line 430
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    const/4 v0, 0x0

    .line 431
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    :cond_1
    return-void
.end method

.method ensureContent()Z
    .locals 6

    .line 498
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 499
    :cond_1
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ReportInline;->access$200(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_2

    return v2

    .line 502
    :cond_2
    :try_start_0
    iget-object v3, p0, Laurabuyfix/ReportInline$HostFrame;->underlay:Landroid/view/View;

    new-instance v4, Laurabuyfix/ReportInline$HostFrame$3;

    invoke-direct {v4, p0}, Laurabuyfix/ReportInline$HostFrame$3;-><init>(Laurabuyfix/ReportInline$HostFrame;)V

    invoke-static {v0, v3, v4}, Laurabuyfix/ReportUi;->createInlineController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V

    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->ctrl:Ljava/lang/Object;

    .line 505
    invoke-static {v0}, Laurabuyfix/ReportUi;->inlineRoot(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 507
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Laurabuyfix/ReportInline$HostFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    iput-boolean v1, p0, Laurabuyfix/ReportInline$HostFrame;->contentCreated:Z

    .line 510
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p0

    const-string v0, "AuraReportInline"

    const-string v1, "ensureContent err"

    .line 514
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    return v2
.end method

.method expand()V
    .locals 3

    .line 525
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 526
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    .line 527
    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame;->owner:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-virtual {v1, v0}, Laurabuyfix/ReportInline$CardInlineBox;->onExpandStateChanged(Z)V

    .line 528
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->ensureContent()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 529
    iput-boolean v1, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    .line 530
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame;->owner:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-virtual {p0, v1}, Laurabuyfix/ReportInline$CardInlineBox;->onExpandStateChanged(Z)V

    .line 531
    invoke-static {}, Laurabuyfix/ReportInline;->access$600()V

    return-void

    .line 534
    :cond_1
    invoke-virtual {p0, v1}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    .line 535
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->measureFullH()I

    move-result v0

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_2

    const/high16 v0, 0x43a00000    # 320.0f

    .line 536
    invoke-direct {p0, v0}, Laurabuyfix/ReportInline$HostFrame;->dp(F)I

    move-result v0

    .line 537
    :cond_2
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->registerBack()V

    const-wide/16 v1, 0x168

    .line 538
    invoke-direct {p0, v0, v1, v2}, Laurabuyfix/ReportInline$HostFrame;->animateTo(IJ)V

    .line 539
    new-instance v0, Laurabuyfix/ReportInline$HostFrame$4;

    invoke-direct {v0, p0}, Laurabuyfix/ReportInline$HostFrame$4;-><init>(Laurabuyfix/ReportInline$HostFrame;)V

    const-wide/16 v1, 0x8c

    invoke-virtual {p0, v0, v1, v2}, Laurabuyfix/ReportInline$HostFrame;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 403
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 404
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/ReportInline;->access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 405
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    invoke-direct {p0, v0}, Laurabuyfix/ReportInline$HostFrame;->applyHeight(I)V

    .line 406
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_1

    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0, v0}, Laurabuyfix/ReportInline$HostFrame;->setVisibility(I)V

    return-void
.end method

.method onBackCancel()V
    .locals 6

    .line 614
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_0

    return-void

    .line 615
    :cond_0
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->measureFullH()I

    move-result v0

    :goto_0
    const-wide/16 v1, 0x168

    if-lez v0, :cond_2

    .line 616
    iget v3, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    sub-int v3, v0, v3

    int-to-float v3, v3

    int-to-float v4, v0

    div-float/2addr v3, v4

    const-wide/16 v4, 0x96

    invoke-static {v1, v2, v3, v4, v5}, Laurabuyfix/ReportUi;->remainMs(JFJ)J

    move-result-wide v1

    .line 617
    :cond_2
    invoke-direct {p0, v0, v1, v2}, Laurabuyfix/ReportInline$HostFrame;->animateTo(IJ)V

    return-void
.end method

.method onBackCommit()V
    .locals 1

    .line 621
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_0

    return-void

    .line 622
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->collapse()V

    return-void
.end method

.method onBackProgress(F)V
    .locals 3

    .line 607
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 608
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 609
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    if-gtz v0, :cond_1

    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    .line 610
    :cond_1
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    int-to-float v0, v0

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/ReportInline$HostFrame;->applyHeight(I)V

    return-void
.end method

.method onBackStart()V
    .locals 2

    .line 600
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-nez v0, :cond_0

    return-void

    .line 601
    :cond_0
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->measureFullH()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->gestureBaseH:I

    .line 602
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    .line 603
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    :cond_1
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 410
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 411
    iget v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->token:I

    .line 412
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->unregisterBack()V

    .line 413
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 414
    iput-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->anim:Landroid/animation/ValueAnimator;

    .line 415
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->disposeContent()V

    const/4 v0, 0x0

    .line 416
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    .line 417
    iput v0, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    const/4 p1, 0x1

    sub-int/2addr p4, p2

    .line 459
    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 460
    iget-object p2, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    const/4 p4, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    goto :goto_0

    :cond_0
    move p2, p4

    .line 461
    :goto_0
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame;->underlay:Landroid/view/View;

    sub-int/2addr p5, p3

    invoke-static {p2, p5}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {v0, p4, p4, p1, p3}, Landroid/view/View;->layout(IIII)V

    .line 462
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    if-eqz p0, :cond_1

    .line 463
    invoke-virtual {p0, p4, p4, p1, p2}, Landroid/view/View;->layout(IIII)V

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 448
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_0

    .line 449
    invoke-direct {p0}, Laurabuyfix/ReportInline$HostFrame;->resolveWidth()I

    move-result p1

    .line 450
    :cond_0
    iget-object p2, p0, Laurabuyfix/ReportInline$HostFrame;->contentView:Landroid/view/View;

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    const/high16 v1, 0x40000000    # 2.0f

    .line 451
    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 452
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 451
    invoke-virtual {p2, v1, v2}, Landroid/view/View;->measure(II)V

    .line 454
    :cond_1
    iget p2, p0, Laurabuyfix/ReportInline$HostFrame;->curH:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 455
    invoke-virtual {p0, p1, p2}, Laurabuyfix/ReportInline$HostFrame;->setMeasuredDimension(II)V

    return-void
.end method

.method toggleExpand()V
    .locals 1

    .line 520
    iget-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->collapse()V

    goto :goto_0

    .line 521
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame;->expand()V

    :goto_0
    return-void
.end method
