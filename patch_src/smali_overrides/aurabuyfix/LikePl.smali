.class public final Laurabuyfix/LikePl;
.super Ljava/lang/Object;
.source "LikePl.java"


# static fields
.field private static final BOOL_FIELDS:[Ljava/lang/String;

.field public static final CARD_KEY:Ljava/lang/String; = "playlist:aura_like_local:like"

.field private static final INT_FIELDS:[Ljava/lang/String;

.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final K_ITEMS:Ljava/lang/String; = "items_json_v1"

.field private static final K_SYNC_DONE:Ljava/lang/String; = "sync_once_done_v1"

.field private static final LIKED_TITLES:[Ljava/lang/String;

.field private static final LOCK:Ljava/lang/Object;

.field private static final LONG_FIELDS:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PL_TITLE:Ljava/lang/String; = "\u559c\u6b22"

.field private static final PREFS:Ljava/lang/String; = "aura_like_pl_local"

.field public static final ROUTE:Ljava/lang/String; = "aura_like_pl"

.field private static final STR_FIELDS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AuraLikePl"

.field private static final sAddedSeq:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sAutoSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final sByKey:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sCloudCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static sComposeState:Ljava/lang/Object;

.field private static sComposeVer:I

.field private static sF32Ctor:Ljava/lang/reflect/Constructor;

.field private static final sKnownSongs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastOpenAt:J

.field private static final sListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static sLoaded:Z

.field private static final sManualSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile sNavObj:Ljava/lang/Object;

.field private static sNk6Ctor:Ljava/lang/reflect/Constructor;

.field private static sSeq:J

.field private static final sSongs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sUserTouchedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sV50:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const-string v0, "\u6211\u559c\u6b22\u7684\u97f3\u4e50"

    const-string v1, "\u6211\u559c\u6b22\u7684\u6b4c\u66f2"

    const-string v2, "\u559c\u6b22"

    const-string v3, "\u6211\u559c\u6b22"

    .line 46
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/LikePl;->LIKED_TITLES:[Ljava/lang/String;

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/LikePl;->MAIN:Landroid/os/Handler;

    .line 50
    new-instance v0, Laurabuyfix/LikePl$1;

    invoke-direct {v0}, Laurabuyfix/LikePl$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/LikePl;->IO:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 58
    sput-boolean v0, Laurabuyfix/LikePl;->sLoaded:Z

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    .line 60
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    .line 61
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Laurabuyfix/LikePl;->sUserTouchedKeys:Ljava/util/Set;

    const-wide/16 v1, 0x0

    .line 62
    sput-wide v1, Laurabuyfix/LikePl;->sSeq:J

    .line 63
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    .line 66
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v3, Laurabuyfix/LikePl;->sKnownSongs:Ljava/util/Map;

    .line 68
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Laurabuyfix/LikePl;->sCloudCache:Ljava/util/Map;

    const/4 v3, 0x0

    .line 70
    sput-object v3, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    .line 71
    sput v0, Laurabuyfix/LikePl;->sComposeVer:I

    .line 73
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Laurabuyfix/LikePl;->sListeners:Ljava/util/List;

    .line 74
    sput-object v3, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    .line 75
    sput-object v3, Laurabuyfix/LikePl;->sNavObj:Ljava/lang/Object;

    .line 76
    sput-wide v1, Laurabuyfix/LikePl;->sLastOpenAt:J

    .line 78
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v1, Laurabuyfix/LikePl;->sAutoSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 79
    sput-object v3, Laurabuyfix/LikePl;->sF32Ctor:Ljava/lang/reflect/Constructor;

    const-string v4, "a"

    const-string v5, "e"

    const-string v6, "f"

    const-string v7, "g"

    const-string v8, "k"

    const-string v9, "p"

    .line 82
    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/LikePl;->LONG_FIELDS:[Ljava/lang/String;

    const-string v1, "o"

    const-string v2, "t"

    const-string v4, "l"

    .line 83
    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/LikePl;->INT_FIELDS:[Ljava/lang/String;

    const-string v1, "m"

    const-string v2, "w"

    .line 84
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/LikePl;->BOOL_FIELDS:[Ljava/lang/String;

    const-string v4, "b"

    const-string v5, "c"

    const-string v6, "d"

    const-string v7, "h"

    const-string v8, "i"

    const-string v9, "j"

    const-string v10, "n"

    const-string v11, "q"

    const-string v12, "r"

    const-string v13, "u"

    const-string v14, "v"

    const-string v15, "x"

    .line 85
    filled-new-array/range {v4 .. v15}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/LikePl;->STR_FIELDS:[Ljava/lang/String;

    .line 284
    sput-object v3, Laurabuyfix/LikePl;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    .line 596
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v1, Laurabuyfix/LikePl;->sManualSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    .line 37
    invoke-static {}, Laurabuyfix/LikePl;->appCtx()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Laurabuyfix/LikePl;->toJson(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1100(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fetchFullLikedPlaylist(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->findLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1400()V
    .locals 0

    .line 37
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    return-void
.end method

.method static synthetic access$1500()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1600()Ljava/util/HashMap;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$1700()Ljava/util/ArrayList;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$1804()J
    .locals 4

    .line 37
    sget-wide v0, Laurabuyfix/LikePl;->sSeq:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Laurabuyfix/LikePl;->sSeq:J

    return-wide v0
.end method

.method static synthetic access$1900()Ljava/util/Map;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200()Landroid/content/SharedPreferences;
    .locals 1

    .line 37
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2000(Ljava/lang/Object;)V
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/LikePl;->rememberLocked(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$2100()V
    .locals 0

    .line 37
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    return-void
.end method

.method static synthetic access$2200()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sManualSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$2300()J
    .locals 2

    .line 37
    sget-wide v0, Laurabuyfix/LikePl;->sLastOpenAt:J

    return-wide v0
.end method

.method static synthetic access$2302(J)J
    .locals 0

    .line 37
    sput-wide p0, Laurabuyfix/LikePl;->sLastOpenAt:J

    return-wide p0
.end method

.method static synthetic access$2400()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sNavObj:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/util/List;
    .locals 0

    .line 37
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/LikePl;->captureCurrentLikedSnapshot(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->likedExpectedCount(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Ljava/util/List;)I
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/LikePl;->mergeSnapshotOnce(Ljava/util/List;)I

    move-result p0

    return p0
.end method

.method static synthetic access$700()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/LikePl;->sAutoSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$800(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/LikePl;->normPlat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(ZLjava/lang/String;)V
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    return-void
.end method

.method private static addIfLikedXw0(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    if-eqz p0, :cond_4

    .line 953
    :try_start_0
    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 954
    :cond_0
    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string p2, "a"

    .line 955
    invoke-static {p0, p2}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 956
    invoke-static {p2}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 957
    invoke-static {p2, v0}, Laurabuyfix/LikePl;->normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 958
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    const-string p1, "d"

    .line 959
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string p1, "getValue"

    .line 960
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 961
    :cond_3
    instance-of p0, v0, Ljava/util/List;

    if-eqz p0, :cond_4

    .line 962
    check-cast v0, Ljava/util/List;

    .line 963
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_0
    return-void
.end method

.method public static addRefreshListener(Ljava/lang/Runnable;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 186
    :cond_0
    sget-object v0, Laurabuyfix/LikePl;->sListeners:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static appCtx()Landroid/content/Context;
    .locals 1

    .line 90
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static boolFld(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 131
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 132
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static buildCandidatePool(Ljava/lang/Object;)Ljava/util/List;
    .locals 9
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

    .line 1018
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1020
    :try_start_0
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1021
    :try_start_1
    sget-object v2, Laurabuyfix/LikePl;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1022
    :cond_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_b

    :try_start_2
    const-string v1, "t"

    .line 1024
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "getValue"

    .line 1025
    invoke-static {v1, v2}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 1026
    :goto_1
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_3

    .line 1027
    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1028
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_2

    .line 1029
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "B4"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "y4"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    move v3, v4

    :goto_3
    if-ge v3, v1, :cond_8

    .line 1032
    aget-object v5, v2, v3

    .line 1033
    invoke-static {p0, v5}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1034
    instance-of v6, v5, Ljava/util/Map;

    if-eqz v6, :cond_5

    .line 1035
    check-cast v5, Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1036
    invoke-static {v6}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    if-eqz v6, :cond_4

    .line 1037
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_4

    invoke-virtual {v0, v7, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_5
    if-eqz v5, :cond_7

    const-string v6, "values"

    .line 1040
    invoke-static {v5, v6}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1041
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_7

    .line 1042
    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1043
    invoke-static {v6}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    if-eqz v6, :cond_6

    .line 1044
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_6

    invoke-virtual {v0, v7, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    const-string v1, "S0"

    .line 1049
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1050
    instance-of v1, p0, Ljava/util/Map;

    if-eqz v1, :cond_b

    .line 1051
    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_0
    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1053
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "j"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_9

    .line 1055
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1056
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_a

    .line 1057
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_1
    move-exception p0

    .line 1022
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1065
    :catchall_2
    :cond_b
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static buildLikeCard(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1167
    sget-object v0, Laurabuyfix/LikePl;->sF32Ctor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_0

    const-string v0, "f32"

    .line 1168
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-string v5, "lc2"

    .line 1169
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v1

    .line 1168
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Laurabuyfix/LikePl;->sF32Ctor:Ljava/lang/reflect/Constructor;

    .line 1171
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->count()I

    move-result v0

    .line 1172
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9996"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1173
    const-string p0, "android.resource://com.tencent.qqmusic/2131165357"

    .line 1174
    new-instance p1, Laurabuyfix/LikePl$11;

    invoke-direct {p1}, Laurabuyfix/LikePl$11;-><init>()V

    invoke-static {p1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p1

    .line 1180
    sget-object v1, Laurabuyfix/LikePl;->sF32Ctor:Ljava/lang/reflect/Constructor;

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "playlist:aura_like_local:like"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "\u559c\u6b22"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v0, v2, v3

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    const/4 v0, 0x3

    aput-object p0, v2, v0

    const/4 p0, 0x4

    aput-object p1, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static bumpComposeState()V
    .locals 2

    .line 170
    :try_start_0
    sget-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    .line 172
    :cond_0
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget v1, Laurabuyfix/LikePl;->sComposeVer:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Laurabuyfix/LikePl;->sComposeVer:I

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    :try_start_2
    sget-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 172
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method

.method private static callJ2Load(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 14

    .line 731
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "J2"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const-string v3, "xw0"

    .line 732
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "nc2"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x3

    aput-object v3, v2, v6

    .line 731
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 733
    invoke-virtual {v11, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 734
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "r"

    new-array v2, v5, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 735
    invoke-virtual {v9, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 736
    new-instance v0, Laurabuyfix/LikePl$7;

    invoke-direct {v0}, Laurabuyfix/LikePl$7;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v13

    .line 739
    sget-object v0, Laurabuyfix/LikePl;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/LikePl$8;

    move-object v7, v1

    move/from16 v8, p2

    move-object v10, p1

    move-object v12, p0

    invoke-direct/range {v7 .. v13}, Laurabuyfix/LikePl$8;-><init>(ILjava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "AuraLikePl"

    const-string v2, "callJ2Load prep err"

    .line 751
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static captureCurrentLikedSnapshot(Ljava/lang/Object;Ljava/lang/String;IZ)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "IZ)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "kugou"

    .line 844
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p0, :cond_1

    const-string v1, "Y3"

    .line 845
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "getValue"

    .line 846
    invoke-static {v1, v2}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 847
    :goto_0
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_1

    .line 848
    check-cast v1, Ljava/util/List;

    invoke-static {v1, p1}, Laurabuyfix/LikePl;->filterSongs(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 849
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    if-eqz p0, :cond_3

    .line 855
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->collectLoadedLikedLists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 856
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 857
    invoke-static {v2, v0}, Laurabuyfix/LikePl;->filterSongs(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 858
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 863
    :cond_3
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 864
    :try_start_1
    sget-object v2, Laurabuyfix/LikePl;->sCloudCache:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_4

    .line 865
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1

    return-object p0

    .line 866
    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 867
    :try_start_2
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cloud_cache_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Laurabuyfix/LikePl;->readPersistedList(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 868
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 869
    monitor-enter v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    return-object v3

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0

    .line 874
    :cond_5
    invoke-static {p0}, Laurabuyfix/LikePl;->resolveUi3(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 875
    invoke-static {p0}, Laurabuyfix/LikePl;->buildCandidatePool(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 876
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->likedExpectedCount(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 877
    invoke-static {p1, v1, p0, v2}, Laurabuyfix/LikePl;->matchLikesBySet(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-eqz p3, :cond_6

    return-object p0

    .line 879
    :cond_6
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p3

    const/16 v1, 0x8

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-nez p3, :cond_9

    if-lez v3, :cond_7

    .line 880
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p3

    int-to-double v6, p3

    int-to-double v8, v3

    div-double/2addr v6, v8

    goto :goto_1

    :cond_7
    move-wide v6, v4

    .line 882
    :goto_1
    invoke-static {p1, p0}, Laurabuyfix/LikePl;->persistBestPoolMatchAsync(Ljava/lang/String;Ljava/util/List;)V

    if-lez v3, :cond_8

    const-wide/high16 v8, 0x3fe8000000000000L    # 0.75

    cmpl-double p3, v6, v8

    if-gez p3, :cond_8

    if-lt p2, v1, :cond_9

    :cond_8
    return-object p0

    .line 888
    :cond_9
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object p3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "pool_best_"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Laurabuyfix/LikePl;->readPersistedList(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 889
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_c

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-le p3, p0, :cond_c

    if-lez v3, :cond_a

    .line 890
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    int-to-double v4, p0

    int-to-double v6, v3

    div-double/2addr v4, v6

    :cond_a
    if-lez v3, :cond_b

    const-wide v2, 0x3fe3333333333333L    # 0.6

    cmpl-double p0, v4, v2

    if-gez p0, :cond_b

    if-lt p2, v1, :cond_c

    :cond_b
    return-object p1

    :catchall_1
    move-exception p0

    .line 866
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    const-string p1, "AuraLikePl"

    const-string p2, "captureCurrentLikedSnapshot err"

    .line 894
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_c
    return-object v0
.end method

.method private static collectLoadedLikedLists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 934
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 935
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v1

    :try_start_0
    const-string v2, "S0"

    .line 937
    invoke-static {p0, v2}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 938
    instance-of v3, v2, Ljava/util/Map;

    if-eqz v3, :cond_0

    .line 939
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 940
    :try_start_1
    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 941
    :catchall_0
    :try_start_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p1, v1, v0}, Laurabuyfix/LikePl;->addIfLikedXw0(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_0
    :try_start_3
    const-string v2, "T0"

    .line 945
    invoke-static {p0, v2}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 946
    invoke-static {p0, p1, v1, v0}, Laurabuyfix/LikePl;->addIfLikedXw0(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    return-object v0
.end method

.method public static contains(Ljava/lang/Object;)Z
    .locals 2

    .line 324
    invoke-static {}, Laurabuyfix/LikePl;->readComposeState()V

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 326
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 327
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 328
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 329
    :cond_1
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v0, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static count()I
    .locals 2

    .line 314
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 315
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static coverUrlOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1185
    :try_start_0
    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 1186
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1187
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/FavLib;->artworkOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1188
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1192
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {p1}, Laurabuyfix/LikePl;->normPlat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/LikePl;->findLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "d"

    .line 1193
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1194
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-lez p1, :cond_2

    return-object p0

    :catchall_1
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method private static ensureLoaded()V
    .locals 10

    .line 211
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_0
    sget-boolean v1, Laurabuyfix/LikePl;->sLoaded:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 213
    sput-boolean v1, Laurabuyfix/LikePl;->sLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 215
    :try_start_1
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 216
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :cond_1
    :try_start_3
    const-string v2, "items_json_v1"

    const-string v3, ""

    .line 217
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    .line 218
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-le v4, v5, :cond_6

    .line 219
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v2, v3

    .line 220
    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_6

    .line 221
    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 223
    :cond_2
    invoke-static {v5}, Laurabuyfix/LikePl;->fromJson(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_3

    goto :goto_1

    .line 225
    :cond_3
    invoke-static {v6}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 226
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    .line 227
    :cond_4
    sget-object v8, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 228
    invoke-virtual {v8, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    sget-object v8, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v6, "seq"

    const-wide/16 v8, 0x0

    .line 230
    invoke-virtual {v5, v6, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 231
    sget-object v8, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    sget-wide v7, Laurabuyfix/LikePl;->sSeq:J

    cmp-long v7, v5, v7

    if-lez v7, :cond_5

    sput-wide v5, Laurabuyfix/LikePl;->sSeq:J

    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    const-string v2, "AuraLikePl"

    .line 236
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "loaded local like songs: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " syncDone="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "sync_once_done_v1"

    .line 237
    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 236
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_4
    const-string v2, "AuraLikePl"

    const-string v3, "ensureLoaded err"

    .line 239
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 241
    :goto_2
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method private static fetchFullLikedPlaylist(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 757
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    :cond_0
    move-object/from16 v2, p0

    :goto_0
    if-nez v2, :cond_1

    return-object v1

    .line 759
    :cond_1
    invoke-static {v2, v0}, Laurabuyfix/LikePl;->findBestLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    const-string v7, "ww0"

    .line 762
    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const-string v8, "xw0"

    .line 763
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Class;

    aput-object v7, v9, v6

    .line 764
    const-class v7, Ljava/lang/String;

    aput-object v7, v9, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x2

    aput-object v7, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 765
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    new-array v8, v4, [Ljava/lang/Object;

    aput-object v3, v8, v6

    aput-object v1, v8, v5

    const/4 v9, 0x6

    .line 766
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v10

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    goto/16 :goto_3

    :cond_2
    const-string v7, "S0"

    .line 770
    invoke-static {v2, v7}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 771
    instance-of v8, v7, Ljava/util/Map;

    if-eqz v8, :cond_5

    .line 772
    check-cast v7, Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    const-string v9, "a"

    .line 773
    invoke-static {v8, v9}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 774
    invoke-static {v9}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_1

    .line 775
    :cond_3
    invoke-static {v9, v0}, Laurabuyfix/LikePl;->normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v0, :cond_4

    if-eqz v10, :cond_4

    .line 776
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_4

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_1

    :cond_4
    move-object v7, v8

    if-nez v3, :cond_6

    move-object v3, v9

    goto :goto_2

    :cond_5
    move-object v7, v1

    :cond_6
    :goto_2
    if-nez v7, :cond_7

    return-object v1

    .line 784
    :cond_7
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "m"

    new-array v10, v5, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v6

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 785
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "p"

    new-array v11, v5, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 786
    sget-object v10, Laurabuyfix/LikePl;->MAIN:Landroid/os/Handler;

    new-instance v11, Laurabuyfix/LikePl$9;

    invoke-direct {v11, v8, v7, v9}, Laurabuyfix/LikePl$9;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;)V

    invoke-virtual {v10, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_3
    if-eqz v3, :cond_8

    const-string v8, "c"

    .line 791
    invoke-static {v3, v8}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    goto :goto_4

    :cond_8
    move v3, v6

    :goto_4
    const-string v8, "AuraLikePl"

    .line 792
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "fetchFullLikedPlaylist start plat="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " expected="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v8, -0x1

    .line 793
    invoke-static {v2, v7, v8}, Laurabuyfix/LikePl;->callJ2Load(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 795
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 797
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/32 v12, 0xc350

    add-long/2addr v10, v12

    .line 798
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    const-string v13, "f"

    new-array v14, v6, [Ljava/lang/Class;

    invoke-virtual {v12, v13, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 799
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    const-string v14, "e"

    new-array v15, v6, [Ljava/lang/Class;

    invoke-virtual {v13, v14, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 800
    invoke-virtual {v12, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {v13, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    move v14, v6

    move v15, v14

    .line 802
    :goto_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    cmp-long v16, v16, v10

    if-gez v16, :cond_11

    const-wide/16 v16, 0x2bc

    .line 803
    invoke-static/range {v16 .. v17}, Ljava/lang/Thread;->sleep(J)V

    .line 804
    invoke-static {v7}, Laurabuyfix/LikePl;->readXw0Songs(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    .line 805
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v1, v4, :cond_9

    move-object/from16 v9, v16

    .line 807
    :cond_9
    :try_start_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v12, v7, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :catchall_1
    move v1, v6

    .line 808
    :goto_6
    :try_start_2
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v13, v7, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_7

    :catchall_2
    const/4 v4, 0x1

    .line 809
    :goto_7
    :try_start_3
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v5

    if-lez v3, :cond_a

    if-lt v5, v3, :cond_a

    goto :goto_9

    :cond_a
    const/16 v16, 0x1

    if-ne v5, v8, :cond_b

    add-int/lit8 v14, v14, 0x1

    goto :goto_8

    :cond_b
    move v8, v5

    move v14, v6

    :goto_8
    if-nez v1, :cond_f

    if-nez v4, :cond_c

    goto :goto_9

    :cond_c
    const/4 v1, 0x3

    if-lt v14, v1, :cond_10

    if-lez v3, :cond_d

    if-ge v5, v3, :cond_10

    :cond_d
    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v5, v5, 0x5

    .line 823
    invoke-static {v2, v7, v5}, Laurabuyfix/LikePl;->callJ2Load(Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v4, 0xc

    if-lt v15, v4, :cond_e

    :goto_9
    const/4 v1, 0x0

    goto :goto_b

    :cond_e
    move v14, v6

    goto :goto_a

    :cond_f
    const/4 v1, 0x3

    :cond_10
    :goto_a
    move v4, v1

    move/from16 v5, v16

    const/4 v1, 0x0

    goto :goto_5

    .line 828
    :cond_11
    :goto_b
    invoke-static {v9, v1}, Laurabuyfix/LikePl;->filterSongs(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    const-string v1, "AuraLikePl"

    .line 829
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fetchFullLikedPlaylist done got="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " expected="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    .line 831
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    sget-object v3, Laurabuyfix/LikePl;->sCloudCache:Ljava/util/Map;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 832
    :try_start_5
    invoke-static/range {p1 .. p1}, Laurabuyfix/LikePl;->persistCloudCacheAsync(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_c

    :catchall_3
    move-exception v0

    .line 831
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :cond_12
    :goto_c
    return-object v2

    :goto_d
    const-string v1, "AuraLikePl"

    const-string v2, "fetchFullLikedPlaylist err"

    .line 836
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    return-object v1
.end method

.method private static filterSongs(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 919
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 920
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 921
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 924
    invoke-static {v2}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 925
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "local"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 927
    :cond_2
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 928
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private static findBestLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 11

    const-string v0, "c"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    const-string v2, "kugou"

    .line 676
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "x1"

    goto :goto_0

    :cond_1
    const-string v2, "netease"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "U0"

    goto :goto_0

    :cond_2
    const-string v2, "Q1"

    :goto_0
    const/4 v3, -0x1

    .line 681
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v4, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 682
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_9

    .line 683
    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v5

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_4

    goto :goto_1

    :cond_4
    const-string v7, "e"

    .line 685
    invoke-static {v6, v7}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x5

    const/4 v9, 0x1

    if-ne v7, v8, :cond_5

    move v7, v9

    goto :goto_2

    :cond_5
    move v7, v5

    :goto_2
    if-nez v7, :cond_6

    .line 686
    invoke-static {v6}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_1

    .line 687
    :cond_6
    invoke-static {v6, p1}, Laurabuyfix/LikePl;->normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz p1, :cond_7

    if-eqz v8, :cond_7

    .line 688
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_7

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_1

    .line 689
    :cond_7
    invoke-static {v6, v0}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_8

    if-nez v4, :cond_8

    move-object v1, v6

    move v3, v8

    move v4, v9

    goto :goto_1

    :cond_8
    if-ne v7, v4, :cond_3

    if-le v8, v3, :cond_3

    move-object v1, v6

    move v3, v8

    goto :goto_1

    :catchall_0
    move-exception v2

    const-string v4, "AuraLikePl"

    const-string v5, "findBestLikedWw0 list err"

    .line 695
    invoke-static {v4, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_9
    if-eqz v1, :cond_a

    return-object v1

    :cond_a
    :try_start_1
    const-string v2, "S0"

    .line 700
    invoke-static {p0, v2}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 701
    instance-of v2, p0, Ljava/util/Map;

    if-eqz v2, :cond_e

    .line 702
    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v4, "a"

    .line 703
    invoke-static {v2, v4}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 704
    invoke-static {v2}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    goto :goto_3

    .line 705
    :cond_c
    invoke-static {v2, p1}, Laurabuyfix/LikePl;->normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz p1, :cond_d

    if-eqz v4, :cond_d

    .line 706
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_d

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    goto :goto_3

    .line 707
    :cond_d
    invoke-static {v2, v0}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-le v4, v3, :cond_b

    move-object v1, v2

    move v3, v4

    goto :goto_3

    :catchall_1
    :cond_e
    return-object v1
.end method

.method private static findLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "kugou"

    .line 976
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "x1"

    goto :goto_0

    :cond_1
    const-string v1, "qq"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Q1"

    goto :goto_0

    :cond_2
    const-string v1, "U0"

    .line 977
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 978
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_3

    return-object v0

    .line 979
    :cond_3
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "e"

    .line 980
    invoke-static {v1, v2}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_4

    const-string p0, "netease"

    .line 981
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "f"

    .line 982
    invoke-static {v1, p0}, Laurabuyfix/LikePl;->longFld(Ljava/lang/Object;Ljava/lang/String;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-object v1

    :catchall_0
    :cond_6
    return-object v0
.end method

.method private static fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x1

    .line 102
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 103
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 104
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 107
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    if-eqz v2, :cond_1

    .line 110
    :try_start_2
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 111
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 112
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    .line 113
    :catch_0
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_1
    return-object v0
.end method

.method private static fromJson(Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    const-string v1, ""

    .line 287
    :try_start_0
    sget-object v2, Laurabuyfix/LikePl;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    const/16 v5, 0x11

    const/16 v6, 0x10

    const/16 v7, 0xf

    const/16 v8, 0xe

    const/16 v9, 0xd

    const/16 v10, 0xc

    const/16 v11, 0xb

    const/16 v12, 0xa

    const/16 v13, 0x9

    const/16 v14, 0x8

    const/4 v15, 0x7

    const/16 v16, 0x6

    const/16 v17, 0x5

    const/16 v18, 0x4

    const/16 v19, 0x3

    const/16 v20, 0x2

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v3, 0x18

    if-nez v2, :cond_0

    const-string v2, "nk6"

    .line 288
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v22

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v21

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v20

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v19

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v18

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v17

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v16

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v15

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v14

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v13

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v12

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v11

    sget-object v25, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v10

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v9

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v8

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v4, v7

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v6

    const-class v25, Ljava/lang/String;

    aput-object v25, v4, v5

    const-class v25, Ljava/util/List;

    const/16 v24, 0x12

    aput-object v25, v4, v24

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v23, 0x13

    aput-object v25, v4, v23

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x14

    aput-object v25, v4, v26

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x15

    aput-object v25, v4, v26

    sget-object v25, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v26, 0x16

    aput-object v25, v4, v26

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x17

    aput-object v25, v4, v26

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    sput-object v2, Laurabuyfix/LikePl;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    :cond_0
    new-array v2, v3, [Ljava/lang/Object;

    const-string v3, "a"

    .line 297
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v22

    const-string v3, "b"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v21

    const-string v3, "c"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v20

    const-string v3, "d"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    const-string v3, "e"

    .line 298
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v18

    const-string v3, "f"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v17

    const-string v3, "g"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v16

    const-string v3, "h"

    .line 299
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v15

    const-string v3, "i"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v14

    const-string v3, "j"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v13

    const-string v3, "k"

    .line 300
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v12

    const-string v3, "l"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v11

    const-string v3, "m"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v10

    const-string v3, "n"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v9

    const-string v3, "o"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    const-string v3, "p"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "q"

    .line 301
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    const-string v3, "r"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/16 v4, 0x12

    aput-object v3, v2, v4

    const-string v3, "t"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x13

    aput-object v3, v2, v4

    const-string v3, "u"

    .line 302
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x14

    aput-object v3, v2, v4

    const-string v3, "v"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x15

    aput-object v3, v2, v4

    const-string v3, "w"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/16 v4, 0x16

    aput-object v3, v2, v4

    const-string v3, "x"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/LikePl;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x17

    aput-object v0, v2, v1

    .line 304
    sget-object v0, Laurabuyfix/LikePl;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    const-string v1, "AuraLikePl"

    const-string v2, "fromJson err"

    .line 306
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public static handleAddToPlaylist(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 402
    :try_start_0
    sput-object p3, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    .line 403
    :cond_0
    instance-of p3, p1, Ljava/util/List;

    if-nez p3, :cond_1

    return v0

    .line 404
    :cond_1
    check-cast p1, Ljava/util/List;

    .line 405
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    return v0

    .line 406
    :cond_2
    invoke-static {p0}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    .line 407
    :cond_3
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 409
    sget-object p0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 410
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move p3, v0

    :cond_4
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_5

    goto :goto_0

    .line 412
    :cond_5
    invoke-static {v1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 413
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_0

    .line 414
    :cond_6
    invoke-virtual {v3, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    sget-object v3, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v3, v0, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 416
    sget-object v3, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    sget-wide v4, Laurabuyfix/LikePl;->sSeq:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Laurabuyfix/LikePl;->sSeq:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    invoke-static {v1}, Laurabuyfix/LikePl;->rememberLocked(Ljava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 420
    :cond_7
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 p0, 0x1

    if-lez p3, :cond_8

    .line 422
    :try_start_2
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    const-string p1, "\u5df2\u52a0\u5165\u300c\u559c\u6b22\u300d"

    .line 423
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    goto :goto_1

    :cond_8
    const-string p1, "\u6b4c\u66f2\u5df2\u5728\u300c\u559c\u6b22\u300d\u4e2d"

    .line 425
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_1
    if-eqz p2, :cond_9

    .line 429
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p3, "b"

    new-array v1, p0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    aput-object v2, v1, v0

    invoke-virtual {p1, p3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p3, p0, [Ljava/lang/Object;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v1, p3, v0

    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :cond_9
    return p0

    :catchall_1
    move-exception p1

    .line 420
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    const-string p1, "AuraLikePl"

    const-string p2, "handleAddToPlaylist err"

    .line 434
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static intFld(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 126
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 127
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 969
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isLikedTitle(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 142
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 143
    sget-object v1, Laurabuyfix/LikePl;->LIKED_TITLES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static isLikedWw0(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "e"

    .line 442
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    return v3

    :cond_1
    const-string v1, "b"

    .line 443
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6211\u559c\u6b22"

    .line 445
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u6211\u559c\u6b22\u7684\u97f3\u4e50"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u6211\u559c\u6b22\u7684\u6b4c\u66f2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    :cond_2
    move v0, v3

    :catchall_0
    :cond_3
    return v0
.end method

.method private static likedExpectedCount(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 993
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->findLikedWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p1, "c"

    .line 995
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static listSongs()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 319
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 320
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static longFld(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 121
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 122
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    return-wide p0
.end method

.method public static manualSyncFromCurrent()V
    .locals 4

    .line 599
    sget-object v0, Laurabuyfix/LikePl;->sManualSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u6b63\u5728\u540c\u6b65\u300c\u6211\u559c\u6b22\u7684\u97f3\u4e50\u300d\uff0c\u8bf7\u7a0d\u5019\u2026"

    .line 600
    invoke-static {v2, v0}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    return-void

    .line 603
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/LikePl$6;

    invoke-direct {v1}, Laurabuyfix/LikePl$6;-><init>()V

    const-string v3, "AuraLikePl-ManualSync"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 669
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 670
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static matchLikesBySet(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string v0, "netease"

    const-string v1, "kugou"

    .line 1069
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1070
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1072
    :try_start_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_5

    .line 1073
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const-string v0, "X3"

    .line 1074
    invoke-static {p2, v0}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Laurabuyfix/LikePl;->stateVal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 1075
    instance-of v0, p2, Ljava/util/Set;

    if-eqz v0, :cond_1

    .line 1076
    check-cast p2, Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1078
    :cond_1
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    return-object v2

    :cond_2
    const-string p2, "yl2"

    .line 1079
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-string v0, "T"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-string v6, "nk6"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v4, v7

    invoke-virtual {p2, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 1080
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1081
    invoke-static {v0}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_1

    .line 1082
    :cond_4
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 1083
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1085
    :cond_5
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v4, "a"

    if-eqz v1, :cond_d

    .line 1086
    :try_start_1
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const-string v1, "T0"

    .line 1087
    invoke-static {p2, v1}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1088
    instance-of v5, v1, Ljava/util/Set;

    if-nez v5, :cond_6

    const-string v1, "z2"

    invoke-static {p2, v1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Laurabuyfix/LikePl;->stateVal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1089
    :cond_6
    instance-of p2, v1, Ljava/util/Set;

    if-eqz p2, :cond_9

    .line 1090
    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :catchall_0
    :cond_7
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1091
    instance-of v5, v1, Ljava/lang/Number;

    if-eqz v5, :cond_8

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :cond_8
    if-eqz v1, :cond_7

    .line 1093
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1097
    :cond_9
    :try_start_3
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_a

    return-object v2

    .line 1098
    :cond_a
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_b
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_16

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 1099
    invoke-static {p3}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_3

    .line 1100
    :cond_c
    invoke-static {p3, v4}, Laurabuyfix/LikePl;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-static {p3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1103
    :cond_d
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 1104
    invoke-static {p1, v4}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1105
    instance-of v0, p1, Landroid/content/SharedPreferences;

    if-eqz v0, :cond_e

    .line 1106
    check-cast p1, Landroid/content/SharedPreferences;

    const-string v0, "favorites"

    invoke-interface {p1, v0, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 1107
    invoke-interface {p2, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1109
    :cond_e
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_12

    .line 1111
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 1112
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_f
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_f

    const-string v1, "cloud:qq:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    :cond_10
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_11
    move-object p2, p1

    .line 1115
    :cond_12
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_13

    return-object v2

    .line 1116
    :cond_13
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 1117
    invoke-static {p3}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "qq"

    .line 1118
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_5

    .line 1119
    :cond_15
    invoke-static {p3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {p3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p1

    .line 1123
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "matchLikesBySet err "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "AuraLikePl"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_16
    return-object v2
.end method

.method private static maybeInitialSyncOnce(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 523
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "sync_once_done_v1"

    .line 524
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 525
    :cond_0
    sget-object v0, Laurabuyfix/LikePl;->sAutoSyncRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-eqz p0, :cond_2

    .line 526
    sput-object p0, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    .line 527
    :cond_2
    invoke-static {p1}, Laurabuyfix/LikePl;->normPlat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 528
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/LikePl$5;

    invoke-direct {v1, p0, p1}, Laurabuyfix/LikePl$5;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "AuraLikePl-InitSync"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 554
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 555
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static mergeSnapshotOnce(Ljava/util/List;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    .line 560
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 561
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    const-string v3, "sync_once_done_v1"

    .line 562
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    monitor-exit v1

    const/4 p0, -0x1

    return p0

    .line 563
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 565
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 566
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 567
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 568
    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 569
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_1

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 571
    :cond_2
    sget-object p0, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 572
    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 573
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 575
    :cond_4
    sget-object p0, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 576
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 577
    sget-object p0, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    .line 578
    sget-object p0, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 579
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x64

    mul-long/2addr v3, v5

    move p0, v2

    .line 580
    :goto_2
    sget-object v5, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge p0, v6, :cond_6

    .line 581
    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 582
    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 583
    sget-object v7, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v7, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    int-to-long v7, p0

    sub-long v7, v3, v7

    .line 585
    sget-object v5, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v5, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    sget-wide v5, Laurabuyfix/LikePl;->sSeq:J

    cmp-long v5, v7, v5

    if-lez v5, :cond_5

    sput-wide v7, Laurabuyfix/LikePl;->sSeq:J

    :cond_5
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_6
    if-eqz v0, :cond_7

    .line 588
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "sync_once_done_v1"

    const/4 v3, 0x1

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 589
    :cond_7
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 590
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    const/4 p0, 0x0

    .line 591
    invoke-static {v2, p0}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    .line 592
    invoke-static {}, Laurabuyfix/LikePl;->listSongs()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0

    :catchall_0
    move-exception p0

    .line 589
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static nn(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private static normPlat(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "qq"

    if-nez p0, :cond_0

    return-object v0

    .line 149
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "kugou"

    .line 150
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 151
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    const-string v1, "netease"

    .line 152
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "163"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "wyy"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    const-string v2, "cloud"

    .line 153
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "wy"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_0

    :cond_4
    return-object v0

    :cond_5
    :goto_0
    return-object v1
.end method

.method private static normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "g"

    .line 158
    invoke-static {p0, v0}, Laurabuyfix/LikePl;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 159
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string v0, "u"

    invoke-static {p0, v0}, Laurabuyfix/LikePl;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_2

    .line 160
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "kugou"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v1

    :cond_2
    if-eqz v0, :cond_3

    .line 161
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "qq"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    return-object v1

    :cond_3
    if-eqz v0, :cond_5

    .line 162
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "netease"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "163"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    return-object v1

    :cond_5
    if-eqz p1, :cond_6

    goto :goto_0

    .line 163
    :cond_6
    invoke-static {}, Laurabuyfix/KugouSync;->getSource()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Laurabuyfix/LikePl;->normPlat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static notePlaylistSongs(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 453
    :try_start_0
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 454
    :cond_0
    check-cast p1, Ljava/util/List;

    .line 455
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "a"

    .line 457
    invoke-static {p0, v0}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 458
    invoke-static {p0}, Laurabuyfix/LikePl;->isLikedWw0(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    .line 459
    invoke-static {p0, v1}, Laurabuyfix/LikePl;->normPlatFromWw0(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 460
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 461
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/LikePl;->rememberLocked(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 463
    sget-object v2, Laurabuyfix/LikePl;->sCloudCache:Ljava/util/Map;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_5

    .line 467
    :try_start_2
    invoke-static {p0}, Laurabuyfix/LikePl;->persistCloudCacheAsync(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 465
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_5
    :goto_2
    return-void
.end method

.method private static notifyChanged(ZLjava/lang/String;)V
    .locals 4

    .line 194
    invoke-static {}, Laurabuyfix/LikePl;->bumpComposeState()V

    :try_start_0
    const-string v0, "v50"

    .line 195
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "g3"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    :catchall_0
    sget-object v0, Laurabuyfix/LikePl;->sListeners:Ljava/util/List;

    monitor-enter v0

    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 198
    sget-object v0, Laurabuyfix/LikePl;->MAIN:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/LikePl$2;

    invoke-direct {v2, v1, p0, p1}, Laurabuyfix/LikePl$2;-><init>(Ljava/util/List;ZLjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_1
    move-exception p0

    .line 197
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static openDetail()V
    .locals 0

    invoke-static {}, Laurabuyfix/LikePlNativeOpener;->open()V

    return-void
.end method

.method private static persistAsync()V
    .locals 5

    .line 245
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 249
    :cond_0
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 250
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 251
    new-instance v3, Ljava/util/HashMap;

    sget-object v4, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 252
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    sget-object v1, Laurabuyfix/LikePl;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Laurabuyfix/LikePl$3;

    invoke-direct {v4, v2, v3, v0}, Laurabuyfix/LikePl$3;-><init>(Ljava/util/List;Ljava/util/Map;Landroid/content/SharedPreferences;)V

    invoke-interface {v1, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    .line 252
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static persistBestPoolMatchAsync(Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 900
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 902
    :cond_0
    sget-object v1, Laurabuyfix/LikePl;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Laurabuyfix/LikePl$10;

    invoke-direct {v2, p0, v0, p1}, Laurabuyfix/LikePl$10;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static persistCloudCacheAsync(Ljava/lang/String;)V
    .locals 4

    .line 483
    invoke-static {}, Laurabuyfix/LikePl;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 486
    :cond_0
    sget-object v1, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 487
    :try_start_0
    sget-object v2, Laurabuyfix/LikePl;->sCloudCache:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_2

    .line 488
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 489
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 490
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    sget-object v1, Laurabuyfix/LikePl;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Laurabuyfix/LikePl$4;

    invoke-direct {v2, v3, v0, p0}, Laurabuyfix/LikePl$4;-><init>(Ljava/util/List;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 488
    :cond_2
    :goto_0
    :try_start_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    .line 490
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 95
    invoke-static {}, Laurabuyfix/LikePl;->appCtx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "aura_like_pl_local"

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static readComposeState()V
    .locals 1

    .line 179
    :try_start_0
    sget-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    .line 180
    :cond_0
    sget-object v0, Laurabuyfix/LikePl;->sComposeState:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static readPersistedList(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 503
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, ""

    .line 506
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 507
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x2

    if-le p1, v1, :cond_3

    .line 508
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 509
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p0, v1, :cond_3

    .line 510
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 512
    :cond_1
    invoke-static {v1}, Laurabuyfix/LikePl;->fromJson(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 513
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return-object v0
.end method

.method private static readXw0Songs(Ljava/lang/Object;)Ljava/util/List;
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

    if-nez p0, :cond_0

    .line 716
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 718
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 719
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 720
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 721
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    move-object v1, p0

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 722
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 725
    :catchall_1
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static rememberLocked(Ljava/lang/Object;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 475
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 476
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 477
    :cond_1
    sget-object v1, Laurabuyfix/LikePl;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    const/16 v3, 0x2ee0

    if-lt v2, v3, :cond_2

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 478
    :cond_2
    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    :goto_0
    return-void
.end method

.method public static removeByKey(Ljava/lang/String;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 385
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 386
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 387
    :try_start_0
    sget-object v1, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    monitor-exit v0

    return-void

    .line 388
    :cond_1
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    .line 389
    :goto_0
    sget-object v3, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 390
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 392
    :cond_3
    :goto_1
    sget-object v2, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    sget-object v2, Laurabuyfix/LikePl;->sUserTouchedKeys:Ljava/util/Set;

    invoke-interface {v2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 394
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 395
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    const/4 p0, 0x0

    .line 396
    invoke-static {v1, p0}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 394
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static removeOne(Ljava/lang/Object;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 367
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 368
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 369
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 370
    :cond_1
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 371
    :try_start_0
    sget-object v1, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    .line 372
    :cond_2
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 373
    :goto_0
    sget-object v2, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 374
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 376
    :cond_4
    :goto_1
    sget-object v1, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    sget-object v1, Laurabuyfix/LikePl;->sUserTouchedKeys:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 378
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 379
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    const-string p0, "\u5df2\u4ece\u300c\u559c\u6b22\u300d\u79fb\u51fa"

    const/4 v0, 0x1

    .line 380
    invoke-static {v0, p0}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 378
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_5
    :goto_2
    return-void
.end method

.method public static removeRefreshListener(Ljava/lang/Runnable;)V
    .locals 1

    .line 190
    sget-object v0, Laurabuyfix/LikePl;->sListeners:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static resolveUi3(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    const-string v0, "l"

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    const-string v2, "b"

    .line 1004
    invoke-static {p0, v2}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1005
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1007
    :cond_0
    invoke-static {}, Laurabuyfix/LikePl;->appCtx()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1010
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    return-object p0

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static stateVal(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "getValue"

    .line 1129
    invoke-static {p0, v0}, Laurabuyfix/LikePl;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 136
    invoke-static {p0, p1}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 137
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static toJson(Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 273
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 274
    sget-object v1, Laurabuyfix/LikePl;->LONG_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/LikePl;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 275
    :cond_0
    sget-object v1, Laurabuyfix/LikePl;->INT_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/LikePl;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 276
    :cond_1
    sget-object v1, Laurabuyfix/LikePl;->BOOL_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_2
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/LikePl;->boolFld(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 277
    :cond_2
    sget-object v1, Laurabuyfix/LikePl;->STR_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    :goto_3
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    invoke-static {p0, v4}, Laurabuyfix/LikePl;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 278
    :cond_3
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    const-string v1, "s"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public static toggle(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 8

    if-eqz p0, :cond_0

    .line 333
    sput-object p0, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 335
    :cond_1
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 336
    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 337
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_4

    .line 339
    :cond_2
    sget-object v0, Laurabuyfix/LikePl;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 340
    :try_start_0
    sget-object v1, Laurabuyfix/LikePl;->sByKey:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 341
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v4

    .line 342
    :goto_0
    sget-object v2, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_4

    .line 343
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 345
    :cond_4
    :goto_1
    sget-object v1, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object v1, Laurabuyfix/LikePl;->sUserTouchedKeys:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 349
    :cond_5
    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    sget-object v1, Laurabuyfix/LikePl;->sSongs:Ljava/util/ArrayList;

    invoke-virtual {v1, v4, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 351
    sget-object v1, Laurabuyfix/LikePl;->sAddedSeq:Ljava/util/Map;

    sget-wide v4, Laurabuyfix/LikePl;->sSeq:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Laurabuyfix/LikePl;->sSeq:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    sget-object v1, Laurabuyfix/LikePl;->sUserTouchedKeys:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v4, v3

    .line 355
    :goto_2
    invoke-static {p1}, Laurabuyfix/LikePl;->rememberLocked(Ljava/lang/Object;)V

    .line 356
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 357
    invoke-static {}, Laurabuyfix/LikePl;->persistAsync()V

    if-eqz v4, :cond_6

    const-string p0, "\u5df2\u52a0\u5165\u300c\u559c\u6b22\u300d"

    goto :goto_3

    :cond_6
    const-string p0, "\u5df2\u53d6\u6d88\u300c\u559c\u6b22\u300d"

    .line 358
    :goto_3
    invoke-static {v3, p0}, Laurabuyfix/LikePl;->notifyChanged(ZLjava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 356
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_7
    :goto_4
    return-void
.end method

.method public static toggleFromUi3(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 362
    invoke-static {v0, p0}, Laurabuyfix/LikePl;->toggle(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static wrapGrid(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Ljava/util/ArrayList;
    .locals 3

    if-eqz p1, :cond_0

    .line 1136
    :try_start_0
    sput-object p1, Laurabuyfix/LikePl;->sV50:Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_0
    :goto_0
    if-eqz p3, :cond_1

    .line 1138
    sput-object p3, Laurabuyfix/LikePl;->sNavObj:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1139
    :try_start_1
    invoke-static {p3}, Laurabuyfix/FavNav;->setNav(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1141
    :catchall_1
    :cond_1
    :try_start_2
    invoke-static {}, Laurabuyfix/LikePl;->readComposeState()V

    .line 1142
    invoke-static {p1, p2}, Laurabuyfix/LikePl;->maybeInitialSyncOnce(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p4, :cond_a

    if-nez p0, :cond_2

    goto :goto_4

    .line 1145
    :cond_2
    invoke-static {}, Laurabuyfix/LikePl;->ensureLoaded()V

    .line 1146
    new-instance p3, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p4

    add-int/lit8 p4, p4, 0x1

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    .line 1147
    invoke-static {p1, p2}, Laurabuyfix/LikePl;->buildLikeCard(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 1148
    :goto_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_9

    .line 1149
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_3

    goto :goto_3

    :cond_3
    const-string p4, "a"

    .line 1151
    invoke-static {p2, p4}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    .line 1152
    instance-of v0, p4, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v1, ""

    if-eqz v0, :cond_4

    :try_start_3
    check-cast p4, Ljava/lang/String;

    goto :goto_2

    :cond_4
    move-object p4, v1

    :goto_2
    const-string v0, "b"

    .line 1153
    invoke-static {p2, v0}, Laurabuyfix/LikePl;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1154
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_5

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    :cond_5
    const-string v0, "playlist:aura_like_local"

    .line 1155
    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "playlist:aura_like_local:like"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_6

    goto :goto_3

    .line 1156
    :cond_6
    invoke-static {v1}, Laurabuyfix/LikePl;->isLikedTitle(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_7

    goto :goto_3

    .line 1157
    :cond_7
    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_8
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_9
    return-object p3

    :cond_a
    :goto_4
    return-object p0

    :goto_5
    const-string p2, "AuraLikePl"

    const-string p3, "wrapGrid err"

    .line 1161
    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method
