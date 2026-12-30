.class final Laurabuyfix/LikePl$5;
.super Ljava/lang/Object;
.source "LikePl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePl;->maybeInitialSyncOnce(Ljava/lang/Object;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$plat:Ljava/lang/String;

.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 528
    iput-object p1, p0, Laurabuyfix/LikePl$5;->val$v50:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/LikePl$5;->val$plat:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    const/16 v2, 0x19

    const-string v3, "AuraLikePl"

    const/4 v4, 0x0

    if-gt v1, v2, :cond_4

    .line 532
    :try_start_0
    invoke-static {}, Laurabuyfix/LikePl;->access$200()Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v5, "sync_once_done_v1"

    .line 533
    invoke-interface {v2, v5, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 550
    :goto_1
    invoke-static {}, Laurabuyfix/LikePl;->access$700()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 534
    :cond_0
    :try_start_1
    iget-object v2, p0, Laurabuyfix/LikePl$5;->val$v50:Ljava/lang/Object;

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {}, Laurabuyfix/LikePl;->access$300()Ljava/lang/Object;

    move-result-object v2

    .line 535
    :goto_2
    iget-object v5, p0, Laurabuyfix/LikePl$5;->val$plat:Ljava/lang/String;

    invoke-static {v2, v5, v1, v4}, Laurabuyfix/LikePl;->access$400(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object v5

    .line 536
    iget-object v6, p0, Laurabuyfix/LikePl$5;->val$plat:Ljava/lang/String;

    invoke-static {v2, v6}, Laurabuyfix/LikePl;->access$500(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    if-eqz v5, :cond_3

    .line 537
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    if-lez v2, :cond_2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    int-to-double v6, v6

    int-to-double v8, v2

    const-wide/high16 v10, 0x3fe8000000000000L    # 0.75

    mul-double/2addr v8, v10

    cmpl-double v2, v6, v8

    if-ltz v2, :cond_3

    .line 538
    :cond_2
    invoke-static {v5}, Laurabuyfix/LikePl;->access$600(Ljava/util/List;)I

    move-result v2

    if-ltz v2, :cond_3

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initial sync succeeded plat="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Laurabuyfix/LikePl$5;->val$plat:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " count="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " attempt="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_3
    const-wide/16 v5, 0xdac

    .line 544
    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 546
    :cond_4
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initial sync not completed yet for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Laurabuyfix/LikePl$5;->val$plat:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " (will retry on next visit or manual tap)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :goto_3
    :try_start_4
    const-string v0, "auto sync err"

    .line 548
    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 550
    :goto_4
    invoke-static {}, Laurabuyfix/LikePl;->access$700()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_1
    move-exception p0

    invoke-static {}, Laurabuyfix/LikePl;->access$700()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 551
    throw p0
.end method
