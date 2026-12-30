.class public final Laurabuyfix/BigObjGuard;
.super Ljava/lang/Object;
.source "BigObjGuard.java"


# static fields
.field private static final BYTE_POOL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private static final FLOAT_POOL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final MAX_BYTE_POOL_BYTES:J = 0xc00000L

.field private static final MAX_BYTE_POOL_ITEMS:I = 0xc

.field private static final MAX_FLOAT_POOL_BYTES:J = 0x600000L

.field private static final MAX_FLOAT_POOL_ITEMS:I = 0x10

.field private static mModelIdleCheck:Ljava/lang/reflect/Method;

.field private static sByteBytes:J

.field private static sFloatBytes:J

.field private static sInited:Z

.field private static volatile sLastUse:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 20
    sput-wide v0, Laurabuyfix/BigObjGuard;->sByteBytes:J

    .line 21
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    .line 22
    sput-wide v0, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/BigObjGuard;->sLastUse:J

    const/4 v0, 0x0

    .line 25
    sput-boolean v0, Laurabuyfix/BigObjGuard;->sInited:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 13
    invoke-static {}, Laurabuyfix/BigObjGuard;->idleTick()V

    return-void
.end method

.method private static idleTick()V
    .registers 6

    .line 101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 102
    :try_start_4
    sget-object v2, Laurabuyfix/BigObjGuard;->mModelIdleCheck:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_c

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_c

    .line 103
    :catchall_c
    :cond_c
    sget-wide v2, Laurabuyfix/BigObjGuard;->sLastUse:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_34

    .line 104
    sget-object v2, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    monitor-enter v2

    :try_start_1a
    invoke-interface {v2}, Ljava/util/List;->clear()V

    const-wide/16 v3, 0x0

    sput-wide v3, Laurabuyfix/BigObjGuard;->sByteBytes:J

    monitor-exit v2
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_31

    .line 105
    sget-object v5, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    monitor-enter v5

    :try_start_25
    invoke-interface {v5}, Ljava/util/List;->clear()V

    sput-wide v3, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    monitor-exit v5
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_2e

    .line 106
    sput-wide v0, Laurabuyfix/BigObjGuard;->sLastUse:J

    goto :goto_34

    :catchall_2e
    move-exception v0

    .line 105
    :try_start_2f
    monitor-exit v5
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v0

    :catchall_31
    move-exception v0

    .line 104
    :try_start_32
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v0

    :cond_34
    :goto_34
    return-void
.end method

.method public static declared-synchronized init()V
    .registers 10

    const-class v0, Laurabuyfix/BigObjGuard;

    monitor-enter v0

    .line 31
    :try_start_3
    sget-boolean v1, Laurabuyfix/BigObjGuard;->sInited:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_37

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 32
    :try_start_a
    sput-boolean v1, Laurabuyfix/BigObjGuard;->sInited:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_37

    .line 34
    :try_start_c
    new-instance v2, Laurabuyfix/BigObjGuard$1;

    invoke-direct {v2}, Laurabuyfix/BigObjGuard$1;-><init>()V

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v3

    .line 41
    new-instance v4, Laurabuyfix/BigObjGuard$2;

    invoke-direct {v4}, Laurabuyfix/BigObjGuard$2;-><init>()V

    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x14

    const-wide/16 v7, 0xf

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_23

    .line 46
    :catchall_23
    :try_start_23
    const-string v2, "aurabuyfix.ModelIdleGuard"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "checkNow"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/BigObjGuard;->mModelIdleCheck:Ljava/lang/reflect/Method;

    .line 47
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_35
    .catchall {:try_start_23 .. :try_end_35} :catchall_35

    .line 49
    :catchall_35
    monitor-exit v0

    return-void

    :catchall_37
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static obtainBytes(I)[B
    .registers 7

    .line 52
    invoke-static {}, Laurabuyfix/BigObjGuard;->touch()V

    .line 53
    sget-object v0, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    monitor-enter v0

    .line 54
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-ltz v1, :cond_28

    .line 55
    sget-object v2, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 56
    array-length v4, v3

    if-lt v4, p0, :cond_25

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    sget-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    array-length p0, v3

    int-to-long v4, p0

    sub-long/2addr v1, v4

    sput-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    monitor-exit v0

    return-object v3

    :cond_25
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 58
    :cond_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_6 .. :try_end_29} :catchall_2c

    .line 59
    new-array p0, p0, [B

    return-object p0

    :catchall_2c
    move-exception p0

    .line 58
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method public static obtainFloats(I)[F
    .registers 9

    .line 72
    invoke-static {}, Laurabuyfix/BigObjGuard;->touch()V

    .line 73
    sget-object v0, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    monitor-enter v0

    .line 74
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-ltz v1, :cond_2b

    .line 75
    sget-object v2, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 76
    array-length v4, v3

    if-lt v4, p0, :cond_28

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    sget-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    array-length p0, v3

    int-to-long v4, p0

    const-wide/16 v6, 0x4

    mul-long/2addr v4, v6

    sub-long/2addr v1, v4

    sput-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    monitor-exit v0

    return-object v3

    :cond_28
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 78
    :cond_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_6 .. :try_end_2c} :catchall_2f

    .line 79
    new-array p0, p0, [F

    return-object p0

    :catchall_2f
    move-exception p0

    .line 78
    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw p0
.end method

.method public static onLowMemory()V
    .registers 4

    .line 94
    invoke-static {}, Laurabuyfix/BigObjGuard;->touch()V

    .line 95
    sget-object v0, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    monitor-enter v0

    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v1, 0x0

    sput-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_23

    .line 96
    sget-object v3, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    monitor-enter v3

    :try_start_11
    invoke-interface {v3}, Ljava/util/List;->clear()V

    sput-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    monitor-exit v3
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_20

    .line 97
    :try_start_17
    sget-object v0, Laurabuyfix/BigObjGuard;->mModelIdleCheck:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1f

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catchall {:try_start_17 .. :try_end_1f} :catchall_1f

    :catchall_1f
    :cond_1f
    return-void

    :catchall_20
    move-exception v0

    .line 96
    :try_start_21
    monitor-exit v3
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw v0

    :catchall_23
    move-exception v1

    .line 95
    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public static recycleBytes([B)V
    .registers 6

    if-eqz p0, :cond_39

    .line 63
    array-length v0, p0

    const/16 v1, 0x4000

    if-lt v0, v1, :cond_39

    array-length v0, p0

    const/high16 v1, 0x400000

    if-le v0, v1, :cond_d

    goto :goto_39

    .line 64
    :cond_d
    invoke-static {}, Laurabuyfix/BigObjGuard;->touch()V

    .line 65
    sget-object v0, Laurabuyfix/BigObjGuard;->BYTE_POOL:Ljava/util/List;

    monitor-enter v0

    .line 66
    :try_start_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_34

    sget-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    array-length v3, p0

    int-to-long v3, v3

    add-long/2addr v1, v3

    const-wide/32 v3, 0xc00000

    cmp-long v1, v1, v3

    if-lez v1, :cond_28

    goto :goto_34

    .line 67
    :cond_28
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    array-length p0, p0

    int-to-long v3, p0

    add-long/2addr v1, v3

    sput-wide v1, Laurabuyfix/BigObjGuard;->sByteBytes:J

    .line 68
    monitor-exit v0

    return-void

    .line 66
    :cond_34
    :goto_34
    monitor-exit v0

    return-void

    :catchall_36
    move-exception p0

    .line 68
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_36

    throw p0

    :cond_39
    :goto_39
    return-void
.end method

.method public static recycleFloats([F)V
    .registers 8

    if-eqz p0, :cond_3d

    .line 83
    array-length v0, p0

    const/16 v1, 0x400

    if-lt v0, v1, :cond_3d

    array-length v0, p0

    const/high16 v1, 0x200000

    if-le v0, v1, :cond_d

    goto :goto_3d

    .line 84
    :cond_d
    invoke-static {}, Laurabuyfix/BigObjGuard;->touch()V

    .line 85
    sget-object v0, Laurabuyfix/BigObjGuard;->FLOAT_POOL:Ljava/util/List;

    monitor-enter v0

    .line 86
    :try_start_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_38

    sget-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    array-length v3, p0

    int-to-long v3, v3

    const-wide/16 v5, 0x4

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    const-wide/32 v3, 0x600000

    cmp-long v1, v1, v3

    if-lez v1, :cond_2b

    goto :goto_38

    .line 87
    :cond_2b
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    array-length p0, p0

    int-to-long v3, p0

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    sput-wide v1, Laurabuyfix/BigObjGuard;->sFloatBytes:J

    .line 88
    monitor-exit v0

    return-void

    .line 86
    :cond_38
    :goto_38
    monitor-exit v0

    return-void

    :catchall_3a
    move-exception p0

    .line 88
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_13 .. :try_end_3c} :catchall_3a

    throw p0

    :cond_3d
    :goto_3d
    return-void
.end method

.method private static touch()V
    .registers 2

    .line 91
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/BigObjGuard;->sLastUse:J

    return-void
.end method
