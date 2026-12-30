.class public final Laurabuyfix/PrivateRadio;
.super Ljava/lang/Object;
.source "PrivateRadio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/PrivateRadio$SongRef;,
        Laurabuyfix/PrivateRadio$TrackInfo;
    }
.end annotation


# static fields
.field private static final ARTIST_EXCLUDE_PEN:I = 0x4

.field private static final BATCH_SIZE:I = 0x1e

.field private static final HALF_SIZE:I = 0xf

.field private static final LOCK:Ljava/lang/Object;

.field private static final RND:Ljava/util/Random;

.field private static final SP_RADIO:Ljava/lang/String; = "aurabuyfix_radio"

.field private static mProbeCurrent:Ljava/lang/reflect/Method;

.field private static mProbeQueue:Ljava/lang/reflect/Method;

.field private static mToMediaItem:Ljava/lang/reflect/Method;

.field private static volatile sActive:Z

.field private static final sAllRadioKeys:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sArtistPen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sBatchEnd:I

.field private static sBatchNo:I

.field private static sBatchStart:I

.field private static sBd2Class:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sBusy:Z

.field private static volatile sColorTargetArt:Ljava/lang/String;

.field private static final sDiscColorCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sDislikes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sEmptyCtx:Ljava/lang/Object;

.field private static volatile sExhausted:Z

.field private static sFlArt:Ljava/lang/reflect/Method;

.field private static sFlArtist:Ljava/lang/reflect/Method;

.field private static sFlTag:Ljava/lang/reflect/Method;

.field private static sFlTitle:Ljava/lang/reflect/Method;

.field private static volatile sGenerating:Z

.field private static final sInternalMark:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sIoPool:Ljava/util/concurrent/ExecutorService;

.field private static sLastArtist:Ljava/lang/String;

.field private static sLastDur:J

.field private static sLastPos:J

.field private static sLastPrefetchedKey:Ljava/lang/String;

.field private static sLastSeenArt:Ljava/lang/String;

.field private static sLastSongKey:Ljava/lang/String;

.field private static sLastSongRadio:Z

.field private static sLastTitle:Ljava/lang/String;

.field private static sLeO0:Ljava/lang/reflect/Method;

.field private static sMain:Landroid/os/Handler;

.field private static sModelRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sNeC:Ljava/lang/reflect/Method;

.field private static sNeW:Ljava/lang/reflect/Method;

.field private static sOrchPool:Ljava/util/concurrent/ExecutorService;

.field private static sPenLoaded:Z

.field private static final sPlayed:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sPlayerObj:Ljava/lang/Object;

.field private static sPlayerSvc:Ljava/lang/Object;

.field private static volatile sPollerStarted:Z

.field private static sQqO:Ljava/lang/reflect/Method;

.field private static sQqQ:Ljava/lang/reflect/Method;

.field private static sQqRadarE:Ljava/lang/reflect/Method;

.field private static final sRadioIntervals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final sRecentPlayedKeys:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sSeedColor:Ljava/lang/Integer;

.field private static sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

.field private static sSeedRecent:Laurabuyfix/PrivateRadio$SongRef;

.field private static volatile sSession:J

.field private static sSessionStartTs:J

.field private static volatile sStartReqId:J

.field private static final sTagPen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sTimeoutRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 59
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Laurabuyfix/PrivateRadio;->RND:Ljava/util/Random;

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    .line 62
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    .line 69
    new-instance v0, Laurabuyfix/PrivateRadio$1;

    invoke-direct {v0}, Laurabuyfix/PrivateRadio$1;-><init>()V

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadio;->sOrchPool:Ljava/util/concurrent/ExecutorService;

    .line 77
    new-instance v0, Laurabuyfix/PrivateRadio$2;

    invoke-direct {v0}, Laurabuyfix/PrivateRadio$2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 88
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sActive:Z

    .line 89
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sBusy:Z

    .line 90
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sGenerating:Z

    .line 91
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sExhausted:Z

    const-wide/16 v1, 0x0

    .line 92
    sput-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    const/4 v3, 0x0

    .line 94
    sput-object v3, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    .line 95
    sput-object v3, Laurabuyfix/PrivateRadio;->sSeedRecent:Laurabuyfix/PrivateRadio$SongRef;

    .line 96
    sput-object v3, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    .line 97
    sput v0, Laurabuyfix/PrivateRadio;->sBatchNo:I

    .line 98
    sput v0, Laurabuyfix/PrivateRadio;->sBatchStart:I

    .line 99
    sput v0, Laurabuyfix/PrivateRadio;->sBatchEnd:I

    .line 100
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    .line 101
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sPlayed:Ljava/util/LinkedHashSet;

    .line 102
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    .line 103
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sRecentPlayedKeys:Ljava/util/ArrayDeque;

    .line 104
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Laurabuyfix/PrivateRadio;->sModelRef:Ljava/lang/ref/WeakReference;

    .line 107
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sPenLoaded:Z

    .line 108
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sDislikes:Ljava/util/HashSet;

    .line 109
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sArtistPen:Ljava/util/Map;

    .line 110
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sput-object v4, Laurabuyfix/PrivateRadio;->sTagPen:Ljava/util/Map;

    .line 113
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sPollerStarted:Z

    .line 114
    sput-object v3, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    .line 115
    sput-boolean v0, Laurabuyfix/PrivateRadio;->sLastSongRadio:Z

    .line 116
    sput-wide v1, Laurabuyfix/PrivateRadio;->sLastPos:J

    sput-wide v1, Laurabuyfix/PrivateRadio;->sLastDur:J

    .line 117
    sput-wide v1, Laurabuyfix/PrivateRadio;->sStartReqId:J

    .line 118
    sput-object v3, Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;

    .line 119
    const-string v0, ""

    sput-object v0, Laurabuyfix/PrivateRadio;->sColorTargetArt:Ljava/lang/String;

    .line 120
    sput-object v0, Laurabuyfix/PrivateRadio;->sLastSeenArt:Ljava/lang/String;

    .line 121
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v3, Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;

    .line 1284
    sput-wide v1, Laurabuyfix/PrivateRadio;->sSessionStartTs:J

    .line 1286
    sput-object v0, Laurabuyfix/PrivateRadio;->sLastArtist:Ljava/lang/String;

    sput-object v0, Laurabuyfix/PrivateRadio;->sLastTitle:Ljava/lang/String;

    .line 1544
    sput-object v0, Laurabuyfix/PrivateRadio;->sLastPrefetchedKey:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->normKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/content/Context;
    .registers 1

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->ctx()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000()Z
    .registers 1

    .line 54
    sget-boolean v0, Laurabuyfix/PrivateRadio;->sActive:Z

    return v0
.end method

.method static synthetic access$1100(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->applyInitialBatch(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1200(Ljava/lang/Runnable;)V
    .registers 1

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1302(Z)Z
    .registers 1

    .line 54
    sput-boolean p0, Laurabuyfix/PrivateRadio;->sGenerating:Z

    return p0
.end method

.method static synthetic access$1402(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 54
    sput-object p0, Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1500(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->gatherPool(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Laurabuyfix/PrivateRadio$SongRef;I)Ljava/util/List;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->neteaseSimilarForSeed(Laurabuyfix/PrivateRadio$SongRef;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->na2(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Ljava/lang/String;I)Ljava/util/List;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->neteaseSearch(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->qqRadar(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    return-void
.end method

.method static synthetic access$2000(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    .registers 1

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->safeQ(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    .registers 1

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->safeA(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ljava/lang/String;II)Ljava/util/List;
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->qqSearch(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Ljava/lang/String;II)Ljava/util/List;
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->kugouSearch(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400()Ljava/util/List;
    .registers 1

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->kugouRecommendOnce()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500(Laurabuyfix/PrivateRadio$SongRef;)D
    .registers 3

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->scoreOf(Laurabuyfix/PrivateRadio$SongRef;)D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2700()Ljava/lang/Class;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sBd2Class:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$2800()Ljava/lang/Object;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sEmptyCtx:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2900()Ljava/lang/reflect/Method;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$300()Laurabuyfix/PrivateRadio$SongRef;
    .registers 1

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->pickSeed()Laurabuyfix/PrivateRadio$SongRef;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3000(IJLjava/util/List;)V
    .registers 4

    .line 54
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/PrivateRadio;->applyAppendedBatch(IJLjava/util/List;)V

    return-void
.end method

.method static synthetic access$3100()V
    .registers 0

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->pollTick()V

    return-void
.end method

.method static synthetic access$3200()Landroid/os/Handler;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$3400(Landroid/graphics/Bitmap;)I
    .registers 1

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->dominantColor(Landroid/graphics/Bitmap;)I

    move-result p0

    return p0
.end method

.method static synthetic access$3500()Ljava/util/Map;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$3600()Ljava/lang/String;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->sColorTargetArt:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3702(Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 1

    .line 54
    sput-object p0, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .registers 1

    .line 54
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500()J
    .registers 2

    .line 54
    sget-wide v0, Laurabuyfix/PrivateRadio;->sStartReqId:J

    return-wide v0
.end method

.method static synthetic access$508()J
    .registers 4

    .line 54
    sget-wide v0, Laurabuyfix/PrivateRadio;->sStartReqId:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Laurabuyfix/PrivateRadio;->sStartReqId:J

    return-wide v0
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 54
    sget-boolean v0, Laurabuyfix/PrivateRadio;->sBusy:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .line 54
    sput-boolean p0, Laurabuyfix/PrivateRadio;->sBusy:Z

    return p0
.end method

.method static synthetic access$700()V
    .registers 0

    .line 54
    invoke-static {}, Laurabuyfix/PrivateRadio;->cancelStartTimeout()V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/String;)V
    .registers 1

    .line 54
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->buildBatch(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static addDislikeLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x1

    if-eqz p0, :cond_e

    .line 1289
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_e

    sget-object v1, Laurabuyfix/PrivateRadio;->sDislikes:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1290
    :cond_e
    invoke-static {p2}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1291
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v1, 0x0

    if-lez p2, :cond_31

    .line 1292
    sget-object p2, Laurabuyfix/PrivateRadio;->sArtistPen:Ljava/util/Map;

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_28

    .line 1293
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_29

    :cond_28
    move v2, v1

    :goto_29
    add-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1295
    :cond_31
    invoke-static {p1}, Laurabuyfix/PrivateRadio;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1296
    sget-object p1, Laurabuyfix/PrivateRadio;->sTagPen:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_43

    .line 1297
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_43
    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static addPlayedLocked(Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_29

    .line 1193
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_29

    .line 1194
    :cond_9
    sget-object v0, Laurabuyfix/PrivateRadio;->sPlayed:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1195
    :goto_e
    sget-object p0, Laurabuyfix/PrivateRadio;->sPlayed:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v0

    const/16 v1, 0x320

    if-le v0, v1, :cond_29

    .line 1196
    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1197
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_e

    :cond_29
    :goto_29
    return-void
.end method

.method private static appObj()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 705
    invoke-static {}, Laurabuyfix/PrivateRadio;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 707
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_d

    move-object v0, v1

    :cond_d
    return-object v0

    .line 706
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no ctx"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static appendNextBatch()V
    .registers 8

    .line 1121
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1122
    :try_start_3
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v1, :cond_37

    sget-boolean v1, Laurabuyfix/PrivateRadio;->sGenerating:Z

    if-nez v1, :cond_37

    sget-boolean v1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    if-eqz v1, :cond_10

    goto :goto_37

    :cond_10
    const/4 v1, 0x1

    .line 1123
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sGenerating:Z

    .line 1124
    sget-wide v6, Laurabuyfix/PrivateRadio;->sSession:J

    .line 1125
    sget-object v4, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    .line 1126
    sget-object v2, Laurabuyfix/PrivateRadio;->sSeedRecent:Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v2, :cond_1d

    move-object v5, v2

    goto :goto_1e

    :cond_1d
    move-object v5, v4

    .line 1127
    :goto_1e
    sget v2, Laurabuyfix/PrivateRadio;->sBatchNo:I

    add-int/2addr v2, v1

    sput v2, Laurabuyfix/PrivateRadio;->sBatchNo:I

    .line 1128
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_39

    .line 1130
    monitor-enter v0

    :try_start_25
    sget v3, Laurabuyfix/PrivateRadio;->sBatchNo:I

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_34

    .line 1131
    sget-object v0, Laurabuyfix/PrivateRadio;->sOrchPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/PrivateRadio$18;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Laurabuyfix/PrivateRadio$18;-><init>(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_34
    move-exception v1

    .line 1130
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw v1

    .line 1122
    :cond_37
    :goto_37
    :try_start_37
    monitor-exit v0

    return-void

    :catchall_39
    move-exception v1

    .line 1128
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_39

    throw v1
.end method

.method private static applyAppendedBatch(IJLjava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;)V"
        }
    .end annotation

    .line 1142
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1143
    :try_start_3
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v1, :cond_11a

    sget-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    cmp-long p1, p1, v1

    if-nez p1, :cond_11a

    sget p1, Laurabuyfix/PrivateRadio;->sBatchNo:I

    if-eq p0, p1, :cond_13

    goto/16 :goto_11a

    :cond_13
    const/4 p0, 0x0

    .line 1144
    sput-boolean p0, Laurabuyfix/PrivateRadio;->sGenerating:Z

    const/4 p1, 0x1

    if-eqz p3, :cond_10e

    .line 1145
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_21

    goto/16 :goto_10e

    .line 1151
    :cond_21
    invoke-static {}, Laurabuyfix/PrivateRadio;->modelInstance()Ljava/lang/Object;

    move-result-object p2

    .line 1152
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v1
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_11c

    if-eqz p2, :cond_10a

    if-nez v1, :cond_2f

    goto/16 :goto_10a

    .line 1158
    :cond_2f
    :try_start_2f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1159
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1160
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3d
    :goto_3d
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v4, :cond_3d

    .line 1161
    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    if-eqz v5, :cond_3d

    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 1163
    :cond_64
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_6e

    sput-boolean p1, Laurabuyfix/PrivateRadio;->sExhausted:Z
    :try_end_6c
    .catchall {:try_start_2f .. :try_end_6c} :catchall_103

    :try_start_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_11c

    return-void

    .line 1164
    :cond_6e
    :try_start_6e
    invoke-static {p2, v2}, Laurabuyfix/PrivateRadio;->warmSongCache(Ljava/lang/Object;Ljava/util/List;)V

    .line 1166
    const-string p3, "nk6"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    .line 1167
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "Z2"

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {v4, v5, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    .line 1168
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1169
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8e
    :goto_8e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1170
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p3, p2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_8e

    .line 1171
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8e

    .line 1173
    :cond_a6
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_b0

    sput-boolean p1, Laurabuyfix/PrivateRadio;->sExhausted:Z
    :try_end_ae
    .catchall {:try_start_6e .. :try_end_ae} :catchall_103

    :try_start_ae
    monitor-exit v0
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_11c

    return-void

    .line 1174
    :cond_b0
    :try_start_b0
    invoke-static {}, Laurabuyfix/PrivateRadio;->queueTracks()Ljava/util/List;

    move-result-object p1

    .line 1175
    invoke-static {v1, p1}, Laurabuyfix/PrivateRadio;->playerCount(Ljava/lang/Object;Ljava/util/List;)I

    move-result p1

    if-gez p1, :cond_bc

    .line 1176
    sget p1, Laurabuyfix/PrivateRadio;->sBatchEnd:I

    .line 1177
    :cond_bc
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string p3, "v0"

    const-class v5, Ljava/util/List;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {p2, p3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 1178
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1179
    sget-object p2, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/2addr p3, p1

    filled-new-array {p1, p3}, [I

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1180
    sput p1, Laurabuyfix/PrivateRadio;->sBatchStart:I

    .line 1181
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/2addr p1, p2

    sput p1, Laurabuyfix/PrivateRadio;->sBatchEnd:I

    .line 1182
    sget-object p1, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1183
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_105

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Laurabuyfix/PrivateRadio;->addPlayedLocked(Ljava/lang/String;)V
    :try_end_102
    .catchall {:try_start_b0 .. :try_end_102} :catchall_103

    goto :goto_f3

    .line 1186
    :catchall_103
    :try_start_103
    sput-boolean p0, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 1188
    :cond_105
    monitor-exit v0
    :try_end_106
    .catchall {:try_start_103 .. :try_end_106} :catchall_11c

    .line 1189
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    return-void

    .line 1154
    :cond_10a
    :goto_10a
    :try_start_10a
    sput-boolean p1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 1155
    monitor-exit v0

    return-void

    .line 1146
    :cond_10e
    :goto_10e
    sput-boolean p1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 1147
    const-string p0, "\u76f8\u4f3c\u6b4c\u66f2\u4e0d\u591f\u4e86\uff0c\u79c1\u4eba\u7535\u53f0\u5230\u8fd9\u91cc"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    .line 1148
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1149
    monitor-exit v0

    return-void

    .line 1143
    :cond_11a
    :goto_11a
    monitor-exit v0

    return-void

    :catchall_11c
    move-exception p0

    .line 1188
    monitor-exit v0
    :try_end_11e
    .catchall {:try_start_10a .. :try_end_11e} :catchall_11c

    throw p0
.end method

.method private static applyInitialBatch(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;)V"
        }
    .end annotation

    .line 1026
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1027
    :try_start_4
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sBusy:Z

    .line 1028
    sget-boolean v2, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v2, :cond_c

    monitor-exit v0

    return-void

    .line 1029
    :cond_c
    invoke-static {}, Laurabuyfix/PrivateRadio;->cancelStartTimeout()V

    if-eqz p1, :cond_f6

    .line 1030
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    goto/16 :goto_f6

    .line 1035
    :cond_19
    invoke-static {}, Laurabuyfix/PrivateRadio;->modelInstance()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_29

    .line 1037
    const-string p0, "\u64ad\u653e\u5668\u5c1a\u672a\u5c31\u7eea\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    .line 1038
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1039
    monitor-exit v0

    return-void

    .line 1041
    :cond_29
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1042
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1043
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_37
    :goto_37
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v5, :cond_37

    .line 1044
    iget-object v6, v5, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    if-eqz v6, :cond_37

    iget-object v6, v5, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v6}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_37

    iget-object v6, v5, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_37

    .line 1046
    :cond_5e
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 1047
    const-string p0, "\u6682\u65f6\u6ca1\u627e\u5230\u76f8\u4f3c\u6b4c\u66f2"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    .line 1048
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1049
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_4 .. :try_end_6d} :catchall_100

    return-void

    .line 1052
    :cond_6e
    :try_start_6e
    invoke-static {}, Laurabuyfix/PrivateRadio;->loadPenIfNeeded()V

    .line 1053
    invoke-static {v2, v3}, Laurabuyfix/PrivateRadio;->warmSongCache(Ljava/lang/Object;Ljava/util/List;)V
    :try_end_74
    .catchall {:try_start_6e .. :try_end_74} :catchall_74

    .line 1056
    :catchall_74
    :try_start_74
    sget-object p1, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_100

    .line 1059
    :try_start_7b
    invoke-static {v2, v3}, Laurabuyfix/PrivateRadio;->invokePlayList(Ljava/lang/Object;Ljava/util/List;)Z

    move-result v2
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_85

    .line 1063
    :try_start_7f
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_8d

    :catchall_85
    sget-object p1, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    move v2, v1

    :goto_8d
    if-nez v2, :cond_99

    .line 1066
    const-string p0, "\u6682\u65f6\u65e0\u6cd5\u542f\u52a8\u7535\u53f0\u64ad\u653e\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    .line 1067
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1068
    monitor-exit v0

    return-void

    .line 1070
    :cond_99
    sput-object p0, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    .line 1071
    sput-object p0, Laurabuyfix/PrivateRadio;->sSeedRecent:Laurabuyfix/PrivateRadio$SongRef;

    .line 1072
    sput v1, Laurabuyfix/PrivateRadio;->sBatchNo:I

    .line 1073
    sput v1, Laurabuyfix/PrivateRadio;->sBatchStart:I

    .line 1074
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    sput p0, Laurabuyfix/PrivateRadio;->sBatchEnd:I

    .line 1075
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 1076
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sGenerating:Z

    .line 1077
    sget-object p0, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 1078
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    filled-new-array {v1, p1}, [I

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1079
    sget-object p0, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->clear()V

    .line 1080
    invoke-virtual {p0, v4}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1081
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Laurabuyfix/PrivateRadio;->addPlayedLocked(Ljava/lang/String;)V

    goto :goto_c7

    .line 1082
    :cond_d7
    sget-wide p0, Laurabuyfix/PrivateRadio;->sSession:J

    const-wide/16 v1, 0x1

    add-long/2addr p0, v1

    sput-wide p0, Laurabuyfix/PrivateRadio;->sSession:J

    .line 1083
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Laurabuyfix/PrivateRadio;->sSessionStartTs:J

    const/4 p0, 0x1

    .line 1084
    sput-boolean p0, Laurabuyfix/PrivateRadio;->sActive:Z

    const/4 p0, 0x0

    .line 1085
    sput-object p0, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    .line 1086
    const-string p0, ""

    sput-object p0, Laurabuyfix/PrivateRadio;->sLastSeenArt:Ljava/lang/String;

    .line 1087
    monitor-exit v0
    :try_end_ef
    .catchall {:try_start_7f .. :try_end_ef} :catchall_100

    .line 1088
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1089
    invoke-static {}, Laurabuyfix/PrivateRadio;->startPollerIfNeeded()V

    return-void

    .line 1031
    :cond_f6
    :goto_f6
    :try_start_f6
    const-string p0, "\u6682\u65f6\u6ca1\u627e\u5230\u76f8\u4f3c\u6b4c\u66f2"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    .line 1032
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1033
    monitor-exit v0

    return-void

    :catchall_100
    move-exception p0

    .line 1087
    monitor-exit v0
    :try_end_102
    .catchall {:try_start_f6 .. :try_end_102} :catchall_100

    throw p0
.end method

.method private static artistPenalty(Ljava/lang/String;)I
    .registers 2

    .line 1345
    invoke-static {}, Laurabuyfix/PrivateRadio;->loadPenIfNeeded()V

    .line 1346
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1347
    sget-object v0, Laurabuyfix/PrivateRadio;->sArtistPen:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_16

    .line 1348
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private static boolField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 1476
    :try_start_0
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    const/4 p0, 0x0

    return p0
.end method

.method private static buildBatch(ILaurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    if-eqz p2, :cond_3

    goto :goto_4

    :cond_3
    move-object p2, p1

    :goto_4
    const/16 v0, 0x1e

    if-nez p0, :cond_1b

    const/4 p0, 0x1

    .line 431
    invoke-static {p1, p0}, Laurabuyfix/PrivateRadio;->gatherPool(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;

    move-result-object p0

    .line 432
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0, v0, p1}, Laurabuyfix/PrivateRadio;->interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 434
    :cond_1b
    sget-object p0, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/PrivateRadio$8;

    invoke-direct {v1, p1}, Laurabuyfix/PrivateRadio$8;-><init>(Laurabuyfix/PrivateRadio$SongRef;)V

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 437
    sget-object v1, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Laurabuyfix/PrivateRadio$9;

    invoke-direct {v2, p2}, Laurabuyfix/PrivateRadio$9;-><init>(Laurabuyfix/PrivateRadio$SongRef;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    const-wide/16 v2, 0x6590

    .line 440
    invoke-static {p0, v2, v3}, Laurabuyfix/PrivateRadio;->futureList(Ljava/util/concurrent/Future;J)Ljava/util/List;

    move-result-object p0

    .line 441
    invoke-static {v1, v2, v3}, Laurabuyfix/PrivateRadio;->futureList(Ljava/util/concurrent/Future;J)Ljava/util/List;

    move-result-object v1

    .line 443
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    .line 444
    invoke-static {v1, p1, p2}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v1

    .line 447
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    const/16 v3, 0x3c

    if-ge v2, v3, :cond_66

    .line 448
    invoke-static {p1}, Laurabuyfix/PrivateRadio;->fallbackSearchPool(Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v2

    .line 449
    invoke-static {p2}, Laurabuyfix/PrivateRadio;->fallbackSearchPool(Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v3

    .line 450
    invoke-interface {p0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 451
    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 452
    invoke-static {p0, p1, p2}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    .line 453
    invoke-static {v1, p1, p2}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v1

    .line 456
    :cond_66
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 457
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/16 v2, 0xf

    .line 458
    invoke-static {p0, v2, p1}, Laurabuyfix/PrivateRadio;->interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;

    move-result-object v3

    .line 459
    invoke-interface {p2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 460
    invoke-static {v3}, Laurabuyfix/PrivateRadio;->keysOf(Ljava/util/List;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 461
    invoke-static {v1, v2, p1}, Laurabuyfix/PrivateRadio;->interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;

    move-result-object v2

    .line 462
    invoke-interface {p2, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 463
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->keysOf(Ljava/util/List;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 466
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 467
    invoke-interface {v2, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 468
    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 469
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->dedupeOnly(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x1e

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p0, v1, p1}, Laurabuyfix/PrivateRadio;->interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;

    move-result-object p0

    .line 470
    invoke-interface {p2, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 471
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    invoke-static {p2, v0, p0}, Laurabuyfix/PrivateRadio;->interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static callSuspendBlocking(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;J)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 944
    invoke-static {}, Laurabuyfix/PrivateRadio;->initSuspendBridge()V

    .line 946
    sget-object v0, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/PrivateRadio$17;

    invoke-direct {v1, p2, p0, p1}, Laurabuyfix/PrivateRadio$17;-><init>([Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 980
    :try_start_e
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, p3, p4, p1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_15

    return-object p0

    :catchall_15
    const/4 p1, 0x1

    .line 982
    invoke-interface {p0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    const/4 p0, 0x0

    return-object p0
.end method

.method private static cancelStartTimeout()V
    .registers 2

    .line 287
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->ensureMain()V

    .line 288
    sget-object v0, Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_f

    .line 290
    sget-object v1, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 291
    sput-object v0, Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_f

    :catchall_f
    :cond_f
    return-void
.end method

.method private static computeSeedColorAsync(Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_4c

    .line 1612
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_4c

    .line 1613
    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1614
    const-string v0, "http://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1615
    :cond_2c
    sput-object p0, Laurabuyfix/PrivateRadio;->sColorTargetArt:Ljava/lang/String;

    .line 1616
    sget-object v0, Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;

    monitor-enter v0

    .line 1617
    :try_start_31
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_3d

    .line 1619
    sput-object v1, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    .line 1620
    monitor-exit v0

    return-void

    .line 1622
    :cond_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_31 .. :try_end_3e} :catchall_49

    .line 1623
    sget-object v0, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/PrivateRadio$21;

    invoke-direct {v1, p0}, Laurabuyfix/PrivateRadio$21;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_49
    move-exception p0

    .line 1622
    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw p0

    :cond_4c
    :goto_4c
    return-void
.end method

.method private static ctx()Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 150
    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 151
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_18

    check-cast v1, Landroid/content/Context;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_18

    move-object v0, v1

    :catchall_18
    :cond_18
    return-object v0
.end method

.method private static curKeyIgnore(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_3

    goto :goto_5

    .line 1283
    :cond_3
    const-string p0, ""

    :goto_5
    return-object p0
.end method

.method private static dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 555
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 556
    invoke-static {}, Laurabuyfix/PrivateRadio;->preferredPlatform()Ljava/lang/String;

    move-result-object v1

    .line 557
    invoke-static {}, Laurabuyfix/PrivateRadio;->loadPenIfNeeded()V

    const/4 v2, 0x0

    if-eqz p1, :cond_14

    .line 558
    invoke-virtual {p1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object p1

    goto :goto_15

    :cond_14
    move-object p1, v2

    :goto_15
    if-eqz p2, :cond_1b

    .line 559
    invoke-virtual {p2}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v2

    .line 561
    :cond_1b
    sget-object p2, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter p2

    :try_start_1e
    new-instance v3, Ljava/util/HashSet;

    sget-object v4, Laurabuyfix/PrivateRadio;->sPlayed:Ljava/util/LinkedHashSet;

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    monitor-exit p2
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_b9

    .line 563
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2a
    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz p2, :cond_2a

    .line 564
    iget-object v4, p2, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    if-eqz v4, :cond_2a

    iget-object v4, p2, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_2a

    iget-object v4, p2, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;

    if-nez v4, :cond_4d

    goto :goto_2a

    .line 565
    :cond_4d
    iget-object v4, p2, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v4}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_56

    goto :goto_2a

    .line 566
    :cond_56
    invoke-virtual {p2}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v4

    .line 567
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_62

    goto :goto_2a

    :cond_62
    if-eqz p1, :cond_6b

    .line 568
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6b

    goto :goto_2a

    :cond_6b
    if-eqz v2, :cond_74

    .line 569
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_74

    goto :goto_2a

    .line 570
    :cond_74
    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2a

    sget-object v5, Laurabuyfix/PrivateRadio;->sDislikes:Ljava/util/HashSet;

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_83

    goto :goto_2a

    .line 571
    :cond_83
    iget-object v5, p2, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/PrivateRadio;->artistPenalty(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x4

    if-lt v5, v6, :cond_8d

    goto :goto_2a

    .line 572
    :cond_8d
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v5, :cond_a3

    .line 573
    iget-object v6, p2, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    invoke-static {v6, v1}, Laurabuyfix/PrivateRadio;->platRank(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    iget-object v5, v5, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    invoke-static {v5, v1}, Laurabuyfix/PrivateRadio;->platRank(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ge v6, v5, :cond_2a

    .line 574
    :cond_a3
    invoke-interface {v0, v4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a

    .line 577
    :cond_a7
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 579
    new-instance p1, Laurabuyfix/PrivateRadio$16;

    invoke-direct {p1}, Laurabuyfix/PrivateRadio$16;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0

    :catchall_b9
    move-exception p0

    .line 561
    :try_start_ba
    monitor-exit p2
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_b9

    throw p0
.end method

.method private static dedupeOnly(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 589
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 590
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v1, :cond_9

    iget-object v2, v1, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 591
    :cond_31
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static dominantColor(Landroid/graphics/Bitmap;)I
    .registers 17

    const/16 v0, 0xc

    const/4 v1, 0x1

    move-object/from16 v2, p0

    .line 1666
    :try_start_5
    invoke-static {v2, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_11
    if-ge v4, v0, :cond_58

    const/4 v12, 0x0

    :goto_14
    if-ge v12, v0, :cond_52

    .line 1671
    invoke-virtual {v2, v12, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v13

    .line 1672
    invoke-static {v13}, Landroid/graphics/Color;->red(I)I

    move-result v14

    invoke-static {v13}, Landroid/graphics/Color;->green(I)I

    move-result v15

    invoke-static {v13}, Landroid/graphics/Color;->blue(I)I

    move-result v13

    .line 1673
    invoke-static {v15, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v7, v14

    add-int/2addr v9, v15

    add-int/2addr v11, v13

    sub-int v3, v0, v3

    const/16 v1, 0x18

    if-lt v3, v1, :cond_4c

    const/16 v1, 0x3c

    if-lt v0, v1, :cond_4c

    const/16 v1, 0xfa

    if-ge v0, v1, :cond_4c

    add-int/2addr v6, v14

    add-int/2addr v8, v15

    add-int/2addr v10, v13

    add-int/lit8 v5, v5, 0x1

    :cond_4c
    add-int/lit8 v12, v12, 0x1

    const/16 v0, 0xc

    const/4 v1, 0x1

    goto :goto_14

    :cond_52
    add-int/lit8 v4, v4, 0x1

    const/16 v0, 0xc

    const/4 v1, 0x1

    goto :goto_11

    :cond_58
    if-nez v5, :cond_61

    .line 1678
    div-int/lit16 v7, v7, 0x90

    div-int/lit16 v9, v9, 0x90

    div-int/lit16 v11, v11, 0x90

    goto :goto_67

    .line 1679
    :cond_61
    div-int v7, v6, v5

    div-int v9, v8, v5

    div-int v11, v10, v5

    .line 1680
    :goto_67
    invoke-static {v7, v9, v11}, Laurabuyfix/PrivateRadio;->rgbToHsl(III)[F

    move-result-object v0

    const v1, 0x3f0ccccd    # 0.55f

    const/4 v2, 0x1

    .line 1681
    aput v1, v0, v2

    const/4 v2, 0x2

    const v3, 0x3f1eb852    # 0.62f

    .line 1682
    aput v3, v0, v2

    const/4 v2, 0x0

    .line 1683
    aget v0, v0, v2

    invoke-static {v0, v1, v3}, Laurabuyfix/PrivateRadio;->hslToRgb(FFF)I

    move-result v0
    :try_end_7e
    .catchall {:try_start_5 .. :try_end_7e} :catchall_7f

    return v0

    :catchall_7f
    const v0, -0x276596

    return v0
.end method

.method public static endRadioByUser()V
    .registers 1

    .line 297
    sget-boolean v0, Laurabuyfix/PrivateRadio;->sActive:Z

    if-nez v0, :cond_9

    sget-boolean v0, Laurabuyfix/PrivateRadio;->sBusy:Z

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    .line 298
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->endRadioInternal(Z)V

    return-void
.end method

.method private static endRadioInternal(Z)V
    .registers 13

    .line 302
    invoke-static {}, Laurabuyfix/PrivateRadio;->cancelStartTimeout()V

    .line 303
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 304
    :try_start_7
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    .line 305
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sBusy:Z

    .line 306
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sGenerating:Z

    .line 307
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 308
    sget-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    .line 309
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_c8

    const/4 v1, 0x0

    .line 312
    :try_start_18
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_bb

    .line 314
    invoke-static {}, Laurabuyfix/PrivateRadio;->queueTracks()Ljava/util/List;

    move-result-object v3

    .line 315
    invoke-static {v2, v3}, Laurabuyfix/PrivateRadio;->playerIndex(Ljava/lang/Object;Ljava/util/List;)I

    move-result v4

    .line 317
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_40

    if-ltz v4, :cond_40

    .line 318
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_40

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/PrivateRadio$TrackInfo;

    invoke-virtual {v6}, Laurabuyfix/PrivateRadio$TrackInfo;->normKey()Ljava/lang/String;

    move-result-object v6

    goto :goto_41

    :cond_40
    move-object v6, v1

    .line 319
    :goto_41
    monitor-enter v0
    :try_end_42
    .catchall {:try_start_18 .. :try_end_42} :catchall_bb

    .line 320
    :try_start_42
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    :goto_48
    if-le v7, v4, :cond_7a

    .line 321
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Laurabuyfix/PrivateRadio$TrackInfo;

    .line 322
    invoke-virtual {v9}, Laurabuyfix/PrivateRadio$TrackInfo;->normKey()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v8, :cond_77

    sget-object v10, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {v9}, Laurabuyfix/PrivateRadio$TrackInfo;->normKey()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_77

    invoke-virtual {v9}, Laurabuyfix/PrivateRadio$TrackInfo;->normKey()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_77

    .line 323
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_77
    add-int/lit8 v7, v7, -0x1

    goto :goto_48

    .line 326
    :cond_7a
    sget-object v3, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 327
    sget-object v3, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    .line 328
    monitor-exit v0
    :try_end_85
    .catchall {:try_start_42 .. :try_end_85} :catchall_b8

    .line 329
    :try_start_85
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_89
    :goto_89
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 330
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_99
    .catchall {:try_start_85 .. :try_end_99} :catchall_bb

    .line 332
    :try_start_99
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "R"

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v9}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    add-int/2addr v4, v8

    .line 333
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b7
    .catchall {:try_start_99 .. :try_end_b7} :catchall_89

    goto :goto_89

    :catchall_b8
    move-exception v2

    .line 328
    :try_start_b9
    monitor-exit v0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_b8

    :try_start_ba
    throw v2
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_bb

    .line 338
    :catchall_bb
    :cond_bb
    sput-object v1, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    .line 339
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    if-eqz p0, :cond_c7

    .line 340
    const-string p0, "\u5df2\u7ed3\u675f\u79c1\u4eba\u7535\u53f0"

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->toast(Ljava/lang/String;)V

    :cond_c7
    return-void

    :catchall_c8
    move-exception p0

    .line 309
    :try_start_c9
    monitor-exit v0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_c8

    throw p0
.end method

.method private static ensureMain()V
    .registers 2

    .line 140
    sget-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    if-nez v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    :cond_f
    return-void
.end method

.method private static exitByExternal()V
    .registers 5

    .line 200
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 201
    :try_start_3
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    if-nez v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x0

    .line 202
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    .line 203
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sGenerating:Z

    .line 204
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sExhausted:Z

    .line 205
    sget-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Laurabuyfix/PrivateRadio;->sSession:J

    .line 206
    sget-object v1, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 207
    sget-object v1, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 208
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_29

    const/4 v0, 0x0

    .line 209
    sput-object v0, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    .line 210
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    return-void

    :catchall_29
    move-exception v1

    .line 208
    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw v1
.end method

.method private static fallbackSearchPool(Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 513
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 514
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 515
    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    if-eqz v2, :cond_1f

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1f

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    :cond_1f
    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    if-eqz v2, :cond_30

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_30

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    :cond_30
    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    if-eqz v2, :cond_52

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_52

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u70ed\u95e8"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    :cond_52
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_56
    :goto_56
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_56

    .line 519
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6f

    goto :goto_56

    .line 520
    :cond_6f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 521
    sget-object v3, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Laurabuyfix/PrivateRadio$13;

    invoke-direct {v4, v0, v1}, Laurabuyfix/PrivateRadio$13;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    sget-object v3, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Laurabuyfix/PrivateRadio$14;

    invoke-direct {v4, v0, v1}, Laurabuyfix/PrivateRadio$14;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    sget-object v3, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Laurabuyfix/PrivateRadio$15;

    invoke-direct {v4, v0, v1}, Laurabuyfix/PrivateRadio$15;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_a2
    :goto_a2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    :try_start_ae
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x9

    invoke-interface {v2, v4, v5, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_b5
    .catchall {:try_start_ae .. :try_end_b5} :catchall_a2

    goto :goto_a2

    :cond_b6
    return-object v0
.end method

.method private static fieldOrNull(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1467
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static filterBasic(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 551
    invoke-static {p0, p1, v0}, Laurabuyfix/PrivateRadio;->dedupeAndFilter(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static findKgMethod(Ljava/lang/String;ILjava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 989
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->kgApi()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_f
    if-ge v3, v1, :cond_2f

    aget-object v4, v0, v3

    .line 990
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1e

    goto :goto_2c

    .line 991
    :cond_1e
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 992
    array-length v6, v5

    if-ne v6, p1, :cond_2c

    if-eqz p2, :cond_2b

    .line 993
    aget-object v5, v5, v2
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2f

    if-ne v5, p2, :cond_2c

    :cond_2b
    return-object v4

    :cond_2c
    :goto_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :catchall_2f
    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static futureList(Ljava/util/concurrent/Future;J)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;>;J)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 538
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, p1, p2, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_b

    goto :goto_10

    .line 539
    :cond_b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    :goto_10
    return-object p1

    :catchall_11
    const/4 p1, 0x1

    .line 541
    :try_start_12
    invoke-interface {p0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_15

    .line 542
    :catchall_15
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static gatherPool(Laurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "Z)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 476
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 477
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 478
    sget-object v2, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Laurabuyfix/PrivateRadio$10;

    invoke-direct {v3, p0, v0}, Laurabuyfix/PrivateRadio$10;-><init>(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 486
    sget-object v2, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Laurabuyfix/PrivateRadio$11;

    invoke-direct {v3, p0, v0}, Laurabuyfix/PrivateRadio$11;-><init>(Laurabuyfix/PrivateRadio$SongRef;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 496
    sget-object v2, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Laurabuyfix/PrivateRadio$12;

    invoke-direct {v3, v0, p0}, Laurabuyfix/PrivateRadio$12;-><init>(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 503
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_3c
    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    :try_start_48
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xd

    invoke-interface {v2, v4, v5, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_3c

    goto :goto_3c

    .line 505
    :cond_50
    invoke-static {v0, p0}, Laurabuyfix/PrivateRadio;->filterBasic(Ljava/util/List;Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object v1

    if-eqz p1, :cond_65

    .line 506
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0x3c

    if-ge p1, v1, :cond_65

    .line 507
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->fallbackSearchPool(Laurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_65
    return-object v0
.end method

.method private static hslToRgb(FFF)I
    .registers 8

    const/high16 v0, 0x40000000    # 2.0f

    mul-float v1, p2, v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    .line 1704
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sub-float v1, v2, v1

    mul-float/2addr v1, p1

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr p0, p1

    rem-float p1, p0, v0

    sub-float/2addr p1, v2

    .line 1706
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sub-float p1, v2, p1

    mul-float/2addr p1, v1

    cmpg-float v2, p0, v2

    const/4 v3, 0x0

    if-gez v2, :cond_24

    move p0, v3

    move v3, p1

    :goto_22
    move p1, v1

    goto :goto_49

    :cond_24
    cmpg-float v2, p0, v0

    if-gez v2, :cond_2b

    move p0, v3

    :goto_29
    move v3, v1

    goto :goto_49

    :cond_2b
    const/high16 v2, 0x40400000    # 3.0f

    cmpg-float v2, p0, v2

    if-gez v2, :cond_34

    move p0, p1

    move p1, v3

    goto :goto_29

    :cond_34
    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v2, p0, v2

    if-gez v2, :cond_3f

    move p0, v1

    move v4, v3

    move v3, p1

    move p1, v4

    goto :goto_49

    :cond_3f
    const/high16 v2, 0x40a00000    # 5.0f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_47

    move p0, v1

    goto :goto_49

    :cond_47
    move p0, p1

    goto :goto_22

    :goto_49
    div-float/2addr v1, v0

    sub-float/2addr p2, v1

    add-float/2addr p1, p2

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    .line 1715
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-float/2addr v3, p2

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-float/2addr p0, p2

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p2, 0x0

    .line 1716
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static initFlMethods()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 712
    sget-object v0, Laurabuyfix/PrivateRadio;->sFlTitle:Ljava/lang/reflect/Method;

    if-nez v0, :cond_42

    .line 713
    const-string v0, "aurabuyfix.FavLib"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 714
    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "titleOf"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->sFlTitle:Ljava/lang/reflect/Method;

    .line 715
    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "artistOf"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->sFlArtist:Ljava/lang/reflect/Method;

    .line 716
    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "artworkOf"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->sFlArt:Ljava/lang/reflect/Method;

    .line 717
    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "tagOf"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadio;->sFlTag:Ljava/lang/reflect/Method;

    :cond_42
    return-void
.end method

.method private static declared-synchronized initSuspendBridge()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Laurabuyfix/PrivateRadio;

    monitor-enter v0

    .line 923
    :try_start_3
    sget-object v1, Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_99

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 924
    :cond_9
    :try_start_9
    const-string v1, "le0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 925
    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_16
    if-ge v4, v2, :cond_3e

    aget-object v5, v1, v4

    .line 926
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "o0"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3b

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_3b

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_3b

    .line 927
    sput-object v5, Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;

    goto :goto_3e

    :cond_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 930
    :cond_3e
    :goto_3e
    sget-object v1, Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_91

    .line 931
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    aget-object v1, v1, v3

    .line 932
    const-string v2, "yx1"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 933
    invoke-virtual {v2}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v4, v2

    :goto_53
    if-ge v3, v4, :cond_78

    aget-object v5, v2, v3

    .line 934
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_75

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_75

    const/4 v6, 0x0

    .line 935
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_75

    .line 936
    sput-object v5, Laurabuyfix/PrivateRadio;->sEmptyCtx:Ljava/lang/Object;

    goto :goto_78

    :cond_75
    add-int/lit8 v3, v3, 0x1

    goto :goto_53

    .line 939
    :cond_78
    :goto_78
    sget-object v1, Laurabuyfix/PrivateRadio;->sLeO0:Ljava/lang/reflect/Method;

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    sput-object v1, Laurabuyfix/PrivateRadio;->sBd2Class:Ljava/lang/Class;

    .line 940
    sget-object v1, Laurabuyfix/PrivateRadio;->sEmptyCtx:Ljava/lang/Object;
    :try_end_85
    .catchall {:try_start_9 .. :try_end_85} :catchall_99

    if-eqz v1, :cond_89

    .line 941
    monitor-exit v0

    return-void

    .line 940
    :cond_89
    :try_start_89
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "EmptyCoroutineContext not found"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 930
    :cond_91
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "le0.o0 not found"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_99
    .catchall {:try_start_89 .. :try_end_99} :catchall_99

    :catchall_99
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 1479
    :try_start_0
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    const/4 p0, -0x1

    return p0
.end method

.method private static interleavePlatforms(Ljava/util/List;ILjava/util/Set;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 595
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 596
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "netease"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "qq"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 598
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "kugou"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_27
    :goto_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/PrivateRadio$SongRef;

    if-eqz v1, :cond_27

    .line 600
    invoke-virtual {v1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_40

    goto :goto_27

    .line 601
    :cond_40
    iget-object v5, v1, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4b

    iget-object v5, v1, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    goto :goto_4c

    :cond_4b
    move-object v5, v2

    .line 602
    :goto_4c
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 605
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_56
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_71

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/PrivateRadio$SongRef;

    invoke-virtual {v7}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_56

    goto :goto_27

    .line 606
    :cond_71
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    .line 608
    :cond_75
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object p0

    .line 609
    sget-object v1, Laurabuyfix/PrivateRadio;->RND:Ljava/util/Random;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 610
    aget-object v3, p0, v1

    add-int/lit8 v4, v1, 0x1

    rem-int/2addr v4, v2

    aget-object v4, p0, v4

    const/4 v5, 0x2

    add-int/2addr v1, v5

    rem-int/2addr v1, v2

    aget-object p0, p0, v1

    filled-new-array {v3, v4, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 611
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 612
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 613
    new-array v4, v2, [I

    const/4 v6, 0x0

    .line 614
    aget-object v7, p0, v6

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    const/4 v8, 0x1

    aget-object v9, p0, v8

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    aget-object p0, p0, v5

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 615
    filled-new-array {v7, v9, p0}, [Ljava/util/List;

    move-result-object p0

    move v0, v8

    .line 617
    :cond_bb
    :goto_bb
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, p1, :cond_105

    if-eqz v0, :cond_105

    move v0, v6

    move v5, v0

    :goto_c5
    if-ge v5, v2, :cond_bb

    .line 620
    aget v7, v4, v5

    aget-object v9, p0, v5

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_102

    .line 621
    aget-object v7, p0, v5

    aget v9, v4, v5

    add-int/lit8 v10, v9, 0x1

    aput v10, v4, v5

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Laurabuyfix/PrivateRadio$SongRef;

    .line 622
    invoke-virtual {v7}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_101

    .line 623
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 624
    invoke-virtual {v7}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 625
    invoke-virtual {v7}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 626
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-lt v7, p1, :cond_101

    goto :goto_bb

    :cond_101
    move v0, v8

    :cond_102
    add-int/lit8 v5, v5, 0x1

    goto :goto_c5

    :cond_105
    return-object v1
.end method

.method private static invokePlayList(Ljava/lang/Object;Ljava/util/List;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1103
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "auraOrig_x3"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v5, Ljava/util/List;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_18

    goto :goto_2e

    .line 1105
    :catchall_18
    :try_start_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "x3"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v5, Ljava/util/List;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    :goto_2e
    if-nez v1, :cond_31

    return v0

    .line 1108
    :cond_31
    sget-object v2, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_38
    .catchall {:try_start_18 .. :try_end_38} :catchall_5b

    .line 1110
    :try_start_38
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v3, v4, p1, v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4b
    .catchall {:try_start_38 .. :try_end_4b} :catchall_52

    .line 1113
    :try_start_4b
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :catchall_52
    move-exception p0

    sget-object p1, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 1114
    throw p0
    :try_end_5b
    .catchall {:try_start_4b .. :try_end_5b} :catchall_5b

    :catchall_5b
    return v0
.end method

.method private static isDigits(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_21

    .line 1485
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_21

    :cond_a
    move v1, v0

    .line 1486
    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1f

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_1c

    return v0

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_1f
    const/4 p0, 0x1

    return p0

    :cond_21
    :goto_21
    return v0
.end method

.method private static isOriginalAllowed(Ljava/lang/String;)Z
    .registers 25

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 411
    :cond_4
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 412
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f

    return v0

    .line 413
    :cond_f
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 415
    const-string v3, "live"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_89

    const-string v3, "\u73b0\u573a"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_89

    .line 416
    :cond_27
    const-string v13, "\u6162\u901f"

    const-string v14, "\u901f\u7248"

    const-string v5, "\u7ffb\u5531"

    const-string v6, "\u7ffb\u594f"

    const-string v7, "\u4f34\u594f"

    const-string v8, "\u7eaf\u97f3\u4e50"

    const-string v9, "\u52a0\u901f"

    const-string v10, "\u964d\u901f"

    const-string v11, "\u53d8\u901f"

    const-string v12, "\u53d8\u8c03"

    filled-new-array/range {v5 .. v14}, [Ljava/lang/String;

    move-result-object v3

    move v5, v0

    :goto_40
    const/16 v6, 0xa

    if-ge v5, v6, :cond_50

    .line 417
    aget-object v6, v3, v5

    .line 418
    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4d

    return v0

    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_40

    .line 420
    :cond_50
    const-string v22, "speed up"

    const-string v23, "slowed"

    const-string v6, "dj"

    const-string v7, "remix"

    const-string v8, "cover"

    const-string v9, "0.8x"

    const-string v10, "0.9x"

    const-string v11, "1.1x"

    const-string v12, "1.2x"

    const-string v13, "1.25x"

    const-string v14, "1.5x"

    const-string v15, "2.0x"

    const-string v16, "0.75x"

    const-string v17, "0.85x"

    const-string v18, "instrumental"

    const-string v19, "off vocal"

    const-string v20, "off-vocal"

    const-string v21, "sped up"

    filled-new-array/range {v6 .. v23}, [Ljava/lang/String;

    move-result-object v1

    move v3, v0

    :goto_79
    const/16 v5, 0x12

    if-ge v3, v5, :cond_89

    .line 422
    aget-object v5, v1, v3

    .line 423
    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_86

    return v0

    :cond_86
    add-int/lit8 v3, v3, 0x1

    goto :goto_79

    :cond_89
    :goto_89
    return v4
.end method

.method private static isPlayingNow(Ljava/lang/Object;)Z
    .registers 4

    .line 1397
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "h0"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1a

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    :cond_1a
    const/4 p0, 0x0

    .line 1398
    :try_start_1b
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-boolean v0, v0, Laurabuyfix/PrivateRadio$TrackInfo;->playing:Z
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_26

    if-eqz v0, :cond_26

    const/4 p0, 0x1

    :catchall_26
    :cond_26
    return p0
.end method

.method private static keysOf(Ljava/util/List;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 636
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 637
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/PrivateRadio$SongRef;

    invoke-virtual {v1}, Laurabuyfix/PrivateRadio$SongRef;->key()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private static kgApi()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 693
    invoke-static {}, Laurabuyfix/PrivateRadio;->appObj()Ljava/lang/Object;

    move-result-object v0

    .line 695
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "n"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_16

    if-eqz v1, :cond_16

    return-object v1

    .line 698
    :catchall_16
    :cond_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v2, :cond_3c

    aget-object v4, v1, v3

    .line 699
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "vb3"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 701
    :cond_3c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "vb3 field missing"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static kugouRecommendOnce()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 1013
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1015
    :try_start_5
    const-string v1, "E"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x2

    invoke-static {v1, v3, v2}, Laurabuyfix/PrivateRadio;->findKgMethod(Ljava/lang/String;ILjava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_11

    return-object v0

    .line 1017
    :cond_11
    invoke-static {}, Laurabuyfix/PrivateRadio;->kgApi()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-wide/16 v4, 0x2904

    invoke-static {v1, v2, v3, v4, v5}, Laurabuyfix/PrivateRadio;->callSuspendBlocking(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 1018
    const-string v2, "kugou"

    invoke-static {v1, v2}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_2a
    .catchall {:try_start_5 .. :try_end_2a} :catchall_2a

    :catchall_2a
    return-object v0
.end method

.method private static kugouSearch(Ljava/lang/String;II)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 1001
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_3f

    .line 1002
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    goto :goto_3f

    .line 1004
    :cond_12
    :try_start_12
    const-string v1, "k0"

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x5

    invoke-static {v1, v3, v2}, Laurabuyfix/PrivateRadio;->findKgMethod(Ljava/lang/String;ILjava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_1e

    return-object v0

    .line 1006
    :cond_1e
    invoke-static {}, Laurabuyfix/PrivateRadio;->kgApi()Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p0, p1, p2, v3}, [Ljava/lang/Object;

    move-result-object p0

    const-wide/16 p1, 0x2904

    invoke-static {v1, v2, p0, p1, p2}, Laurabuyfix/PrivateRadio;->callSuspendBlocking(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 1007
    const-string p1, "kugou"

    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_3f
    .catchall {:try_start_12 .. :try_end_3f} :catchall_3f

    :catchall_3f
    :cond_3f
    :goto_3f
    return-object v0
.end method

.method private static loadPenIfNeeded()V
    .registers 8

    .line 1302
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1303
    :try_start_3
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sPenLoaded:Z

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 1304
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sPenLoaded:Z
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9b

    .line 1306
    :try_start_c
    invoke-static {}, Laurabuyfix/PrivateRadio;->ctx()Landroid/content/Context;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_99

    if-nez v1, :cond_14

    .line 1307
    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_9b

    return-void

    .line 1308
    :cond_14
    :try_start_14
    const-string v2, "aurabuyfix_radio"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1309
    new-instance v2, Lorg/json/JSONArray;

    const-string v4, "dislikes"

    const-string v5, "[]"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v4, v3

    .line 1310
    :goto_29
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_43

    .line 1311
    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1312
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_40

    sget-object v6, Laurabuyfix/PrivateRadio;->sDislikes:Ljava/util/HashSet;

    invoke-virtual {v6, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    .line 1314
    :cond_43
    new-instance v2, Lorg/json/JSONObject;

    const-string v4, "artistPen"

    const-string v5, "{}"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1315
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 1316
    :goto_54
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    sget-object v6, Laurabuyfix/PrivateRadio;->sArtistPen:Ljava/util/Map;

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_54

    .line 1317
    :cond_6e
    new-instance v2, Lorg/json/JSONObject;

    const-string v4, "tagPen"

    const-string v5, "{}"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1318
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1319
    :goto_7f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_99

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Laurabuyfix/PrivateRadio;->sTagPen:Ljava/util/Map;

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_98
    .catchall {:try_start_14 .. :try_end_98} :catchall_99

    goto :goto_7f

    .line 1321
    :catchall_99
    :cond_99
    :try_start_99
    monitor-exit v0

    return-void

    :catchall_9b
    move-exception v1

    monitor-exit v0
    :try_end_9d
    .catchall {:try_start_99 .. :try_end_9d} :catchall_9b

    throw v1
.end method

.method private static longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    .line 1473
    :try_start_0
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-wide p0

    :catchall_9
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static modelInstance()Ljava/lang/Object;
    .registers 3

    .line 181
    sget-object v0, Laurabuyfix/PrivateRadio;->sModelRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    const/4 v0, 0x0

    .line 184
    :try_start_a
    const-string v1, "aurabuyfix.PlayerMode"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "vm"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 185
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Laurabuyfix/PrivateRadio;->sModelRef:Ljava/lang/ref/WeakReference;
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_24

    return-object v1

    :catchall_24
    :cond_24
    return-object v0
.end method

.method private static na2(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_9

    .line 548
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_9

    goto :goto_b

    :cond_9
    const-string p0, ""

    :goto_b
    return-object p0
.end method

.method private static neApi()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 669
    invoke-static {}, Laurabuyfix/PrivateRadio;->appObj()Ljava/lang/Object;

    move-result-object v0

    .line 670
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    .line 671
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "hq4"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 673
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "hq4 field missing"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static neSearchRaw(Ljava/lang/String;I)Lorg/json/JSONArray;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_62

    .line 797
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_62

    .line 798
    :cond_e
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 799
    const-string v2, "keywords"

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    const-string p0, "type"

    const-string v2, "1"

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 801
    const-string p0, "limit"

    const/4 v2, 0x5

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v2, 0x32

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 802
    const-string p0, "offset"

    const-string p1, "0"

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 803
    invoke-static {}, Laurabuyfix/PrivateRadio;->neW()Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {}, Laurabuyfix/PrivateRadio;->neApi()Ljava/lang/Object;

    move-result-object p1

    const-string v2, "cloudsearch"

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v2, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    if-eqz p0, :cond_59

    .line 804
    const-string p1, "result"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_5a

    :cond_59
    move-object p0, v0

    :goto_5a
    if-eqz p0, :cond_62

    .line 805
    const-string p1, "songs"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_62
    .catchall {:try_start_3 .. :try_end_62} :catchall_62

    :catchall_62
    :cond_62
    :goto_62
    return-object v0
.end method

.method private static neW()Ljava/lang/reflect/Method;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 664
    sget-object v0, Laurabuyfix/PrivateRadio;->sNeW:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1e

    invoke-static {}, Laurabuyfix/PrivateRadio;->neApi()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/util/Map;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "W"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadio;->sNeW:Ljava/lang/reflect/Method;

    .line 665
    :cond_1e
    sget-object v0, Laurabuyfix/PrivateRadio;->sNeW:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static neteaseSearch(Ljava/lang/String;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 810
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 812
    :try_start_5
    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->neSearchRaw(Ljava/lang/String;I)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_3f

    .line 813
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_3f

    .line 814
    sget-object p1, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    if-nez p1, :cond_2b

    invoke-static {}, Laurabuyfix/PrivateRadio;->neApi()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "C"

    const-class v2, Lorg/json/JSONArray;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    sput-object p1, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    .line 815
    :cond_2b
    sget-object p1, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 816
    const-string p1, "netease"

    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_3f

    :catchall_3f
    :cond_3f
    return-object v0
.end method

.method private static neteaseSimilarForSeed(Laurabuyfix/PrivateRadio$SongRef;I)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "I)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 759
    const-string v0, "netease"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 762
    :try_start_7
    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_107

    const-string v3, ""

    if-eqz v2, :cond_1c

    :try_start_11
    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->extId:Ljava/lang/String;

    invoke-static {v2}, Laurabuyfix/PrivateRadio;->isDigits(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-object v2, p0, Laurabuyfix/PrivateRadio$SongRef;->extId:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v2, v3

    .line 763
    :goto_1d
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_107

    const-string v5, "id"

    if-nez v4, :cond_89

    .line 764
    :try_start_25
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x5

    invoke-static {v4, v6}, Laurabuyfix/PrivateRadio;->neSearchRaw(Ljava/lang/String;I)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_89

    .line 765
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_89

    .line 767
    iget-object p0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-wide v9, v6

    .line 768
    :goto_54
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v8, v11, :cond_81

    .line 769
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_61

    goto :goto_7e

    .line 771
    :cond_61
    const-string v12, "name"

    invoke-virtual {v11, v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 772
    invoke-static {v12}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_76

    invoke-virtual {v11, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    goto :goto_81

    :cond_76
    cmp-long v12, v9, v6

    if-nez v12, :cond_7e

    .line 773
    invoke-virtual {v11, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    :cond_7e
    :goto_7e
    add-int/lit8 v8, v8, 0x1

    goto :goto_54

    :cond_81
    :goto_81
    cmp-long p0, v9, v6

    if-lez p0, :cond_89

    .line 775
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 778
    :cond_89
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_107

    .line 779
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 780
    invoke-interface {p0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    const-string v2, "limit"

    const/16 v3, 0x14

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v3, 0x32

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 782
    const-string p1, "offset"

    const-string v2, "0"

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 783
    invoke-static {}, Laurabuyfix/PrivateRadio;->neW()Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {}, Laurabuyfix/PrivateRadio;->neApi()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "simi/song"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v3, p0, v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    const/4 p1, 0x0

    if-eqz p0, :cond_d3

    .line 784
    const-string v2, "songs"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_d4

    :cond_d3
    move-object p0, p1

    :goto_d4
    if-eqz p0, :cond_107

    .line 785
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_107

    .line 786
    sget-object v2, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    if-nez v2, :cond_f6

    invoke-static {}, Laurabuyfix/PrivateRadio;->neApi()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "C"

    const-class v4, Lorg/json/JSONArray;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    .line 787
    :cond_f6
    sget-object v2, Laurabuyfix/PrivateRadio;->sNeC:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 788
    invoke-static {p0, v0}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_107
    .catchall {:try_start_25 .. :try_end_107} :catchall_107

    :catchall_107
    :cond_107
    return-object v1
.end method

.method private static normKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1501
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Laurabuyfix/PrivateRadio;->normText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1502
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    const-string p0, ""

    goto :goto_25

    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_25
    return-object p0
.end method

.method private static normText(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    .line 1491
    const-string p0, ""

    return-object p0

    .line 1492
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 1493
    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 1494
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1495
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 1497
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onCardAttached()V
    .registers 0

    .line 171
    invoke-static {}, Laurabuyfix/PrivateRadio;->startPollerIfNeeded()V

    .line 172
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    return-void
.end method

.method public static onExternalPlayStart(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    if-eqz p0, :cond_9

    .line 193
    :try_start_2
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Laurabuyfix/PrivateRadio;->sModelRef:Ljava/lang/ref/WeakReference;

    .line 194
    :cond_9
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p1, Laurabuyfix/PrivateRadio;->sInternalMark:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    return-void

    .line 195
    :cond_18
    sget-boolean p0, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz p0, :cond_1f

    invoke-static {}, Laurabuyfix/PrivateRadio;->exitByExternal()V
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_1f

    :catchall_1f
    :cond_1f
    return-void
.end method

.method public static onModelCreated(Ljava/lang/Object;)V
    .registers 2

    if-eqz p0, :cond_9

    .line 176
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/PrivateRadio;->sModelRef:Ljava/lang/ref/WeakReference;

    .line 177
    :cond_9
    invoke-static {}, Laurabuyfix/PrivateRadio;->startPollerIfNeeded()V

    return-void
.end method

.method private static persistPenLocked()V
    .registers 8

    .line 1326
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->ctx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 1328
    :cond_7
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1329
    sget-object v2, Laurabuyfix/PrivateRadio;->sDislikes:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v3

    add-int/lit16 v3, v3, -0x258

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1331
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v4

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    add-int/lit8 v7, v5, 0x1

    if-lt v5, v3, :cond_31

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_31
    move v5, v7

    goto :goto_1e

    .line 1332
    :cond_33
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1333
    sget-object v3, Laurabuyfix/PrivateRadio;->sArtistPen:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_42
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_62

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_42

    .line 1334
    :cond_62
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1335
    sget-object v5, Laurabuyfix/PrivateRadio;->sTagPen:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_71
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_91

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_71

    .line 1336
    :cond_91
    const-string v5, "aurabuyfix_radio"

    invoke-virtual {v0, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "dislikes"

    .line 1337
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "artistPen"

    .line 1338
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tagPen"

    .line 1339
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1340
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_bc
    .catchall {:try_start_0 .. :try_end_bc} :catchall_bc

    :catchall_bc
    return-void
.end method

.method private static pickSeed()Laurabuyfix/PrivateRadio$SongRef;
    .registers 11

    const/4 v0, 0x0

    .line 375
    :try_start_1
    const-string v1, "aurabuyfix.FavLib"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 376
    const-string v2, "listSongs"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 377
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_c0

    .line 378
    check-cast v1, Ljava/util/List;

    .line 379
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_1e

    return-object v0

    .line 381
    :cond_1e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 382
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/16 v5, 0x18

    .line 383
    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5
    :try_end_2e
    .catchall {:try_start_1 .. :try_end_2e} :catchall_c0

    const/4 v6, 0x0

    move v7, v6

    .line 384
    :goto_30
    const-string v8, "netease"

    if-ge v7, v5, :cond_7c

    .line 385
    :try_start_34
    sget-object v9, Laurabuyfix/PrivateRadio;->RND:Ljava/util/Random;

    invoke-virtual {v9, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v9

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 386
    invoke-static {v9, v8}, Laurabuyfix/PrivateRadio;->songRefFromNk6(Ljava/lang/Object;Ljava/lang/String;)Laurabuyfix/PrivateRadio$SongRef;

    move-result-object v8

    if-eqz v8, :cond_79

    .line 387
    iget-object v9, v8, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    if-eqz v9, :cond_79

    iget-object v9, v8, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_79

    iget-object v9, v8, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v9}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_79

    .line 388
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v8, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "|"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v8, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 389
    invoke-interface {v4, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_79

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_79
    add-int/lit8 v7, v7, 0x1

    goto :goto_30

    .line 392
    :cond_7c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a9

    :goto_82
    if-ge v6, v2, :cond_a9

    .line 394
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 395
    invoke-static {v4, v8}, Laurabuyfix/PrivateRadio;->songRefFromNk6(Ljava/lang/Object;Ljava/lang/String;)Laurabuyfix/PrivateRadio$SongRef;

    move-result-object v4

    if-eqz v4, :cond_a6

    .line 396
    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    if-eqz v5, :cond_a6

    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a6

    iget-object v5, v4, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/PrivateRadio;->isOriginalAllowed(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a6

    .line 397
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a9

    :cond_a6
    add-int/lit8 v6, v6, 0x1

    goto :goto_82

    .line 402
    :cond_a9
    :goto_a9
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c0

    sget-object v1, Laurabuyfix/PrivateRadio;->RND:Ljava/util/Random;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/PrivateRadio$SongRef;
    :try_end_bf
    .catchall {:try_start_34 .. :try_end_bf} :catchall_c0

    return-object v1

    :catchall_c0
    :cond_c0
    return-object v0
.end method

.method private static platRank(Ljava/lang/String;Ljava/lang/String;)I
    .registers 2

    if-eqz p0, :cond_a

    .line 1521
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p0, 0x0

    return p0

    .line 1522
    :cond_a
    const-string p1, "netease"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p0, 0x1

    return p0

    .line 1523
    :cond_14
    const-string p1, "qq"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p0, 0x2

    return p0

    .line 1524
    :cond_1e
    const-string p1, "kugou"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    const/4 p0, 0x3

    return p0

    :cond_28
    const/4 p0, 0x4

    return p0
.end method

.method private static platformFromSourceId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_9

    .line 1506
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_b

    :cond_9
    const-string p0, ""

    .line 1507
    :goto_b
    const-string v0, "qq"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    return-object v0

    .line 1508
    :cond_14
    const-string v0, "kugou"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "kg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_28

    .line 1509
    :cond_25
    const-string p0, "netease"

    return-object p0

    :cond_28
    :goto_28
    return-object v0
.end method

.method private static playerController()Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    .line 1375
    :try_start_1
    sget-object v1, Laurabuyfix/PrivateRadio;->sPlayerObj:Ljava/lang/Object;

    if-eqz v1, :cond_6

    return-object v1

    .line 1376
    :cond_6
    const-string v1, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1377
    const-string v2, "H0"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_19

    return-object v0

    .line 1379
    :cond_19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "u"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 1380
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 1381
    sput-object v1, Laurabuyfix/PrivateRadio;->sPlayerObj:Ljava/lang/Object;
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2c

    :cond_2b
    return-object v1

    :catchall_2c
    return-object v0
.end method

.method private static playerCount(Ljava/lang/Object;Ljava/util/List;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$TrackInfo;",
            ">;)I"
        }
    .end annotation

    .line 1392
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "P0"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1a

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    :cond_1a
    if-eqz p1, :cond_27

    .line 1393
    :try_start_1c
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_27

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    goto :goto_2d

    :cond_27
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object p0

    iget p0, p0, Laurabuyfix/PrivateRadio$TrackInfo;->count:I
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2e

    :goto_2d
    return p0

    :catchall_2e
    const/4 p0, 0x0

    return p0
.end method

.method private static playerIndex(Ljava/lang/Object;Ljava/util/List;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$TrackInfo;",
            ">;)I"
        }
    .end annotation

    .line 1387
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "n0"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1a

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    :cond_1a
    const/4 p0, -0x1

    if-eqz p1, :cond_1e

    goto :goto_24

    .line 1388
    :cond_1e
    :try_start_1e
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object p1

    iget p0, p1, Laurabuyfix/PrivateRadio$TrackInfo;->index:I
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_24

    :catchall_24
    :goto_24
    return p0
.end method

.method private static playerPause(Ljava/lang/Object;)V
    .registers 4

    .line 1407
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "V"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_19

    :catchall_19
    return-void
.end method

.method private static playerPlay(Ljava/lang/Object;)V
    .registers 4

    .line 1402
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "V"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_28

    .line 1403
    :catchall_1a
    :try_start_1a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catchall {:try_start_1a .. :try_end_28} :catchall_28

    :catchall_28
    :goto_28
    return-void
.end method

.method private static pollTick()V
    .registers 14

    .line 1218
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 1220
    :cond_7
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    .line 1221
    invoke-static {v1, v2}, Laurabuyfix/PrivateRadio;->playerIndex(Ljava/lang/Object;Ljava/util/List;)I

    move-result v3

    goto :goto_15

    :cond_13
    iget v3, v0, Laurabuyfix/PrivateRadio$TrackInfo;->index:I

    :goto_15
    if-gez v3, :cond_19

    .line 1222
    iget v3, v0, Laurabuyfix/PrivateRadio$TrackInfo;->index:I

    :cond_19
    if-eqz v1, :cond_20

    .line 1223
    invoke-static {v1, v2}, Laurabuyfix/PrivateRadio;->playerCount(Ljava/lang/Object;Ljava/util/List;)I

    move-result v2

    goto :goto_22

    :cond_20
    iget v2, v0, Laurabuyfix/PrivateRadio$TrackInfo;->count:I

    :goto_22
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_2c

    .line 1224
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->isPlayingNow(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    :cond_2c
    iget-boolean v1, v0, Laurabuyfix/PrivateRadio$TrackInfo;->playing:Z

    if-eqz v1, :cond_32

    :cond_30
    move v1, v5

    goto :goto_33

    :cond_32
    move v1, v4

    .line 1226
    :goto_33
    invoke-virtual {v0}, Laurabuyfix/PrivateRadio$TrackInfo;->normKey()Ljava/lang/String;

    move-result-object v6

    .line 1228
    sget-object v7, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v7

    .line 1229
    :try_start_3a
    sget-boolean v8, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v8, :cond_f1

    sget-object v8, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    if-eqz v8, :cond_f1

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v5, :cond_f1

    .line 1231
    sget-wide v8, Laurabuyfix/PrivateRadio;->sLastDur:J

    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-lez v10, :cond_61

    sget-wide v10, Laurabuyfix/PrivateRadio;->sLastPos:J

    const-wide/16 v12, 0xbb8

    sub-long/2addr v8, v12

    cmp-long v8, v10, v8

    if-ltz v8, :cond_61

    move v8, v5

    goto :goto_62

    :cond_61
    move v8, v4

    .line 1232
    :goto_62
    sget-boolean v9, Laurabuyfix/PrivateRadio;->sLastSongRadio:Z

    .line 1233
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    invoke-static {}, Laurabuyfix/PrivateRadio;->sSessionStartWall()J

    move-result-wide v12

    sub-long/2addr v10, v12

    const-wide/16 v12, 0x9c4

    cmp-long v10, v10, v12

    if-gez v10, :cond_75

    move v10, v5

    goto :goto_76

    :cond_75
    move v10, v4

    :goto_76
    if-nez v8, :cond_8c

    if-eqz v9, :cond_8c

    if-nez v10, :cond_8c

    .line 1237
    sget-object v9, Laurabuyfix/PrivateRadio;->sLastArtist:Ljava/lang/String;

    sget-object v10, Laurabuyfix/PrivateRadio;->sLastTitle:Ljava/lang/String;

    .line 1238
    sget-object v11, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    invoke-static {v11}, Laurabuyfix/PrivateRadio;->curKeyIgnore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v10, v9}, Laurabuyfix/PrivateRadio;->addDislikeLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1239
    invoke-static {}, Laurabuyfix/PrivateRadio;->persistPenLocked()V

    :cond_8c
    if-eqz v8, :cond_a3

    .line 1242
    sget-object v8, Laurabuyfix/PrivateRadio;->sRecentPlayedKeys:Ljava/util/ArrayDeque;

    sget-object v9, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1243
    :goto_95
    sget-object v8, Laurabuyfix/PrivateRadio;->sRecentPlayedKeys:Ljava/util/ArrayDeque;

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->size()I

    move-result v9

    const/16 v10, 0x28

    if-le v9, v10, :cond_a3

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    goto :goto_95

    .line 1248
    :cond_a3
    sget-object v8, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {v8, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f1

    sget-object v9, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b4

    goto :goto_f1

    .line 1249
    :cond_b4
    invoke-virtual {v8, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f1

    .line 1252
    sget-object v8, Laurabuyfix/PrivateRadio;->sRadioIntervals:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_c0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    .line 1253
    aget v10, v9, v4

    if-lt v3, v10, :cond_c0

    aget v9, v9, v5

    if-ge v3, v9, :cond_c0

    goto :goto_f1

    .line 1257
    :cond_d5
    invoke-static {}, Laurabuyfix/PrivateRadio;->exitByExternal()V

    .line 1258
    sput-object v6, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    sput-boolean v4, Laurabuyfix/PrivateRadio;->sLastSongRadio:Z

    iget-wide v1, v0, Laurabuyfix/PrivateRadio$TrackInfo;->pos:J

    sput-wide v1, Laurabuyfix/PrivateRadio;->sLastPos:J

    iget-wide v1, v0, Laurabuyfix/PrivateRadio$TrackInfo;->dur:J

    sput-wide v1, Laurabuyfix/PrivateRadio;->sLastDur:J

    iget-object v1, v0, Laurabuyfix/PrivateRadio$TrackInfo;->artist:Ljava/lang/String;

    sput-object v1, Laurabuyfix/PrivateRadio;->sLastArtist:Ljava/lang/String;

    iget-object v0, v0, Laurabuyfix/PrivateRadio$TrackInfo;->title:Ljava/lang/String;

    sput-object v0, Laurabuyfix/PrivateRadio;->sLastTitle:Ljava/lang/String;

    .line 1259
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 1260
    monitor-exit v7

    return-void

    .line 1265
    :cond_f1
    :goto_f1
    sput-object v6, Laurabuyfix/PrivateRadio;->sLastSongKey:Ljava/lang/String;

    .line 1266
    sget-object v4, Laurabuyfix/PrivateRadio;->sAllRadioKeys:Ljava/util/HashSet;

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    sput-boolean v4, Laurabuyfix/PrivateRadio;->sLastSongRadio:Z

    .line 1267
    iget-wide v8, v0, Laurabuyfix/PrivateRadio$TrackInfo;->pos:J

    sput-wide v8, Laurabuyfix/PrivateRadio;->sLastPos:J

    .line 1268
    iget-wide v8, v0, Laurabuyfix/PrivateRadio$TrackInfo;->dur:J

    sput-wide v8, Laurabuyfix/PrivateRadio;->sLastDur:J

    .line 1269
    iget-object v4, v0, Laurabuyfix/PrivateRadio$TrackInfo;->artist:Ljava/lang/String;

    sput-object v4, Laurabuyfix/PrivateRadio;->sLastArtist:Ljava/lang/String;

    .line 1270
    iget-object v4, v0, Laurabuyfix/PrivateRadio$TrackInfo;->title:Ljava/lang/String;

    sput-object v4, Laurabuyfix/PrivateRadio;->sLastTitle:Ljava/lang/String;

    .line 1272
    sget-boolean v4, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v4, :cond_126

    sget-boolean v4, Laurabuyfix/PrivateRadio;->sGenerating:Z

    if-nez v4, :cond_126

    sget-boolean v4, Laurabuyfix/PrivateRadio;->sExhausted:Z

    if-nez v4, :cond_126

    if-lez v2, :cond_126

    .line 1273
    sget v4, Laurabuyfix/PrivateRadio;->sBatchEnd:I

    sub-int/2addr v4, v5

    if-lt v3, v4, :cond_120

    if-gez v3, :cond_123

    :cond_120
    sub-int/2addr v2, v5

    if-lt v3, v2, :cond_126

    .line 1274
    :cond_123
    invoke-static {}, Laurabuyfix/PrivateRadio;->appendNextBatch()V

    .line 1276
    :cond_126
    monitor-exit v7
    :try_end_127
    .catchall {:try_start_3a .. :try_end_127} :catchall_13d

    if-eqz v6, :cond_136

    .line 1277
    sget-object v2, Laurabuyfix/PrivateRadio;->sLastPrefetchedKey:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_136

    sput-object v6, Laurabuyfix/PrivateRadio;->sLastPrefetchedKey:Ljava/lang/String;

    invoke-static {v3}, Laurabuyfix/PrivateRadio;->prefetchNeighborColors(I)V

    .line 1278
    :cond_136
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->updateDiscColorForNowPlaying(Laurabuyfix/PrivateRadio$TrackInfo;Z)V

    .line 1280
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    return-void

    :catchall_13d
    move-exception v0

    .line 1276
    :try_start_13e
    monitor-exit v7
    :try_end_13f
    .catchall {:try_start_13e .. :try_end_13f} :catchall_13d

    throw v0
.end method

.method private static preferredPlatform()Ljava/lang/String;
    .registers 2

    .line 1514
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 1515
    iget-object v1, v0, Laurabuyfix/PrivateRadio$TrackInfo;->sourceId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15

    iget-object v0, v0, Laurabuyfix/PrivateRadio$TrackInfo;->sourceId:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/PrivateRadio;->platformFromSourceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object v0

    .line 1517
    :catchall_15
    :cond_15
    const-string v0, "netease"

    return-object v0
.end method

.method private static prefetchArtColor(Ljava/lang/String;)V
    .registers 3

    const-string v0, "https://"

    if-eqz p0, :cond_3e

    .line 1575
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_3e

    .line 1576
    :cond_b
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_24

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1577
    :cond_24
    sget-object v0, Laurabuyfix/PrivateRadio;->sDiscColorCache:Ljava/util/Map;

    monitor-enter v0
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_3e

    .line 1578
    :try_start_27
    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    monitor-exit v0

    return-void

    .line 1579
    :cond_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_3b

    .line 1580
    :try_start_30
    sget-object v0, Laurabuyfix/PrivateRadio;->sIoPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/PrivateRadio$20;

    invoke-direct {v1, p0}, Laurabuyfix/PrivateRadio$20;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_3e

    goto :goto_3e

    :catchall_3b
    move-exception p0

    .line 1579
    :try_start_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    :try_start_3d
    throw p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3e

    :catchall_3e
    :cond_3e
    :goto_3e
    return-void
.end method

.method private static prefetchNeighborColors(I)V
    .registers 13

    .line 1549
    :try_start_0
    const-string v0, "aurabuyfix.PlaybackProbe"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1550
    const-string v1, "queue"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1551
    instance-of v1, v0, Ljava/util/List;

    if-nez v1, :cond_16

    return-void

    .line 1552
    :cond_16
    check-cast v0, Ljava/util/List;

    .line 1553
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1f

    return-void

    :cond_1f
    const/4 v2, 0x0

    if-ltz p0, :cond_24

    if-lt p0, v1, :cond_25

    :cond_24
    move p0, v2

    :cond_25
    const/4 v3, 0x4

    .line 1557
    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x1

    move v6, v2

    :goto_2a
    const/4 v7, 0x2

    if-gt v5, v7, :cond_6b

    move v8, v2

    :goto_2e
    if-ge v8, v7, :cond_68

    if-nez v8, :cond_35

    add-int v9, p0, v5

    goto :goto_37

    :cond_35
    sub-int v9, p0, v5

    :goto_37
    if-ltz v9, :cond_65

    if-ge v9, v1, :cond_65

    if-ge v6, v3, :cond_65

    .line 1563
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_4e

    .line 1564
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v11, "artwork"

    invoke-static {v10, v9, v11}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_50

    :cond_4e
    const-string v9, ""

    :goto_50
    if-eqz v9, :cond_65

    .line 1565
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_65

    add-int/lit8 v10, v6, 0x1

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v4, v6

    move v6, v10

    :cond_65
    add-int/lit8 v8, v8, 0x1

    goto :goto_2e

    :cond_68
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_6b
    :goto_6b
    if-ge v2, v6, :cond_75

    .line 1569
    aget-object p0, v4, v2

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->prefetchArtColor(Ljava/lang/String;)V
    :try_end_72
    .catchall {:try_start_0 .. :try_end_72} :catchall_75

    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    :catchall_75
    :cond_75
    return-void
.end method

.method private static probeCurrent()Laurabuyfix/PrivateRadio$TrackInfo;
    .registers 3

    const/4 v0, 0x0

    .line 1412
    :try_start_1
    const-string v1, "aurabuyfix.PlaybackProbe"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1413
    sget-object v2, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    if-nez v2, :cond_13

    const-string v2, "current"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    .line 1414
    :cond_13
    sget-object v1, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1415
    invoke-static {v1}, Laurabuyfix/PrivateRadio;->trackInfoFromObj(Ljava/lang/Object;)Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-object v0
.end method

.method private static probeCurrentArtwork()Ljava/lang/String;
    .registers 4

    .line 1421
    const-string v0, ""

    :try_start_2
    const-string v1, "aurabuyfix.PlaybackProbe"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1422
    sget-object v2, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-nez v2, :cond_15

    const-string v2, "current"

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    .line 1423
    :cond_15
    sget-object v1, Laurabuyfix/PrivateRadio;->mProbeCurrent:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1424
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "artwork"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1425
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_30

    check-cast v1, Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_30

    move-object v0, v1

    :catchall_30
    :cond_30
    return-object v0
.end method

.method private static pushCardState()V
    .registers 5

    .line 1359
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v0

    .line 1360
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v1, :cond_12

    if-eqz v0, :cond_12

    invoke-static {v0}, Laurabuyfix/PrivateRadio;->isPlayingNow(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 1361
    :goto_13
    sget-object v1, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_4c

    const-string v2, ""

    if-eqz v1, :cond_43

    :try_start_19
    iget-object v1, v1, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_43

    .line 1362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v3, v3, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v3, v3, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    if-eqz v3, :cond_3c

    sget-object v2, Laurabuyfix/PrivateRadio;->sSeedInitial:Laurabuyfix/PrivateRadio$SongRef;

    iget-object v2, v2, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    :cond_3c
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1364
    :cond_43
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    sget-boolean v3, Laurabuyfix/PrivateRadio;->sBusy:Z

    sget-object v4, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    invoke-static {v1, v0, v3, v2, v4}, Laurabuyfix/PrivateRadioController;->apply(ZZZLjava/lang/String;Ljava/lang/Integer;)V
    :try_end_4c
    .catchall {:try_start_19 .. :try_end_4c} :catchall_4c

    :catchall_4c
    return-void
.end method

.method private static qqApi()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 677
    invoke-static {}, Laurabuyfix/PrivateRadio;->appObj()Ljava/lang/Object;

    move-result-object v0

    .line 678
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    .line 679
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "sq5"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 681
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "sq5 field missing"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static qqHttp()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 685
    invoke-static {}, Laurabuyfix/PrivateRadio;->qqApi()Ljava/lang/Object;

    move-result-object v0

    .line 686
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    .line 687
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "vc0"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 689
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "vc0 field missing"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static qqRadar(ILaurabuyfix/PrivateRadio$SongRef;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 828
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 830
    :try_start_5
    sget-object v1, Laurabuyfix/PrivateRadio;->sQqRadarE:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v1, :cond_40

    .line 831
    invoke-static {}, Laurabuyfix/PrivateRadio;->qqHttp()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_18
    if-ge v4, v3, :cond_40

    aget-object v5, v1, v4

    .line 832
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "e"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3d

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_3d

    .line 833
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v2

    const-class v7, Ljava/lang/String;

    if-ne v6, v7, :cond_3d

    .line 834
    sput-object v5, Laurabuyfix/PrivateRadio;->sQqRadarE:Ljava/lang/reflect/Method;

    goto :goto_40

    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 838
    :cond_40
    :goto_40
    sget-object v1, Laurabuyfix/PrivateRadio;->sQqRadarE:Ljava/lang/reflect/Method;

    if-nez v1, :cond_45

    return-object v0

    :cond_45
    const/4 v1, 0x1

    .line 839
    invoke-static {p0, p1, v1}, Laurabuyfix/PrivateRadio;->qqRadarCall(ILaurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;

    move-result-object v1

    .line 840
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_54

    invoke-static {p0, p1, v2}, Laurabuyfix/PrivateRadio;->qqRadarCall(ILaurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;

    move-result-object v1

    .line 841
    :cond_54
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_57
    .catchall {:try_start_5 .. :try_end_57} :catchall_57

    :catchall_57
    return-object v0
.end method

.method private static qqRadarCall(ILaurabuyfix/PrivateRadio$SongRef;Z)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Laurabuyfix/PrivateRadio$SongRef;",
            "Z)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 847
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 849
    :try_start_5
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 850
    const-string v2, "Page"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 851
    const-string p0, "ReqType"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 852
    const-string p0, "FavSongs"

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_bb

    .line 853
    const-string p0, "EntranceSongs"

    if-eqz p2, :cond_4b

    .line 854
    :try_start_2a
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 855
    iget-object v3, p1, Laurabuyfix/PrivateRadio$SongRef;->extId:Ljava/lang/String;

    invoke-static {v3}, Laurabuyfix/PrivateRadio;->isDigits(Ljava/lang/String;)Z

    move-result v3
    :try_end_35
    .catchall {:try_start_2a .. :try_end_35} :catchall_bb

    if-eqz v3, :cond_40

    .line 856
    :try_start_37
    iget-object p1, p1, Laurabuyfix/PrivateRadio$SongRef;->extId:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_40

    .line 858
    :catchall_40
    :cond_40
    :try_start_40
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_47

    return-object v0

    .line 859
    :cond_47
    invoke-interface {v1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    .line 861
    :cond_4b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    :goto_52
    sget-object p0, Laurabuyfix/PrivateRadio;->sQqRadarE:Ljava/lang/reflect/Method;

    invoke-static {}, Laurabuyfix/PrivateRadio;->qqHttp()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "music.recommend.TrackRelationServer"

    const-string v3, "GetRadarSong"

    filled-new-array {p2, v3, v1}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 864
    instance-of p1, p0, Lorg/json/JSONObject;

    if-nez p1, :cond_69

    return-object v0

    .line 865
    :cond_69
    check-cast p0, Lorg/json/JSONObject;

    const-string p1, "VecSongs"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_bb

    .line 866
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_7a

    goto :goto_bb

    .line 867
    :cond_7a
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 868
    :goto_7f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v2, p2, :cond_9b

    .line 869
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_92

    .line 870
    const-string v1, "Track"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    goto :goto_93

    :cond_92
    const/4 p2, 0x0

    :goto_93
    if-eqz p2, :cond_98

    .line 871
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_98
    add-int/lit8 v2, v2, 0x1

    goto :goto_7f

    .line 873
    :cond_9b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_bb

    invoke-static {}, Laurabuyfix/PrivateRadio;->sq5Q()Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {}, Laurabuyfix/PrivateRadio;->qqApi()Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "qq"

    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_ba
    .catchall {:try_start_40 .. :try_end_ba} :catchall_bb

    nop

    :catchall_bb
    :cond_bb
    :goto_bb
    return-object v0
.end method

.method private static qqSearch(Ljava/lang/String;II)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 879
    const-string v0, "req_1"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_f7

    .line 881
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_15

    goto/16 :goto_f7

    .line 882
    :cond_15
    sget-object v2, Laurabuyfix/PrivateRadio;->sQqO:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-nez v2, :cond_50

    .line 883
    invoke-static {}, Laurabuyfix/PrivateRadio;->qqHttp()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    move v5, v3

    :goto_28
    if-ge v5, v4, :cond_50

    aget-object v6, v2, v5

    .line 884
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "o"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4d

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_4d

    .line 885
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v3

    const-class v8, Ljava/util/Map;

    if-ne v7, v8, :cond_4d

    .line 886
    sput-object v6, Laurabuyfix/PrivateRadio;->sQqO:Ljava/lang/reflect/Method;

    goto :goto_50

    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 890
    :cond_50
    :goto_50
    sget-object v2, Laurabuyfix/PrivateRadio;->sQqO:Ljava/lang/reflect/Method;

    if-nez v2, :cond_55

    return-object v1

    .line 891
    :cond_55
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 892
    const-string v4, "grp"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 893
    const-string v4, "num_per_page"

    invoke-virtual {v2, v4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 894
    const-string p2, "page_num"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 895
    const-string p1, "query"

    invoke-virtual {v2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 896
    const-string p0, "search_type"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 897
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 898
    const-string p1, "module"

    const-string p2, "music.search.SearchCgiService"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 899
    const-string p1, "method"

    const-string p2, "DoSearchForQQMusicDesktop"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 900
    const-string p1, "param"

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 901
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 902
    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 903
    sget-object p0, Laurabuyfix/PrivateRadio;->sQqO:Ljava/lang/reflect/Method;

    invoke-static {}, Laurabuyfix/PrivateRadio;->qqHttp()Ljava/lang/Object;

    move-result-object p2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 904
    instance-of p1, p0, Lorg/json/JSONObject;

    if-nez p1, :cond_a9

    return-object v1

    .line 905
    :cond_a9
    check-cast p0, Lorg/json/JSONObject;

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_b9

    .line 906
    const-string p2, "data"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_ba

    :cond_b9
    move-object p0, p1

    :goto_ba
    if-eqz p0, :cond_c3

    .line 907
    const-string p2, "body"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_c4

    :cond_c3
    move-object p0, p1

    :goto_c4
    if-eqz p0, :cond_cd

    .line 908
    const-string p2, "song"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_ce

    :cond_cd
    move-object p0, p1

    :goto_ce
    if-eqz p0, :cond_d6

    .line 909
    const-string p1, "list"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :cond_d6
    if-eqz p1, :cond_f7

    .line 910
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_f7

    .line 911
    invoke-static {}, Laurabuyfix/PrivateRadio;->sq5Q()Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {}, Laurabuyfix/PrivateRadio;->qqApi()Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "qq"

    invoke-static {p0, p1}, Laurabuyfix/PrivateRadio;->wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_f7
    .catchall {:try_start_9 .. :try_end_f7} :catchall_f7

    :catchall_f7
    :cond_f7
    :goto_f7
    return-object v1
.end method

.method private static queueTracks()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$TrackInfo;",
            ">;"
        }
    .end annotation

    .line 1430
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1432
    :try_start_5
    const-string v1, "aurabuyfix.PlaybackProbe"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1433
    sget-object v2, Laurabuyfix/PrivateRadio;->mProbeQueue:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-nez v2, :cond_18

    const-string v2, "queue"

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/PrivateRadio;->mProbeQueue:Ljava/lang/reflect/Method;

    .line 1434
    :cond_18
    sget-object v1, Laurabuyfix/PrivateRadio;->mProbeQueue:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1435
    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_3c

    .line 1436
    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1437
    invoke-static {v2}, Laurabuyfix/PrivateRadio;->trackInfoFromObj(Ljava/lang/Object;)Laurabuyfix/PrivateRadio$TrackInfo;

    move-result-object v2

    if-eqz v2, :cond_28

    .line 1438
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3b
    .catchall {:try_start_5 .. :try_end_3b} :catchall_3c

    goto :goto_28

    :catchall_3c
    :cond_3c
    return-object v0
.end method

.method private static rgbToHsl(III)[F
    .registers 11

    int-to-float p0, p0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p0, v0

    int-to-float p1, p1

    div-float/2addr p1, v0

    int-to-float p2, p2

    div-float/2addr p2, v0

    .line 1689
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float v2, v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v2, v3

    cmpl-float v5, v0, v1

    const/4 v6, 0x0

    if-nez v5, :cond_25

    move v1, v6

    goto :goto_52

    :cond_25
    sub-float v5, v0, v1

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v7, v4, v7

    if-lez v7, :cond_30

    sub-float v2, v3, v0

    sub-float/2addr v2, v1

    :cond_30
    div-float v1, v5, v2

    cmpl-float v2, v0, p0

    const/high16 v7, 0x40c00000    # 6.0f

    if-nez v2, :cond_42

    sub-float p0, p1, p2

    div-float/2addr p0, v5

    cmpg-float p1, p1, p2

    if-gez p1, :cond_40

    move v6, v7

    :cond_40
    add-float/2addr p0, v6

    goto :goto_50

    :cond_42
    cmpl-float v0, v0, p1

    if-nez v0, :cond_4b

    sub-float/2addr p2, p0

    div-float/2addr p2, v5

    add-float p0, p2, v3

    goto :goto_50

    :cond_4b
    sub-float/2addr p0, p1

    div-float/2addr p0, v5

    const/high16 p1, 0x40800000    # 4.0f

    add-float/2addr p0, p1

    :goto_50
    div-float v6, p0, v7

    :goto_52
    const/4 p0, 0x3

    .line 1700
    new-array p0, p0, [F

    const/4 p1, 0x0

    aput v6, p0, p1

    const/4 p1, 0x1

    aput v1, p0, p1

    const/4 p1, 0x2

    aput v4, p0, p1

    return-object p0
.end method

.method private static sSessionStartWall()J
    .registers 5

    .line 1285
    sget-wide v0, Laurabuyfix/PrivateRadio;->sSessionStartTs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_9

    move-wide v0, v2

    :cond_9
    return-wide v0
.end method

.method private static safeA(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    .registers 2

    .line 547
    iget-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object p0, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    goto :goto_9

    :cond_7
    const-string p0, ""

    :goto_9
    return-object p0
.end method

.method private static safeQ(Laurabuyfix/PrivateRadio$SongRef;)Ljava/lang/String;
    .registers 2

    .line 546
    iget-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object p0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    goto :goto_9

    :cond_7
    const-string p0, ""

    :goto_9
    return-object p0
.end method

.method private static scheduleStartTimeout(JJ)V
    .registers 5

    .line 266
    invoke-static {}, Laurabuyfix/PrivateRadio;->ensureMain()V

    .line 267
    invoke-static {}, Laurabuyfix/PrivateRadio;->cancelStartTimeout()V

    .line 268
    new-instance v0, Laurabuyfix/PrivateRadio$7;

    invoke-direct {v0, p0, p1}, Laurabuyfix/PrivateRadio$7;-><init>(J)V

    .line 281
    sput-object v0, Laurabuyfix/PrivateRadio;->sTimeoutRunnable:Ljava/lang/Runnable;

    .line 282
    sget-object p0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    invoke-virtual {p0, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static scoreOf(Laurabuyfix/PrivateRadio$SongRef;)D
    .registers 10

    .line 642
    iget-object v0, p0, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/PrivateRadio;->artistPenalty(Ljava/lang/String;)I

    move-result v0

    .line 643
    iget-object p0, p0, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/PrivateRadio;->tagPenalty(Ljava/lang/String;)I

    move-result p0

    .line 644
    sget-object v1, Laurabuyfix/PrivateRadio;->RND:Ljava/util/Random;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v1, v3

    int-to-double v3, v0

    const-wide/high16 v5, 0x4028000000000000L    # 12.0

    mul-double/2addr v3, v5

    int-to-double v5, p0

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    mul-double/2addr v5, v7

    add-double/2addr v3, v5

    add-double/2addr v3, v1

    return-wide v3
.end method

.method private static songRefFromNk6(Ljava/lang/Object;Ljava/lang/String;)Laurabuyfix/PrivateRadio$SongRef;
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 724
    :cond_4
    :try_start_4
    invoke-static {}, Laurabuyfix/PrivateRadio;->initFlMethods()V

    .line 725
    new-instance v1, Laurabuyfix/PrivateRadio$SongRef;

    invoke-direct {v1, v0}, Laurabuyfix/PrivateRadio$SongRef;-><init>(Laurabuyfix/PrivateRadio$1;)V

    .line 726
    sget-object v2, Laurabuyfix/PrivateRadio;->sFlTitle:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 727
    sget-object v3, Laurabuyfix/PrivateRadio;->sFlArtist:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 728
    sget-object v4, Laurabuyfix/PrivateRadio;->sFlArt:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 729
    sget-object v5, Laurabuyfix/PrivateRadio;->sFlTag:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 730
    instance-of v6, v2, Ljava/lang/String;
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_79

    const-string v7, ""

    if-eqz v6, :cond_3d

    :try_start_3a
    check-cast v2, Ljava/lang/String;

    goto :goto_3e

    :cond_3d
    move-object v2, v7

    :goto_3e
    iput-object v2, v1, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    .line 731
    instance-of v2, v3, Ljava/lang/String;

    if-eqz v2, :cond_47

    check-cast v3, Ljava/lang/String;

    goto :goto_48

    :cond_47
    move-object v3, v7

    :goto_48
    iput-object v3, v1, Laurabuyfix/PrivateRadio$SongRef;->artist:Ljava/lang/String;

    .line 732
    instance-of v2, v4, Ljava/lang/String;

    if-eqz v2, :cond_51

    check-cast v4, Ljava/lang/String;

    goto :goto_52

    :cond_51
    move-object v4, v7

    :goto_52
    iput-object v4, v1, Laurabuyfix/PrivateRadio$SongRef;->art:Ljava/lang/String;

    .line 733
    instance-of v2, v5, Ljava/lang/String;

    if-eqz v2, :cond_5b

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    .line 734
    :cond_5b
    const-string v2, "qq"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_73

    const-string v2, "kugou"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_73

    const-string v2, "netease"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_74

    :cond_73
    move-object p1, v7

    :cond_74
    iput-object p1, v1, Laurabuyfix/PrivateRadio$SongRef;->source:Ljava/lang/String;

    .line 735
    iput-object p0, v1, Laurabuyfix/PrivateRadio$SongRef;->nk6:Ljava/lang/Object;
    :try_end_78
    .catchall {:try_start_3a .. :try_end_78} :catchall_79

    return-object v1

    :catchall_79
    return-object v0
.end method

.method private static sq5Q()Ljava/lang/reflect/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 823
    sget-object v0, Laurabuyfix/PrivateRadio;->sQqQ:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1a

    invoke-static {}, Laurabuyfix/PrivateRadio;->qqApi()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/json/JSONArray;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "q"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/PrivateRadio;->sQqQ:Ljava/lang/reflect/Method;

    .line 824
    :cond_1a
    sget-object v0, Laurabuyfix/PrivateRadio;->sQqQ:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public static startOrToggle()V
    .registers 5

    .line 216
    sget-boolean v0, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v0, :cond_1f

    .line 217
    invoke-static {}, Laurabuyfix/PrivateRadio;->togglePlayPause()V

    .line 218
    new-instance v0, Laurabuyfix/PrivateRadio$4;

    invoke-direct {v0}, Laurabuyfix/PrivateRadio$4;-><init>()V

    invoke-static {v0}, Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V

    .line 219
    invoke-static {}, Laurabuyfix/PrivateRadio;->ensureMain()V

    .line 220
    sget-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/PrivateRadio$5;

    invoke-direct {v1}, Laurabuyfix/PrivateRadio$5;-><init>()V

    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 224
    :cond_1f
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :try_start_22
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sBusy:Z

    if-nez v1, :cond_49

    sget-boolean v1, Laurabuyfix/PrivateRadio;->sActive:Z

    if-eqz v1, :cond_2b

    goto :goto_49

    :cond_2b
    const/4 v1, 0x1

    .line 226
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sBusy:Z

    .line 227
    sget-wide v1, Laurabuyfix/PrivateRadio;->sStartReqId:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Laurabuyfix/PrivateRadio;->sStartReqId:J

    .line 228
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_4b

    const-wide/16 v3, 0x1f40

    .line 229
    invoke-static {v1, v2, v3, v4}, Laurabuyfix/PrivateRadio;->scheduleStartTimeout(JJ)V

    .line 230
    invoke-static {}, Laurabuyfix/PrivateRadio;->pushCardState()V

    .line 231
    sget-object v0, Laurabuyfix/PrivateRadio;->sOrchPool:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Laurabuyfix/PrivateRadio$6;

    invoke-direct {v3, v1, v2}, Laurabuyfix/PrivateRadio$6;-><init>(J)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 225
    :cond_49
    :goto_49
    :try_start_49
    monitor-exit v0

    return-void

    :catchall_4b
    move-exception v1

    .line 228
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_4b

    throw v1
.end method

.method private static startPollerIfNeeded()V
    .registers 4

    .line 1204
    sget-object v0, Laurabuyfix/PrivateRadio;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1205
    :try_start_3
    sget-boolean v1, Laurabuyfix/PrivateRadio;->sPollerStarted:Z

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 1206
    sput-boolean v1, Laurabuyfix/PrivateRadio;->sPollerStarted:Z

    .line 1207
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_1d

    .line 1208
    invoke-static {}, Laurabuyfix/PrivateRadio;->ensureMain()V

    .line 1209
    sget-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/PrivateRadio$19;

    invoke-direct {v1}, Laurabuyfix/PrivateRadio$19;-><init>()V

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_1d
    move-exception v1

    .line 1207
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method private static strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1470
    const-string v0, ""

    :try_start_2
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_11

    check-cast p0, Ljava/lang/String;
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_11

    move-object v0, p0

    :catchall_11
    :cond_11
    return-object v0
.end method

.method public static swipeTrack(I)V
    .registers 6

    .line 344
    sget-boolean v0, Laurabuyfix/PrivateRadio;->sActive:Z

    if-nez v0, :cond_5

    return-void

    .line 346
    :cond_5
    :try_start_5
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_c

    return-void

    .line 348
    :cond_c
    invoke-static {}, Laurabuyfix/PrivateRadio;->queueTracks()Ljava/util/List;

    move-result-object v1

    .line 349
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->playerIndex(Ljava/lang/Object;Ljava/util/List;)I

    move-result v2

    .line 350
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->playerCount(Ljava/lang/Object;Ljava/util/List;)I

    move-result v1

    if-gez p0, :cond_1d

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_1d
    add-int/lit8 v2, v2, -0x1

    :goto_1f
    const/4 p0, 0x0

    if-gez v2, :cond_23

    move v2, p0

    :cond_23
    if-lt v2, v1, :cond_2b

    add-int/lit8 v1, v1, -0x1

    .line 353
    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 354
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "q"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 355
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->playerPlay(Ljava/lang/Object;)V
    :try_end_51
    .catchall {:try_start_5 .. :try_end_51} :catchall_51

    :catchall_51
    return-void
.end method

.method private static tagOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_9

    .line 649
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_b

    :cond_9
    const-string p0, ""

    .line 650
    :goto_b
    const-string v0, "live"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "\u73b0\u573a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "\u6f14\u5531\u4f1a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_5b

    .line 651
    :cond_24
    const-string v0, "remix"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    return-object v0

    .line 652
    :cond_2d
    const-string v0, "dj"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_36

    return-object v0

    .line 653
    :cond_36
    const-string v0, "acoustic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "\u4e0d\u63d2\u7535"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_47

    goto :goto_5b

    .line 654
    :cond_47
    const-string v0, "cover"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "\u7ffb\u5531"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_58

    goto :goto_5b

    .line 655
    :cond_58
    const-string p0, "pop"

    return-object p0

    :cond_5b
    :goto_5b
    return-object v0
.end method

.method private static tagPenalty(Ljava/lang/String;)I
    .registers 2

    .line 1352
    invoke-static {}, Laurabuyfix/PrivateRadio;->loadPenIfNeeded()V

    .line 1353
    sget-object v0, Laurabuyfix/PrivateRadio;->sTagPen:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_12

    .line 1354
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static toast(Ljava/lang/String;)V
    .registers 2

    .line 157
    :try_start_0
    new-instance v0, Laurabuyfix/PrivateRadio$3;

    invoke-direct {v0, p0}, Laurabuyfix/PrivateRadio$3;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Laurabuyfix/PrivateRadio;->ui(Ljava/lang/Runnable;)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_8

    :catchall_8
    return-void
.end method

.method private static togglePlayPause()V
    .registers 2

    .line 363
    :try_start_0
    invoke-static {}, Laurabuyfix/PrivateRadio;->playerController()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 365
    :cond_7
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->isPlayingNow(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 366
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->playerPause(Ljava/lang/Object;)V

    goto :goto_14

    :cond_11
    invoke-static {v0}, Laurabuyfix/PrivateRadio;->playerPlay(Ljava/lang/Object;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_14

    :catchall_14
    :goto_14
    return-void
.end method

.method private static trackInfoFromObj(Ljava/lang/Object;)Laurabuyfix/PrivateRadio$TrackInfo;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1447
    :cond_4
    new-instance v1, Laurabuyfix/PrivateRadio$TrackInfo;

    invoke-direct {v1, v0}, Laurabuyfix/PrivateRadio$TrackInfo;-><init>(Laurabuyfix/PrivateRadio$1;)V

    .line 1449
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1450
    const-string v2, "id"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->id:Ljava/lang/String;

    .line 1451
    const-string v2, "mid"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->mid:Ljava/lang/String;

    .line 1452
    const-string v2, "title"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->title:Ljava/lang/String;

    .line 1453
    const-string v2, "artist"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->artist:Ljava/lang/String;

    .line 1454
    const-string v2, "sourceId"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->strField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->sourceId:Ljava/lang/String;

    .line 1455
    const-string v2, "key"

    invoke-static {v0, v2}, Laurabuyfix/PrivateRadio;->fieldOrNull(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4b

    .line 1456
    check-cast v2, Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_4b

    check-cast v2, Ljava/lang/String;

    iput-object v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->key:Ljava/lang/String;

    .line 1457
    :cond_4b
    const-string v2, "durationMs"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->dur:J

    .line 1458
    const-string v2, "positionMs"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->pos:J

    .line 1459
    const-string v2, "playing"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->boolField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->playing:Z

    .line 1460
    const-string v2, "index"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Laurabuyfix/PrivateRadio$TrackInfo;->index:I

    .line 1461
    const-string v2, "count"

    invoke-static {v0, p0, v2}, Laurabuyfix/PrivateRadio;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    iput p0, v1, Laurabuyfix/PrivateRadio$TrackInfo;->count:I
    :try_end_73
    .catchall {:try_start_9 .. :try_end_73} :catchall_73

    :catchall_73
    return-object v1
.end method

.method private static ui(Ljava/lang/Runnable;)V
    .registers 2

    .line 144
    invoke-static {}, Laurabuyfix/PrivateRadio;->ensureMain()V

    .line 145
    sget-object v0, Laurabuyfix/PrivateRadio;->sMain:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static updateDiscColorForNowPlaying(Laurabuyfix/PrivateRadio$TrackInfo;Z)V
    .registers 2

    .line 1529
    invoke-static {}, Laurabuyfix/PrivateRadio;->probeCurrentArtwork()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1e

    .line 1530
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1e

    .line 1531
    sget-object p1, Laurabuyfix/PrivateRadio;->sLastSeenArt:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    .line 1532
    sput-object p0, Laurabuyfix/PrivateRadio;->sLastSeenArt:Ljava/lang/String;

    .line 1533
    invoke-static {p0}, Laurabuyfix/PrivateRadio;->computeSeedColorAsync(Ljava/lang/String;)V

    goto :goto_3d

    .line 1535
    :cond_1e
    sget-object p0, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    if-eqz p0, :cond_26

    sget-boolean p0, Laurabuyfix/PrivateRadio;->sActive:Z

    if-nez p0, :cond_3d

    .line 1537
    :cond_26
    const-string p0, ""

    sput-object p0, Laurabuyfix/PrivateRadio;->sLastSeenArt:Ljava/lang/String;

    .line 1538
    sget-object p0, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    const p1, -0x276596

    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, p1, :cond_3d

    .line 1539
    :cond_37
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sput-object p0, Laurabuyfix/PrivateRadio;->sSeedColor:Ljava/lang/Integer;

    :cond_3d
    :goto_3d
    return-void
.end method

.method private static warmSongCache(Ljava/lang/Object;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1094
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "p4"

    const-class v2, Ljava/lang/Iterable;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1095
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_17

    :catchall_17
    return-void
.end method

.method private static wrapNk6Collection(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Laurabuyfix/PrivateRadio$SongRef;",
            ">;"
        }
    .end annotation

    .line 741
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 742
    instance-of v1, p0, Ljava/util/Collection;

    if-nez v1, :cond_a

    return-object v0

    .line 743
    :cond_a
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_10
    :cond_10
    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3e

    .line 746
    :try_start_1c
    const-string v2, "nk6"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 747
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "c"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 748
    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3e

    move-object v1, v2

    .line 751
    :cond_3e
    invoke-static {v1, p1}, Laurabuyfix/PrivateRadio;->songRefFromNk6(Ljava/lang/Object;Ljava/lang/String;)Laurabuyfix/PrivateRadio$SongRef;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 752
    iget-object v2, v1, Laurabuyfix/PrivateRadio$SongRef;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_10

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4f
    .catchall {:try_start_1c .. :try_end_4f} :catchall_10

    goto :goto_10

    :cond_50
    return-object v0
.end method
