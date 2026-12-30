.class public final Laurabuyfix/SilenceGuard;
.super Ljava/lang/Object;
.source "SilenceGuard.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "AuraSilenceGuard"

.field private static volatile sIsPlaying:Ljava/lang/reflect/Method;

.field private static sLastRecoverMs:J

.field private static volatile sPlayerField:Ljava/lang/reflect/Field;

.field private static volatile sPlayerSearched:Z

.field private static sRecoverPending:Z

.field private static sSilentSinceMs:J

.field private static final sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Laurabuyfix/SilenceGuard;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/SilenceGuard;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 26
    sput-object v0, Laurabuyfix/SilenceGuard;->sPlayerField:Ljava/lang/reflect/Field;

    .line 27
    sput-boolean v1, Laurabuyfix/SilenceGuard;->sPlayerSearched:Z

    .line 28
    sput-object v0, Laurabuyfix/SilenceGuard;->sIsPlaying:Ljava/lang/reflect/Method;

    const-wide/16 v2, 0x0

    .line 30
    sput-wide v2, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    .line 31
    sput-wide v2, Laurabuyfix/SilenceGuard;->sLastRecoverMs:J

    .line 32
    sput-boolean v1, Laurabuyfix/SilenceGuard;->sRecoverPending:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .locals 0

    .line 21
    invoke-static {p0}, Laurabuyfix/SilenceGuard;->tick(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/Class;)Z
    .locals 0

    .line 21
    invoke-static {p0, p1}, Laurabuyfix/SilenceGuard;->bridgeActive(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F
    .locals 0

    .line 21
    invoke-static {p0, p1, p2}, Laurabuyfix/SilenceGuard;->ffield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F

    move-result p0

    return p0
.end method

.method static synthetic access$302(J)J
    .locals 0

    .line 21
    sput-wide p0, Laurabuyfix/SilenceGuard;->sLastRecoverMs:J

    return-wide p0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 21
    sput-boolean p0, Laurabuyfix/SilenceGuard;->sRecoverPending:Z

    return p0
.end method

.method private static bfield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 94
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 p2, 0x1

    .line 95
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 96
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static bridgeActive(Ljava/lang/Object;Ljava/lang/Class;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "o"

    .line 114
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->bfield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_4

    const-string v1, "p"

    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->bfield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v"

    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->bfield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "g"

    .line 115
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "h"

    .line 116
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "i"

    .line 117
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "j"

    .line 118
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "n"

    .line 119
    invoke-static {p0, p1, v1}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    :cond_2
    move v0, v2

    :cond_3
    return v0

    :cond_4
    :goto_0
    return v2

    :cond_5
    :goto_1
    return v0
.end method

.method private static ffield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")F"
        }
    .end annotation

    .line 104
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 p2, 0x1

    .line 105
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 106
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 84
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 p2, 0x1

    .line 85
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 86
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findPlayer(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 58
    :try_start_0
    sget-boolean v0, Laurabuyfix/SilenceGuard;->sPlayerSearched:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 59
    sput-boolean v0, Laurabuyfix/SilenceGuard;->sPlayerSearched:Z

    .line 60
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 62
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 63
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_0

    goto :goto_1

    .line 65
    :cond_0
    :try_start_1
    invoke-virtual {v5, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 66
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 68
    :cond_1
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "isPlaying"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 69
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_2

    .line 70
    sput-object v5, Laurabuyfix/SilenceGuard;->sPlayerField:Ljava/lang/reflect/Field;

    .line 71
    sput-object v6, Laurabuyfix/SilenceGuard;->sIsPlaying:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 77
    :cond_3
    :goto_2
    :try_start_2
    sget-object v0, Laurabuyfix/SilenceGuard;->sPlayerField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_4

    sget-object v0, Laurabuyfix/SilenceGuard;->sPlayerField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static start(Ljava/lang/Object;)V
    .locals 4

    const-string v0, "AuraSilenceGuard"

    if-nez p0, :cond_0

    return-void

    .line 39
    :cond_0
    :try_start_0
    sget-object v1, Laurabuyfix/SilenceGuard;->sStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 40
    :cond_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Laurabuyfix/SilenceGuard$1;

    invoke-direct {v2, p0}, Laurabuyfix/SilenceGuard$1;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 51
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-string p0, "started"

    .line 52
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static tick(Ljava/lang/Object;)V
    .locals 12

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 124
    invoke-static {p0}, Laurabuyfix/SilenceGuard;->findPlayer(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-nez v2, :cond_0

    .line 125
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    .line 128
    :cond_0
    :try_start_0
    sget-object v5, Laurabuyfix/SilenceGuard;->sIsPlaying:Ljava/lang/reflect/Method;

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    .line 129
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 130
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v7, "isPlaying"

    new-array v8, v6, [Ljava/lang/Class;

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 131
    sput-object v5, Laurabuyfix/SilenceGuard;->sIsPlaying:Ljava/lang/reflect/Method;

    :cond_2
    new-array v7, v6, [Ljava/lang/Object;

    .line 133
    invoke-virtual {v5, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 134
    instance-of v5, v2, Ljava/lang/Boolean;

    const/4 v7, 0x1

    if-eqz v5, :cond_3

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_3

    move v2, v7

    goto :goto_0

    :cond_3
    move v2, v6

    :goto_0
    if-eqz v2, :cond_10

    .line 139
    sget-boolean v5, Laurabuyfix/SilenceGuard;->sRecoverPending:Z

    if-eqz v5, :cond_4

    goto/16 :goto_4

    .line 143
    :cond_4
    sget-wide v8, Laurabuyfix/SilenceGuard;->sLastRecoverMs:J

    sub-long v8, v0, v8

    const-wide/16 v10, 0x61a8

    cmp-long v2, v8, v10

    if-gez v2, :cond_5

    .line 144
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    .line 148
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v5, "h0"

    invoke-static {p0, v2, v5}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_7

    .line 151
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v5

    array-length v8, v5

    :goto_1
    if-ge v6, v8, :cond_7

    aget-object v9, v5, v6

    const-string v10, "pv"

    .line 152
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {v9, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v9, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, p0

    goto :goto_2

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :catchall_0
    :cond_7
    :goto_2
    if-nez v2, :cond_8

    .line 156
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    .line 157
    :cond_8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v5, "p"

    invoke-static {v2, p0, v5}, Laurabuyfix/SilenceGuard;->field(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_9

    .line 158
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    .line 159
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v5, "su"

    .line 160
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    .line 162
    :cond_a
    invoke-static {p0, v2}, Laurabuyfix/SilenceGuard;->bridgeActive(Ljava/lang/Object;Ljava/lang/Class;)Z

    move-result v5

    if-nez v5, :cond_b

    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    :cond_b
    const-string v5, "y"

    .line 163
    invoke-static {p0, v2, v5}, Laurabuyfix/SilenceGuard;->ffield(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)F

    move-result v5

    .line 164
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_f

    const/high16 v6, -0x3da40000    # -55.0f

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_c

    goto :goto_3

    .line 169
    :cond_c
    sget-wide v5, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    cmp-long v8, v5, v3

    if-nez v8, :cond_d

    .line 170
    sput-wide v0, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    :cond_d
    sub-long/2addr v0, v5

    const-wide/16 v5, 0xfa0

    cmp-long v0, v0, v5

    if-ltz v0, :cond_e

    .line 176
    sput-boolean v7, Laurabuyfix/SilenceGuard;->sRecoverPending:Z

    .line 177
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    .line 178
    sget-object v0, Laurabuyfix/SilenceGuard;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/SilenceGuard$2;

    invoke-direct {v1, p0, v2}, Laurabuyfix/SilenceGuard$2;-><init>(Ljava/lang/Object;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_e
    return-void

    .line 165
    :cond_f
    :goto_3
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void

    :cond_10
    :goto_4
    if-nez v2, :cond_11

    .line 140
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    :cond_11
    return-void

    .line 136
    :catchall_1
    sput-wide v3, Laurabuyfix/SilenceGuard;->sSilentSinceMs:J

    return-void
.end method
