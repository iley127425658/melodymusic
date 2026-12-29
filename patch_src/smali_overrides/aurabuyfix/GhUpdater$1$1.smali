.class Laurabuyfix/GhUpdater$1$1;
.super Ljava/lang/Object;
.source "GhUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/GhUpdater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/GhUpdater$1;

.field final synthetic val$info:Laurabuyfix/GhUpdater$Info;


# direct methods
.method constructor <init>(Laurabuyfix/GhUpdater$1;Laurabuyfix/GhUpdater$Info;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Laurabuyfix/GhUpdater$1$1;->this$0:Laurabuyfix/GhUpdater$1;

    iput-object p2, p0, Laurabuyfix/GhUpdater$1$1;->val$info:Laurabuyfix/GhUpdater$Info;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 146
    iget-object v0, p0, Laurabuyfix/GhUpdater$1$1;->this$0:Laurabuyfix/GhUpdater$1;

    iget-object v0, v0, Laurabuyfix/GhUpdater$1;->val$cb:Laurabuyfix/GhUpdater$CheckCallback;

    iget-object v1, p0, Laurabuyfix/GhUpdater$1$1;->val$info:Laurabuyfix/GhUpdater$Info;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Laurabuyfix/GhUpdater$CheckCallback;->onResult(Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V

    return-void
.end method
