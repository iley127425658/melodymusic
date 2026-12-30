.class public final Laurabuyfix/TrafficChart;
.super Ljava/lang/Object;
.source "TrafficChart.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/TrafficChart$TrafficBarView;,
        Laurabuyfix/TrafficChart$CatSnap;,
        Laurabuyfix/TrafficChart$Snap;
    }
.end annotation


# static fields
.field private static volatile BG:Landroid/os/Handler; = null

.field private static final CAT_LABELS:[Ljava/lang/String;

.field private static final DAY_FMT:Ljava/text/SimpleDateFormat;

.field private static final HOUR_FMT:Ljava/text/SimpleDateFormat;

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final RANGE_NAMES:[Ljava/lang/String;

.field private static final TAG_SP:Ljava/lang/String; = "aura_traffic_hist"

.field private static final TAG_UI:Ljava/lang/String; = "aura_traffic_ui"

.field private static mComposerK:Ljava/lang/reflect/Method;

.field private static mH21c:Ljava/lang/reflect/Method;

.field private static mPf2d:Ljava/lang/reflect/Method;

.field private static mToArgb:Ljava/lang/reflect/Method;

.field private static volatile mToArgbColor:Ljava/lang/reflect/Method;

.field private static sCardContent:Ljava/lang/Object;

.field private static volatile sColors:[I

.field private static sFactory:Ljava/lang/Object;

.field private static sLastRx:J

.field private static sLastTs:J

.field private static sLastTx:J

.field private static volatile sLiveView:Laurabuyfix/TrafficChart$TrafficBarView;

.field private static sMod:Ljava/lang/Object;

.field private static sProcBaseRx:J

.field private static sProcBaseTx:J

.field private static sRangeCb:Ljava/lang/Object;

.field private static sRangeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sRangeState:Ljava/lang/Object;

.field private static volatile sSamplerStarted:Z

.field private static final sSess:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation
.end field

.field private static sSessStartTs:J

.field private static sSpLoaded:Z

.field private static sUpdate:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 47
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/TrafficChart;->MAIN:Landroid/os/Handler;

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/TrafficChart;->LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 50
    sput-object v0, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 51
    sput-boolean v1, Laurabuyfix/TrafficChart;->sSamplerStarted:Z

    const-wide/16 v2, -0x1

    .line 54
    sput-wide v2, Laurabuyfix/TrafficChart;->sLastTs:J

    sput-wide v2, Laurabuyfix/TrafficChart;->sLastRx:J

    sput-wide v2, Laurabuyfix/TrafficChart;->sLastTx:J

    .line 55
    sput-wide v2, Laurabuyfix/TrafficChart;->sProcBaseRx:J

    sput-wide v2, Laurabuyfix/TrafficChart;->sProcBaseTx:J

    .line 56
    sput-boolean v1, Laurabuyfix/TrafficChart;->sSpLoaded:Z

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    .line 60
    sput-wide v2, Laurabuyfix/TrafficChart;->sSessStartTs:J

    .line 62
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMddHH"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v1, Laurabuyfix/TrafficChart;->HOUR_FMT:Ljava/text/SimpleDateFormat;

    .line 63
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v1, Laurabuyfix/TrafficChart;->DAY_FMT:Ljava/text/SimpleDateFormat;

    const-string v1, "\u8fd1 7 \u5929"

    const-string v2, "\u672c\u6b21\u8fd0\u884c"

    const-string v3, "\u4eca\u65e5"

    .line 65
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    const-string v2, "\u5728\u7ebf\u542c\u6b4c\u4e0e\u8bd5\u542c"

    const-string v3, "\u6b4c\u66f2\u4e0b\u8f7d\u4e0e\u7f13\u5b58"

    const-string v4, "\u5c01\u9762\u4e0e\u56fe\u7247"

    const-string v5, "\u6b4c\u8bcd\u4e0e\u9010\u5b57\u6b4c\u8bcd"

    const-string v6, "\u641c\u7d22\u4e0e\u6b4c\u5355\u63a8\u8350"

    const-string v7, "\u6a21\u578b\u4e0e\u8d44\u6e90\u66f4\u65b0"

    const-string v8, "\u5176\u4ed6\u7f51\u7edc\u6d88\u8017"

    .line 66
    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/TrafficChart;->CAT_LABELS:[Ljava/lang/String;

    .line 69
    sput-object v0, Laurabuyfix/TrafficChart;->sRangeList:Ljava/util/List;

    .line 72
    sput-object v0, Laurabuyfix/TrafficChart;->mH21c:Ljava/lang/reflect/Method;

    sput-object v0, Laurabuyfix/TrafficChart;->mPf2d:Ljava/lang/reflect/Method;

    sput-object v0, Laurabuyfix/TrafficChart;->mComposerK:Ljava/lang/reflect/Method;

    sput-object v0, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    .line 73
    sput-object v0, Laurabuyfix/TrafficChart;->sRangeState:Ljava/lang/Object;

    sput-object v0, Laurabuyfix/TrafficChart;->sRangeCb:Ljava/lang/Object;

    sput-object v0, Laurabuyfix/TrafficChart;->sCardContent:Ljava/lang/Object;

    .line 74
    sput-object v0, Laurabuyfix/TrafficChart;->sFactory:Ljava/lang/Object;

    sput-object v0, Laurabuyfix/TrafficChart;->sUpdate:Ljava/lang/Object;

    sput-object v0, Laurabuyfix/TrafficChart;->sMod:Ljava/lang/Object;

    .line 75
    sput-object v0, Laurabuyfix/TrafficChart;->sColors:[I

    .line 229
    sput-object v0, Laurabuyfix/TrafficChart;->sLiveView:Laurabuyfix/TrafficChart$TrafficBarView;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->sCardContent:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->mH21c:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1300()I
    .locals 1

    .line 42
    invoke-static {}, Laurabuyfix/TrafficChart;->readRange()I

    move-result v0

    return v0
.end method

.method static synthetic access$1400()V
    .locals 0

    .line 42
    invoke-static {}, Laurabuyfix/TrafficChart;->startSampler()V

    return-void
.end method

.method static synthetic access$1500()Landroid/os/Handler;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1600()Landroid/os/Handler;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1700(Landroid/content/Context;I)Laurabuyfix/TrafficChart$CatSnap;
    .locals 0

    .line 42
    invoke-static {p0, p1}, Laurabuyfix/TrafficChart;->buildCatSnap(Landroid/content/Context;I)Laurabuyfix/TrafficChart$CatSnap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/Object;)I
    .locals 0

    .line 42
    invoke-static {p0}, Laurabuyfix/TrafficChart;->resolveIndex(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2000(J)Ljava/lang/String;
    .locals 0

    .line 42
    invoke-static {p0, p1}, Laurabuyfix/TrafficChart;->fmtBytes(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100()[Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->CAT_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(I)V
    .locals 0

    .line 42
    invoke-static {p0}, Laurabuyfix/TrafficChart;->saveRange(I)V

    return-void
.end method

.method static synthetic access$400()Ljava/lang/Object;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->sRangeState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$500()V
    .locals 0

    .line 42
    invoke-static {}, Laurabuyfix/TrafficChart;->refreshLiveViews()V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 42
    invoke-static {p0}, Laurabuyfix/TrafficChart;->renderCardInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$700()[I
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->sColors:[I

    return-object v0
.end method

.method static synthetic access$800()Laurabuyfix/TrafficChart$TrafficBarView;
    .locals 1

    .line 42
    sget-object v0, Laurabuyfix/TrafficChart;->sLiveView:Laurabuyfix/TrafficChart$TrafficBarView;

    return-object v0
.end method

.method static synthetic access$802(Laurabuyfix/TrafficChart$TrafficBarView;)Laurabuyfix/TrafficChart$TrafficBarView;
    .locals 0

    .line 42
    sput-object p0, Laurabuyfix/TrafficChart;->sLiveView:Laurabuyfix/TrafficChart$TrafficBarView;

    return-object p0
.end method

.method static synthetic access$900()V
    .locals 0

    .line 42
    invoke-static {}, Laurabuyfix/TrafficChart;->sampleNow()V

    return-void
.end method

.method private static buildCatSnap(Landroid/content/Context;I)Laurabuyfix/TrafficChart$CatSnap;
    .locals 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 571
    invoke-static {p1, v1, v0}, Laurabuyfix/TrafficChart;->clamp(III)I

    move-result p1

    .line 572
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 573
    :try_start_0
    invoke-static {}, Laurabuyfix/TrafficChart;->sampleNow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 574
    :catchall_0
    :try_start_1
    invoke-static {p0, v2, v3}, Laurabuyfix/NetMeter;->flush(Landroid/content/Context;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 576
    :catchall_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 577
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v2, 0xb

    .line 578
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 579
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 580
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xe

    .line 581
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 582
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-wide/32 v4, 0x1ee62800

    sub-long/2addr v2, v4

    .line 585
    :cond_0
    new-instance v0, Laurabuyfix/TrafficChart$CatSnap;

    const/4 v4, 0x0

    invoke-direct {v0, v4}, Laurabuyfix/TrafficChart$CatSnap;-><init>(Laurabuyfix/TrafficChart$1;)V

    .line 586
    iput p1, v0, Laurabuyfix/TrafficChart$CatSnap;->range:I

    .line 587
    invoke-static {p0, p1, v2, v3}, Laurabuyfix/NetMeter;->queryTotals(Landroid/content/Context;IJ)[J

    move-result-object v2

    iput-object v2, v0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    .line 589
    invoke-static {p0, p1}, Laurabuyfix/TrafficChart;->buildUidSnap(Landroid/content/Context;I)Laurabuyfix/TrafficChart$Snap;

    move-result-object p0

    .line 590
    iget-wide v2, p0, Laurabuyfix/TrafficChart$Snap;->totalRx:J

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v0, Laurabuyfix/TrafficChart$CatSnap;->totalRx:J

    .line 591
    iget-wide v2, p0, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v0, Laurabuyfix/TrafficChart$CatSnap;->totalTx:J

    .line 592
    iget-wide v2, p0, Laurabuyfix/TrafficChart$Snap;->wifi:J

    iput-wide v2, v0, Laurabuyfix/TrafficChart$CatSnap;->wifi:J

    iget-wide v2, p0, Laurabuyfix/TrafficChart$Snap;->mobile:J

    iput-wide v2, v0, Laurabuyfix/TrafficChart$CatSnap;->mobile:J

    .line 593
    iget-boolean p1, p0, Laurabuyfix/TrafficChart$Snap;->perm:Z

    iput-boolean p1, v0, Laurabuyfix/TrafficChart$CatSnap;->perm:Z

    iget-boolean p0, p0, Laurabuyfix/TrafficChart$Snap;->fromSystem:Z

    iput-boolean p0, v0, Laurabuyfix/TrafficChart$CatSnap;->fromSystem:Z

    move-wide p0, v4

    .line 597
    :goto_0
    iget-object v2, v0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 598
    iget-object v2, v0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    aget-wide v2, v2, v1

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    iget-object v2, v0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    aput-wide v4, v2, v1

    .line 599
    :cond_1
    iget-object v2, v0, Laurabuyfix/TrafficChart$CatSnap;->cats:[J

    aget-wide v2, v2, v1

    add-long/2addr p0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 601
    :cond_2
    iput-wide p0, v0, Laurabuyfix/TrafficChart$CatSnap;->sumCat:J

    return-object v0
.end method

.method private static buildUidSnap(Landroid/content/Context;I)Laurabuyfix/TrafficChart$Snap;
    .locals 13

    .line 451
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 452
    new-instance v2, Laurabuyfix/TrafficChart$Snap;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Laurabuyfix/TrafficChart$Snap;-><init>(Laurabuyfix/TrafficChart$1;)V

    .line 453
    invoke-static {p0}, Laurabuyfix/DiagCenter;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, v2, Laurabuyfix/TrafficChart$Snap;->perm:Z

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne p1, v3, :cond_4

    .line 457
    invoke-static {}, Laurabuyfix/TrafficChart;->safeUidRx()J

    move-result-wide p0

    invoke-static {}, Laurabuyfix/TrafficChart;->safeUidTx()J

    move-result-wide v0

    .line 458
    sget-object v3, Laurabuyfix/TrafficChart;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 459
    :try_start_0
    sget-wide v5, Laurabuyfix/TrafficChart;->sProcBaseRx:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-ltz v5, :cond_0

    sget-wide v5, Laurabuyfix/TrafficChart;->sProcBaseTx:J

    cmp-long v5, v5, v7

    if-gez v5, :cond_3

    :cond_0
    cmp-long v5, p0, v7

    if-lez v5, :cond_1

    move-wide v5, p0

    goto :goto_0

    :cond_1
    move-wide v5, v7

    .line 460
    :goto_0
    sput-wide v5, Laurabuyfix/TrafficChart;->sProcBaseRx:J

    cmp-long v5, v0, v7

    if-lez v5, :cond_2

    move-wide v5, v0

    goto :goto_1

    :cond_2
    move-wide v5, v7

    .line 461
    :goto_1
    sput-wide v5, Laurabuyfix/TrafficChart;->sProcBaseTx:J

    .line 463
    :cond_3
    sget-wide v5, Laurabuyfix/TrafficChart;->sProcBaseRx:J

    sub-long/2addr p0, v5

    invoke-static {v7, v8, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    iput-wide p0, v2, Laurabuyfix/TrafficChart$Snap;->totalRx:J

    .line 464
    sget-wide p0, Laurabuyfix/TrafficChart;->sProcBaseTx:J

    sub-long/2addr v0, p0

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    iput-wide p0, v2, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    .line 465
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 466
    iput-boolean v4, v2, Laurabuyfix/TrafficChart$Snap;->fromSystem:Z

    return-object v2

    :catchall_0
    move-exception p0

    .line 465
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_4
    if-nez p1, :cond_5

    const/16 v3, 0x18

    goto :goto_2

    :cond_5
    const/4 v3, 0x7

    .line 471
    :goto_2
    new-array v5, v3, [J

    new-array v6, v3, [J

    .line 472
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 473
    invoke-virtual {v7, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v8, 0xb

    .line 474
    invoke-virtual {v7, v8, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xc

    .line 475
    invoke-virtual {v7, v8, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xd

    .line 476
    invoke-virtual {v7, v8, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xe

    .line 477
    invoke-virtual {v7, v8, v4}, Ljava/util/Calendar;->set(II)V

    .line 478
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    if-nez p1, :cond_6

    move p1, v4

    :goto_3
    if-ge p1, v3, :cond_7

    int-to-long v0, p1

    const-wide/32 v9, 0x36ee80

    mul-long/2addr v0, v9

    add-long/2addr v0, v7

    .line 481
    aput-wide v0, v5, p1

    add-long/2addr v0, v9

    .line 482
    aput-wide v0, v6, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_6
    move p1, v4

    :goto_4
    if-ge p1, v3, :cond_7

    rsub-int/lit8 v9, p1, 0x6

    int-to-long v9, v9

    const-wide/32 v11, 0x5265c00

    mul-long/2addr v9, v11

    sub-long v9, v7, v9

    .line 488
    aput-wide v9, v5, p1

    add-long/2addr v9, v11

    .line 489
    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    aput-wide v9, v6, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 494
    :cond_7
    iget-boolean p1, v2, Laurabuyfix/TrafficChart$Snap;->perm:Z

    if-eqz p1, :cond_8

    invoke-static {p0, v5, v6, v2}, Laurabuyfix/TrafficChart;->querySystem(Landroid/content/Context;[J[JLaurabuyfix/TrafficChart$Snap;)Z

    move-result v4

    :cond_8
    if-nez v4, :cond_9

    .line 495
    invoke-static {p0, v5, v6, v2}, Laurabuyfix/TrafficChart;->fillFromLocalSp(Landroid/content/Context;[J[JLaurabuyfix/TrafficChart$Snap;)V

    :cond_9
    return-object v2
.end method

.method private static clamp(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static dayKey(J)Ljava/lang/String;
    .locals 2

    .line 407
    sget-object v0, Laurabuyfix/TrafficChart;->DAY_FMT:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static distributeRange(JJJJLjava/util/Map;Ljava/util/Map;)V
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJJJ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;)V"
        }
    .end annotation

    move-wide/from16 v0, p2

    move-object/from16 v2, p8

    move-object/from16 v3, p9

    cmp-long v4, v0, p0

    if-gtz v4, :cond_0

    return-void

    .line 381
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    move-wide/from16 v5, p0

    :goto_0
    cmp-long v7, v5, v0

    if-gez v7, :cond_3

    .line 384
    invoke-virtual {v4, v5, v6}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v7, 0xc

    const/4 v8, 0x0

    .line 385
    invoke-virtual {v4, v7, v8}, Ljava/util/Calendar;->set(II)V

    const/16 v7, 0xd

    .line 386
    invoke-virtual {v4, v7, v8}, Ljava/util/Calendar;->set(II)V

    const/16 v7, 0xe

    .line 387
    invoke-virtual {v4, v7, v8}, Ljava/util/Calendar;->set(II)V

    .line 388
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v9

    const-wide/32 v11, 0x36ee80

    add-long/2addr v9, v11

    .line 389
    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    sub-long v11, v9, v5

    long-to-double v11, v11

    sub-long v13, v0, p0

    long-to-double v13, v13

    div-double/2addr v11, v13

    .line 391
    invoke-static {v5, v6}, Laurabuyfix/TrafficChart;->hourKey(J)Ljava/lang/String;

    move-result-object v7

    .line 392
    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [J

    const/4 v14, 0x2

    if-nez v13, :cond_1

    new-array v13, v14, [J

    .line 393
    invoke-interface {v2, v7, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    :cond_1
    aget-wide v15, v13, v8

    move-wide/from16 v17, v9

    move-wide/from16 v19, v15

    move-wide/from16 v8, p4

    long-to-double v14, v8

    mul-double/2addr v14, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v21

    add-long v19, v19, v21

    const/4 v7, 0x0

    aput-wide v19, v13, v7

    const/16 v16, 0x1

    .line 395
    aget-wide v19, v13, v16

    move-wide/from16 v7, p6

    long-to-double v9, v7

    mul-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    add-long v19, v19, v11

    aput-wide v19, v13, v16

    .line 397
    invoke-static {v5, v6}, Laurabuyfix/TrafficChart;->dayKey(J)Ljava/lang/String;

    move-result-object v5

    .line 398
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [J

    if-nez v6, :cond_2

    const/4 v11, 0x2

    new-array v6, v11, [J

    .line 399
    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v5, 0x0

    .line 400
    aget-wide v11, v6, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    add-long/2addr v11, v13

    aput-wide v11, v6, v5

    .line 401
    aget-wide v11, v6, v16

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    add-long/2addr v11, v9

    aput-wide v11, v6, v16

    move-wide/from16 v5, v17

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private static declared-synchronized ensurePreflight(Ljava/lang/Object;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-class v0, Laurabuyfix/TrafficChart;

    monitor-enter v0

    .line 136
    :try_start_0
    sget-object v1, Laurabuyfix/TrafficChart;->sRangeState:Ljava/lang/Object;

    if-nez v1, :cond_0

    .line 137
    invoke-static {}, Laurabuyfix/TrafficChart;->readSavedRange()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/TrafficChart;->sRangeState:Ljava/lang/Object;

    .line 139
    :cond_0
    sget-object v1, Laurabuyfix/TrafficChart;->sRangeList:Ljava/util/List;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v1, Laurabuyfix/TrafficChart;->sRangeList:Ljava/util/List;

    .line 140
    :cond_1
    sget-object v1, Laurabuyfix/TrafficChart;->mH21c:Ljava/lang/reflect/Method;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v1, :cond_2

    const-string v1, "h21"

    .line 141
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v7, "c"

    new-array v8, v4, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v6

    const-string v9, "cd2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v5

    const-string v9, "yd2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v8, v3

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v2

    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/TrafficChart;->mH21c:Ljava/lang/reflect/Method;

    .line 143
    :cond_2
    sget-object v1, Laurabuyfix/TrafficChart;->mPf2d:Ljava/lang/reflect/Method;

    if-nez v1, :cond_3

    const-string v1, "pf2"

    .line 144
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v7, "d"

    const/16 v8, 0xc

    new-array v8, v8, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v6

    const-class v9, Ljava/util/List;

    aput-object v9, v8, v5

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v3

    const-string v3, "kf4"

    .line 145
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v8, v2

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v8, v4

    const-string v2, "b70"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v8, v3

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x6

    aput-object v2, v8, v3

    const-class v2, Ljava/util/Set;

    const/4 v3, 0x7

    aput-object v2, v8, v3

    const-string v2, "nc2"

    .line 146
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v8, v3

    const-string v2, "yd2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x9

    aput-object v2, v8, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v3, 0xa

    aput-object v2, v8, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v3, 0xb

    aput-object v2, v8, v3

    .line 144
    invoke-virtual {v1, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/TrafficChart;->mPf2d:Ljava/lang/reflect/Method;

    .line 148
    :cond_3
    sget-object v1, Laurabuyfix/TrafficChart;->mComposerK:Ljava/lang/reflect/Method;

    if-nez v1, :cond_4

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v1, "k"

    new-array v2, v5, [Ljava/lang/Class;

    const-string v3, "so5"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->mComposerK:Ljava/lang/reflect/Method;

    .line 151
    :cond_4
    sget-object p0, Laurabuyfix/TrafficChart;->sRangeCb:Ljava/lang/Object;

    if-nez p0, :cond_5

    .line 152
    new-instance p0, Laurabuyfix/TrafficChart$2;

    invoke-direct {p0}, Laurabuyfix/TrafficChart$2;-><init>()V

    invoke-static {p0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->sRangeCb:Ljava/lang/Object;

    .line 163
    :cond_5
    sget-object p0, Laurabuyfix/TrafficChart;->sCardContent:Ljava/lang/Object;

    if-nez p0, :cond_6

    const-string p0, "cd2"

    .line 164
    invoke-static {p0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "yd2"

    .line 165
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 166
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Class;

    move-result-object p0

    new-instance v3, Laurabuyfix/TrafficChart$3;

    invoke-direct {v3, v1}, Laurabuyfix/TrafficChart$3;-><init>(Ljava/lang/Class;)V

    invoke-static {v2, p0, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->sCardContent:Ljava/lang/Object;

    .line 195
    :cond_6
    sget-object p0, Laurabuyfix/TrafficChart;->sFactory:Ljava/lang/Object;

    if-eqz p0, :cond_7

    sget-object p0, Laurabuyfix/TrafficChart;->sUpdate:Ljava/lang/Object;

    if-eqz p0, :cond_7

    sget-object p0, Laurabuyfix/TrafficChart;->sMod:Ljava/lang/Object;

    if-nez p0, :cond_8

    .line 196
    :cond_7
    new-instance p0, Laurabuyfix/TrafficChart$4;

    invoke-direct {p0}, Laurabuyfix/TrafficChart$4;-><init>()V

    invoke-static {p0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->sFactory:Ljava/lang/Object;

    .line 202
    new-instance p0, Laurabuyfix/TrafficChart$5;

    invoke-direct {p0}, Laurabuyfix/TrafficChart$5;-><init>()V

    invoke-static {p0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->sUpdate:Ljava/lang/Object;

    const/high16 p0, 0x3f800000    # 1.0f

    .line 213
    invoke-static {p0}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/TrafficChart;->sMod:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 215
    :cond_8
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static fillFromLocalSp(Landroid/content/Context;[J[JLaurabuyfix/TrafficChart$Snap;)V
    .locals 9

    .line 529
    invoke-static {}, Laurabuyfix/TrafficChart;->sampleNow()V

    const-string v0, "aura_traffic_hist"

    const/4 v1, 0x0

    .line 530
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "h"

    const-string v2, ""

    .line 531
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/TrafficChart;->parseBuckets(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "d"

    .line 532
    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/TrafficChart;->parseBuckets(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 533
    array-length v2, p2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-wide v4, p2, v2

    aget-wide v6, p1, v1

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xa4cb800

    cmp-long p2, v4, v6

    if-lez p2, :cond_0

    move p2, v3

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    move v2, v1

    .line 534
    :goto_1
    array-length v4, p1

    if-ge v2, v4, :cond_3

    if-eqz p2, :cond_1

    .line 535
    aget-wide v4, p1, v2

    invoke-static {v4, v5}, Laurabuyfix/TrafficChart;->dayKey(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_2

    :cond_1
    aget-wide v4, p1, v2

    invoke-static {v4, v5}, Laurabuyfix/TrafficChart;->hourKey(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_2
    check-cast v4, [J

    if-eqz v4, :cond_2

    .line 537
    iget-wide v5, p3, Laurabuyfix/TrafficChart$Snap;->totalRx:J

    aget-wide v7, v4, v1

    add-long/2addr v5, v7

    iput-wide v5, p3, Laurabuyfix/TrafficChart$Snap;->totalRx:J

    iget-wide v5, p3, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    aget-wide v7, v4, v3

    add-long/2addr v5, v7

    iput-wide v5, p3, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 540
    :cond_3
    iput-boolean v1, p3, Laurabuyfix/TrafficChart$Snap;->fromSystem:Z

    return-void
.end method

.method private static fmtBytes(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    move-wide p0, v0

    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    .line 607
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " B"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    long-to-double p0, p0

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v0

    cmpg-double v2, p0, v0

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    if-gez v2, :cond_3

    .line 609
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    cmpg-double v1, p0, v3

    if-gez v1, :cond_2

    const-string v1, "%.1f KB"

    goto :goto_0

    :cond_2
    const-string v1, "%.0f KB"

    :goto_0
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    div-double/2addr p0, v0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_5

    .line 611
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    cmpg-double v1, p0, v3

    if-gez v1, :cond_4

    const-string v1, "%.2f MB"

    goto :goto_1

    :cond_4
    const-string v1, "%.1f MB"

    :goto_1
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 612
    :cond_5
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f GB"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hourKey(J)Ljava/lang/String;
    .locals 2

    .line 406
    sget-object v0, Laurabuyfix/TrafficChart;->HOUR_FMT:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static interpSession(J)[J
    .locals 14

    .line 544
    sget-object v0, Laurabuyfix/TrafficChart;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 545
    :try_start_0
    sget-object v1, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_0

    new-array p0, v3, [J

    .line 546
    fill-array-data p0, :array_0

    monitor-exit v0

    return-object p0

    :cond_0
    const/4 v4, 0x0

    .line 547
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 548
    aget-wide v5, v1, v4

    cmp-long v5, p0, v5

    const/4 v6, 0x1

    if-gtz v5, :cond_1

    new-array p0, v3, [J

    aget-wide v7, v1, v6

    aput-wide v7, p0, v4

    aget-wide v1, v1, v3

    aput-wide v1, p0, v6

    monitor-exit v0

    return-object p0

    :cond_1
    move v1, v6

    :goto_0
    if-ge v1, v2, :cond_3

    .line 550
    sget-object v5, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [J

    .line 551
    aget-wide v8, v7, v4

    cmp-long v8, p0, v8

    if-gtz v8, :cond_2

    sub-int/2addr v1, v6

    .line 552
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 553
    aget-wide v8, v1, v4

    sub-long/2addr p0, v8

    long-to-double p0, p0

    aget-wide v10, v7, v4

    sub-long/2addr v10, v8

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-double v8, v8

    div-double/2addr p0, v8

    new-array v2, v3, [J

    .line 554
    aget-wide v8, v1, v6

    long-to-double v10, v8

    aget-wide v12, v7, v6

    sub-long/2addr v12, v8

    long-to-double v8, v12

    mul-double/2addr v8, p0

    add-double/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    aput-wide v8, v2, v4

    aget-wide v4, v1, v3

    long-to-double v8, v4

    aget-wide v10, v7, v3

    sub-long/2addr v10, v4

    long-to-double v3, v10

    mul-double/2addr v3, p0

    add-double/2addr v8, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    aput-wide p0, v2, v6

    monitor-exit v0

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 557
    :cond_3
    sget-object p0, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    sub-int/2addr v2, v6

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    new-array p1, v3, [J

    .line 558
    aget-wide v1, p0, v6

    aput-wide v1, p1, v4

    aget-wide v1, p0, v3

    aput-wide v1, p1, v6

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    .line 559
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    nop

    :array_0
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method private static parseBuckets(Ljava/lang/String;)Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation

    .line 410
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p0, :cond_2

    .line 411
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const-string v1, ","

    .line 412
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 413
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    :try_start_0
    const-string v5, ":"

    .line 415
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 416
    array-length v5, v4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 417
    :cond_1
    aget-object v5, v4, v2

    const/4 v6, 0x2

    new-array v7, v6, [J

    const/4 v8, 0x1

    aget-object v9, v4, v8

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    aput-wide v9, v7, v2

    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    aput-wide v9, v7, v8

    invoke-interface {v0, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-object v0
.end method

.method private static pruneOld(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation

    .line 433
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 434
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 435
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static querySystem(Landroid/content/Context;[J[JLaurabuyfix/TrafficChart$Snap;)Z
    .locals 20

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const-string v2, "netstats"

    move-object/from16 v3, p0

    .line 500
    invoke-virtual {v3, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/usage/NetworkStatsManager;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 502
    :cond_0
    aget-wide v11, p1, v3

    array-length v4, v0

    const/4 v13, 0x1

    sub-int/2addr v4, v13

    aget-wide v4, v0, v4

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    .line 504
    filled-new-array {v13, v3}, [I

    move-result-object v0

    move v10, v3

    move/from16 v16, v10

    :goto_0
    const/4 v3, 0x2

    if-ge v10, v3, :cond_8

    const/16 v17, 0x0

    .line 508
    :try_start_0
    aget v4, v0, v10

    const/4 v5, 0x0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v18
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object v3, v2

    move-wide v6, v11

    move-wide v8, v14

    move/from16 v19, v10

    move/from16 v10, v18

    :try_start_1
    invoke-virtual/range {v3 .. v10}, Landroid/app/usage/NetworkStatsManager;->queryDetailsForUid(ILjava/lang/String;JJI)Landroid/app/usage/NetworkStats;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    if-nez v3, :cond_2

    if-eqz v3, :cond_1

    .line 521
    :try_start_2
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_1
    move/from16 v16, v13

    move-wide/from16 p1, v14

    goto :goto_5

    .line 510
    :cond_2
    :try_start_3
    new-instance v4, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v4}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 511
    :goto_1
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 512
    invoke-virtual {v3, v4}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_3

    .line 513
    :cond_3
    invoke-virtual {v4}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v5

    invoke-virtual {v4}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v7

    .line 514
    iget-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->totalRx:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-wide/from16 p1, v14

    const-wide/16 v13, 0x0

    :try_start_4
    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v17

    add-long v9, v9, v17

    iput-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->totalRx:J

    .line 515
    iget-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v17

    add-long v9, v9, v17

    iput-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->totalTx:J

    if-nez v19, :cond_4

    .line 516
    iget-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->wifi:J

    add-long/2addr v5, v7

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v9, v5

    iput-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->wifi:J

    goto :goto_2

    :cond_4
    iget-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->mobile:J

    add-long/2addr v5, v7

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v9, v5

    iput-wide v9, v1, Laurabuyfix/TrafficChart$Snap;->mobile:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :goto_2
    move-wide/from16 v14, p1

    const/4 v13, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    move-wide/from16 p1, v14

    if-eqz v3, :cond_6

    .line 521
    :try_start_5
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    :cond_6
    const/16 v16, 0x1

    goto :goto_5

    :catchall_2
    move-wide/from16 p1, v14

    :catchall_3
    move-object/from16 v17, v3

    goto :goto_4

    :catchall_4
    move/from16 v19, v10

    :catchall_5
    move-wide/from16 p1, v14

    :goto_4
    if-eqz v17, :cond_7

    :try_start_6
    invoke-virtual/range {v17 .. v17}, Landroid/app/usage/NetworkStats;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catchall_6
    :cond_7
    :goto_5
    add-int/lit8 v10, v19, 0x1

    move-wide/from16 v14, p1

    const/4 v13, 0x1

    goto/16 :goto_0

    :cond_8
    if-eqz v16, :cond_9

    const/4 v0, 0x1

    .line 524
    iput-boolean v0, v1, Laurabuyfix/TrafficChart$Snap;->fromSystem:Z

    :cond_9
    return v16
.end method

.method private static readRange()I
    .locals 3

    .line 115
    sget-object v0, Laurabuyfix/TrafficChart;->sRangeState:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 117
    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 118
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sget-object v1, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Laurabuyfix/TrafficChart;->clamp(III)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 121
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/TrafficChart;->readSavedRange()I

    move-result v0

    return v0
.end method

.method private static readSavedRange()I
    .locals 3

    const/4 v0, 0x0

    .line 126
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "aura_traffic_ui"

    .line 128
    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tab"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 129
    sget-object v2, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v0, v2}, Laurabuyfix/TrafficChart;->clamp(III)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return v0
.end method

.method private static readThemeColors(Ljava/lang/Object;)[I
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 265
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 266
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v2, v2, 0x30

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    move v2, v0

    goto :goto_0

    :catchall_0
    :cond_0
    move v2, v1

    :goto_0
    const v3, -0xc28101

    const v4, -0xdfdbd4

    const v5, -0x857d71

    :try_start_1
    const-string v6, "yz0"

    .line 269
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "a"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 270
    sget-object v8, Laurabuyfix/TrafficChart;->mComposerK:Ljava/lang/reflect/Method;

    if-eqz v8, :cond_1

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 271
    invoke-virtual {v8, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_1

    .line 272
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "k"

    new-array v10, v0, [Ljava/lang/Class;

    const-string v11, "so5"

    invoke-static {v11}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    aput-object v11, v10, v1

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v8, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    if-eqz p0, :cond_4

    .line 274
    sget-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    if-nez v6, :cond_2

    const-string v6, "v45"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v8, "a0"

    new-array v9, v0, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v1

    invoke-virtual {v6, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    sput-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    .line 275
    :cond_2
    sget-object v6, Laurabuyfix/TrafficChart;->mToArgbColor:Ljava/lang/reflect/Method;

    if-nez v6, :cond_3

    sget-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    sput-object v6, Laurabuyfix/TrafficChart;->mToArgbColor:Ljava/lang/reflect/Method;

    .line 276
    :cond_3
    sget-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    new-array v8, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "A"

    new-array v11, v1, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v1, [Ljava/lang/Object;

    invoke-virtual {v9, p0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v8, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 277
    sget-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    new-array v8, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "r"

    new-array v11, v1, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v1, [Ljava/lang/Object;

    invoke-virtual {v9, p0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v8, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 278
    sget-object v6, Laurabuyfix/TrafficChart;->mToArgb:Ljava/lang/reflect/Method;

    new-array v8, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "t"

    new-array v11, v1, [Ljava/lang/Class;

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v1, [Ljava/lang/Object;

    invoke-virtual {v9, p0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    aput-object p0, v8, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v5, p0

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 281
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "readThemeColors fallback: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v6, "AuraTrafficChart"

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    const/4 p0, 0x4

    new-array p0, p0, [I

    aput v3, p0, v1

    aput v4, p0, v0

    const/4 v0, 0x2

    aput v5, p0, v0

    const/4 v0, 0x3

    aput v2, p0, v0

    return-object p0
.end method

.method private static refreshLiveViews()V
    .locals 2

    .line 218
    sget-object v0, Laurabuyfix/TrafficChart;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/TrafficChart$6;

    invoke-direct {v1}, Laurabuyfix/TrafficChart$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static renderCard(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 82
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/TrafficChart;->startSampler()V

    .line 83
    invoke-static {p0}, Laurabuyfix/TrafficChart;->ensurePreflight(Ljava/lang/Object;)V

    .line 86
    invoke-static {p0}, Laurabuyfix/TrafficChart;->readThemeColors(Ljava/lang/Object;)[I

    move-result-object v0

    sput-object v0, Laurabuyfix/TrafficChart;->sColors:[I

    .line 88
    invoke-static {}, Laurabuyfix/TrafficChart;->readRange()I

    .line 90
    new-instance v0, Laurabuyfix/TrafficChart$1;

    invoke-direct {v0, p0}, Laurabuyfix/TrafficChart$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x62b41d

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "renderCard err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraTrafficChart"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static renderCardInner(Ljava/lang/Object;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v12, p0

    .line 103
    invoke-static/range {p0 .. p0}, Laurabuyfix/TrafficChart;->ensurePreflight(Ljava/lang/Object;)V

    .line 105
    invoke-static {}, Laurabuyfix/TrafficChart;->readRange()I

    move-result v0

    .line 106
    sget-object v1, Laurabuyfix/TrafficChart;->mComposerK:Ljava/lang/reflect/Method;

    const-string v2, "h21"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "a"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 107
    sget-object v14, Laurabuyfix/TrafficChart;->mPf2d:Ljava/lang/reflect/Method;

    const-string v1, "\u7edf\u8ba1\u8303\u56f4"

    sget-object v2, Laurabuyfix/TrafficChart;->sRangeList:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v8, 0x0

    sget-object v9, Laurabuyfix/TrafficChart;->sRangeCb:Ljava/lang/Object;

    const/4 v15, 0x0

    .line 108
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v0, 0xd8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object/from16 v9, p0

    filled-new-array/range {v0 .. v11}, [Ljava/lang/Object;

    move-result-object v0

    .line 107
    invoke-virtual {v14, v13, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Laurabuyfix/TrafficChart;->sFactory:Ljava/lang/Object;

    sget-object v1, Laurabuyfix/TrafficChart;->sMod:Ljava/lang/Object;

    sget-object v2, Laurabuyfix/TrafficChart;->sUpdate:Ljava/lang/Object;

    invoke-static {v0, v1, v2, v12, v15}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

.method private static resolveIndex(Ljava/lang/Object;)I
    .locals 3

    .line 239
    sget-object v0, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    array-length v0, v0

    .line 241
    :try_start_0
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    .line 242
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ltz p0, :cond_3

    if-ge p0, v0, :cond_3

    return p0

    .line 244
    :cond_0
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 245
    check-cast p0, Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 246
    sget-object v2, Laurabuyfix/TrafficChart;->RANGE_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 248
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz p0, :cond_3

    if-ge p0, v0, :cond_3

    return p0

    :catchall_0
    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method private static safeUidRx()J
    .locals 2

    .line 447
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    invoke-static {v0}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static safeUidTx()J
    .locals 2

    .line 448
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    invoke-static {v0}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static sampleAsync()V
    .locals 2

    .line 317
    invoke-static {}, Laurabuyfix/TrafficChart;->startSampler()V

    .line 318
    sget-object v0, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 319
    new-instance v1, Laurabuyfix/TrafficChart$8;

    invoke-direct {v1}, Laurabuyfix/TrafficChart$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static sampleNow()V
    .locals 0

    .line 325
    :try_start_0
    invoke-static {}, Laurabuyfix/TrafficChart;->sampleNowInner()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static sampleNowInner()V
    .locals 23

    .line 329
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 331
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/DiagCenter;->noteProcessStart()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    :catchall_0
    invoke-static {}, Laurabuyfix/TrafficChart;->safeUidRx()J

    move-result-wide v1

    invoke-static {}, Laurabuyfix/TrafficChart;->safeUidTx()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-ltz v7, :cond_c

    cmp-long v7, v3, v5

    if-gez v7, :cond_1

    goto/16 :goto_6

    .line 334
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 336
    sget-object v7, Laurabuyfix/TrafficChart;->LOCK:Ljava/lang/Object;

    monitor-enter v7

    :try_start_1
    const-string v8, "aura_traffic_hist"

    const/4 v12, 0x0

    .line 337
    invoke-virtual {v0, v8, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 338
    sget-boolean v8, Laurabuyfix/TrafficChart;->sSpLoaded:Z

    const/16 v18, 0x1

    if-nez v8, :cond_2

    .line 339
    sput-boolean v18, Laurabuyfix/TrafficChart;->sSpLoaded:Z

    const-string v8, "lastTs"

    const-wide/16 v9, -0x1

    .line 340
    invoke-interface {v0, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    sput-wide v16, Laurabuyfix/TrafficChart;->sLastTs:J

    const-string v8, "lastRx"

    .line 341
    invoke-interface {v0, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    sput-wide v16, Laurabuyfix/TrafficChart;->sLastRx:J

    const-string v8, "lastTx"

    .line 342
    invoke-interface {v0, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    sput-wide v16, Laurabuyfix/TrafficChart;->sLastTx:J

    const-string v8, "sessStart"

    .line 343
    invoke-interface {v0, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    sput-wide v8, Laurabuyfix/TrafficChart;->sSessStartTs:J

    .line 345
    :cond_2
    sget-wide v8, Laurabuyfix/TrafficChart;->sSessStartTs:J

    cmp-long v8, v8, v5

    if-gtz v8, :cond_3

    sput-wide v14, Laurabuyfix/TrafficChart;->sSessStartTs:J

    .line 347
    :cond_3
    sget-wide v8, Laurabuyfix/TrafficChart;->sLastTs:J

    cmp-long v10, v8, v5

    if-lez v10, :cond_8

    cmp-long v8, v14, v8

    if-lez v8, :cond_8

    sget-wide v8, Laurabuyfix/TrafficChart;->sLastRx:J

    cmp-long v10, v8, v5

    if-ltz v10, :cond_8

    sget-wide v10, Laurabuyfix/TrafficChart;->sLastTx:J

    cmp-long v13, v10, v5

    if-ltz v13, :cond_8

    cmp-long v13, v1, v8

    if-ltz v13, :cond_4

    sub-long v8, v1, v8

    move-wide/from16 v16, v8

    goto :goto_0

    :cond_4
    move-wide/from16 v16, v5

    :goto_0
    cmp-long v8, v3, v10

    if-ltz v8, :cond_5

    sub-long v8, v3, v10

    move-wide/from16 v19, v8

    goto :goto_1

    :cond_5
    move-wide/from16 v19, v5

    :goto_1
    cmp-long v8, v16, v5

    if-gtz v8, :cond_7

    cmp-long v5, v19, v5

    if-lez v5, :cond_6

    goto :goto_2

    .line 362
    :cond_6
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastTs"

    invoke-interface {v0, v5, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastRx"

    invoke-interface {v0, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastTx"

    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-wide v8, v3

    move-wide v3, v14

    goto/16 :goto_3

    :cond_7
    :goto_2
    const-string v5, "h"

    const-string v6, ""

    .line 351
    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/TrafficChart;->parseBuckets(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const-string v6, "d"

    const-string v8, ""

    .line 352
    invoke-interface {v0, v6, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/TrafficChart;->parseBuckets(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    .line 353
    sget-wide v8, Laurabuyfix/TrafficChart;->sLastTs:J

    const-wide/32 v10, 0x240c8400

    sub-long v10, v14, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-wide v10, v14

    move-wide/from16 v12, v16

    move-wide/from16 v21, v3

    move-wide v3, v14

    move-wide/from16 v14, v19

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    .line 354
    invoke-static/range {v8 .. v17}, Laurabuyfix/TrafficChart;->distributeRange(JJJJLjava/util/Map;Ljava/util/Map;)V

    .line 355
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v8, "h"

    const-wide/32 v9, 0x14997000

    sub-long v14, v3, v9

    .line 356
    invoke-static {v14, v15}, Laurabuyfix/TrafficChart;->hourKey(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Laurabuyfix/TrafficChart;->pruneOld(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/TrafficChart;->serializeBuckets(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v8, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v5, "d"

    const-wide/32 v8, 0x38a5f400

    sub-long v14, v3, v8

    .line 357
    invoke-static {v14, v15}, Laurabuyfix/TrafficChart;->dayKey(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Laurabuyfix/TrafficChart;->pruneOld(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/TrafficChart;->serializeBuckets(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v5, "lastTs"

    .line 358
    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "lastRx"

    invoke-interface {v5, v6, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "lastTx"

    move-wide/from16 v8, v21

    invoke-interface {v5, v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v5, "sessStart"

    .line 359
    sget-wide v10, Laurabuyfix/TrafficChart;->sSessStartTs:J

    invoke-interface {v0, v5, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 360
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    :cond_8
    move-wide v8, v3

    move-wide v3, v14

    .line 365
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastTs"

    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastRx"

    invoke-interface {v0, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "lastTx"

    invoke-interface {v0, v5, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "sessStart"

    sget-wide v10, Laurabuyfix/TrafficChart;->sSessStartTs:J

    .line 366
    invoke-interface {v0, v5, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 368
    :goto_3
    sput-wide v3, Laurabuyfix/TrafficChart;->sLastTs:J

    sput-wide v1, Laurabuyfix/TrafficChart;->sLastRx:J

    sput-wide v8, Laurabuyfix/TrafficChart;->sLastTx:J

    .line 370
    sget-object v0, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    const/4 v6, 0x0

    aget-wide v10, v5, v6

    sub-long v14, v3, v10

    const-wide/16 v10, 0x1f40

    cmp-long v5, v14, v10

    if-ltz v5, :cond_b

    goto :goto_4

    :cond_9
    const/4 v6, 0x0

    :goto_4
    const/4 v5, 0x3

    new-array v5, v5, [J

    aput-wide v3, v5, v6

    aput-wide v1, v5, v18

    const/4 v1, 0x2

    aput-wide v8, v5, v1

    .line 371
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/32 v8, 0x1499700

    sub-long v14, v3, v8

    .line 373
    :goto_5
    sget-object v0, Laurabuyfix/TrafficChart;->sSess:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x1f4

    if-gt v2, v3, :cond_a

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    aget-wide v2, v2, v6

    cmp-long v2, v2, v14

    if-gez v2, :cond_b

    :cond_a
    invoke-interface {v0, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 375
    :cond_b
    monitor-exit v7

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    :cond_c
    :goto_6
    return-void
.end method

.method private static saveRange(I)V
    .locals 3

    .line 233
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "aura_traffic_ui"

    const/4 v2, 0x0

    .line 234
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tab"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static serializeBuckets(Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 425
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 426
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 427
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    const/4 v4, 0x0

    aget-wide v3, v3, v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    const/4 v2, 0x1

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 429
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static startSampler()V
    .locals 3

    .line 289
    sget-object v0, Laurabuyfix/TrafficChart;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_0
    sget-object v1, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 292
    :try_start_1
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "aura-traffic"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 293
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 294
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 296
    :catchall_0
    :try_start_2
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;

    .line 299
    :cond_0
    :goto_0
    sget-boolean v1, Laurabuyfix/TrafficChart;->sSamplerStarted:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 300
    sput-boolean v1, Laurabuyfix/TrafficChart;->sSamplerStarted:Z

    .line 301
    sget-object v1, Laurabuyfix/TrafficChart;->BG:Landroid/os/Handler;

    .line 302
    new-instance v2, Laurabuyfix/TrafficChart$7;

    invoke-direct {v2, v1}, Laurabuyfix/TrafficChart$7;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 313
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method
