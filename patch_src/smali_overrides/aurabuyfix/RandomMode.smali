.class public final Laurabuyfix/RandomMode;
.super Ljava/lang/Object;
.source "RandomMode.java"


# static fields
.field private static final HIST_LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_HIST:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "AuraRandomMode"

.field private static volatile sCurSongKeyVolatile:Ljava/lang/String;

.field private static volatile sGetV50Method:Ljava/lang/reflect/Method;

.field private static final sHist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sHistIdx:I

.field private static volatile sLastMapAt:J

.field private static sLastPreWarmMs:J

.field private static sLastRedirectTargetLog:J

.field private static sLastSongKey:Ljava/lang/String;

.field private static sLastSongObj:Ljava/lang/Object;

.field private static sLastSongSwitchAtMs:J

.field private static sLastTickMs:J

.field private static sLastX3AtMs:J

.field private static sLastX3Sig:Ljava/lang/String;

.field private static final sMethCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sO3CooldownUntil:J

.field private static sPendingPrevKey:Ljava/lang/String;

.field private static sPendingPrevUntilMs:J

.field private static volatile sPrePickedBaseIdx:I

.field private static volatile sPrePickedIdx:I

.field private static sPrevWatchKey:Ljava/lang/String;

.field private static sRedirectUntil:J

.field private static volatile sShuffle:Z

.field private static sSkipAnimKey:Ljava/lang/String;

.field private static volatile sTickerStarted:Z

.field private static volatile sTriedResolve:Z

.field private static volatile sV50Field:Ljava/lang/reflect/Field;

.field private static volatile sV50Ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    .line 22
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    .line 25
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/RandomMode;->sV50Ref:Ljava/lang/ref/WeakReference;

    .line 26
    sput-object v1, Laurabuyfix/RandomMode;->sGetV50Method:Ljava/lang/reflect/Method;

    .line 27
    sput-object v1, Laurabuyfix/RandomMode;->sV50Field:Ljava/lang/reflect/Field;

    const/4 v0, 0x0

    .line 28
    sput-boolean v0, Laurabuyfix/RandomMode;->sTriedResolve:Z

    .line 30
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    const/4 v2, -0x1

    .line 31
    sput v2, Laurabuyfix/RandomMode;->sHistIdx:I

    .line 32
    sput-object v1, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    .line 33
    sput-object v1, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 34
    sput-boolean v0, Laurabuyfix/RandomMode;->sShuffle:Z

    .line 37
    sput-object v1, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    const-wide/16 v3, 0x0

    .line 38
    sput-wide v3, Laurabuyfix/RandomMode;->sPendingPrevUntilMs:J

    .line 39
    sput-object v1, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    .line 41
    sput-boolean v0, Laurabuyfix/RandomMode;->sTickerStarted:Z

    .line 42
    sput-wide v3, Laurabuyfix/RandomMode;->sLastTickMs:J

    .line 43
    sput-object v1, Laurabuyfix/RandomMode;->sCurSongKeyVolatile:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/RandomMode;->sMethCache:Ljava/util/Map;

    .line 413
    sput-wide v3, Laurabuyfix/RandomMode;->sLastSongSwitchAtMs:J

    .line 414
    sput-object v1, Laurabuyfix/RandomMode;->sPrevWatchKey:Ljava/lang/String;

    .line 415
    sput-wide v3, Laurabuyfix/RandomMode;->sRedirectUntil:J

    .line 416
    sput-wide v3, Laurabuyfix/RandomMode;->sLastRedirectTargetLog:J

    .line 438
    sput v2, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    .line 439
    sput v2, Laurabuyfix/RandomMode;->sPrePickedBaseIdx:I

    .line 440
    sput-wide v3, Laurabuyfix/RandomMode;->sO3CooldownUntil:J

    .line 441
    sput-wide v3, Laurabuyfix/RandomMode;->sLastMapAt:J

    .line 454
    sput-object v1, Laurabuyfix/RandomMode;->sLastX3Sig:Ljava/lang/String;

    .line 455
    sput-wide v3, Laurabuyfix/RandomMode;->sLastX3AtMs:J

    .line 521
    sput-wide v3, Laurabuyfix/RandomMode;->sLastPreWarmMs:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a3Method(Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .locals 7

    const-string v0, "nk6"

    .line 651
    invoke-static {v0}, Laurabuyfix/RandomMode;->clsQuiet(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "nr6"

    .line 652
    invoke-static {v1}, Laurabuyfix/RandomMode;->clsQuiet(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x4

    const-string v3, "a3"

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 655
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v0, v5, v6

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x2

    aput-object v0, v5, v6

    const/4 v0, 0x3

    aput-object v1, v5, v0

    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 657
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, v3, v2}, Laurabuyfix/RandomMode;->methByCount(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method static synthetic access$000()V
    .locals 0

    .line 19
    invoke-static {}, Laurabuyfix/RandomMode;->tickNow()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;)V
    .locals 0

    .line 19
    invoke-static {p0}, Laurabuyfix/RandomMode;->handleShufflePrevious(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Object;)V
    .locals 0

    .line 19
    invoke-static {p0}, Laurabuyfix/RandomMode;->syncHistoryNow(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300()V
    .locals 0

    .line 19
    invoke-static {}, Laurabuyfix/RandomMode;->watchCoverSwipeForShuffle()V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 19
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-static {p0}, Laurabuyfix/RandomMode;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0

    .line 19
    invoke-static {p0, p1, p2}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .locals 0

    .line 19
    invoke-static {p0}, Laurabuyfix/RandomMode;->a3Method(Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-static {p0, p1}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static attach(Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_2

    .line 68
    :try_start_0
    sget-object v0, Laurabuyfix/RandomMode;->sV50Ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 69
    :goto_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Laurabuyfix/RandomMode;->sV50Ref:Ljava/lang/ref/WeakReference;

    .line 70
    invoke-static {}, Laurabuyfix/RandomMode;->startTicker()V

    if-eqz v0, :cond_1

    .line 72
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/RandomMode$1;

    invoke-direct {v1}, Laurabuyfix/RandomMode$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 76
    :cond_1
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result p0

    .line 77
    sput-boolean p0, Laurabuyfix/RandomMode;->sShuffle:Z

    .line 78
    .line 79
    invoke-static {}, Laurabuyfix/FavLib;->maybeMigrateOnceAsync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static beforeX3(Ljava/lang/Object;IJLjava/lang/Object;Z)Z
    .locals 7

    const-string p2, "SHUF|"

    const-string p3, "SEQ|"

    .line 463
    :try_start_0
    invoke-static {p4}, Laurabuyfix/SharedArtCache;->warmSongs(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x1

    .line 466
    :try_start_1
    instance-of v1, p4, Ljava/util/List;

    if-nez v1, :cond_0

    return v0

    .line 467
    :cond_0
    check-cast p4, Ljava/util/List;

    .line 468
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 469
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v3, 0x0

    const-string v4, "|"

    if-eqz p5, :cond_2

    .line 472
    :try_start_2
    invoke-interface {p4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 473
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, v0

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 474
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    if-gez p1, :cond_3

    move p1, v3

    .line 478
    :cond_3
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p2

    if-lt p1, p2, :cond_4

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    .line 479
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p5, :cond_5

    const-wide/16 p2, 0x15e

    goto :goto_1

    :cond_5
    const-wide/16 p2, 0x190

    .line 482
    :goto_1
    sget-object p4, Laurabuyfix/RandomMode;->sLastX3Sig:Ljava/lang/String;

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_8

    sget-wide v5, Laurabuyfix/RandomMode;->sLastX3AtMs:J

    sub-long v5, v1, v5

    cmp-long p2, v5, p2

    if-gez p2, :cond_8

    if-eqz p5, :cond_6

    return v3

    .line 484
    :cond_6
    invoke-static {p0}, Laurabuyfix/RandomMode;->currentSong(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 485
    invoke-static {p2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_7
    const/4 p2, 0x0

    :goto_2
    if-eqz p2, :cond_8

    .line 486
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-static {p0}, Laurabuyfix/RandomMode;->isPlaying(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    return v3

    .line 488
    :cond_8
    sput-object p1, Laurabuyfix/RandomMode;->sLastX3Sig:Ljava/lang/String;

    .line 489
    sput-wide v1, Laurabuyfix/RandomMode;->sLastX3AtMs:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return v0
.end method

.method private static clsQuiet(Ljava/lang/String;)Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 647
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static currentSong(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    .line 201
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "g1"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {v1, v2, v4}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v2, v3, [Ljava/lang/Object;

    .line 202
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static currentSongKey()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Laurabuyfix/RandomMode;->sCurSongKeyVolatile:Ljava/lang/String;

    return-object v0
.end method

.method private static findMediaItemForSong(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 9

    const-string v0, "G5"

    const/4 v1, 0x0

    .line 629
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "P0"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-static {v2, v3, v5}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 630
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "N0"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-static {v3, v5, v7}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 631
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Class;

    const-string v8, "t94"

    invoke-static {v8}, Laurabuyfix/RandomMode;->clsQuiet(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-static {v5, v0, v7}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    if-nez v5, :cond_0

    .line 632
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-static {v5, v0, v6}, Laurabuyfix/RandomMode;->methByCount(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v5

    :cond_0
    if-eqz v2, :cond_5

    if-eqz v3, :cond_5

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    new-array v0, v4, [Ljava/lang/Object;

    .line 634
    invoke-virtual {v2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_5

    const/16 v2, 0x1388

    if-le v0, v2, :cond_2

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_0
    if-ge v2, v0, :cond_5

    new-array v7, v6, [Ljava/lang/Object;

    .line 637
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-virtual {v3, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 639
    :cond_3
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, p0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 640
    invoke-static {v8}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v4

    aput-object v7, p0, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_5
    :goto_2
    return-object v1
.end method

.method private static fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 174
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static getStateField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 178
    invoke-static {p0, p1}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 181
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getValue"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {v0, v1, v3}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    new-array v1, v2, [Ljava/lang/Object;

    .line 182
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-object p1
.end method

.method public static getV50()Ljava/lang/Object;
    .locals 10

    .line 85
    sget-object v0, Laurabuyfix/RandomMode;->sV50Ref:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/RandomMode;->sV50Ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 88
    :cond_1
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 90
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v2

    .line 92
    :goto_1
    sget-object v2, Laurabuyfix/RandomMode;->sGetV50Method:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 93
    sget-object v2, Laurabuyfix/RandomMode;->sGetV50Method:Ljava/lang/reflect/Method;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 94
    invoke-static {v2}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    return-object v2

    .line 96
    :cond_3
    sget-object v2, Laurabuyfix/RandomMode;->sV50Field:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_4

    .line 97
    sget-object v2, Laurabuyfix/RandomMode;->sV50Field:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 98
    invoke-static {v2}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    return-object v2

    .line 100
    :cond_4
    sget-boolean v2, Laurabuyfix/RandomMode;->sTriedResolve:Z

    if-nez v2, :cond_a

    const/4 v2, 0x1

    .line 101
    sput-boolean v2, Laurabuyfix/RandomMode;->sTriedResolve:Z

    .line 102
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v6, v3

    :goto_2
    const-string v7, "v50"

    if-ge v6, v5, :cond_6

    :try_start_1
    aget-object v8, v4, v6

    .line 103
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    if-nez v9, :cond_5

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 104
    sput-object v8, Laurabuyfix/RandomMode;->sGetV50Method:Ljava/lang/reflect/Method;

    new-array v7, v3, [Ljava/lang/Object;

    .line 105
    invoke-virtual {v8, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 106
    invoke-static {v7}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    return-object v7

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 109
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v4

    array-length v5, v4

    move v6, v3

    :goto_3
    if-ge v6, v5, :cond_8

    aget-object v8, v4, v6

    .line 110
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 111
    sput-object v8, Laurabuyfix/RandomMode;->sV50Field:Ljava/lang/reflect/Field;

    .line 112
    invoke-virtual {v8, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 113
    invoke-static {v8}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    return-object v8

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 116
    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v4

    array-length v5, v4

    :goto_4
    if-ge v3, v5, :cond_a

    aget-object v6, v4, v3

    .line 117
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 118
    invoke-virtual {v6, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 119
    sput-object v6, Laurabuyfix/RandomMode;->sV50Field:Ljava/lang/reflect/Field;

    .line 120
    invoke-virtual {v6, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 121
    invoke-static {v6}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v6

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :catchall_0
    :cond_a
    return-object v1
.end method

.method private static handleShufflePrevious(Ljava/lang/Object;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    .line 289
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/RandomMode;->syncHistoryNow(Ljava/lang/Object;)V

    .line 292
    sget-object v0, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 293
    :try_start_1
    sget v1, Laurabuyfix/RandomMode;->sHistIdx:I

    const/4 v2, 0x0

    if-lez v1, :cond_1

    sget-object v1, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 294
    sget v3, Laurabuyfix/RandomMode;->sHistIdx:I

    add-int/lit8 v3, v3, -0x1

    sput v3, Laurabuyfix/RandomMode;->sHistIdx:I

    .line 296
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 297
    invoke-static {v1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 298
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x7d0

    add-long/2addr v4, v6

    sput-wide v4, Laurabuyfix/RandomMode;->sPendingPrevUntilMs:J

    .line 299
    sget-object v4, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    sput-object v4, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    move-object v1, v2

    .line 301
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_3

    .line 303
    :try_start_2
    invoke-static {p0, v1}, Laurabuyfix/RandomMode;->playSpecificSong(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 305
    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ltz v3, :cond_2

    .line 306
    :try_start_3
    sget-object v1, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_2

    add-int/lit8 v3, v3, 0x1

    sput v3, Laurabuyfix/RandomMode;->sHistIdx:I

    .line 307
    :cond_2
    sput-object v2, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 308
    sput-object v2, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    .line 309
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 310
    :try_start_4
    invoke-static {p0}, Laurabuyfix/RandomMode;->seekCurrentToZero(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 309
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p0

    .line 314
    :cond_3
    invoke-static {p0}, Laurabuyfix/RandomMode;->seekCurrentToZero(Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 301
    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception p0

    const-string v0, "AuraRandomMode"

    const-string v1, "handleShufflePrevious err"

    .line 317
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_1
    return-void
.end method

.method private static indexOfSongKey(Ljava/util/List;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 559
    :goto_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 560
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 561
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return v0
.end method

.method private static isGoodRandomIdx(IIII)Z
    .locals 2

    const/4 v0, 0x0

    if-ltz p0, :cond_6

    if-lt p0, p3, :cond_0

    goto :goto_1

    :cond_0
    if-eq p0, p1, :cond_6

    if-ne p0, p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p2, 0x4

    const/4 v1, 0x1

    if-lt p3, p2, :cond_5

    add-int/lit8 p2, p1, -0x1

    if-eq p0, p2, :cond_4

    add-int/lit8 p2, p1, 0x1

    if-ne p0, p2, :cond_2

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    add-int/lit8 p2, p3, -0x1

    if-ne p0, p2, :cond_3

    return v0

    :cond_3
    sub-int/2addr p3, v1

    if-ne p1, p3, :cond_5

    if-nez p0, :cond_5

    :cond_4
    :goto_0
    return v0

    :cond_5
    return v1

    :cond_6
    :goto_1
    return v0
.end method

.method private static isPlaying(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    .line 208
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "J1"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    new-array v2, v0, [Ljava/lang/Object;

    .line 210
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 211
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :catchall_0
    :cond_1
    return v0
.end method

.method public static isShuffle(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 188
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object p0

    :cond_0
    if-nez p0, :cond_1

    return v0

    .line 190
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "H1"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-static {v1, v2, v3}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    new-array v2, v0, [Ljava/lang/Object;

    .line 192
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 193
    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_3

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    move v0, v1

    :catchall_0
    :cond_3
    return v0
.end method

.method public static isShuffleCached()Z
    .locals 1

    .line 52
    sget-boolean v0, Laurabuyfix/RandomMode;->sShuffle:Z

    return v0
.end method

.method public static lastSongSwitchAt()J
    .locals 2

    .line 418
    sget-wide v0, Laurabuyfix/RandomMode;->sLastSongSwitchAtMs:J

    return-wide v0
.end method

.method private static listQueueSongs(Ljava/lang/Object;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 550
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "X1"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 551
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static mapCoverSwipeTarget(Ljava/lang/Object;I)I
    .locals 0

    return p1
.end method

.method private static varargs meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p2, v2

    if-nez v3, :cond_0

    const-string v3, "null"

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3b

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x29

    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    sget-object v1, Laurabuyfix/RandomMode;->sMethCache:Ljava/util/Map;

    monitor-enter v1

    .line 136
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-object p0

    .line 138
    :cond_2
    :try_start_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_3

    .line 141
    :try_start_2
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 p0, 0x1

    .line 142
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 145
    :catchall_1
    :cond_3
    :try_start_3
    sget-object p0, Laurabuyfix/RandomMode;->sMethCache:Ljava/util/Map;

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    monitor-exit v1

    return-object v2

    :catchall_2
    move-exception p0

    .line 147
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method

.method private static methByCount(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    sget-object v1, Laurabuyfix/RandomMode;->sMethCache:Ljava/util/Map;

    monitor-enter v1

    .line 153
    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;

    monitor-exit v1

    return-object p0

    .line 155
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .line 156
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-nez v6, :cond_4

    .line 159
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v2, p0

    :goto_2
    if-ge v4, v2, :cond_4

    aget-object v3, p0, v4

    .line 160
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v5, p2, :cond_3

    const/4 p0, 0x1

    .line 162
    :try_start_1
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-object v6, v3

    goto :goto_3

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 167
    :cond_4
    :goto_3
    :try_start_2
    sget-object p0, Laurabuyfix/RandomMode;->sMethCache:Ljava/util/Map;

    invoke-interface {p0, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    monitor-exit v1

    return-object v6

    :catchall_1
    move-exception p0

    .line 169
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static onModeChange(Ljava/lang/Object;I)V
    .locals 2

    if-eqz p0, :cond_0

    goto :goto_0

    .line 269
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object p0

    .line 270
    :goto_0
    invoke-static {p0}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1

    const/4 p0, 0x0

    .line 272
    sput-boolean p0, Laurabuyfix/RandomMode;->sShuffle:Z

    const/4 p1, -0x1

    .line 273
    sput p1, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    .line 274
    .line 275
    sget-object p0, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 p1, 0x0

    .line 276
    :try_start_1
    sput-object p1, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 277
    sput-object p1, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    .line 278
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 280
    :cond_1
    :goto_1
    sget-object p0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance p1, Laurabuyfix/RandomMode$5;

    invoke-direct {p1}, Laurabuyfix/RandomMode$5;-><init>()V

    const-wide/16 v0, 0x78

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method public static onNext(Ljava/lang/Object;)V
    .locals 5

    if-eqz p0, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object p0

    .line 241
    :goto_0
    invoke-static {p0}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    .line 242
    sget-object v0, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 243
    :try_start_1
    sput-object v1, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 244
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    :try_start_2
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 247
    invoke-static {p0}, Laurabuyfix/RandomMode;->currentSong(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 248
    sget-object v0, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 249
    :cond_1
    .line 251
    :cond_2
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_3

    .line 252
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Laurabuyfix/RandomMode;->syncHistoryNow(Ljava/lang/Object;)V

    goto :goto_1

    .line 254
    :cond_3
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/RandomMode$3;

    invoke-direct {v1, p0}, Laurabuyfix/RandomMode$3;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x4

    if-ge v0, v1, :cond_5

    add-int/lit8 v0, v0, 0x1

    int-to-long v1, v0

    const-wide/16 v3, 0x50

    mul-long/2addr v1, v3

    .line 260
    sget-object v3, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v4, Laurabuyfix/RandomMode$4;

    invoke-direct {v4, p0}, Laurabuyfix/RandomMode$4;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 244
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_5
    return-void
.end method

.method public static onPrevious(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object p0

    .line 220
    :goto_0
    invoke-static {p0}, Laurabuyfix/RandomMode;->attach(Ljava/lang/Object;)V

    .line 221
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    return v0

    .line 223
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v0, v2, :cond_2

    .line 224
    invoke-static {p0}, Laurabuyfix/RandomMode;->handleShufflePrevious(Ljava/lang/Object;)V

    goto :goto_1

    .line 226
    :cond_2
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/RandomMode$2;

    invoke-direct {v2, p0}, Laurabuyfix/RandomMode$2;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    move v0, v1

    goto :goto_2

    :catchall_1
    move-exception p0

    :goto_2
    const-string v1, "AuraRandomMode"

    const-string v2, "onPrevious err"

    .line 232
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static pickRandomIdx(III)I
    .locals 5

    const/4 v0, 0x3

    const/4 v1, -0x1

    if-ge p2, v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/16 v3, 0x20

    if-ge v2, v3, :cond_2

    .line 510
    :try_start_0
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result v3

    .line 511
    invoke-static {v3, p0, p1, p2}, Laurabuyfix/RandomMode;->isGoodRandomIdx(IIII)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    if-ge v0, p2, :cond_4

    .line 516
    invoke-static {v0, p0, p1, p2}, Laurabuyfix/RandomMode;->isGoodRandomIdx(IIII)Z

    move-result v2

    if-eqz v2, :cond_3

    return v0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return v1
.end method

.method public static playListNative(Ljava/util/List;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;IZ)V"
        }
    .end annotation

    .line 716
    new-instance v0, Laurabuyfix/RandomMode$8;

    invoke-direct {v0, p0, p2, p1}, Laurabuyfix/RandomMode$8;-><init>(Ljava/util/List;ZI)V

    .line 772
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    sget-object p0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private static playSpecificSong(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "V0"

    .line 662
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, Laurabuyfix/RandomMode;->sLastSongSwitchAtMs:J

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 665
    :cond_0
    :try_start_0
    invoke-static/range {p1 .. p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "v4"

    .line 666
    invoke-static {v0, v5}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    return v3

    .line 669
    :cond_1
    invoke-static {v0, v5, v4}, Laurabuyfix/RandomMode;->findMediaItemForSong(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v7, "j"

    const-string v8, "q"

    const-wide/16 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x1

    if-eqz v6, :cond_5

    .line 671
    :try_start_1
    check-cast v6, [Ljava/lang/Object;

    check-cast v6, [Ljava/lang/Object;

    .line 672
    aget-object v0, v6, v3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 673
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v11, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v12

    invoke-static {v1, v8, v2}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 674
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {v2, v7, v4}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v1, :cond_2

    new-array v4, v11, [Ljava/lang/Object;

    .line 675
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v3

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v12

    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-eqz v2, :cond_3

    new-array v0, v3, [Ljava/lang/Object;

    .line 676
    invoke-virtual {v2, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz v1, :cond_4

    move v3, v12

    :cond_4
    return v3

    .line 680
    :cond_5
    invoke-static/range {p0 .. p0}, Laurabuyfix/RandomMode;->a3Method(Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v6, :cond_6

    return v3

    :cond_6
    :try_start_2
    const-string v13, "y4"

    .line 683
    invoke-static {v0, v13}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 684
    instance-of v14, v13, Ljava/util/Map;

    if-eqz v14, :cond_7

    check-cast v13, Ljava/util/Map;

    invoke-interface {v13, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_7
    const/4 v4, 0x4

    :try_start_3
    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    .line 686
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v4, v12

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v4, v11

    const/4 v1, 0x3

    const/4 v13, 0x0

    aput-object v13, v4, v1

    invoke-virtual {v6, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8

    return v3

    .line 688
    :cond_8
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "P0"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-static {v1, v4, v6}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 689
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "n0"

    new-array v13, v3, [Ljava/lang/Class;

    invoke-static {v4, v6, v13}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-eqz v1, :cond_9

    new-array v6, v3, [Ljava/lang/Object;

    .line 690
    invoke-virtual {v1, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_9
    move v1, v3

    :goto_0
    if-eqz v4, :cond_a

    new-array v6, v3, [Ljava/lang/Object;

    .line 691
    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1

    :cond_a
    move v4, v3

    :goto_1
    if-ltz v4, :cond_b

    if-ge v4, v1, :cond_b

    add-int/2addr v4, v12

    goto :goto_2

    .line 692
    :cond_b
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 693
    :goto_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v6, v11, [Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v6, v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    aput-object v13, v6, v12

    invoke-static {v1, v2, v6}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_d

    .line 695
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v6

    array-length v13, v6

    move v14, v3

    :goto_3
    if-ge v14, v13, :cond_d

    aget-object v15, v6, v14

    .line 696
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    if-ne v9, v11, :cond_c

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    aget-object v9, v9, v3

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_c

    move-object v1, v15

    goto :goto_4

    :cond_c
    add-int/lit8 v14, v14, 0x1

    const-wide/16 v9, 0x0

    goto :goto_3

    :cond_d
    :goto_4
    if-nez v1, :cond_e

    return v3

    :cond_e
    new-array v2, v11, [Ljava/lang/Object;

    .line 702
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    aput-object v0, v2, v12

    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 703
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v1, v11, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v12

    invoke-static {v0, v8, v1}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 704
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {v1, v7, v2}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v0, :cond_f

    new-array v2, v11, [Ljava/lang/Object;

    .line 705
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v12

    invoke-virtual {v0, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    if-eqz v1, :cond_10

    new-array v2, v3, [Ljava/lang/Object;

    .line 706
    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_10
    if-eqz v0, :cond_11

    move v3, v12

    :cond_11
    return v3

    :catchall_1
    move-exception v0

    const-string v1, "AuraRandomMode"

    const-string v2, "playSpecificSong err"

    .line 709
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3
.end method

.method private static preparePrePickedIfNeeded(Ljava/lang/Object;)V
    .locals 9

    .line 524
    :try_start_0
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    sput v1, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    return-void

    .line 525
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 526
    sget-wide v4, Laurabuyfix/RandomMode;->sLastPreWarmMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x384

    cmp-long v0, v4, v6

    if-gez v0, :cond_1

    return-void

    .line 527
    :cond_1
    sput-wide v2, Laurabuyfix/RandomMode;->sLastPreWarmMs:J

    const-string v0, "v4"

    .line 528
    invoke-static {p0, v0}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 530
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "n0"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-static {v2, v3, v5}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_3

    new-array v3, v4, [Ljava/lang/Object;

    .line 531
    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_3
    move v2, v1

    :goto_0
    if-gez v2, :cond_4

    return-void

    .line 533
    :cond_4
    invoke-static {p0}, Laurabuyfix/RandomMode;->listQueueSongs(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 534
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x3

    if-ge v3, v5, :cond_5

    goto/16 :goto_3

    .line 535
    :cond_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    .line 536
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "P0"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-static {v6, v7, v8}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    if-eqz v6, :cond_6

    new-array v7, v4, [Ljava/lang/Object;

    .line 537
    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 538
    :cond_6
    sget v0, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    if-ltz v0, :cond_7

    sget v0, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    if-ge v0, v3, :cond_7

    sget v0, Laurabuyfix/RandomMode;->sPrePickedBaseIdx:I

    if-ne v0, v2, :cond_7

    sget v0, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    invoke-static {v0, v2, v1, v3}, Laurabuyfix/RandomMode;->isGoodRandomIdx(IIII)Z

    move-result v0

    if-nez v0, :cond_b

    .line 539
    :cond_7
    invoke-static {v2, v2, v3}, Laurabuyfix/RandomMode;->pickRandomIdx(III)I

    move-result v0

    .line 540
    sput v0, Laurabuyfix/RandomMode;->sPrePickedIdx:I

    .line 541
    sput v2, Laurabuyfix/RandomMode;->sPrePickedBaseIdx:I

    if-ltz v0, :cond_8

    .line 542
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v0, v6, :cond_8

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6


    :cond_8
    :goto_1
    if-ge v4, v5, :cond_b

    if-gez v0, :cond_9

    move v6, v2

    goto :goto_2

    :cond_9
    move v6, v0

    .line 543
    :goto_2
    invoke-static {v6, v1, v3}, Laurabuyfix/RandomMode;->pickRandomIdx(III)I

    move-result v6

    if-ltz v6, :cond_a

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_a

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6


    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_0
    :cond_b
    :goto_3
    return-void
.end method

.method private static randomOtherSongExcluding(Ljava/util/List;II)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;II)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 568
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 570
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    if-nez p1, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-ne v3, p2, :cond_2

    return-object v0

    .line 573
    :cond_2
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    const/16 v1, 0x10

    if-ge v3, v1, :cond_5

    .line 576
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result v1

    if-eq v1, p1, :cond_4

    if-eq v1, p2, :cond_4

    .line 577
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_5
    :goto_1
    return-object v0
.end method

.method private static seekCurrentToZero(Ljava/lang/Object;)V
    .locals 10

    :try_start_0
    const-string v0, "v4"

    .line 323
    invoke-static {p0, v0}, Laurabuyfix/RandomMode;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 325
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "Q"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0, v1, v3}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_1

    new-array v1, v2, [Ljava/lang/Object;

    .line 326
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 328
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "n0"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-static {v0, v1, v6}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_2

    new-array v1, v5, [Ljava/lang/Object;

    .line 329
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_2
    move v0, v5

    .line 330
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v6, "q"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v5

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v2

    invoke-static {v1, v6, v8}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_3

    new-array v6, v7, [Ljava/lang/Object;

    .line 331
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v6, v2

    invoke-virtual {v1, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    :cond_3
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    new-array v2, v5, [Ljava/lang/Class;

    invoke-static {v0, v1, v2}, Laurabuyfix/RandomMode;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_4

    new-array v1, v5, [Ljava/lang/Object;

    .line 334
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method private static startTicker()V
    .locals 4

    .line 586
    const-class v0, Laurabuyfix/RandomMode;

    monitor-enter v0

    .line 587
    :try_start_0
    sget-boolean v1, Laurabuyfix/RandomMode;->sTickerStarted:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 588
    sput-boolean v1, Laurabuyfix/RandomMode;->sTickerStarted:Z

    .line 589
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 591
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/RandomMode$6;

    invoke-direct {v1}, Laurabuyfix/RandomMode$6;-><init>()V

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 597
    new-instance v1, Laurabuyfix/RandomMode$7;

    invoke-direct {v1}, Laurabuyfix/RandomMode$7;-><init>()V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception v1

    .line 589
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static syncHistoryNow(Ljava/lang/Object;)V
    .locals 9

    .line 339
    invoke-static {p0}, Laurabuyfix/RandomMode;->currentSong(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 341
    :cond_0
    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 342
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 345
    :cond_1
    sget-object v2, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 346
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 347
    sget-object v5, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    .line 348
    sget-wide v7, Laurabuyfix/RandomMode;->sPendingPrevUntilMs:J

    cmp-long v3, v3, v7

    if-lez v3, :cond_2

    .line 349
    sput-object v6, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    goto :goto_0

    .line 350
    :cond_2
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 352
    sput-object v6, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 354
    sget-object v3, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 355
    sput-object v1, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    .line 356
    sput-object v0, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 357
    sput-object v1, Laurabuyfix/RandomMode;->sCurSongKeyVolatile:Ljava/lang/String;

    .line 358
    sput-object v6, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    .line 359
    invoke-static {p0}, Laurabuyfix/RandomMode;->isPlaying(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0, v1}, Laurabuyfix/MotionGuard;->onPlaybackState(ZLjava/lang/String;)V

    .line 360
    .line 361
    monitor-exit v2

    return-void

    .line 362
    :cond_3
    sget-object v3, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 364
    monitor-exit v2

    return-void

    .line 367
    :cond_4
    sput-object v6, Laurabuyfix/RandomMode;->sPendingPrevKey:Ljava/lang/String;

    .line 368
    sput-object v6, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    .line 372
    :cond_5
    :goto_0
    sget-object v3, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_6

    .line 373
    sput-object v1, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    .line 374
    sput-object v0, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 375
    sget-object p0, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 376
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    sput v4, Laurabuyfix/RandomMode;->sHistIdx:I

    .line 378
    sput-object v1, Laurabuyfix/RandomMode;->sCurSongKeyVolatile:Ljava/lang/String;

    .line 379
    monitor-exit v2

    return-void

    .line 381
    :cond_6
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    monitor-exit v2

    return-void

    .line 383
    :cond_7
    sget-object v3, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 384
    sget v5, Laurabuyfix/RandomMode;->sHistIdx:I

    if-ltz v5, :cond_8

    sget-object v7, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_8

    sget v5, Laurabuyfix/RandomMode;->sHistIdx:I

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_8
    move-object v5, v6

    :goto_1
    if-eqz v5, :cond_9

    .line 385
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    .line 386
    :cond_9
    sget v5, Laurabuyfix/RandomMode;->sHistIdx:I

    if-ltz v5, :cond_a

    sget-object v7, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    if-ge v5, v8, :cond_a

    .line 387
    sget v5, Laurabuyfix/RandomMode;->sHistIdx:I

    add-int/lit8 v5, v5, 0x1

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {v7, v5, v8}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 389
    :cond_a
    sget-object v5, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 390
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    sput v5, Laurabuyfix/RandomMode;->sHistIdx:I

    .line 391
    :goto_2
    sget-object v5, Laurabuyfix/RandomMode;->sHist:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0xc8

    if-le v7, v8, :cond_b

    .line 392
    invoke-interface {v5, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 393
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    sput v5, Laurabuyfix/RandomMode;->sHistIdx:I

    goto :goto_2

    .line 396
    :cond_b
    sput-object v1, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    .line 397
    sput-object v0, Laurabuyfix/RandomMode;->sLastSongObj:Ljava/lang/Object;

    .line 398
    sput-object v1, Laurabuyfix/RandomMode;->sCurSongKeyVolatile:Ljava/lang/String;

    .line 400
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 403
    sget-object v4, Laurabuyfix/RandomMode;->HIST_LOCK:Ljava/lang/Object;

    monitor-enter v4

    :try_start_1
    sget-object v2, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    sput-object v6, Laurabuyfix/RandomMode;->sSkipAnimKey:Ljava/lang/String;

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_c

    .line 404
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 405
    invoke-static {p0}, Laurabuyfix/RandomMode;->isPlaying(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0, v1}, Laurabuyfix/MotionGuard;->onPlaybackState(ZLjava/lang/String;)V

    .line 406
    goto :goto_3

    .line 407
    :cond_c
    invoke-static {p0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 408
    :cond_d
    :goto_3
    return-void

    :catchall_0
    move-exception p0

    .line 403
    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 400
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static syncShuffleNow()V
    .locals 1

    .line 57
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-static {v0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v0

    .line 60
    sput-boolean v0, Laurabuyfix/RandomMode;->sShuffle:Z

    .line 61
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static tickNow()V
    .locals 6

    .line 607
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 608
    sget-wide v2, Laurabuyfix/RandomMode;->sLastTickMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x78

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 609
    :cond_0
    sput-wide v0, Laurabuyfix/RandomMode;->sLastTickMs:J

    .line 610
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 612
    :cond_1
    invoke-static {v0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v1

    .line 613
    sget-boolean v2, Laurabuyfix/RandomMode;->sShuffle:Z

    if-eq v1, v2, :cond_2

    .line 614
    sput-boolean v1, Laurabuyfix/RandomMode;->sShuffle:Z

    .line 615
    .line 617
    :cond_2
    invoke-static {v0}, Laurabuyfix/RandomMode;->isPlaying(Ljava/lang/Object;)Z

    move-result v1

    .line 618
    invoke-static {v0}, Laurabuyfix/RandomMode;->currentSong(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 620
    invoke-static {v0}, Laurabuyfix/RandomMode;->syncHistoryNow(Ljava/lang/Object;)V

    .line 622
    :cond_3
    sget-object v0, Laurabuyfix/RandomMode;->sLastSongKey:Ljava/lang/String;

    .line 623
    invoke-static {v1, v0}, Laurabuyfix/MotionGuard;->onPlaybackState(ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static toast(Ljava/lang/String;)V
    .locals 2

    .line 777
    :try_start_0
    sget-object v0, Laurabuyfix/RandomMode;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/RandomMode$9;

    invoke-direct {v1, p0}, Laurabuyfix/RandomMode$9;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static watchCoverSwipeForShuffle()V
    .locals 5

    .line 424
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 426
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 427
    invoke-static {v0}, Laurabuyfix/RandomMode;->currentSong(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 428
    invoke-static {v3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 429
    :goto_0
    sget-object v4, Laurabuyfix/RandomMode;->sPrevWatchKey:Ljava/lang/String;

    if-nez v4, :cond_2

    sput-object v3, Laurabuyfix/RandomMode;->sPrevWatchKey:Ljava/lang/String;

    return-void

    :cond_2
    if-eqz v3, :cond_3

    .line 430
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 431
    sput-object v3, Laurabuyfix/RandomMode;->sPrevWatchKey:Ljava/lang/String;

    .line 432
    sput-wide v1, Laurabuyfix/RandomMode;->sLastSongSwitchAtMs:J

    .line 435
    :cond_3
    invoke-static {v0}, Laurabuyfix/RandomMode;->preparePrePickedIfNeeded(Ljava/lang/Object;)V

    return-void
.end method
