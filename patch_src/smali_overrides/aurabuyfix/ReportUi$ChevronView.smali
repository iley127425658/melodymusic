.class final Laurabuyfix/ReportUi$ChevronView;
.super Landroid/view/View;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChevronView"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 900
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 898
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/ReportUi$ChevronView;->p:Landroid/graphics/Paint;

    .line 901
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 902
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 903
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 904
    sget-object p0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const p0, 0x40133333    # 2.3f

    .line 905
    invoke-static {p1, p0}, Laurabuyfix/ReportUi;->access$500(Landroid/content/Context;F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 908
    invoke-virtual {p0}, Laurabuyfix/ReportUi$ChevronView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/ReportUi$ChevronView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f0f5c29    # 0.56f

    mul-float/2addr v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v0, v3

    .line 910
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v0

    add-float v5, v2, v4

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v6

    sub-float v6, v1, v0

    .line 911
    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float/2addr v2, v4

    .line 912
    invoke-virtual {v3, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v1, v0

    .line 913
    invoke-virtual {v3, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 914
    iget-object p0, p0, Laurabuyfix/ReportUi$ChevronView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method
