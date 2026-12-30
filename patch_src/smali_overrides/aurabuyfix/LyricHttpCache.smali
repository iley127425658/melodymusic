.class public Laurabuyfix/LyricHttpCache;
.super Ljava/lang/Object;
.source "LyricHttpCache.java"


# static fields
.field private static final CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_ENTRIES:I = 0x40

.field private static final TTL_MS:J = 0x927c0L


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 9
    new-instance v0, Laurabuyfix/LyricHttpCache$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, v3, v1, v2}, Laurabuyfix/LyricHttpCache$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/LyricHttpCache;->CACHE:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearAll()V
    .registers 2

    .line 45
    sget-object v0, Laurabuyfix/LyricHttpCache;->CACHE:Ljava/util/Map;

    monitor-enter v0

    :try_start_3
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_b

    .line 46
    invoke-static {}, Laurabuyfix/LyricDiskCache;->clearAllAsync()V

    return-void

    :catchall_b
    move-exception v1

    .line 45
    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x0

    if-eqz p0, :cond_5d

    .line 16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_5d

    .line 17
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 18
    sget-object v3, Laurabuyfix/LyricHttpCache;->CACHE:Ljava/util/Map;

    monitor-enter v3

    .line 19
    :try_start_11
    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    if-eqz v4, :cond_37

    const/4 v5, 0x0

    .line 21
    aget-object v5, v4, v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/4 v7, 0x1

    .line 22
    aget-object v4, v4, v7

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_34

    sub-long v5, v1, v5

    const-wide/32 v7, 0x927c0

    cmp-long v5, v5, v7

    if-gez v5, :cond_34

    .line 23
    monitor-exit v3

    return-object v4

    .line 24
    :cond_34
    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    :cond_37
    monitor-exit v3
    :try_end_38
    .catchall {:try_start_11 .. :try_end_38} :catchall_5a

    .line 27
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_59

    .line 28
    invoke-static {v4}, Laurabuyfix/LyricDiskCache;->isCacheable(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_59

    .line 29
    monitor-enter v3

    :try_start_45
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3
    :try_end_51
    .catchall {:try_start_45 .. :try_end_51} :catchall_57

    .line 30
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->clearNeg(Ljava/lang/String;)V

    return-object v4

    .line 29
    :goto_55
    :try_start_55
    monitor-exit v3
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_57

    throw p0

    :catchall_57
    move-exception p0

    goto :goto_55

    :cond_59
    return-object v0

    :catchall_5a
    move-exception p0

    .line 26
    :try_start_5b
    monitor-exit v3
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5a

    throw p0

    :cond_5d
    :goto_5d
    return-object v0
.end method

.method public static put(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :cond_2e

    .line 37
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2e

    .line 38
    :cond_9
    invoke-static {p1}, Laurabuyfix/LyricDiskCache;->isCacheable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 39
    :cond_10
    sget-object v0, Laurabuyfix/LyricHttpCache;->CACHE:Ljava/util/Map;

    monitor-enter v0

    :try_start_13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_13 .. :try_end_23} :catchall_2c

    .line 40
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->clearNeg(Ljava/lang/String;)V

    .line 41
    invoke-static {p0, p1}, Laurabuyfix/LyricDiskCache;->putAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 39
    :goto_2a
    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2c

    throw p0

    :catchall_2c
    move-exception p0

    goto :goto_2a

    :cond_2e
    :goto_2e
    return-void
.end method
