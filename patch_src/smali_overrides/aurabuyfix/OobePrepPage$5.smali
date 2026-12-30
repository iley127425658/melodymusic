.class Laurabuyfix/OobePrepPage$5;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage;->startPermissionWatch(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobePrepPage;

.field final synthetic val$fromSettings:Z

.field final synthetic val$perm:Ljava/lang/String;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;Ljava/lang/String;ZJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 214
    iput-object p1, p0, Laurabuyfix/OobePrepPage$5;->this$0:Laurabuyfix/OobePrepPage;

    iput-object p2, p0, Laurabuyfix/OobePrepPage$5;->val$perm:Ljava/lang/String;

    iput-boolean p3, p0, Laurabuyfix/OobePrepPage$5;->val$fromSettings:Z

    iput-wide p4, p0, Laurabuyfix/OobePrepPage$5;->val$start:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 216
    iget-object v0, p0, Laurabuyfix/OobePrepPage$5;->this$0:Laurabuyfix/OobePrepPage;

    iget-object v1, p0, Laurabuyfix/OobePrepPage$5;->val$perm:Ljava/lang/String;

    # invokes: Laurabuyfix/OobePrepPage;->isGranted(Ljava/lang/String;)Z
    invoke-static {v0, v1}, Laurabuyfix/OobePrepPage;->access$300(Laurabuyfix/OobePrepPage;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 218
    # getter for: Laurabuyfix/OobePrepPage;->sDeniedOnce:Ljava/util/Set;
    invoke-static {}, Laurabuyfix/OobePrepPage;->access$400()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/OobePrepPage$5;->val$perm:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 219
    iget-object v0, p0, Laurabuyfix/OobePrepPage$5;->this$0:Laurabuyfix/OobePrepPage;

    # getter for: Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {v0}, Laurabuyfix/OobePrepPage;->access$500(Laurabuyfix/OobePrepPage;)Laurabuyfix/OobeFlowView;

    move-result-object v0

    invoke-virtual {v0}, Laurabuyfix/OobeFlowView;->refreshCurrentPage()V

    return-void

    .line 222
    :cond_1d
    iget-boolean v0, p0, Laurabuyfix/OobePrepPage$5;->val$fromSettings:Z

    if-eqz v0, :cond_39

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Laurabuyfix/OobePrepPage$5;->val$start:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-gez v0, :cond_39

    .line 223
    iget-object v0, p0, Laurabuyfix/OobePrepPage$5;->this$0:Laurabuyfix/OobePrepPage;

    # getter for: Laurabuyfix/OobePrepPage;->mHandler:Landroid/os/Handler;
    invoke-static {v0}, Laurabuyfix/OobePrepPage;->access$600(Laurabuyfix/OobePrepPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x258

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_39
    return-void
.end method
