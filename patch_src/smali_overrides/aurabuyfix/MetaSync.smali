.class public final Laurabuyfix/MetaSync;
.super Ljava/lang/Object;
.source "MetaSync.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static sArtRestoredCount:I = 0x0

.field private static sLastGood:Landroid/media/MediaMetadata; = null

.field private static sLastGoodTitle:Ljava/lang/String; = ""

.field private static sLastUpdateMs:J = 0x0L

.field private static sPlaybackCurrent:Ljava/lang/reflect/Method; = null

.field private static sProbeInit:Z = false

.field private static sRejectedCount:I

.field private static sUiHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/MetaSync;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    .locals 0

    .line 14
    invoke-static {p0, p1}, Laurabuyfix/MetaSync;->handle(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V

    return-void
.end method

.method private static cloneWithArt(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .locals 2

    .line 29
    const-string v0, "android.media.metadata.ALBUM_ART"

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 30
    const-string v1, "android.media.metadata.ART"

    invoke-virtual {p1, v1}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    return-object p0

    .line 32
    :cond_1
    new-instance p1, Landroid/media/MediaMetadata$Builder;

    invoke-direct {p1, p0}, Landroid/media/MediaMetadata$Builder;-><init>(Landroid/media/MediaMetadata;)V

    invoke-virtual {p1, v0, v1}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method private static currentTitleSafe()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 40
    :try_start_0
    const-class v1, Laurabuyfix/MetaSync;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 41
    :try_start_1
    sget-boolean v2, Laurabuyfix/MetaSync;->sProbeInit:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 42
    sput-boolean v2, Laurabuyfix/MetaSync;->sProbeInit:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 43
    :try_start_2
    const-string v2, "aurabuyfix.PlaybackProbe"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "current"

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/MetaSync;->sPlaybackCurrent:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 44
    :catchall_0
    :try_start_3
    sput-object v0, Laurabuyfix/MetaSync;->sPlaybackCurrent:Ljava/lang/reflect/Method;

    .line 46
    :cond_0
    :goto_0
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 47
    :try_start_4
    sget-object v1, Laurabuyfix/MetaSync;->sPlaybackCurrent:Ljava/lang/reflect/Method;

    if-nez v1, :cond_1

    return-object v0

    .line 48
    :cond_1
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    .line 50
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 51
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_3

    check-cast v1, Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object v0, v1

    :cond_3
    return-object v0

    :catchall_1
    move-exception v2

    .line 46
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    return-object v0
.end method

.method private static handle(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    .locals 10

    .line 71
    const-string v0, "android.media.metadata.TITLE"

    invoke-virtual {p1, v0}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 74
    sget-object v3, Laurabuyfix/MetaSync;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 75
    :try_start_0
    invoke-static {}, Laurabuyfix/MetaSync;->currentTitleSafe()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    if-eqz v0, :cond_2

    .line 76
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    sget-object v6, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    if-eqz v6, :cond_2

    if-eqz v4, :cond_2

    sget-object v6, Laurabuyfix/MetaSync;->sLastGoodTitle:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 79
    sget p1, Laurabuyfix/MetaSync;->sRejectedCount:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Laurabuyfix/MetaSync;->sRejectedCount:I

    .line 81
    sget-wide v6, Laurabuyfix/MetaSync;->sLastUpdateMs:J

    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-eqz p1, :cond_1

    sub-long v6, v1, v6

    const-wide/16 v8, 0x12c

    cmp-long p1, v6, v8

    if-lez p1, :cond_5

    .line 82
    :cond_1
    sget-object v5, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    .line 83
    sput-wide v1, Laurabuyfix/MetaSync;->sLastUpdateMs:J

    goto :goto_2

    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 87
    sget-object v1, Laurabuyfix/MetaSync;->sLastGoodTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    if-eqz v1, :cond_3

    .line 88
    const-string v1, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p1, v1}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_3

    .line 90
    sget-object v1, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    const-string v2, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v1, v2}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 92
    sget-object v1, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    invoke-static {p1, v1}, Laurabuyfix/MetaSync;->cloneWithArt(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    move-result-object v1

    .line 93
    sget v2, Laurabuyfix/MetaSync;->sArtRestoredCount:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Laurabuyfix/MetaSync;->sArtRestoredCount:I

    goto :goto_1

    :cond_3
    move-object v1, p1

    .line 97
    :goto_1
    sput-object v1, Laurabuyfix/MetaSync;->sLastGood:Landroid/media/MediaMetadata;

    if-nez v0, :cond_4

    .line 98
    const-string v0, ""

    :cond_4
    sput-object v0, Laurabuyfix/MetaSync;->sLastGoodTitle:Ljava/lang/String;

    if-eq v1, p1, :cond_5

    move-object v5, v1

    .line 101
    :cond_5
    :goto_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v5, :cond_6

    .line 103
    :try_start_1
    invoke-virtual {p0, v5}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_6
    return-void

    :catchall_1
    move-exception p0

    .line 101
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static onSessionMeta(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    .locals 2

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/MetaSync;->sUiHandler:Landroid/os/Handler;

    if-nez v0, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/MetaSync;->sUiHandler:Landroid/os/Handler;

    .line 62
    :cond_1
    sget-object v0, Laurabuyfix/MetaSync;->sUiHandler:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/MetaSync$1;

    invoke-direct {v1, p0, p1}, Laurabuyfix/MetaSync$1;-><init>(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method public static statusLine()Ljava/lang/String;
    .locals 3

    .line 108
    const-string v0, "\u6700\u8fd1\u66f2\u76ee\uff1a"

    sget-object v1, Laurabuyfix/MetaSync;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 109
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Laurabuyfix/MetaSync;->sLastGoodTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Laurabuyfix/MetaSync;->sLastGoodTitle:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "\u6682\u65e0"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u5df2\u62e6\u622a\u8de8\u66f2\u8fdf\u5230\u8986\u76d6\uff1a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Laurabuyfix/MetaSync;->sRejectedCount:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6b21\n\u5df2\u81ea\u52a8\u8865\u56de\u5c01\u9762\uff1a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Laurabuyfix/MetaSync;->sArtRestoredCount:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6b21"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    .line 112
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
