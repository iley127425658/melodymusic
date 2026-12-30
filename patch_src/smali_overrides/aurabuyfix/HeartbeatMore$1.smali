.class final Laurabuyfix/HeartbeatMore$1;
.super Ljava/lang/Object;
.source "HeartbeatMore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/HeartbeatMore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 24
    const-class v0, Laurabuyfix/HeartbeatMore;

    monitor-enter v0

    .line 25
    :try_start_0
    invoke-static {}, Laurabuyfix/HeartbeatMore;->access$000()Ljava/lang/Object;

    move-result-object v1

    .line 26
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    if-eqz v1, :cond_0

    invoke-static {v1}, Laurabuyfix/HeartbeatMore;->access$100(Ljava/lang/Object;)V

    .line 28
    :cond_0
    return-void

    .line 26
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
