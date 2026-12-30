.class public final Laurabuyfix/PlaybackProbe;
.super Ljava/lang/Object;
.source "PlaybackProbe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/PlaybackProbe$Track;
    }
.end annotation


# static fields
.field private static volatile anchorPosMs:J

.field private static volatile cachedQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/PlaybackProbe$Track;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedTrack:Laurabuyfix/PlaybackProbe$Track;

.field private static volatile lastReadMs:J

.field private static volatile lookedUpPrefs:Z

.field private static volatile posAnchorWallMs:J

.field private static volatile resolvedPrefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Laurabuyfix/PlaybackProbe$Track;

    invoke-direct {v0}, Laurabuyfix/PlaybackProbe$Track;-><init>()V

    sput-object v0, Laurabuyfix/PlaybackProbe;->cachedTrack:Laurabuyfix/PlaybackProbe$Track;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/PlaybackProbe;->cachedQueue:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized currentOriginal()Laurabuyfix/PlaybackProbe$Track;
    .locals 12

    const-class v0, Laurabuyfix/PlaybackProbe;

    monitor-enter v0

    const/4 v1, 0x0

    .line 55
    :try_start_0
    invoke-static {v1}, Laurabuyfix/PlaybackProbe;->refresh(Z)V

    .line 56
    sget-object v1, Laurabuyfix/PlaybackProbe;->cachedTrack:Laurabuyfix/PlaybackProbe$Track;

    .line 57
    new-instance v2, Laurabuyfix/PlaybackProbe$Track;

    invoke-direct {v2}, Laurabuyfix/PlaybackProbe$Track;-><init>()V

    .line 58
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 59
    :try_start_1
    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    .line 60
    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    .line 61
    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    iget-object v3, v1, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    iput-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    iget-wide v3, v1, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iput-wide v3, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    .line 62
    iget-wide v3, v1, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    .line 63
    iget-boolean v5, v1, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_0

    sget-wide v8, Laurabuyfix/PlaybackProbe;->posAnchorWallMs:J

    cmp-long v5, v8, v6

    if-lez v5, :cond_0

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Laurabuyfix/PlaybackProbe;->posAnchorWallMs:J

    sub-long/2addr v8, v10

    cmp-long v5, v8, v6

    if-lez v5, :cond_0

    const-wide/16 v10, 0x3a98

    cmp-long v5, v8, v10

    if-gez v5, :cond_0

    add-long/2addr v3, v8

    .line 67
    :cond_0
    iget-wide v8, v1, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    cmp-long v5, v8, v6

    if-lez v5, :cond_1

    iget-wide v8, v1, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    cmp-long v5, v3, v8

    if-lez v5, :cond_1

    iget-wide v3, v1, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    .line 68
    :cond_1
    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    .line 69
    iget-boolean v3, v1, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    iput-boolean v3, v2, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    iget v3, v1, Laurabuyfix/PlaybackProbe$Track;->index:I

    iput v3, v2, Laurabuyfix/PlaybackProbe$Track;->index:I

    iget v3, v1, Laurabuyfix/PlaybackProbe$Track;->count:I

    iput v3, v2, Laurabuyfix/PlaybackProbe$Track;->count:I

    .line 70
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v2

    .line 70
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static findMid(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 236
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 237
    :cond_0
    const-string v1, "[?&](?:songmid|mid)=([A-Za-z0-9]{14})"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 238
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 239
    :cond_1
    const-string v1, "^[A-Za-z0-9]{14}$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 240
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 241
    :cond_2
    const-string v1, "[A-Za-z0-9]{14}"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 242
    :cond_3
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 243
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 245
    const-string v2, "[0-9]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    return-object v1

    :cond_4
    return-object v0
.end method

.method private static fromJson(Lorg/json/JSONObject;)Laurabuyfix/PlaybackProbe$Track;
    .locals 7

    .line 213
    new-instance v0, Laurabuyfix/PlaybackProbe$Track;

    invoke-direct {v0}, Laurabuyfix/PlaybackProbe$Track;-><init>()V

    .line 214
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    .line 215
    const-string v1, "title"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    .line 216
    const-string v1, "artist"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    .line 217
    const-string v1, "album"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    .line 218
    const-string v1, "artwork"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    .line 219
    const-string v1, "uri"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    .line 220
    const-string v1, "sourceId"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    .line 221
    const-string v1, "key"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 222
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    .line 223
    const-string v1, "duration"

    const-wide/16 v3, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-lez v1, :cond_1

    const-wide/16 v3, 0x2710

    cmp-long v1, v5, v3

    if-gez v1, :cond_1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v5, v3

    .line 225
    :cond_1
    iput-wide v5, v0, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    .line 227
    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/PlaybackProbe;->findMid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 228
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/PlaybackProbe;->findMid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "mid"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 230
    :cond_3
    iput-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    .line 231
    iget-object p0, v0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    goto :goto_1

    :cond_4
    const-string v1, "track"

    :goto_1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    :cond_5
    return-object v0
.end method

.method public static identityOf(Laurabuyfix/PlaybackProbe$Track;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PlaybackProbe$Track;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 252
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 253
    const-string v1, "id"

    iget-object v2, p0, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    const-string v1, "mid"

    iget-object v2, p0, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    const-string v1, "sourceId"

    iget-object v2, p0, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    const-string v1, "key"

    iget-object p0, p0, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static parseQueueAndCurrent(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;
    .locals 1

    invoke-static {p0}, Laurabuyfix/PlaybackQueueOpt;->parseQueue(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;

    move-result-object v0

    return-object v0
.end method

.method public static queue()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Laurabuyfix/PlaybackProbe$Track;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 75
    invoke-static {v0}, Laurabuyfix/PlaybackProbe;->refresh(Z)V

    .line 76
    sget-object v0, Laurabuyfix/PlaybackProbe;->cachedQueue:Ljava/util/List;

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 78
    monitor-enter v0

    .line 79
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/PlaybackProbe$Track;

    .line 80
    new-instance v4, Laurabuyfix/PlaybackProbe$Track;

    invoke-direct {v4}, Laurabuyfix/PlaybackProbe$Track;-><init>()V

    .line 81
    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->id:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    .line 82
    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->album:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->albumMid:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->artwork:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    .line 83
    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->sourceId:Ljava/lang/String;

    iget-object v5, v3, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    iput-object v5, v4, Laurabuyfix/PlaybackProbe$Track;->key:Ljava/lang/String;

    iget-wide v5, v3, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iput-wide v5, v4, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    iget v3, v3, Laurabuyfix/PlaybackProbe$Track;->index:I

    iput v3, v4, Laurabuyfix/PlaybackProbe$Track;->index:I

    .line 84
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 86
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static queuePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 11

    .line 109
    const-string v0, "count"

    sget-object v1, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 112
    :try_start_0
    const-string v3, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 114
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v4

    array-length v5, v4

    move v6, v2

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v5, :cond_2

    aget-object v8, v4, v6

    .line 115
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 116
    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 117
    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    move-object v8, v1

    :goto_1
    if-eqz v8, :cond_6

    .line 122
    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_2
    if-ge v5, v4, :cond_6

    aget-object v6, v3, v5

    .line 123
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    if-nez v9, :cond_5

    const-class v9, Landroid/content/SharedPreferences;

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 124
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 125
    invoke-virtual {v6, v8, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 126
    instance-of v9, v6, Landroid/content/SharedPreferences;

    if-eqz v9, :cond_5

    .line 127
    check-cast v6, Landroid/content/SharedPreferences;

    .line 128
    const-string v9, "index"

    invoke-interface {v6, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    invoke-interface {v6, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    if-lez v9, :cond_3

    goto :goto_3

    .line 132
    :cond_3
    sget-object v9, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;

    if-nez v9, :cond_5

    sput-object v6, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;

    goto :goto_4

    .line 129
    :cond_4
    :goto_3
    sput-object v6, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v6

    :cond_5
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 138
    :catchall_0
    :cond_6
    sget-object v3, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;

    if-eqz v3, :cond_7

    sget-object p0, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;

    return-object p0

    .line 141
    :cond_7
    :try_start_1
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    const-string v5, "shared_prefs"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 144
    array-length v4, v3

    move v5, v2

    :goto_5
    if-ge v5, v4, :cond_b

    aget-object v6, v3, v5

    .line 145
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".xml"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8

    goto :goto_6

    .line 146
    :cond_8
    invoke-static {v6}, Laurabuyfix/PlaybackProbe;->readFirst64k(Ljava/io/File;)[B

    move-result-object v7

    .line 147
    new-instance v8, Ljava/lang/String;

    const-string v9, "UTF-8"

    invoke-direct {v8, v7, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 148
    const-string v7, "name=\"playing\""

    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    const-string v7, "name=\"index\""

    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 149
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v7, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 150
    invoke-virtual {p0, v6, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 151
    invoke-interface {v6, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-gtz v7, :cond_9

    const-string v7, "item.0"

    invoke-interface {v6, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 152
    :cond_9
    sput-object v6, Laurabuyfix/PlaybackProbe;->resolvedPrefs:Landroid/content/SharedPreferences;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v6

    :cond_a
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :catchall_1
    :cond_b
    return-object v1
.end method

.method private static readFirst64k(Ljava/io/File;)[B
    .locals 5

    const/4 v0, 0x0

    .line 164
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    .line 165
    new-array v2, p0, [B

    move v3, v0

    :goto_0
    if-ge v3, p0, :cond_0

    sub-int v4, p0, v3

    .line 167
    invoke-virtual {v1, v2, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_0

    add-int/2addr v3, v4

    goto :goto_0

    .line 168
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 169
    new-array p0, v3, [B

    .line 170
    invoke-static {v2, v0, p0, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 172
    :catchall_0
    new-array p0, v0, [B

    return-object p0
.end method

.method private static declared-synchronized refresh(Z)V
    .locals 7

    const-class v0, Laurabuyfix/PlaybackProbe;

    monitor-enter v0

    .line 91
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    if-nez p0, :cond_0

    .line 92
    sget-wide v3, Laurabuyfix/PlaybackProbe;->lastReadMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sub-long v3, v1, v3

    const-wide/16 v5, 0x190

    cmp-long p0, v3, v5

    if-gez p0, :cond_0

    monitor-exit v0

    return-void

    .line 93
    :cond_0
    :try_start_1
    sput-wide v1, Laurabuyfix/PlaybackProbe;->lastReadMs:J

    .line 94
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_1

    .line 95
    monitor-exit v0

    return-void

    .line 96
    :cond_1
    :try_start_2
    invoke-static {p0}, Laurabuyfix/PlaybackProbe;->queuePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez p0, :cond_2

    .line 97
    monitor-exit v0

    return-void

    .line 98
    :cond_2
    :try_start_3
    invoke-static {p0}, Laurabuyfix/PlaybackProbe;->parseQueueAndCurrent(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 100
    monitor-enter p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 101
    :try_start_4
    iget-wide v3, p0, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    sput-wide v3, Laurabuyfix/PlaybackProbe;->anchorPosMs:J

    .line 102
    sput-wide v1, Laurabuyfix/PlaybackProbe;->posAnchorWallMs:J

    .line 103
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 104
    :try_start_5
    sput-object p0, Laurabuyfix/PlaybackProbe;->cachedTrack:Laurabuyfix/PlaybackProbe$Track;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 103
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 106
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static current()Laurabuyfix/PlaybackProbe$Track;
    .locals 1
    :try_start_qs
    invoke-static {}, Laurabuyfix/QueueSnap;->current()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :qs_null
    check-cast v0, Laurabuyfix/PlaybackProbe$Track;
    return-object v0
    :qs_null
    :try_end_qs
    .catchall {:try_start_qs .. :try_end_qs} :qs_catch
    invoke-static {}, Laurabuyfix/PlaybackProbe;->currentOriginal()Laurabuyfix/PlaybackProbe$Track;
    move-result-object v0
    return-object v0
    :qs_catch
    move-exception v0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->currentOriginal()Laurabuyfix/PlaybackProbe$Track;
    move-result-object v0
    return-object v0
.end method

