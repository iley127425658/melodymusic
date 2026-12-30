.class Laurabuyfix/UpstreamHub$6;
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

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 112
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 113
    invoke-static {v0}, Laurabuyfix/HighRefreshRate;->applyTo(Landroid/app/Activity;)V

    :cond_9
    return-void
.end method
