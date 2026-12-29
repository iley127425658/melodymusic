.class Laurabuyfix/GhUpdater$1;
.super Ljava/lang/Object;
.source "GhUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/GhUpdater;->checkAsync(Landroid/content/Context;Laurabuyfix/GhUpdater$CheckCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/GhUpdater$CheckCallback;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$localVc:J

.field final synthetic val$localVn:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;JLandroid/os/Handler;Laurabuyfix/GhUpdater$CheckCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Laurabuyfix/GhUpdater$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/GhUpdater$1;->val$localVn:Ljava/lang/String;

    iput-wide p3, p0, Laurabuyfix/GhUpdater$1;->val$localVc:J

    iput-object p5, p0, Laurabuyfix/GhUpdater$1;->val$h:Landroid/os/Handler;

    iput-object p6, p0, Laurabuyfix/GhUpdater$1;->val$cb:Laurabuyfix/GhUpdater$CheckCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 141
    :try_start_0
    iget-object v0, p0, Laurabuyfix/GhUpdater$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Laurabuyfix/GhUpdater$1;->val$localVn:Ljava/lang/String;

    iget-wide v2, p0, Laurabuyfix/GhUpdater$1;->val$localVc:J

    invoke-static {v0, v1, v2, v3}, Laurabuyfix/GhUpdater;->access$000(Landroid/content/Context;Ljava/lang/String;J)Laurabuyfix/GhUpdater$Info;

    move-result-object v0

    .line 142
    iget-object v1, v0, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-static {v1}, Laurabuyfix/GhUpdater;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    iget-object v1, p0, Laurabuyfix/GhUpdater$1;->val$h:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/GhUpdater$1$1;

    invoke-direct {v2, p0, v0}, Laurabuyfix/GhUpdater$1$1;-><init>(Laurabuyfix/GhUpdater$1;Laurabuyfix/GhUpdater$Info;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 150
    iget-object v1, p0, Laurabuyfix/GhUpdater$1;->val$h:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/GhUpdater$1$2;

    invoke-direct {v2, p0, v0}, Laurabuyfix/GhUpdater$1$2;-><init>(Laurabuyfix/GhUpdater$1;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method
