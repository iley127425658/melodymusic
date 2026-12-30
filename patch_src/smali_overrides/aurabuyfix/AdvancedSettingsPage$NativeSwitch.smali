.class final Laurabuyfix/AdvancedSettingsPage$NativeSwitch;
.super Landroid/view/View;
.source "AdvancedSettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AdvancedSettingsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NativeSwitch"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;
    }
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private checked:Z

.field private final colKnob:I

.field private final colOff:I

.field private final colOn:I

.field private final d:F

.field private final knobPaint:Landroid/graphics/Paint;

.field private onChange:Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;

.field private final rect:Landroid/graphics/RectF;

.field private t:F

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;FIIIZ)V
    .registers 8

    .line 520
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 507
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->trackPaint:Landroid/graphics/Paint;

    .line 508
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->knobPaint:Landroid/graphics/Paint;

    .line 509
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->rect:Landroid/graphics/RectF;

    .line 521
    iput p2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->d:F

    .line 522
    iput p3, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colOn:I

    .line 523
    iput p4, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colOff:I

    .line 524
    iput p5, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colKnob:I

    .line 525
    iput-boolean p6, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->checked:Z

    if-eqz p6, :cond_28

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_29

    :cond_28
    const/4 p1, 0x0

    .line 526
    :goto_29
    iput p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    .line 527
    invoke-virtual {p0, v0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->setClickable(Z)V

    return-void
.end method

.method static synthetic access$702(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;F)F
    .registers 2

    .line 502
    iput p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    return p1
.end method

.method private animateTo(F)V
    .registers 5

    .line 550
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 551
    :cond_7
    iget v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaa

    .line 552
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 553
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 554
    new-instance v1, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;

    invoke-direct {v1, p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$1;-><init>(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 561
    iput-object v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->anim:Landroid/animation/ValueAnimator;

    .line 562
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_31

    goto :goto_36

    .line 564
    :catchall_31
    iput p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    .line 565
    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->invalidate()V

    :goto_36
    return-void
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

    .line 594
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    .line 595
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v2, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    .line 596
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p1, -0x1000000

    shl-int/lit8 p2, v0, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v1, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private setCheckedInternal(Z)V
    .registers 3

    .line 543
    iget-boolean v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->checked:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 544
    :cond_5
    iput-boolean p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->checked:Z

    if-eqz p1, :cond_c

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 545
    :goto_d
    invoke-direct {p0, p1}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->animateTo(F)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 574
    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 575
    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_58

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_14

    goto :goto_58

    :cond_14
    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    .line 578
    iget-object v5, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->trackPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 579
    iget-object v5, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->trackPaint:Landroid/graphics/Paint;

    iget v6, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colOff:I

    iget v7, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colOn:I

    iget v8, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    invoke-static {v6, v7, v8}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->blend(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 580
    iget-object v5, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 581
    iget-object v1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 582
    iget v1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->d:F

    mul-float/2addr v1, v3

    sub-float v1, v4, v1

    mul-float/2addr v3, v4

    sub-float/2addr v0, v3

    .line 583
    iget v2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->t:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v4

    .line 584
    iget-object v2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->knobPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 585
    iget-object v2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->knobPaint:Landroid/graphics/Paint;

    iget v3, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->colKnob:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 586
    iget-object v2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->knobPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_58
    :goto_58
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 570
    iget p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->d:F

    const/high16 p2, 0x42480000    # 50.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget p2, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->d:F

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 601
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-ne v0, v1, :cond_39

    .line 604
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_38

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_38

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_38

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_38

    .line 605
    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->toggle()V

    :cond_38
    return v1

    :cond_39
    const/4 v2, 0x3

    if-ne v0, v2, :cond_3d

    return v1

    .line 610
    :cond_3d
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public performClick()Z
    .registers 2

    .line 614
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method setOnChange(Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V
    .registers 2

    .line 531
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->onChange:Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;

    return-void
.end method

.method toggle()V
    .registers 3

    .line 535
    invoke-virtual {p0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->performClick()Z

    .line 536
    iget-boolean v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->setCheckedInternal(Z)V

    .line 537
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->onChange:Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;

    if-eqz v0, :cond_13

    .line 538
    :try_start_e
    iget-boolean v1, p0, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->checked:Z

    invoke-interface {v0, v1}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;->onChanged(Z)V
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_13

    :catchall_13
    :cond_13
    return-void
.end method
