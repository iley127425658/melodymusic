.class final Laurabuyfix/ShareCardBuilder$ShareGlyphView;
.super Landroid/view/View;
.source "ShareCardBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ShareCardBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShareGlyphView"
.end annotation


# instance fields
.field private final color:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 104
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 101
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    .line 105
    iput p2, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 109
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 110
    invoke-virtual {p0}, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_14

    return-void

    :cond_14
    const v2, 0x3de147ae    # 0.11f

    mul-float/2addr v2, v0

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v3, v0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v10, v1, v4

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float v11, v0, v4

    const v4, 0x3e75c28f    # 0.24f

    mul-float v12, v1, v4

    const v4, 0x3f428f5c    # 0.76f

    mul-float/2addr v1, v4

    .line 116
    iget-object v4, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    iget v5, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->color:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 117
    iget-object v4, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    iget-object v4, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    const v5, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, v5

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 119
    iget-object v9, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    move-object v4, p1

    move v5, v3

    move v6, v10

    move v7, v11

    move v8, v12

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 120
    iget-object v9, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    move v8, v1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 121
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 122
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v10, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 123
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v12, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 124
    iget-object v0, p0, Laurabuyfix/ShareCardBuilder$ShareGlyphView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v1, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method
