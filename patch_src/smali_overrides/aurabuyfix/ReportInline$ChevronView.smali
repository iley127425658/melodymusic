.class final Laurabuyfix/ReportInline$ChevronView;
.super Landroid/view/View;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportInline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ChevronView"
.end annotation


# instance fields
.field private angle:F

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 151
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 147
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/ReportInline$ChevronView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    .line 148
    iput v1, p0, Laurabuyfix/ReportInline$ChevronView;->angle:F

    .line 152
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 153
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 154
    sget-object p0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const p0, 0x3ff33333    # 1.9f

    .line 155
    invoke-static {p1, p0}, Laurabuyfix/ReportInline;->access$100(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 156
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 162
    invoke-virtual {p0}, Laurabuyfix/ReportInline$ChevronView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/ReportInline$ChevronView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    mul-float/2addr v1, v2

    .line 164
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 165
    iget v2, p0, Laurabuyfix/ReportInline$ChevronView;->angle:F

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 166
    invoke-virtual {p0}, Laurabuyfix/ReportInline$ChevronView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x40666666    # 3.6f

    invoke-static {v2, v3}, Laurabuyfix/ReportInline;->access$100(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 167
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    sub-float v4, v0, v2

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v2

    sub-float v5, v1, v5

    .line 168
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v2

    add-float/2addr v1, v4

    .line 169
    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v0, v2

    .line 170
    invoke-virtual {v3, v0, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 171
    iget-object p0, p0, Laurabuyfix/ReportInline$ChevronView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 172
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method setAngle(F)V
    .locals 0

    .line 159
    iput p1, p0, Laurabuyfix/ReportInline$ChevronView;->angle:F

    invoke-virtual {p0}, Laurabuyfix/ReportInline$ChevronView;->invalidate()V

    return-void
.end method
