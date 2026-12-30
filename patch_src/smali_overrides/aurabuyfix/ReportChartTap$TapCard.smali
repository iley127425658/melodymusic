.class final Laurabuyfix/ReportChartTap$TapCard;
.super Landroid/view/View;
.source "ReportChartTap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportChartTap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TapCard"
.end annotation


# instance fields
.field private final count:Ljava/lang/String;

.field private final dark:Z

.field private final dur:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final pct:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 259
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 256
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    if-eqz p2, :cond_e

    goto :goto_10

    .line 260
    :cond_e
    const-string p2, ""

    :goto_10
    iput-object p2, p0, Laurabuyfix/ReportChartTap$TapCard;->title:Ljava/lang/String;

    .line 261
    const-string p1, "\u2014"

    if-eqz p3, :cond_17

    goto :goto_18

    :cond_17
    move-object p3, p1

    :goto_18
    iput-object p3, p0, Laurabuyfix/ReportChartTap$TapCard;->count:Ljava/lang/String;

    if-eqz p4, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object p4, p1

    .line 262
    :goto_1e
    iput-object p4, p0, Laurabuyfix/ReportChartTap$TapCard;->dur:Ljava/lang/String;

    if-eqz p5, :cond_23

    goto :goto_24

    :cond_23
    move-object p5, p1

    .line 263
    :goto_24
    iput-object p5, p0, Laurabuyfix/ReportChartTap$TapCard;->pct:Ljava/lang/String;

    .line 264
    iput-boolean p6, p0, Laurabuyfix/ReportChartTap$TapCard;->dark:Z

    .line 265
    invoke-virtual {p0}, Laurabuyfix/ReportChartTap$TapCard;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41400000    # 12.0f

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Laurabuyfix/ReportChartTap$TapCard;->setElevation(F)V

    .line 266
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz p6, :cond_43

    const p2, -0xdd9d9d0

    goto :goto_46

    :cond_43
    const p2, -0x7000001

    .line 267
    :goto_46
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 268
    invoke-virtual {p0}, Laurabuyfix/ReportChartTap$TapCard;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x41600000    # 14.0f

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 269
    invoke-virtual {p0}, Laurabuyfix/ReportChartTap$TapCard;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-eqz p6, :cond_71

    const p3, 0x33ffffff

    goto :goto_73

    :cond_71
    const/high16 p3, 0x1a000000

    :goto_73
    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 270
    invoke-virtual {p0, p1}, Laurabuyfix/ReportChartTap$TapCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 274
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 275
    invoke-virtual {p0}, Laurabuyfix/ReportChartTap$TapCard;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 276
    iget-boolean v1, p0, Laurabuyfix/ReportChartTap$TapCard;->dark:Z

    if-eqz v1, :cond_15

    const v2, -0xd0d0b

    goto :goto_18

    :cond_15
    const v2, -0xe0e0dc

    :goto_18
    if-eqz v1, :cond_1e

    const v1, -0x47473c

    goto :goto_21

    :cond_1e
    const v1, -0xa1a198

    .line 278
    :goto_21
    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 279
    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 280
    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x10

    if-le v2, v3, :cond_5a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->title:Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0xf

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5c

    :cond_5a
    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->title:Ljava/lang/String;

    :goto_5c
    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v0

    .line 282
    iget-object v5, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 283
    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 284
    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41480000    # 12.5f

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 285
    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u64ad\u653e\u6b21\u6570\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->count:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x42480000    # 50.0f

    mul-float/2addr v2, v0

    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u542c\u97f3\u65f6\u957f\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->dur:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x42940000    # 74.0f

    mul-float/2addr v2, v0

    iget-object v3, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5360\u6bd4\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->pct:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x42c40000    # 98.0f

    mul-float/2addr v0, v2

    iget-object v2, p0, Laurabuyfix/ReportChartTap$TapCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
