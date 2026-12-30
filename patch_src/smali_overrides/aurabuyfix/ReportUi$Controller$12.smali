.class Laurabuyfix/ReportUi$Controller$12;
.super Landroid/view/ViewOutlineProvider;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;->renderArtistsCard(Laurabuyfix/ReportData$Stats;)V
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

    .line 750
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$12;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 1

    .line 752
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v0, p0, p1}, Landroid/graphics/Outline;->setOval(IIII)V

    return-void
.end method
