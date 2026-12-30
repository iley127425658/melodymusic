.class Laurabuyfix/UpstreamHub$9;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->renderInner(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 126
    invoke-static {}, Laurabuyfix/HubDialogs;->showQqDownloadDialog()V

    return-void
.end method
