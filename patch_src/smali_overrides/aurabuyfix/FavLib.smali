.class public final Laurabuyfix/FavLib;
.super Ljava/lang/Object;
.source "FavLib.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/FavLib$SourceLikes;,
        Laurabuyfix/FavLib$Entry;
    }
.end annotation


# static fields
.field private static final BOOL_FIELDS:[Ljava/lang/String;

.field private static final INT_FIELDS:[Ljava/lang/String;

.field private static final K_ITEMS:Ljava/lang/String; = "items_json_v1"

.field private static final K_MIG_ALL:Ljava/lang/String; = "mig_all_done_v1"

.field private static final LOCK:Ljava/lang/Object;

.field private static final LONG_FIELDS:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field public static final PL_ID:Ljava/lang/String; = "local_fav_library"

.field public static final PL_KUGOU:Ljava/lang/String; = "local_fav_kugou"

.field public static final PL_LOCAL:Ljava/lang/String; = "local_fav_local"

.field public static final PL_NAME:Ljava/lang/String; = "\u6536\u85cf\u5e93"

.field public static final PL_NETEASE:Ljava/lang/String; = "local_fav_netease"

.field public static final PL_QQ:Ljava/lang/String; = "local_fav_qq"

.field private static final PREFS:Ljava/lang/String; = "aura_fav_lib"

.field private static final STR_FIELDS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AuraFavLib"

.field private static final VIRTUAL_IDS:[Ljava/lang/String;

.field private static sAugmentedCache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sByKey:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Laurabuyfix/FavLib$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static sComposeState:Ljava/lang/Object;

.field private static sComposeVer:I

.field private static sCtor:Ljava/lang/reflect/Constructor;

.field private static final sDedupeToKey:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sDj2T:Ljava/lang/reflect/Method;

.field private static volatile sDj2TTried:Z

.field private static final sFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sGMethod:Ljava/lang/reflect/Method;

.field private static volatile sGMethodTried:Z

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

.field private static sLastMigAttempt:J

.field private static sLoaded:Z

.field private static volatile sMigrating:Z

.field private static volatile sNk6Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sOrigJ2List:Ljava/lang/Object;

.field private static sOrigJ2Size:I

.field private static sOrigJ2Ver:J

.field private static final sRefreshListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static sSeqGen:J

.field private static volatile sVersion:J

.field private static volatile sYl2Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sYl2T:Ljava/lang/reflect/Method;

.field private static volatile sYl2TTried:Z


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const-string v0, "local_fav_kugou"

    const-string v1, "local_fav_local"

    const-string v2, "local_fav_library"

    const-string v3, "local_fav_qq"

    const-string v4, "local_fav_netease"

    .line 34
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->VIRTUAL_IDS:[Ljava/lang/String;

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/FavLib;->MAIN:Landroid/os/Handler;

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 42
    sput-boolean v0, Laurabuyfix/FavLib;->sLoaded:Z

    .line 44
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    .line 45
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    const-wide/16 v1, 0x0

    .line 46
    sput-wide v1, Laurabuyfix/FavLib;->sSeqGen:J

    .line 47
    sput-wide v1, Laurabuyfix/FavLib;->sVersion:J

    .line 49
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v3, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    .line 50
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Laurabuyfix/FavLib;->sFields:Ljava/util/Map;

    const/4 v3, 0x0

    .line 51
    sput-object v3, Laurabuyfix/FavLib;->sGMethod:Ljava/lang/reflect/Method;

    .line 52
    sput-boolean v0, Laurabuyfix/FavLib;->sGMethodTried:Z

    .line 53
    sput-object v3, Laurabuyfix/FavLib;->sDj2T:Ljava/lang/reflect/Method;

    .line 54
    sput-boolean v0, Laurabuyfix/FavLib;->sDj2TTried:Z

    .line 55
    sput-object v3, Laurabuyfix/FavLib;->sYl2T:Ljava/lang/reflect/Method;

    .line 56
    sput-boolean v0, Laurabuyfix/FavLib;->sYl2TTried:Z

    .line 57
    sput-object v3, Laurabuyfix/FavLib;->sNk6Cls:Ljava/lang/Class;

    .line 58
    sput-object v3, Laurabuyfix/FavLib;->sYl2Cls:Ljava/lang/Class;

    .line 60
    sput-object v3, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    .line 61
    sput v0, Laurabuyfix/FavLib;->sComposeVer:I

    .line 63
    sput-boolean v0, Laurabuyfix/FavLib;->sMigrating:Z

    .line 64
    sput-wide v1, Laurabuyfix/FavLib;->sLastMigAttempt:J

    .line 66
    sput-object v3, Laurabuyfix/FavLib;->sOrigJ2List:Ljava/lang/Object;

    const-wide/16 v0, -0x1

    .line 67
    sput-wide v0, Laurabuyfix/FavLib;->sOrigJ2Ver:J

    const/4 v0, -0x1

    .line 68
    sput v0, Laurabuyfix/FavLib;->sOrigJ2Size:I

    .line 69
    sput-object v3, Laurabuyfix/FavLib;->sAugmentedCache:Ljava/util/List;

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

    .line 71
    filled-new-array/range {v4 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->STR_FIELDS:[Ljava/lang/String;

    const-string v4, "a"

    const-string v5, "e"

    const-string v6, "f"

    const-string v7, "g"

    const-string v8, "k"

    const-string v9, "p"

    .line 72
    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->LONG_FIELDS:[Ljava/lang/String;

    const-string v0, "o"

    const-string v1, "t"

    const-string v2, "l"

    .line 73
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->INT_FIELDS:[Ljava/lang/String;

    const-string v0, "m"

    const-string v1, "w"

    .line 74
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->BOOL_FIELDS:[Ljava/lang/String;

    .line 309
    sput-object v3, Laurabuyfix/FavLib;->sCtor:Ljava/lang/reflect/Constructor;

    .line 541
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/FavLib;->sRefreshListeners:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 26
    sget-object v0, Laurabuyfix/FavLib;->sRefreshListeners:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200(Z)V
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/FavLib;->runMigration(Z)V

    return-void
.end method

.method static synthetic access$300()I
    .locals 1

    .line 26
    invoke-static {}, Laurabuyfix/FavLib;->runSupplement()I

    move-result v0

    return v0
.end method

.method static synthetic access$400(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/FavLib;->kugouLikeKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 26
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method private static addLocked(Ljava/lang/Object;J)Z
    .locals 13

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 454
    :cond_0
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 455
    invoke-static {p0}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 456
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 457
    :cond_1
    sget-object v1, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v1, v9, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    sget-object v11, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v11, v9}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v12, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {v12, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 459
    :cond_2
    sget-wide v0, Laurabuyfix/FavLib;->sSeqGen:J

    const-wide/16 v2, 0x1

    add-long v7, v0, v2

    sput-wide v7, Laurabuyfix/FavLib;->sSeqGen:J

    .line 460
    new-instance v0, Laurabuyfix/FavLib$Entry;

    move-object v1, v0

    move-object v2, v9

    move-object v3, v10

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v1 .. v8}, Laurabuyfix/FavLib$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;JJ)V

    invoke-virtual {v11, v9, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    invoke-interface {v12, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public static addRefreshListener(Ljava/lang/Runnable;)V
    .locals 2

    .line 543
    sget-object v0, Laurabuyfix/FavLib;->sRefreshListeners:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static allMigDone(Landroid/content/SharedPreferences;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "mig_all_done_v1"

    .line 942
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static allSourceTags()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 936
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "qq"

    .line 937
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "kugou"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "netease"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "local"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static appCtx()Landroid/content/Context;
    .locals 1

    .line 88
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static artistOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    const-string v0, "c"

    .line 161
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static artworkOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    const-string v0, "i"

    .line 156
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "h"

    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static augmentLibrary(Ljava/lang/Object;)Ljava/util/List;
    .locals 14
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

    const-string v0, "getValue"

    const-string v1, "t"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 820
    :try_start_0
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 822
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v2

    .line 823
    :goto_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 824
    invoke-static {}, Laurabuyfix/FavLib;->maybeMigrateOnceAsync()V

    .line 825
    invoke-static {}, Laurabuyfix/FavLib;->readComposeState()V

    .line 826
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_1

    move-object v5, v4

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    goto :goto_1

    :cond_1
    const/4 v5, -0x1

    .line 827
    :goto_1
    sget-object v6, Laurabuyfix/FavLib;->sAugmentedCache:Ljava/util/List;

    if-eqz v6, :cond_2

    if-eqz v4, :cond_2

    sget-object v6, Laurabuyfix/FavLib;->sOrigJ2List:Ljava/lang/Object;

    if-ne v4, v6, :cond_2

    sget v6, Laurabuyfix/FavLib;->sOrigJ2Size:I

    if-ne v6, v5, :cond_2

    sget-wide v6, Laurabuyfix/FavLib;->sOrigJ2Ver:J

    sget-wide v8, Laurabuyfix/FavLib;->sVersion:J

    cmp-long v6, v6, v8

    if-nez v6, :cond_2

    .line 828
    sget-object p0, Laurabuyfix/FavLib;->sAugmentedCache:Ljava/util/List;

    return-object p0

    .line 830
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 831
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 832
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 833
    instance-of v9, v4, Ljava/util/List;

    if-eqz v9, :cond_4

    .line 834
    move-object v9, v4

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_3

    goto :goto_2

    .line 836
    :cond_3
    invoke-static {v10}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 837
    sget-object v12, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v12, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 838
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 839
    invoke-interface {v7, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 840
    invoke-static {v10}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 843
    :cond_4
    invoke-static {}, Laurabuyfix/FavLib;->listSongs()Ljava/util/List;

    move-result-object v9

    .line 844
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_5
    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 845
    invoke-static {v10}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 846
    invoke-static {v10}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 847
    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    invoke-interface {v8, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 848
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 849
    invoke-interface {v7, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 850
    invoke-interface {v8, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 853
    :cond_6
    sput-object v4, Laurabuyfix/FavLib;->sOrigJ2List:Ljava/lang/Object;

    .line 854
    sput v5, Laurabuyfix/FavLib;->sOrigJ2Size:I

    .line 855
    sget-wide v4, Laurabuyfix/FavLib;->sVersion:J

    sput-wide v4, Laurabuyfix/FavLib;->sOrigJ2Ver:J

    .line 856
    sput-object v6, Laurabuyfix/FavLib;->sAugmentedCache:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v6

    .line 860
    :catchall_0
    :try_start_1
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 861
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 862
    :cond_7
    instance-of p0, v2, Ljava/util/List;

    if-eqz p0, :cond_8

    check-cast v2, Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v2

    .line 864
    :catchall_1
    :cond_8
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static badgeColor(Ljava/lang/Object;Z)I
    .locals 0

    .line 212
    invoke-static {p0}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Laurabuyfix/FavLib;->platformColor(Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method private static boolField(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 134
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 135
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static buildKeySongMap(Ljava/lang/Object;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1110
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1111
    sget-object v1, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_2

    .line 1114
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "j2"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 1115
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1116
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_2

    .line 1117
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 1119
    :cond_1
    invoke-static {v1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1120
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1121
    sget-object v3, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_2
    return-object v0
.end method

.method private static bumpComposeState()V
    .locals 2

    .line 354
    :try_start_0
    sget-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    .line 356
    :cond_0
    sget-object v0, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget v1, Laurabuyfix/FavLib;->sComposeVer:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Laurabuyfix/FavLib;->sComposeVer:I

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 357
    :try_start_2
    sget-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 356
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

.method private static candidatePool(Ljava/lang/Object;)Ljava/util/List;
    .locals 10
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

    .line 1315
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1317
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1318
    :try_start_1
    sget-object v2, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1319
    :catchall_0
    :try_start_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 1321
    :cond_1
    invoke-static {v2}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1322
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_2
    if-eqz p0, :cond_a

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    const/4 v3, 0x2

    if-ge v2, v3, :cond_6

    :try_start_3
    const-string v4, "t"

    .line 1329
    invoke-static {p0, v4}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 1330
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getValue"

    new-array v7, v1, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    .line 1331
    :goto_2
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_6

    .line 1332
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1333
    :try_start_4
    check-cast v4, Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1334
    :try_start_5
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_3

    .line 1336
    :cond_5
    invoke-static {v5}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1337
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4

    invoke-virtual {v0, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v7, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v7, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catchall_3
    :cond_6
    const-string v2, "B4"

    const-string v4, "y4"

    .line 1344
    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    move v4, v1

    :goto_4
    if-ge v4, v3, :cond_a

    move v5, v1

    :goto_5
    if-ge v5, v3, :cond_9

    .line 1348
    :try_start_6
    aget-object v6, v2, v4

    invoke-static {p0, v6}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1349
    instance-of v7, v6, Ljava/util/Map;

    if-eqz v7, :cond_9

    .line 1350
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1351
    :try_start_7
    check-cast v6, Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 1352
    :try_start_8
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_8

    goto :goto_6

    .line 1354
    :cond_8
    invoke-static {v7}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 1355
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_7

    invoke-virtual {v0, v8, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v9, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v9, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :catchall_5
    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 1363
    :cond_a
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static checkAllDoneLocked(Landroid/content/SharedPreferences;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 948
    :cond_0
    invoke-static {}, Laurabuyfix/FavLib;->allSourceTags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mig_done_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    if-eqz v3, :cond_3

    .line 949
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "mig_all_done_v1"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    return-void
.end method

.method private static collectMatchesForSource(Laurabuyfix/FavLib$SourceLikes;Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/FavLib$SourceLikes;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1367
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    .line 1369
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1370
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 1372
    :cond_1
    invoke-static {v2}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1373
    iget-object v4, p0, Laurabuyfix/FavLib$SourceLikes;->tag:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 1374
    :cond_2
    invoke-virtual {p0, v2}, Laurabuyfix/FavLib$SourceLikes;->matches(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0
.end method

.method public static count()I
    .locals 2

    .line 617
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    sget-object v0, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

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

.method private static dedupeOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "a"

    invoke-static {p0, v1}, Laurabuyfix/FavLib;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dj2TMethod()Ljava/lang/reflect/Method;
    .locals 4

    .line 1152
    sget-boolean v0, Laurabuyfix/FavLib;->sDj2TTried:Z

    if-nez v0, :cond_2

    .line 1153
    const-class v0, Laurabuyfix/FavLib;

    monitor-enter v0

    .line 1154
    :try_start_0
    sget-boolean v1, Laurabuyfix/FavLib;->sDj2TTried:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 1156
    :try_start_1
    invoke-static {}, Laurabuyfix/FavLib;->nk6Class()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "dj2"

    .line 1157
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "t"

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/FavLib;->sDj2T:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    const/4 v1, 0x1

    .line 1159
    :try_start_2
    sput-boolean v1, Laurabuyfix/FavLib;->sDj2TTried:Z

    .line 1161
    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    .line 1163
    :cond_2
    :goto_0
    sget-object v0, Laurabuyfix/FavLib;->sDj2T:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static ensureLoaded()V
    .locals 17

    .line 236
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 237
    :try_start_0
    sget-boolean v0, Laurabuyfix/FavLib;->sLoaded:Z

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 238
    sput-boolean v0, Laurabuyfix/FavLib;->sLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 240
    :try_start_1
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v0, :cond_1

    .line 241
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    return-void

    :cond_1
    :try_start_3
    const-string v2, "items_json_v1"

    const-string v3, "[]"

    .line 242
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 243
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 244
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ge v0, v3, :cond_7

    .line 246
    :try_start_4
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "added_at"

    .line 247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    const-string v4, "seq"

    .line 248
    sget-wide v5, Laurabuyfix/FavLib;->sSeqGen:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    sput-wide v5, Laurabuyfix/FavLib;->sSeqGen:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 249
    sget-wide v4, Laurabuyfix/FavLib;->sSeqGen:J

    cmp-long v4, v13, v4

    if-lez v4, :cond_2

    sput-wide v13, Laurabuyfix/FavLib;->sSeqGen:J

    .line 250
    :cond_2
    invoke-static {v3}, Laurabuyfix/FavLib;->fromJson(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    :catchall_0
    :cond_3
    :goto_1
    move-object/from16 v16, v2

    goto :goto_2

    .line 252
    :cond_4
    invoke-static {v3}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 253
    invoke-static {v3}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 254
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_5

    goto :goto_1

    .line 255
    :cond_5
    sget-object v6, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    sget-object v15, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {v15, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_1

    .line 256
    :cond_6
    new-instance v10, Laurabuyfix/FavLib$Entry;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v7, v10

    move-object v8, v4

    move-object v9, v5

    move-object/from16 v16, v2

    move-object v2, v10

    move-object v10, v3

    :try_start_5
    invoke-direct/range {v7 .. v14}, Laurabuyfix/FavLib$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;JJ)V

    .line 257
    invoke-virtual {v6, v4, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    invoke-interface {v15, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v2, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    :goto_2
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v16

    goto :goto_0

    :catchall_2
    move-exception v0

    :try_start_6
    const-string v2, "AuraFavLib"

    const-string v3, "load err"

    .line 263
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 265
    :cond_7
    monitor-exit v1

    return-void

    :catchall_3
    move-exception v0

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v0
.end method

.method public static fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 120
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Laurabuyfix/FavLib;->fld(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static findSongByKey(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 7

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 778
    :cond_0
    sget-object v0, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 781
    :cond_1
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "B4"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "y4"

    const/4 v5, 0x1

    aput-object v3, v2, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v3, v4

    :goto_0
    if-ge v3, v1, :cond_3

    .line 786
    :try_start_1
    aget-object v5, v2, v3

    invoke-static {v0, v5}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 787
    instance-of v6, v5, Ljava/util/Map;

    if-eqz v6, :cond_2

    .line 788
    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 790
    sget-object v6, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v6, p1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v5

    :catchall_0
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :try_start_2
    const-string v1, "t"

    .line 797
    invoke-static {v0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 798
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_4
    move-object v0, p0

    .line 799
    :goto_1
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_8

    .line 800
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 801
    :try_start_3
    check-cast v0, Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 802
    :catchall_1
    :goto_2
    :try_start_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_8

    .line 803
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_3

    .line 805
    :cond_5
    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 806
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6

    sget-object v3, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 807
    :cond_6
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v2, :cond_7

    return-object v0

    :cond_7
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :catchall_2
    :cond_8
    return-object p0
.end method

.method private static fld(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    sget-object v0, Laurabuyfix/FavLib;->sFields:Ljava/util/Map;

    monitor-enter v0

    .line 101
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    .line 103
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v2

    move-object v3, p0

    :goto_0
    if-eqz v3, :cond_0

    if-nez v1, :cond_0

    .line 107
    :try_start_2
    invoke-virtual {v3, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_1
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    :goto_1
    const/4 v2, 0x1

    .line 111
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 112
    sget-object v2, Laurabuyfix/FavLib;->sFields:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 109
    :cond_1
    throw v2

    .line 114
    :cond_2
    :goto_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    .line 115
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static fromJson(Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    const-string v1, ""

    :try_start_0
    const-string v2, "nk6"

    .line 312
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 313
    sget-object v3, Laurabuyfix/FavLib;->sCtor:Ljava/lang/reflect/Constructor;

    const/16 v5, 0x12

    const/16 v6, 0x11

    const/16 v7, 0x10

    const/16 v8, 0xf

    const/16 v9, 0xe

    const/16 v10, 0xd

    const/16 v11, 0xc

    const/16 v12, 0xb

    const/16 v13, 0xa

    const/16 v14, 0x9

    const/16 v15, 0x8

    const/16 v16, 0x7

    const/16 v17, 0x6

    const/16 v18, 0x5

    const/16 v19, 0x4

    const/16 v20, 0x3

    const/16 v21, 0x2

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v4, 0x18

    if-nez v3, :cond_0

    new-array v3, v4, [Ljava/lang/Class;

    .line 314
    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v23

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v22

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v21

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v20

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v19

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v18

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v17

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v16

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v15

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v14

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v13

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v12

    sget-object v25, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v11

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v10

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v9

    sget-object v25, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v25, v3, v8

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v7

    const-class v25, Ljava/lang/String;

    aput-object v25, v3, v6

    const-class v25, Ljava/util/List;

    aput-object v25, v3, v5

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v24, 0x13

    aput-object v25, v3, v24

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x14

    aput-object v25, v3, v26

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x15

    aput-object v25, v3, v26

    sget-object v25, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v26, 0x16

    aput-object v25, v3, v26

    const-class v25, Ljava/lang/String;

    const/16 v26, 0x17

    aput-object v25, v3, v26

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    sput-object v2, Laurabuyfix/FavLib;->sCtor:Ljava/lang/reflect/Constructor;

    :cond_0
    new-array v2, v4, [Ljava/lang/Object;

    const-string v3, "a"

    .line 322
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v23

    const-string v3, "b"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v22

    const-string v3, "c"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v21

    const-string v3, "d"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v20

    const-string v3, "e"

    .line 323
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v19

    const-string v3, "f"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v18

    const-string v3, "g"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v17

    const-string v3, "h"

    .line 324
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v16

    const-string v3, "i"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v15

    const-string v3, "j"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v14

    const-string v3, "k"

    .line 325
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v13

    const-string v3, "l"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v12

    const-string v3, "m"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v11

    const-string v3, "n"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    const-string v3, "o"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    const-string v3, "p"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v8

    const-string v3, "q"

    .line 326
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "r"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    aput-object v3, v2, v5

    const-string v3, "t"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x13

    aput-object v3, v2, v4

    const-string v3, "u"

    .line 327
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x14

    aput-object v3, v2, v4

    const-string v3, "v"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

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

    invoke-static {v0}, Laurabuyfix/FavLib;->nn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x17

    aput-object v0, v2, v1

    .line 329
    sget-object v0, Laurabuyfix/FavLib;->sCtor:Ljava/lang/reflect/Constructor;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    const-string v1, "AuraFavLib"

    const-string v2, "fromJson err"

    .line 331
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method private static gMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 1137
    sget-boolean v0, Laurabuyfix/FavLib;->sGMethodTried:Z

    if-nez v0, :cond_3

    .line 1138
    const-class v0, Laurabuyfix/FavLib;

    monitor-enter v0

    .line 1139
    :try_start_0
    sget-boolean v1, Laurabuyfix/FavLib;->sGMethodTried:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_2

    .line 1141
    :try_start_1
    invoke-static {}, Laurabuyfix/FavLib;->nk6Class()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Laurabuyfix/FavLib;->nk6Class()Ljava/lang/Class;

    move-result-object p0

    :cond_0
    if-eqz p0, :cond_1

    const-string v1, "g"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    .line 1142
    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/FavLib;->sGMethod:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    const/4 p0, 0x1

    .line 1144
    :try_start_2
    sput-boolean p0, Laurabuyfix/FavLib;->sGMethodTried:Z

    .line 1146
    :cond_2
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 1148
    :cond_3
    :goto_0
    sget-object p0, Laurabuyfix/FavLib;->sGMethod:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method private static getUi3Prefs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "a"

    .line 417
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method public static handleQqCloudAdd(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 6

    const/4 p0, 0x0

    .line 882
    :try_start_0
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_0

    return p0

    .line 883
    :cond_0
    check-cast p1, Ljava/util/List;

    .line 884
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return p0

    .line 885
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/FavLib;->isQqSong(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return p0

    .line 887
    :cond_3
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 889
    sget-object v0, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 890
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, p0

    :cond_4
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 891
    :cond_5
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 892
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 893
    :try_start_2
    invoke-static {p3}, Laurabuyfix/FavLib;->resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 894
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, v1}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    .line 895
    invoke-static {p3, p0, p1}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 896
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V

    if-lez v2, :cond_7

    const-string p3, "\u5df2\u52a0\u5165\u672c\u5730\u300c\u6536\u85cf\u5e93\u300d"

    goto :goto_2

    :cond_7
    const-string p3, "\u6b4c\u66f2\u5df2\u5728\u672c\u5730\u300c\u6536\u85cf\u5e93\u300d\u4e2d"

    .line 897
    :goto_2
    invoke-static {p3}, Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz p2, :cond_a

    .line 901
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v0, "b"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/Object;

    aput-object v3, v2, p0

    invoke-virtual {p3, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    if-nez p1, :cond_9

    .line 903
    :try_start_4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p3

    array-length v0, p3

    move v2, p0

    :goto_3
    if-ge v2, v0, :cond_9

    aget-object v3, p3, v2

    const-string v4, "b"

    .line 904
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, v1, :cond_8

    move-object p1, v3

    goto :goto_4

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_9
    :goto_4
    if-eqz p1, :cond_a

    new-array p3, v1, [Ljava/lang/Object;

    .line 907
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v0, p3, p0

    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_a
    return v1

    :catchall_2
    move-exception p1

    .line 892
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p1

    const-string p2, "AuraFavLib"

    const-string p3, "handleQqCloudAdd err"

    .line 912
    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p0
.end method

.method public static handleRemoveFromFavPl(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    .line 870
    :try_start_0
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_5

    const-string v1, "local_fav_library"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 871
    :cond_0
    instance-of p0, p1, Ljava/util/Set;

    if-nez p0, :cond_1

    instance-of p0, p1, Ljava/util/List;

    if-eqz p0, :cond_4

    .line 872
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 873
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    check-cast v1, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 874
    :cond_3
    invoke-static {p0}, Laurabuyfix/FavLib;->removeByKeys(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_5
    :goto_1
    return v0
.end method

.method private static intField(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 129
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 130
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

.method public static interceptCollectionOpen(Ljava/lang/Object;)Z
    .locals 1

    :try_start_0
    const-string v0, "a"

    .line 919
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 920
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 921
    check-cast p0, Ljava/lang/String;

    const-string v0, "playlist:"

    .line 922
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 923
    :cond_0
    invoke-static {p0}, Laurabuyfix/FavLib;->isVirtualId(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 924
    invoke-static {}, Laurabuyfix/FavNav;->open()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isFav(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    .line 440
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->readComposeState()V

    .line 441
    invoke-static {p0}, Laurabuyfix/FavLib;->rememberSong(Ljava/lang/Object;)V

    .line 442
    invoke-static {p0}, Laurabuyfix/FavLib;->isQqSong(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 443
    :cond_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 444
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 445
    invoke-static {p0}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 446
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 447
    :try_start_1
    sget-object v3, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move p0, v0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    monitor-exit v2

    return p0

    :catchall_0
    move-exception p0

    .line 448
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return v0
.end method

.method private static isKugou(Ljava/lang/Object;)Z
    .locals 2

    const-string v0, "u"

    .line 179
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "m"

    .line 180
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->boolField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "kugou"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isNetease(Ljava/lang/Object;)Z
    .locals 2

    const-string v0, "m"

    .line 184
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->boolField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "u"

    .line 185
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 186
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static isQqSong(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 165
    :cond_0
    invoke-static {p0}, Laurabuyfix/FavLib;->rememberSong(Ljava/lang/Object;)V

    .line 167
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->dj2TMethod()Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 169
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 170
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_1
    const-string v1, "m"

    .line 173
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->boolField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "u"

    .line 174
    invoke-static {p0, v2}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v1, :cond_2

    const-string v1, "qq"

    .line 175
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isVirtualId(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 714
    :goto_0
    sget-object v2, Laurabuyfix/FavLib;->VIRTUAL_IDS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static keyOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 146
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->gMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 148
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 149
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 152
    :catchall_0
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "h"

    invoke-static {p0, v1}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "a"

    invoke-static {p0, v1}, Laurabuyfix/FavLib;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static kugouLikeKey(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 1193
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->yl2TMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1195
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1196
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    const-string v0, "h"

    .line 1199
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    .line 1200
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 1201
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const/16 v1, 0x3f

    .line 1202
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_2

    const/4 v2, 0x0

    .line 1203
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1204
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static listKeys()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 609
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 610
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 611
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 612
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->sortedEntriesLocked()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/FavLib$Entry;

    iget-object v3, v3, Laurabuyfix/FavLib$Entry;->key:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 613
    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static listSongs()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 600
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 601
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 602
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 603
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->sortedEntriesLocked()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/FavLib$Entry;

    iget-object v3, v3, Laurabuyfix/FavLib$Entry;->song:Ljava/lang/Object;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 604
    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static longField(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 124
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 125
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

.method public static maybeMigrateOnceAsync()V
    .locals 0

    return-void
.end method

.method private static newVirtualPlaylist()Ljava/lang/Object;
    .locals 7

    :try_start_0
    const-string v0, "nt3"

    .line 705
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Class;

    .line 706
    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/util/List;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "local_fav_library"

    aput-object v2, v1, v4

    const-string v2, "\u6536\u85cf\u5e93"

    aput-object v2, v1, v5

    .line 707
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {}, Laurabuyfix/FavLib;->listKeys()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    aput-object v2, v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static nk6Class()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1130
    sget-object v0, Laurabuyfix/FavLib;->sNk6Cls:Ljava/lang/Class;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "nk6"

    .line 1131
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->sNk6Cls:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1133
    :catchall_0
    :cond_0
    sget-object v0, Laurabuyfix/FavLib;->sNk6Cls:Ljava/lang/Class;

    return-object v0
.end method

.method private static nn(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private static notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V
    .locals 7

    .line 339
    sget-wide v0, Laurabuyfix/FavLib;->sVersion:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Laurabuyfix/FavLib;->sVersion:J

    .line 340
    invoke-static {}, Laurabuyfix/FavLib;->bumpComposeState()V

    if-eqz p0, :cond_0

    goto :goto_0

    .line 342
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->resolveUi3()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 344
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 345
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v3, "i"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    .line 346
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v4, [Ljava/lang/Object;

    add-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 349
    invoke-static {p2}, Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static onSavePlaylists(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 9

    .line 720
    :try_start_0
    instance-of v0, p1, Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 721
    :cond_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    .line 724
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_5

    .line 725
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const-string v7, "a"

    .line 726
    invoke-static {v5, v7}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 727
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_4

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Laurabuyfix/FavLib;->isVirtualId(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v8, "local_fav_library"

    .line 728
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    if-gez v0, :cond_3

    const-string v0, "c"

    .line 730
    invoke-static {v5, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 731
    instance-of v5, v0, Ljava/util/List;

    if-eqz v5, :cond_2

    .line 732
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 733
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v7, v5, Ljava/lang/String;

    if-eqz v7, :cond_1

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    move v0, v3

    .line 736
    :cond_3
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v3, v3, -0x1

    :cond_4
    add-int/2addr v3, v6

    goto :goto_0

    .line 741
    :cond_5
    invoke-static {}, Laurabuyfix/FavLib;->newVirtualPlaylist()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 742
    invoke-virtual {p1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 743
    :cond_6
    invoke-static {}, Laurabuyfix/FavLib;->listKeys()Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/FavLib;->syncNativePlaylistStore(Ljava/lang/Object;Ljava/util/List;)V

    .line 745
    :goto_2
    new-instance p1, Ljava/util/HashSet;

    invoke-static {}, Laurabuyfix/FavLib;->listKeys()Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    if-eqz v4, :cond_11

    .line 747
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 748
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 749
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 750
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 751
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_9
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 752
    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 753
    invoke-static {p0, v5}, Laurabuyfix/FavLib;->findSongByKey(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_9

    .line 754
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 757
    :cond_a
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-static {v3}, Laurabuyfix/FavLib;->removeByKeys(Ljava/util/List;)V

    .line 758
    :cond_b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_11

    .line 759
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 761
    sget-object p1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 762
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :cond_c
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v5, v7, v8}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    move-result v5

    if-eqz v5, :cond_c

    move v4, v6

    goto :goto_5

    :cond_d
    if-eqz v4, :cond_e

    .line 763
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 764
    :cond_e
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 765
    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catchall_0
    :cond_f
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 766
    :try_start_3
    invoke-static {v0}, Laurabuyfix/FavLib;->isQqSong(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v6}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :cond_10
    if-eqz v4, :cond_11

    .line 768
    :try_start_4
    invoke-static {p0, v2, v1}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_7

    :catchall_1
    move-exception p0

    .line 764
    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    const-string p1, "AuraFavLib"

    const-string v0, "onSavePlaylists err"

    .line 772
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_11
    :goto_7
    return-void
.end method

.method private static persistLocked()V
    .locals 9

    .line 270
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-static {}, Laurabuyfix/FavLib;->sortedEntriesLocked()Ljava/util/List;

    move-result-object v1

    .line 273
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const/4 v3, 0x0

    .line 274
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 275
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/FavLib$Entry;

    .line 276
    iget-object v5, v4, Laurabuyfix/FavLib$Entry;->song:Ljava/lang/Object;

    invoke-static {v5}, Laurabuyfix/FavLib;->toJson(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "added_at"

    .line 277
    iget-wide v7, v4, Laurabuyfix/FavLib$Entry;->addedAt:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v6, "seq"

    .line 278
    iget-wide v7, v4, Laurabuyfix/FavLib$Entry;->seq:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 279
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 281
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "items_json_v1"

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v1, "AuraFavLib"

    const-string v2, "persist err"

    .line 283
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method private static platformColor(Ljava/lang/String;Z)I
    .locals 1

    const-string v0, "qq"

    .line 205
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const p0, -0x19d6830b    # -2.0009625E23f

    goto :goto_0

    :cond_0
    const p0, -0x19dd7c0b

    :goto_0
    return p0

    :cond_1
    const-string v0, "netease"

    .line 206
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    const p0, -0x1917c5c6

    goto :goto_1

    :cond_2
    const p0, -0x191ac6c7

    :goto_1
    return p0

    :cond_3
    const-string v0, "kugou"

    .line 207
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz p1, :cond_4

    const p0, -0x19d74b10

    goto :goto_2

    :cond_4
    const p0, -0x19ed5b18

    :goto_2
    return p0

    :cond_5
    if-eqz p1, :cond_6

    const p0, -0x19b5aea0

    goto :goto_3

    :cond_6
    const p0, -0x19877f70

    :goto_3
    return p0
.end method

.method public static platformCounts()[I
    .locals 6

    .line 217
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 219
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 220
    :try_start_0
    sget-object v2, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/FavLib$Entry;

    .line 221
    iget-object v3, v3, Laurabuyfix/FavLib$Entry;->song:Ljava/lang/Object;

    invoke-static {v3}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "qq"

    .line 222
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    const/4 v3, 0x0

    aget v4, v0, v3

    add-int/2addr v4, v5

    aput v4, v0, v3

    goto :goto_0

    :cond_0
    const-string v4, "netease"

    .line 223
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    aget v3, v0, v5

    add-int/2addr v3, v5

    aput v3, v0, v5

    goto :goto_0

    :cond_1
    const-string v4, "kugou"

    .line 224
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    aget v4, v0, v3

    add-int/2addr v4, v5

    aput v4, v0, v3

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    aget v4, v0, v3

    add-int/2addr v4, v5

    aput v4, v0, v3

    goto :goto_0

    .line 227
    :cond_3
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static platformLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "qq"

    .line 198
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "QQ"

    return-object p0

    :cond_0
    const-string v0, "netease"

    .line 199
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u7f51\u6613\u4e91"

    return-object p0

    :cond_1
    const-string v0, "kugou"

    .line 200
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\u9177\u72d7"

    return-object p0

    :cond_2
    const-string p0, "\u672c\u5730"

    return-object p0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 94
    invoke-static {}, Laurabuyfix/FavLib;->appCtx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const-string v1, "aura_fav_lib"

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static readComposeState()V
    .locals 1

    .line 363
    :try_start_0
    sget-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    .line 364
    :cond_0
    sget-object v0, Laurabuyfix/FavLib;->sComposeState:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static readFavKeySet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1088
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1090
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->getUi3Prefs(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1091
    instance-of v1, p0, Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    .line 1092
    check-cast p0, Landroid/content/SharedPreferences;

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1093
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    if-eqz p1, :cond_1

    .line 1099
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "T2"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/Object;

    .line 1100
    invoke-virtual {p0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1101
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_1

    .line 1102
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_1
    return-object v0
.end method

.method private static readLikesForTag(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Laurabuyfix/FavLib$SourceLikes;
    .locals 7

    .line 1253
    new-instance v0, Laurabuyfix/FavLib$SourceLikes;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/FavLib$SourceLikes;-><init>(Laurabuyfix/FavLib$1;)V

    .line 1254
    iput-object p0, v0, Laurabuyfix/FavLib$SourceLikes;->tag:Ljava/lang/String;

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "qq"

    .line 1256
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    if-nez p1, :cond_0

    .line 1257
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    .line 1258
    :cond_0
    invoke-static {p1}, Laurabuyfix/FavLib;->readUi3RawFavorites(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    .line 1259
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string p2, "cloud:qq:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1260
    :cond_2
    iget-object p0, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    iput p0, v0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    .line 1261
    iput-boolean v4, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    :cond_3
    const-string v3, "local"

    .line 1264
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    if-nez p1, :cond_4

    .line 1265
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    .line 1266
    :cond_4
    invoke-static {p1}, Laurabuyfix/FavLib;->readUi3RawFavorites(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    .line 1267
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_5

    const-string p2, "local:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p2, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1268
    :cond_6
    iget-object p0, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    iput p0, v0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    .line 1269
    iput-boolean v4, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    :cond_7
    const-string p1, "kugou"

    .line 1272
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v3, "getValue"

    if-eqz p1, :cond_e

    if-nez p2, :cond_8

    .line 1273
    :try_start_1
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    :cond_8
    const-string p0, "X3"

    .line 1274
    invoke-static {p2, p0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_9

    .line 1275
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    .line 1276
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1277
    instance-of p1, p0, Ljava/util/Set;

    if-nez p1, :cond_a

    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    .line 1278
    :cond_a
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 1279
    check-cast p0, Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1280
    :cond_b
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_c

    iget-object p2, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    check-cast p1, Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1281
    :cond_d
    iget-object p0, v0, Laurabuyfix/FavLib$SourceLikes;->strKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    iput p0, v0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    .line 1282
    iput-boolean v4, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    :cond_e
    const-string p1, "netease"

    .line 1285
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    if-nez p2, :cond_f

    .line 1286
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    return-object v0

    .line 1288
    :cond_f
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "T0"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1289
    :catchall_0
    :try_start_3
    instance-of p0, v1, Ljava/util/Set;

    if-nez p0, :cond_10

    const-string p0, "z2"

    .line 1290
    invoke-static {p2, p0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz p0, :cond_10

    .line 1292
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1295
    :catchall_1
    :cond_10
    :try_start_5
    instance-of p0, v1, Ljava/util/Set;

    if-nez p0, :cond_11

    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    return-object v0

    .line 1296
    :cond_11
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1297
    :try_start_6
    check-cast v1, Ljava/util/Set;

    invoke-interface {p0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1298
    :catchall_2
    :try_start_7
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_3
    :cond_12
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 1299
    instance-of p2, p1, Ljava/lang/Number;

    if-eqz p2, :cond_13

    iget-object p2, v0, Laurabuyfix/FavLib$SourceLikes;->longIds:Ljava/util/Set;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1300
    :cond_13
    instance-of p2, p1, Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz p2, :cond_12

    .line 1301
    :try_start_8
    iget-object p2, v0, Laurabuyfix/FavLib$SourceLikes;->longIds:Ljava/util/Set;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    .line 1304
    :cond_14
    :try_start_9
    iget-object p0, v0, Laurabuyfix/FavLib$SourceLikes;->longIds:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    iput p0, v0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    .line 1305
    iput-boolean v4, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    return-object v0

    .line 1309
    :catchall_4
    iput-boolean v2, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    :cond_15
    return-object v0
.end method

.method private static readUi3RawFavorites(Ljava/lang/Object;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1225
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1227
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->getUi3Prefs(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1228
    instance-of v1, p0, Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1

    .line 1229
    check-cast p0, Landroid/content/SharedPreferences;

    const-string v1, "favorites"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1231
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1236
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 1238
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "T2"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 1239
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1240
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_3

    .line 1241
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1242
    :try_start_2
    check-cast p0, Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1243
    :catchall_1
    :try_start_3
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1244
    invoke-static {v1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    :cond_3
    return-object v0
.end method

.method public static refreshVisibleFavViews()V
    .locals 2

    .line 549
    sget-object v0, Laurabuyfix/FavLib;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/FavLib$3;

    invoke-direct {v1}, Laurabuyfix/FavLib$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static rememberSong(Ljava/lang/Object;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 1184
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1185
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 1186
    :cond_1
    sget-object v1, Laurabuyfix/FavLib;->sKnownSongs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    const/16 v3, 0xfa0

    if-lt v2, v3, :cond_2

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 1187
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

.method public static removeByKeys(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 560
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    if-eqz p0, :cond_7

    .line 561
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 562
    :cond_0
    invoke-static {}, Laurabuyfix/FavLib;->resolveUi3()Ljava/lang/Object;

    move-result-object v0

    .line 564
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 565
    :try_start_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 567
    sget-object v6, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Laurabuyfix/FavLib$Entry;

    goto :goto_1

    .line 570
    :cond_2
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/FavLib$Entry;

    .line 571
    iget-object v8, v7, Laurabuyfix/FavLib$Entry;->song:Ljava/lang/Object;

    invoke-static {v8}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v5, v7

    :cond_4
    :goto_1
    if-eqz v5, :cond_1

    .line 575
    sget-object v3, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    iget-object v4, v5, Laurabuyfix/FavLib$Entry;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    sget-object v3, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    iget-object v4, v5, Laurabuyfix/FavLib$Entry;->dedupe:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 577
    iget-object v3, v5, Laurabuyfix/FavLib$Entry;->key:Ljava/lang/String;

    invoke-static {v0, v3, v2}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V

    const/4 v3, 0x1

    goto :goto_0

    :cond_5
    if-eqz v3, :cond_6

    .line 581
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 582
    :cond_6
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_8

    .line 583
    :try_start_2
    invoke-static {v0, v2, v5}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 582
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_7
    :goto_2
    return-void

    :catchall_1
    move-exception p0

    const-string v0, "AuraFavLib"

    const-string v1, "removeByKeys err"

    .line 585
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8
    :goto_3
    return-void
.end method

.method private static removeLockedByKey(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 467
    :cond_0
    sget-object v1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/FavLib$Entry;

    if-eqz p0, :cond_1

    .line 468
    sget-object v0, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    iget-object p0, p0, Laurabuyfix/FavLib$Entry;->dedupe:Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public static removeOne(Ljava/lang/Object;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 592
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 593
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    invoke-static {v0}, Laurabuyfix/FavLib;->removeByKeys(Ljava/util/List;)V

    const-string p0, "\u5df2\u79fb\u51fa\u6536\u85cf\u5e93"

    .line 595
    invoke-static {p0}, Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static removeRefreshListener(Ljava/lang/Runnable;)V
    .locals 1

    .line 546
    sget-object v0, Laurabuyfix/FavLib;->sRefreshListeners:Ljava/util/List;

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

.method private static resolveUi3()Ljava/lang/Object;
    .locals 12

    const/4 v0, 0x0

    .line 383
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->appCtx()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    .line 385
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x1

    aput-object v1, v3, v5

    move v1, v4

    :goto_0
    if-ge v1, v2, :cond_4

    .line 387
    aget-object v5, v3, v1

    if-nez v5, :cond_1

    goto :goto_2

    .line 389
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v6

    array-length v7, v6

    move v8, v4

    :goto_1
    if-ge v8, v7, :cond_3

    aget-object v9, v6, v8

    .line 390
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    array-length v10, v10

    if-nez v10, :cond_2

    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "ui3"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v10, :cond_2

    :try_start_1
    new-array v10, v4, [Ljava/lang/Object;

    .line 392
    invoke-virtual {v9, v5, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v9, :cond_2

    return-object v9

    :catchall_0
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_1
    :cond_4
    return-object v0
.end method

.method private static resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    if-eqz p0, :cond_0

    :try_start_0
    const-string v0, "b"

    .line 405
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 407
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "l"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    .line 408
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 412
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/FavLib;->resolveUi3()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static runMigration(Z)V
    .locals 16

    const/4 v1, 0x0

    .line 1031
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 1032
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1033
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v3

    .line 1034
    invoke-static {v3}, Laurabuyfix/FavLib;->resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 1036
    :cond_0
    invoke-static {v3}, Laurabuyfix/FavLib;->candidatePool(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 1037
    invoke-static {}, Laurabuyfix/FavLib;->allSourceTags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    move v7, v1

    :goto_0
    :try_start_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    if-nez p0, :cond_1

    .line 1039
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "mig_done_"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1040
    :cond_1
    invoke-static {v8, v4, v3}, Laurabuyfix/FavLib;->readLikesForTag(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Laurabuyfix/FavLib$SourceLikes;

    move-result-object v0

    .line 1041
    iget-boolean v9, v0, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    if-nez v9, :cond_2

    goto :goto_0

    .line 1042
    :cond_2
    iget v9, v0, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    const/4 v10, 0x1

    if-nez v9, :cond_3

    .line 1043
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "mig_done_"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 1046
    :cond_3
    invoke-static {v0, v5}, Laurabuyfix/FavLib;->collectMatchesForSource(Laurabuyfix/FavLib$SourceLikes;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1047
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_0

    .line 1050
    :cond_4
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 1052
    :try_start_3
    sget-object v11, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1053
    :try_start_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move v12, v1

    :cond_5
    :goto_1
    :try_start_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1054
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v13, v14, v15}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    move-result v14

    if-eqz v14, :cond_5

    add-int/lit8 v12, v12, 0x1

    const-string v14, "qq"

    .line 1056
    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1059
    :cond_6
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 1060
    monitor-exit v11

    move v0, v10

    goto :goto_3

    :catchall_0
    move-exception v0

    move v12, v1

    :goto_2
    monitor-exit v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move v12, v1

    :catchall_3
    move v0, v1

    :goto_3
    if-nez v0, :cond_7

    goto/16 :goto_0

    .line 1063
    :cond_7
    :try_start_7
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_4
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 1064
    :try_start_8
    invoke-static {v9}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9, v10}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_4

    .line 1066
    :cond_8
    :try_start_9
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "mig_done_"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    add-int/2addr v7, v12

    goto/16 :goto_0

    :catchall_5
    move-exception v0

    :try_start_a
    const-string v8, "AuraFavLib"

    const-string v9, "migrate source failed"

    .line 1069
    invoke-static {v8, v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto/16 :goto_0

    .line 1075
    :cond_9
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 1076
    :try_start_b
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->checkAllDoneLocked(Landroid/content/SharedPreferences;)V

    .line 1077
    sput-boolean v1, Laurabuyfix/FavLib;->sMigrating:Z

    .line 1078
    monitor-exit v2

    goto :goto_7

    :catchall_6
    move-exception v0

    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    throw v0

    :catchall_7
    move-exception v0

    goto :goto_6

    .line 1035
    :cond_a
    :goto_5
    :try_start_c
    sput-boolean v1, Laurabuyfix/FavLib;->sMigrating:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 1075
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 1076
    :try_start_d
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->checkAllDoneLocked(Landroid/content/SharedPreferences;)V

    .line 1077
    sput-boolean v1, Laurabuyfix/FavLib;->sMigrating:Z

    .line 1078
    monitor-exit v2

    return-void

    :catchall_8
    move-exception v0

    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    throw v0

    :catchall_9
    move-exception v0

    move v7, v1

    :goto_6
    :try_start_e
    const-string v2, "AuraFavLib"

    const-string v3, "migrate error"

    .line 1073
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    .line 1075
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 1076
    :try_start_f
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->checkAllDoneLocked(Landroid/content/SharedPreferences;)V

    .line 1077
    sput-boolean v1, Laurabuyfix/FavLib;->sMigrating:Z

    .line 1078
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 1080
    :goto_7
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/FavLib;->resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-lez v7, :cond_b

    const/4 v2, 0x0

    .line 1082
    invoke-static {v0, v1, v2}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 1083
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V

    :cond_b
    return-void

    :catchall_a
    move-exception v0

    .line 1078
    :try_start_10
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    throw v0

    :catchall_b
    move-exception v0

    .line 1075
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 1076
    :try_start_11
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/FavLib;->checkAllDoneLocked(Landroid/content/SharedPreferences;)V

    .line 1077
    sput-boolean v1, Laurabuyfix/FavLib;->sMigrating:Z

    .line 1078
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 1079
    throw v0

    :catchall_c
    move-exception v0

    .line 1078
    :try_start_12
    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    throw v0
.end method

.method private static runSupplement()I
    .locals 16

    .line 985
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 986
    invoke-static {}, Laurabuyfix/FavLib;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 989
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v2

    .line 990
    invoke-static {v2}, Laurabuyfix/FavLib;->resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 991
    invoke-static {v2}, Laurabuyfix/FavLib;->candidatePool(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 992
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 994
    sget-object v6, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 995
    :try_start_1
    invoke-static {}, Laurabuyfix/FavLib;->allSourceTags()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/4 v8, 0x0

    :goto_0
    :try_start_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 996
    invoke-static {v9, v3, v2}, Laurabuyfix/FavLib;->readLikesForTag(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Laurabuyfix/FavLib$SourceLikes;

    move-result-object v11

    .line 997
    iget-boolean v12, v11, Laurabuyfix/FavLib$SourceLikes;->loaded:Z

    if-nez v12, :cond_0

    goto :goto_0

    .line 998
    :cond_0
    iget v12, v11, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    if-nez v12, :cond_1

    .line 999
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "mig_done_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v11, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 1002
    :cond_1
    invoke-static {v11, v4}, Laurabuyfix/FavLib;->collectMatchesForSource(Laurabuyfix/FavLib$SourceLikes;Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 1003
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v2

    .line 1004
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v14, v1, v2}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v8, v8, 0x1

    const-string v1, "qq"

    .line 1006
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    move-object v2, v15

    goto :goto_1

    :cond_3
    move-object v15, v2

    .line 1010
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    iget v1, v11, Laurabuyfix/FavLib$SourceLikes;->nativeCount:I

    if-nez v1, :cond_5

    .line 1011
    :cond_4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "mig_done_"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    move-object v2, v15

    goto/16 :goto_0

    :cond_6
    if-lez v8, :cond_7

    .line 1014
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 1015
    :cond_7
    invoke-static {v0}, Laurabuyfix/FavLib;->checkAllDoneLocked(Landroid/content/SharedPreferences;)V

    .line 1016
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1017
    :try_start_3
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1018
    :try_start_4
    invoke-static {v1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1, v10}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1020
    :try_start_5
    invoke-static {v3, v1, v0}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 1021
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move v1, v8

    goto :goto_4

    :catchall_2
    move-exception v0

    move v1, v8

    goto :goto_3

    :catchall_3
    move-exception v0

    const/4 v1, 0x0

    .line 1016
    :goto_3
    :try_start_6
    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_4

    :catchall_5
    move-exception v0

    goto :goto_3

    :catchall_6
    move-exception v0

    const/4 v1, 0x0

    :goto_4
    const-string v2, "AuraFavLib"

    const-string v3, "supplement error"

    .line 1023
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v8, v1

    :goto_5
    return v8
.end method

.method private static sortedEntriesLocked()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Laurabuyfix/FavLib$Entry;",
            ">;"
        }
    .end annotation

    .line 288
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 289
    new-instance v1, Laurabuyfix/FavLib$1;

    invoke-direct {v1}, Laurabuyfix/FavLib$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 139
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 140
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static supplementFromLikes()V
    .locals 3

    const-string v0, "\u6b63\u5728\u4ece\u300c\u6211\u559c\u6b22\u300d\u8865\u5145\u2026"

    .line 973
    invoke-static {v0}, Laurabuyfix/FavLib;->toast(Ljava/lang/String;)V

    .line 974
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/FavLib$5;

    invoke-direct {v1}, Laurabuyfix/FavLib$5;-><init>()V

    const-string v2, "AuraFavSupp"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 980
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 981
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static syncExternalLike(Ljava/lang/Object;Z)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 510
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 511
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 514
    :cond_1
    sget-object v1, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_2

    .line 516
    :try_start_1
    sget-object p1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-static {p0}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 517
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p0, v2, v3}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    move-result p0

    goto :goto_1

    .line 520
    :cond_2
    sget-object p1, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-static {p0}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    goto :goto_1

    .line 521
    :cond_4
    :goto_0
    invoke-static {v0}, Laurabuyfix/FavLib;->removeLockedByKey(Ljava/lang/String;)Z

    .line 522
    sget-object p1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-static {p0}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    .line 523
    invoke-static {p0}, Laurabuyfix/FavLib;->removeLockedByKey(Ljava/lang/String;)Z

    :cond_5
    const/4 p0, 0x1

    :goto_1
    if-eqz p0, :cond_6

    .line 527
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    .line 528
    :cond_6
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_7

    .line 529
    :try_start_2
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 528
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    const-string p1, "AuraFavLib"

    const-string v0, "syncExternalLike err"

    .line 531
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    :goto_2
    return-void
.end method

.method private static syncNativePlaylistStore(Ljava/lang/Object;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "id"

    const-string v1, "playlists"

    if-eqz p0, :cond_0

    goto :goto_0

    .line 666
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->resolveUi3()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 668
    :cond_1
    invoke-static {p0}, Laurabuyfix/FavLib;->getUi3Prefs(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 669
    instance-of v3, v2, Landroid/content/SharedPreferences;

    if-nez v3, :cond_2

    return-void

    .line 670
    :cond_2
    check-cast v2, Landroid/content/SharedPreferences;

    const-string v3, "[]"

    .line 671
    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 673
    :try_start_1
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    :try_start_2
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 674
    :goto_1
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    move v7, v6

    .line 675
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 676
    :cond_3
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 677
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "local_fav_library"

    .line 678
    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "name"

    const-string v9, "\u6536\u85cf\u5e93"

    .line 679
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "songs"

    .line 680
    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 681
    invoke-virtual {p1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move v5, v6

    .line 682
    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_6

    .line 683
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_4

    goto :goto_4

    .line 685
    :cond_4
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Laurabuyfix/FavLib;->isVirtualId(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_4

    .line 686
    :cond_5
    invoke-virtual {p1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 688
    :cond_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz v3, :cond_7

    .line 689
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 690
    :cond_7
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 692
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "c"

    new-array v1, v6, [Ljava/lang/Class;

    .line 693
    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "i"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 694
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v6

    invoke-virtual {p1, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    add-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v6

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :catchall_1
    move-exception p0

    const-string p1, "AuraFavLib"

    const-string v0, "syncNativePlaylistStore err"

    .line 698
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catchall_2
    :cond_8
    :goto_5
    return-void
.end method

.method private static syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 3

    const-string v0, "favorites"

    if-eqz p1, :cond_4

    const-string v1, "cloud:qq:"

    .line 422
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 424
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->getUi3Prefs(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 425
    instance-of v1, p0, Landroid/content/SharedPreferences;

    if-nez v1, :cond_1

    return-void

    .line 426
    :cond_1
    check-cast p0, Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    .line 427
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 428
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_2
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :goto_0
    if-eqz p2, :cond_3

    .line 430
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_1

    .line 431
    :cond_3
    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    :goto_1
    if-eqz p1, :cond_4

    .line 433
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_2
    return-void
.end method

.method private static tagKeyOfSong(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 933
    invoke-static {p0}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tagOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 190
    invoke-static {p0}, Laurabuyfix/FavLib;->isQqSong(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "qq"

    return-object p0

    .line 191
    :cond_0
    invoke-static {p0}, Laurabuyfix/FavLib;->isKugou(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "kugou"

    return-object p0

    .line 192
    :cond_1
    invoke-static {p0}, Laurabuyfix/FavLib;->isNetease(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "netease"

    return-object p0

    :cond_2
    const-string p0, "local"

    return-object p0
.end method

.method public static titleOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    const-string v0, "b"

    .line 160
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toJson(Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 299
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 300
    sget-object v1, Laurabuyfix/FavLib;->LONG_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/FavLib;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v0, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 301
    :cond_0
    sget-object v1, Laurabuyfix/FavLib;->INT_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/FavLib;->intField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 302
    :cond_1
    sget-object v1, Laurabuyfix/FavLib;->BOOL_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_2
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Laurabuyfix/FavLib;->boolField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 303
    :cond_2
    sget-object v1, Laurabuyfix/FavLib;->STR_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    :goto_3
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    invoke-static {p0, v4}, Laurabuyfix/FavLib;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 305
    :cond_3
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    const-string v1, "s"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static toast(Ljava/lang/String;)V
    .locals 2

    .line 370
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 371
    invoke-static {}, Laurabuyfix/FavLib;->appCtx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 372
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 374
    :cond_0
    sget-object v0, Laurabuyfix/FavLib;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/FavLib$2;

    invoke-direct {v1, p0}, Laurabuyfix/FavLib$2;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static toggleFav(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 474
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    if-nez p1, :cond_0

    return-void

    .line 476
    :cond_0
    invoke-static {p1}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 477
    invoke-static {p1}, Laurabuyfix/FavLib;->dedupeOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 479
    invoke-static {p0}, Laurabuyfix/FavLib;->resolveUi3FromV50(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 480
    sget-object v2, Laurabuyfix/FavLib;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 481
    :try_start_1
    sget-object v3, Laurabuyfix/FavLib;->sByKey:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2

    sget-object v4, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 492
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 493
    invoke-static {p1, v3, v4}, Laurabuyfix/FavLib;->addLocked(Ljava/lang/Object;J)Z

    .line 494
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    move p1, v5

    goto :goto_2

    .line 482
    :cond_2
    :goto_0
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Laurabuyfix/FavLib$Entry;

    if-nez p1, :cond_4

    .line 484
    sget-object p1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 485
    invoke-virtual {v3, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Laurabuyfix/FavLib$Entry;

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_4

    .line 486
    iget-object p1, p1, Laurabuyfix/FavLib$Entry;->key:Ljava/lang/String;

    move-object v0, p1

    .line 488
    :cond_4
    sget-object p1, Laurabuyfix/FavLib;->sDedupeToKey:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 490
    invoke-static {}, Laurabuyfix/FavLib;->persistLocked()V

    const/4 p1, 0x0

    .line 497
    :goto_2
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 498
    :try_start_2
    invoke-static {p0, v0, p1}, Laurabuyfix/FavLib;->syncUi3FavoritesSet(Ljava/lang/Object;Ljava/lang/String;Z)V

    if-eqz p1, :cond_5

    const-string p1, "\u5df2\u52a0\u5165\u672c\u5730\u6536\u85cf\u5e93"

    goto :goto_3

    :cond_5
    const-string p1, "\u5df2\u79fb\u51fa\u6536\u85cf\u5e93"

    .line 499
    :goto_3
    invoke-static {p0, v5, p1}, Laurabuyfix/FavLib;->notifyChanged(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 500
    invoke-static {}, Laurabuyfix/FavLib;->refreshVisibleFavViews()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_0
    move-exception p0

    .line 497
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    const-string p1, "AuraFavLib"

    const-string v0, "toggleFav err"

    .line 502
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    return-void
.end method

.method public static toggleFavFromUi3(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    const/4 p0, 0x0

    .line 537
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/FavLib;->toggleFav(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static wrapPlaylists(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p1

    .line 620
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 622
    :try_start_0
    invoke-static {}, Laurabuyfix/FavLib;->ensureLoaded()V

    .line 623
    invoke-static {}, Laurabuyfix/FavLib;->readComposeState()V

    .line 624
    invoke-static {}, Laurabuyfix/FavLib;->maybeMigrateOnceAsync()V

    const-string v0, "nt3"

    .line 625
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    .line 626
    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const-class v5, Ljava/util/List;

    const/4 v8, 0x2

    aput-object v5, v4, v8

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 627
    invoke-static {}, Laurabuyfix/FavLib;->listKeys()Ljava/util/List;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    const-string v9, "local_fav_library"

    aput-object v9, v5, v6

    const-string v9, "\u6536\u85cf\u5e93"

    aput-object v9, v5, v7

    .line 628
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    aput-object v9, v5, v8

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 629
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x4

    new-array v9, v5, [Ljava/lang/String;

    const-string v10, "qq"

    aput-object v10, v9, v6

    const-string v10, "netease"

    aput-object v10, v9, v7

    const-string v10, "kugou"

    aput-object v10, v9, v8

    const-string v10, "local"

    aput-object v10, v9, v3

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "local_fav_qq"

    aput-object v11, v10, v6

    const-string v11, "local_fav_netease"

    aput-object v11, v10, v7

    const-string v11, "local_fav_kugou"

    aput-object v11, v10, v8

    const-string v11, "local_fav_local"

    aput-object v11, v10, v3

    new-array v11, v5, [Ljava/lang/String;

    const-string v12, "QQ\u97f3\u4e50\u00b7\u6536\u85cf"

    aput-object v12, v11, v6

    const-string v12, "\u7f51\u6613\u4e91\u00b7\u6536\u85cf"

    aput-object v12, v11, v7

    const-string v12, "\u9177\u72d7\u00b7\u6536\u85cf"

    aput-object v12, v11, v8

    const-string v12, "\u672c\u5730\u00b7\u6536\u85cf"

    aput-object v12, v11, v3

    .line 635
    invoke-static {}, Laurabuyfix/FavLib;->listSongs()Ljava/util/List;

    move-result-object v12

    move v13, v6

    :goto_0
    if-ge v13, v5, :cond_3

    .line 637
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 638
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 639
    aget-object v5, v9, v13

    invoke-static/range {v16 .. v16}, Laurabuyfix/FavLib;->tagOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static/range {v16 .. v16}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v5, 0x4

    const/4 v8, 0x2

    goto :goto_1

    .line 641
    :cond_1
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    new-array v5, v3, [Ljava/lang/Object;

    aget-object v8, v10, v13

    aput-object v8, v5, v6

    aget-object v8, v11, v13

    aput-object v8, v5, v7

    const/4 v8, 0x2

    aput-object v14, v5, v8

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    const/4 v8, 0x2

    :goto_2
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x4

    goto :goto_0

    .line 643
    :cond_3
    instance-of v0, v1, Ljava/util/List;

    if-eqz v0, :cond_6

    .line 644
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    const-string v5, "a"

    .line 646
    invoke-static {v3, v5}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 647
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/FavLib;->isVirtualId(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_3

    .line 648
    :cond_5
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    move-object/from16 v0, p0

    .line 651
    invoke-static {v0, v4}, Laurabuyfix/FavLib;->syncNativePlaylistStore(Ljava/lang/Object;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    const-string v3, "AuraFavLib"

    const-string v4, "wrapPlaylists err"

    .line 654
    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 655
    instance-of v0, v1, Ljava/util/List;

    if-eqz v0, :cond_7

    new-instance v0, Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    :cond_7
    return-object v2
.end method

.method private static yl2TMethod()Ljava/lang/reflect/Method;
    .locals 4

    .line 1167
    sget-boolean v0, Laurabuyfix/FavLib;->sYl2TTried:Z

    if-nez v0, :cond_2

    .line 1168
    const-class v0, Laurabuyfix/FavLib;

    monitor-enter v0

    .line 1169
    :try_start_0
    sget-boolean v1, Laurabuyfix/FavLib;->sYl2TTried:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 1171
    :try_start_1
    invoke-static {}, Laurabuyfix/FavLib;->nk6Class()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "yl2"

    .line 1172
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "T"

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/FavLib;->sYl2T:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    const/4 v1, 0x1

    .line 1174
    :try_start_2
    sput-boolean v1, Laurabuyfix/FavLib;->sYl2TTried:Z

    .line 1176
    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    .line 1178
    :cond_2
    :goto_0
    sget-object v0, Laurabuyfix/FavLib;->sYl2T:Ljava/lang/reflect/Method;

    return-object v0
.end method
