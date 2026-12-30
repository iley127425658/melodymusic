.class Laurabuyfix/ReportUi$Controller$13;
.super Landroid/view/ViewOutlineProvider;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;->renderRecentCard(Laurabuyfix/ReportData$Stats;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;)V
    .locals 0

    .line 830
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$13;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 832
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$13;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    const/high16 p1, 0x41100000    # 9.0f

    invoke-static {p0, p1}, Laurabuyfix/ReportUi;->access$200(Landroid/content/Context;F)I

    move-result p0

    int-to-float v5, p0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
