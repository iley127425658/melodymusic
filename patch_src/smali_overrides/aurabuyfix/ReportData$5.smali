.class final Laurabuyfix/ReportData$5;
.super Ljava/lang/Object;
.source "ReportData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 348
    invoke-static {}, Laurabuyfix/ReportData;->access$000()Laurabuyfix/ReportData$DataUpdated;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 349
    invoke-interface {p0}, Laurabuyfix/ReportData$DataUpdated;->onDataUpdated()V

    :cond_0
    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V

    return-void
.end method
