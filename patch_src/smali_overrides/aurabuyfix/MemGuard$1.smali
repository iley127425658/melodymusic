.class Laurabuyfix/MemGuard$1;
.super Ljava/lang/Object;
.source "MemGuard.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MemGuard;->ensureInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    return-void
.end method

.method public onLowMemory()V
    .registers 2

    const/4 v0, 0x0

    .line 46
    # invokes: Laurabuyfix/MemGuard;->submitTrim(I)V
    invoke-static {v0}, Laurabuyfix/MemGuard;->access$000(I)V

    .line 47
    :try_start_4
    invoke-static {}, Laurabuyfix/ModelIdleGuard;->checkNow()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_7

    :catchall_7
    return-void
.end method

.method public onTrimMemory(I)V
    .registers 6

    const/16 v0, 0x50

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p1, v0, :cond_8

    move v0, v1

    goto :goto_9

    :cond_8
    move v0, v2

    :goto_9
    const/16 v3, 0x28

    if-lt p1, v3, :cond_e

    goto :goto_f

    :cond_e
    move v1, v2

    :goto_f
    const/16 v3, 0x14

    if-lt p1, v3, :cond_14

    goto :goto_18

    :cond_14
    if-nez v1, :cond_18

    if-eqz v0, :cond_23

    :cond_18
    :goto_18
    if-eqz v0, :cond_1b

    goto :goto_20

    :cond_1b
    if-eqz v1, :cond_1f

    const/4 v2, 0x4

    goto :goto_20

    :cond_1f
    const/4 v2, 0x2

    .line 39
    :goto_20
    # invokes: Laurabuyfix/MemGuard;->submitTrim(I)V
    invoke-static {v2}, Laurabuyfix/MemGuard;->access$000(I)V

    :cond_23
    if-eqz v1, :cond_28

    .line 42
    :try_start_25
    invoke-static {}, Laurabuyfix/ModelIdleGuard;->checkNow()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_28

    :catchall_28
    :cond_28
    return-void
.end method
