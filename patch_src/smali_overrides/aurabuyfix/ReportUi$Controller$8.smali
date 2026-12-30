.class Laurabuyfix/ReportUi$Controller$8;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportUi$Controller;->loadStatsAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportUi$Controller;

.field final synthetic val$mode:I

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;II)V
    .locals 0

    .line 573
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iput p2, p0, Laurabuyfix/ReportUi$Controller$8;->val$mode:I

    iput p3, p0, Laurabuyfix/ReportUi$Controller$8;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 575
    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$8;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object v0, v0, Laurabuyfix/ReportUi$Controller;->ctx:Landroid/content/Context;

    iget v1, p0, Laurabuyfix/ReportUi$Controller$8;->val$mode:I

    invoke-static {v0, v1}, Laurabuyfix/ReportData;->compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;

    move-result-object v0

    .line 576
    invoke-static {}, Laurabuyfix/ReportUi;->access$700()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Laurabuyfix/ReportUi$Controller$8$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/ReportUi$Controller$8$1;-><init>(Laurabuyfix/ReportUi$Controller$8;Laurabuyfix/ReportData$Stats;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
