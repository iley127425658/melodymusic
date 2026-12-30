.class Laurabuyfix/LoginGuard$1;
.super Ljava/lang/Object;
.source "LoginGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginGuard;->showPanel(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onClose:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Laurabuyfix/LoginGuard$1;->val$onClose:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 129
    iget-object v0, p0, Laurabuyfix/LoginGuard$1;->val$onClose:Ljava/lang/Runnable;

    invoke-static {v0}, Laurabuyfix/LoginGuard;->showPanel(Ljava/lang/Runnable;)V

    return-void
.end method
