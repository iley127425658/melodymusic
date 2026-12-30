.class public final Laurabuyfix/PlaybackQueueOpt;
.super Ljava/lang/Object;
.source "PlaybackQueueOpt.java"


# static fields
.field private static final F_CACHED_QUEUE:Ljava/lang/reflect/Field;

.field private static final MAX_ITEMS:I = 0x1f4

.field private static final M_FROM_JSON:Ljava/lang/reflect/Method;

.field private static final sKeys:[Ljava/lang/String;

.field private static final sLock:Ljava/lang/Object;

.field private static final sRaw:[Ljava/lang/String;

.field private static final sTrack:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/16 v0, 0x1f4

    .line 20
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Laurabuyfix/PlaybackQueueOpt;->sKeys:[Ljava/lang/String;

    .line 21
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Laurabuyfix/PlaybackQueueOpt;->sRaw:[Ljava/lang/String;

    .line 22
    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Laurabuyfix/PlaybackQueueOpt;->sTrack:[Ljava/lang/Object;

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/PlaybackQueueOpt;->sLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 32
    :try_start_0
    const-string v1, "aurabuyfix.PlaybackProbe"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 33
    const-string v2, "fromJson"

    const-class v3, Lorg/json/JSONObject;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    .line 34
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 35
    const-string v4, "cachedQueue"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 36
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v2

    move-object v2, v5

    goto :goto_0

    :catchall_1
    move-exception v1

    move-object v2, v1

    move-object v1, v0

    .line 38
    :goto_0
    const-string v3, "PlaybackProbe"

    const-string v4, "queue opt init failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v2, v0

    move-object v0, v1

    .line 40
    :goto_1
    sput-object v2, Laurabuyfix/PlaybackQueueOpt;->M_FROM_JSON:Ljava/lang/reflect/Method;

    .line 41
    sput-object v0, Laurabuyfix/PlaybackQueueOpt;->F_CACHED_QUEUE:Ljava/lang/reflect/Field;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static keyAt(I)Ljava/lang/String;
    .locals 3

    .line 45
    sget-object v0, Laurabuyfix/PlaybackQueueOpt;->sKeys:[Ljava/lang/String;

    aget-object v1, v0, p0

    if-nez v1, :cond_0

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "item."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 48
    aput-object v1, v0, p0

    :cond_0
    return-object v1
.end method

.method public static parseQueue(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;
    .locals 13

    const/4 v0, 0x0

    .line 55
    :try_start_0
    sget-object v1, Laurabuyfix/PlaybackQueueOpt;->M_FROM_JSON:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_b

    sget-object v1, Laurabuyfix/PlaybackQueueOpt;->F_CACHED_QUEUE:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 56
    :cond_0
    const-string v1, "count"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 57
    const-string v3, "index"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 58
    const-string v4, "position"

    const-wide/16 v5, 0x0

    invoke-interface {p0, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 59
    const-string v6, "playing"

    invoke-interface {p0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 61
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0x1f4

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 62
    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    move v9, v2

    :goto_0
    if-ge v9, v8, :cond_5

    .line 64
    invoke-static {v9}, Laurabuyfix/PlaybackQueueOpt;->keyAt(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {p0, v10, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 65
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_1

    goto :goto_3

    .line 70
    :cond_1
    sget-object v11, Laurabuyfix/PlaybackQueueOpt;->sTrack:[Ljava/lang/Object;

    aget-object v11, v11, v9

    check-cast v11, Laurabuyfix/PlaybackProbe$Track;

    if-eqz v11, :cond_2

    .line 71
    sget-object v12, Laurabuyfix/PlaybackQueueOpt;->sRaw:[Ljava/lang/String;

    aget-object v12, v12, v9

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v12, :cond_2

    goto :goto_2

    .line 75
    :cond_2
    :try_start_1
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 76
    sget-object v12, Laurabuyfix/PlaybackQueueOpt;->M_FROM_JSON:Ljava/lang/reflect/Method;

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v12, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Laurabuyfix/PlaybackProbe$Track;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-object v11, v0

    .line 80
    :goto_1
    :try_start_2
    sget-object v12, Laurabuyfix/PlaybackQueueOpt;->sRaw:[Ljava/lang/String;

    aput-object v10, v12, v9

    .line 81
    sget-object v10, Laurabuyfix/PlaybackQueueOpt;->sTrack:[Ljava/lang/Object;

    aput-object v11, v10, v9

    :goto_2
    if-eqz v11, :cond_4

    .line 84
    iput v9, v11, Laurabuyfix/PlaybackProbe$Track;->index:I

    .line 85
    iput v1, v11, Laurabuyfix/PlaybackProbe$Track;->count:I

    .line 86
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 66
    :cond_3
    :goto_3
    sget-object v10, Laurabuyfix/PlaybackQueueOpt;->sRaw:[Ljava/lang/String;

    aput-object v0, v10, v9

    .line 67
    sget-object v10, Laurabuyfix/PlaybackQueueOpt;->sTrack:[Ljava/lang/Object;

    aput-object v0, v10, v9

    :cond_4
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 90
    :cond_5
    sget-object p0, Laurabuyfix/PlaybackQueueOpt;->F_CACHED_QUEUE:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 92
    monitor-enter v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 93
    :try_start_3
    invoke-virtual {p0, v0, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 94
    monitor-exit v8

    goto :goto_5

    :catchall_1
    move-exception p0

    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p0

    .line 96
    :cond_6
    sget-object v8, Laurabuyfix/PlaybackQueueOpt;->sLock:Ljava/lang/Object;

    monitor-enter v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 97
    :try_start_5
    invoke-virtual {p0, v0, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 98
    monitor-exit v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_5
    if-ltz v3, :cond_7

    .line 102
    :try_start_6
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v3, p0, :cond_7

    .line 103
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/PlaybackProbe$Track;

    goto :goto_7

    .line 105
    :cond_7
    :goto_6
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v2, p0, :cond_9

    .line 106
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Laurabuyfix/PlaybackProbe$Track;

    if-eqz p0, :cond_8

    .line 107
    iget v8, p0, Laurabuyfix/PlaybackProbe$Track;->index:I

    if-ne v8, v3, :cond_8

    goto :goto_7

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_9
    move-object p0, v0

    :goto_7
    if-nez p0, :cond_a

    return-object v0

    .line 115
    :cond_a
    new-instance v2, Laurabuyfix/PlaybackProbe$Track;

    invoke-direct {v2}, Laurabuyfix/PlaybackProbe$Track;-><init>()V

    .line 116
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    .line 117
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    .line 118
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    .line 119
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    .line 120
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    .line 121
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    .line 122
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    .line 123
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    .line 124
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    .line 125
    iget-object v7, p0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    iput-object v7, v2, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    .line 126
    iget-wide v7, p0, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iput-wide v7, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    .line 127
    iput-wide v4, v2, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    .line 128
    iput-boolean v6, v2, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    .line 129
    iput v3, v2, Laurabuyfix/PlaybackProbe$Track;->index:I

    .line 130
    iput v1, v2, Laurabuyfix/PlaybackProbe$Track;->count:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    return-object v2

    :catchall_2
    move-exception p0

    .line 98
    :try_start_7
    monitor-exit v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    :cond_b
    :goto_8
    return-object v0
.end method
