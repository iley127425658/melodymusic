.class final Laurabuyfix/DesignTokens$GlyphDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "DesignTokens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/DesignTokens;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlyphDrawable"
.end annotation


# instance fields
.field private final color:I

.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final sizePx:I


# direct methods
.method constructor <init>(III)V
    .locals 2

    .line 576
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 573
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    .line 574
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    .line 577
    iput p1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->kind:I

    .line 578
    iput p2, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->color:I

    .line 579
    iput p3, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->sizePx:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 584
    invoke-virtual {p0}, Laurabuyfix/DesignTokens$GlyphDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 585
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 586
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    .line 587
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 588
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v1

    sub-float/2addr v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v2

    mul-float/2addr v0, v5

    add-float/2addr v4, v0

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 589
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 590
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    iget v1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 591
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 592
    iget v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->kind:I

    if-nez v0, :cond_1

    .line 593
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 594
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 595
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x40f00000    # 7.5f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 596
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41940000    # 18.5f

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 597
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 598
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 599
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v5, 0x41a00000    # 20.0f

    if-ne v0, v1, :cond_2

    .line 601
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 602
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    const v1, 0x40133333    # 2.3f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 603
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 604
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 605
    invoke-static {}, Laurabuyfix/DesignTokens;->access$100()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, v4, v4, v5, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 606
    invoke-static {}, Laurabuyfix/DesignTokens;->access$100()Landroid/graphics/RectF;

    move-result-object v7

    const/4 v10, 0x0

    iget-object v11, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v8, -0x3f200000    # -7.0f

    const/high16 v9, -0x3cfb0000    # -133.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 607
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 608
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 609
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 610
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 611
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 612
    invoke-static {}, Laurabuyfix/DesignTokens;->access$100()Landroid/graphics/RectF;

    move-result-object v7

    iget-object v11, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x432d0000    # 173.0f

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 613
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 614
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 615
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 616
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 617
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 619
    :cond_2
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 620
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 621
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 622
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 623
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 624
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 625
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 626
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 627
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 628
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v0, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 629
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 630
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 631
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 632
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 633
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v3, 0x41280000    # 10.5f

    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v0, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 634
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 635
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 636
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 637
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 638
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 639
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 640
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 642
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    :goto_1
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 658
    iget v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->sizePx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 655
    iget v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->sizePx:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 646
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 649
    iget-object v0, p0, Laurabuyfix/DesignTokens$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
