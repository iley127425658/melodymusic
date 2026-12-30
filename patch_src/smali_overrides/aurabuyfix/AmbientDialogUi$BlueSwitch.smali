.class public final Laurabuyfix/AmbientDialogUi$BlueSwitch;
.super Landroid/view/View;
.source "AmbientDialogUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AmbientDialogUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BlueSwitch"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;
    }
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private checked:Z

.field private final d:F

.field private onChange:Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private t:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 453
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 447
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    .line 448
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->rect:Landroid/graphics/RectF;

    .line 454
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->d:F

    .line 455
    invoke-virtual {p0, v1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setClickable(Z)V

    return-void
.end method

.method static synthetic access$502(Laurabuyfix/AmbientDialogUi$BlueSwitch;F)F
    .registers 2

    .line 442
    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    return p1
.end method

.method private static blend(IIF)I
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
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v4, v0

    .line 503
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    .line 504
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method private disallowParents(Z)V
    .registers 3

    .line 524
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_4
    if-eqz v0, :cond_e

    .line 526
    :try_start_6
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_9

    .line 527
    :catchall_9
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_4

    :cond_e
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 485
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 486
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_57

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_17

    goto :goto_57

    :cond_17
    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    .line 489
    iget-object v5, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 490
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 491
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    const v2, -0xcb7d01

    iget v5, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    const v6, -0x161510

    invoke-static {v6, v2, v5}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->blend(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 492
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 493
    iget v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->d:F

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v1, v2

    sub-float v1, v4, v1

    mul-float/2addr v3, v4

    sub-float/2addr v0, v3

    .line 494
    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v4

    .line 495
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 496
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_57
    :goto_57
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 507
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    .line 509
    invoke-direct {p0, v1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->disallowParents(Z)V

    return v1

    :cond_b
    const/4 v2, 0x0

    if-ne v0, v1, :cond_34

    .line 513
    invoke-direct {p0, v2}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->disallowParents(Z)V

    .line 514
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->d:F

    neg-float v2, v2

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_33

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->d:F

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_33

    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->toggle()V

    :cond_33
    return v1

    :cond_34
    const/4 p1, 0x3

    if-ne v0, p1, :cond_3a

    .line 518
    invoke-direct {p0, v2}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->disallowParents(Z)V

    :cond_3a
    return v1
.end method

.method public performClick()Z
    .registers 2

    .line 483
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method setChecked(ZZ)V
    .registers 7

    .line 459
    iget-boolean v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->checked:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-ne v0, p1, :cond_13

    iget v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    if-eqz p1, :cond_d

    move v3, v1

    goto :goto_e

    :cond_d
    move v3, v2

    :goto_e
    cmpl-float v0, v0, v3

    if-nez v0, :cond_13

    return-void

    .line 460
    :cond_13
    iput-boolean p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->checked:Z

    .line 461
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1c
    if-nez p2, :cond_28

    if-eqz p1, :cond_21

    goto :goto_22

    :cond_21
    move v1, v2

    .line 463
    :goto_22
    iput v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    .line 464
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->invalidate()V

    return-void

    .line 467
    :cond_28
    iget p2, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F

    if-eqz p1, :cond_2d

    goto :goto_2e

    :cond_2d
    move v1, v2

    :goto_2e
    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 v0, 0x0

    aput p2, p1, v0

    const/4 p2, 0x1

    aput v1, p1, p2

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xaa

    .line 468
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 469
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 470
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Laurabuyfix/AmbientDialogUi$BlueSwitch$1;

    invoke-direct {p2, p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch$1;-><init>(Laurabuyfix/AmbientDialogUi$BlueSwitch;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 476
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method setOnChange(Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;)V
    .registers 2

    .line 457
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->onChange:Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;

    return-void
.end method

.method toggle()V
    .registers 3

    .line 479
    iget-boolean v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->checked:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {p0, v0, v1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V

    .line 480
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->onChange:Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;

    if-eqz v0, :cond_10

    iget-boolean v1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch;->checked:Z

    invoke-interface {v0, v1}, Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;->onChanged(Z)V

    .line 481
    :cond_10
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->performClick()Z

    return-void
.end method
