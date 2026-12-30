.class Laurabuyfix/ReportUi$Controller$5;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V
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

    .line 317
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$5;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabSelected(I)V
    .locals 2

    .line 319
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$5;->this$0:Laurabuyfix/ReportUi$Controller;

    const/4 v1, 0x1

    iput-boolean v1, v0, Laurabuyfix/ReportUi$Controller;->manualPicked:Z

    .line 320
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$5;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller;->tabModes:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Laurabuyfix/ReportUi$Controller;->switchRange(I)V

    return-void
.end method
