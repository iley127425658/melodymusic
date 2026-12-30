.class Laurabuyfix/ReportUi$Controller$9$1;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/ReportUi$Controller$9;

.field final synthetic val$st:Laurabuyfix/ReportData$Stats;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller$9;Laurabuyfix/ReportData$Stats;)V
    .locals 0

    .line 599
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$9$1;->this$1:Laurabuyfix/ReportUi$Controller$9;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$9$1;->val$st:Laurabuyfix/ReportData$Stats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 601
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$9$1;->this$1:Laurabuyfix/ReportUi$Controller$9;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$9;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-boolean v0, v0, Laurabuyfix/ReportUi$Controller;->disposed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$9$1;->this$1:Laurabuyfix/ReportUi$Controller$9;

    iget v0, v0, Laurabuyfix/ReportUi$Controller$9;->val$token:I

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$9$1;->this$1:Laurabuyfix/ReportUi$Controller$9;

    iget-object v1, v1, Laurabuyfix/ReportUi$Controller$9;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-static {v1}, Laurabuyfix/ReportUi$Controller;->access$600(Laurabuyfix/ReportUi$Controller;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 602
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$9$1;->this$1:Laurabuyfix/ReportUi$Controller$9;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$9;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$9$1;->val$st:Laurabuyfix/ReportData$Stats;

    invoke-virtual {v0, p0}, Laurabuyfix/ReportUi$Controller;->renderStats(Laurabuyfix/ReportData$Stats;)V

    :cond_1
    :goto_0
    return-void
.end method
