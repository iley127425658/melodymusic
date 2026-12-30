.class public final Laurabuyfix/KugouSync;
.super Ljava/lang/Object;
.source "KugouSync.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "KugouSync"

.field private static mAuraQ5:Ljava/lang/reflect/Method;

.field private static mF4:Ljava/lang/reflect/Method;

.field private static mQm2V:Ljava/lang/reflect/Method;

.field private static mT:Ljava/lang/reflect/Method;

.field private static mW:Ljava/lang/reflect/Method;

.field private static mYl2T:Ljava/lang/reflect/Method;

.field private static volatile sLastCloudPull:J

.field private static volatile sLastV50:Ljava/lang/Object;

.field private static sReconcileTask:Ljava/lang/Runnable;

.field private static volatile sSource:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/KugouSync;->MAIN:Landroid/os/Handler;

    const-wide/16 v0, 0x0

    .line 15
    sput-wide v0, Laurabuyfix/KugouSync;->sLastCloudPull:J

    const/4 v0, 0x0

    .line 16
    sput-object v0, Laurabuyfix/KugouSync;->sLastV50:Ljava/lang/Object;

    .line 17
    sput-object v0, Laurabuyfix/KugouSync;->sReconcileTask:Ljava/lang/Runnable;

    const-string v0, "qq"

    .line 18
    sput-object v0, Laurabuyfix/KugouSync;->sSource:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(J)J
    .locals 0

    .line 11
    sput-wide p0, Laurabuyfix/KugouSync;->sLastCloudPull:J

    return-wide p0
.end method

.method private static ensure()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    sget-object v0, Laurabuyfix/KugouSync;->mW:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "yl2"

    .line 38
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "nk6"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "W"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/KugouSync;->mW:Ljava/lang/reflect/Method;

    .line 39
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v3, "T"

    invoke-virtual {v0, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/KugouSync;->mT:Ljava/lang/reflect/Method;

    const-string v0, "v50"

    .line 40
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "auraOrig_Q5"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/KugouSync;->mAuraQ5:Ljava/lang/reflect/Method;

    .line 41
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "f4"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/KugouSync;->mF4:Ljava/lang/reflect/Method;

    const-string v0, "qm2"

    .line 42
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/content/SharedPreferences;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "V"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/KugouSync;->mQm2V:Ljava/lang/reflect/Method;

    return-void
.end method

.method public static getSource()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Laurabuyfix/KugouSync;->sSource:Ljava/lang/String;

    return-object v0
.end method

.method public static isKugouSource()Z
    .locals 2

    const-string v0, "kugou"

    .line 34
    sget-object v1, Laurabuyfix/KugouSync;->sSource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static isLikedInX3(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "v50"

    .line 76
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "X3"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 77
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 78
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 79
    instance-of v1, p0, Ljava/util/Set;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_1
    return v0
.end method

.method public static isQqSource()Z
    .locals 2

    const-string v0, "qq"

    .line 32
    sget-object v1, Laurabuyfix/KugouSync;->sSource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static noteV50(Ljava/lang/Object;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 46
    sput-object p0, Laurabuyfix/KugouSync;->sLastV50:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static onHomeCompose(Ljava/lang/Object;)V
    .locals 6

    .line 50
    invoke-static {p0}, Laurabuyfix/KugouSync;->noteV50(Ljava/lang/Object;)V

    .line 51
    invoke-static {}, Laurabuyfix/KugouSync;->isKugouSource()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 53
    sget-wide v2, Laurabuyfix/KugouSync;->sLastCloudPull:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long p0, v2, v4

    if-lez p0, :cond_1

    .line 54
    sput-wide v0, Laurabuyfix/KugouSync;->sLastCloudPull:J

    .line 55
    sget-object p0, Laurabuyfix/KugouSync;->MAIN:Landroid/os/Handler;

    new-instance v0, Laurabuyfix/KugouSync$1;

    invoke-direct {v0}, Laurabuyfix/KugouSync$1;-><init>()V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public static onSyncFailed(Ljava/lang/Object;Ljava/lang/String;ZLjava/lang/Object;Landroid/content/SharedPreferences;)V
    .locals 2

    .line 148
    invoke-static {p0}, Laurabuyfix/KugouSync;->noteV50(Ljava/lang/Object;)V

    .line 150
    :try_start_0
    invoke-static {}, Laurabuyfix/KugouSync;->ensure()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    xor-int/lit8 p2, p2, 0x1

    if-eqz p4, :cond_0

    if-eqz p1, :cond_0

    .line 154
    :try_start_1
    sget-object v0, Laurabuyfix/KugouSync;->mQm2V:Ljava/lang/reflect/Method;

    filled-new-array {p4, p1}, [Ljava/lang/Object;

    move-result-object p4

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    :catchall_0
    :cond_0
    :try_start_2
    invoke-static {p0, p1, p2}, Laurabuyfix/KugouSync;->setLikedInX3(Ljava/lang/Object;Ljava/lang/String;Z)V

    if-eqz p3, :cond_1

    .line 157
    invoke-static {p3, p2}, Laurabuyfix/FavLib;->syncExternalLike(Ljava/lang/Object;Z)V

    .line 158
    :cond_1
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V

    const-wide/16 p0, 0x5dc

    .line 159
    invoke-static {p0, p1}, Laurabuyfix/KugouSync;->scheduleReconcile(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    const-string p1, "KugouSync"

    const-string p2, "onSyncFailed err"

    .line 161
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static pullCloud(Z)V
    .locals 4

    .line 62
    sget-object v0, Laurabuyfix/KugouSync;->sLastV50:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-static {}, Laurabuyfix/KugouSync;->isKugouSource()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 66
    :cond_1
    :try_start_0
    invoke-static {}, Laurabuyfix/KugouSync;->ensure()V

    .line 67
    sget-object v1, Laurabuyfix/KugouSync;->mF4:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "KugouSync"

    const-string v1, "pullCloud err"

    .line 69
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static scheduleReconcile(J)V
    .locals 2

    .line 135
    sget-object v0, Laurabuyfix/KugouSync;->MAIN:Landroid/os/Handler;

    monitor-enter v0

    .line 136
    :try_start_0
    sget-object v1, Laurabuyfix/KugouSync;->sReconcileTask:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 137
    :cond_0
    new-instance v1, Laurabuyfix/KugouSync$2;

    invoke-direct {v1}, Laurabuyfix/KugouSync$2;-><init>()V

    sput-object v1, Laurabuyfix/KugouSync;->sReconcileTask:Ljava/lang/Runnable;

    .line 143
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 144
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static setLikedInX3(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "v50"

    .line 86
    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "X3"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 87
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 88
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 89
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 90
    instance-of v3, v1, Ljava/util/Set;

    if-eqz v3, :cond_0

    check-cast v1, Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_0
    if-eqz p2, :cond_1

    .line 91
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 92
    :goto_0
    invoke-static {p0, v2}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "g3"

    const/4 p2, 0x0

    new-array v0, p2, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, p2, [Ljava/lang/Object;

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "KugouSync"

    const-string p2, "setLikedInX3 err"

    .line 95
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method public static setSource(Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "netease"

    .line 26
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "kugou"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "qq"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sput-object p0, Laurabuyfix/KugouSync;->sSource:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static toggleWithTracking(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    const-string v0, "KugouSync"

    .line 100
    invoke-static {p0}, Laurabuyfix/KugouSync;->noteV50(Ljava/lang/Object;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 105
    :try_start_0
    invoke-static {}, Laurabuyfix/KugouSync;->ensure()V

    .line 106
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v4, Laurabuyfix/KugouSync;->mW:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 108
    sget-object v3, Laurabuyfix/KugouSync;->mT:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 109
    :try_start_1
    invoke-static {p0, v3}, Laurabuyfix/KugouSync;->isLikedInX3(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-object v2, v3

    :catchall_1
    :cond_0
    move-object v3, v2

    move v2, v1

    .line 116
    :cond_1
    :goto_0
    :try_start_2
    sget-object v4, Laurabuyfix/KugouSync;->mAuraQ5:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v1, :cond_2

    .line 123
    :try_start_3
    invoke-static {p0, v3}, Laurabuyfix/KugouSync;->isLikedInX3(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eq p0, v2, :cond_2

    .line 125
    invoke-static {p1, p0}, Laurabuyfix/FavLib;->syncExternalLike(Ljava/lang/Object;Z)V

    const-wide/16 p0, 0xa28

    .line 126
    invoke-static {p0, p1}, Laurabuyfix/KugouSync;->scheduleReconcile(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    const-string p1, "post-toggle track err"

    .line 129
    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    return-void

    :catchall_3
    move-exception p0

    const-string p1, "aura Q5 toggle err"

    .line 118
    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
