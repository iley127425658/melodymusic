.class public final Laurabuyfix/ProgressEnhance;
.super Ljava/lang/Object;
.source "ProgressEnhance.java"


# static fields
.field private static final MAGIC:I = 0x41573336

.field private static final N:I = 0xf0

.field private static final PCM_LOCK:Ljava/lang/Object;

.field private static final SP_NAME:Ljava/lang/String; = "aura_qq_progress"

.field private static final TAG:Ljava/lang/String; = "ProgressEnh"

.field private static clsAt:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsPlayback:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static fDur:Ljava/lang/reflect/Field; = null

.field private static fFmtEnc:Ljava/lang/reflect/Field; = null

.field private static fId:Ljava/lang/reflect/Field; = null

.field private static fKey:Ljava/lang/reflect/Field; = null

.field private static fMid:Ljava/lang/reflect/Field; = null

.field private static fPos:Ljava/lang/reflect/Field; = null

.field private static fSinkFmt:Ljava/lang/reflect/Field; = null

.field private static fSinkTrack:Ljava/lang/reflect/Field; = null

.field private static lastTrackCls:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static mCurrent:Ljava/lang/reflect/Method; = null

.field private static mDurGetter:Ljava/lang/reflect/Method; = null

.field private static mH21F:Ljava/lang/reflect/Method; = null

.field private static mPosGetter:Ljava/lang/reflect/Method; = null

.field private static sAtInfoMs:J = 0x0L

.field private static sBps:I = 0x0

.field private static sCachedAt:Landroid/media/AudioTrack; = null

.field private static sChannels:I = 0x0

.field private static volatile sChapterFracs:[F = null

.field private static volatile sChapterOn:Z = false

.field private static volatile sClimaxFracs:[F = null

.field private static volatile sDirty:Z = false

.field private static volatile sDurMs:J = 0x0L

.field private static sEnc:I = 0x0

.field private static sInit:Z = false

.field private static sIoPool:Ljava/util/concurrent/ExecutorService; = null

.field private static sLastAnalyzeMs:J = 0x0L

.field private static sLastPcmKey:Ljava/lang/String; = ""

.field private static sLastSaveMs:J = 0x0L

.field private static sLastTrackQueryMs:J = 0x0L

.field private static volatile sLoadedKey:Ljava/lang/String; = null

.field private static sPcmClockSec:D = -1.0

.field private static sPersistQueued:Z = false

.field private static sPlayState:I = 0x0

.field private static volatile sPosMs:J = 0x0L

.field private static sPrefReadMs:J = 0x0L

.field private static volatile sProg:F = 0.0f

.field private static sSampleRate:I = 0x0

.field private static final sSecCnt:[I

.field private static final sSecSum:[F

.field private static final sStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sTrackKey:Ljava/lang/String; = ""

.field private static volatile sWave:[B = null

.field private static volatile sWaveOn:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0xf0

    .line 49
    new-array v0, v0, [B

    sput-object v0, Laurabuyfix/ProgressEnhance;->sWave:[B

    const/4 v0, 0x0

    .line 50
    new-array v1, v0, [F

    sput-object v1, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    .line 51
    new-array v1, v0, [F

    sput-object v1, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    .line 54
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    const/16 v1, 0xe10

    .line 55
    new-array v2, v1, [F

    sput-object v2, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    .line 56
    new-array v1, v1, [I

    sput-object v1, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    .line 74
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/ProgressEnhance;->sStates:Ljava/util/Map;

    const v1, 0xac44

    .line 307
    sput v1, Laurabuyfix/ProgressEnhance;->sSampleRate:I

    const/4 v1, 0x2

    .line 308
    sput v1, Laurabuyfix/ProgressEnhance;->sChannels:I

    .line 309
    sput v1, Laurabuyfix/ProgressEnhance;->sBps:I

    .line 310
    sput v1, Laurabuyfix/ProgressEnhance;->sEnc:I

    const/4 v1, 0x1

    .line 311
    sput v1, Laurabuyfix/ProgressEnhance;->sPlayState:I

    const-wide/16 v1, 0x0

    .line 312
    sput-wide v1, Laurabuyfix/ProgressEnhance;->sAtInfoMs:J

    const/4 v1, 0x0

    .line 313
    sput-object v1, Laurabuyfix/ProgressEnhance;->sCachedAt:Landroid/media/AudioTrack;

    .line 464
    sput-boolean v0, Laurabuyfix/ProgressEnhance;->sPersistQueued:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 33
    sget-object v0, Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()J
    .registers 2

    .line 33
    sget-wide v0, Laurabuyfix/ProgressEnhance;->sDurMs:J

    return-wide v0
.end method

.method static synthetic access$1000(Ljava/lang/String;)Ljava/io/File;
    .registers 1

    .line 33
    invoke-static {p0}, Laurabuyfix/ProgressEnhance;->cacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()[B
    .registers 1

    .line 33
    sget-object v0, Laurabuyfix/ProgressEnhance;->sWave:[B

    return-object v0
.end method

.method static synthetic access$202([B)[B
    .registers 1

    .line 33
    sput-object p0, Laurabuyfix/ProgressEnhance;->sWave:[B

    return-object p0
.end method

.method static synthetic access$300(J)[F
    .registers 2

    .line 33
    invoke-static {p0, p1}, Laurabuyfix/ProgressEnhance;->analyzeChapters(J)[F

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(J)[F
    .registers 2

    .line 33
    invoke-static {p0, p1}, Laurabuyfix/ProgressEnhance;->analyzeClimax(J)[F

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500()[F
    .registers 1

    .line 33
    sget-object v0, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    return-object v0
.end method

.method static synthetic access$502([F)[F
    .registers 1

    .line 33
    sput-object p0, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    return-object p0
.end method

.method static synthetic access$600()[F
    .registers 1

    .line 33
    sget-object v0, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    return-object v0
.end method

.method static synthetic access$602([F)[F
    .registers 1

    .line 33
    sput-object p0, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/String;J[B[F[F)V
    .registers 6

    .line 33
    invoke-static/range {p0 .. p5}, Laurabuyfix/ProgressEnhance;->saveBin(Ljava/lang/String;J[B[F[F)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/Object;
    .registers 1

    .line 33
    sget-object v0, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .line 33
    sput-boolean p0, Laurabuyfix/ProgressEnhance;->sPersistQueued:Z

    return p0
.end method

.method private static analyzeChapters(J)[F
    .registers 13

    const-wide/16 v0, 0x3e8

    .line 606
    div-long v0, p0, v0

    const-wide/16 v2, 0xe06

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_12

    .line 607
    sget-object p0, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    return-object p0

    .line 608
    :cond_12
    new-array v1, v0, [F

    .line 610
    sget-object v2, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1a
    if-ge v4, v0, :cond_30

    .line 612
    :try_start_1c
    sget-object v6, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    aget v6, v6, v4

    if-lez v6, :cond_2a

    sget-object v7, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    aget v7, v7, v4

    int-to-float v8, v6

    div-float/2addr v7, v8

    aput v7, v1, v4

    :cond_2a
    if-lez v6, :cond_2d

    move v5, v4

    :cond_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 615
    :cond_30
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_1c .. :try_end_31} :catchall_f8

    .line 617
    new-array v2, v0, [F

    move v4, v3

    :goto_34
    const/4 v6, 0x0

    if-ge v4, v0, :cond_5f

    add-int/lit8 v7, v4, -0x2

    .line 621
    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    move v8, v3

    move v9, v6

    :goto_3f
    add-int/lit8 v10, v4, 0x2

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-gt v7, v10, :cond_55

    .line 622
    sget-object v10, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    aget v10, v10, v7

    if-lez v10, :cond_52

    .line 623
    aget v10, v1, v7

    add-float/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    :cond_52
    add-int/lit8 v7, v7, 0x1

    goto :goto_3f

    :cond_55
    if-lez v8, :cond_5a

    int-to-float v6, v8

    div-float v6, v9, v6

    .line 627
    :cond_5a
    aput v6, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    :cond_5f
    const/16 v1, 0x19

    if-ge v5, v1, :cond_66

    .line 629
    sget-object p0, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    return-object p0

    .line 630
    :cond_66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 631
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0xc

    :goto_74
    add-int/lit8 v7, v5, -0x8

    if-ge v4, v7, :cond_ac

    add-int/lit8 v7, v4, -0x6

    .line 634
    invoke-static {v2, v7, v4}, Laurabuyfix/ProgressEnhance;->avg([FII)F

    move-result v7

    add-int/lit8 v8, v4, 0x6

    .line 635
    invoke-static {v2, v4, v8}, Laurabuyfix/ProgressEnhance;->avg([FII)F

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    cmpg-float v9, v7, v9

    if-gez v9, :cond_8b

    goto :goto_a9

    :cond_8b
    sub-float/2addr v8, v7

    .line 637
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v8, v7

    const v7, 0x3e4ccccd    # 0.2f

    cmpl-float v7, v8, v7

    if-ltz v7, :cond_a9

    int-to-float v7, v4

    sub-float v8, v7, v6

    const/high16 v9, 0x41700000    # 15.0f

    cmpl-float v8, v8, v9

    if-ltz v8, :cond_a9

    .line 639
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v7

    :cond_a9
    :goto_a9
    add-int/lit8 v4, v4, 0x1

    goto :goto_74

    .line 643
    :cond_ac
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-gt v2, v4, :cond_d0

    .line 645
    div-int/lit8 v2, v0, 0x4

    const/16 v4, 0x2d

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v4, 0xf

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v4, v2

    :goto_c2
    add-int/lit8 v5, v0, -0x8

    if-ge v4, v5, :cond_d0

    int-to-float v5, v4

    .line 646
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v4, v2

    goto :goto_c2

    .line 648
    :cond_d0
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 649
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [F

    .line 650
    :goto_d9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_f7

    .line 651
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v4

    long-to-float v4, p0

    div-float/2addr v2, v4

    invoke-static {v2}, Laurabuyfix/ProgressEnhance;->clamp01f(F)F

    move-result v2

    aput v2, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_d9

    :cond_f7
    return-object v0

    :catchall_f8
    move-exception p0

    .line 615
    :try_start_f9
    monitor-exit v2
    :try_end_fa
    .catchall {:try_start_f9 .. :try_end_fa} :catchall_f8

    throw p0
.end method

.method private static analyzeClimax(J)[F
    .registers 19

    move-wide/from16 v0, p0

    const-wide/16 v2, 0x3e8

    .line 657
    div-long v2, v0, v2

    const-wide/16 v4, 0xe06

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/16 v3, 0x2d

    if-ge v2, v3, :cond_14

    .line 658
    sget-object v0, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    return-object v0

    .line 659
    :cond_14
    new-array v3, v2, [F

    .line 662
    sget-object v4, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    monitor-enter v4

    const/16 v5, 0x1e

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    move v10, v6

    move v9, v7

    :goto_20
    add-int/lit8 v11, v8, 0x8

    if-ge v11, v2, :cond_4a

    move v14, v6

    move v13, v7

    move v12, v8

    :goto_27
    if-ge v12, v11, :cond_3d

    .line 667
    :try_start_29
    sget-object v15, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    aget v15, v15, v12

    if-lez v15, :cond_3a

    .line 668
    sget-object v16, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    aget v16, v16, v12

    int-to-float v15, v15

    div-float v16, v16, v15

    add-float v14, v14, v16

    add-int/lit8 v13, v13, 0x1

    :cond_3a
    add-int/lit8 v12, v12, 0x1

    goto :goto_27

    :cond_3d
    const/4 v11, 0x5

    if-lt v13, v11, :cond_47

    int-to-float v11, v13

    div-float/2addr v14, v11

    .line 673
    aput v14, v3, v8

    add-float/2addr v10, v14

    add-int/lit8 v9, v9, 0x1

    :cond_47
    add-int/lit8 v8, v8, 0x1

    goto :goto_20

    .line 678
    :cond_4a
    monitor-exit v4
    :try_end_4b
    .catchall {:try_start_29 .. :try_end_4b} :catchall_12e

    const/16 v4, 0xa

    if-ge v9, v4, :cond_52

    .line 679
    sget-object v0, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    return-object v0

    :cond_52
    int-to-float v4, v9

    div-float/2addr v10, v4

    .line 681
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/16 v8, 0x1f

    :goto_5b
    add-int/lit8 v9, v8, 0x8

    add-int/lit8 v11, v2, -0x1

    const/4 v12, 0x2

    if-ge v9, v11, :cond_8e

    .line 683
    aget v9, v3, v8

    cmpl-float v11, v9, v6

    if-lez v11, :cond_8b

    add-int/lit8 v11, v8, -0x1

    .line 684
    aget v11, v3, v11

    cmpl-float v11, v9, v11

    if-lez v11, :cond_8b

    add-int/lit8 v11, v8, 0x1

    aget v11, v3, v11

    cmpl-float v11, v9, v11

    if-ltz v11, :cond_8b

    const v11, 0x3f866666    # 1.05f

    mul-float/2addr v11, v10

    cmpl-float v11, v9, v11

    if-ltz v11, :cond_8b

    int-to-float v11, v8

    .line 685
    new-array v12, v12, [F

    aput v11, v12, v7

    const/4 v11, 0x1

    aput v9, v12, v11

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8b
    add-int/lit8 v8, v8, 0x1

    goto :goto_5b

    .line 688
    :cond_8e
    new-instance v8, Laurabuyfix/ProgressEnhance$5;

    invoke-direct {v8}, Laurabuyfix/ProgressEnhance$5;-><init>()V

    invoke-static {v4, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 694
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 695
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_9f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_dc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [F

    .line 697
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_af
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_cd

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v11

    .line 698
    aget v13, v9, v7

    sub-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v13, 0x41c00000    # 24.0f

    cmpg-float v11, v11, v13

    if-gez v11, :cond_af

    goto :goto_d6

    .line 703
    :cond_cd
    aget v9, v9, v7

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 704
    :goto_d6
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    if-lt v9, v12, :cond_9f

    .line 706
    :cond_dc
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_103

    move v4, v5

    :goto_e3
    add-int/lit8 v9, v5, 0x8

    if-ge v9, v2, :cond_f3

    .line 709
    aget v9, v3, v5

    aget v10, v3, v4

    cmpl-float v9, v9, v10

    if-lez v9, :cond_f0

    move v4, v5

    :cond_f0
    add-int/lit8 v5, v5, 0x1

    goto :goto_e3

    .line 710
    :cond_f3
    aget v2, v3, v4

    cmpl-float v2, v2, v6

    if-lez v2, :cond_103

    add-int/lit8 v4, v4, 0x4

    int-to-float v2, v4

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 712
    :cond_103
    invoke-static {v8}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 713
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [F

    .line 714
    :goto_10c
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    if-ge v7, v3, :cond_12d

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    add-float/2addr v3, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float/2addr v3, v4

    long-to-float v4, v0

    div-float/2addr v3, v4

    invoke-static {v3}, Laurabuyfix/ProgressEnhance;->clamp01f(F)F

    move-result v3

    aput v3, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_10c

    :cond_12d
    return-object v2

    :catchall_12e
    move-exception v0

    .line 678
    :try_start_12f
    monitor-exit v4
    :try_end_130
    .catchall {:try_start_12f .. :try_end_130} :catchall_12e

    throw v0
.end method

.method private static avg([FII)F
    .registers 6

    const/4 v0, 0x0

    .line 719
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    array-length v0, p0

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    if-gt p2, p1, :cond_e

    return v0

    :cond_e
    move v1, p1

    :goto_f
    if-ge v1, p2, :cond_17

    .line 722
    aget v2, p0, v1

    add-float/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_17
    sub-int/2addr p2, p1

    int-to-float p0, p2

    div-float/2addr v0, p0

    return v0
.end method

.method private static cacheFile(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 508
    invoke-static {}, Laurabuyfix/ProgressEnhance;->ctx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 510
    :cond_8
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "aura_waveform"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 511
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 512
    :cond_1c
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Laurabuyfix/ProgressEnhance;->md5Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".bin"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static chapterEnabled()Z
    .registers 4

    .line 135
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 136
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Laurabuyfix/ProgressEnhance;->sPrefReadMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_17

    invoke-static {}, Laurabuyfix/ProgressEnhance;->readPrefsNow()V

    .line 137
    :cond_17
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    return v0
.end method

.method private static clamp01f(F)F
    .registers 3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private static ctx()Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 103
    :try_start_1
    const-string v1, "aurabuyfix.HubEnv"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "appContext"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 104
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    return-object v1

    .line 108
    :catchall_14
    :try_start_14
    const-string v1, "aurabuyfix.Bridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getAppContext"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 109
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_27

    return-object v1

    :catchall_27
    return-object v0
.end method

.method public static drawChapters(Landroid/graphics/Canvas;FFFFFII)V
    .registers 31

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    .line 820
    invoke-static/range {p5 .. p5}, Laurabuyfix/ProgressEnhance;->tickTrack(F)V

    .line 821
    sget-boolean v6, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    if-eqz v6, :cond_15b

    if-nez v0, :cond_17

    goto/16 :goto_15b

    .line 822
    :cond_17
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/4 v7, 0x0

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_28

    const/high16 v6, 0x40300000    # 2.75f

    :cond_28
    sub-float v7, p2, p1

    .line 825
    sget-object v8, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    .line 826
    sget-object v9, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    .line 827
    new-instance v10, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Landroid/graphics/Paint;-><init>(I)V

    .line 828
    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12}, Landroid/graphics/RectF;-><init>()V

    const/high16 v16, 0x40000000    # 2.0f

    const/16 v17, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    const/high16 v19, 0x3f000000    # 0.5f

    if-eqz v8, :cond_ca

    .line 831
    array-length v13, v8

    if-lez v13, :cond_ca

    const/4 v13, -0x1

    move/from16 v15, v17

    .line 833
    :goto_49
    array-length v14, v8

    if-ge v15, v14, :cond_5a

    const v14, 0x38d1b717    # 1.0E-4f

    add-float/2addr v14, v3

    .line 834
    aget v22, v8, v15

    cmpl-float v14, v14, v22

    if-ltz v14, :cond_57

    move v13, v15

    :cond_57
    add-int/lit8 v15, v15, 0x1

    goto :goto_49

    :cond_5a
    if-ltz v13, :cond_ca

    .line 837
    aget v14, v8, v13

    add-int/2addr v13, v11

    .line 838
    array-length v15, v8

    if-ge v13, v15, :cond_65

    aget v13, v8, v13

    goto :goto_67

    :cond_65
    move/from16 v13, v18

    :goto_67
    mul-float v15, v2, v19

    add-float/2addr v15, v1

    const v21, 0x400ccccd    # 2.2f

    mul-float v22, v6, v21

    add-float v15, v15, v22

    mul-float/2addr v14, v7

    add-float v14, p1, v14

    .line 841
    invoke-static {v13, v3}, Ljava/lang/Math;->min(FF)F

    move-result v13

    mul-float/2addr v13, v7

    add-float v13, p1, v13

    sub-float v22, v13, v14

    cmpl-float v22, v22, v18

    if-lez v22, :cond_95

    const/16 v11, 0x5a

    .line 843
    invoke-static {v4, v11}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v11, v6, v16

    add-float/2addr v11, v15

    .line 845
    invoke-virtual {v12, v14, v15, v13, v11}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v11, v6, v18

    .line 846
    invoke-virtual {v0, v12, v11, v11, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_95
    mul-float v11, v6, v16

    const/high16 v13, 0x3fc00000    # 1.5f

    mul-float v15, v6, v13

    const v13, 0x3f333333    # 0.7f

    mul-float/2addr v13, v2

    .line 851
    invoke-static {v15, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 852
    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v13, 0x3eb33333    # 0.35f

    .line 853
    invoke-static {v4, v5, v13}, Laurabuyfix/ProgressEnhance;->lerpColor(IIF)I

    move-result v13

    const/16 v15, 0xff

    invoke-static {v13, v15}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v13

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v11, v11, v19

    sub-float v13, v14, v11

    mul-float v2, v2, v19

    sub-float v15, v1, v2

    add-float/2addr v14, v11

    add-float/2addr v2, v1

    .line 854
    invoke-virtual {v12, v13, v15, v14, v2}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v2, v6, v18

    .line 855
    invoke-virtual {v0, v12, v2, v2, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_cd

    :cond_ca
    const v21, 0x400ccccd    # 2.2f

    :goto_cd
    if-eqz v8, :cond_102

    mul-float v16, v16, v6

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v15, v6, v2

    const/16 v2, 0x78

    .line 863
    invoke-static {v4, v2}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v2, v17

    .line 864
    :goto_e0
    array-length v4, v8

    if-ge v2, v4, :cond_102

    .line 865
    aget v4, v8, v2

    mul-float/2addr v4, v7

    add-float v4, p1, v4

    mul-float v11, v16, v19

    sub-float v13, v4, v11

    mul-float v14, v15, v19

    move-object/from16 v20, v8

    sub-float v8, v1, v14

    add-float/2addr v4, v11

    add-float v11, v1, v14

    .line 866
    invoke-virtual {v12, v13, v8, v4, v11}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float v4, v6, v18

    .line 867
    invoke-virtual {v0, v12, v4, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v8, v20

    goto :goto_e0

    :cond_102
    if-eqz v9, :cond_15b

    .line 873
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    move/from16 v4, v17

    .line 874
    :goto_10b
    array-length v8, v9

    if-ge v4, v8, :cond_15b

    .line 875
    aget v8, v9, v4

    mul-float v11, v7, v8

    add-float v11, p1, v11

    sub-float v8, v3, v8

    .line 876
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v12, 0x3c9374bc    # 0.018f

    cmpg-float v8, v8, v12

    if-gez v8, :cond_123

    const/4 v8, 0x1

    goto :goto_125

    :cond_123
    move/from16 v8, v17

    :goto_125
    if-eqz v8, :cond_12a

    const/16 v12, 0xff

    goto :goto_12c

    :cond_12a
    const/16 v12, 0x96

    .line 877
    :goto_12c
    invoke-static {v5, v12}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v8, :cond_138

    move/from16 v8, v21

    goto :goto_13b

    :cond_138
    const v8, 0x3fe66666    # 1.8f

    :goto_13b
    mul-float/2addr v8, v6

    .line 879
    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    sub-float v12, v1, v8

    .line 880
    invoke-virtual {v2, v11, v12}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v12, v11, v8

    .line 881
    invoke-virtual {v2, v12, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v12, v1, v8

    .line 882
    invoke-virtual {v2, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v11, v8

    .line 883
    invoke-virtual {v2, v11, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 884
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 885
    invoke-virtual {v0, v2, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_10b

    :cond_15b
    :goto_15b
    return-void
.end method

.method public static drawWaveform(Landroid/graphics/Canvas;FFFFFFZIIFF)V
    .registers 36

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p8

    .line 760
    invoke-static/range {p5 .. p5}, Laurabuyfix/ProgressEnhance;->tickTrack(F)V

    .line 761
    sget-boolean v3, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    if-eqz v3, :cond_185

    if-nez v0, :cond_11

    goto/16 :goto_185

    .line 762
    :cond_11
    sget-object v3, Laurabuyfix/ProgressEnhance;->sWave:[B

    if-eqz v3, :cond_185

    .line 763
    array-length v4, v3

    const/16 v5, 0xf0

    if-eq v4, v5, :cond_1c

    goto/16 :goto_185

    .line 764
    :cond_1c
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/4 v6, 0x0

    cmpg-float v7, v4, v6

    if-gtz v7, :cond_2d

    const/high16 v4, 0x40300000    # 2.75f

    :cond_2d
    sub-float v7, p2, p1

    cmpg-float v8, v7, v6

    if-gtz v8, :cond_34

    return-void

    :cond_34
    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v4

    div-float v8, v7, v8

    .line 768
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v9, 0x18

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-float v9, v8

    div-float v10, v7, v9

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v4

    const v12, 0x3f28f5c3    # 0.66f

    mul-float/2addr v12, v10

    .line 770
    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const v12, 0x3f99999a    # 1.2f

    cmpg-float v13, v11, v12

    if-gez v13, :cond_5d

    move v11, v12

    :cond_5d
    const/high16 v12, 0x3f800000    # 1.0f

    mul-float v13, v4, v12

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v11, v14

    const v15, 0x3e99999a    # 0.3f

    mul-float v6, v10, v15

    .line 772
    invoke-static {v13, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v11, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v13, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float v7, v7, p5

    add-float v7, p1, v7

    const/high16 v13, 0x42000000    # 32.0f

    mul-float/2addr v13, v4

    const v17, 0x4019999a    # 2.4f

    mul-float v4, v4, v17

    .line 776
    new-instance v15, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v15, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 777
    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12}, Landroid/graphics/RectF;-><init>()V

    const/16 v18, 0x0

    move/from16 v14, v18

    :goto_90
    if-ge v14, v8, :cond_185

    move/from16 v19, v6

    int-to-long v5, v14

    const-wide/16 v20, 0xf0

    mul-long v5, v5, v20

    move/from16 v20, v11

    move-object/from16 v21, v12

    int-to-long v11, v8

    .line 780
    div-long/2addr v5, v11

    long-to-int v5, v5

    const/16 v6, 0xf0

    if-lt v5, v6, :cond_a6

    const/16 v5, 0xef

    :cond_a6
    int-to-float v11, v14

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v11, v12

    div-float v12, v11, v9

    mul-float/2addr v11, v10

    add-float v11, p1, v11

    .line 784
    invoke-static {v3, v5}, Laurabuyfix/ProgressEnhance;->energyAt([BI)I

    move-result v5

    if-gtz v5, :cond_b8

    move/from16 v18, v4

    goto :goto_c3

    :cond_b8
    sub-float v18, v1, v4

    int-to-float v6, v5

    const/high16 v22, 0x437f0000    # 255.0f

    div-float v6, v6, v22

    mul-float v18, v18, v6

    add-float v18, v4, v18

    :goto_c3
    sub-float v6, v11, v7

    .line 793
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v22, v6, v13

    if-gez v22, :cond_ef

    div-float/2addr v6, v13

    move-object/from16 v22, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v6, v3, v6

    move/from16 v17, v4

    move/from16 v23, v7

    move/from16 v4, p10

    .line 796
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const/4 v3, 0x0

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v16, 0x3ee66666    # 0.45f

    mul-float v7, v7, v16

    mul-float/2addr v7, v6

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v7, v6

    mul-float v18, v18, v7

    goto :goto_fa

    :cond_ef
    move-object/from16 v22, v3

    move/from16 v17, v4

    move/from16 v23, v7

    const/4 v3, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move/from16 v4, p10

    :goto_fa
    move/from16 v7, v18

    .line 798
    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v16, 0x3da3d70a    # 0.08f

    mul-float v16, v16, p11

    add-float v16, v16, v6

    mul-float v7, v7, v16

    if-lez v5, :cond_12d

    cmpl-float v16, v12, p5

    if-lez v16, :cond_110

    goto :goto_12d

    :cond_110
    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, p5, v5

    if-lez v5, :cond_11c

    div-float v12, v12, p5

    move/from16 v5, p9

    goto :goto_11f

    :cond_11c
    move/from16 v5, p9

    move v12, v3

    .line 811
    :goto_11f
    invoke-static {v2, v5, v12}, Laurabuyfix/ProgressEnhance;->lerpColor(IIF)I

    move-result v12

    const/16 v3, 0xc3

    invoke-static {v12, v3}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v3

    const v5, 0x3e99999a    # 0.3f

    goto :goto_15d

    :cond_12d
    :goto_12d
    const/16 v3, 0x46

    if-eqz p7, :cond_145

    cmpg-float v18, v12, p6

    if-gtz v18, :cond_145

    if-lez v5, :cond_145

    const/4 v5, -0x1

    const v12, 0x3e99999a    # 0.3f

    .line 804
    invoke-static {v2, v5, v12}, Laurabuyfix/ProgressEnhance;->lerpColor(IIF)I

    move-result v5

    invoke-static {v5, v3}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v3

    move v5, v12

    goto :goto_15d

    :cond_145
    const v5, 0x3e99999a    # 0.3f

    if-eqz p7, :cond_157

    cmpg-float v18, v12, p6

    if-gtz v18, :cond_157

    cmpl-float v12, v12, p5

    if-lez v12, :cond_157

    .line 806
    invoke-static {v2, v3}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v3

    goto :goto_15d

    :cond_157
    const/16 v3, 0x28

    .line 808
    invoke-static {v2, v3}, Laurabuyfix/ProgressEnhance;->withAlpha(II)I

    move-result v3

    .line 813
    :goto_15d
    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v3, v11, v20

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v7, v12

    sub-float v5, p3, v7

    add-float v11, v11, v20

    add-float v7, p3, v7

    move-object/from16 v6, v21

    .line 814
    invoke-virtual {v6, v3, v5, v11, v7}, Landroid/graphics/RectF;->set(FFFF)V

    move/from16 v3, v19

    .line 815
    invoke-virtual {v0, v6, v3, v3, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    move-object v12, v6

    move/from16 v4, v17

    move/from16 v11, v20

    move/from16 v7, v23

    const/16 v5, 0xf0

    move v6, v3

    move-object/from16 v3, v22

    goto/16 :goto_90

    :cond_185
    :goto_185
    return-void
.end method

.method private static energyAt([BI)I
    .registers 8

    .line 743
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    if-lez v0, :cond_7

    return v0

    :cond_7
    const/4 v0, -0x1

    const/4 v1, 0x1

    move v3, v0

    move v2, v1

    :goto_b
    const/4 v4, 0x5

    if-gt v2, v4, :cond_1f

    if-gez v3, :cond_1f

    sub-int v4, p1, v2

    if-ltz v4, :cond_1c

    .line 748
    aget-byte v4, p0, v4

    and-int/lit16 v5, v4, 0xff

    if-lez v5, :cond_1c

    and-int/lit16 v3, v4, 0xff

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1f
    :goto_1f
    if-gt v1, v4, :cond_34

    if-gez v0, :cond_34

    add-int v2, p1, v1

    const/16 v5, 0xf0

    if-ge v2, v5, :cond_31

    .line 751
    aget-byte v2, p0, v2

    and-int/lit16 v5, v2, 0xff

    if-lez v5, :cond_31

    and-int/lit16 v0, v2, 0xff

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_34
    if-lez v3, :cond_3c

    if-lez v0, :cond_3c

    add-int/2addr v3, v0

    .line 753
    div-int/lit8 v3, v3, 0x2

    return v3

    :cond_3c
    if-lez v3, :cond_43

    mul-int/lit8 v3, v3, 0x3

    .line 754
    div-int/lit8 v3, v3, 0x4

    return v3

    :cond_43
    if-lez v0, :cond_4a

    mul-int/lit8 v0, v0, 0x3

    .line 755
    div-int/lit8 v0, v0, 0x4

    return v0

    :cond_4a
    const/4 p0, 0x0

    return p0
.end method

.method private static ensureTrackFields(Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 376
    sget-object v0, Laurabuyfix/ProgressEnhance;->lastTrackCls:Ljava/lang/Class;

    if-ne v0, p0, :cond_5

    return-void

    .line 377
    :cond_5
    sput-object p0, Laurabuyfix/ProgressEnhance;->lastTrackCls:Ljava/lang/Class;

    .line 378
    const-string v0, "mid"

    invoke-static {p0, v0}, Laurabuyfix/ProgressEnhance;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->fMid:Ljava/lang/reflect/Field;

    .line 379
    const-string v0, "key"

    invoke-static {p0, v0}, Laurabuyfix/ProgressEnhance;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->fKey:Ljava/lang/reflect/Field;

    .line 380
    const-string v0, "id"

    invoke-static {p0, v0}, Laurabuyfix/ProgressEnhance;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->fId:Ljava/lang/reflect/Field;

    .line 381
    const-string v0, "durationMs"

    invoke-static {p0, v0}, Laurabuyfix/ProgressEnhance;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/ProgressEnhance;->fDur:Ljava/lang/reflect/Field;

    .line 382
    const-string v1, "positionMs"

    invoke-static {p0, v1}, Laurabuyfix/ProgressEnhance;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ProgressEnhance;->fPos:Ljava/lang/reflect/Field;

    .line 383
    invoke-static {p0, v0}, Laurabuyfix/ProgressEnhance;->safeMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->mDurGetter:Ljava/lang/reflect/Method;

    .line 384
    invoke-static {p0, v1}, Laurabuyfix/ProgressEnhance;->safeMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/ProgressEnhance;->mPosGetter:Ljava/lang/reflect/Method;

    return-void
.end method

.method private static declared-synchronized init()V
    .registers 12

    const-string v0, "h21.f lookup: "

    const-string v1, "init err: "

    const-class v2, Laurabuyfix/ProgressEnhance;

    monitor-enter v2

    .line 80
    :try_start_7
    sget-boolean v3, Laurabuyfix/ProgressEnhance;->sInit:Z
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_84

    if-eqz v3, :cond_d

    monitor-exit v2

    return-void

    .line 82
    :cond_d
    :try_start_d
    invoke-static {}, Laurabuyfix/ProgressEnhance;->readPrefsNow()V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_10

    .line 86
    :catchall_10
    :try_start_10
    const-string v3, "android.media.AudioTrack"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Laurabuyfix/ProgressEnhance;->clsAt:Ljava/lang/Class;

    .line 87
    const-string v3, "aurabuyfix.PlaybackProbe"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Laurabuyfix/ProgressEnhance;->clsPlayback:Ljava/lang/Class;

    .line 88
    const-string v4, "current"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/ProgressEnhance;->mCurrent:Ljava/lang/reflect/Method;
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_3c

    :catchall_2a
    move-exception v3

    .line 90
    :try_start_2b
    const-string v4, "ProgressEnh"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_84

    .line 93
    :goto_3c
    :try_start_3c
    const-string v1, "h21"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "f"

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v8, "nc2"

    invoke-static {v8}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const-string v9, "yd2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/ProgressEnhance;->mH21F:Ljava/lang/reflect/Method;
    :try_end_66
    .catchall {:try_start_3c .. :try_end_66} :catchall_67

    goto :goto_79

    :catchall_67
    move-exception v1

    .line 95
    :try_start_68
    const-string v3, "ProgressEnh"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :goto_79
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->sIoPool:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    .line 98
    sput-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z
    :try_end_82
    .catchall {:try_start_68 .. :try_end_82} :catchall_84

    .line 99
    monitor-exit v2

    return-void

    :catchall_84
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private static lerpColor(IIF)I
    .registers 8

    .line 735
    invoke-static {p2}, Laurabuyfix/ProgressEnhance;->clamp01f(F)F

    move-result p2

    .line 736
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 737
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    add-float/2addr v2, v1

    float-to-int v2, v2

    .line 738
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v3, p0

    add-float/2addr v3, v1

    float-to-int p0, v3

    const/16 p1, 0xff

    .line 739
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p2, v0, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private static loadAsync(Ljava/lang/String;J)V
    .registers 5

    .line 553
    sget-object v0, Laurabuyfix/ProgressEnhance;->sIoPool:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 554
    :cond_5
    new-instance v1, Laurabuyfix/ProgressEnhance$4;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/ProgressEnhance$4;-><init>(Ljava/lang/String;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static md5Hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 517
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 518
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 519
    array-length v2, v0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_31

    aget-byte v4, v0, v3

    const-string v5, "%02x"

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 520
    :cond_31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_36

    return-object p0

    .line 522
    :catchall_36
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onPcm(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 21

    move-object/from16 v0, p1

    .line 220
    :try_start_2
    sget-boolean v1, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    if-nez v1, :cond_b

    sget-boolean v1, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    if-nez v1, :cond_b

    return-void

    .line 221
    :cond_b
    instance-of v1, v0, Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_194

    if-nez p0, :cond_13

    goto/16 :goto_194

    .line 222
    :cond_13
    check-cast v0, Ljava/nio/ByteBuffer;

    .line 223
    sget-boolean v1, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v1, :cond_1c

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 225
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 226
    sget v3, Laurabuyfix/ProgressEnhance;->sSampleRate:I

    if-eqz v3, :cond_2d

    sget-wide v3, Laurabuyfix/ProgressEnhance;->sAtInfoMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x320

    cmp-long v1, v1, v3

    if-lez v1, :cond_30

    .line 227
    :cond_2d
    invoke-static/range {p0 .. p0}, Laurabuyfix/ProgressEnhance;->updateAudioTrackInfo(Ljava/lang/Object;)V

    .line 229
    :cond_30
    sget v1, Laurabuyfix/ProgressEnhance;->sPlayState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_194

    sget v1, Laurabuyfix/ProgressEnhance;->sSampleRate:I

    if-lez v1, :cond_194

    sget v1, Laurabuyfix/ProgressEnhance;->sBps:I

    if-gtz v1, :cond_3f

    goto/16 :goto_194

    .line 231
    :cond_3f
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 232
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    .line 233
    sget v3, Laurabuyfix/ProgressEnhance;->sBps:I

    sget v4, Laurabuyfix/ProgressEnhance;->sChannels:I

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int/2addr v3, v4

    sub-int v4, v2, v1

    mul-int/lit8 v6, v3, 0x2

    if-ge v4, v6, :cond_58

    return-void

    .line 235
    :cond_58
    div-int/2addr v4, v3

    if-gtz v4, :cond_5c

    return-void

    :cond_5c
    const/16 v6, 0x40

    .line 239
    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 242
    sget v7, Laurabuyfix/ProgressEnhance;->sChannels:I

    const/4 v8, 0x2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    :goto_6d
    if-ge v11, v6, :cond_aa

    int-to-long v8, v11

    add-int/lit8 v15, v4, -0x1

    move/from16 v16, v11

    int-to-long v10, v15

    mul-long/2addr v8, v10

    add-int/lit8 v10, v6, -0x1

    .line 244
    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-long v10, v10

    div-long/2addr v8, v10

    long-to-int v8, v8

    mul-int/2addr v8, v3

    add-int/2addr v8, v1

    int-to-long v9, v8

    move v15, v6

    int-to-long v5, v3

    add-long/2addr v9, v5

    int-to-long v5, v2

    cmp-long v5, v9, v5

    if-lez v5, :cond_8b

    goto :goto_a5

    :cond_8b
    const/4 v5, 0x0

    const-wide/16 v9, 0x0

    :goto_8e
    if-ge v5, v7, :cond_9f

    .line 249
    sget v6, Laurabuyfix/ProgressEnhance;->sBps:I

    mul-int/2addr v6, v5

    add-int/2addr v6, v8

    sget v11, Laurabuyfix/ProgressEnhance;->sEnc:I

    invoke-static {v0, v6, v11}, Laurabuyfix/ProgressEnhance;->sampleAt(Ljava/nio/ByteBuffer;II)D

    move-result-wide v17

    add-double v9, v9, v17

    add-int/lit8 v5, v5, 0x1

    goto :goto_8e

    :cond_9f
    int-to-double v5, v7

    div-double/2addr v9, v5

    mul-double/2addr v9, v9

    add-double/2addr v13, v9

    add-int/lit8 v12, v12, 0x1

    :goto_a5
    add-int/lit8 v11, v16, 0x1

    move v6, v15

    const/4 v5, 0x1

    goto :goto_6d

    :cond_aa
    if-nez v12, :cond_ad

    return-void

    :cond_ad
    int-to-double v0, v12

    div-double/2addr v13, v0

    .line 256
    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x4006666666666666L    # 2.8

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 257
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v2, 0x3fe3d70a3d70a3d7L    # 0.62

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x406fe00000000000L    # 255.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0xff

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 260
    sget-object v1, Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;

    .line 261
    sget-boolean v2, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    if-eqz v2, :cond_fe

    .line 262
    sget v2, Laurabuyfix/ProgressEnhance;->sProg:F

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    if-gez v2, :cond_e8

    const/4 v2, 0x0

    :cond_e8
    const/16 v3, 0xf0

    if-lt v2, v3, :cond_ee

    const/16 v2, 0xef

    .line 266
    :cond_ee
    sget-object v5, Laurabuyfix/ProgressEnhance;->sWave:[B

    if-eqz v5, :cond_fe

    .line 267
    array-length v6, v5

    if-ne v6, v3, :cond_fe

    .line 268
    aget-byte v3, v5, v2

    and-int/lit16 v3, v3, 0xff

    if-le v0, v3, :cond_fe

    int-to-byte v3, v0

    .line 269
    aput-byte v3, v5, v2

    .line 274
    :cond_fe
    sget-boolean v2, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    if-eqz v2, :cond_190

    int-to-float v2, v4

    .line 275
    sget v3, Laurabuyfix/ProgressEnhance;->sSampleRate:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 276
    sget-object v3, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_10a
    .catchall {:try_start_2 .. :try_end_10a} :catchall_194

    .line 277
    :try_start_10a
    sget-wide v4, Laurabuyfix/ProgressEnhance;->sPosMs:J

    long-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    .line 278
    sget-wide v6, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    const-wide/16 v8, 0x0

    cmpg-double v8, v6, v8

    if-ltz v8, :cond_12e

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x3ff8000000000000L    # 1.5

    cmpl-double v6, v6, v8

    if-gtz v6, :cond_12e

    sget-object v6, Laurabuyfix/ProgressEnhance;->sLastPcmKey:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13e

    .line 279
    :cond_12e
    sput-wide v4, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    .line 280
    sget-object v4, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 281
    sget-object v4, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 282
    sput-object v1, Laurabuyfix/ProgressEnhance;->sLastPcmKey:Ljava/lang/String;

    .line 284
    :cond_13e
    sget-wide v4, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    double-to-int v1, v4

    if-ltz v1, :cond_185

    const/16 v6, 0xe10

    if-ge v1, v6, :cond_185

    float-to-double v6, v2

    add-double/2addr v4, v6

    double-to-int v4, v4

    const/16 v5, 0xe0f

    .line 287
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ne v4, v1, :cond_163

    .line 289
    sget-object v4, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    aget v5, v4, v1

    int-to-float v0, v0

    add-float/2addr v5, v0

    aput v5, v4, v1

    .line 290
    sget-object v0, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    aget v4, v0, v1

    const/4 v5, 0x1

    add-int/2addr v4, v5

    aput v4, v0, v1

    goto :goto_185

    .line 292
    :cond_163
    sget-object v5, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    aget v6, v5, v1

    float-to-double v6, v6

    int-to-double v8, v0

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v8, v12

    add-double/2addr v6, v8

    double-to-float v0, v6

    aput v0, v5, v1

    .line 293
    sget-object v0, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    aget v6, v0, v1

    const/4 v7, 0x1

    add-int/2addr v6, v7

    aput v6, v0, v1

    .line 294
    aget v1, v5, v4

    float-to-double v6, v1

    add-double/2addr v6, v8

    double-to-float v1, v6

    aput v1, v5, v4

    .line 295
    aget v1, v0, v4

    const/4 v5, 0x1

    add-int/2addr v1, v5

    aput v1, v0, v4

    .line 298
    :cond_185
    :goto_185
    sget-wide v0, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    float-to-double v4, v2

    add-double/2addr v0, v4

    sput-wide v0, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    .line 299
    monitor-exit v3

    goto :goto_190

    :catchall_18d
    move-exception v0

    monitor-exit v3
    :try_end_18f
    .catchall {:try_start_10a .. :try_end_18f} :catchall_18d

    :try_start_18f
    throw v0

    :cond_190
    :goto_190
    const/4 v0, 0x1

    .line 301
    sput-boolean v0, Laurabuyfix/ProgressEnhance;->sDirty:Z
    :try_end_193
    .catchall {:try_start_18f .. :try_end_193} :catchall_194

    nop

    :catchall_194
    :cond_194
    :goto_194
    return-void
.end method

.method private static readLongField(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)J
    .registers 3

    if-eqz p0, :cond_7

    .line 409
    :try_start_2
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide p0

    return-wide p0

    :cond_7
    if-eqz p1, :cond_15

    const/4 p0, 0x0

    .line 410
    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_15

    return-wide p0

    :catchall_15
    :cond_15
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static readPrefsNow()V
    .registers 3

    .line 117
    :try_start_0
    invoke-static {}, Laurabuyfix/ProgressEnhance;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 119
    const-string v1, "aura_qq_progress"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 120
    const-string v1, "wave_enabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    .line 121
    const-string v1, "chapter_enabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ProgressEnhance;->sPrefReadMs:J
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_23

    :catchall_23
    :cond_23
    return-void
.end method

.method public static renderWaveChapterRows(Ljava/lang/Object;)V
    .registers 16

    .line 185
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 186
    :cond_7
    sget-object v0, Laurabuyfix/ProgressEnhance;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_a8

    if-nez p0, :cond_f

    goto/16 :goto_a8

    .line 188
    :cond_f
    :try_start_f
    const-string v0, "wave_enabled"

    invoke-static {}, Laurabuyfix/ProgressEnhance;->waveEnabled()Z

    move-result v1

    invoke-static {v0, v1}, Laurabuyfix/ProgressEnhance;->stState(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    .line 189
    const-string v1, "chapter_enabled"

    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result v2

    invoke-static {v1, v2}, Laurabuyfix/ProgressEnhance;->stState(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v1

    if-eqz v0, :cond_30

    .line 190
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_34

    :cond_30
    invoke-static {}, Laurabuyfix/ProgressEnhance;->waveEnabled()Z

    move-result v2

    :goto_34
    if-eqz v1, :cond_41

    .line 191
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_45

    :cond_41
    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result v3

    .line 192
    :goto_45
    new-instance v4, Laurabuyfix/ProgressEnhance$1;

    invoke-direct {v4, v0}, Laurabuyfix/ProgressEnhance$1;-><init>(Ljava/lang/Object;)V

    invoke-static {v4}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v9

    .line 201
    sget-object v0, Laurabuyfix/ProgressEnhance;->mH21F:Ljava/lang/reflect/Method;

    const-string v5, "\u6ce2\u5f62\u9884\u89c8"

    const-string v6, "\u6574\u66f2\u7f29\u7565\u6ce2\u5f62\u5e95\u56fe\u4e0e\u5f53\u524d\u4f4d\u7f6e\u5b9e\u65f6\u5f8b\u52a8"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v4, 0x8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move-object v10, p0

    filled-new-array/range {v5 .. v12}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    new-instance v0, Laurabuyfix/ProgressEnhance$2;

    invoke-direct {v0, v1}, Laurabuyfix/ProgressEnhance$2;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v11

    .line 211
    sget-object v0, Laurabuyfix/ProgressEnhance;->mH21F:Ljava/lang/reflect/Method;

    const-string v7, "\u7ae0\u8282\u6807\u8bb0"

    const-string v8, "\u7eaf\u97f3\u9891\u80fd\u91cf\u5206\u6790\u81ea\u52a8\u5206\u6bb5\u4e0e\u9ad8\u6f6e\u6807\u8bb0"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object v12, p0

    filled-new-array/range {v7 .. v14}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v6, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_93
    .catchall {:try_start_f .. :try_end_93} :catchall_94

    goto :goto_a8

    :catchall_94
    move-exception p0

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "renderWaveChapterRows err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ProgressEnh"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a8
    :goto_a8
    return-void
.end method

.method private static requestPersistAsync()V
    .registers 3

    .line 467
    sget-object v0, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 468
    :try_start_3
    sget-boolean v1, Laurabuyfix/ProgressEnhance;->sPersistQueued:Z

    if-nez v1, :cond_19

    sget-object v1, Laurabuyfix/ProgressEnhance;->sIoPool:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_c

    goto :goto_19

    :cond_c
    const/4 v2, 0x1

    .line 469
    sput-boolean v2, Laurabuyfix/ProgressEnhance;->sPersistQueued:Z

    .line 470
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_1b

    .line 471
    new-instance v0, Laurabuyfix/ProgressEnhance$3;

    invoke-direct {v0}, Laurabuyfix/ProgressEnhance$3;-><init>()V

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 468
    :cond_19
    :goto_19
    :try_start_19
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception v1

    .line 470
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method private static safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 2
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

    .line 389
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    .line 390
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    :catchall_9
    const/4 p0, 0x0

    return-object p0
.end method

.method private static safeMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 399
    :try_start_1
    invoke-virtual {p0, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 p1, 0x1

    .line 400
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    return-object p0

    :catchall_a
    return-object v0
.end method

.method private static sampleAt(Ljava/nio/ByteBuffer;II)D
    .registers 5

    const/4 v0, 0x3

    if-eq p2, v0, :cond_22

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1c

    const/16 v0, 0x16

    if-eq p2, v0, :cond_13

    .line 370
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    int-to-double p0, p0

    const-wide/high16 v0, 0x40e0000000000000L    # 32768.0

    div-double/2addr p0, v0

    return-wide p0

    .line 368
    :cond_13
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    int-to-double p0, p0

    const-wide/high16 v0, 0x41e0000000000000L    # 2.147483648E9

    div-double/2addr p0, v0

    return-wide p0

    .line 366
    :cond_1c
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p0

    float-to-double p0, p0

    return-wide p0

    .line 364
    :cond_22
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p0, p0, -0x80

    int-to-double p0, p0

    const-wide/high16 v0, 0x4060000000000000L    # 128.0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method private static saveBin(Ljava/lang/String;J[B[F[F)V
    .registers 12

    .line 528
    :try_start_0
    invoke-static {p0}, Laurabuyfix/ProgressEnhance;->cacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 530
    :cond_7
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 531
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const v2, 0x41573336    # 13.450003f

    .line 532
    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    const/4 v2, 0x1

    .line 533
    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 534
    invoke-virtual {v1, p1, p2}, Ljava/io/DataOutputStream;->writeLong(J)V

    const/16 v2, 0xf0

    const/4 v3, 0x0

    .line 535
    invoke-virtual {v1, p3, v3, v2}, Ljava/io/DataOutputStream;->write([BII)V

    .line 536
    array-length p3, p4

    invoke-virtual {v1, p3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 537
    array-length p3, p4

    move v2, v3

    :goto_2a
    if-ge v2, p3, :cond_3a

    aget v4, p4, v2

    long-to-float v5, p1

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 538
    :cond_3a
    array-length p3, p5

    invoke-virtual {v1, p3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 539
    array-length p3, p5

    :goto_3f
    if-ge v3, p3, :cond_4f

    aget p4, p5, v3

    long-to-float v2, p1

    mul-float/2addr p4, v2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {v1, p4}, Ljava/io/DataOutputStream;->writeInt(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    .line 540
    :cond_4f
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 541
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ".tmp"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 542
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 543
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/FileOutputStream;->write([B)V

    .line 544
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 545
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_84

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 546
    :cond_84
    invoke-virtual {p1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_87
    .catchall {:try_start_0 .. :try_end_87} :catchall_88

    goto :goto_9c

    :catchall_88
    move-exception p0

    .line 548
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "saveBin: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ProgressEnh"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9c
    return-void
.end method

.method public static setChapterEnabled(Z)V
    .registers 4

    .line 155
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 156
    :cond_7
    sput-boolean p0, Laurabuyfix/ProgressEnhance;->sChapterOn:Z

    .line 157
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ProgressEnhance;->sPrefReadMs:J

    .line 159
    :try_start_f
    invoke-static {}, Laurabuyfix/ProgressEnhance;->ctx()Landroid/content/Context;

    move-result-object v0

    const-string v1, "aura_qq_progress"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 160
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "chapter_enabled"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_27

    :catchall_27
    const/4 p0, 0x1

    .line 163
    sput-boolean p0, Laurabuyfix/ProgressEnhance;->sDirty:Z

    .line 164
    invoke-static {}, Laurabuyfix/ProgressEnhance;->requestPersistAsync()V

    .line 165
    invoke-static {}, Laurabuyfix/AuraProgress;->scheduleFrames()V

    return-void
.end method

.method public static setWaveEnabled(Z)V
    .registers 4

    .line 141
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 142
    :cond_7
    sput-boolean p0, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ProgressEnhance;->sPrefReadMs:J

    .line 145
    :try_start_f
    invoke-static {}, Laurabuyfix/ProgressEnhance;->ctx()Landroid/content/Context;

    move-result-object v0

    const-string v1, "aura_qq_progress"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 146
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wave_enabled"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_27

    :catchall_27
    const/4 p0, 0x1

    .line 149
    sput-boolean p0, Laurabuyfix/ProgressEnhance;->sDirty:Z

    .line 150
    invoke-static {}, Laurabuyfix/ProgressEnhance;->requestPersistAsync()V

    .line 151
    invoke-static {}, Laurabuyfix/AuraProgress;->scheduleFrames()V

    return-void
.end method

.method private static stState(Ljava/lang/String;Z)Ljava/lang/Object;
    .registers 4

    .line 170
    sget-object v0, Laurabuyfix/ProgressEnhance;->sStates:Ljava/util/Map;

    monitor-enter v0

    .line 171
    :try_start_3
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_1a

    if-nez v1, :cond_18

    .line 174
    :try_start_9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 175
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_15

    goto :goto_18

    .line 177
    :catchall_15
    :try_start_15
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 180
    :cond_18
    :goto_18
    monitor-exit v0

    return-object v1

    :catchall_1a
    move-exception p0

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method private static tickTrack(F)V
    .registers 11

    .line 417
    sput p0, Laurabuyfix/ProgressEnhance;->sProg:F

    .line 418
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_9

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 419
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 420
    sget-wide v2, Laurabuyfix/ProgressEnhance;->sLastTrackQueryMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_18

    return-void

    .line 421
    :cond_18
    sput-wide v0, Laurabuyfix/ProgressEnhance;->sLastTrackQueryMs:J

    .line 423
    :try_start_1a
    sget-object v2, Laurabuyfix/ProgressEnhance;->mCurrent:Ljava/lang/reflect/Method;

    if-nez v2, :cond_1f

    return-void

    :cond_1f
    const/4 v3, 0x0

    .line 424
    invoke-virtual {v2, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_27

    return-void

    .line 426
    :cond_27
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/ProgressEnhance;->ensureTrackFields(Ljava/lang/Class;)V

    .line 427
    sget-object v3, Laurabuyfix/ProgressEnhance;->fMid:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_3b

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3d

    :cond_3b
    const-string v3, ""

    :goto_3d
    if-eqz v3, :cond_4d

    .line 428
    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_5c

    .line 429
    :cond_4d
    sget-object v3, Laurabuyfix/ProgressEnhance;->fKey:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_5a

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5c

    :cond_5a
    const-string v3, ""

    :cond_5c
    :goto_5c
    if-eqz v3, :cond_6c

    .line 431
    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_7b

    .line 432
    :cond_6c
    sget-object v3, Laurabuyfix/ProgressEnhance;->fId:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_79

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7b

    :cond_79
    const-string v3, "empty"

    .line 434
    :cond_7b
    :goto_7b
    sget-object v4, Laurabuyfix/ProgressEnhance;->fDur:Ljava/lang/reflect/Field;

    sget-object v5, Laurabuyfix/ProgressEnhance;->mDurGetter:Ljava/lang/reflect/Method;

    invoke-static {v4, v5, v2}, Laurabuyfix/ProgressEnhance;->readLongField(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)J

    move-result-wide v4

    .line 435
    sget-object v6, Laurabuyfix/ProgressEnhance;->fPos:Ljava/lang/reflect/Field;

    sget-object v7, Laurabuyfix/ProgressEnhance;->mPosGetter:Ljava/lang/reflect/Method;

    invoke-static {v6, v7, v2}, Laurabuyfix/ProgressEnhance;->readLongField(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v2, v4, v8

    if-lez v2, :cond_92

    goto :goto_93

    :cond_92
    move-wide v4, v8

    .line 436
    :goto_93
    sput-wide v4, Laurabuyfix/ProgressEnhance;->sDurMs:J

    cmp-long v2, v6, v8

    if-lez v2, :cond_9a

    goto :goto_9f

    .line 437
    :cond_9a
    sget-wide v4, Laurabuyfix/ProgressEnhance;->sDurMs:J

    long-to-float v2, v4

    mul-float/2addr p0, v2

    float-to-long v6, p0

    :goto_9f
    sput-wide v6, Laurabuyfix/ProgressEnhance;->sPosMs:J

    .line 439
    sget-object p0, Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_ad

    sget-object p0, Laurabuyfix/ProgressEnhance;->sLoadedKey:Ljava/lang/String;

    if-nez p0, :cond_d8

    .line 440
    :cond_ad
    sput-object v3, Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;

    .line 441
    sput-object v3, Laurabuyfix/ProgressEnhance;->sLoadedKey:Ljava/lang/String;

    const/16 p0, 0xf0

    .line 442
    new-array p0, p0, [B

    sput-object p0, Laurabuyfix/ProgressEnhance;->sWave:[B

    const/4 p0, 0x0

    .line 443
    new-array v2, p0, [F

    sput-object v2, Laurabuyfix/ProgressEnhance;->sChapterFracs:[F

    .line 444
    new-array v2, p0, [F

    sput-object v2, Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F

    .line 445
    sget-object v2, Laurabuyfix/ProgressEnhance;->PCM_LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_c3
    .catchall {:try_start_1a .. :try_end_c3} :catchall_105

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    .line 446
    :try_start_c5
    sput-wide v4, Laurabuyfix/ProgressEnhance;->sPcmClockSec:D

    .line 447
    sget-object v4, Laurabuyfix/ProgressEnhance;->sSecSum:[F

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 448
    sget-object v4, Laurabuyfix/ProgressEnhance;->sSecCnt:[I

    invoke-static {v4, p0}, Ljava/util/Arrays;->fill([II)V

    .line 449
    monitor-exit v2
    :try_end_d3
    .catchall {:try_start_c5 .. :try_end_d3} :catchall_102

    .line 450
    :try_start_d3
    sget-wide v4, Laurabuyfix/ProgressEnhance;->sDurMs:J

    invoke-static {v3, v4, v5}, Laurabuyfix/ProgressEnhance;->loadAsync(Ljava/lang/String;J)V

    .line 452
    :cond_d8
    sget-boolean p0, Laurabuyfix/ProgressEnhance;->sDirty:Z

    if-eqz p0, :cond_ec

    sget-wide v2, Laurabuyfix/ProgressEnhance;->sLastSaveMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long p0, v2, v4

    if-lez p0, :cond_ec

    .line 453
    sput-wide v0, Laurabuyfix/ProgressEnhance;->sLastSaveMs:J

    .line 454
    invoke-static {}, Laurabuyfix/ProgressEnhance;->requestPersistAsync()V

    goto :goto_119

    .line 455
    :cond_ec
    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result p0

    if-eqz p0, :cond_119

    sget-wide v2, Laurabuyfix/ProgressEnhance;->sLastAnalyzeMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1b58

    cmp-long p0, v2, v4

    if-lez p0, :cond_119

    .line 456
    sput-wide v0, Laurabuyfix/ProgressEnhance;->sLastAnalyzeMs:J

    .line 457
    invoke-static {}, Laurabuyfix/ProgressEnhance;->requestPersistAsync()V
    :try_end_101
    .catchall {:try_start_d3 .. :try_end_101} :catchall_105

    goto :goto_119

    :catchall_102
    move-exception p0

    .line 449
    :try_start_103
    monitor-exit v2
    :try_end_104
    .catchall {:try_start_103 .. :try_end_104} :catchall_102

    :try_start_104
    throw p0
    :try_end_105
    .catchall {:try_start_104 .. :try_end_105} :catchall_105

    :catchall_105
    move-exception p0

    .line 460
    const-string v0, "ProgressEnh"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tickTrack: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_119
    :goto_119
    return-void
.end method

.method private static updateAudioTrackInfo(Ljava/lang/Object;)V
    .registers 5

    .line 316
    const-string v0, "a"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Laurabuyfix/ProgressEnhance;->sAtInfoMs:J

    const/4 v1, 0x1

    .line 318
    :try_start_9
    sget-object v2, Laurabuyfix/ProgressEnhance;->fSinkTrack:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_21

    .line 319
    :cond_17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ProgressEnhance;->fSinkTrack:Ljava/lang/reflect/Field;

    .line 321
    :cond_21
    sget-object v2, Laurabuyfix/ProgressEnhance;->fSinkTrack:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 322
    instance-of v3, v2, Landroid/media/AudioTrack;

    if-eqz v3, :cond_46

    .line 323
    check-cast v2, Landroid/media/AudioTrack;

    .line 324
    sput-object v2, Laurabuyfix/ProgressEnhance;->sCachedAt:Landroid/media/AudioTrack;

    .line 325
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v3

    sput v3, Laurabuyfix/ProgressEnhance;->sPlayState:I

    .line 326
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result v3

    sput v3, Laurabuyfix/ProgressEnhance;->sSampleRate:I

    .line 327
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getChannelCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Laurabuyfix/ProgressEnhance;->sChannels:I

    goto :goto_4b

    .line 329
    :cond_46
    sput v1, Laurabuyfix/ProgressEnhance;->sPlayState:I
    :try_end_48
    .catchall {:try_start_9 .. :try_end_48} :catchall_49

    goto :goto_4b

    .line 332
    :catchall_49
    sput v1, Laurabuyfix/ProgressEnhance;->sPlayState:I

    .line 335
    :goto_4b
    :try_start_4b
    sget-object v2, Laurabuyfix/ProgressEnhance;->fSinkFmt:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_59

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_65

    .line 336
    :cond_59
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/ProgressEnhance;->fSinkFmt:Ljava/lang/reflect/Field;

    .line 338
    :cond_65
    sget-object v2, Laurabuyfix/ProgressEnhance;->fSinkFmt:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_8d

    .line 340
    sget-object v2, Laurabuyfix/ProgressEnhance;->fFmtEnc:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_7b

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_85

    .line 341
    :cond_7b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressEnhance;->fFmtEnc:Ljava/lang/reflect/Field;

    .line 343
    :cond_85
    sget-object v0, Laurabuyfix/ProgressEnhance;->fFmtEnc:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    sput p0, Laurabuyfix/ProgressEnhance;->sEnc:I
    :try_end_8d
    .catchall {:try_start_4b .. :try_end_8d} :catchall_8d

    .line 347
    :catchall_8d
    :cond_8d
    sget p0, Laurabuyfix/ProgressEnhance;->sEnc:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_a0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_9d

    const/16 v1, 0x16

    if-eq p0, v1, :cond_9d

    const/4 p0, 0x2

    .line 356
    sput p0, Laurabuyfix/ProgressEnhance;->sBps:I

    goto :goto_a2

    .line 353
    :cond_9d
    sput v0, Laurabuyfix/ProgressEnhance;->sBps:I

    goto :goto_a2

    .line 349
    :cond_a0
    sput v1, Laurabuyfix/ProgressEnhance;->sBps:I

    :goto_a2
    return-void
.end method

.method public static waveEnabled()Z
    .registers 4

    .line 129
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressEnhance;->init()V

    .line 130
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Laurabuyfix/ProgressEnhance;->sPrefReadMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_17

    invoke-static {}, Laurabuyfix/ProgressEnhance;->readPrefsNow()V

    .line 131
    :cond_17
    sget-boolean v0, Laurabuyfix/ProgressEnhance;->sWaveOn:Z

    return v0
.end method

.method private static withAlpha(II)I
    .registers 4

    const/16 v0, 0xff

    .line 731
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method
