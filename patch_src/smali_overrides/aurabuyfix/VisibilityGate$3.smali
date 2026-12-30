.class Laurabuyfix/VisibilityGate$3;
.super Ljava/lang/Object;
.source "VisibilityGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VisibilityGate;->notifyListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    # getter for: Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$400()Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 135
    :try_start_a
    # getter for: Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$400()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_14
    if-ltz v2, :cond_36

    .line 136
    # getter for: Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$400()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    if-nez v3, :cond_30

    .line 137
    # getter for: Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;
    invoke-static {}, Laurabuyfix/VisibilityGate;->access$400()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_33

    .line 138
    :cond_30
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_33
    add-int/lit8 v2, v2, -0x1

    goto :goto_14

    .line 140
    :cond_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_a .. :try_end_37} :catchall_4c

    .line 141
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_3b
    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 142
    :try_start_47
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_3b

    goto :goto_3b

    :cond_4b
    return-void

    :catchall_4c
    move-exception v0

    .line 140
    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw v0
.end method
