.class Laurabuyfix/ReportPatch$1;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 61
    # invokes: Laurabuyfix/ReportPatch;->applySafe()V
    invoke-static {}, Laurabuyfix/ReportPatch;->access$000()V

    return-void
.end method
