.class final Laurabuyfix/PlaylistLocate$OverlayView;
.super Landroid/view/View;
.source "PlaylistLocate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/PlaylistLocate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OverlayView"
.end annotation


# instance fields
.field private final dot:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private final icon:Landroid/graphics/Paint;

.field private final shadow:Landroid/graphics/Paint;

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 4

    .line 623
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 616
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    .line 617
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    .line 618
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    .line 619
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/PlaylistLocate$OverlayView;->shadow:Landroid/graphics/Paint;

    .line 620
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/PlaylistLocate$OverlayView;->dot:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 624
    invoke-virtual {p0, v0}, Laurabuyfix/PlaylistLocate$OverlayView;->setWillNotDraw(Z)V

    .line 625
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, -0x71716d

    .line 626
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 627
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p1, -0xff8e1d

    .line 628
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3fcccccd    # 1.6f

    .line 629
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 630
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 631
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 632
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 636
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/PlaylistLocate$OverlayView;->getWidth()I

    move-result v10

    if-gtz v10, :cond_0

    return-void

    .line 640
    :cond_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$700()F

    move-result v1

    const v11, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v11

    const/high16 v12, 0x40000000    # 2.0f

    const/high16 v13, 0x3fc00000    # 1.5f

    const/high16 v14, 0x3f800000    # 1.0f

    if-lez v1, :cond_2

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$800()F

    move-result v1

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$900()F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 641
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v1

    mul-float/2addr v1, v13

    .line 642
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 643
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    const v2, -0xd7d7d3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 644
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    const/high16 v2, 0x42d60000    # 107.0f

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$700()F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 645
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1000()F

    move-result v2

    const/high16 v1, 0x40400000    # 3.0f

    .line 646
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v1

    .line 647
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$900()F

    move-result v1

    add-float v4, v1, v3

    .line 648
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$800()F

    move-result v1

    sub-float v5, v1, v3

    const/high16 v1, 0x41500000    # 13.0f

    .line 649
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float v7, v3, v1

    mul-float v1, v7, v12

    add-float/2addr v1, v4

    cmpl-float v1, v5, v1

    if-lez v1, :cond_1

    int-to-float v1, v10

    sub-float v6, v1, v2

    .line 651
    iget-object v8, v0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v4

    move v4, v6

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 653
    :cond_1
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$900()F

    move-result v1

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v14

    add-float/2addr v3, v1

    int-to-float v1, v10

    sub-float v4, v1, v2

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$800()F

    move-result v1

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v5

    mul-float/2addr v5, v14

    sub-float v5, v1, v5

    iget-object v8, v0, Laurabuyfix/PlaylistLocate$OverlayView;->stroke:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 658
    :cond_2
    :goto_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1100()F

    move-result v1

    cmpg-float v1, v1, v11

    if-lez v1, :cond_5

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1200()F

    move-result v1

    const/high16 v2, -0x3d380000    # -100.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3

    goto/16 :goto_2

    :cond_3
    const/high16 v1, 0x42200000    # 40.0f

    .line 659
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v2

    mul-float/2addr v2, v1

    div-float/2addr v2, v12

    .line 660
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1300()Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v2

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    int-to-float v3, v10

    const/high16 v4, 0x41800000    # 16.0f

    .line 661
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v5

    mul-float/2addr v5, v4

    sub-float/2addr v3, v5

    sub-float v7, v3, v2

    .line 662
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1200()F

    move-result v8

    const/high16 v2, 0x437f0000    # 255.0f

    .line 663
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1100()F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v2, 0x40a00000    # 5.0f

    .line 666
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v2

    add-float/2addr v3, v1

    .line 667
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->shadow:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RadialGradient;

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v5

    mul-float/2addr v5, v13

    add-float v17, v8, v5

    const/high16 v5, 0x14000000

    const/4 v6, 0x0

    const/high16 v11, 0x1f000000

    filled-new-array {v11, v5, v6}, [I

    move-result-object v19

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v15, v4

    move/from16 v16, v7

    move/from16 v18, v3

    move-object/from16 v20, v5

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 670
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->shadow:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 671
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v2

    mul-float/2addr v2, v13

    add-float/2addr v2, v8

    iget-object v4, v0, Laurabuyfix/PlaylistLocate$OverlayView;->shadow:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 674
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 675
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    const v3, -0x8000001

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 676
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    const/high16 v3, 0x43260000    # 166.0f

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1100()F

    move-result v4

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 677
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 680
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 681
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v14

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 682
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 683
    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1100()F

    move-result v4

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v2, 0x3f000000    # 0.5f

    .line 684
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    iget-object v2, v0, Laurabuyfix/PlaylistLocate$OverlayView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 687
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v2

    mul-float v11, v2, v1

    const v1, 0x3f147ae1    # 0.58f

    mul-float v12, v11, v1

    .line 689
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 690
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v8, v12, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v2, v7, v11

    sub-float v4, v7, v12

    .line 691
    iget-object v6, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v8

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, v7, v12

    add-float v4, v7, v11

    .line 692
    iget-object v6, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v8, v11

    sub-float v5, v8, v12

    .line 693
    iget-object v6, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    move v2, v7

    move v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v8, v12

    add-float v5, v8, v11

    .line 694
    iget-object v6, v0, Laurabuyfix/PlaylistLocate$OverlayView;->icon:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 695
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->dot:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    const v1, 0x3fa66666    # 1.3f

    .line 696
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v2

    mul-float/2addr v2, v1

    iget-object v1, v0, Laurabuyfix/PlaylistLocate$OverlayView;->dot:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v8, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_5
    :goto_2
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 700
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1100()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ltz v0, :cond_8

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1200()F

    move-result v0

    const/high16 v3, -0x3d380000    # -100.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/high16 v0, 0x42200000    # 40.0f

    .line 704
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v3

    mul-float/2addr v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    .line 705
    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v5

    mul-float/2addr v5, v4

    sub-float/2addr v0, v5

    sub-float/2addr v0, v3

    .line 706
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1200()F

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    .line 707
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$600()F

    move-result v6

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 708
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sub-float/2addr v0, v4

    mul-float/2addr v5, v5

    mul-float/2addr v0, v0

    add-float/2addr v5, v0

    .line 710
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    return v2

    .line 719
    :cond_1
    invoke-static {v2}, Laurabuyfix/PlaylistLocate;->access$1302(Z)Z

    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    return v0

    .line 716
    :cond_2
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1300()Z

    move-result p1

    if-eqz p1, :cond_3

    mul-float/2addr v3, v3

    const/high16 p1, 0x3fc00000    # 1.5f

    mul-float/2addr v3, p1

    cmpl-float p1, v5, v3

    if-lez p1, :cond_3

    invoke-static {v2}, Laurabuyfix/PlaylistLocate;->access$1302(Z)Z

    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    .line 717
    :cond_3
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1300()Z

    move-result p1

    return p1

    .line 721
    :cond_4
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1300()Z

    move-result p1

    .line 722
    invoke-static {v2}, Laurabuyfix/PlaylistLocate;->access$1302(Z)Z

    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    if-eqz p1, :cond_5

    .line 723
    invoke-static {}, Laurabuyfix/PlaylistLocate;->access$1500()V

    :cond_5
    return p1

    :cond_6
    mul-float/2addr v3, v3

    cmpg-float p1, v5, v3

    if-gtz p1, :cond_7

    .line 712
    invoke-static {v0}, Laurabuyfix/PlaylistLocate;->access$1302(Z)Z

    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    return v0

    .line 713
    :cond_7
    invoke-static {v1}, Laurabuyfix/PlaylistLocate;->access$1402(Laurabuyfix/PlaylistLocate$Anim;)Laurabuyfix/PlaylistLocate$Anim;

    return v2

    .line 701
    :cond_8
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_9

    invoke-static {v1}, Laurabuyfix/PlaylistLocate;->access$1402(Laurabuyfix/PlaylistLocate$Anim;)Laurabuyfix/PlaylistLocate$Anim;

    :cond_9
    return v2
.end method
