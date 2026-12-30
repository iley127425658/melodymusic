.class public final Laurabuyfix/LyricPlayheadGuard;
.super Ljava/lang/Object;
.source "LyricPlayheadGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/LyricPlayheadGuard$State;
    }
.end annotation


# static fields
.field private static final SEEK_THRESHOLD_MS:J = 0x320L

.field private static volatile fM0:Ljava/lang/reflect/Field;

.field private static volatile fN0:Ljava/lang/reflect/Field;

.field private static volatile fO0:Ljava/lang/reflect/Field;

.field private static volatile fP0:Ljava/lang/reflect/Field;

.field private static final sStates:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Laurabuyfix/LyricPlayheadGuard$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/LyricPlayheadGuard;->sStates:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ensureFields(Ljava/lang/Class;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 28
    sget-object v0, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 30
    :cond_0
    :try_start_0
    const-string v0, "m0"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    sget-object v0, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 31
    const-string v0, "n0"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricPlayheadGuard;->fN0:Ljava/lang/reflect/Field;

    sget-object v0, Laurabuyfix/LyricPlayheadGuard;->fN0:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 32
    const-string v0, "o0"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricPlayheadGuard;->fO0:Ljava/lang/reflect/Field;

    sget-object v0, Laurabuyfix/LyricPlayheadGuard;->fO0:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 33
    const-string v0, "p0"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Laurabuyfix/LyricPlayheadGuard;->fP0:Ljava/lang/reflect/Field;

    sget-object p0, Laurabuyfix/LyricPlayheadGuard;->fP0:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method public static update(Ljava/lang/Object;JZ)V
    .locals 18

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v4, p3

    if-nez v1, :cond_0

    return-void

    .line 44
    :cond_0
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/LyricPlayheadGuard;->ensureFields(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 45
    invoke-static/range {p0 .. p3}, Laurabuyfix/LyricPlayheadGuard;->writeFallback(Ljava/lang/Object;JZ)V

    return-void

    .line 48
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 49
    sget-object v7, Laurabuyfix/LyricPlayheadGuard;->sStates:Ljava/util/WeakHashMap;

    monitor-enter v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 50
    :try_start_1
    invoke-virtual {v7, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/LyricPlayheadGuard$State;

    if-nez v0, :cond_2

    .line 51
    new-instance v0, Laurabuyfix/LyricPlayheadGuard$State;

    const/4 v8, 0x0

    invoke-direct {v0, v8}, Laurabuyfix/LyricPlayheadGuard$State;-><init>(Laurabuyfix/LyricPlayheadGuard$1;)V

    invoke-virtual {v7, v1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_2
    sget-object v8, Laurabuyfix/LyricPlayheadGuard;->fO0:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v8

    .line 54
    sget-object v9, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v9

    .line 55
    sget-object v11, Laurabuyfix/LyricPlayheadGuard;->fN0:Ljava/lang/reflect/Field;

    invoke-virtual {v11, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v11

    .line 56
    sget-object v13, Laurabuyfix/LyricPlayheadGuard;->fP0:Ljava/lang/reflect/Field;

    invoke-virtual {v13, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v13

    const/4 v14, 0x0

    cmpl-float v14, v13, v14

    if-lez v14, :cond_3

    move v14, v13

    goto :goto_0

    :cond_3
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_0
    sub-long v11, v5, v11

    const-wide/16 v15, 0x0

    cmp-long v17, v11, v15

    if-gez v17, :cond_4

    move-wide v11, v15

    :cond_4
    if-eqz v8, :cond_5

    long-to-float v9, v9

    long-to-float v10, v11

    mul-float/2addr v10, v14

    add-float/2addr v9, v10

    float-to-long v9, v9

    .line 62
    :cond_5
    iget-boolean v11, v0, Laurabuyfix/LyricPlayheadGuard$State;->hasPlayhead:Z

    if-eqz v11, :cond_6

    iget-wide v11, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    cmp-long v11, v9, v11

    if-gez v11, :cond_6

    iget-wide v9, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    .line 64
    :cond_6
    iget v11, v0, Laurabuyfix/LyricPlayheadGuard$State;->lastSpeed:F

    sub-float v11, v13, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3a83126f    # 0.001f

    cmpl-float v11, v11, v12

    const/4 v14, 0x1

    move/from16 v17, v13

    if-lez v11, :cond_7

    move v11, v14

    goto :goto_1

    :cond_7
    const/4 v11, 0x0

    :goto_1
    sub-long v12, v2, v9

    cmp-long v15, v12, v15

    if-gez v15, :cond_8

    neg-long v12, v12

    .line 67
    :cond_8
    iget-boolean v15, v0, Laurabuyfix/LyricPlayheadGuard$State;->hasPlayhead:Z

    if-eqz v15, :cond_9

    const-wide/16 v15, 0x320

    cmp-long v12, v12, v15

    if-lez v12, :cond_9

    move v12, v14

    goto :goto_2

    :cond_9
    const/4 v12, 0x0

    .line 70
    :goto_2
    iget-boolean v13, v0, Laurabuyfix/LyricPlayheadGuard$State;->hasPlayhead:Z

    if-eqz v13, :cond_c

    if-eqz v4, :cond_c

    if-eqz v8, :cond_c

    if-nez v11, :cond_c

    if-eqz v12, :cond_a

    goto :goto_3

    :cond_a
    cmp-long v8, v2, v9

    if-ltz v8, :cond_b

    .line 76
    iget-wide v8, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    cmp-long v8, v2, v8

    if-lez v8, :cond_d

    iput-wide v2, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    goto :goto_4

    .line 81
    :cond_b
    iget-wide v11, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    cmp-long v8, v9, v11

    if-lez v8, :cond_e

    iput-wide v9, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    goto :goto_5

    .line 72
    :cond_c
    :goto_3
    iput-wide v2, v0, Laurabuyfix/LyricPlayheadGuard$State;->floorMs:J

    .line 73
    iput-boolean v14, v0, Laurabuyfix/LyricPlayheadGuard$State;->hasPlayhead:Z

    :cond_d
    :goto_4
    move-wide v9, v2

    .line 84
    :cond_e
    :goto_5
    sget-object v8, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1, v9, v10}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 85
    sget-object v8, Laurabuyfix/LyricPlayheadGuard;->fN0:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1, v5, v6}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 86
    sget-object v5, Laurabuyfix/LyricPlayheadGuard;->fO0:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v1, v4}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    move/from16 v5, v17

    .line 87
    iput v5, v0, Laurabuyfix/LyricPlayheadGuard$State;->lastSpeed:F

    .line 88
    monitor-exit v7

    goto :goto_6

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 90
    :catchall_1
    invoke-static/range {p0 .. p3}, Laurabuyfix/LyricPlayheadGuard;->writeFallback(Ljava/lang/Object;JZ)V

    :goto_6
    return-void
.end method

.method private static writeFallback(Ljava/lang/Object;JZ)V
    .locals 2

    .line 96
    :try_start_0
    sget-object v0, Laurabuyfix/LyricPlayheadGuard;->fM0:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1, p2}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 97
    sget-object p1, Laurabuyfix/LyricPlayheadGuard;->fN0:Ljava/lang/reflect/Field;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, p0, v0, v1}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 98
    sget-object p1, Laurabuyfix/LyricPlayheadGuard;->fO0:Ljava/lang/reflect/Field;

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
