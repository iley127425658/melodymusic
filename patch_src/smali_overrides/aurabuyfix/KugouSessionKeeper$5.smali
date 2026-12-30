.class Laurabuyfix/KugouSessionKeeper$5;
.super Ljava/lang/Object;
.source "KugouSessionKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouSessionKeeper;->ensureUiLoginState(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$forceRefresh:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Laurabuyfix/KugouSessionKeeper$5;->val$ctx:Landroid/content/Context;

    iput-boolean p2, p0, Laurabuyfix/KugouSessionKeeper$5;->val$forceRefresh:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 303
    const-string v0, ""

    :try_start_0
    iget-object v1, p0, Laurabuyfix/KugouSessionKeeper$5;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->access$200(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 304
    :cond_0
    iget-object v1, p0, Laurabuyfix/KugouSessionKeeper$5;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kugouCookie"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 305
    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->hasRealKugouCookie(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 306
    :cond_1
    invoke-static {}, Laurabuyfix/KugouSessionKeeper;->access$600()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 307
    if-nez v2, :cond_2

    return-void

    .line 311
    :cond_2
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "S4"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 312
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 313
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Laurabuyfix/KugouSessionKeeper;->access$700(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 314
    :catchall_0
    move-exception v3

    :goto_0
    nop

    .line 317
    nop

    .line 319
    const/4 v3, 0x1

    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "w3"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 320
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 321
    invoke-static {v4}, Laurabuyfix/KugouSessionKeeper;->access$800(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 322
    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    .line 323
    :goto_1
    if-nez v5, :cond_9

    .line 324
    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->access$900(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 325
    nop

    .line 326
    const-string v5, "userid"

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 327
    const-wide/16 v6, 0x0

    if-eqz v5, :cond_4

    :try_start_3
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v5

    .line 328
    :cond_4
    move-wide v8, v6

    :goto_2
    cmp-long v5, v8, v6

    if-gtz v5, :cond_5

    .line 329
    :try_start_4
    const-string v5, "KugooID"

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 330
    if-eqz v1, :cond_5

    :try_start_5
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v1

    .line 332
    :cond_5
    :goto_3
    :try_start_6
    iget-object v1, p0, Laurabuyfix/KugouSessionKeeper$5;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Laurabuyfix/KugouSessionKeeper;->access$300(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 333
    const-string v5, "kugouNickname"

    invoke-interface {v1, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 334
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_7

    :cond_6
    const-string v5, "\u9177\u72d7\u7528\u6237"

    .line 335
    :cond_7
    const-string v6, "kugouAvatar"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 336
    if-nez v1, :cond_8

    goto :goto_4

    :cond_8
    move-object v0, v1

    .line 337
    :goto_4
    const-string v1, "mq0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 338
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const-class v10, Ljava/lang/String;

    filled-new-array {v6, v7, v10}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v6, v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 339
    invoke-static {v4, v0}, Laurabuyfix/KugouSessionKeeper;->access$700(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    .line 341
    :catchall_3
    move-exception v0

    :cond_9
    :goto_5
    nop

    .line 344
    :try_start_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 345
    iget-boolean v4, p0, Laurabuyfix/KugouSessionKeeper$5;->val$forceRefresh:Z

    if-eqz v4, :cond_a

    const-wide/16 v4, 0x4e20

    goto :goto_6

    :cond_a
    const-wide/32 v4, 0x15f90

    .line 346
    :goto_6
    iget-boolean v6, p0, Laurabuyfix/KugouSessionKeeper$5;->val$forceRefresh:Z

    if-nez v6, :cond_b

    if-nez v3, :cond_b

    invoke-static {}, Laurabuyfix/KugouSessionKeeper;->access$1000()J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/32 v8, 0x2bf20

    cmp-long v3, v6, v8

    if-ltz v3, :cond_c

    :cond_b
    invoke-static {}, Laurabuyfix/KugouSessionKeeper;->access$1000()J

    move-result-wide v6

    sub-long v6, v0, v6

    cmp-long v3, v6, v4

    if-ltz v3, :cond_c

    .line 347
    invoke-static {v0, v1}, Laurabuyfix/KugouSessionKeeper;->access$1002(J)J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 349
    :try_start_8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "b4"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 350
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_7

    .line 351
    :catchall_4
    move-exception v0

    :goto_7
    goto :goto_8

    .line 353
    :catchall_5
    move-exception v0

    :cond_c
    :goto_8
    nop

    .line 354
    return-void
.end method
