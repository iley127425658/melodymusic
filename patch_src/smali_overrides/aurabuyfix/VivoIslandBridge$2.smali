.class final Laurabuyfix/VivoIslandBridge$2;
.super Ljava/lang/Object;
.source "VivoIslandBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VivoIslandBridge;->onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 340
    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 341
    :cond_0
    invoke-static {}, Laurabuyfix/VivoIslandBridge;->access$000()Landroid/media/session/MediaSession;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/VivoIslandBridge;->access$100(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V

    .line 342
    return-void
.end method
