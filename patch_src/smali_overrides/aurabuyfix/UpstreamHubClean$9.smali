.class Laurabuyfix/UpstreamHubClean$9;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHubClean;->renderGroupSourceLogin(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 195
    invoke-static {}, Laurabuyfix/LoginHealth;->showHealthPanel()V

    return-void
.end method
