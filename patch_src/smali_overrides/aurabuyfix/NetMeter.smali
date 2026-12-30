.class public final Laurabuyfix/NetMeter;
.super Ljava/lang/Object;
.source "NetMeter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/NetMeter$CountingStream;,
        Laurabuyfix/NetMeter$SourceHandler;
    }
.end annotation


# static fields
.field public static final CAT_API:I = 0x4

.field public static final CAT_DL:I = 0x1

.field public static final CAT_IMG:I = 0x2

.field public static final CAT_LYRIC:I = 0x3

.field public static final CAT_MODEL:I = 0x5

.field public static final CAT_OTHER:I = 0x6

.field public static final CAT_PLAY:I = 0x0

.field private static final CUR:Ljava/util/concurrent/atomic/AtomicLongArray;

.field private static final DAY_FMT:Ljava/text/SimpleDateFormat;

.field private static final HOUR_FMT:Ljava/text/SimpleDateFormat;

.field private static final LOCK:Ljava/lang/Object;

.field public static final N_CAT:I = 0x7

.field private static final PENDING:Ljava/util/concurrent/atomic/AtomicLongArray;

.field private static final TAG_SP:Ljava/lang/String; = "aura_traffic_hist"

.field private static final sDays:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private static sFReq:Ljava/lang/reflect/Field;

.field private static sFUrl:Ljava/lang/reflect/Field;

.field private static sFieldTried:Z

.field private static sHeaderM:Ljava/lang/reflect/Method;

.field private static final sHours:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private static sLastLogTs:J

.field private static sLastSpWrite:J

.field private static sLoaded:Z

.field private static final sLoggedSamples:[I

.field private static sPm6Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/NetMeter;->LOCK:Ljava/lang/Object;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLongArray;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongArray;-><init>(I)V

    sput-object v0, Laurabuyfix/NetMeter;->CUR:Ljava/util/concurrent/atomic/AtomicLongArray;

    .line 50
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongArray;-><init>(I)V

    sput-object v0, Laurabuyfix/NetMeter;->PENDING:Ljava/util/concurrent/atomic/AtomicLongArray;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    const/4 v0, 0x0

    .line 54
    sput-boolean v0, Laurabuyfix/NetMeter;->sLoaded:Z

    const-wide/16 v2, 0x0

    .line 55
    sput-wide v2, Laurabuyfix/NetMeter;->sLastSpWrite:J

    .line 56
    sput-wide v2, Laurabuyfix/NetMeter;->sLastLogTs:J

    .line 58
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMddHH"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v2, Laurabuyfix/NetMeter;->HOUR_FMT:Ljava/text/SimpleDateFormat;

    .line 59
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v2, Laurabuyfix/NetMeter;->DAY_FMT:Ljava/text/SimpleDateFormat;

    .line 62
    sput-boolean v0, Laurabuyfix/NetMeter;->sFieldTried:Z

    new-array v0, v1, [I

    .line 66
    sput-object v0, Laurabuyfix/NetMeter;->sLoggedSamples:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(IJ)V
    .locals 0

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/NetMeter;->addBytes(IJ)V

    return-void
.end method

.method private static addArr([J[J)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x7

    if-ge v0, v1, :cond_1

    .line 423
    array-length v1, p1

    if-ge v0, v1, :cond_1

    aget-wide v1, p0, v0

    aget-wide v3, p1, v0

    add-long/2addr v1, v3

    aput-wide v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static addBytes(IJ)V
    .locals 2

    if-ltz p0, :cond_1

    const/4 v0, 0x7

    if-ge p0, v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    sget-object v0, Laurabuyfix/NetMeter;->CUR:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLongArray;->getAndAdd(IJ)J

    .line 199
    sget-object v0, Laurabuyfix/NetMeter;->PENDING:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v0, p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLongArray;->getAndAdd(IJ)J

    :cond_1
    :goto_0
    return-void
.end method

.method private static classify(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 10

    if-eqz p3, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-string p3, ""

    if-eqz p0, :cond_1

    .line 258
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, p3

    :goto_0
    if-eqz p1, :cond_2

    .line 259
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, p3

    :goto_1
    if-eqz p2, :cond_3

    .line 260
    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    :cond_3
    const-string p2, "lyric"

    .line 263
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "lrc"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "qrc"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "ttml"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "lv=0&kv="

    .line 264
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto/16 :goto_6

    :cond_4
    const-string p2, "image/"

    .line 269
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, ".webp"

    const-string v0, ".gif"

    const-string v1, ".jpg"

    const-string v2, ".jpeg"

    const-string v3, ".png"

    filled-new-array {v1, v2, v3, p2, v0}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Laurabuyfix/NetMeter;->pathEndsWith(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "y.gtimg.cn"

    .line 270
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "photo_new"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "shp.qpic.cn"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "imgcache.qq.com"

    .line 271
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "musicphoto"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "126.net/image"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto/16 :goto_5

    :cond_5
    const-string p2, ".tflite"

    .line 276
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v0, 0x5

    if-nez p2, :cond_c

    const-string p2, ".onnx"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "models_and_runtime"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "quark"

    .line 277
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "modeldownload"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "model_dl"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "githubusercontent.com"

    .line 278
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "github.io"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6

    goto/16 :goto_4

    :cond_6
    const-string p2, "download"

    .line 283
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v1, 0x1

    if-nez p2, :cond_b

    const-string p2, "attachment"

    invoke-virtual {p3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, ".mflac"

    .line 284
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, ".mgg"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, ".qmc"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_3

    :cond_7
    const-string p2, "audio/"

    .line 287
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string v2, ".mp3"

    const-string v3, ".flac"

    const-string v4, ".m4a"

    const-string v5, ".ogg"

    const-string v6, ".aac"

    const-string v7, ".wav"

    const-string v8, ".ape"

    const-string v9, ".alac"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Laurabuyfix/NetMeter;->pathEndsWith(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, "stream.qqmusic"

    .line 288
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_3

    :cond_8
    const-string p2, "application/zip"

    .line 293
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, ".zip"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, ".apk"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_2

    :cond_9
    const/4 p0, 0x4

    return p0

    :cond_a
    :goto_2
    return v0

    :cond_b
    :goto_3
    return v1

    :cond_c
    :goto_4
    return v0

    :cond_d
    :goto_5
    const/4 p0, 0x2

    return p0

    :cond_e
    :goto_6
    const/4 p0, 0x3

    return p0
.end method

.method private static dayKey(J)Ljava/lang/String;
    .locals 2

    .line 69
    sget-object v0, Laurabuyfix/NetMeter;->DAY_FMT:Ljava/text/SimpleDateFormat;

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

.method private static ensureLoaded(Landroid/content/SharedPreferences;)V
    .locals 3

    const-string v0, ""

    .line 304
    sget-boolean v1, Laurabuyfix/NetMeter;->sLoaded:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 305
    sput-boolean v1, Laurabuyfix/NetMeter;->sLoaded:Z

    :try_start_0
    const-string v1, "fh3"

    .line 307
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    invoke-static {v1, v2}, Laurabuyfix/NetMeter;->loadInto(Ljava/lang/String;Ljava/util/Map;)V

    const-string v1, "fd3"

    .line 308
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    invoke-static {p0, v0}, Laurabuyfix/NetMeter;->loadInto(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static flush(Landroid/content/Context;J)V
    .locals 10

    const/4 v0, 0x7

    new-array v1, v0, [J

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_1

    .line 360
    sget-object v5, Laurabuyfix/NetMeter;->PENDING:Ljava/util/concurrent/atomic/AtomicLongArray;

    const-wide/16 v6, 0x0

    invoke-virtual {v5, v3, v6, v7}, Ljava/util/concurrent/atomic/AtomicLongArray;->getAndSet(IJ)J

    move-result-wide v8

    aput-wide v8, v1, v3

    cmp-long v5, v8, v6

    if-lez v5, :cond_0

    const/4 v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez p0, :cond_2

    return-void

    :cond_2
    const-string v3, "aura_traffic_hist"

    .line 364
    invoke-virtual {p0, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 365
    sget-object v3, Laurabuyfix/NetMeter;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 366
    :try_start_0
    invoke-static {p0}, Laurabuyfix/NetMeter;->ensureLoaded(Landroid/content/SharedPreferences;)V

    if-nez v4, :cond_3

    .line 367
    monitor-exit v3

    return-void

    .line 368
    :cond_3
    invoke-static {p1, p2}, Laurabuyfix/NetMeter;->hourKey(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, p2}, Laurabuyfix/NetMeter;->dayKey(J)Ljava/lang/String;

    move-result-object v5

    .line 369
    sget-object v6, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [J

    if-nez v7, :cond_4

    new-array v7, v0, [J

    .line 370
    invoke-interface {v6, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    :cond_4
    sget-object v4, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [J

    if-nez v6, :cond_5

    new-array v6, v0, [J

    .line 372
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_1
    if-ge v2, v0, :cond_6

    .line 373
    aget-wide v4, v7, v2

    aget-wide v8, v1, v2

    add-long/2addr v4, v8

    aput-wide v4, v7, v2

    aget-wide v4, v6, v2

    aget-wide v8, v1, v2

    add-long/2addr v4, v8

    aput-wide v4, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 375
    :cond_6
    sget-wide v0, Laurabuyfix/NetMeter;->sLastSpWrite:J

    sub-long v0, p1, v0

    const-wide/16 v4, 0x4e20

    cmp-long v0, v0, v4

    if-ltz v0, :cond_7

    .line 376
    sput-wide p1, Laurabuyfix/NetMeter;->sLastSpWrite:J

    .line 377
    invoke-static {p1, p2}, Laurabuyfix/NetMeter;->pruneAll(J)V

    .line 378
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fh3"

    sget-object p2, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    invoke-static {p2}, Laurabuyfix/NetMeter;->serialize(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fd3"

    sget-object p2, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    invoke-static {p2}, Laurabuyfix/NetMeter;->serialize(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 380
    :cond_7
    monitor-exit v3

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static headerOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 230
    :cond_0
    :try_start_0
    sget-object v1, Laurabuyfix/NetMeter;->sHeaderM:Ljava/lang/reflect/Method;

    if-nez v1, :cond_2

    .line 231
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 232
    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .line 233
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 234
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "c"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    array-length v8, v7

    const/4 v9, 0x2

    if-ne v8, v9, :cond_1

    aget-object v8, v7, v4

    if-ne v8, v1, :cond_1

    const/4 v8, 0x1

    aget-object v7, v7, v8

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_1

    .line 235
    sput-object v6, Laurabuyfix/NetMeter;->sHeaderM:Ljava/lang/reflect/Method;

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 239
    :cond_2
    :goto_1
    sget-object v1, Laurabuyfix/NetMeter;->sHeaderM:Ljava/lang/reflect/Method;

    if-nez v1, :cond_3

    return-object v0

    .line 240
    :cond_3
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 241
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_4

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :catchall_0
    :cond_4
    return-object v0
.end method

.method private static hourKey(J)Ljava/lang/String;
    .locals 2

    .line 68
    sget-object v0, Laurabuyfix/NetMeter;->HOUR_FMT:Ljava/text/SimpleDateFormat;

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

.method private static loadInto(Ljava/lang/String;Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;)V"
        }
    .end annotation

    if-eqz p0, :cond_4

    .line 313
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    const-string v0, ";"

    .line 314
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 315
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p0, v2

    :try_start_0
    const-string v4, ":"

    .line 317
    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 318
    array-length v4, v3

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    goto :goto_2

    :cond_1
    const/4 v4, 0x1

    .line 319
    aget-object v4, v3, v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 320
    array-length v5, v4

    const/4 v6, 0x7

    if-eq v5, v6, :cond_2

    goto :goto_2

    :cond_2
    new-array v5, v6, [J

    move v7, v1

    :goto_1
    if-ge v7, v6, :cond_3

    .line 322
    aget-object v8, v4, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    aput-wide v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 323
    :cond_3
    aget-object v3, v3, v1

    invoke-interface {p1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method private static logSample(ILjava/lang/String;)V
    .locals 4

    const-string v0, "sample cat="

    .line 184
    :try_start_0
    sget-object v1, Laurabuyfix/NetMeter;->sLoggedSamples:[I

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ltz p0, :cond_4

    const/4 v2, 0x7

    if-ge p0, v2, :cond_4

    .line 185
    :try_start_1
    aget v2, v1, p0

    const/4 v3, 0x4

    if-lt v2, v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 186
    aput v2, v1, p0

    .line 187
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    :try_start_2
    const-string p1, ""

    :goto_0
    const/16 v1, 0x3f

    .line 189
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    .line 190
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 191
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x78

    if-le v1, v3, :cond_3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_3
    const-string v1, "NetMeter"

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " url="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 185
    :cond_4
    :goto_1
    :try_start_3
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    .line 187
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_2
    return-void
.end method

.method private static varargs pathEndsWith(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    const/16 v0, 0x3f

    .line 248
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    .line 249
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x23

    .line 250
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_1

    .line 251
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 252
    :cond_1
    array-length v0, p1

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static pruneAll(J)V
    .locals 3

    const-wide/32 v0, 0x337f9800

    sub-long v0, p0, v0

    .line 347
    invoke-static {v0, v1}, Laurabuyfix/NetMeter;->hourKey(J)Ljava/lang/String;

    move-result-object v0

    .line 348
    sget-object v1, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 349
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    const-wide/32 v0, 0x3dcc5000

    sub-long/2addr p0, v0

    .line 350
    invoke-static {p0, p1}, Laurabuyfix/NetMeter;->dayKey(J)Ljava/lang/String;

    move-result-object p0

    .line 351
    sget-object p1, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 352
    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static queryTotals(Landroid/content/Context;IJ)[J
    .locals 8

    const/4 v0, 0x7

    new-array v1, v0, [J

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne p1, v2, :cond_0

    move p0, v3

    :goto_0
    if-ge p0, v0, :cond_5

    .line 386
    sget-object p2, Laurabuyfix/NetMeter;->CUR:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {p2, p0}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide p2

    aput-wide p2, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_5

    const-string v2, "aura_traffic_hist"

    .line 388
    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 389
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 390
    sget-object v2, Laurabuyfix/NetMeter;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 391
    :try_start_0
    invoke-static {p0}, Laurabuyfix/NetMeter;->ensureLoaded(Landroid/content/SharedPreferences;)V

    if-nez p1, :cond_2

    .line 393
    invoke-static {p2, p3}, Laurabuyfix/NetMeter;->dayKey(J)Ljava/lang/String;

    move-result-object p0

    .line 394
    sget-object p2, Laurabuyfix/NetMeter;->sHours:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 395
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [J

    invoke-static {v1, p3}, Laurabuyfix/NetMeter;->addArr([J[J)V

    goto :goto_1

    .line 398
    :cond_2
    invoke-static {p2, p3}, Laurabuyfix/NetMeter;->dayKey(J)Ljava/lang/String;

    move-result-object p0

    .line 399
    invoke-static {v4, v5}, Laurabuyfix/NetMeter;->dayKey(J)Ljava/lang/String;

    move-result-object p2

    .line 400
    sget-object p3, Laurabuyfix/NetMeter;->sDays:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 401
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 402
    invoke-virtual {v5, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_3

    invoke-virtual {v5, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-gtz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    invoke-static {v1, v4}, Laurabuyfix/NetMeter;->addArr([J[J)V

    goto :goto_2

    .line 405
    :cond_4
    monitor-exit v2

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 407
    :cond_5
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 408
    sget-wide v4, Laurabuyfix/NetMeter;->sLastLogTs:J

    sub-long v4, p2, v4

    const-wide/16 v6, 0x3a98

    cmp-long p0, v4, v6

    if-lez p0, :cond_8

    .line 409
    sput-wide p2, Laurabuyfix/NetMeter;->sLastLogTs:J

    .line 410
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "totals tab="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ["

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4
    if-ge v3, v0, :cond_7

    if-lez v3, :cond_6

    const-string p1, ", "

    .line 412
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    :cond_6
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-wide p1, v1, v3

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_7
    const/16 p1, 0x5d

    .line 415
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "NetMeter"

    .line 416
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-object v1
.end method

.method private static serialize(Ljava/util/Map;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 330
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 331
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    if-eqz v2, :cond_0

    .line 332
    array-length v3, v2

    const/4 v4, 0x7

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    move v7, v3

    move-wide v8, v5

    :goto_1
    if-ge v7, v4, :cond_2

    .line 334
    aget-wide v10, v2, v7

    add-long/2addr v8, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    cmp-long v5, v8, v5

    if-gtz v5, :cond_3

    goto :goto_0

    .line 336
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_4

    const/16 v5, 0x3b

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 337
    :cond_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    if-ge v3, v4, :cond_0

    if-lez v3, :cond_5

    const/16 v1, 0x2c

    .line 339
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 340
    :cond_5
    aget-wide v5, v2, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 343
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static urlOfResponse(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 207
    :cond_0
    :try_start_0
    sget-boolean v1, Laurabuyfix/NetMeter;->sFieldTried:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x1

    .line 208
    sput-boolean v1, Laurabuyfix/NetMeter;->sFieldTried:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 210
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "i"

    .line 211
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/NetMeter;->sFReq:Ljava/lang/reflect/Field;

    .line 212
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 213
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/NetMeter;->sFUrl:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 215
    :catchall_0
    :try_start_2
    sput-object v2, Laurabuyfix/NetMeter;->sFReq:Ljava/lang/reflect/Field;

    sput-object v2, Laurabuyfix/NetMeter;->sFUrl:Ljava/lang/reflect/Field;

    .line 218
    :cond_1
    :goto_0
    sget-object v1, Laurabuyfix/NetMeter;->sFReq:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_4

    sget-object v3, Laurabuyfix/NetMeter;->sFUrl:Ljava/lang/reflect/Field;

    if-nez v3, :cond_2

    goto :goto_1

    .line 219
    :cond_2
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 220
    sget-object v1, Laurabuyfix/NetMeter;->sFUrl:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :cond_3
    if-eqz v2, :cond_4

    .line 221
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_4
    :goto_1
    return-object v0
.end method

.method public static wrapAudioStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 2

    const/4 v0, 0x0

    const-string v1, "media3-audio-stream"

    .line 145
    invoke-static {p0, v0, v1}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method private static wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;
    .locals 1

    if-eqz p0, :cond_1

    .line 138
    instance-of v0, p0, Laurabuyfix/NetMeter$CountingStream;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    invoke-static {p1, p2}, Laurabuyfix/NetMeter;->logSample(ILjava/lang/String;)V

    .line 140
    new-instance p2, Laurabuyfix/NetMeter$CountingStream;

    invoke-direct {p2, p0, p1}, Laurabuyfix/NetMeter$CountingStream;-><init>(Ljava/io/InputStream;I)V

    return-object p2

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static wrapHttpStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;
    .locals 4

    const-string v0, ""

    const/4 v1, 0x0

    .line 152
    :try_start_0
    instance-of v2, p1, Ljava/net/URLConnection;

    if-eqz v2, :cond_1

    .line 153
    check-cast p1, Ljava/net/URLConnection;

    .line 154
    invoke-virtual {p1}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    .line 155
    :cond_0
    invoke-virtual {p1}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v3, "Content-Disposition"

    .line 156
    invoke-virtual {p1, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_1
    move-object p1, v1

    goto :goto_1

    :catchall_0
    move-object v2, v1

    :catchall_1
    move-object p1, v1

    :goto_0
    move-object v1, v2

    :goto_1
    const/4 v2, 0x0

    .line 159
    invoke-static {v0, v1, p1, v2}, Laurabuyfix/NetMeter;->classify(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    .line 160
    invoke-static {p0, p1, v0}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapImageStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;
    .locals 1

    const/4 p1, 0x2

    const-string v0, "cover-image"

    .line 179
    invoke-static {p0, p1, v0}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapModelStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 2

    const/4 v0, 0x5

    const-string v1, "model-download"

    .line 165
    invoke-static {p0, v0, v1}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapOtherStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 2

    const/4 v0, 0x6

    const-string v1, "telemetry"

    .line 170
    invoke-static {p0, v0, v1}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapPlayStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;
    .locals 1

    const/4 p1, 0x0

    const-string v0, "stream-probe"

    .line 175
    invoke-static {p0, p1, v0}, Laurabuyfix/NetMeter;->wrapCat(Ljava/io/InputStream;ILjava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapSource(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 77
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 78
    :cond_1
    sget-object v0, Laurabuyfix/NetMeter;->sPm6Cls:Ljava/lang/Class;

    if-nez v0, :cond_2

    const-string v0, "pm6"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/NetMeter;->sPm6Cls:Ljava/lang/Class;

    .line 79
    :cond_2
    invoke-static {p1}, Laurabuyfix/NetMeter;->urlOfResponse(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Content-Disposition"

    .line 80
    invoke-static {p1, v1}, Laurabuyfix/NetMeter;->headerOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 81
    invoke-static {v0, p2, p1, v1}, Laurabuyfix/NetMeter;->classify(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    .line 82
    invoke-static {p1, v0}, Laurabuyfix/NetMeter;->logSample(ILjava/lang/String;)V

    .line 83
    sget-object p2, Laurabuyfix/NetMeter;->sPm6Cls:Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    if-nez p2, :cond_3

    .line 84
    const-class p2, Laurabuyfix/NetMeter;

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    :cond_3
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    .line 85
    sget-object v2, Laurabuyfix/NetMeter;->sPm6Cls:Ljava/lang/Class;

    aput-object v2, v0, v1

    new-instance v1, Laurabuyfix/NetMeter$SourceHandler;

    invoke-direct {v1, p0, p1}, Laurabuyfix/NetMeter$SourceHandler;-><init>(Ljava/lang/Object;I)V

    invoke-static {p2, v0, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p1

    .line 87
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "wrapSource fallback: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NetMeter"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method
