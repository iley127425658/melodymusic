.class public Laurabuyfix/ShowWebTask;
.super Ljava/lang/Object;
.source "ShowWebTask.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static schedule(Landroid/view/ViewGroup;J)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 12
    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Laurabuyfix/ShowWebTask$1;

    invoke-direct {v1, p0}, Laurabuyfix/ShowWebTask$1;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
