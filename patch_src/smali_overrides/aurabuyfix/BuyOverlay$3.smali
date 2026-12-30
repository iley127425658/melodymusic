.class final Laurabuyfix/BuyOverlay$3;
.super Ljava/lang/Object;
.source "BuyOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyOverlay;->onMyPageComposedInternalDelay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 p0, 0x0

    .line 304
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->access$502(Z)Z

    .line 305
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Laurabuyfix/BuyOverlay;->access$600()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x708

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    .line 307
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$700()V

    goto :goto_0

    .line 309
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->access$800()V

    :goto_0
    return-void
.end method
