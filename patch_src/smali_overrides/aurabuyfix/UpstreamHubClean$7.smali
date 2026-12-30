.class Laurabuyfix/UpstreamHubClean$7;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->renderGroupLyrics(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 183
    invoke-static {v0, v1}, Laurabuyfix/AmbientSheet;->showDialog(Ljava/lang/Runnable;Z)V

    return-void
.end method
