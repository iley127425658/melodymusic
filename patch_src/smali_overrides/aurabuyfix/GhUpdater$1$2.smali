.class Laurabuyfix/GhUpdater$1$2;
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

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Laurabuyfix/GhUpdater$1;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Laurabuyfix/GhUpdater$1$2;->this$0:Laurabuyfix/GhUpdater$1;

    iput-object p2, p0, Laurabuyfix/GhUpdater$1$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 153
    iget-object v0, p0, Laurabuyfix/GhUpdater$1$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 154
    iget-object v1, p0, Laurabuyfix/GhUpdater$1$2;->this$0:Laurabuyfix/GhUpdater$1;

    iget-object v1, v1, Laurabuyfix/GhUpdater$1;->val$cb:Laurabuyfix/GhUpdater$CheckCallback;

    if-nez v0, :cond_0

    iget-object v0, p0, Laurabuyfix/GhUpdater$1$2;->val$e:Ljava/lang/Exception;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Laurabuyfix/GhUpdater$CheckCallback;->onResult(Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V

    return-void
.end method
