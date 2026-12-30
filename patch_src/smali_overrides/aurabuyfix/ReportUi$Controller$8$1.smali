.class Laurabuyfix/ReportUi$Controller$8$1;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/ReportUi$Controller$8;

.field final synthetic val$st:Laurabuyfix/ReportData$Stats;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller$8;Laurabuyfix/ReportData$Stats;)V
    .locals 0

    .line 576
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$8$1;->val$st:Laurabuyfix/ReportData$Stats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 578
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-boolean v0, v0, Laurabuyfix/ReportUi$Controller;->disposed:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget v0, v0, Laurabuyfix/ReportUi$Controller$8;->val$token:I

    iget-object v1, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v1, v1, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-static {v1}, Laurabuyfix/ReportUi$Controller;->access$600(Laurabuyfix/ReportUi$Controller;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 579
    :cond_0
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-boolean v0, v0, Laurabuyfix/ReportUi$Controller;->firstLoaded:Z

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-boolean v0, v0, Laurabuyfix/ReportUi$Controller;->manualPicked:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->val$st:Laurabuyfix/ReportData$Stats;

    iget v0, v0, Laurabuyfix/ReportData$Stats;->totalPlays:I

    if-nez v0, :cond_3

    .line 580
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget v0, v0, Laurabuyfix/ReportUi$Controller$8;->val$mode:I

    const/4 v2, 0x2

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget v0, v0, Laurabuyfix/ReportUi$Controller$8;->val$mode:I

    if-ne v0, v2, :cond_2

    const/4 v2, 0x3

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_3

    .line 582
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-virtual {p0, v2}, Laurabuyfix/ReportUi$Controller;->switchRange(I)V

    return-void

    .line 584
    :cond_3
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-boolean v1, v0, Laurabuyfix/ReportUi$Controller;->firstLoaded:Z

    .line 585
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8$1;->this$1:Laurabuyfix/ReportUi$Controller$8;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$8$1;->val$st:Laurabuyfix/ReportData$Stats;

    invoke-virtual {v0, p0}, Laurabuyfix/ReportUi$Controller;->renderStats(Laurabuyfix/ReportData$Stats;)V

    :cond_4
    :goto_1
    return-void
.end method
