.class public final Laurabuyfix/AmbientDialogUi$BlueSlider;
.super Landroid/view/View;
.source "AmbientDialogUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AmbientDialogUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BlueSlider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;
    }
.end annotation


# instance fields
.field private final d:F

.field private dragging:Z

.field private listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private value:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 542
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 537
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    .line 538
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->r:Landroid/graphics/RectF;

    .line 543
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    return-void
.end method

.method static synthetic access$600(Laurabuyfix/AmbientDialogUi$BlueSlider;)Z
    .registers 1

    .line 533
    iget-boolean p0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    return p0
.end method

.method static synthetic access$702(Laurabuyfix/AmbientDialogUi$BlueSlider;F)F
    .registers 2

    .line 533
    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    return p1
.end method

.method private disallowParents(Z)V
    .registers 3

    .line 625
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_4
    if-eqz v0, :cond_e

    .line 627
    :try_start_6
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_9

    .line 628
    :catchall_9
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_4

    :cond_e
    return-void
.end method

.method private fromX(F)F
    .registers 5

    const/high16 v0, 0x41200000    # 10.0f

    .line 571
    iget v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float/2addr v1, v0

    .line 572
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    .line 573
    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 576
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 577
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v2, 0x41200000    # 10.0f

    .line 578
    iget v3, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float/2addr v3, v2

    .line 579
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v3

    sub-float v4, v2, v3

    .line 580
    iget v5, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v3

    .line 581
    iget-object v5, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 582
    iget-object v5, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    const v6, -0x161510

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 583
    iget-object v5, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->r:Landroid/graphics/RectF;

    iget v6, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float v7, v6, v1

    sub-float v7, v0, v7

    mul-float/2addr v6, v1

    add-float/2addr v6, v0

    invoke-virtual {v5, v3, v7, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 584
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->r:Landroid/graphics/RectF;

    iget v5, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float v6, v5, v1

    mul-float/2addr v5, v1

    iget-object v7, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 585
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    const v5, -0xcb7d01

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 586
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->r:Landroid/graphics/RectF;

    iget v6, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float v7, v6, v1

    sub-float v7, v0, v7

    mul-float/2addr v6, v1

    add-float/2addr v6, v3

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget v8, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float/2addr v8, v1

    add-float/2addr v8, v0

    invoke-virtual {v2, v3, v7, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 587
    iget-object v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->r:Landroid/graphics/RectF;

    iget v3, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float v6, v3, v1

    mul-float/2addr v3, v1

    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 588
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41280000    # 10.5f

    .line 589
    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float/2addr v2, v1

    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 590
    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 591
    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->d:F

    mul-float/2addr v2, v1

    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 594
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_23

    .line 596
    iput-boolean v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    .line 597
    invoke-direct {p0, v1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->disallowParents(Z)V

    .line 598
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->fromX(F)F

    move-result p1

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    .line 599
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    .line 600
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

    if-eqz p1, :cond_22

    iget v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    invoke-interface {p1, v0}, Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;->onChanging(F)V

    :cond_22
    return v1

    :cond_23
    const/4 v2, 0x2

    if-ne v0, v2, :cond_41

    .line 603
    iget-boolean v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    if-eqz v2, :cond_41

    .line 604
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->fromX(F)F

    move-result p1

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    .line 605
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    .line 606
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

    if-eqz p1, :cond_40

    iget v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    invoke-interface {p1, v0}, Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;->onChanging(F)V

    :cond_40
    return v1

    :cond_41
    if-eq v0, v1, :cond_4a

    const/4 v2, 0x3

    if-ne v0, v2, :cond_47

    goto :goto_4a

    .line 622
    :cond_47
    iget-boolean p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    return p1

    .line 610
    :cond_4a
    :goto_4a
    iget-boolean v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_6e

    .line 611
    iput-boolean v3, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z

    .line 612
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->fromX(F)F

    move-result p1

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    .line 613
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    .line 614
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

    if-eqz p1, :cond_6e

    if-ne v0, v1, :cond_69

    .line 615
    iget v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    invoke-interface {p1, v0}, Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;->onChanging(F)V

    .line 616
    :cond_69
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

    invoke-interface {p1}, Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;->onFinished()V

    .line 619
    :cond_6e
    invoke-direct {p0, v3}, Laurabuyfix/AmbientDialogUi$BlueSlider;->disallowParents(Z)V

    return v1
.end method

.method setListener(Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;)V
    .registers 2

    .line 545
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->listener:Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;

    return-void
.end method

.method setValue(FZ)V
    .registers 6

    const/high16 v0, 0x3f800000    # 1.0f

    .line 547
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 548
    iget v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_20

    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    return-void

    :cond_20
    if-eqz p2, :cond_40

    .line 550
    iget p2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    sub-float/2addr p1, p2

    const/4 v0, 0x2

    .line 552
    new-array v0, v0, [F

    fill-array-data v0, :array_46

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x78

    .line 553
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 554
    new-instance v1, Laurabuyfix/AmbientDialogUi$BlueSlider$1;

    invoke-direct {v1, p0, p2, p1}, Laurabuyfix/AmbientDialogUi$BlueSlider$1;-><init>(Laurabuyfix/AmbientDialogUi$BlueSlider;FF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 563
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_45

    .line 565
    :cond_40
    iput p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F

    .line 566
    invoke-virtual {p0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    :goto_45
    return-void

    :array_46
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
