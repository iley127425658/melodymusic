.class public final Laurabuyfix/HeartbeatMore;
.super Ljava/lang/Object;
.source "HeartbeatMore.java"


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static final RUN:Ljava/lang/Runnable;

.field private static volatile sAppendNext:Z

.field private static sIm2:Ljava/lang/Object;

.field private static sLastSeenSize:I

.field private static volatile sLastTriggerAt:J

.field private static sNoGrowthCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/HeartbeatMore;->HANDLER:Landroid/os/Handler;

    .line 14
    const-wide/16 v0, 0x0

    sput-wide v0, Laurabuyfix/HeartbeatMore;->sLastTriggerAt:J

    .line 15
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/HeartbeatMore;->sAppendNext:Z

    .line 17
    const/4 v1, -0x1

    sput v1, Laurabuyfix/HeartbeatMore;->sLastSeenSize:I

    .line 18
    sput v0, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    .line 20
    new-instance v0, Laurabuyfix/HeartbeatMore$1;

    invoke-direct {v0}, Laurabuyfix/HeartbeatMore$1;-><init>()V

    sput-object v0, Laurabuyfix/HeartbeatMore;->RUN:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 12
    sget-object v0, Laurabuyfix/HeartbeatMore;->sIm2:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/Object;)V
    .locals 0

    .line 12
    invoke-static {p0}, Laurabuyfix/HeartbeatMore;->trigger(Ljava/lang/Object;)V

    return-void
.end method

.method public static declared-synchronized consumeAppend()Z
    .locals 3

    const-class v0, Laurabuyfix/HeartbeatMore;

    monitor-enter v0

    .line 47
    :try_start_0
    sget-boolean v1, Laurabuyfix/HeartbeatMore;->sAppendNext:Z

    .line 48
    const/4 v2, 0x0

    sput-boolean v2, Laurabuyfix/HeartbeatMore;->sAppendNext:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    monitor-exit v0

    return v1

    .line 46
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static onBottom(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 35
    if-nez p0, :cond_0

    return-void

    .line 37
    :cond_0
    :try_start_0
    const-class p1, Laurabuyfix/HeartbeatMore;

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 38
    :try_start_1
    sput-object p0, Laurabuyfix/HeartbeatMore;->sIm2:Ljava/lang/Object;

    .line 39
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :try_start_2
    sget-object p0, Laurabuyfix/HeartbeatMore;->HANDLER:Landroid/os/Handler;

    sget-object p1, Laurabuyfix/HeartbeatMore;->RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 41
    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 43
    goto :goto_0

    .line 39
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 42
    :catchall_1
    move-exception p0

    .line 44
    :goto_0
    return-void
.end method

.method public static declared-synchronized onListReplaced()V
    .locals 3

    const-class v0, Laurabuyfix/HeartbeatMore;

    monitor-enter v0

    .line 53
    const/4 v1, 0x0

    :try_start_0
    sput v1, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    .line 54
    const/4 v1, -0x1

    sput v1, Laurabuyfix/HeartbeatMore;->sLastSeenSize:I

    .line 55
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Laurabuyfix/HeartbeatMore;->sLastTriggerAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    monitor-exit v0

    return-void

    .line 52
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static trigger(Ljava/lang/Object;)V
    .locals 10

    .line 60
    const-class v0, Laurabuyfix/HeartbeatMore;

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 61
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 62
    :try_start_1
    sget-wide v3, Laurabuyfix/HeartbeatMore;->sLastTriggerAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x640

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    monitor-exit v0

    return-void

    .line 63
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 64
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "b"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "c"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "d"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 68
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 69
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 70
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 71
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 72
    if-eqz v3, :cond_9

    if-eqz v4, :cond_9

    if-nez p0, :cond_1

    goto/16 :goto_2

    .line 74
    :cond_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getValue"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v8, [Ljava/lang/Object;

    invoke-virtual {v6, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 75
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-void

    .line 77
    :cond_2
    if-eqz v5, :cond_3

    .line 78
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "getValue"

    new-array v7, v8, [Ljava/lang/Class;

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v8, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 79
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-void

    .line 82
    :cond_3
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getValue"

    new-array v6, v8, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 83
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_8

    move-object v4, v3

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 84
    :cond_4
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 86
    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 87
    :try_start_3
    sget v4, Laurabuyfix/HeartbeatMore;->sLastSeenSize:I

    if-eq v3, v4, :cond_5

    .line 88
    sput v3, Laurabuyfix/HeartbeatMore;->sLastSeenSize:I

    .line 89
    sput v8, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    .line 91
    :cond_5
    sget v3, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    const/4 v4, 0x4

    if-lt v3, v4, :cond_6

    monitor-exit v0

    return-void

    .line 92
    :cond_6
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 94
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "h"

    new-array v5, v8, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 95
    new-array v4, v8, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 96
    instance-of v4, v3, Ljava/lang/Integer;

    if-nez v4, :cond_7

    return-void

    .line 97
    :cond_7
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "i"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 99
    monitor-enter v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 100
    :try_start_5
    sput-wide v1, Laurabuyfix/HeartbeatMore;->sLastTriggerAt:J

    .line 101
    sget v1, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    add-int/2addr v1, v6

    sput v1, Laurabuyfix/HeartbeatMore;->sNoGrowthCount:I

    .line 102
    sput-boolean v6, Laurabuyfix/HeartbeatMore;->sAppendNext:Z

    .line 103
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 105
    :try_start_6
    new-array v1, v6, [Ljava/lang/Object;

    add-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-virtual {v4, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 110
    goto :goto_0

    .line 106
    :catchall_0
    move-exception p0

    .line 107
    :try_start_7
    monitor-enter v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 108
    :try_start_8
    sput-boolean v8, Laurabuyfix/HeartbeatMore;->sAppendNext:Z

    .line 109
    monitor-exit v0

    .line 112
    :goto_0
    goto :goto_3

    .line 109
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 103
    :catchall_2
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :try_start_b
    throw p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 92
    :catchall_3
    move-exception p0

    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :try_start_d
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 83
    :cond_8
    :goto_1
    return-void

    .line 72
    :cond_9
    :goto_2
    return-void

    .line 63
    :catchall_4
    move-exception p0

    :try_start_e
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :try_start_f
    throw p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 111
    :catchall_5
    move-exception p0

    .line 113
    :goto_3
    return-void
.end method
