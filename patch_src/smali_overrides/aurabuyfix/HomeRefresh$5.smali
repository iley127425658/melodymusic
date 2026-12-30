.class final Laurabuyfix/HomeRefresh$5;
.super Ljava/lang/Object;
.source "HomeRefresh.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRefresh;->startRefresh(Laurabuyfix/HomeRefresh$Holder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/HomeRefresh$Holder;

.field final synthetic val$loadingF:Ljava/lang/reflect/Field;

.field final synthetic val$qrecCls:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;Laurabuyfix/HomeRefresh$Holder;Ljava/lang/reflect/Field;)V
    .locals 0

    .line 194
    iput-object p1, p0, Laurabuyfix/HomeRefresh$5;->val$qrecCls:Ljava/lang/Class;

    iput-object p2, p0, Laurabuyfix/HomeRefresh$5;->val$h:Laurabuyfix/HomeRefresh$Holder;

    iput-object p3, p0, Laurabuyfix/HomeRefresh$5;->val$loadingF:Ljava/lang/reflect/Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 198
    :try_start_0
    iget-object v2, p0, Laurabuyfix/HomeRefresh$5;->val$qrecCls:Ljava/lang/Class;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-string v5, "v50"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Laurabuyfix/HomeRefresh$5;->val$h:Laurabuyfix/HomeRefresh$Holder;

    iget-object v5, v5, Laurabuyfix/HomeRefresh$Holder;->app:Ljava/lang/Object;

    aput-object v5, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 199
    iget-object v4, p0, Laurabuyfix/HomeRefresh$5;->val$loadingF:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 200
    check-cast v2, Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    const-string v3, "AuraHomeRefresh"

    const-string v4, "qqrec run err"

    .line 202
    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    :try_start_1
    iget-object v2, p0, Laurabuyfix/HomeRefresh$5;->val$loadingF:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_0
    const/16 v2, 0x96

    if-ge v1, v2, :cond_1

    .line 207
    :try_start_2
    iget-object v2, p0, Laurabuyfix/HomeRefresh$5;->val$loadingF:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v2, 0x64

    .line 208
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const-wide/16 v0, 0x17c

    .line 210
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 212
    :catchall_2
    invoke-static {}, Laurabuyfix/HomeRefresh;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/HomeRefresh$5$1;

    invoke-direct {v1, p0}, Laurabuyfix/HomeRefresh$5$1;-><init>(Laurabuyfix/HomeRefresh$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
