.class Laurabuyfix/LoginGuard$6$1;
.super Ljava/lang/Object;
.source "LoginGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginGuard$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LoginGuard$6;


# direct methods
.method constructor <init>(Laurabuyfix/LoginGuard$6;)V
    .locals 0

    .line 272
    iput-object p1, p0, Laurabuyfix/LoginGuard$6$1;->this$0:Laurabuyfix/LoginGuard$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 273
    invoke-static {v0}, Laurabuyfix/LoginGuard;->showPanel(Ljava/lang/Runnable;)V

    return-void
.end method
