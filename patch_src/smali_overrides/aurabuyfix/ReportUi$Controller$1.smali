.class Laurabuyfix/ReportUi$Controller$1;
.super Ljava/lang/Object;
.source "ReportUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$refreshBtn:Laurabuyfix/NativeGlassView;


# direct methods
.method constructor <init>(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V
    .locals 0

    .line 244
    iput-object p1, p0, Laurabuyfix/ReportUi$Controller$1;->this$0:Laurabuyfix/ReportUi$Controller;

    iput-object p2, p0, Laurabuyfix/ReportUi$Controller$1;->val$refreshBtn:Laurabuyfix/NativeGlassView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 246
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$1;->this$0:Laurabuyfix/ReportUi$Controller;

    const/4 v0, 0x1

    iput-boolean v0, p1, Laurabuyfix/ReportUi$Controller;->manualPicked:Z

    .line 247
    iget-object p1, p0, Laurabuyfix/ReportUi$Controller$1;->this$0:Laurabuyfix/ReportUi$Controller;

    iget-object v0, p0, Laurabuyfix/ReportUi$Controller$1;->val$refreshBtn:Laurabuyfix/NativeGlassView;

    invoke-static {p1, v0}, Laurabuyfix/ReportUi$Controller;->access$100(Laurabuyfix/ReportUi$Controller;Laurabuyfix/NativeGlassView;)V

    .line 248
    invoke-static {}, Laurabuyfix/ReportData;->refreshRecords()V

    .line 249
    iget-object p0, p0, Laurabuyfix/ReportUi$Controller$1;->this$0:Laurabuyfix/ReportUi$Controller;

    invoke-virtual {p0}, Laurabuyfix/ReportUi$Controller;->loadStatsAsync()V

    return-void
.end method
