.class final Laurabuyfix/ReportPatch$ShareIconView;
.super Landroid/view/View;
.source "ReportPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShareIconView"
.end annotation


# instance fields
.field private final fillPaint:Landroid/graphics/Paint;

.field private final strokePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 978
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 974
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ReportPatch$ShareIconView;->strokePaint:Landroid/graphics/Paint;

    .line 975
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/ReportPatch$ShareIconView;->fillPaint:Landroid/graphics/Paint;

    .line 979
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 980
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 981
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 982
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 983
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 987
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 988
    invoke-virtual {p0}, Laurabuyfix/ReportPatch$ShareIconView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/ReportPatch$ShareIconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v3, v0, v2

    if-ltz v3, :cond_7b

    cmpg-float v2, v1, v2

    if-gez v2, :cond_18

    goto :goto_7b

    :cond_18
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, v0, v2

    mul-float/2addr v2, v1

    .line 991
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42300000    # 44.0f

    div-float/2addr v0, v1

    const v1, 0x40233333    # 2.55f

    mul-float/2addr v1, v0

    .line 994
    iget-object v4, p0, Laurabuyfix/ReportPatch$ShareIconView;->strokePaint:Landroid/graphics/Paint;

    const v5, 0x3feccccd    # 1.85f

    mul-float/2addr v5, v0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v4, 0x40833333    # 4.1f

    mul-float/2addr v4, v0

    sub-float v4, v3, v4

    const v5, 0x3f99999a    # 1.2f

    mul-float v11, v0, v5

    sub-float v7, v2, v11

    const v5, 0x4079999a    # 3.9f

    mul-float/2addr v5, v0

    add-float v12, v3, v5

    const v5, 0x40966666    # 4.7f

    mul-float v13, v0, v5

    sub-float v9, v2, v13

    .line 995
    iget-object v10, p0, Laurabuyfix/ReportPatch$ShareIconView;->strokePaint:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v4

    move v8, v12

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v7, v2, v11

    add-float v9, v2, v13

    .line 996
    iget-object v10, p0, Laurabuyfix/ReportPatch$ShareIconView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v4, 0x40cccccd    # 6.4f

    mul-float/2addr v4, v0

    add-float/2addr v4, v3

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v0

    sub-float v6, v2, v5

    .line 998
    iget-object v7, p0, Laurabuyfix/ReportPatch$ShareIconView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v1, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v6, 0x40d33333    # 6.6f

    mul-float/2addr v0, v6

    sub-float/2addr v3, v0

    .line 999
    iget-object v0, p0, Laurabuyfix/ReportPatch$ShareIconView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v2, v5

    .line 1000
    iget-object v0, p0, Laurabuyfix/ReportPatch$ShareIconView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_7b
    :goto_7b
    return-void
.end method
