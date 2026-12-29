.class public final Laurabuyfix/UpdateDownloader;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/UpdateDownloader$ProbeRes;,
        Laurabuyfix/UpdateDownloader$Listener;,
        Laurabuyfix/UpdateDownloader$CancelledException;,
        Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;
    }
.end annotation


# static fields
.field private static final CH_NOTIF:Ljava/lang/String; = "update_download"

.field private static final DEFAULT_MIRRORS:[Ljava/lang/String;

.field private static final KEY_MIRRORS_JSON:Ljava/lang/String; = "mirrors_json"

.field private static final KEY_MIRRORS_TIME:Ljava/lang/String; = "mirrors_time"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MIRRORS_TTL_MS:J = 0x5265c00L

.field private static final NOTIF_ID:I = 0x4d554431

.field private static final PREFS_NAME:Ljava/lang/String; = "aura_update_prefs"

.field private static volatile sCurrent:Laurabuyfix/UpdateDownloader;

.field private static volatile sLastCompletedFile:Ljava/io/File;

.field private static volatile sLastCompletedInfoVersion:Ljava/lang/String;


# instance fields
.field private final activeConns:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/HttpURLConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final appCtx:Landroid/content/Context;

.field private baseDoneBeforeChunkMode:J

.field private volatile cancelled:Z

.field private volatile completedFile:Ljava/io/File;

.field private volatile failReason:Ljava/lang/String;

.field private final info:Laurabuyfix/GhUpdater$Info;

.field private volatile lastDl:J

.field private volatile lastPercent:I

.field private volatile lastSpeed:J

.field private volatile lastTotal:J

.field private volatile listener:Laurabuyfix/UpdateDownloader$Listener;

.field private volatile phase:Ljava/lang/String;

.field private volatile running:Z

.field private volatile workerThread:Ljava/lang/Thread;

.field private final workersDoneBytes:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "[J>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 65
    const-string v0, "https://ghproxy.net/"

    const-string v1, "https://mirror.ghproxy.com/"

    const-string v2, "https://ghfast.top/"

    const-string v3, "https://gh-proxy.com/"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/UpdateDownloader;->DEFAULT_MIRRORS:[Ljava/lang/String;

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/UpdateDownloader;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 94
    sput-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedFile:Ljava/io/File;

    .line 95
    sput-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedInfoVersion:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;Laurabuyfix/UpdateDownloader$Listener;)V
    .locals 3

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    const/4 v1, 0x1

    .line 81
    iput-boolean v1, p0, Laurabuyfix/UpdateDownloader;->running:Z

    .line 82
    const-string v1, "\u6b63\u5728\u6d4b\u901f\u9009\u62e9\u4e0b\u8f7d\u6e90\u2026"

    iput-object v1, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 83
    iput-wide v1, p0, Laurabuyfix/UpdateDownloader;->lastDl:J

    iput-wide v1, p0, Laurabuyfix/UpdateDownloader;->lastTotal:J

    iput-wide v1, p0, Laurabuyfix/UpdateDownloader;->lastSpeed:J

    .line 84
    iput v0, p0, Laurabuyfix/UpdateDownloader;->lastPercent:I

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->completedFile:Ljava/io/File;

    .line 86
    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->failReason:Ljava/lang/String;

    .line 88
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    .line 90
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->workersDoneBytes:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 91
    iput-wide v1, p0, Laurabuyfix/UpdateDownloader;->baseDoneBeforeChunkMode:J

    .line 145
    iput-object p1, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    .line 146
    iput-object p2, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    .line 147
    iput-object p3, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/UpdateDownloader;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->runDownload()V

    return-void
.end method

.method static synthetic access$1000(Laurabuyfix/UpdateDownloader;)Ljava/lang/String;
    .locals 0

    .line 51
    iget-object p0, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Laurabuyfix/UpdateDownloader;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Laurabuyfix/UpdateDownloader;JJIJLjava/lang/String;Landroid/app/NotificationManager;)V
    .locals 0

    .line 51
    invoke-direct/range {p0 .. p9}, Laurabuyfix/UpdateDownloader;->pushProgress(JJIJLjava/lang/String;Landroid/app/NotificationManager;)V

    return-void
.end method

.method static synthetic access$1300(Laurabuyfix/UpdateDownloader;Ljava/lang/String;JJLjava/io/File;J[JIJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    invoke-direct/range {p0 .. p12}, Laurabuyfix/UpdateDownloader;->downloadRangeOnce(Ljava/lang/String;JJLjava/io/File;J[JIJ)V

    return-void
.end method

.method static synthetic access$200(Laurabuyfix/UpdateDownloader;Ljava/lang/String;I)Laurabuyfix/UpdateDownloader$ProbeRes;
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Laurabuyfix/UpdateDownloader;->probeOne(Ljava/lang/String;I)Laurabuyfix/UpdateDownloader$ProbeRes;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Laurabuyfix/UpdateDownloader;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    return p0
.end method

.method static synthetic access$500([J)J
    .locals 2

    .line 51
    invoke-static {p0}, Laurabuyfix/UpdateDownloader;->sum([J)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$602(Laurabuyfix/UpdateDownloader;J)J
    .locals 0

    .line 51
    iput-wide p1, p0, Laurabuyfix/UpdateDownloader;->lastSpeed:J

    return-wide p1
.end method

.method static synthetic access$702(Laurabuyfix/UpdateDownloader;J)J
    .locals 0

    .line 51
    iput-wide p1, p0, Laurabuyfix/UpdateDownloader;->lastTotal:J

    return-wide p1
.end method

.method static synthetic access$802(Laurabuyfix/UpdateDownloader;J)J
    .locals 0

    .line 51
    iput-wide p1, p0, Laurabuyfix/UpdateDownloader;->lastDl:J

    return-wide p1
.end method

.method static synthetic access$902(Laurabuyfix/UpdateDownloader;I)I
    .locals 0

    .line 51
    iput p1, p0, Laurabuyfix/UpdateDownloader;->lastPercent:I

    return p1
.end method

.method public static attachListener(Laurabuyfix/UpdateDownloader$Listener;)V
    .locals 1

    .line 135
    sget-object v0, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;

    if-eqz v0, :cond_0

    .line 136
    iput-object p0, v0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    :cond_0
    return-void
.end method

.method private buildCandidateUrls(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 376
    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->loadMirrorPrefixes()Ljava/util/List;

    move-result-object v0

    .line 377
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 379
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 381
    const-string v3, "{url}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 382
    :goto_1
    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public static canInstall(Landroid/content/Context;)Z
    .locals 0

    .line 927
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private cancelNotif(Landroid/app/NotificationManager;)V
    .locals 1

    if-eqz p1, :cond_0

    const v0, 0x4d554431    # 2.23626E8f

    .line 1029
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static cleanPartFiles(Ljava/io/File;)V
    .locals 4

    .line 868
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".chunks"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 869
    invoke-static {v0}, Laurabuyfix/UpdateDownloader;->deleteQuietDir(Ljava/io/File;)V

    .line 870
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".part"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 871
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 872
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".tmp"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 873
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static declared-synchronized current()Laurabuyfix/UpdateDownloader;
    .locals 2

    const-class v0, Laurabuyfix/UpdateDownloader;

    monitor-enter v0

    .line 105
    :try_start_0
    sget-object v1, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static deleteQuietDir(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 859
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 860
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 861
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 862
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_2
    :goto_1
    return-void
.end method

.method public static detachListener(Laurabuyfix/UpdateDownloader$Listener;)V
    .locals 2

    .line 140
    sget-object v0, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    .line 141
    iget-object v1, v0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    if-ne v1, p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    iput-object p0, v0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    :cond_1
    return-void
.end method

.method private downloadChunks(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v0, p1

    move-wide/from16 v12, p2

    .line 522
    const-string v1, "UTF-8"

    const-string v2, "baseUrl"

    const-string v3, "total"

    new-instance v4, Ljava/io/File;

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".chunks"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 523
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 524
    :cond_0
    new-instance v5, Ljava/io/File;

    const-string v6, "meta.json"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v14, -0x1

    const/4 v15, 0x0

    .line 529
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 530
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 531
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v8, 0x400

    .line 532
    new-array v8, v8, [B

    .line 533
    :goto_0
    invoke-virtual {v7, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v14, :cond_1

    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v8, v15, v9, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 534
    :cond_1
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 535
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide/16 v8, -0x1

    .line 536
    invoke-virtual {v7, v3, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v6, v8, v12

    if-nez v6, :cond_2

    const-string v6, ""

    invoke-virtual {v7, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_2

    goto :goto_1

    .line 542
    :catchall_0
    :cond_2
    invoke-static {v4}, Laurabuyfix/UpdateDownloader;->deleteQuietDir(Ljava/io/File;)V

    .line 543
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 545
    :try_start_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 546
    invoke-virtual {v6, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 547
    invoke-virtual {v6, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 549
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 550
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    const-wide/16 v1, 0x3

    add-long/2addr v1, v12

    const-wide/16 v5, 0x4

    .line 554
    div-long/2addr v1, v5

    const/4 v10, 0x4

    .line 555
    new-array v9, v10, [Ljava/io/File;

    .line 556
    new-array v7, v10, [J

    .line 557
    new-array v8, v10, [J

    move v3, v15

    :goto_2
    const-wide/16 v5, 0x1

    if-ge v3, v10, :cond_4

    .line 559
    new-instance v14, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v10, "chunk_"

    invoke-direct {v15, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v14, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v14, v9, v3

    int-to-long v14, v3

    mul-long v17, v14, v1

    .line 560
    aput-wide v17, v7, v3

    const/4 v10, 0x3

    if-ne v3, v10, :cond_3

    sub-long v5, v12, v5

    move-object/from16 v17, v9

    goto :goto_3

    :cond_3
    move-object/from16 v17, v9

    sub-long v9, v12, v5

    add-long/2addr v14, v5

    mul-long/2addr v14, v1

    sub-long/2addr v14, v5

    .line 561
    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :goto_3
    aput-wide v5, v8, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v9, v17

    const/4 v10, 0x4

    const/4 v14, -0x1

    const/4 v15, 0x0

    goto :goto_2

    :cond_4
    move-object/from16 v17, v9

    .line 564
    const-string v1, "\u6b63\u5728\u5206\u5757\u4e0b\u8f7d\u2026"

    iput-object v1, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    .line 565
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/4 v1, 0x4

    .line 567
    new-array v14, v1, [J

    const/4 v2, 0x0

    :goto_4
    const-wide/16 v18, 0x0

    if-ge v2, v1, :cond_7

    .line 569
    aget-wide v3, v8, v2

    aget-wide v9, v7, v2

    sub-long/2addr v3, v9

    add-long/2addr v3, v5

    .line 570
    aget-object v1, v17, v2

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    aget-object v1, v17, v2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v9

    goto :goto_5

    :cond_5
    move-wide/from16 v9, v18

    :goto_5
    cmp-long v1, v9, v3

    if-lez v1, :cond_6

    .line 572
    :try_start_2
    aget-object v1, v17, v2

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :cond_6
    move-wide/from16 v18, v9

    .line 575
    :catchall_2
    :goto_6
    aput-wide v18, v14, v2

    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x4

    goto :goto_4

    :cond_7
    const/4 v15, 0x1

    .line 580
    new-array v10, v15, [Z

    const/4 v1, 0x0

    aput-boolean v1, v10, v1

    .line 581
    invoke-static {v14}, Laurabuyfix/UpdateDownloader;->sum([J)J

    move-result-wide v2

    new-array v6, v15, [J

    aput-wide v2, v6, v1

    .line 582
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-array v5, v15, [J

    aput-wide v2, v5, v1

    .line 583
    new-instance v9, Ljava/lang/Thread;

    new-instance v4, Laurabuyfix/UpdateDownloader$4;

    move-object v1, v4

    move-object/from16 v2, p0

    move-object v3, v10

    move-object v15, v4

    move-object v4, v14

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-wide/from16 v7, p2

    move-object v12, v9

    move-object/from16 v9, p5

    invoke-direct/range {v1 .. v9}, Laurabuyfix/UpdateDownloader$4;-><init>(Laurabuyfix/UpdateDownloader;[Z[J[J[JJLandroid/app/NotificationManager;)V

    const-string v1, "aura-dl-progress"

    invoke-direct {v12, v15, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 610
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 614
    :try_start_3
    iget-object v1, v11, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v1, v1, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    invoke-direct {v11, v1}, Laurabuyfix/UpdateDownloader;->buildCandidateUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 615
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 616
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 617
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v13, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 619
    :cond_9
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v15, 0x0

    :goto_8
    if-ge v15, v0, :cond_10

    .line 621
    iget-boolean v1, v11, Laurabuyfix/UpdateDownloader;->cancelled:Z

    const/4 v9, 0x0

    if-nez v1, :cond_f

    .line 622
    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v22, v1

    check-cast v22, Ljava/lang/String;

    .line 623
    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v8, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 624
    new-instance v23, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct/range {v23 .. v23}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    const/4 v7, 0x4

    .line 625
    new-array v6, v7, [Ljava/lang/Thread;

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v7, :cond_a

    .line 628
    new-instance v4, Ljava/lang/Thread;

    new-instance v3, Laurabuyfix/UpdateDownloader$5;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    move-object v1, v3

    move-object/from16 v2, p0

    move-object/from16 p5, v13

    move-object v13, v3

    move-object/from16 v3, v21

    move-object/from16 v16, v12

    move-object v12, v4

    move v4, v5

    move/from16 p1, v15

    move v15, v5

    move-object/from16 v5, v20

    move-object/from16 v24, v6

    move-object v6, v14

    move/from16 v25, v7

    move-object/from16 v7, v22

    move-object/from16 v26, v8

    move-object/from16 v8, v17

    move-object/from16 v27, v14

    move-object v14, v9

    move-object/from16 v9, v26

    move/from16 v14, v25

    move-object/from16 v25, v10

    move-object/from16 v10, v23

    :try_start_4
    invoke-direct/range {v1 .. v10}, Laurabuyfix/UpdateDownloader$5;-><init>(Laurabuyfix/UpdateDownloader;[JI[J[JLjava/lang/String;[Ljava/io/File;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/ConcurrentLinkedQueue;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "aura-chunk-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v12, v13, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    aput-object v12, v24, v15

    .line 652
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    add-int/lit8 v5, v15, 0x1

    move/from16 v15, p1

    move-object/from16 v13, p5

    move v7, v14

    move-object/from16 v12, v16

    move-object/from16 v6, v24

    move-object/from16 v10, v25

    move-object/from16 v8, v26

    move-object/from16 v14, v27

    const/4 v9, 0x0

    goto :goto_9

    :cond_a
    move-object/from16 v24, v6

    move-object/from16 v26, v8

    move-object/from16 v25, v10

    move-object/from16 v16, v12

    move-object/from16 p5, v13

    move-object/from16 v27, v14

    move/from16 p1, v15

    move v14, v7

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v14, :cond_b

    .line 654
    aget-object v2, v24, v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 655
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Thread;->join()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 657
    :cond_b
    :try_start_6
    iget-boolean v1, v11, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v1, :cond_e

    .line 658
    invoke-virtual/range {v26 .. v26}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_b

    :cond_c
    add-int/lit8 v1, v0, -0x1

    move/from16 v2, p1

    if-eq v2, v1, :cond_d

    add-int/lit8 v15, v2, 0x1

    move-object/from16 v13, p5

    move-object/from16 v12, v16

    move-object/from16 v10, v25

    move-object/from16 v14, v27

    goto/16 :goto_8

    .line 661
    :cond_d
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5206\u5757\u4e0b\u8f7d\u672a\u5b8c\u6210\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v26 .. v26}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u4e2a\u5206\u5757\u5931\u8d25\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 657
    :cond_e
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0

    :cond_f
    move-object/from16 v25, v10

    .line 621
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0

    :cond_10
    move-object/from16 v25, v10

    move-object/from16 v16, v12

    const/4 v14, 0x4

    :goto_b
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 665
    aput-boolean v1, v25, v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    const-wide/16 v0, 0x3e8

    move-object/from16 v2, v16

    .line 666
    :try_start_7
    invoke-virtual {v2, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 669
    :catchall_4
    :try_start_8
    const-string v0, "\u6b63\u5728\u5408\u5e76\u6587\u4ef6\u2026"

    iput-object v0, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    .line 670
    iget-object v0, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {v11, v0}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    .line 671
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 672
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 673
    new-instance v2, Ljava/io/BufferedOutputStream;

    const/high16 v3, 0x40000

    invoke-direct {v2, v1, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-wide/from16 v4, v18

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v14, :cond_12

    .line 676
    aget-object v6, v17, v1

    .line 677
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 678
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-direct {v6, v7, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 679
    new-array v7, v3, [B

    .line 681
    :goto_d
    invoke-virtual {v6, v7}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_11

    const/4 v10, 0x0

    .line 682
    invoke-virtual {v2, v7, v10, v8}, Ljava/io/BufferedOutputStream;->write([BII)V

    int-to-long v12, v8

    add-long/2addr v4, v12

    goto :goto_d

    .line 685
    :cond_11
    invoke-virtual {v6}, Ljava/io/BufferedInputStream;->close()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 687
    :cond_12
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->flush()V

    .line 688
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    move-wide/from16 v1, p2

    cmp-long v3, v4, v1

    if-nez v3, :cond_16

    .line 693
    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_e

    :cond_13
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u65e0\u6cd5\u8986\u76d6\u65e7\u5b89\u88c5\u5305\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    :goto_e
    move-object/from16 v1, p4

    .line 694
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 695
    invoke-static/range {p4 .. p4}, Laurabuyfix/UpdateDownloader;->cleanPartFiles(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 697
    aput-boolean v1, v25, v2

    return-void

    .line 694
    :cond_15
    :try_start_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u4fdd\u5b58\u5b89\u88c5\u5305\u5931\u8d25"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 690
    :cond_16
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 691
    new-instance v0, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5408\u5e76\u540e\u6587\u4ef6\u5927\u5c0f\u4e0d\u4e00\u81f4\uff08"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_f

    :catchall_6
    move-exception v0

    move-object/from16 v25, v10

    :goto_f
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 697
    aput-boolean v1, v25, v2

    .line 698
    throw v0
.end method

.method private downloadRangeOnce(Ljava/lang/String;JJLjava/io/File;J[JIJ)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p7

    move-wide/from16 v4, p11

    const-string v0, "HTTP "

    const/4 v6, 0x0

    .line 706
    :try_start_0
    iget-boolean v7, v1, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v7, :cond_7

    .line 707
    invoke-static/range {p1 .. p5}, Laurabuyfix/UpdateDownloader;->openGet(Ljava/lang/String;JJ)Ljava/net/HttpURLConnection;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 708
    :try_start_1
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    .line 709
    iget-object v9, v1, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v9, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/16 v9, 0xce

    const/16 v10, 0xc8

    if-eq v8, v9, :cond_1

    if-ne v8, v10, :cond_0

    goto :goto_0

    .line 711
    :cond_0
    new-instance v2, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    if-eq v8, v10, :cond_6

    .line 717
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    const/high16 v9, 0x10000

    invoke-direct {v0, v8, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 718
    new-instance v8, Ljava/io/RandomAccessFile;

    const-string v9, "rw"

    move-object/from16 v10, p6

    invoke-direct {v8, v10, v9}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 719
    new-instance v9, Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;

    invoke-direct {v9, v8}, Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;-><init>(Ljava/io/RandomAccessFile;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 720
    :try_start_2
    invoke-virtual {v8, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v11, 0x40000

    .line 721
    new-array v11, v11, [B

    const-wide/16 v12, 0x0

    .line 724
    :goto_1
    invoke-virtual {v0, v11}, Ljava/io/InputStream;->read([B)I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_4

    .line 725
    iget-boolean v15, v1, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v15, :cond_3

    const/4 v15, 0x0

    .line 726
    invoke-virtual {v8, v11, v15, v14}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v14, v14

    add-long/2addr v12, v14

    add-long v14, v2, v12

    cmp-long v16, v14, v4

    if-lez v16, :cond_2

    goto :goto_2

    .line 733
    :cond_2
    aput-wide v14, p9, p10

    goto :goto_1

    .line 725
    :cond_3
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {v0, v6}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0

    .line 735
    :cond_4
    :goto_2
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 737
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 738
    invoke-virtual/range {p6 .. p6}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 739
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    aput-wide v2, p9, p10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 742
    iget-object v0, v1, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v0, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v7, :cond_5

    .line 743
    :try_start_4
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    :cond_5
    return-void

    :catchall_1
    move-exception v0

    move-object v6, v9

    goto :goto_3

    .line 715
    :cond_6
    :try_start_5
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "range not honored by mirror"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_3

    .line 706
    :cond_7
    :try_start_6
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {v0, v6}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    move-object v7, v6

    :goto_3
    if-eqz v6, :cond_8

    .line 741
    :try_start_7
    iget-object v2, v6, Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 742
    :catchall_4
    :cond_8
    iget-object v2, v1, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v2, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v7, :cond_9

    .line 743
    :try_start_8
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 744
    :catchall_5
    :cond_9
    throw v0
.end method

.method private downloadSingleStream(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v0, p4

    const-string v1, "HTTP "

    .line 748
    new-instance v12, Ljava/io/File;

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".part"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v12, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 749
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v2

    const-wide/16 v13, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide v2, v13

    :goto_0
    cmp-long v4, v2, v13

    if-lez v4, :cond_2

    cmp-long v5, p2, v13

    if-lez v5, :cond_2

    cmp-long v5, v2, p2

    if-ltz v5, :cond_2

    .line 751
    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_1
    return-void

    :cond_2
    const-wide/16 v5, -0x1

    if-lez v4, :cond_3

    move-wide v7, v2

    goto :goto_1

    :cond_3
    move-wide v7, v5

    :goto_1
    const/4 v15, 0x0

    move-object/from16 v9, p1

    .line 757
    :try_start_0
    invoke-static {v9, v7, v8, v5, v6}, Laurabuyfix/UpdateDownloader;->openGet(Ljava/lang/String;JJ)Ljava/net/HttpURLConnection;

    move-result-object v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 758
    :try_start_1
    iget-object v5, v11, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 759
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const/16 v6, 0xc8

    if-lez v4, :cond_4

    if-ne v5, v6, :cond_4

    move-wide v2, v13

    goto :goto_2

    :cond_4
    if-eq v5, v6, :cond_6

    const/16 v4, 0xce

    if-ne v5, v4, :cond_5

    goto :goto_2

    .line 765
    :cond_5
    :try_start_2
    new-instance v0, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_2
    move-wide v4, v2

    cmp-long v1, p2, v13

    if-gtz v1, :cond_7

    .line 768
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    cmp-long v1, v6, v13

    if-lez v1, :cond_7

    add-long v1, v2, v6

    move-wide v7, v1

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v15, v10

    goto/16 :goto_b

    :cond_7
    move-wide/from16 v7, p2

    .line 771
    :goto_3
    :try_start_3
    iput-wide v7, v11, Laurabuyfix/UpdateDownloader;->lastTotal:J

    .line 772
    new-instance v9, Ljava/io/BufferedInputStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-direct {v9, v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 773
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    invoke-direct {v6, v12, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 774
    invoke-virtual {v6, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v1, 0x40000

    .line 775
    new-array v2, v1, [B

    .line 777
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 781
    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u2026"

    iput-object v1, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    move-wide/from16 v18, v16

    move-wide/from16 v16, v4

    .line 782
    :goto_4
    invoke-virtual {v9, v2}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    const/4 v3, -0x1

    if-eq v1, v3, :cond_b

    .line 783
    :try_start_4
    iget-boolean v3, v11, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v3, :cond_a

    const/4 v3, 0x0

    .line 784
    invoke-virtual {v6, v2, v3, v1}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v13, v1

    add-long/2addr v13, v4

    .line 786
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    sub-long v4, v20, v18

    const-wide/16 v22, 0x15e

    cmp-long v1, v4, v22

    if-ltz v1, :cond_9

    sub-long v16, v13, v16

    const-wide/16 v18, 0x3e8

    mul-long v16, v16, v18

    move-object/from16 v22, v2

    const-wide/16 v1, 0x1

    .line 788
    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    div-long v4, v16, v1

    .line 790
    iput-wide v4, v11, Laurabuyfix/UpdateDownloader;->lastSpeed:J

    .line 791
    iput-wide v13, v11, Laurabuyfix/UpdateDownloader;->lastDl:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-wide/16 v1, 0x0

    cmp-long v16, v7, v1

    if-lez v16, :cond_8

    const-wide/16 v1, 0x64

    mul-long/2addr v1, v13

    .line 792
    :try_start_5
    div-long/2addr v1, v7

    move-wide/from16 p1, v4

    const-wide/16 v3, 0x63

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    long-to-int v3, v1

    goto :goto_5

    :cond_8
    move-wide/from16 p1, v4

    :goto_5
    :try_start_6
    iput v3, v11, Laurabuyfix/UpdateDownloader;->lastPercent:I

    .line 793
    iget-object v1, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {v11, v1}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    .line 794
    iget v4, v11, Laurabuyfix/UpdateDownloader;->lastPercent:I

    iget-object v5, v11, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v1, p0

    move-wide v2, v13

    move-wide/from16 v16, p1

    move/from16 v18, v4

    move-object/from16 v19, v5

    move-wide v4, v7

    move-object/from16 v23, v6

    move/from16 v6, v18

    move-wide/from16 p1, v13

    move-wide v13, v7

    move-wide/from16 v7, v16

    move-object/from16 v24, v9

    move-object/from16 v9, v19

    move-object/from16 v25, v10

    move-object/from16 v10, p5

    :try_start_7
    invoke-direct/range {v1 .. v10}, Laurabuyfix/UpdateDownloader;->pushProgress(JJIJLjava/lang/String;Landroid/app/NotificationManager;)V

    move-wide/from16 v16, p1

    move-wide/from16 v18, v20

    goto :goto_6

    :cond_9
    move-object/from16 v22, v2

    move-object/from16 v23, v6

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-wide/from16 p1, v13

    move-wide v13, v7

    :goto_6
    move-wide/from16 v4, p1

    move-wide v7, v13

    move-object/from16 v2, v22

    move-object/from16 v6, v23

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    const-wide/16 v13, 0x0

    goto/16 :goto_4

    :cond_a
    move-object/from16 v25, v10

    .line 783
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {v0, v15}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object/from16 v25, v10

    :goto_7
    move-object/from16 v15, v25

    goto/16 :goto_b

    :cond_b
    move-object/from16 v23, v6

    move-wide v13, v7

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    .line 797
    :try_start_8
    invoke-virtual/range {v23 .. v23}, Ljava/io/RandomAccessFile;->close()V

    .line 798
    invoke-virtual/range {v24 .. v24}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    const-wide/16 v1, 0x0

    cmp-long v1, v13, v1

    if-lez v1, :cond_d

    cmp-long v1, v4, v13

    if-nez v1, :cond_c

    goto :goto_8

    .line 801
    :cond_c
    :try_start_9
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6587\u4ef6\u672a\u4e0b\u8f7d\u5b8c\u6574\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "\uff09\uff0c\u8bf7\u91cd\u8bd5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 803
    :cond_d
    :goto_8
    :try_start_a
    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    if-eqz v1, :cond_f

    :try_start_b
    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_9

    :cond_e
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u65e0\u6cd5\u8986\u76d6\u65e7\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 804
    :cond_f
    :goto_9
    :try_start_c
    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    if-eqz v0, :cond_11

    .line 806
    iget-object v0, v11, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    move-object/from16 v1, v25

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v1, :cond_10

    .line 807
    :try_start_d
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    :catchall_3
    :cond_10
    return-void

    :cond_11
    move-object/from16 v1, v25

    .line 804
    :try_start_e
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u4fdd\u5b58\u5b89\u88c5\u5305\u5931\u8d25"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_a

    :catchall_5
    move-exception v0

    move-object/from16 v1, v25

    goto :goto_a

    :catchall_6
    move-exception v0

    move-object v1, v10

    :goto_a
    move-object v15, v1

    goto :goto_b

    :catchall_7
    move-exception v0

    .line 806
    :goto_b
    iget-object v1, v11, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v1, v15}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v15, :cond_12

    .line 807
    :try_start_f
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 808
    :catchall_8
    :cond_12
    throw v0
.end method

.method private downloadWithChunksOrStream(Ljava/lang/String;Ljava/io/File;Landroid/app/NotificationManager;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 492
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 494
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v0, v0, Laurabuyfix/GhUpdater$Info;->apkSize:J

    const-wide/32 v2, 0x400000

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ltz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    .line 496
    :goto_0
    invoke-direct {p0, p1, v6}, Laurabuyfix/UpdateDownloader;->probeOne(Ljava/lang/String;I)Laurabuyfix/UpdateDownloader$ProbeRes;

    move-result-object v7

    .line 497
    iget-boolean v8, v7, Laurabuyfix/UpdateDownloader$ProbeRes;->ok:Z

    if-eqz v8, :cond_3

    .line 498
    iget-wide v8, v7, Laurabuyfix/UpdateDownloader$ProbeRes;->total:J

    const-wide/16 v10, 0x0

    cmp-long v4, v8, v10

    if-lez v4, :cond_1

    iget-wide v0, v7, Laurabuyfix/UpdateDownloader$ProbeRes;->total:J

    .line 499
    :cond_1
    iget-boolean v4, v7, Laurabuyfix/UpdateDownloader$ProbeRes;->rangeOk:Z

    if-eqz v4, :cond_2

    cmp-long v2, v0, v2

    if-ltz v2, :cond_2

    move v5, v6

    :cond_2
    move v4, v5

    :cond_3
    const/4 v2, 0x0

    if-eqz v4, :cond_5

    move-object v6, p0

    move-object v7, p1

    move-wide v8, v0

    move-object v10, p2

    move-object v11, p3

    .line 506
    :try_start_0
    invoke-direct/range {v6 .. v11}, Laurabuyfix/UpdateDownloader;->downloadChunks(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 508
    :catchall_0
    iget-boolean v3, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v3, :cond_4

    move-object v6, p0

    move-object v7, p1

    move-wide v8, v0

    move-object v10, p2

    move-object v11, p3

    .line 509
    invoke-direct/range {v6 .. v11}, Laurabuyfix/UpdateDownloader;->downloadSingleStream(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V

    goto :goto_1

    .line 508
    :cond_4
    new-instance p1, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {p1, v2}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw p1

    :cond_5
    move-object v6, p0

    move-object v7, p1

    move-wide v8, v0

    move-object v10, p2

    move-object v11, p3

    .line 512
    invoke-direct/range {v6 .. v11}, Laurabuyfix/UpdateDownloader;->downloadSingleStream(Ljava/lang/String;JLjava/io/File;Landroid/app/NotificationManager;)V

    .line 514
    :goto_1
    iget-boolean p1, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez p1, :cond_7

    .line 516
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->length()J

    :cond_6
    return-void

    .line 514
    :cond_7
    new-instance p1, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {p1, v2}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw p1
.end method

.method private ensureChannel()Landroid/app/NotificationManager;
    .locals 5

    .line 977
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 979
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "update_download"

    const-string v3, "\u66f4\u65b0\u4e0b\u8f7d"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 980
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 981
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static fileProviderUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 960
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".aurafiles"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 961
    const-string v1, "androidx.core.content.FileProvider"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 963
    :try_start_0
    const-string v3, "d"

    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/io/File;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 964
    filled-new-array {p0, v0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    .line 966
    :catchall_0
    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/io/File;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getUriForFile"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 967
    filled-new-array {p0, v0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0
.end method

.method private static httpGetSmall(Ljava/lang/String;II)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 833
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 834
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 835
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 836
    const-string p1, "User-Agent"

    const-string p2, "MelodyMusic-GitHub-Updater"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 837
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0xc8

    if-lt p1, p2, :cond_3

    const/16 p2, 0x12c

    if-lt p1, p2, :cond_0

    goto :goto_1

    .line 839
    :cond_0
    new-instance p1, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 840
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x1000

    .line 841
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 842
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    const/high16 v5, 0x10000

    if-ge v3, v5, :cond_1

    .line 843
    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v1, v2, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v3, v4

    goto :goto_0

    .line 846
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 847
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz p0, :cond_2

    .line 851
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_2
    return-object p1

    :cond_3
    :goto_1
    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_4
    return-object v0

    :catchall_2
    move-object p0, v0

    :catchall_3
    if-eqz p0, :cond_5

    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    :cond_5
    return-object v0
.end method

.method public static installApk(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 941
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 942
    invoke-static {p0}, Laurabuyfix/UpdateDownloader;->canInstall(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 945
    invoke-static {p0, p1}, Laurabuyfix/UpdateDownloader;->fileProviderUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 946
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 947
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x10000001

    .line 948
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 950
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 952
    :catch_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.INSTALL_PACKAGE"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 953
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 954
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 955
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void

    .line 943
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "NEED_INSTALL_PERM"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 941
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5b89\u88c5\u5305\u6587\u4ef6\u4e0d\u5b58\u5728\u6216\u5df2\u88ab\u6e05\u7406"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized isRunning()Z
    .locals 2

    const-class v0, Laurabuyfix/UpdateDownloader;

    monitor-enter v0

    .line 98
    :try_start_0
    sget-object v1, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;

    if-eqz v1, :cond_0

    .line 99
    iget-boolean v1, v1, Laurabuyfix/UpdateDownloader;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static lastCompletedFile()Ljava/io/File;
    .locals 1

    .line 102
    sget-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedFile:Ljava/io/File;

    return-object v0
.end method

.method public static lastCompletedVersion()Ljava/lang/String;
    .locals 1

    .line 103
    sget-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedInfoVersion:Ljava/lang/String;

    return-object v0
.end method

.method private loadMirrorPrefixes()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 309
    const-string v0, "mirrors_json"

    const-string v1, "mirrors_time"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 310
    iget-object v3, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    const-string v4, "aura_update_prefs"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 312
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    .line 313
    invoke-interface {v3, v1, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    const/4 v4, 0x0

    .line 314
    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_0

    sub-long v8, v6, v8

    const-wide/32 v11, 0x5265c00

    cmp-long v8, v8, v11

    if-gez v8, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->tryFetchRemoteMirrors()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 322
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object v4, v8

    goto :goto_1

    :cond_1
    if-eqz v10, :cond_2

    :goto_0
    move-object v4, v10

    :cond_2
    :goto_1
    if-eqz v4, :cond_3

    .line 327
    invoke-static {v4, v2}, Laurabuyfix/UpdateDownloader;->parseMirrorJsonInto(Ljava/lang/String;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 329
    :catchall_0
    :cond_3
    sget-object v0, Laurabuyfix/UpdateDownloader;->DEFAULT_MIRRORS:[Ljava/lang/String;

    array-length v1, v0

    :goto_2
    if-ge v5, v1, :cond_5

    aget-object v3, v0, v5

    .line 330
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    return-object v2
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 3

    .line 1033
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalizeSha(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 903
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 904
    const-string v1, "sha256:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x7

    if-eqz v1, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 905
    :cond_1
    const-string v1, "sha256="

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 906
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0
.end method

.method private notifyDoneNotification(Landroid/app/NotificationManager;Ljava/io/File;)V
    .locals 5

    const-string v0, "MelodyMusic "

    .line 1007
    invoke-direct {p0, p1}, Laurabuyfix/UpdateDownloader;->cancelNotif(Landroid/app/NotificationManager;)V

    if-nez p1, :cond_0

    return-void

    .line 1011
    :cond_0
    :try_start_0
    new-instance v1, Landroid/app/Notification$Builder;

    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    const-string v3, "update_download"

    invoke-direct {v1, v2, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1013
    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    invoke-static {v2, p2}, Laurabuyfix/UpdateDownloader;->fileProviderUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    .line 1014
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1015
    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v2, p2, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p2, 0x10000001

    .line 1016
    invoke-virtual {v2, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1017
    iget-object p2, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    const/high16 v3, 0xc000000

    const/4 v4, 0x1

    invoke-static {p2, v4, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    const v2, 0x1080082

    .line 1019
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1020
    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->verLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u4e0b\u8f7d\u5b8c\u6210"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v2, "\u70b9\u51fb\u5b89\u88c5\u6700\u65b0\u7248\u672c"

    .line 1021
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 1022
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 1023
    invoke-virtual {v0, p2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 1024
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    const v0, 0x4d554431    # 2.23626E8f

    invoke-virtual {p1, v0, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private notifyProgressCallback(Ljava/lang/String;)V
    .locals 13

    .line 1037
    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    if-nez v2, :cond_0

    return-void

    .line 1039
    :cond_0
    iget-wide v3, p0, Laurabuyfix/UpdateDownloader;->lastDl:J

    iget-wide v5, p0, Laurabuyfix/UpdateDownloader;->lastTotal:J

    iget-wide v8, p0, Laurabuyfix/UpdateDownloader;->lastSpeed:J

    .line 1040
    iget v7, p0, Laurabuyfix/UpdateDownloader;->lastPercent:I

    .line 1041
    sget-object v11, Laurabuyfix/UpdateDownloader;->MAIN:Landroid/os/Handler;

    new-instance v12, Laurabuyfix/UpdateDownloader$6;

    move-object v0, v12

    move-object v1, p0

    move-object v10, p1

    invoke-direct/range {v0 .. v10}, Laurabuyfix/UpdateDownloader$6;-><init>(Laurabuyfix/UpdateDownloader;Laurabuyfix/UpdateDownloader$Listener;JJIJLjava/lang/String;)V

    invoke-virtual {v11, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static openGet(Ljava/lang/String;JJ)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 817
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 818
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/4 v0, 0x1

    .line 819
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v0, 0x2ee0

    .line 820
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 821
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 822
    const-string v0, "User-Agent"

    const-string v1, "MelodyMusic-GitHub-Updater"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    cmp-long v0, p3, p1

    .line 824
    const-string v1, "-"

    const-string v2, "bytes="

    if-ltz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 825
    :goto_0
    const-string p2, "Range"

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public static openInstallPermSettings(Landroid/content/Context;)V
    .locals 4

    const-string v0, "package:"

    .line 933
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 934
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    .line 935
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 936
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static parseMirrorJsonInto(Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 349
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 351
    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 352
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 353
    :cond_0
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 355
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 356
    const-string p0, "mirrors"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    move-object v1, p0

    .line 358
    :cond_1
    const-string p0, "prefixes"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_2

    if-eqz p0, :cond_2

    move-object v1, p0

    :catchall_0
    :cond_2
    :goto_0
    if-nez v1, :cond_3

    return-void

    :cond_3
    const/4 p0, 0x0

    .line 363
    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p0, v0, :cond_6

    .line 364
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    .line 365
    instance-of v2, v0, Ljava/lang/String;

    const-string v3, "http"

    if-eqz v2, :cond_4

    .line 366
    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 367
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 368
    :cond_4
    instance-of v2, v0, Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    .line 369
    check-cast v0, Lorg/json/JSONObject;

    const-string v2, "prefix"

    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "url"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 370
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method

.method private postDone(Ljava/io/File;)V
    .locals 3

    .line 1049
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    if-nez v0, :cond_0

    return-void

    .line 1051
    :cond_0
    sget-object v1, Laurabuyfix/UpdateDownloader;->MAIN:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/UpdateDownloader$7;

    invoke-direct {v2, p0, v0, p1}, Laurabuyfix/UpdateDownloader$7;-><init>(Laurabuyfix/UpdateDownloader;Laurabuyfix/UpdateDownloader$Listener;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private postFail(Ljava/lang/String;)V
    .locals 3

    .line 1059
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    if-nez v0, :cond_0

    return-void

    .line 1061
    :cond_0
    sget-object v1, Laurabuyfix/UpdateDownloader;->MAIN:Landroid/os/Handler;

    new-instance v2, Laurabuyfix/UpdateDownloader$8;

    invoke-direct {v2, p0, v0, p1}, Laurabuyfix/UpdateDownloader$8;-><init>(Laurabuyfix/UpdateDownloader;Laurabuyfix/UpdateDownloader$Listener;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private probeAndSort(Ljava/util/List;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 396
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 398
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x6

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    .line 399
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 400
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 401
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 403
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 404
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Laurabuyfix/UpdateDownloader$2;

    invoke-direct {v6, p0, v4, v1, v2}, Laurabuyfix/UpdateDownloader$2;-><init>(Laurabuyfix/UpdateDownloader;Ljava/lang/String;ILjava/util/List;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "gh-probe-"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 410
    invoke-virtual {v5, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 411
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 412
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 414
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x1964

    add-long/2addr v0, v4

    .line 415
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :catchall_0
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Thread;

    .line 416
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v5, v0, v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-gtz v7, :cond_2

    goto :goto_2

    .line 418
    :cond_2
    :try_start_0
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 420
    :cond_3
    :goto_2
    new-instance v0, Laurabuyfix/UpdateDownloader$3;

    invoke-direct {v0, p0}, Laurabuyfix/UpdateDownloader$3;-><init>(Laurabuyfix/UpdateDownloader;)V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 425
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 426
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/UpdateDownloader$ProbeRes;

    iget-object v2, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->url:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 428
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_5

    .line 429
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    :goto_5
    return-object v0
.end method

.method private probeOne(Ljava/lang/String;I)Laurabuyfix/UpdateDownloader$ProbeRes;
    .locals 20

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 434
    new-instance v2, Laurabuyfix/UpdateDownloader$ProbeRes;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Laurabuyfix/UpdateDownloader$ProbeRes;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    .line 435
    iput-object v0, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->url:Ljava/lang/String;

    .line 436
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide v6, 0x7fffffffffffffffL

    const/4 v8, 0x0

    .line 439
    :try_start_0
    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 440
    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const/4 v3, 0x1

    .line 441
    :try_start_1
    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v9, 0xfa0

    .line 442
    invoke-virtual {v0, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v9, 0x1194

    .line 443
    invoke-virtual {v0, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 444
    const-string v9, "User-Agent"

    const-string v10, "MelodyMusic-GitHub-Updater"

    invoke-virtual {v0, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    const-string v9, "Range"

    const-string v10, "bytes=0-1023"

    invoke-virtual {v0, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    const-string v9, "GET"

    invoke-virtual {v0, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 447
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object/from16 v10, p0

    .line 448
    :try_start_2
    iget-object v11, v10, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v11, v11, Laurabuyfix/GhUpdater$Info;->apkSize:J

    const/16 v13, 0xce

    const-wide/16 v14, 0x0

    if-ne v9, v13, :cond_0

    .line 450
    iput-boolean v3, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->rangeOk:Z

    .line 451
    const-string v9, "Content-Range"

    invoke-virtual {v0, v9}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 452
    const-string v13, "/"

    invoke-virtual {v9, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-eqz v13, :cond_1

    const/16 v13, 0x2f

    .line 453
    :try_start_3
    invoke-virtual {v9, v13}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v13

    add-int/2addr v13, v3

    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    cmp-long v9, v16, v14

    if-lez v9, :cond_1

    :goto_0
    move-wide/from16 v11, v16

    goto :goto_1

    :cond_0
    const/16 v13, 0xc8

    if-lt v9, v13, :cond_7

    const/16 v13, 0x12c

    if-ge v9, v13, :cond_7

    .line 456
    :try_start_4
    iput-boolean v8, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->rangeOk:Z

    .line 457
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v16

    cmp-long v9, v16, v14

    if-lez v9, :cond_1

    goto :goto_0

    .line 463
    :catchall_0
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    const/16 v13, 0x400

    .line 464
    new-array v3, v13, [B

    move v14, v8

    :goto_2
    if-ge v14, v13, :cond_3

    rsub-int v15, v14, 0x400

    .line 467
    invoke-virtual {v9, v3, v14, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-gez v15, :cond_2

    goto :goto_3

    :cond_2
    add-int/2addr v14, v15

    goto :goto_2

    .line 471
    :cond_3
    :goto_3
    :try_start_5
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 472
    :catchall_1
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v3, v18, v4

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 473
    iput-wide v11, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->total:J

    if-nez v1, :cond_4

    const-wide/16 v16, 0x0

    goto :goto_4

    :cond_4
    int-to-long v8, v1

    const-wide/16 v11, 0xa

    mul-long/2addr v8, v11

    const-wide/16 v11, 0x14

    add-long/2addr v8, v11

    move-wide/from16 v16, v8

    :goto_4
    add-long v3, v3, v16

    .line 475
    iput-wide v3, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->cost:J

    if-lez v14, :cond_5

    const/4 v3, 0x1

    goto :goto_5

    :cond_5
    const/4 v3, 0x0

    .line 476
    :goto_5
    iput-boolean v3, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->ok:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v0, :cond_6

    .line 483
    :try_start_7
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    :cond_6
    return-object v2

    .line 460
    :cond_7
    :try_start_8
    iput-wide v6, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->cost:J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v0, :cond_8

    .line 483
    :try_start_9
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    :cond_8
    return-object v2

    :catchall_4
    move-object/from16 v10, p0

    :catchall_5
    move-object v3, v0

    goto :goto_6

    :catchall_6
    move-object/from16 v10, p0

    .line 479
    :goto_6
    :try_start_a
    iput-wide v6, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->cost:J

    const/4 v0, 0x0

    .line 480
    iput-boolean v0, v2, Laurabuyfix/UpdateDownloader$ProbeRes;->ok:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-eqz v3, :cond_9

    .line 483
    :try_start_b
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    :cond_9
    return-object v2

    :catchall_8
    move-exception v0

    if-eqz v3, :cond_a

    :try_start_c
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 484
    :catchall_9
    :cond_a
    throw v0
.end method

.method private pushProgress(JJIJLjava/lang/String;Landroid/app/NotificationManager;)V
    .locals 11

    move/from16 v0, p5

    move-object/from16 v1, p9

    const-string v2, " \u00b7 "

    const-string v3, "MelodyMusic "

    if-nez v1, :cond_0

    return-void

    .line 990
    :cond_0
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->verLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 991
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v5, 0x0

    cmp-long v7, p3, v5

    const-string v8, " MB"

    if-lez v7, :cond_1

    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "% \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Laurabuyfix/UpdateDownloader;->mb(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3, p4}, Laurabuyfix/UpdateDownloader;->mb(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, p2}, Laurabuyfix/UpdateDownloader;->mb(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :goto_1
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v5, p6, v5

    if-lez v5, :cond_2

    .line 992
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p6 .. p7}, Laurabuyfix/UpdateDownloader;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " MB/s"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    const-string v2, ""

    :goto_2
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 994
    new-instance v4, Landroid/app/Notification$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v5, p0

    :try_start_2
    iget-object v6, v5, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    const-string v8, "update_download"

    invoke-direct {v4, v6, v8}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v6, 0x1080081

    .line 995
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v6

    .line 996
    invoke-virtual {v6, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 997
    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v3, 0x1

    .line 998
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 999
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    const/4 v2, 0x0

    if-lez v7, :cond_3

    const/16 v3, 0x64

    .line 1000
    invoke-virtual {v4, v3, v0, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_3

    .line 1001
    :cond_3
    invoke-virtual {v4, v2, v2, v3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 1002
    :goto_3
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const v2, 0x4d554431    # 2.23626E8f

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_0
    move-object v5, p0

    :catchall_1
    :goto_4
    return-void
.end method

.method private runDownload()V
    .locals 15

    const-string v0, "MelodyMusic-"

    .line 192
    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->ensureChannel()Landroid/app/NotificationManager;

    move-result-object v11

    const/4 v12, 0x0

    .line 194
    :try_start_0
    iget-boolean v1, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    const/4 v13, 0x0

    if-nez v1, :cond_b

    .line 195
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v1, v1, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 196
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_a

    .line 197
    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v2, v2, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v2, v2, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 198
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->assetName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Laurabuyfix/UpdateDownloader;->verLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".apk"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 197
    :goto_0
    invoke-static {v0}, Laurabuyfix/UpdateDownloader;->safeFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-direct {p0, v1}, Laurabuyfix/UpdateDownloader;->buildCandidateUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object v14

    .line 201
    const-string v1, "\u6b63\u5728\u6d4b\u901f\u9009\u62e9\u4e0b\u8f7d\u6e90\u2026"

    iput-object v1, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    .line 202
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {p0, v1}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    .line 203
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v1, v1, Laurabuyfix/GhUpdater$Info;->apkSize:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v1, v1, Laurabuyfix/GhUpdater$Info;->apkSize:J

    move-wide v4, v1

    goto :goto_1

    :cond_1
    move-wide v4, v3

    .line 204
    :goto_1
    iget-object v9, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    const-wide/16 v2, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    move-object v1, p0

    move-object v10, v11

    invoke-direct/range {v1 .. v10}, Laurabuyfix/UpdateDownloader;->pushProgress(JJIJLjava/lang/String;Landroid/app/NotificationManager;)V

    .line 206
    invoke-direct {p0, v14}, Laurabuyfix/UpdateDownloader;->probeAndSort(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 207
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 210
    iget-object v2, p0, Laurabuyfix/UpdateDownloader;->appCtx:Landroid/content/Context;

    invoke-static {v2}, Laurabuyfix/UpdateDownloader;->workDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 211
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, v14, v12}, Laurabuyfix/UpdateDownloader;->verifyFile(Ljava/io/File;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 213
    iput-object v14, p0, Laurabuyfix/UpdateDownloader;->completedFile:Ljava/io/File;

    .line 214
    sput-object v14, Laurabuyfix/UpdateDownloader;->sLastCompletedFile:Ljava/io/File;

    .line 215
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    sput-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedInfoVersion:Ljava/lang/String;

    .line 216
    iput-boolean v12, p0, Laurabuyfix/UpdateDownloader;->running:Z

    .line 217
    invoke-direct {p0, v11, v14}, Laurabuyfix/UpdateDownloader;->notifyDoneNotification(Landroid/app/NotificationManager;Ljava/io/File;)V

    .line 218
    invoke-direct {p0, v14}, Laurabuyfix/UpdateDownloader;->postDone(Ljava/io/File;)V

    return-void

    :cond_2
    move v0, v12

    move-object v2, v13

    .line 225
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_7

    const/4 v3, 0x4

    if-ge v0, v3, :cond_7

    .line 226
    iget-boolean v2, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    if-nez v2, :cond_6

    .line 227
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v0, :cond_3

    .line 228
    const-string v3, "\u6b63\u5728\u4e0b\u8f7d\u2026"

    goto :goto_3

    :cond_3
    const-string v3, "\u5207\u6362\u4e0b\u8f7d\u6e90\u91cd\u8bd5\u2026"

    :goto_3
    iput-object v3, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;
    :try_end_0
    .catch Laurabuyfix/UpdateDownloader$CancelledException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 230
    :try_start_1
    invoke-direct {p0, v2, v14, v11}, Laurabuyfix/UpdateDownloader;->downloadWithChunksOrStream(Ljava/lang/String;Ljava/io/File;Landroid/app/NotificationManager;)V
    :try_end_1
    .catch Laurabuyfix/UpdateDownloader$CancelledException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 241
    :try_start_2
    const-string v0, "\u6b63\u5728\u6821\u9a8c\u5b89\u88c5\u5305\u5b8c\u6574\u6027\u2026"

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    .line 242
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {p0, v0}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 243
    invoke-direct {p0, v14, v0}, Laurabuyfix/UpdateDownloader;->verifyFile(Ljava/io/File;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 248
    invoke-static {v14}, Laurabuyfix/UpdateDownloader;->cleanPartFiles(Ljava/io/File;)V

    .line 249
    sput-object v14, Laurabuyfix/UpdateDownloader;->sLastCompletedFile:Ljava/io/File;

    .line 250
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    sput-object v0, Laurabuyfix/UpdateDownloader;->sLastCompletedInfoVersion:Ljava/lang/String;

    .line 251
    iput-object v14, p0, Laurabuyfix/UpdateDownloader;->completedFile:Ljava/io/File;

    .line 252
    iput-boolean v12, p0, Laurabuyfix/UpdateDownloader;->running:Z

    .line 253
    const-string v0, "\u4e0b\u8f7d\u5b8c\u6210"

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    const/16 v0, 0x64

    .line 254
    iput v0, p0, Laurabuyfix/UpdateDownloader;->lastPercent:I

    .line 255
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-wide v7, p0, Laurabuyfix/UpdateDownloader;->lastSpeed:J

    iget-object v9, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    const/16 v6, 0x64

    move-object v1, p0

    move-object v10, v11

    invoke-direct/range {v1 .. v10}, Laurabuyfix/UpdateDownloader;->pushProgress(JJIJLjava/lang/String;Landroid/app/NotificationManager;)V

    .line 256
    invoke-direct {p0, v11, v14}, Laurabuyfix/UpdateDownloader;->notifyDoneNotification(Landroid/app/NotificationManager;Ljava/io/File;)V

    .line 257
    invoke-direct {p0, v14}, Laurabuyfix/UpdateDownloader;->postDone(Ljava/io/File;)V
    :try_end_2
    .catch Laurabuyfix/UpdateDownloader$CancelledException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto/16 :goto_6

    .line 244
    :cond_4
    :try_start_3
    invoke-virtual {v14}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 245
    :catchall_0
    :try_start_4
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u5b89\u88c5\u5305\u5927\u5c0f\u6216 SHA-256 \u6821\u9a8c\u4e0d\u5339\u914d\uff0c\u6587\u4ef6\u5df2\u81ea\u52a8\u5220\u9664"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v2

    .line 236
    instance-of v3, v2, Ljava/lang/Exception;

    if-eqz v3, :cond_5

    check-cast v2, Ljava/lang/Exception;

    goto :goto_4

    :cond_5
    new-instance v3, Ljava/lang/Exception;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :catch_0
    move-exception v0

    .line 234
    throw v0

    .line 226
    :cond_6
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {v0, v13}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0

    :cond_7
    if-eqz v2, :cond_8

    goto :goto_5

    .line 239
    :cond_8
    new-instance v2, Ljava/lang/Exception;

    const-string v0, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    :goto_5
    throw v2

    .line 207
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u6240\u6709\u4e0b\u8f7d\u6e90\u5747\u8fde\u63a5\u8d85\u65f6\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 196
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u66f4\u65b0\u5b89\u88c5\u5305\u5730\u5740\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_b
    new-instance v0, Laurabuyfix/UpdateDownloader$CancelledException;

    invoke-direct {v0, v13}, Laurabuyfix/UpdateDownloader$CancelledException;-><init>(Laurabuyfix/UpdateDownloader$1;)V

    throw v0
    :try_end_4
    .catch Laurabuyfix/UpdateDownloader$CancelledException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 265
    iput-boolean v12, p0, Laurabuyfix/UpdateDownloader;->running:Z

    .line 266
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 267
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_d

    :cond_c
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 268
    :cond_d
    iput-object v1, p0, Laurabuyfix/UpdateDownloader;->failReason:Ljava/lang/String;

    .line 269
    invoke-direct {p0, v11}, Laurabuyfix/UpdateDownloader;->cancelNotif(Landroid/app/NotificationManager;)V

    .line 270
    invoke-direct {p0, v1}, Laurabuyfix/UpdateDownloader;->postFail(Ljava/lang/String;)V

    goto :goto_6

    .line 259
    :catch_1
    iput-boolean v12, p0, Laurabuyfix/UpdateDownloader;->running:Z

    .line 260
    invoke-direct {p0, v11}, Laurabuyfix/UpdateDownloader;->cancelNotif(Landroid/app/NotificationManager;)V

    .line 262
    const-string v0, "\u5df2\u53d6\u6d88\u4e0b\u8f7d\uff08\u5df2\u4e0b\u8f7d\u5206\u5757\u4fdd\u7559\uff0c\u91cd\u8bd5\u53ef\u65ad\u70b9\u7eed\u4f20\uff09"

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->failReason:Ljava/lang/String;

    .line 263
    invoke-direct {p0, v0}, Laurabuyfix/UpdateDownloader;->postFail(Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method private static safeFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x5c

    const/16 v1, 0x5f

    .line 284
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3a

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 285
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "MelodyMusic-update.apk"

    .line 286
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static sameAsset(Laurabuyfix/GhUpdater$Info;Laurabuyfix/GhUpdater$Info;)Z
    .locals 2

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    .line 129
    :cond_0
    iget-object v0, p0, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_1

    move-object p0, v1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    .line 130
    :goto_0
    iget-object v0, p1, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->apkUrl:Ljava/lang/String;

    .line 131
    :goto_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    :goto_2
    const/4 p0, 0x0

    return p0
.end method

.method private static sha256Hex(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 910
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 911
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    invoke-direct {v1, v2, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 912
    new-array p0, p0, [B

    .line 913
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    invoke-virtual {v0, p0, v4, v2}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 914
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 915
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 916
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 917
    array-length v1, p0

    :goto_1
    if-ge v4, v1, :cond_1

    aget-byte v2, p0, v4

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%02x"

    invoke-static {v3, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 918
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized start(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;Laurabuyfix/UpdateDownloader$Listener;)Laurabuyfix/UpdateDownloader;
    .locals 3

    const-class v0, Laurabuyfix/UpdateDownloader;

    monitor-enter v0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    .line 110
    :try_start_0
    sget-object v1, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;

    if-eqz v1, :cond_2

    .line 111
    iget-boolean v2, v1, Laurabuyfix/UpdateDownloader;->running:Z

    if-eqz v2, :cond_2

    .line 112
    iget-object v2, v1, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    invoke-static {v2, p1}, Laurabuyfix/UpdateDownloader;->sameAsset(Laurabuyfix/GhUpdater$Info;Laurabuyfix/GhUpdater$Info;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz p2, :cond_0

    .line 114
    iput-object p2, v1, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    .line 115
    iget-object p0, v1, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {v1, p0}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    :cond_0
    monitor-exit v0

    return-object v1

    .line 119
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Laurabuyfix/UpdateDownloader;->cancel()V

    .line 121
    :cond_2
    new-instance v1, Laurabuyfix/UpdateDownloader;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/UpdateDownloader;-><init>(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;Laurabuyfix/UpdateDownloader$Listener;)V

    .line 122
    sput-object v1, Laurabuyfix/UpdateDownloader;->sCurrent:Laurabuyfix/UpdateDownloader;

    .line 123
    invoke-direct {v1}, Laurabuyfix/UpdateDownloader;->startBackground()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 124
    monitor-exit v0

    return-object v1

    .line 109
    :cond_3
    :try_start_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ctx/info null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private startBackground()V
    .locals 3

    .line 180
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/UpdateDownloader$1;

    invoke-direct {v1, p0}, Laurabuyfix/UpdateDownloader$1;-><init>(Laurabuyfix/UpdateDownloader;)V

    const-string v2, "aura-update-downloader"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 183
    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->workerThread:Ljava/lang/Thread;

    .line 184
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static sum([J)J
    .locals 6

    .line 855
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget-wide v4, p0, v3

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method private tryFetchRemoteMirrors()Ljava/lang/String;
    .locals 7

    .line 336
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    const-string v1, "/"

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v0, v0, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "iley127425658/MelodyMusic"

    .line 337
    :goto_0
    const-string v2, "main"

    const-string v3, "master"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_3

    .line 338
    aget-object v4, v2, v3

    .line 339
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "https://raw.githubusercontent.com/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/update_mirrors.json"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1770

    .line 340
    invoke-static {v4, v5, v5}, Laurabuyfix/UpdateDownloader;->httpGetSmall(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 341
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "["

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "{"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_1
    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private verLabel()Ljava/lang/String;
    .locals 1

    .line 281
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    invoke-static {v0}, Laurabuyfix/UpdateDownloader;->verLabel(Laurabuyfix/GhUpdater$Info;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static verLabel(Laurabuyfix/GhUpdater$Info;)Ljava/lang/String;
    .locals 1

    .line 277
    iget-object v0, p0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object p0, p0, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Laurabuyfix/GhUpdater$Info;->remoteRawTag:Ljava/lang/String;

    :goto_0
    if-nez p0, :cond_1

    .line 278
    const-string p0, "latest"

    :cond_1
    return-object p0
.end method

.method private verifyFile(Ljava/io/File;Z)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 883
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    goto :goto_0

    .line 884
    :cond_0
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v1, v1, Laurabuyfix/GhUpdater$Info;->apkSize:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    iget-object v3, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-wide v3, v3, Laurabuyfix/GhUpdater$Info;->apkSize:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    return v0

    .line 886
    :cond_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 887
    invoke-virtual {v1}, Ljava/io/FileInputStream;->read()I

    move-result v2

    invoke-virtual {v1}, Ljava/io/FileInputStream;->read()I

    move-result v3

    .line 888
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    const/16 v1, 0x50

    if-ne v2, v1, :cond_4

    const/16 v1, 0x4b

    if-eq v3, v1, :cond_2

    goto :goto_0

    .line 890
    :cond_2
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->info:Laurabuyfix/GhUpdater$Info;

    iget-object v1, v1, Laurabuyfix/GhUpdater$Info;->sha256:Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/UpdateDownloader;->normalizeSha(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_3

    if-eqz v1, :cond_3

    .line 891
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    .line 892
    invoke-static {p1}, Laurabuyfix/UpdateDownloader;->sha256Hex(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 893
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x1

    return p1

    :catchall_0
    :cond_4
    :goto_0
    return v0
.end method

.method private static workDir(Landroid/content/Context;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 291
    const-string v0, "updates"

    const/4 v1, 0x0

    .line 293
    :try_start_0
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 294
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v3

    :catchall_0
    :cond_0
    if-nez v1, :cond_1

    .line 296
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 297
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    .line 298
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 299
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_2
    return-object v1
.end method


# virtual methods
.method public attach(Laurabuyfix/UpdateDownloader$Listener;)V
    .locals 0

    .line 153
    iput-object p1, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    .line 154
    iget-boolean p1, p0, Laurabuyfix/UpdateDownloader;->running:Z

    if-eqz p1, :cond_0

    .line 155
    iget-object p1, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    invoke-direct {p0, p1}, Laurabuyfix/UpdateDownloader;->notifyProgressCallback(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public cancel()V
    .locals 3

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Laurabuyfix/UpdateDownloader;->cancelled:Z

    .line 165
    const-string v0, "\u5df2\u53d6\u6d88"

    iput-object v0, p0, Laurabuyfix/UpdateDownloader;->phase:Ljava/lang/String;

    .line 166
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    monitor-enter v0

    .line 167
    :try_start_0
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 168
    :try_start_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 170
    :cond_0
    :try_start_2
    iget-object v1, p0, Laurabuyfix/UpdateDownloader;->activeConns:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 171
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 172
    sget-object v1, Laurabuyfix/UpdateDownloader;->MAIN:Landroid/os/Handler;

    monitor-enter v1

    .line 173
    :try_start_3
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->workerThread:Ljava/lang/Thread;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    .line 174
    :try_start_4
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->workerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 176
    :catchall_1
    :cond_1
    :try_start_5
    monitor-exit v1

    return-void

    :catchall_2
    move-exception v0

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    :catchall_3
    move-exception v1

    .line 171
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v1
.end method

.method public detach(Laurabuyfix/UpdateDownloader$Listener;)V
    .locals 1

    .line 160
    iget-object v0, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    if-eq v0, p1, :cond_0

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Laurabuyfix/UpdateDownloader;->listener:Laurabuyfix/UpdateDownloader$Listener;

    :cond_1
    return-void
.end method

.method public isRunningSelf()Z
    .locals 1

    .line 150
    iget-boolean v0, p0, Laurabuyfix/UpdateDownloader;->running:Z

    return v0
.end method
