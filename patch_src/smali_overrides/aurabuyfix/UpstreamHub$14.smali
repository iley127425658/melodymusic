.class Laurabuyfix/UpstreamHub$14;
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

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 148
    new-instance v0, Laurabuyfix/UpstreamHub$14$1;

    invoke-direct {v0, p0}, Laurabuyfix/UpstreamHub$14$1;-><init>(Laurabuyfix/UpstreamHub$14;)V

    invoke-static {v0}, Laurabuyfix/HubDialogs;->showListenBrainzDialog(Ljava/lang/Runnable;)V

    return-void
.end method
