.class public final Laurabuyfix/ArtistAlbumFx;
.super Ljava/lang/Object;
.source "ArtistAlbumFx.java"


# static fields
.field private static final GENRE_NONE:Ljava/lang/String; = "#NONE#"

.field public static final K_ALBUM_COPY:Ljava/lang/String; = "album_copy"

.field public static final K_ALBUM_DATE:Ljava/lang/String; = "album_date"

.field public static final K_ALBUM_DURATION:Ljava/lang/String; = "album_duration"

.field public static final K_ALBUM_GENRE:Ljava/lang/String; = "album_genre"

.field public static final K_ALBUM_LABEL:Ljava/lang/String; = "album_label"

.field public static final K_ARTIST_BIO:Ljava/lang/String; = "artist_bio"

.field public static final K_ARTIST_COUNT:Ljava/lang/String; = "artist_count"

.field public static final K_ARTIST_GENRE:Ljava/lang/String; = "artist_genre"

.field public static final K_ARTIST_REGION:Ljava/lang/String; = "artist_region"

.field public static final K_ARTIST_YEAR:Ljava/lang/String; = "artist_year"

.field public static final K_PH_MODE:Ljava/lang/String; = "ph_mode"

.field private static final PREF_FILE:Ljava/lang/String; = "aura_artist_album_fx"

.field private static final TAG:Ljava/lang/String; = "AuraArtistAlbumFx"

.field private static mAn2f:Ljava/lang/reflect/Method;

.field private static mBh6i:Ljava/lang/reflect/Method;

.field private static mComposerK:Ljava/lang/reflect/Method;

.field private static mDk2u:Ljava/lang/reflect/Method;

.field private static mKmM:Ljava/lang/reflect/Method;

.field private static mN74A0:Ljava/lang/reflect/Method;

.field private static mNm2b:Ljava/lang/reflect/Method;

.field private static mRm2e0:Ljava/lang/reflect/Method;

.field private static volatile sAlbumCopyright:Ljava/lang/String;

.field private static volatile sAlbumSongs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sAlbumTitle:Ljava/lang/String;

.field private static volatile sArtistName:Ljava/lang/String;

.field private static volatile sArtistSongs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final sBigDepth:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final sBigLabel:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sContentScale:Ljava/lang/Object;

.field private static volatile sCtx:Landroid/content/Context;

.field private static final sGenreCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sGenreExecutor:Ljava/util/concurrent/ExecutorService;

.field private static final sGenreLoading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sGenreTickState:Ljava/lang/Object;

.field private static sHf4b:Ljava/lang/Object;

.field private static sInit:Z

.field private static sLocalContext:Ljava/lang/Object;

.field private static volatile sLogoUrl:Ljava/lang/String;

.field private static final sPathCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPrefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;

    .line 52
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 55
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;

    .line 56
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumSongs:Ljava/util/List;

    .line 57
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    .line 58
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumTitle:Ljava/lang/String;

    .line 59
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sLogoUrl:Ljava/lang/String;

    .line 60
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    .line 63
    new-instance v1, Laurabuyfix/ArtistAlbumFx$1;

    invoke-direct {v1}, Laurabuyfix/ArtistAlbumFx$1;-><init>()V

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sBigDepth:Ljava/lang/ThreadLocal;

    .line 69
    new-instance v1, Ljava/lang/ThreadLocal;

    invoke-direct {v1}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sBigLabel:Ljava/lang/ThreadLocal;

    .line 72
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sGenreCache:Ljava/util/Map;

    .line 73
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sGenreLoading:Ljava/util/Set;

    .line 74
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sPathCache:Ljava/util/Map;

    .line 75
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreExecutor:Ljava/util/concurrent/ExecutorService;

    .line 76
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreTickState:Ljava/lang/Object;

    .line 80
    const/4 v1, 0x0

    sput-boolean v1, Laurabuyfix/ArtistAlbumFx;->sInit:Z

    .line 81
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mRm2e0:Ljava/lang/reflect/Method;

    .line 82
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mKmM:Ljava/lang/reflect/Method;

    .line 83
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mBh6i:Ljava/lang/reflect/Method;

    .line 84
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mDk2u:Ljava/lang/reflect/Method;

    .line 85
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mAn2f:Ljava/lang/reflect/Method;

    .line 86
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mN74A0:Ljava/lang/reflect/Method;

    .line 87
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mNm2b:Ljava/lang/reflect/Method;

    .line 88
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mComposerK:Ljava/lang/reflect/Method;

    .line 89
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sHf4b:Ljava/lang/Object;

    .line 90
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sContentScale:Ljava/lang/Object;

    .line 91
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sLocalContext:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 35
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mKmM:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/reflect/Method;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mDk2u:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/reflect/Method;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mBh6i:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sHf4b:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-static {p0}, Laurabuyfix/ArtistAlbumFx;->readGenres(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600()Ljava/util/Map;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreCache:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Set;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreLoading:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/Object;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreTickState:Ljava/lang/Object;

    return-object v0
.end method

.method private static appContext()Landroid/content/Context;
    .locals 5

    .line 97
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;

    .line 98
    if-eqz v0, :cond_0

    return-object v0

    .line 100
    :cond_0
    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 101
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 102
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 103
    const/4 v2, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 104
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 105
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 106
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    :cond_1
    goto :goto_0

    .line 108
    :catchall_0
    move-exception v1

    .line 110
    :goto_0
    return-object v0
.end method

.method public static appendAlbumExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 537
    if-nez p0, :cond_0

    return-void

    .line 539
    :cond_0
    :try_start_0
    const-string v0, "yd2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_1

    return-void

    .line 542
    :cond_1
    nop

    .line 544
    :try_start_1
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 545
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureGenreState()V

    .line 546
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumSongs:Ljava/util/List;

    .line 549
    const-string v1, "album_genre"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 550
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "album:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Laurabuyfix/ArtistAlbumFx;->sAlbumTitle:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p1, :cond_2

    const-string v2, "c"

    invoke-static {p1, v2}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 551
    invoke-static {v0, p1}, Laurabuyfix/ArtistAlbumFx;->genreOf(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 552
    if-eqz p1, :cond_3

    const v0, 0x51a0211

    const-string v1, "\u66f2\u98ce"

    invoke-static {p0, v0, v1, p1}, Laurabuyfix/ArtistAlbumFx;->drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 556
    :cond_3
    goto :goto_1

    .line 554
    :catchall_0
    move-exception p0

    .line 555
    const-string p1, "AuraArtistAlbumFx"

    const-string v0, "appendAlbumExtraFields skipped"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 557
    :goto_1
    return-void

    .line 540
    :catchall_1
    move-exception p0

    .line 541
    return-void
.end method

.method public static appendArtistExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 501
    if-nez p1, :cond_0

    return-void

    .line 503
    :cond_0
    :try_start_0
    const-string v0, "yd2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_1

    return-void

    .line 506
    :cond_1
    nop

    .line 508
    :try_start_1
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 509
    const-string v0, "r"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 510
    const-string v1, "q"

    invoke-static {p0, v1}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 511
    invoke-static {v1}, Laurabuyfix/ArtistAlbumFx;->callSongsOfVm(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 512
    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;

    goto :goto_0

    .line 513
    :cond_2
    sget-object v1, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;

    .line 514
    :goto_0
    const-string v2, "b"

    invoke-static {v0, v2}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 515
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    const-string v2, "i"

    invoke-static {p0, v2}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 516
    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    .line 518
    :cond_5
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureGenreState()V

    .line 519
    const-string v2, "artist_region"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 520
    invoke-static {v0, p0}, Laurabuyfix/ArtistAlbumFx;->regionOf(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 521
    if-eqz p0, :cond_6

    const v2, 0x51a0111

    const-string v4, "\u5730\u533a"

    invoke-static {p1, v2, v4, p0}, Laurabuyfix/ArtistAlbumFx;->drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V

    .line 523
    :cond_6
    const-string p0, "artist_genre"

    invoke-static {p0, v3}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 524
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "artist:"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Laurabuyfix/ArtistAlbumFx;->genreOf(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 525
    if-eqz p0, :cond_7

    const v2, 0x51a0112

    const-string v4, "\u98ce\u683c"

    invoke-static {p1, v2, v4, p0}, Laurabuyfix/ArtistAlbumFx;->drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V

    .line 527
    :cond_7
    const-string p0, "artist_year"

    invoke-static {p0, v3}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 528
    invoke-static {v0, v1}, Laurabuyfix/ArtistAlbumFx;->yearOf(Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 529
    if-eqz p0, :cond_8

    const v0, 0x51a0113

    const-string v1, "\u51fa\u9053\u5e74\u4efd"

    invoke-static {p1, v0, v1, p0}, Laurabuyfix/ArtistAlbumFx;->drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 533
    :cond_8
    goto :goto_1

    .line 531
    :catchall_0
    move-exception p0

    .line 532
    const-string p1, "AuraArtistAlbumFx"

    const-string v0, "appendArtistExtraFields skipped"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 534
    :goto_1
    return-void

    .line 504
    :catchall_1
    move-exception p0

    .line 505
    return-void
.end method

.method private static callAn2(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V
    .locals 5

    .line 822
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 823
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mAn2f:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 824
    const/4 v1, 0x0

    const/16 v2, 0x14

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const/4 v3, 0x2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x4

    aput-object p6, v2, v3

    const/4 v3, 0x5

    aput-object p7, v2, v3

    const/4 v3, 0x6

    aput-object p8, v2, v3

    const/4 v3, 0x7

    .line 825
    invoke-static {p9, p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0x8

    aput-object p11, v2, v3

    const/16 v3, 0x9

    invoke-static/range {p12 .. p13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0xa

    invoke-static/range {p14 .. p14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0xb

    .line 826
    invoke-static/range {p15 .. p15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0xc

    invoke-static/range {p16 .. p16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0xd

    invoke-static/range {p17 .. p17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0xe

    aput-object p18, v2, v3

    const/16 v3, 0xf

    aput-object p19, v2, v3

    const/16 v3, 0x10

    aput-object p20, v2, v3

    const/16 v3, 0x11

    .line 827
    invoke-static/range {p21 .. p21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0x12

    invoke-static/range {p22 .. p22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0x13

    invoke-static/range {p23 .. p23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 824
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 831
    :cond_0
    goto :goto_0

    .line 829
    :catchall_0
    move-exception v0

    .line 830
    const-string v1, "AuraArtistAlbumFx"

    const-string v2, "an2.f fallback failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 832
    :goto_0
    return-void
.end method

.method private static callSongsOfVm(Ljava/lang/Object;)Ljava/util/List;
    .locals 5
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

    .line 368
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 370
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "j"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 371
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 372
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 373
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_1
    return-object v0

    .line 374
    :catchall_0
    move-exception p0

    .line 375
    return-object v0
.end method

.method private static cleanGenre(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 773
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 774
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 775
    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    const-string v1, "]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 776
    :cond_1
    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_2
    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 777
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 779
    :cond_4
    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 780
    if-lez v1, :cond_5

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 781
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1e

    if-le v1, v2, :cond_6

    goto :goto_0

    .line 782
    :cond_6
    return-object p0

    .line 781
    :cond_7
    :goto_0
    return-object v0
.end method

.method private static contextFromComposer(Ljava/lang/Object;)Landroid/content/Context;
    .locals 4

    .line 114
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object p0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;

    return-object p0

    .line 116
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 117
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mComposerK:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    sget-object v1, Laurabuyfix/ArtistAlbumFx;->sLocalContext:Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 118
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 119
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 120
    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;

    .line 121
    sget-object p0, Laurabuyfix/ArtistAlbumFx;->sCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 125
    :cond_1
    goto :goto_0

    .line 124
    :catchall_0
    move-exception p0

    .line 126
    :goto_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->appContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private static drawStatRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 482
    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 483
    :cond_0
    nop

    .line 484
    new-instance v0, Laurabuyfix/ArtistAlbumFx$2;

    invoke-direct {v0, p0, p2, p3}, Laurabuyfix/ArtistAlbumFx$2;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    .line 498
    return-void

    .line 482
    :cond_1
    :goto_0
    return-void
.end method

.method private static durationText(Ljava/util/List;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 464
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 465
    :cond_0
    nop

    .line 466
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_2

    .line 467
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "g"

    invoke-static {v6, v7}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 468
    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_1

    .line 469
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 470
    cmp-long v8, v6, v2

    if-lez v8, :cond_1

    const-wide/32 v8, 0x5265c00

    cmp-long v8, v6, v8

    if-gez v8, :cond_1

    add-long/2addr v4, v6

    .line 466
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 473
    :cond_2
    const-wide/16 v6, 0x3e8

    cmp-long p0, v4, v6

    if-gez p0, :cond_3

    return-object v0

    .line 474
    :cond_3
    const-wide/32 v0, 0xea60

    div-long/2addr v4, v0

    .line 475
    const-wide/16 v0, 0x3c

    div-long v6, v4, v0

    .line 476
    rem-long v0, v4, v0

    .line 477
    cmp-long p0, v6, v2

    const-string v8, " \u5206\u949f"

    if-lez p0, :cond_5

    cmp-long p0, v0, v2

    if-lez p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " \u5c0f\u65f6 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_1

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5c0f\u65f6"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 478
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 464
    :cond_6
    :goto_2
    return-object v0
.end method

.method private static ensureGenreState()V
    .locals 1

    .line 408
    :try_start_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreTickState:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 409
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreTickState:Ljava/lang/Object;

    .line 412
    :cond_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sGenreTickState:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 414
    goto :goto_0

    .line 413
    :catchall_0
    move-exception v0

    .line 415
    :goto_0
    return-void
.end method

.method private static declared-synchronized ensureInit()V
    .locals 17

    const-class v1, Laurabuyfix/ArtistAlbumFx;

    monitor-enter v1

    .line 183
    :try_start_0
    sget-boolean v0, Laurabuyfix/ArtistAlbumFx;->sInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    .line 185
    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_1
    const-string v0, "rm2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 186
    const-string v5, "e0"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v4

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mRm2e0:Ljava/lang/reflect/Method;

    .line 187
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 189
    goto :goto_0

    .line 188
    :catchall_0
    move-exception v0

    .line 191
    :goto_0
    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x6

    :try_start_2
    const-string v0, "km0"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 192
    const-string v9, "m"

    new-array v10, v8, [Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    aput-object v11, v10, v3

    const-class v11, Ljava/lang/String;

    aput-object v11, v10, v4

    const-string v11, "kf4"

    invoke-static {v11}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    aput-object v11, v10, v2

    const-string v11, "yd2"

    .line 193
    invoke-static {v11}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    aput-object v11, v10, v7

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v6

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v5

    .line 192
    invoke-virtual {v0, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mKmM:Ljava/lang/reflect/Method;

    .line 194
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 196
    goto :goto_1

    .line 195
    :catchall_1
    move-exception v0

    .line 198
    :goto_1
    const/4 v9, 0x0

    :try_start_3
    const-string v0, "kf4"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 199
    const-string v10, "bh6"

    invoke-static {v10}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const-string v11, "i"

    new-array v12, v2, [Ljava/lang/Class;

    aput-object v0, v12, v3

    sget-object v13, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v4

    invoke-virtual {v10, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    sput-object v10, Laurabuyfix/ArtistAlbumFx;->mBh6i:Ljava/lang/reflect/Method;

    .line 200
    invoke-virtual {v10, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 201
    const-string v10, "dk2"

    invoke-static {v10}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const-string v11, "u"

    new-array v12, v2, [Ljava/lang/Class;

    const-string v13, "yd2"

    invoke-static {v13}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    aput-object v13, v12, v3

    aput-object v0, v12, v4

    invoke-virtual {v10, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mDk2u:Ljava/lang/reflect/Method;

    .line 202
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 203
    const-string v0, "hf4"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v10, "b"

    invoke-virtual {v0, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sHf4b:Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 205
    goto :goto_2

    .line 204
    :catchall_2
    move-exception v0

    .line 207
    :goto_2
    const/16 v10, 0x8

    const/4 v11, 0x7

    const/16 v12, 0x9

    :try_start_4
    const-string v0, "an2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v13, "f"

    const/16 v14, 0x14

    new-array v14, v14, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v14, v3

    const-string v15, "kf4"

    .line 208
    invoke-static {v15}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v14, v4

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v2

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v7

    const-string v15, "wa2"

    .line 209
    invoke-static {v15}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v14, v6

    const-string v15, "ya2"

    invoke-static {v15}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v14, v5

    const-string v15, "ia2"

    invoke-static {v15}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v14, v8

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v11

    const-string v15, "ez6"

    .line 210
    invoke-static {v15}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v14, v10

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v12

    const/16 v15, 0xa

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0xb

    sget-object v16, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0xc

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0xd

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0xe

    const-string v16, "nc2"

    .line 211
    invoke-static/range {v16 .. v16}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v16

    aput-object v16, v14, v15

    const/16 v15, 0xf

    const-string v16, "v27"

    invoke-static/range {v16 .. v16}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v16

    aput-object v16, v14, v15

    const/16 v15, 0x10

    const-string v16, "yd2"

    .line 212
    invoke-static/range {v16 .. v16}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v16

    aput-object v16, v14, v15

    const/16 v15, 0x11

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0x12

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    const/16 v15, 0x13

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v16, v14, v15

    .line 207
    invoke-virtual {v0, v13, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mAn2f:Ljava/lang/reflect/Method;

    .line 213
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 215
    goto :goto_3

    .line 214
    :catchall_3
    move-exception v0

    .line 217
    :goto_3
    :try_start_5
    const-string v0, "n74"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v13, "A0"

    new-array v14, v4, [Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v3

    invoke-virtual {v0, v13, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mN74A0:Ljava/lang/reflect/Method;

    .line 218
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 220
    goto :goto_4

    .line 219
    :catchall_4
    move-exception v0

    .line 222
    :goto_4
    :try_start_6
    const-string v0, "nm2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v13, "b"

    new-array v12, v12, [Ljava/lang/Class;

    const-class v14, Ljava/lang/Object;

    aput-object v14, v12, v3

    const-class v14, Ljava/lang/String;

    aput-object v14, v12, v4

    const-string v14, "kf4"

    .line 223
    invoke-static {v14}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v12, v2

    const-string v2, "nc2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v12, v7

    const-string v2, "nc2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v12, v6

    const-string v2, "z71"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v12, v5

    const-string v2, "yd2"

    .line 224
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v12, v8

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v12, v11

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v12, v10

    .line 222
    invoke-virtual {v0, v13, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mNm2b:Ljava/lang/reflect/Method;

    .line 225
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 226
    const-string v0, "y71"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "c"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sContentScale:Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 228
    goto :goto_5

    .line 227
    :catchall_5
    move-exception v0

    .line 230
    :goto_5
    :try_start_7
    const-string v0, "yd2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "k"

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "so5"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-virtual {v0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->mComposerK:Ljava/lang/reflect/Method;

    .line 231
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 232
    const-string v0, "e9"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "b"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sLocalContext:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 234
    goto :goto_6

    .line 233
    :catchall_6
    move-exception v0

    .line 235
    :goto_6
    :try_start_8
    sput-boolean v4, Laurabuyfix/ArtistAlbumFx;->sInit:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 236
    monitor-exit v1

    return-void

    .line 182
    :catchall_7
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static enterBigCover(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    .line 789
    :try_start_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sBigDepth:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 790
    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 791
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sBigLabel:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 792
    :cond_0
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->contextFromComposer(Ljava/lang/Object;)Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 794
    goto :goto_0

    .line 793
    :catchall_0
    move-exception p0

    .line 795
    :goto_0
    return-void
.end method

.method public static filterReleaseLine1(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 7

    .line 567
    const-string v0, ", "

    :try_start_0
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->noteRk0Context(Ljava/lang/Object;)V

    .line 568
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 569
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    .line 570
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 571
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 572
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 573
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 574
    :cond_0
    invoke-static {v4}, Laurabuyfix/ArtistAlbumFx;->isDurationPart(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 575
    const-string v5, "album_duration"

    invoke-static {v5, v6}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 577
    :cond_1
    const-string v5, "album_date"

    invoke-static {v5, v6}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 571
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 580
    :cond_3
    nop

    .line 583
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 584
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 585
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 586
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    :cond_5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 588
    goto :goto_2

    .line 589
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 581
    :cond_7
    return-object p0

    .line 590
    :catchall_0
    move-exception p1

    .line 591
    return-object p0
.end method

.method public static filterReleaseLine2(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 597
    :try_start_0
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->noteRk0Context(Ljava/lang/Object;)V

    .line 598
    const-string v0, "l"

    invoke-static {p1, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 599
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    .line 600
    :cond_1
    const-string v1, "album_copy"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 601
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 602
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xb4

    if-gt v1, v3, :cond_2

    return-object v0

    .line 604
    :cond_2
    const-string v0, "i"

    invoke-static {p1, v0}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 605
    const-string v0, "d"

    invoke-static {p1, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 606
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 610
    :cond_3
    const-string v1, "album_label"

    invoke-static {v1, v2}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 611
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "record_label"

    const-string v2, "\u53d1\u884c\u516c\u53f8"

    invoke-static {v1, v2}, Laurabuyfix/ArtistAlbumFx;->loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 613
    :cond_4
    return-object v0

    .line 608
    :cond_5
    :goto_0
    return-object v0

    .line 614
    :catchall_0
    move-exception p1

    .line 615
    return-object p0
.end method

.method private static findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 239
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 240
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 241
    :goto_0
    if-eqz v1, :cond_1

    .line 243
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 244
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 245
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 248
    :catchall_0
    move-exception p0

    .line 249
    return-object v0

    .line 246
    :catch_0
    move-exception v2

    .line 247
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    .line 250
    goto :goto_0

    .line 252
    :cond_1
    return-object v0
.end method

.method private static findLocalPath(Ljava/lang/Object;)Ljava/lang/String;
    .locals 8

    .line 622
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 623
    :cond_0
    sget-object v1, Laurabuyfix/ArtistAlbumFx;->sPathCache:Ljava/util/Map;

    monitor-enter v1

    .line 624
    :try_start_0
    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v1

    return-object p0

    .line 625
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 626
    nop

    .line 628
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 629
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 630
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, v1, v4

    .line 631
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eq v6, v7, :cond_2

    goto :goto_1

    .line 633
    :cond_2
    const/4 v6, 0x1

    :try_start_2
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 634
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 635
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_3

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 637
    :cond_3
    goto :goto_1

    .line 636
    :catchall_0
    move-exception v5

    .line 630
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 639
    :cond_4
    :try_start_3
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 640
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x4

    if-ge v4, v5, :cond_6

    goto :goto_2

    .line 641
    :cond_6
    const-string v4, "file://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 642
    :cond_7
    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 643
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 644
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 645
    nop

    .line 646
    move-object v0, v3

    goto :goto_3

    .line 649
    :cond_8
    goto :goto_2

    .line 650
    :cond_9
    :goto_3
    if-nez v0, :cond_e

    .line 651
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 652
    if-nez v2, :cond_a

    goto :goto_4

    .line 653
    :cond_a
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 654
    const-string v4, ".mp3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".flac"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".m4a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".wav"

    .line 655
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".ogg"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, ".ape"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    :cond_b
    const-string v3, "://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 656
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    :goto_5
    goto :goto_6

    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/emulated/0/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 657
    :goto_6
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 658
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_d

    .line 659
    nop

    .line 660
    move-object v0, v2

    goto :goto_7

    .line 663
    :cond_d
    goto :goto_4

    .line 666
    :cond_e
    :goto_7
    goto :goto_8

    .line 665
    :catchall_1
    move-exception v1

    .line 667
    :goto_8
    sget-object v2, Laurabuyfix/ArtistAlbumFx;->sPathCache:Ljava/util/Map;

    monitor-enter v2

    .line 668
    :try_start_4
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v3, 0x258

    if-le v1, v3, :cond_f

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 669
    :cond_f
    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    monitor-exit v2

    .line 671
    return-object v0

    .line 670
    :catchall_2
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    .line 625
    :catchall_3
    move-exception p0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method

.method private static firstLetter(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 835
    const-string v0, "A"

    if-nez p0, :cond_0

    return-object v0

    .line 836
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 838
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 839
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 840
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 841
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 843
    :cond_1
    const/16 v4, 0x2e80

    if-lt v3, v4, :cond_2

    const v4, 0x9fff

    if-gt v3, v4, :cond_2

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 838
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 845
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    const/4 v0, 0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    return-object v0
.end method

.method private static fontSp(I)J
    .locals 4

    .line 807
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 808
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mN74A0:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 809
    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 810
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 813
    :cond_0
    goto :goto_0

    .line 812
    :catchall_0
    move-exception p0

    .line 814
    :goto_0
    const-wide/16 v0, 0x700

    return-wide v0
.end method

.method private static genreOf(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 675
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 676
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 677
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xe

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 678
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x8

    if-ge v4, v5, :cond_2

    .line 679
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/ArtistAlbumFx;->findLocalPath(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 680
    if-eqz v4, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 678
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 682
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    return-object v0

    .line 683
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "#"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v1}, Ljava/util/List;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 684
    sget-object p1, Laurabuyfix/ArtistAlbumFx;->sGenreCache:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 685
    if-eqz p1, :cond_5

    const-string p0, "#NONE#"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    move-object v0, p1

    :goto_1
    return-object v0

    .line 687
    :cond_5
    sget-object p1, Laurabuyfix/ArtistAlbumFx;->sGenreLoading:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 689
    :try_start_0
    sget-object p1, Laurabuyfix/ArtistAlbumFx;->sGenreExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_6

    .line 690
    new-instance p1, Laurabuyfix/ArtistAlbumFx$3;

    invoke-direct {p1}, Laurabuyfix/ArtistAlbumFx$3;-><init>()V

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    sput-object p1, Laurabuyfix/ArtistAlbumFx;->sGenreExecutor:Ljava/util/concurrent/ExecutorService;

    .line 699
    :cond_6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 700
    sget-object v1, Laurabuyfix/ArtistAlbumFx;->sGenreExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Laurabuyfix/ArtistAlbumFx$4;

    invoke-direct {v2, p1, p0}, Laurabuyfix/ArtistAlbumFx$4;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 722
    goto :goto_2

    .line 720
    :catchall_0
    move-exception p1

    .line 721
    sget-object p1, Laurabuyfix/ArtistAlbumFx;->sGenreLoading:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 724
    :cond_7
    :goto_2
    return-object v0

    .line 675
    :cond_8
    :goto_3
    return-object v0
.end method

.method private static declared-synchronized getOrCreateSilhouette(Landroid/content/Context;I)Ljava/io/File;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-class v0, Laurabuyfix/ArtistAlbumFx;

    monitor-enter v0

    .line 903
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "aura_silhouette_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 904
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-wide/16 v4, 0x1f4

    cmp-long p0, v2, v4

    if-lez p0, :cond_0

    monitor-exit v0

    return-object v1

    .line 906
    :cond_0
    :try_start_1
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x258

    invoke-static {v2, v2, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 907
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 908
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 909
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 910
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 913
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 914
    const v4, 0xffffff

    and-int/2addr p1, v4

    const/high16 v4, 0x24000000

    or-int/2addr p1, v4

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 915
    const/high16 p1, 0x43840000    # 264.0f

    const/high16 v4, 0x43960000    # 300.0f

    invoke-virtual {v2, v4, v4, p1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 918
    const p1, 0x43580001    # 216.00002f

    const/high16 v5, 0x42a80000    # 84.0f

    invoke-virtual {v2, v4, p1, v5, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 921
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    .line 922
    const/high16 v4, 0x43040000    # 132.0f

    const/high16 v5, 0x43f00000    # 480.0f

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 923
    const/high16 v7, 0x43040000    # 132.0f

    const/high16 v8, 0x43c00000    # 384.0f

    const/high16 v9, 0x43520000    # 210.0f

    const/high16 v10, 0x43a80000    # 336.0f

    const/high16 v11, 0x43810000    # 258.0f

    const/high16 v12, 0x43a50000    # 330.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 924
    const/high16 v4, 0x43ab0000    # 342.0f

    const/high16 v5, 0x43a50000    # 330.0f

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 925
    const/high16 v7, 0x43c30000    # 390.0f

    const/high16 v8, 0x43a80000    # 336.0f

    const v9, 0x43e9ffff    # 467.99997f

    const/high16 v10, 0x43c00000    # 384.0f

    const v11, 0x43e9ffff    # 467.99997f

    const/high16 v12, 0x43f00000    # 480.0f

    move-object v6, p1

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 926
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 927
    invoke-virtual {v2, p1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 929
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 931
    :try_start_2
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p0, v2, v3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 932
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 935
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 937
    goto :goto_0

    .line 936
    :catchall_0
    move-exception p1

    .line 938
    :goto_0
    :try_start_4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 939
    nop

    .line 940
    monitor-exit v0

    return-object v1

    .line 934
    :catchall_1
    move-exception v1

    .line 935
    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 937
    goto :goto_1

    .line 936
    :catchall_2
    move-exception p1

    .line 938
    :goto_1
    :try_start_6
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 939
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 902
    :catchall_3
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getPhMode()I
    .locals 3

    .line 160
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 161
    if-eqz v1, :cond_0

    const-string v2, "ph_mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move v1, v0

    .line 162
    :goto_0
    if-ltz v1, :cond_2

    const/4 v2, 0x2

    if-le v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :cond_2
    :goto_1
    return v0

    .line 163
    :catchall_0
    move-exception v1

    .line 164
    return v0
.end method

.method public static getPref(Ljava/lang/String;Z)Z
    .locals 1

    .line 142
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 143
    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return p1

    .line 144
    :catchall_0
    move-exception p0

    .line 145
    return p1
.end method

.method public static hideStat(Ljava/lang/String;)Z
    .locals 12

    .line 282
    const-string v0, "albums"

    const-string v1, "song"

    const-string v2, "record_label"

    const-string v3, "release_time"

    const-string v4, "\u53d1\u884c\u516c\u53f8"

    const-string v5, "\u4e13\u8f91"

    const-string v6, "\u53d1\u884c\u65f6\u95f4"

    const-string v7, "\u6b4c\u66f2"

    const/4 v8, 0x0

    if-nez p0, :cond_0

    return v8

    .line 283
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 284
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 285
    const-string v10, "artist_count"

    const/4 v11, 0x1

    invoke-static {v10, v11}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_6

    .line 286
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, "\u6b4c\u66f2\u6570\u91cf"

    invoke-virtual {v10, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, "\u4e13\u8f91\u6570\u91cf"

    invoke-virtual {v10, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_1

    .line 289
    :cond_1
    invoke-static {v1, v7}, Laurabuyfix/ArtistAlbumFx;->loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static {v0, v5}, Laurabuyfix/ArtistAlbumFx;->loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 290
    :cond_2
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "songs"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "album"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 291
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "tracks"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 292
    :cond_3
    return v11

    .line 289
    :cond_4
    :goto_0
    return v11

    .line 287
    :cond_5
    :goto_1
    return v11

    .line 295
    :cond_6
    const-string v0, "album_date"

    invoke-static {v0, v11}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_a

    .line 296
    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "\u53d1\u884c\u65e5\u671f"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {v3, v6}, Laurabuyfix/ArtistAlbumFx;->loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2

    .line 299
    :cond_7
    const-string v0, "release time"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "release date"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 300
    :cond_8
    return v11

    .line 297
    :cond_9
    :goto_2
    return v11

    .line 303
    :cond_a
    const-string v0, "album_label"

    invoke-static {v0, v11}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 304
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "\u5531\u7247\u516c\u53f8"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v2, v4}, Laurabuyfix/ArtistAlbumFx;->loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_3

    .line 307
    :cond_b
    const-string p0, "record label"

    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, "record company"

    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_e

    .line 308
    :cond_c
    return v11

    .line 305
    :cond_d
    :goto_3
    return v11

    .line 313
    :cond_e
    nop

    .line 314
    return v8

    .line 311
    :catchall_0
    move-exception p0

    .line 312
    return v8
.end method

.method private static isDurationPart(Ljava/lang/String;)Z
    .locals 2

    .line 560
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 561
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 562
    const-string v1, "\u5206\u949f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u5c0f\u65f6"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "min"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "hr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static leaveBigCover()V
    .locals 3

    .line 799
    :try_start_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sBigDepth:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 800
    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 802
    goto :goto_0

    .line 801
    :catchall_0
    move-exception v0

    .line 803
    :goto_0
    return-void
.end method

.method private static listField(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 0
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

    .line 262
    invoke-static {p0, p1}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 263
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static loc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 268
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 269
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->mRm2e0:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 270
    const/4 v1, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    aput-object p1, v2, p0

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 271
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 274
    :cond_0
    goto :goto_0

    .line 273
    :catchall_0
    move-exception p0

    .line 275
    :goto_0
    return-object p1
.end method

.method private static looksLikeCopyright(Ljava/lang/String;)Z
    .locals 3

    .line 380
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 381
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 382
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb4

    if-le v1, v2, :cond_1

    goto :goto_1

    .line 383
    :cond_1
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 384
    :cond_2
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 385
    const/16 v2, 0xa9

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_3

    const/16 v2, 0x2117

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_3

    const-string v2, "\u7248\u6743"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 386
    const-string p0, "copyright"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "all rights"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v0, 0x1

    .line 385
    :cond_4
    return v0

    .line 383
    :cond_5
    :goto_0
    return v0

    .line 382
    :cond_6
    :goto_1
    return v0
.end method

.method private static noteRk0Context(Ljava/lang/Object;)V
    .locals 3

    .line 391
    :try_start_0
    const-string v0, "i"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 392
    const-string v1, "j"

    invoke-static {p0, v1}, Laurabuyfix/ArtistAlbumFx;->listField(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 393
    const-string v2, "l"

    invoke-static {p0, v2}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 394
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    sput-object v1, Laurabuyfix/ArtistAlbumFx;->sAlbumSongs:Ljava/util/List;

    .line 395
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "http"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 396
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    .line 398
    :cond_1
    const-string p0, "b"

    invoke-static {v0, p0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 399
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 400
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    :cond_2
    goto :goto_0

    .line 402
    :catchall_0
    move-exception p0

    .line 404
    :goto_0
    return-void
.end method

.method public static onAlbumPage(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 333
    :try_start_0
    const-string v0, "b"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumTitle:Ljava/lang/String;

    .line 335
    :cond_0
    const-string v0, "d"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->listField(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 336
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumSongs:Ljava/util/List;

    .line 337
    :cond_1
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->looksLikeCopyright(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    .line 338
    :cond_2
    invoke-static {p2}, Laurabuyfix/ArtistAlbumFx;->looksLikeCopyright(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    :cond_3
    goto :goto_0

    .line 339
    :catchall_0
    move-exception p0

    .line 341
    :goto_0
    return-void
.end method

.method public static onArtistPage(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 319
    :try_start_0
    const-string v0, "b"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 320
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    .line 321
    :cond_0
    const-string v0, "d"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->listField(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 322
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;

    .line 323
    :cond_1
    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 324
    :cond_2
    invoke-static {p1}, Laurabuyfix/ArtistAlbumFx;->callSongsOfVm(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 325
    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    :cond_3
    goto :goto_0

    .line 327
    :catchall_0
    move-exception p0

    .line 329
    :goto_0
    return-void
.end method

.method public static onCollectionPage(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    .line 345
    :try_start_0
    const-string v0, "a"

    invoke-static {p0, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 346
    const-string v1, "b"

    invoke-static {p0, v1}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 347
    if-eqz v0, :cond_1

    const-string v2, "artist:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "cloud:artist:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 348
    :goto_0
    const-string v2, "d"

    invoke-static {p0, v2}, Laurabuyfix/ArtistAlbumFx;->listField(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 349
    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    invoke-static {p4}, Laurabuyfix/ArtistAlbumFx;->callSongsOfVm(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 350
    :cond_3
    if-eqz v0, :cond_5

    .line 351
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    sput-object p4, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    .line 352
    :cond_4
    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_7

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sArtistSongs:Ljava/util/List;

    goto :goto_1

    .line 354
    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    sput-object p4, Laurabuyfix/ArtistAlbumFx;->sAlbumTitle:Ljava/lang/String;

    .line 355
    :cond_6
    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_7

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumSongs:Ljava/util/List;

    .line 357
    :cond_7
    :goto_1
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_8

    const-string p0, "/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_8

    .line 358
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sLogoUrl:Ljava/lang/String;

    .line 360
    :cond_8
    invoke-static {p3}, Laurabuyfix/ArtistAlbumFx;->looksLikeCopyright(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    .line 361
    :cond_9
    sget-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;

    if-nez p0, :cond_a

    invoke-static {p2}, Laurabuyfix/ArtistAlbumFx;->looksLikeCopyright(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ArtistAlbumFx;->sAlbumCopyright:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    :cond_a
    goto :goto_2

    .line 362
    :catchall_0
    move-exception p0

    .line 364
    :goto_2
    return-void
.end method

.method public static placeholderDraw(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V
    .locals 28

    .line 851
    nop

    .line 853
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sBigDepth:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v0, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 855
    :goto_0
    goto :goto_1

    .line 854
    :catchall_0
    move-exception v0

    move v0, v2

    .line 856
    :goto_1
    if-nez v0, :cond_1

    .line 857
    invoke-static/range {p0 .. p23}, Laurabuyfix/ArtistAlbumFx;->callAn2(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V

    .line 858
    return-void

    .line 861
    :cond_1
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sBigLabel:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 862
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    :cond_2
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    if-eqz v0, :cond_3

    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sArtistName:Ljava/lang/String;

    goto :goto_2

    :cond_3
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sAlbumTitle:Ljava/lang/String;

    .line 863
    :cond_4
    :goto_2
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->getPhMode()I

    move-result v3

    .line 865
    if-ne v3, v1, :cond_5

    .line 866
    invoke-static {v0}, Laurabuyfix/ArtistAlbumFx;->firstLetter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 868
    const/16 v0, 0x40

    invoke-static {v0}, Laurabuyfix/ArtistAlbumFx;->fontSp(I)J

    move-result-wide v8

    and-int/lit8 v25, p21, -0x3

    move-object/from16 v5, p1

    move-wide/from16 v6, p2

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    move-wide/from16 v13, p9

    move-object/from16 v15, p11

    move-wide/from16 v16, p12

    move/from16 v18, p14

    move/from16 v19, p15

    move/from16 v20, p16

    move/from16 v21, p17

    move-object/from16 v22, p18

    move-object/from16 v23, p19

    move-object/from16 v24, p20

    move/from16 v26, p22

    move/from16 v27, p23

    invoke-static/range {v4 .. v27}, Laurabuyfix/ArtistAlbumFx;->callAn2(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V

    .line 869
    return-void

    .line 872
    :cond_5
    const/16 v4, 0x9

    const/4 v5, 0x2

    if-ne v3, v5, :cond_9

    .line 874
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    const-string v0, "Artist"

    .line 875
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->codePointCount(II)I

    move-result v1

    const/16 v3, 0xa

    if-le v1, v3, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 876
    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->codePointCount(II)I

    move-result v1

    if-le v1, v3, :cond_8

    .line 877
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_5

    .line 876
    :cond_8
    move-object v1, v0

    .line 879
    :goto_5
    const/16 v0, 0x20

    invoke-static {v0}, Laurabuyfix/ArtistAlbumFx;->fontSp(I)J

    move-result-wide v5

    and-int/lit8 v22, p21, -0x3

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-wide/from16 v13, p12

    move/from16 v15, p14

    move/from16 v16, p15

    move/from16 v17, p16

    move/from16 v18, p17

    move-object/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    move/from16 v23, p22

    move/from16 v24, p23

    invoke-static/range {v1 .. v24}, Laurabuyfix/ArtistAlbumFx;->callAn2(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V

    .line 880
    return-void

    .line 885
    :cond_9
    :try_start_1
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->ensureInit()V

    .line 886
    invoke-static/range {p20 .. p20}, Laurabuyfix/ArtistAlbumFx;->contextFromComposer(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    .line 887
    if-eqz v3, :cond_b

    sget-object v6, Laurabuyfix/ArtistAlbumFx;->mNm2b:Ljava/lang/reflect/Method;

    if-eqz v6, :cond_b

    sget-object v6, Laurabuyfix/ArtistAlbumFx;->sHf4b:Ljava/lang/Object;

    if-eqz v6, :cond_b

    sget-object v6, Laurabuyfix/ArtistAlbumFx;->sContentScale:Ljava/lang/Object;

    if-eqz v6, :cond_b

    .line 891
    const v6, -0x47000001

    .line 892
    invoke-static {v3, v6}, Laurabuyfix/ArtistAlbumFx;->getOrCreateSilhouette(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v3

    .line 893
    sget-object v6, Laurabuyfix/ArtistAlbumFx;->mNm2b:Ljava/lang/reflect/Method;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    if-eqz v0, :cond_a

    goto :goto_6

    :cond_a
    const-string v0, "placeholder"

    :goto_6
    aput-object v0, v4, v1

    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sHf4b:Ljava/lang/Object;

    aput-object v0, v4, v5

    const/4 v0, 0x3

    const/4 v1, 0x0

    aput-object v1, v4, v0

    const/4 v0, 0x4

    aput-object v1, v4, v0

    const/4 v0, 0x5

    sget-object v3, Laurabuyfix/ArtistAlbumFx;->sContentScale:Ljava/lang/Object;

    aput-object v3, v4, v0

    const/4 v0, 0x6

    aput-object p20, v4, v0

    const/4 v0, 0x7

    .line 894
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v0

    const/16 v0, 0x8

    const/16 v2, 0x100

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v0

    .line 893
    invoke-virtual {v6, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 895
    return-void

    .line 888
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "context/loader unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 896
    :catchall_1
    move-exception v0

    .line 898
    invoke-static/range {p0 .. p23}, Laurabuyfix/ArtistAlbumFx;->callAn2(Ljava/lang/String;Ljava/lang/Object;JJLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;JIZIILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V

    .line 900
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 130
    sget-object v0, Laurabuyfix/ArtistAlbumFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 131
    if-eqz v0, :cond_0

    return-object v0

    .line 132
    :cond_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->appContext()Landroid/content/Context;

    move-result-object v1

    .line 133
    if-eqz v1, :cond_1

    .line 134
    const/4 v0, 0x0

    const-string v2, "aura_artist_album_fx"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 135
    sput-object v0, Laurabuyfix/ArtistAlbumFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 137
    :cond_1
    return-object v0
.end method

.method private static readGenres(Ljava/util/List;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 729
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "org.jaudiotagger.audio.AudioFileIO"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 730
    const-string v2, "read"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/io/File;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 731
    const-string v2, "org.jaudiotagger.tag.FieldKey"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 732
    const-string v4, "GENRE"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 733
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 734
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 735
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 737
    :try_start_1
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 738
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_0

    .line 739
    :cond_0
    new-array v8, v3, [Ljava/lang/Object;

    aput-object v9, v8, v6

    invoke-virtual {v1, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 740
    if-nez v8, :cond_1

    goto :goto_0

    .line 741
    :cond_1
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "getTag"

    new-array v11, v6, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 742
    invoke-virtual {v9, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 743
    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v9, v8, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 744
    if-nez v8, :cond_2

    goto :goto_0

    .line 745
    :cond_2
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "getFirst"

    new-array v11, v3, [Ljava/lang/Class;

    aput-object v2, v11, v6

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 746
    invoke-virtual {v9, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 747
    new-array v10, v3, [Ljava/lang/Object;

    aput-object v4, v10, v6

    invoke-virtual {v9, v8, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 748
    if-nez v8, :cond_3

    move-object v8, v0

    goto :goto_1

    :cond_3
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    :goto_1
    invoke-static {v8}, Laurabuyfix/ArtistAlbumFx;->cleanGenre(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 749
    if-eqz v8, :cond_5

    .line 750
    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 751
    if-nez v9, :cond_4

    move v9, v3

    goto :goto_2

    :cond_4
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v9, v3

    :goto_2
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 755
    :cond_5
    goto :goto_3

    .line 754
    :catchall_0
    move-exception v8

    .line 756
    :goto_3
    goto/16 :goto_0

    .line 757
    :cond_6
    nop

    .line 758
    nop

    .line 759
    :try_start_2
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v1, v0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 760
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 761
    if-le v3, v6, :cond_7

    .line 762
    nop

    .line 763
    move-object v1, v2

    move v6, v3

    .line 765
    :cond_7
    goto :goto_4

    .line 766
    :cond_8
    return-object v1

    .line 767
    :catchall_1
    move-exception p0

    .line 768
    return-object v0
.end method

.method private static regionOf(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 28

    .line 447
    const-string v0, "h"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 448
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string v0, "l"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Laurabuyfix/ArtistAlbumFx;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 449
    :cond_1
    const/4 v1, 0x0

    if-nez v0, :cond_2

    return-object v1

    .line 450
    :cond_2
    const/16 v2, 0x19

    const-string v3, "\u4e2d\u56fd\u5185\u5730"

    const-string v4, "\u4e2d\u56fd\u5927\u9646"

    const-string v5, "\u4e2d\u56fd\u6e2f\u53f0"

    const-string v6, "\u4e2d\u56fd\u53f0\u6e7e"

    const-string v7, "\u4e2d\u56fd\u9999\u6e2f"

    const-string v8, "\u4e2d\u56fd\u6fb3\u95e8"

    const-string v9, "\u5185\u5730"

    const-string v10, "\u5927\u9646"

    const-string v11, "\u6e2f\u53f0"

    const-string v12, "\u9999\u6e2f"

    const-string v13, "\u6fb3\u95e8"

    const-string v14, "\u53f0\u6e7e"

    const-string v15, "\u6b27\u7f8e"

    const-string v16, "\u7f8e\u56fd"

    const-string v17, "\u82f1\u56fd"

    const-string v18, "\u52a0\u62ff\u5927"

    const-string v19, "\u6fb3\u6d32"

    const-string v20, "\u65e5\u97e9"

    const-string v21, "\u65e5\u672c"

    const-string v22, "\u97e9\u56fd"

    const-string v23, "\u4e1c\u5357\u4e9a"

    const-string v24, "\u65b0\u52a0\u5761"

    const-string v25, "\u9a6c\u6765\u897f\u4e9a"

    const-string v26, "\u534e\u8bed"

    const-string v27, "\u4e2d\u56fd"

    filled-new-array/range {v3 .. v27}, [Ljava/lang/String;

    move-result-object v3

    .line 457
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v3, v4

    .line 458
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    return-object v5

    .line 457
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 460
    :cond_4
    return-object v1
.end method

.method public static setPhMode(I)V
    .locals 2

    .line 170
    if-ltz p0, :cond_2

    const/4 v0, 0x2

    if-le p0, v0, :cond_0

    goto :goto_1

    .line 171
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 172
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ph_mode"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    :cond_1
    goto :goto_0

    .line 173
    :catchall_0
    move-exception p0

    .line 174
    const-string v0, "AuraArtistAlbumFx"

    const-string v1, "setPhMode failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    :goto_0
    return-void

    .line 170
    :cond_2
    :goto_1
    return-void
.end method

.method public static setPref(Ljava/lang/String;Z)V
    .locals 1

    .line 151
    :try_start_0
    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 152
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    :cond_0
    goto :goto_0

    .line 153
    :catchall_0
    move-exception p0

    .line 154
    const-string p1, "AuraArtistAlbumFx"

    const-string v0, "setPref failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    :goto_0
    return-void
.end method

.method public static showArtistBio()Z
    .locals 2

    .line 179
    const-string v0, "artist_bio"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/ArtistAlbumFx;->getPref(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 256
    invoke-static {p0, p1}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 257
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static yearOf(Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 419
    const/16 v0, 0x76c

    :try_start_0
    const-string v1, "c"

    invoke-static {p0, v1}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 420
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 421
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 422
    const-wide/16 v3, 0x76c

    cmp-long p0, v1, v3

    if-ltz p0, :cond_0

    const-wide/16 v3, 0x898

    cmp-long p0, v1, v3

    if-gtz p0, :cond_0

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 423
    :cond_0
    nop

    .line 424
    const-wide v3, 0x2540be400L

    cmp-long p0, v1, v3

    const-wide v3, 0x174876e800L

    if-lez p0, :cond_1

    cmp-long p0, v1, v3

    if-gez p0, :cond_1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v1, v5

    .line 425
    :cond_1
    cmp-long p0, v1, v3

    if-lez p0, :cond_2

    .line 426
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 427
    if-le p0, v0, :cond_2

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 431
    :cond_2
    goto :goto_0

    .line 430
    :catchall_0
    move-exception p0

    .line 432
    :goto_0
    nop

    .line 433
    const p0, 0x7fffffff

    if-eqz p1, :cond_4

    .line 434
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x78

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 435
    const/4 v2, 0x0

    move v3, p0

    :goto_1
    if-ge v2, v1, :cond_5

    .line 436
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "o"

    invoke-static {v4, v5}, Laurabuyfix/ArtistAlbumFx;->findFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 437
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_3

    .line 438
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 439
    if-le v4, v0, :cond_3

    const/16 v5, 0x834

    if-gt v4, v5, :cond_3

    if-ge v4, v3, :cond_3

    move v3, v4

    .line 435
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 433
    :cond_4
    move v3, p0

    .line 443
    :cond_5
    if-eq v3, p0, :cond_6

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_6
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method
