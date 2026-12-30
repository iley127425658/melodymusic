.class Laurabuyfix/MotionFx$5;
.super Ljava/lang/Object;
.source "MotionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MotionFx;->notifyChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 185
    # getter for: Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/MotionFx;->access$300()Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    .line 186
    :try_start_5
    new-instance v1, Ljava/util/ArrayList;

    # getter for: Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/MotionFx;->access$300()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 187
    # getter for: Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/MotionFx;->access$300()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_18
    if-ltz v2, :cond_34

    .line 188
    # getter for: Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/MotionFx;->access$300()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_31

    # getter for: Laurabuyfix/MotionFx;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/MotionFx;->access$300()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_31
    add-int/lit8 v2, v2, -0x1

    goto :goto_18

    .line 190
    :cond_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_52

    .line 191
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_39
    :cond_39
    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 193
    :try_start_45
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    if-eqz v1, :cond_39

    .line 194
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_50
    .catchall {:try_start_45 .. :try_end_50} :catchall_39

    goto :goto_39

    :cond_51
    return-void

    :catchall_52
    move-exception v1

    .line 190
    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    throw v1
.end method
