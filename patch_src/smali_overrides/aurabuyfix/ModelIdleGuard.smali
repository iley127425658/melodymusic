.class public final Laurabuyfix/ModelIdleGuard;
.super Ljava/lang/Object;
.source "ModelIdleGuard.java"


# static fields
.field private static final IDLE_LIMIT_MS:J = 0xea60L

.field private static fCloseM:Ljava/lang/reflect/Field;

.field private static fEngine:Ljava/lang/reflect/Field;

.field private static fLoadFailed:Ljava/lang/reflect/Field;

.field private static fLoading:Ljava/lang/reflect/Field;

.field private static fModel:Ljava/lang/reflect/Field;

.field private static fTarget:Ljava/lang/reflect/Field;

.field private static mClose:Ljava/lang/reflect/Method;

.field private static mPreload:Ljava/lang/reflect/Method;

.field private static sCls:Ljava/lang/Class;

.field private static volatile sLastBusyMs:J

.field private static volatile sLastReleaseMs:J

.field private static volatile sLastReloadReqMs:J

.field private static final sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/ModelIdleGuard;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    const-wide/16 v0, 0x0

    .line 15
    sput-wide v0, Laurabuyfix/ModelIdleGuard;->sLastReleaseMs:J

    .line 16
    sput-wide v0, Laurabuyfix/ModelIdleGuard;->sLastReloadReqMs:J

    const/4 v0, 0x0

    .line 18
    sput-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    .line 19
    sput-object v0, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fModel:Ljava/lang/reflect/Field;

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fTarget:Ljava/lang/reflect/Field;

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fLoadFailed:Ljava/lang/reflect/Field;

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fCloseM:Ljava/lang/reflect/Field;

    .line 20
    sput-object v0, Laurabuyfix/ModelIdleGuard;->mPreload:Ljava/lang/reflect/Method;

    .line 21
    sput-object v0, Laurabuyfix/ModelIdleGuard;->mClose:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkNow()V
    .locals 7

    .line 63
    sget-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    if-eqz v0, :cond_4

    sget-object v0, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_4

    sget-object v0, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_4

    sget-object v1, Laurabuyfix/ModelIdleGuard;->fTarget:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 65
    :try_start_0
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    .line 66
    sget-object v2, Laurabuyfix/ModelIdleGuard;->fTarget:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v2

    .line 67
    sget-object v3, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    if-nez v0, :cond_3

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 76
    sput-wide v3, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    return-void

    .line 81
    :cond_2
    sget-wide v0, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    sub-long v0, v3, v0

    const-wide/32 v5, 0xea60

    cmp-long v0, v0, v5

    if-ltz v0, :cond_4

    .line 82
    invoke-static {v3, v4}, Laurabuyfix/ModelIdleGuard;->releaseEngineLocked(J)V

    goto :goto_1

    .line 71
    :cond_3
    :goto_0
    sput-wide v3, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    if-eqz v2, :cond_4

    const/4 v0, 0x1

    .line 72
    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->onTargetChanged(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_1
    return-void
.end method

.method public static ensureStarted()V
    .locals 8

    .line 26
    sget-object v0, Laurabuyfix/ModelIdleGuard;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 28
    :cond_0
    :try_start_0
    const-string v0, "aurabuyfix.MssSingBridge"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    .line 29
    const-string v0, "sEngine"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    .line 30
    const-string v0, "sModel"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fModel:Ljava/lang/reflect/Field;

    .line 31
    const-string v0, "sLoading"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    .line 32
    const-string v0, "sTargetEnabled"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fTarget:Ljava/lang/reflect/Field;

    .line 33
    const-string v0, "sLoadFailed"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fLoadFailed:Ljava/lang/reflect/Field;

    .line 34
    const-string v0, "sCloseM"

    invoke-static {v0}, Laurabuyfix/ModelIdleGuard;->fld(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->fCloseM:Ljava/lang/reflect/Field;

    .line 35
    sget-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    const-string v1, "preloadModelAsync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->mPreload:Ljava/lang/reflect/Method;

    .line 36
    new-instance v0, Laurabuyfix/ModelIdleGuard$1;

    invoke-direct {v0}, Laurabuyfix/ModelIdleGuard$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    .line 44
    new-instance v2, Laurabuyfix/ModelIdleGuard$2;

    invoke-direct {v2}, Laurabuyfix/ModelIdleGuard$2;-><init>()V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xa

    const-wide/16 v5, 0x5

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static fld(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1

    .line 54
    :try_start_0
    sget-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static onTargetChanged(Z)V
    .locals 8

    if-eqz p0, :cond_0

    .line 127
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    .line 128
    sget-object p0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    if-eqz p0, :cond_0

    sget-object p0, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_0

    sget-object v0, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 129
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 130
    sget-object v1, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    .line 131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    if-nez p0, :cond_0

    if-nez v1, :cond_0

    .line 132
    sget-wide v4, Laurabuyfix/ModelIdleGuard;->sLastReloadReqMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1770

    cmp-long p0, v4, v6

    if-lez p0, :cond_0

    sget-object p0, Laurabuyfix/ModelIdleGuard;->mPreload:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_0

    .line 133
    sput-wide v2, Laurabuyfix/ModelIdleGuard;->sLastReloadReqMs:J

    .line 134
    sget-object p0, Laurabuyfix/ModelIdleGuard;->mPreload:Ljava/lang/reflect/Method;

    invoke-virtual {p0, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static releaseEngineLocked(J)V
    .locals 5

    .line 89
    sget-object v0, Laurabuyfix/ModelIdleGuard;->sCls:Ljava/lang/Class;

    monitor-enter v0

    .line 91
    :try_start_0
    sget-object v1, Laurabuyfix/ModelIdleGuard;->fLoading:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    .line 92
    sget-object v3, Laurabuyfix/ModelIdleGuard;->fTarget:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    .line 93
    sget-object v4, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_5

    if-nez v1, :cond_5

    if-eqz v3, :cond_0

    goto :goto_1

    .line 95
    :cond_0
    sget-object v1, Laurabuyfix/ModelIdleGuard;->fEngine:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 96
    sget-object v1, Laurabuyfix/ModelIdleGuard;->fModel:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 97
    :cond_1
    sget-object v1, Laurabuyfix/ModelIdleGuard;->fLoadFailed:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 101
    :cond_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 105
    :try_start_2
    sget-object v0, Laurabuyfix/ModelIdleGuard;->fCloseM:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_3

    .line 106
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 107
    instance-of v1, v0, Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_3

    .line 109
    :try_start_3
    check-cast v0, Ljava/lang/reflect/Method;

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 115
    :catchall_0
    :cond_3
    :try_start_4
    sget-object v0, Laurabuyfix/ModelIdleGuard;->mClose:Ljava/lang/reflect/Method;

    if-nez v0, :cond_4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ModelIdleGuard;->mClose:Ljava/lang/reflect/Method;

    .line 116
    :cond_4
    sget-object v0, Laurabuyfix/ModelIdleGuard;->mClose:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 119
    :catchall_1
    :goto_0
    sput-wide p0, Laurabuyfix/ModelIdleGuard;->sLastReleaseMs:J

    .line 120
    sput-wide p0, Laurabuyfix/ModelIdleGuard;->sLastBusyMs:J

    return-void

    .line 94
    :cond_5
    :goto_1
    :try_start_5
    monitor-exit v0

    return-void

    .line 99
    :catchall_2
    monitor-exit v0

    return-void

    :catchall_3
    move-exception p0

    .line 101
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method
