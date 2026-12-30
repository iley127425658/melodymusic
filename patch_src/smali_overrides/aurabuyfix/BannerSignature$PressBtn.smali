.class final Laurabuyfix/BannerSignature$PressBtn;
.super Landroid/widget/FrameLayout;
.source "BannerSignature.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BannerSignature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PressBtn"
.end annotation


# instance fields
.field private down:Z

.field onTap:Ljava/lang/Runnable;

.field final tv:Landroid/widget/TextView;

.field private va:Landroid/animation/ValueAnimator;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 407
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 404
    iput-boolean v0, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    .line 408
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {v0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    iput-object v0, p0, Laurabuyfix/BannerSignature$PressBtn;->tv:Landroid/widget/TextView;

    const/16 p1, 0x11

    .line 409
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 410
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p1 .. p1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Laurabuyfix/BannerSignature$PressBtn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 411
    invoke-virtual {p0, p1}, Laurabuyfix/BannerSignature$PressBtn;->setClickable(Z)V

    return-void
.end method

.method private animateScale(FJZ)V
    .locals 3

    .line 415
    iget-object v0, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 416
    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getScaleX()F

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    aput p1, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    .line 417
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    if-eqz p4, :cond_1

    .line 418
    iget-object p1, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const p3, 0x3faccccd    # 1.35f

    invoke-direct {p2, p3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_0

    .line 419
    :cond_1
    iget-object p1, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/PathInterpolator;

    const/4 p3, 0x0

    const/high16 p4, 0x3f800000    # 1.0f

    const v0, 0x3ea3d70a    # 0.32f

    const v1, 0x3f3851ec    # 0.72f

    invoke-direct {p2, v0, v1, p3, p4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 420
    :goto_0
    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getScaleX()F

    .line 421
    iget-object p1, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    new-instance p2, Laurabuyfix/BannerSignature$PressBtn$1;

    invoke-direct {p2, p0}, Laurabuyfix/BannerSignature$PressBtn$1;-><init>(Laurabuyfix/BannerSignature$PressBtn;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 428
    iget-object p0, p0, Laurabuyfix/BannerSignature$PressBtn;->va:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 432
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 434
    iput-boolean v2, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    const p1, 0x3f70a3d7    # 0.94f

    const-wide/16 v3, 0x82

    .line 435
    invoke-direct {p0, p1, v3, v4, v1}, Laurabuyfix/BannerSignature$PressBtn;->animateScale(FJZ)V

    return v2

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v0, v2, :cond_3

    .line 438
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v4, 0x0

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    const-wide/16 v4, 0x118

    .line 439
    invoke-direct {p0, v3, v4, v5, v2}, Laurabuyfix/BannerSignature$PressBtn;->animateScale(FJZ)V

    .line 440
    iput-boolean v1, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    if-eqz p1, :cond_2

    .line 441
    iget-object p0, p0, Laurabuyfix/BannerSignature$PressBtn;->onTap:Ljava/lang/Runnable;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_2
    return v2

    :cond_3
    const/4 v4, 0x3

    if-ne v0, v4, :cond_4

    .line 444
    iput-boolean v1, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    const-wide/16 v0, 0xdc

    .line 445
    invoke-direct {p0, v3, v0, v1, v2}, Laurabuyfix/BannerSignature$PressBtn;->animateScale(FJZ)V

    return v2

    :cond_4
    const/4 v4, 0x2

    if-ne v0, v4, :cond_6

    .line 447
    iget-boolean v0, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    if-eqz v0, :cond_6

    .line 448
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Laurabuyfix/BannerSignature;->access$100(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Laurabuyfix/BannerSignature;->access$100(Landroid/content/Context;F)I

    move-result v6

    add-int/2addr v4, v6

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-gtz v0, :cond_5

    .line 449
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v5}, Laurabuyfix/BannerSignature;->access$100(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/BannerSignature$PressBtn;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v5}, Laurabuyfix/BannerSignature;->access$100(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v0, v4

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_6

    .line 450
    :cond_5
    iput-boolean v1, p0, Laurabuyfix/BannerSignature$PressBtn;->down:Z

    const-wide/16 v0, 0xc8

    .line 451
    invoke-direct {p0, v3, v0, v1, v2}, Laurabuyfix/BannerSignature$PressBtn;->animateScale(FJZ)V

    :cond_6
    return v2
.end method
