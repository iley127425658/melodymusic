.class public final Laurabuyfix/UniFav;
.super Ljava/lang/Object;
.source "UniFav.java"


# static fields
.field private static final EMPTY_RETRY_MS:J = 0x7530L

.field private static final KEY_PREFIX:Ljava/lang/String; = "playlist:"

.field private static final LIKE_LOCAL_KEY:Ljava/lang/String; = "playlist:aura_like_local:like"

.field private static final MAIN:Landroid/os/Handler;

.field private static final ORDER:[Ljava/lang/String;

.field private static final PL_KUGOU:Ljava/lang/String; = "kugou"

.field private static final PL_NETEASE:Ljava/lang/String; = "netease"

.field private static final PL_QQ:Ljava/lang/String; = "qq"

.field private static final STATE_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "UniFav"

.field private static volatile sBannerIsQq:Z

.field private static volatile sBk0:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sComposeState:Ljava/lang/Object;

.field private static sComposeVer:I

.field private static sDrawWithContent:Ljava/lang/reflect/Method;

.field private static sF32:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sF32Ctor5:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static sF32Ctor6:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static sKf4:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sLastBumpAt:J

.field private static final sLastKick:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastLogAt:J

.field private static sLc2:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sNativeCanvas:Ljava/lang/reflect/Method;

.field private static sNc2:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sRj0:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sWw0:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sZ6:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 30
    const-string v0, "netease"

    const-string v1, "kugou"

    const-string v2, "qq"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->ORDER:[Ljava/lang/String;

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/UniFav;->MAIN:Landroid/os/Handler;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/UniFav;->sLastKick:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/UniFav;->STATE_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-static {}, Laurabuyfix/UniFav;->bk0c()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Laurabuyfix/UniFav;->openPlaylist(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$200()V
    .locals 0

    .line 27
    invoke-static {}, Laurabuyfix/UniFav;->bumpComposeState()V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->drawBadge(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static albumNorm(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 221
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 222
    :cond_0
    const-string v1, "\u3000"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static allow(Ljava/lang/String;J)Z
    .locals 5

    .line 435
    sget-object v0, Laurabuyfix/UniFav;->sLastKick:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-eqz v1, :cond_0

    .line 436
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long v1, p1, v1

    const-wide/16 v3, 0x7530

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 437
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static b55List(Ljava/lang/Object;)Ljava/util/List;
    .locals 1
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

    .line 268
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 269
    :cond_0
    const-string v0, "getValue"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 270
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 271
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/UniFavBadgeOpt;->badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bannerLiked(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 6

    .line 141
    const-string p2, "qq"

    const/4 v0, 0x0

    :try_start_0
    sput-boolean v0, Laurabuyfix/UniFav;->sBannerIsQq:Z

    if-eqz p0, :cond_3

    .line 142
    invoke-static {p0, p2}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 143
    invoke-static {p0, p2}, Laurabuyfix/UniFav;->playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 144
    invoke-static {p0}, Laurabuyfix/UniFav;->qqUin(Ljava/lang/Object;)J

    move-result-wide v1

    const/4 p0, 0x0

    .line 146
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 147
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 148
    invoke-static {v3}, Laurabuyfix/UniFav;->specialType(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_1

    const-wide/16 v4, 0x0

    cmp-long p0, v1, v4

    if-lez p0, :cond_0

    .line 150
    const-string p0, "f"

    invoke-static {v3, p0}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    cmp-long p0, v4, v1

    if-nez p0, :cond_0

    move-object p0, v3

    goto :goto_1

    :cond_0
    move-object p0, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p0, :cond_3

    const/4 p2, 0x1

    .line 154
    sput-boolean p2, Laurabuyfix/UniFav;->sBannerIsQq:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 159
    const-string p2, "UniFav"

    const-string v0, "bannerLiked fallback"

    invoke-static {p2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    return-object p1
.end method

.method public static bannerLikedLogin(Z)Z
    .locals 1

    .line 165
    sget-boolean v0, Laurabuyfix/UniFav;->sBannerIsQq:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method

.method private static bk0c()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    sget-object v0, Laurabuyfix/UniFav;->sBk0:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "bk0"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sBk0:Ljava/lang/Class;

    .line 174
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sBk0:Ljava/lang/Class;

    return-object v0
.end method

.method private static bumpComposeState()V
    .locals 2

    .line 502
    :try_start_0
    sget-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    .line 504
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->STATE_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget v1, Laurabuyfix/UniFav;->sComposeVer:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Laurabuyfix/UniFav;->sComposeVer:I

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 505
    :try_start_2
    sget-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 504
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

.method private static bumpLater()V
    .locals 7

    .line 443
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 444
    sget-wide v2, Laurabuyfix/UniFav;->sLastBumpAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 445
    :cond_0
    sput-wide v0, Laurabuyfix/UniFav;->sLastBumpAt:J

    const/4 v0, 0x7

    .line 446
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 448
    sget-object v3, Laurabuyfix/UniFav;->MAIN:Landroid/os/Handler;

    new-instance v4, Laurabuyfix/UniFav$3;

    invoke-direct {v4}, Laurabuyfix/UniFav$3;-><init>()V

    aget-wide v5, v1, v2

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void

    :array_0
    .array-data 8
        0x15e
        0x320
        0x5dc
        0xa28
        0x1068
        0x1964
        0x2328
    .end array-data
.end method

.method private static callBool(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Laurabuyfix/UniFavPerf;->callBool(Ljava/lang/Object;Ljava/lang/String;Z)V

    return-void
.end method

.method private static callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/UniFavPerf;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 628
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static callStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 275
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 276
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static drawBadge(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/UniFavBadgeOpt;->drawBadge(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static dwMethod()Ljava/lang/reflect/Method;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 553
    sget-object v0, Laurabuyfix/UniFav;->sDrawWithContent:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 554
    const-string v0, "d9"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {}, Laurabuyfix/UniFav;->kf4()Ljava/lang/Class;

    move-result-object v1

    invoke-static {}, Laurabuyfix/UniFav;->nc2()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "H"

    invoke-static {v0, v2, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sDrawWithContent:Ljava/lang/reflect/Method;

    .line 556
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sDrawWithContent:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static f32()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 634
    sget-object v0, Laurabuyfix/UniFav;->sF32:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "f32"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sF32:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sF32:Ljava/lang/Class;

    return-object v0
.end method

.method private static f32Ctor5()Ljava/lang/reflect/Constructor;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 640
    sget-object v0, Laurabuyfix/UniFav;->sF32Ctor5:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_0

    invoke-static {}, Laurabuyfix/UniFav;->f32()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    invoke-static {}, Laurabuyfix/UniFav;->lc2()Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sF32Ctor5:Ljava/lang/reflect/Constructor;

    .line 641
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sF32Ctor5:Ljava/lang/reflect/Constructor;

    return-object v0
.end method

.method private static f32Ctor6()Ljava/lang/reflect/Constructor;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 644
    sget-object v0, Laurabuyfix/UniFav;->sF32Ctor6:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_0

    invoke-static {}, Laurabuyfix/UniFav;->f32()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    invoke-static {}, Laurabuyfix/UniFav;->lc2()Ljava/lang/Class;

    move-result-object v5

    invoke-static {}, Laurabuyfix/UniFav;->z6()Ljava/lang/Class;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sF32Ctor6:Ljava/lang/reflect/Constructor;

    .line 645
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sF32Ctor6:Ljava/lang/reflect/Constructor;

    return-object v0
.end method

.method private static fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/UniFavPerf;->fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/UniFavPerf;->fieldGet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static intFld(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    .line 659
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return v0
.end method

.method private static kf4()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 635
    sget-object v0, Laurabuyfix/UniFav;->sKf4:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "kf4"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sKf4:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sKf4:Ljava/lang/Class;

    return-object v0
.end method

.method private static kickAlbumRefresh(Ljava/lang/Object;)V
    .locals 5

    .line 290
    const-string v0, "kugou"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 292
    :try_start_0
    const-string v3, "qq"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "W2"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/UniFav;->b55List(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "alb_qq"

    invoke-static {v3, v1, v2}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 293
    const-string v3, "k4"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 294
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    :catchall_0
    :cond_0
    :try_start_1
    const-string v3, "netease"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 299
    const-string v3, "n2"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 300
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_1

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 301
    const-string v3, "alb_ne"

    invoke-static {v3, v1, v2}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 302
    const-string v3, "T3"

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 303
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 308
    :catchall_1
    :cond_1
    :try_start_2
    invoke-static {p0, v0}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->platformAlbums(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "alb_kg"

    invoke-static {v0, v1, v2}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 309
    const-string v0, "b4"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Laurabuyfix/UniFav;->callBool(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 310
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_2
    return-void
.end method

.method private static kickRefresh(Ljava/lang/Object;)V
    .locals 7

    .line 412
    const-string v0, "kugou"

    const-string v1, "UniFav"

    const-string v2, "netease"

    const-string v3, "qq"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 414
    :try_start_0
    invoke-static {p0, v2}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v2, v4, v5}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 415
    const-string v2, "T3"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 416
    sget-object v2, Laurabuyfix/UniFav;->sLastKick:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 419
    const-string v6, "kick netease failed"

    invoke-static {v1, v6, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 421
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {p0, v3}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0, v3}, Laurabuyfix/UniFav;->playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v3, v4, v5}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 422
    const-string v2, "k4"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 423
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 425
    const-string v3, "kick qq failed"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 427
    :cond_1
    :goto_1
    :try_start_2
    invoke-static {p0, v0}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v0, v4, v5}, Laurabuyfix/UniFav;->allow(Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 428
    const-string v0, "b4"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Laurabuyfix/UniFav;->callBool(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 429
    invoke-static {}, Laurabuyfix/UniFav;->bumpLater()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 431
    const-string v0, "kick kugou failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_2
    return-void
.end method

.method private static lc2()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 632
    sget-object v0, Laurabuyfix/UniFav;->sLc2:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "lc2"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sLc2:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sLc2:Ljava/lang/Class;

    return-object v0
.end method

.method private static loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 393
    :try_start_0
    const-string v1, "b"

    invoke-static {p0, v1}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 394
    const-string v2, "qq"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 395
    const-string p1, "M1"

    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    return v3

    :cond_0
    if-eqz v1, :cond_1

    .line 396
    const-string p0, "u"

    invoke-static {v1, p0}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 397
    :goto_0
    invoke-static {p0}, Laurabuyfix/UniFav;->nonBlank(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v3

    :cond_2
    if-eqz v1, :cond_3

    .line 398
    const-string p0, "P"

    invoke-static {v1, p0}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/UniFav;->nonBlank(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move v0, v3

    :cond_3
    return v0

    .line 400
    :cond_4
    const-string v2, "kugou"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 401
    const-string p1, "r1"

    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 402
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    return v3

    :cond_5
    if-eqz v1, :cond_6

    .line 403
    const-string p0, "L"

    invoke-static {v1, p0}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/UniFav;->nonBlank(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    move v0, v3

    :cond_6
    return v0

    .line 405
    :cond_7
    const-string p1, "L0"

    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_8

    move v0, v3

    :catchall_0
    :cond_8
    return v0
.end method

.method private static longCall(Ljava/lang/Object;Ljava/lang/String;J)J
    .locals 0

    .line 621
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 622
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-wide p2
.end method

.method private static longFld(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 656
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-wide v0
.end method

.method private static makeAlbumClick(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    new-instance v0, Laurabuyfix/UniFav$1;

    invoke-direct {v0, p0, p1}, Laurabuyfix/UniFav$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static makeCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 330
    new-instance v0, Laurabuyfix/UniFav$2;

    invoke-direct {v0, p0, p1, p3}, Laurabuyfix/UniFav$2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p0

    .line 336
    const-string p3, "c"

    invoke-static {p1, p3}, Laurabuyfix/UniFav;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p3

    .line 337
    const-string v0, "b"

    invoke-static {p1, v0}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-lez p3, :cond_0

    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " \u9996"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const-string p3, ""

    .line 339
    :goto_0
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor5()Ljava/lang/reflect/Constructor;

    move-result-object v1

    const-string v2, "d"

    invoke-static {p1, v2}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, v0, p3, p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static makePlatformCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 316
    const-string v0, "d"

    invoke-static {p1, v0}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 318
    :try_start_0
    const-string v1, "v50"

    invoke-static {v1}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 319
    const-string v2, "ik4"

    invoke-static {v2}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 320
    const-string v3, "le0"

    invoke-static {v3}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "M"

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {}, Laurabuyfix/UniFav;->nc2()Ljava/lang/Class;

    move-result-object v6

    invoke-static {}, Laurabuyfix/UniFav;->ww0()Ljava/lang/Class;

    move-result-object v7

    filled-new-array {v5, v1, v6, v2, v7}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {v3, v4, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 321
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v3, 0x0

    filled-new-array {v2, p0, p3, v3, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 322
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor5()Ljava/lang/reflect/Constructor;

    move-result-object v2

    const-string v3, "b"

    invoke-static {v1, v3}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "c"

    invoke-static {v1, v4}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "e"

    invoke-static {v1, v5}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {p2, v3, v4, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    .line 324
    const-string v1, "UniFav"

    const-string v2, "le0.M build fallback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 326
    :cond_0
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/UniFav;->makeCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static matchesTab(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;JLjava/lang/Object;J)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 360
    const-string v0, "f"

    invoke-static {p3, v0}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    .line 361
    const-string v2, "qq"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const-wide/16 p1, 0x0

    if-nez p0, :cond_0

    cmp-long p0, p4, p1

    if-lez p0, :cond_2

    cmp-long p0, v0, p4

    if-nez p0, :cond_1

    goto :goto_0

    :cond_0
    cmp-long p0, p4, p1

    if-lez p0, :cond_1

    cmp-long p0, v0, p4

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v3, v4

    :cond_2
    :goto_0
    return v3

    .line 364
    :cond_3
    const-string p4, "netease"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    if-nez p6, :cond_4

    return v4

    :cond_4
    if-nez p0, :cond_5

    cmp-long p0, v0, p7

    if-nez p0, :cond_6

    goto :goto_1

    :cond_5
    cmp-long p0, v0, p7

    if-eqz p0, :cond_6

    goto :goto_1

    :cond_6
    move v3, v4

    :goto_1
    return v3

    .line 369
    :cond_7
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-static {}, Laurabuyfix/UniFav;->ww0()Ljava/lang/Class;

    move-result-object p5

    filled-new-array {p5}, [Ljava/lang/Class;

    move-result-object p5

    const-string p6, "t2"

    invoke-static {p4, p6, p5}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p4

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p4, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p0, :cond_8

    move v3, p1

    goto :goto_2

    :cond_8
    if-nez p1, :cond_9

    goto :goto_2

    :cond_9
    move v3, v4

    :goto_2
    return v3
.end method

.method private static nativeCanvas(Ljava/lang/Object;)Landroid/graphics/Canvas;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 568
    :cond_0
    invoke-static {}, Laurabuyfix/UniFav;->nativeCanvasMethod()Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 569
    instance-of v1, p0, Landroid/graphics/Canvas;

    if-eqz v1, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/graphics/Canvas;

    :cond_1
    return-object v0
.end method

.method private static nativeCanvasMethod()Ljava/lang/reflect/Method;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 560
    sget-object v0, Laurabuyfix/UniFav;->sNativeCanvas:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 561
    const-string v0, "z7"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {}, Laurabuyfix/UniFav;->rj0()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    invoke-static {v0, v2, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sNativeCanvas:Ljava/lang/reflect/Method;

    .line 563
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sNativeCanvas:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static nc2()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 636
    sget-object v0, Laurabuyfix/UniFav;->sNc2:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "nc2"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sNc2:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sNc2:Ljava/lang/Class;

    return-object v0
.end method

.method private static nonBlank(Ljava/lang/Object;)Z
    .locals 1

    .line 617
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static nonEmpty(Ljava/lang/Object;)Z
    .locals 1

    .line 616
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 610
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 611
    :goto_0
    const-string v0, "qq"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 612
    :cond_1
    const-string v0, "kugou"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    .line 613
    :cond_2
    const-string p0, "netease"

    return-object p0
.end method

.method private static openPlaylist(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 473
    const-string v0, "b"

    const-string v1, "h2"

    invoke-static {p0, v1}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 474
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "h"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    .line 475
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 476
    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    .line 477
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {}, Laurabuyfix/UniFav;->ww0()Ljava/lang/Class;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    const-string v8, "l3"

    invoke-static {v3, v8, v7}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long v1, p0, v5

    if-eqz v1, :cond_0

    if-eqz p2, :cond_0

    .line 480
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "collection:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 482
    :try_start_0
    const-string p1, "nc2"

    invoke-static {p1}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v0, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 483
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 485
    :catch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v0, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 486
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    :goto_0
    return-void
.end method

.method private static platformAlbums(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 6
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 227
    const-string v0, "qq"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "W2"

    invoke-static {p0, p1}, Laurabuyfix/UniFav;->fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/UniFav;->b55List(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 228
    :cond_0
    const-string v0, "netease"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 229
    const-string p1, "n2"

    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 230
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    :goto_0
    return-object p0

    .line 233
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 234
    const-string v0, "C1"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 235
    instance-of v1, v0, Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 236
    check-cast v0, Ljava/util/List;

    move v1, v2

    .line 237
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 238
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 239
    const-string v4, "d"

    invoke-static {v3, v4}, Laurabuyfix/UniFav;->callStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "kugou"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 242
    :cond_4
    const-string v0, "B3"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/UniFav;->b55List(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 243
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 245
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 247
    :goto_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_8

    .line 248
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_5

    goto :goto_3

    .line 250
    :cond_5
    const-string v3, "e"

    invoke-static {v1, v3}, Laurabuyfix/UniFav;->callStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 251
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    const-string v3, "a"

    invoke-static {v1, v3}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    .line 252
    :cond_6
    invoke-interface {p0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_8
    return-object v0
.end method

.method public static platformOfKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 513
    const-string v1, "playlist:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x3a

    const/16 v2, 0x9

    .line 515
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_1

    return-object v0

    .line 517
    :cond_1
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 518
    const-string v1, "qq"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "netease"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "kugou"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    move-object v0, p0

    :cond_3
    :goto_0
    return-object v0
.end method

.method private static playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 2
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

    .line 346
    :try_start_0
    const-string v0, "qq"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Q1"

    goto :goto_0

    :cond_0
    const-string v0, "netease"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "U0"

    goto :goto_0

    :cond_1
    const-string p1, "x1"

    :goto_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 347
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_2

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_2
    if-eqz p0, :cond_3

    .line 350
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "getValue"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 351
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_3

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 353
    :cond_3
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 354
    :catchall_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static qqUin(Ljava/lang/Object;)J
    .locals 3

    const-wide/16 v0, 0x0

    .line 376
    :try_start_0
    const-string v2, "M1"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 377
    const-string p0, "a"

    invoke-static {v2, p0, v0, v1}, Laurabuyfix/UniFav;->longCall(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0

    .line 378
    :cond_0
    const-string v2, "b"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 379
    const-string v2, "t"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 380
    const-string v2, "x"

    invoke-static {p0, v2}, Laurabuyfix/UniFav;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 381
    :goto_0
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_2

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-wide v0
.end method

.method private static readComposeState()V
    .locals 1

    .line 495
    :try_start_0
    sget-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    .line 496
    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sComposeState:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static rekey(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 458
    const-string v0, "b"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "c"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "d"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 459
    const-string v0, "e"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 460
    const-string v0, "f"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_0

    .line 462
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor6()Ljava/lang/reflect/Constructor;

    move-result-object p0

    const/4 v6, 0x0

    move-object v1, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 464
    :cond_0
    invoke-static {}, Laurabuyfix/UniFav;->z6()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 465
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor6()Ljava/lang/reflect/Constructor;

    move-result-object p0

    move-object v1, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 468
    :cond_1
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor5()Ljava/lang/reflect/Constructor;

    move-result-object p0

    filled-new-array {p1, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static rj0()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 637
    sget-object v0, Laurabuyfix/UniFav;->sRj0:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "rj0"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sRj0:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sRj0:Ljava/lang/Class;

    return-object v0
.end method

.method private static specialType(Ljava/lang/Object;)I
    .locals 1

    .line 387
    :try_start_0
    const-string v0, "e"

    invoke-static {p0, v0}, Laurabuyfix/UniFav;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 653
    const-string v0, ""

    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/UniFav;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private static wrapAlbums(Ljava/util/ArrayList;Ljava/lang/Object;)Ljava/util/ArrayList;
    .locals 18

    move-object/from16 v1, p1

    .line 179
    const-string v2, ":"

    const-string v3, "b"

    const-string v4, "UniFav"

    :try_start_0
    invoke-static/range {p1 .. p1}, Laurabuyfix/UniFav;->kickAlbumRefresh(Ljava/lang/Object;)V

    .line 180
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 181
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    const/4 v8, 0x0

    .line 182
    :goto_0
    sget-object v0, Laurabuyfix/UniFav;->ORDER:[Ljava/lang/String;

    array-length v9, v0

    if-ge v8, v9, :cond_6

    .line 183
    aget-object v9, v0, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 185
    :try_start_1
    invoke-static {v1, v9}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move/from16 v16, v8

    goto/16 :goto_5

    .line 186
    :cond_1
    invoke-static {v1, v9}, Laurabuyfix/UniFav;->platformAlbums(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v10, 0x0

    .line 187
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_0

    .line 188
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_3

    :cond_2
    :goto_2
    move-object/from16 v17, v0

    move/from16 v16, v8

    goto/16 :goto_3

    .line 190
    :cond_3
    invoke-static {v11, v3}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_2

    .line 191
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_4

    goto :goto_2

    .line 192
    :cond_4
    invoke-static {v11, v3}, Laurabuyfix/UniFav;->callStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 193
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v12}, Laurabuyfix/UniFav;->albumNorm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "|"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Laurabuyfix/UniFav;->albumNorm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 194
    invoke-interface {v6, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5

    goto :goto_2

    .line 196
    :cond_5
    const-string v14, "c"

    invoke-static {v11, v14}, Laurabuyfix/UniFav;->callStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 197
    const-string v15, "a"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move/from16 v16, v8

    :try_start_2
    invoke-static {v11, v15}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    .line 199
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v0

    const-string v0, "album:"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-static {}, Laurabuyfix/UniFav;->f32Ctor5()Ljava/lang/reflect/Constructor;

    move-result-object v7

    invoke-static {v1, v11}, Laurabuyfix/UniFav;->makeAlbumClick(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    filled-new-array {v0, v12, v13, v14, v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 201
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :goto_3
    add-int/lit8 v10, v10, 0x1

    move/from16 v8, v16

    move-object/from16 v0, v17

    goto/16 :goto_1

    :catchall_1
    move-exception v0

    move/from16 v16, v8

    .line 204
    :goto_4
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "merge platform albums failed "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5
    add-int/lit8 v8, v16, 0x1

    goto/16 :goto_0

    .line 207
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 208
    sget-wide v2, Laurabuyfix/UniFav;->sLastLogAt:J

    sub-long v2, v0, v2

    const-wide/16 v6, 0x5dc

    cmp-long v2, v2, v6

    if-lez v2, :cond_7

    .line 209
    sput-wide v0, Laurabuyfix/UniFav;->sLastLogAt:J

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "album merge out="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_7
    return-object v5

    :catchall_2
    move-exception v0

    .line 214
    const-string v1, "wrapAlbums fallback to base"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method

.method public static wrapGrid(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Ljava/util/ArrayList;
    .locals 38

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move/from16 v12, p4

    .line 53
    const-string v13, "UniFav"

    :try_start_0
    invoke-static {}, Laurabuyfix/UniFav;->readComposeState()V

    .line 54
    invoke-static/range {p0 .. p4}, Laurabuyfix/LikePl;->wrapGrid(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x2

    if-ne v12, v1, :cond_2

    if-nez v10, :cond_1

    return-object v0

    .line 58
    :cond_1
    invoke-static {v0, v10}, Laurabuyfix/UniFav;->wrapAlbums(Ljava/util/ArrayList;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_2
    if-ltz v12, :cond_1a

    const/4 v1, 0x1

    if-le v12, v1, :cond_3

    goto/16 :goto_10

    :cond_3
    if-nez v10, :cond_4

    return-object v0

    .line 62
    :cond_4
    invoke-static/range {p2 .. p2}, Laurabuyfix/UniFav;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 63
    invoke-static/range {p1 .. p1}, Laurabuyfix/UniFav;->kickRefresh(Ljava/lang/Object;)V

    .line 66
    invoke-static/range {p1 .. p1}, Laurabuyfix/UniFav;->qqUin(Ljava/lang/Object;)J

    move-result-wide v8

    .line 67
    const-string v1, "L0"

    invoke-static {v10, v1}, Laurabuyfix/UniFav;->callNoArgSafe(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    const-wide/high16 v1, -0x8000000000000000L

    .line 68
    const-string v7, "a"

    if-eqz v15, :cond_5

    :try_start_1
    invoke-static {v15, v7, v1, v2}, Laurabuyfix/UniFav;->longCall(Ljava/lang/Object;Ljava/lang/String;J)J

    move-result-wide v1

    :cond_5
    move-wide v5, v1

    .line 70
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 72
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 73
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 74
    invoke-static {v2, v7}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-wide/from16 v16, v5

    .line 75
    const-string v5, "playlist:aura_like_local:like"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "playlist:aura_like_local:"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_1

    :cond_6
    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v5, v16

    goto :goto_0

    .line 76
    :cond_7
    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    move-wide/from16 v16, v5

    .line 81
    :cond_9
    :goto_2
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 82
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 84
    :goto_3
    sget-object v0, Laurabuyfix/UniFav;->ORDER:[Ljava/lang/String;

    array-length v1, v0

    if-ge v2, v1, :cond_17

    .line 85
    aget-object v1, v0, v2

    .line 86
    invoke-static {v10, v1}, Laurabuyfix/UniFav;->loggedIn(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    .line 87
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v18, v2

    const/16 v2, 0x3d

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 88
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_a

    const/16 v2, 0x2c

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 89
    :cond_a
    invoke-static {v10, v1}, Laurabuyfix/UniFav;->playlists(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 90
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v20, v3

    const/16 v3, 0x3d

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez v0, :cond_b

    move-object v1, v4

    move-wide/from16 v34, v8

    move-object v2, v10

    move-object/from16 v19, v14

    move-object/from16 v22, v15

    move-wide/from16 v32, v16

    move-object v14, v5

    move-object/from16 v16, v6

    move-object v6, v13

    :goto_4
    move-object v13, v7

    goto/16 :goto_e

    :cond_b
    const/4 v0, 0x0

    .line 96
    :goto_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    move-object/from16 v19, v14

    const/4 v14, 0x5

    if-ge v0, v3, :cond_e

    .line 97
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_c

    move-object/from16 v21, v6

    .line 98
    invoke-static {v3}, Laurabuyfix/UniFav;->specialType(Ljava/lang/Object;)I

    move-result v6

    if-ne v6, v14, :cond_d

    invoke-static {v3, v7}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v22

    goto :goto_6

    :cond_c
    move-object/from16 v21, v6

    :cond_d
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v14, v19

    move-object/from16 v6, v21

    goto :goto_5

    :cond_e
    move-object/from16 v21, v6

    const/4 v3, 0x0

    const-wide/16 v22, 0x0

    :goto_6
    move-object v6, v3

    move-wide/from16 v36, v22

    move-object/from16 v22, v15

    move-wide/from16 v14, v36

    .line 101
    const-string v0, "netease"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    const-string v3, "b"

    move-wide/from16 v24, v8

    const-string v8, "playlist:"

    const-string v9, ":"

    if-eqz v0, :cond_f

    if-nez v12, :cond_f

    if-eqz v6, :cond_f

    .line 102
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v26, v1

    invoke-static {v6, v3}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-interface {v5, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    if-eqz v1, :cond_10

    .line 104
    :try_start_3
    invoke-static {v10, v6, v0, v11}, Laurabuyfix/UniFav;->makePlatformCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    .line 105
    :try_start_4
    const-string v1, "build ne liked card failed"

    invoke-static {v13, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_7

    :cond_f
    move-object/from16 v26, v1

    :cond_10
    :goto_7
    const/4 v1, 0x0

    .line 109
    :goto_8
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    if-ge v1, v0, :cond_16

    .line 111
    :try_start_5
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-eqz v0, :cond_15

    move/from16 v27, v1

    .line 112
    :try_start_6
    invoke-static {v0}, Laurabuyfix/UniFav;->specialType(Ljava/lang/Object;)I

    move-result v1

    const/4 v12, 0x5

    if-ne v1, v12, :cond_11

    move-object v12, v3

    move-object v1, v4

    move-object v3, v9

    move-wide/from16 v30, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    move-object/from16 v4, v26

    move/from16 v26, v27

    move-object/from16 v27, v2

    move-object v14, v5

    move-object/from16 v17, v6

    move-object v15, v8

    move-object v2, v10

    move-object/from16 v21, v13

    move-object v13, v7

    goto/16 :goto_b

    :cond_11
    if-eqz v6, :cond_12

    .line 113
    invoke-static {v0, v7}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v28
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    cmp-long v1, v28, v14

    if-nez v1, :cond_12

    move-object v12, v3

    move-object v1, v4

    move-object v3, v9

    move-wide/from16 v30, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    move-object/from16 v4, v26

    move/from16 v26, v27

    move-object/from16 v27, v2

    move-object v14, v5

    move-object/from16 v17, v6

    move-object v15, v8

    move-object v2, v10

    move-object v6, v13

    move-object v13, v7

    goto/16 :goto_d

    :cond_12
    move-object/from16 v23, v26

    move/from16 v26, v27

    move/from16 v1, p4

    move-object/from16 v27, v2

    move-object/from16 v2, p1

    move-object v12, v3

    move-wide/from16 v30, v14

    const/4 v14, 0x0

    move-object/from16 v3, v23

    move-object v15, v4

    move-object v4, v0

    move-object v14, v5

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-object/from16 v17, v6

    move-wide/from16 v5, v24

    move-object/from16 v21, v13

    move-object v13, v7

    move-object/from16 v7, v22

    move-object v10, v9

    move-wide/from16 v34, v24

    move-object/from16 v24, v15

    move-object v15, v8

    move-wide/from16 v8, v32

    .line 114
    :try_start_7
    invoke-static/range {v1 .. v9}, Laurabuyfix/UniFav;->matchesTab(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;JLjava/lang/Object;J)Z

    move-result v1

    if-nez v1, :cond_13

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v6, v21

    move-object/from16 v4, v23

    :goto_9
    move-object/from16 v1, v24

    goto/16 :goto_d

    .line 115
    :cond_13
    invoke-static {v0, v13}, Laurabuyfix/UniFav;->longFld(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    .line 116
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    move-object/from16 v4, v23

    :try_start_8
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v12}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 117
    invoke-interface {v14, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-nez v2, :cond_14

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v6, v21

    goto :goto_9

    :cond_14
    move-object/from16 v2, p1

    move-object v3, v10

    .line 118
    :try_start_9
    invoke-static {v2, v0, v1, v11}, Laurabuyfix/UniFav;->makePlatformCard(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v1, v24

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto/16 :goto_b

    :catchall_1
    move-exception v0

    goto/16 :goto_c

    :catchall_2
    move-exception v0

    goto :goto_a

    :catchall_3
    move-exception v0

    move-object/from16 v2, p1

    move-object v3, v10

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v4, v23

    :goto_a
    move-object/from16 v1, v24

    goto/16 :goto_c

    :catchall_5
    move-exception v0

    move-object v12, v3

    move-object v1, v4

    move-object v3, v9

    move-wide/from16 v30, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    move-object/from16 v4, v26

    move/from16 v26, v27

    move-object/from16 v27, v2

    move-object v14, v5

    move-object/from16 v17, v6

    move-object v15, v8

    move-object v2, v10

    move-object/from16 v21, v13

    move-object v13, v7

    goto :goto_c

    :cond_15
    move-object/from16 v27, v2

    move-object v12, v3

    move-object v3, v9

    move-object v2, v10

    move-wide/from16 v30, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    move-object v14, v5

    move-object/from16 v17, v6

    move-object v15, v8

    move-object/from16 v21, v13

    move-object v13, v7

    move-object/from16 v36, v26

    move/from16 v26, v1

    move-object v1, v4

    move-object/from16 v4, v36

    :goto_b
    move-object/from16 v6, v21

    goto :goto_d

    :catchall_6
    move-exception v0

    move-object/from16 v27, v2

    move-object v12, v3

    move-object v3, v9

    move-object v2, v10

    move-wide/from16 v30, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    move-object v14, v5

    move-object/from16 v17, v6

    move-object v15, v8

    move-object/from16 v21, v13

    move-object v13, v7

    move-object/from16 v36, v26

    move/from16 v26, v1

    move-object v1, v4

    move-object/from16 v4, v36

    .line 120
    :goto_c
    :try_start_b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "build card failed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    move-object/from16 v6, v21

    :try_start_c
    invoke-static {v6, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_d
    add-int/lit8 v0, v26, 0x1

    move-object v10, v2

    move-object v9, v3

    move-object/from16 v26, v4

    move-object v3, v12

    move-object v7, v13

    move-object v5, v14

    move-object v8, v15

    move-object/from16 v21, v16

    move-object/from16 v2, v27

    move-wide/from16 v14, v30

    move-wide/from16 v24, v34

    move/from16 v12, p4

    move-object v4, v1

    move-object v13, v6

    move-object/from16 v6, v17

    move-wide/from16 v16, v32

    move v1, v0

    goto/16 :goto_8

    :catchall_7
    move-exception v0

    move-object/from16 v6, v21

    goto/16 :goto_11

    :cond_16
    move-object v1, v4

    move-object v14, v5

    move-object v2, v10

    move-object v6, v13

    move-wide/from16 v32, v16

    move-object/from16 v16, v21

    move-wide/from16 v34, v24

    goto/16 :goto_4

    :goto_e
    add-int/lit8 v0, v18, 0x1

    move/from16 v12, p4

    move-object v4, v1

    move-object v10, v2

    move-object v7, v13

    move-object v5, v14

    move-object/from16 v14, v19

    move-object/from16 v3, v20

    move-object/from16 v15, v22

    move-wide/from16 v8, v34

    move v2, v0

    move-object v13, v6

    move-object/from16 v6, v16

    move-wide/from16 v16, v32

    goto/16 :goto_3

    :cond_17
    move-object/from16 v20, v3

    move-object v1, v4

    move-wide/from16 v34, v8

    move-object/from16 v19, v14

    move-wide/from16 v32, v16

    move-object/from16 v16, v6

    move-object v6, v13

    move-object v13, v7

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 125
    sget-wide v4, Laurabuyfix/UniFav;->sLastLogAt:J

    sub-long v4, v2, v4

    const-wide/16 v7, 0x5dc

    cmp-long v0, v4, v7

    if-lez v0, :cond_19

    .line 126
    sput-wide v2, Laurabuyfix/UniFav;->sLastLogAt:J

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "merge tab="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " cur="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v19

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " localFirst="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_18

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v13}, Laurabuyfix/UniFav;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_18
    const-string v2, ""

    :goto_f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " login=["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] raw=["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] uins=["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, v34

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, v32

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "] out="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :cond_19
    return-object v1

    :catchall_8
    move-exception v0

    goto :goto_11

    :cond_1a
    :goto_10
    return-object v0

    :catchall_9
    move-exception v0

    move-object v6, v13

    .line 133
    :goto_11
    const-string v1, "wrapGrid err"

    invoke-static {v6, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method

.method private static ww0()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 631
    sget-object v0, Laurabuyfix/UniFav;->sWw0:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "ww0"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sWw0:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sWw0:Ljava/lang/Class;

    return-object v0
.end method

.method private static z6()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 633
    sget-object v0, Laurabuyfix/UniFav;->sZ6:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "z6"

    invoke-static {v0}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFav;->sZ6:Ljava/lang/Class;

    :cond_0
    sget-object v0, Laurabuyfix/UniFav;->sZ6:Ljava/lang/Class;

    return-object v0
.end method
