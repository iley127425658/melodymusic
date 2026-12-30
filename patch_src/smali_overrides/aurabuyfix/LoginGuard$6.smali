.class Laurabuyfix/LoginGuard$6;
.super Ljava/lang/Object;
.source "LoginGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginGuard;->onKugouSavedRefresh()Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 272
    new-instance v0, Laurabuyfix/LoginGuard$6$1;

    invoke-direct {v0, p0}, Laurabuyfix/LoginGuard$6$1;-><init>(Laurabuyfix/LoginGuard$6;)V

    const-wide/16 v1, 0xfa

    invoke-static {v0, v1, v2}, Laurabuyfix/HubEnv;->postDelayedUi(Ljava/lang/Runnable;J)V

    return-void
.end method
