.class public final Laurabuyfix/MemGuard;
.super Ljava/lang/Object;
.source "MemGuard.java"


# static fields
.field private static sExecutor:Ljava/util/concurrent/ExecutorService; = null

.field private static volatile sInit:Z = false

.field private static volatile sLastManualTrimMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)V
    .registers 1

    .line 16
    invoke-static {p0}, Laurabuyfix/MemGuard;->submitTrim(I)V

    return-void
.end method

.method static synthetic access$100(I)V
    .registers 1

    .line 16
    invoke-static {p0}, Laurabuyfix/MemGuard;->trimCaches(I)V

    return-void
.end method

.method public static cacheHolderClasses()[Ljava/lang/String;
    .registers 3

    .line 87
    const-string v0, "aurabuyfix.SharedArtCache"

    const-string v1, "aurabuyfix.ThumbMemOpt"

    const-string v2, "aurabuyfix.CoverOverlay"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static collectCaches()Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/LruCache;",
            ">;"
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 94
    invoke-static {}, Laurabuyfix/MemGuard;->cacheHolderClasses()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 95
    :goto_b
    array-length v4, v1

    if-ge v3, v4, :cond_87

    .line 97
    :try_start_e
    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 98
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v5

    move v6, v2

    .line 99
    :goto_19
    array-length v7, v5
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_84

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ge v6, v7, :cond_4a

    .line 101
    :try_start_1e
    aget-object v7, v5, v6

    .line 102
    const-class v10, Landroid/util/LruCache;

    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v10

    if-eqz v10, :cond_47

    .line 103
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-nez v10, :cond_37

    goto :goto_47

    .line 104
    :cond_37
    invoke-virtual {v7, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 105
    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 106
    instance-of v8, v7, Landroid/util/LruCache;

    if-eqz v8, :cond_47

    check-cast v7, Landroid/util/LruCache;

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_47
    .catchall {:try_start_1e .. :try_end_47} :catchall_47

    :catchall_47
    :cond_47
    :goto_47
    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    .line 111
    :cond_4a
    :try_start_4a
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    move v5, v2

    .line 112
    :goto_4f
    array-length v6, v4
    :try_end_50
    .catchall {:try_start_4a .. :try_end_50} :catchall_84

    if-ge v5, v6, :cond_84

    .line 114
    :try_start_52
    aget-object v6, v4, v5

    .line 115
    const-class v7, Landroid/util/LruCache;

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_81

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_81

    .line 116
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_81

    .line 117
    invoke-virtual {v6, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 118
    invoke-virtual {v6, v8, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 119
    instance-of v7, v6, Landroid/util/LruCache;

    if-eqz v7, :cond_81

    check-cast v6, Landroid/util/LruCache;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_81
    .catchall {:try_start_52 .. :try_end_81} :catchall_81

    :catchall_81
    :cond_81
    add-int/lit8 v5, v5, 0x1

    goto :goto_4f

    :catchall_84
    :cond_84
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_87
    return-object v0
.end method

.method public static ensureInit()V
    .registers 3

    .line 24
    sget-boolean v0, Laurabuyfix/MemGuard;->sInit:Z

    if-eqz v0, :cond_5

    return-void

    .line 25
    :cond_5
    const-class v0, Laurabuyfix/MemGuard;

    monitor-enter v0

    .line 26
    :try_start_8
    sget-boolean v1, Laurabuyfix/MemGuard;->sInit:Z

    if-eqz v1, :cond_e

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_30

    return-void

    .line 28
    :cond_e
    :try_start_e
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_2e

    if-nez v1, :cond_16

    .line 29
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_30

    return-void

    .line 30
    :cond_16
    :try_start_16
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1d

    move-object v1, v2

    .line 32
    :cond_1d
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    sput-object v2, Laurabuyfix/MemGuard;->sExecutor:Ljava/util/concurrent/ExecutorService;

    .line 33
    new-instance v2, Laurabuyfix/MemGuard$1;

    invoke-direct {v2}, Laurabuyfix/MemGuard$1;-><init>()V

    invoke-virtual {v1, v2}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    const/4 v1, 0x1

    .line 51
    sput-boolean v1, Laurabuyfix/MemGuard;->sInit:Z
    :try_end_2e
    .catchall {:try_start_16 .. :try_end_2e} :catchall_2e

    .line 53
    :catchall_2e
    :try_start_2e
    monitor-exit v0

    return-void

    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_30

    throw v1
.end method

.method private static submitTrim(I)V
    .registers 3

    .line 58
    :try_start_0
    sget-object v0, Laurabuyfix/MemGuard;->sExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_c

    .line 59
    new-instance v1, Laurabuyfix/MemGuard$2;

    invoke-direct {v1, p0}, Laurabuyfix/MemGuard$2;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-void
.end method

.method public static tickMemoryPressure()V
    .registers 6

    .line 130
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 131
    sget-wide v2, Laurabuyfix/MemGuard;->sLastManualTrimMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x1d4c0

    cmp-long v2, v2, v4

    if-gez v2, :cond_10

    return-void

    .line 132
    :cond_10
    sput-wide v0, Laurabuyfix/MemGuard;->sLastManualTrimMs:J

    .line 134
    :try_start_12
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_19

    return-void

    .line 136
    :cond_19
    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_44

    .line 138
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 139
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 140
    iget-boolean v0, v1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-nez v0, :cond_40

    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_44

    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v2, 0x20000000

    cmp-long v0, v0, v2

    if-gez v0, :cond_44

    :cond_40
    const/4 v0, 0x2

    .line 141
    invoke-static {v0}, Laurabuyfix/MemGuard;->submitTrim(I)V
    :try_end_44
    .catchall {:try_start_12 .. :try_end_44} :catchall_44

    :catchall_44
    :cond_44
    return-void
.end method

.method private static trimCaches(I)V
    .registers 5

    .line 69
    :try_start_0
    invoke-static {}, Laurabuyfix/BigObjGuard;->onLowMemory()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    .line 70
    :catchall_3
    invoke-static {}, Laurabuyfix/MemGuard;->collectCaches()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    :goto_8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 73
    :try_start_e
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/LruCache;

    if-nez v2, :cond_17

    goto :goto_25

    :cond_17
    if-gtz p0, :cond_1d

    .line 76
    invoke-virtual {v2}, Landroid/util/LruCache;->evictAll()V

    goto :goto_25

    .line 78
    :cond_1d
    invoke-virtual {v2}, Landroid/util/LruCache;->maxSize()I

    move-result v3

    div-int/2addr v3, p0

    .line 79
    invoke-virtual {v2, v3}, Landroid/util/LruCache;->trimToSize(I)V
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_25

    :catchall_25
    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_28
    return-void
.end method
