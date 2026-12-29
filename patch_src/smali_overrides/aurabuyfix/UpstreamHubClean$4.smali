.class Laurabuyfix/UpstreamHubClean$4;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->renderFlatRows(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 154
    invoke-static {v0}, Laurabuyfix/LoginGuard;->showPanel(Ljava/lang/Runnable;)V

    return-void
.end method
