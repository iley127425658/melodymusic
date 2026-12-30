.class Laurabuyfix/ListenStatTracker$1;
.super Ljava/lang/Object;
.source "ListenStatTracker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ListenStatTracker;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 84
    :try_start_0
    # invokes: Laurabuyfix/ListenStatTracker;->tick()V
    invoke-static {}, Laurabuyfix/ListenStatTracker;->access$000()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    .line 86
    # invokes: Laurabuyfix/ListenStatTracker;->logErr(Ljava/lang/Throwable;)V
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->access$100(Ljava/lang/Throwable;)V

    .line 88
    :goto_8
    # getter for: Laurabuyfix/ListenStatTracker;->sHandler:Landroid/os/Handler;
    invoke-static {}, Laurabuyfix/ListenStatTracker;->access$200()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_13

    const-wide/16 v1, 0x3e8

    .line 89
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_13
    return-void
.end method
