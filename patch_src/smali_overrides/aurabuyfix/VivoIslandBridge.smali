.class public final Laurabuyfix/VivoIslandBridge;
.super Ljava/lang/Object;
.source "VivoIslandBridge.java"


# static fields
.field private static final APP_NOTIF_FAV:Ljava/lang/String; = "btm.m.auraplayer.ACTION_NOTIFICATION_FAVORITE"

.field private static final BRIDGE_FAV_ACTION:Ljava/lang/String; = "cn.wenyu.bodian.media.favorite"

.field private static final BRIDGE_FAV_ALT:Ljava/lang/String; = "action_favorite"

.field private static final LRC_TS:Ljava/util/regex/Pattern;

.field private static final REQ_LRC_ACTION:Ljava/lang/String; = "action_request_whole_lrc"

.field private static final TAG:Ljava/lang/String; = "VivoIsland"

.field private static volatile sFav:Z

.field private static volatile sFavActionId:Ljava/lang/String;

.field private static volatile sIsVivo:Ljava/lang/Boolean;

.field private static sLastSig:Ljava/lang/String;

.field private static sLrcCache:Ljava/lang/String;

.field private static sLrcTitle:Ljava/lang/String;

.field private static final sMain:Landroid/os/Handler;

.field private static final sSeq:Ljava/util/concurrent/atomic/AtomicLong;

.field private static volatile sSession:Landroid/media/session/MediaSession;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 31
    const-string v0, "\\[(\\d{1,3}):(\\d{2})(?:\\.(\\d{1,3}))?\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VivoIslandBridge;->LRC_TS:Ljava/util/regex/Pattern;

    .line 39
    const-string v0, ""

    sput-object v0, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;

    .line 40
    sput-object v0, Laurabuyfix/VivoIslandBridge;->sLrcTitle:Ljava/lang/String;

    .line 41
    sput-object v0, Laurabuyfix/VivoIslandBridge;->sLastSig:Ljava/lang/String;

    .line 43
    sput-object v0, Laurabuyfix/VivoIslandBridge;->sFavActionId:Ljava/lang/String;

    .line 44
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Laurabuyfix/VivoIslandBridge;->sSeq:Ljava/util/concurrent/atomic/AtomicLong;

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/VivoIslandBridge;->sMain:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static synthetic access$000()Landroid/media/session/MediaSession;
    .locals 1

    .line 29
    sget-object v0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    return-object v0
.end method

.method static synthetic access$100(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V
    .locals 0

    .line 29
    invoke-static {p0, p1, p2}, Laurabuyfix/VivoIslandBridge;->publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V

    return-void
.end method

.method public static enrichMetadata(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .locals 3

    .line 171
    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/VivoIslandBridge;->extractLrc(Landroid/media/MediaMetadata;)Ljava/lang/String;

    move-result-object v0

    .line 174
    invoke-static {p0}, Laurabuyfix/VivoIslandBridge;->favFromMeta(Landroid/media/MediaMetadata;)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/VivoIslandBridge;->sFav:Z

    .line 175
    new-instance v1, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v1, p0}, Landroid/media/MediaMetadata$Builder;-><init>(Landroid/media/MediaMetadata;)V

    .line 176
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 177
    const-string v2, "android.media.metadata.LYRIC"

    invoke-virtual {v1, v2, v0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 178
    const-string v2, "lyric"

    invoke-virtual {v1, v2, v0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 180
    :cond_1
    invoke-virtual {v1}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 181
    :catchall_0
    move-exception v0

    .line 182
    const-string v1, "VivoIsland"

    const-string v2, "enrichMetadata failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    return-object p0

    .line 171
    :cond_2
    :goto_0
    return-object p0
.end method

.method private static extractLrc(Landroid/media/MediaMetadata;)Ljava/lang/String;
    .locals 4

    .line 127
    const-string v0, "android.media.metadata.TITLE"

    const-string v1, ""

    if-nez p0, :cond_0

    return-object v1

    .line 129
    :cond_0
    :try_start_0
    const-string v2, "lyricInfo"

    invoke-virtual {p0, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 130
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 131
    invoke-static {v2}, Laurabuyfix/VivoIslandBridge;->normalizeLrcFromLyricJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 132
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 133
    sput-object v2, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;

    .line 134
    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 135
    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v3, v1

    :goto_0
    sput-object v3, Laurabuyfix/VivoIslandBridge;->sLrcTitle:Ljava/lang/String;

    .line 136
    return-object v2

    .line 139
    :cond_2
    const-string v2, "android.media.metadata.LYRIC"

    invoke-virtual {p0, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 140
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    const-string v2, "lyric"

    invoke-virtual {p0, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 141
    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 142
    invoke-static {v2}, Laurabuyfix/VivoIslandBridge;->normalizeLrcFromLyricJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 143
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 144
    sput-object v2, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    return-object v2

    .line 149
    :cond_5
    goto :goto_1

    .line 148
    :catchall_0
    move-exception v2

    .line 150
    :goto_1
    if-eqz p0, :cond_6

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_6
    const/4 p0, 0x0

    .line 151
    :goto_2
    sget-object v0, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    if-eqz p0, :cond_7

    sget-object v0, Laurabuyfix/VivoIslandBridge;->sLrcTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Laurabuyfix/VivoIslandBridge;->sLrcTitle:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 152
    :cond_7
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;

    return-object p0

    .line 154
    :cond_8
    return-object v1
.end method

.method private static favFromMeta(Landroid/media/MediaMetadata;)Z
    .locals 2

    .line 159
    if-eqz p0, :cond_0

    .line 160
    :try_start_0
    const-string v0, "android.media.metadata.USER_RATING"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object p0

    .line 161
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 162
    invoke-virtual {p0}, Landroid/media/Rating;->hasHeart()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 165
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 166
    :cond_0
    nop

    .line 167
    :goto_0
    sget-boolean p0, Laurabuyfix/VivoIslandBridge;->sFav:Z

    return p0
.end method

.method private static findNativeFavActionId(Landroid/media/session/MediaSession;)Ljava/lang/String;
    .locals 4

    .line 301
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaSession;->getController()Landroid/media/session/MediaController;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 302
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 303
    :goto_0
    if-eqz p0, :cond_7

    .line 304
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/PlaybackState$CustomAction;

    .line 305
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 306
    :cond_2
    invoke-virtual {v0}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 307
    const-string v2, "cn.wenyu.bodian.media.favorite"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "action_favorite"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 308
    :cond_3
    invoke-static {v1}, Laurabuyfix/VivoIslandBridge;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 309
    invoke-virtual {v0}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 310
    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    const-string v0, ""

    .line 311
    :goto_2
    const-string v3, "favorite"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "like"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "\u559c\u6b22"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "\u6536\u85cf"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_5

    goto :goto_3

    .line 314
    :cond_5
    goto :goto_1

    .line 312
    :cond_6
    :goto_3
    return-object v1

    .line 317
    :cond_7
    goto :goto_4

    .line 316
    :catchall_0
    move-exception p0

    .line 318
    :goto_4
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sFavActionId:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_8

    sget-object p0, Laurabuyfix/VivoIslandBridge;->sFavActionId:Ljava/lang/String;

    goto :goto_5

    :cond_8
    const-string p0, "btm.m.auraplayer.ACTION_NOTIFICATION_FAVORITE"

    :goto_5
    return-object p0
.end method

.method private static getProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 56
    const-string v0, ""

    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 57
    const-string v2, "get"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 58
    const/4 v2, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 59
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    .line 60
    :catchall_0
    move-exception p0

    .line 61
    return-object v0
.end method

.method public static isVivo()Z
    .locals 7

    .line 66
    const-string v0, "iqoo"

    const-string v1, "vivo"

    sget-object v2, Laurabuyfix/VivoIslandBridge;->sIsVivo:Ljava/lang/Boolean;

    .line 67
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 68
    :cond_0
    nop

    .line 70
    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v3}, Laurabuyfix/VivoIslandBridge;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 71
    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v4}, Laurabuyfix/VivoIslandBridge;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 72
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_2

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 73
    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v6

    .line 74
    :goto_1
    if-eqz v0, :cond_7

    .line 75
    const-string v0, "ro.vivo.os.name"

    invoke-static {v0}, Laurabuyfix/VivoIslandBridge;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    const-string v1, "ro.vivo.os.version"

    invoke-static {v1}, Laurabuyfix/VivoIslandBridge;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 77
    const-string v3, "ro.vivo.version"

    invoke-static {v3}, Laurabuyfix/VivoIslandBridge;->getProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 78
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_5

    :cond_3
    if-eqz v1, :cond_4

    .line 79
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_5

    :cond_4
    if-eqz v3, :cond_6

    .line 80
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_6

    :cond_5
    move v2, v6

    goto :goto_2

    :cond_6
    nop

    .line 84
    :cond_7
    :goto_2
    goto :goto_3

    .line 82
    :catchall_0
    move-exception v0

    .line 83
    nop

    .line 85
    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Laurabuyfix/VivoIslandBridge;->sIsVivo:Ljava/lang/Boolean;

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vivo bridge active="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VivoIsland"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    return v2
.end method

.method private static lower(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 51
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static normalizeLrcFromLyricJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 18

    .line 92
    move-object/from16 v0, p0

    const-string v1, ""

    if-eqz v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 94
    :cond_0
    nop

    .line 95
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "{"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 96
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 97
    const-string v0, "noLyric"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    .line 98
    :cond_1
    const-string v0, "lyric"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    :cond_2
    if-nez v0, :cond_3

    return-object v1

    .line 101
    :cond_3
    sget-object v2, Laurabuyfix/VivoIslandBridge;->LRC_TS:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 102
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 103
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 104
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 105
    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 106
    const/4 v10, 0x3

    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    .line 107
    const-wide/16 v12, 0x0

    .line 108
    const-wide/16 v14, 0x64

    const-wide/16 v16, 0xa

    if-eqz v11, :cond_5

    .line 109
    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 110
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v4, :cond_4

    mul-long/2addr v12, v14

    goto :goto_1

    .line 111
    :cond_4
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v7, :cond_5

    mul-long v12, v12, v16

    .line 113
    :cond_5
    :goto_1
    div-long v12, v12, v16

    rem-long/2addr v12, v14

    .line 114
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "[%02d:%02d.%02d]"

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v10, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v10, v4

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v10, v7

    invoke-static {v3, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 115
    invoke-static {v3}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 116
    const/4 v3, 0x0

    goto :goto_0

    .line 117
    :cond_6
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 118
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0xea60

    if-le v2, v3, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    :cond_7
    return-object v0

    .line 121
    :catchall_0
    move-exception v0

    .line 122
    return-object v1

    .line 92
    :cond_8
    :goto_2
    return-object v1
.end method

.method public static onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 6

    .line 322
    const-string p1, "cn.wenyu.bodian.media.favorite"

    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-nez p0, :cond_0

    goto :goto_3

    .line 324
    :cond_0
    :try_start_0
    const-string v0, "action_request_whole_lrc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 325
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    invoke-static {p0, v2, v3}, Laurabuyfix/VivoIslandBridge;->publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V

    .line 326
    return v1

    .line 328
    :cond_1
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "action_favorite"

    if-nez v0, :cond_3

    :try_start_1
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 349
    :cond_2
    goto :goto_2

    .line 329
    :cond_3
    :goto_0
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    .line 330
    if-eqz p0, :cond_6

    .line 331
    invoke-static {p0}, Laurabuyfix/VivoIslandBridge;->findNativeFavActionId(Landroid/media/session/MediaSession;)Ljava/lang/String;

    move-result-object v0

    .line 332
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 333
    invoke-virtual {p0}, Landroid/media/session/MediaSession;->getController()Landroid/media/session/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1, v0, v2}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 335
    :cond_4
    sget-boolean p1, Laurabuyfix/VivoIslandBridge;->sFav:Z

    if-nez p1, :cond_5

    move p1, v3

    goto :goto_1

    :cond_5
    move p1, v1

    :goto_1
    sput-boolean p1, Laurabuyfix/VivoIslandBridge;->sFav:Z

    .line 336
    invoke-static {p0, v2, v3}, Laurabuyfix/VivoIslandBridge;->publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V

    .line 337
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sMain:Landroid/os/Handler;

    new-instance p1, Laurabuyfix/VivoIslandBridge$2;

    invoke-direct {p1}, Laurabuyfix/VivoIslandBridge$2;-><init>()V

    const-wide/16 v4, 0x1f4

    invoke-virtual {p0, p1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 345
    :cond_6
    return v3

    .line 347
    :catchall_0
    move-exception p0

    .line 348
    const-string p1, "VivoIsland"

    const-string v0, "onCustomAction failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    :goto_2
    return v1

    .line 322
    :cond_7
    :goto_3
    return v1
.end method

.method public static onLyricJson(Ljava/lang/String;)V
    .locals 3

    .line 188
    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    .line 190
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/VivoIslandBridge;->normalizeLrcFromLyricJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 191
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 192
    sput-object p0, Laurabuyfix/VivoIslandBridge;->sLrcCache:Ljava/lang/String;

    .line 193
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    .line 194
    if-eqz p0, :cond_1

    .line 195
    sget-object p0, Laurabuyfix/VivoIslandBridge;->sMain:Landroid/os/Handler;

    new-instance v0, Laurabuyfix/VivoIslandBridge$1;

    invoke-direct {v0}, Laurabuyfix/VivoIslandBridge$1;-><init>()V

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    :cond_1
    goto :goto_0

    .line 204
    :catchall_0
    move-exception p0

    .line 206
    :goto_0
    return-void

    .line 188
    :cond_2
    :goto_1
    return-void
.end method

.method public static onMetaUpdated(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;)V
    .locals 1

    .line 209
    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 211
    :cond_0
    :try_start_0
    sput-object p0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    .line 212
    invoke-static {p1}, Laurabuyfix/VivoIslandBridge;->favFromMeta(Landroid/media/MediaMetadata;)Z

    move-result v0

    sput-boolean v0, Laurabuyfix/VivoIslandBridge;->sFav:Z

    .line 213
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Laurabuyfix/VivoIslandBridge;->publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    goto :goto_0

    .line 214
    :catchall_0
    move-exception p0

    .line 215
    const-string p1, "VivoIsland"

    const-string v0, "onMetaUpdated failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    :goto_0
    return-void

    .line 209
    :cond_1
    :goto_1
    return-void
.end method

.method public static onPlaybackUpdated(Landroid/media/session/MediaSession;Landroid/media/session/PlaybackState;)V
    .locals 17

    .line 253
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "favorite"

    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v3

    if-eqz v3, :cond_13

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 255
    :cond_0
    :try_start_0
    sput-object v0, Laurabuyfix/VivoIslandBridge;->sSession:Landroid/media/session/MediaSession;

    .line 256
    if-eqz v1, :cond_12

    .line 257
    invoke-virtual/range {p1 .. p1}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    nop

    .line 259
    nop

    .line 260
    nop

    .line 261
    nop

    .line 262
    const-string v5, "\u53d6\u6d88\u559c\u6b22"

    const-string v6, "\u559c\u6b22"

    const-string v7, ""

    const-string v8, "cn.wenyu.bodian.media.favorite"

    if-eqz v4, :cond_d

    .line 263
    :try_start_1
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v11, v7

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/media/session/PlaybackState$CustomAction;

    .line 264
    if-eqz v14, :cond_b

    invoke-virtual {v14}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_1

    move-object/from16 v16, v4

    goto/16 :goto_3

    .line 265
    :cond_1
    invoke-virtual {v14}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v15

    .line 266
    invoke-static {v15}, Laurabuyfix/VivoIslandBridge;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 267
    invoke-virtual {v14}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object v14

    .line 268
    if-eqz v14, :cond_2

    invoke-interface {v14}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_1

    :cond_2
    move-object v14, v7

    .line 269
    :goto_1
    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "like"

    if-nez v16, :cond_3

    :try_start_2
    invoke-virtual {v9, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_4

    .line 270
    :cond_3
    const/4 v13, 0x1

    .line 272
    :cond_4
    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_5

    const/4 v12, 0x1

    .line 273
    :cond_5
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_7

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_7

    move-object/from16 v16, v4

    const-string v4, "action_favorite"

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 274
    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v9, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v14, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "\u6536\u85cf"

    invoke-virtual {v14, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 275
    :cond_6
    move-object v11, v15

    goto :goto_2

    .line 273
    :cond_7
    move-object/from16 v16, v4

    .line 278
    :cond_8
    :goto_2
    invoke-virtual {v14, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "\u53d6\u6d88\u6536\u85cf"

    invoke-virtual {v14, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "unfavorite"

    invoke-virtual {v9, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 279
    :cond_9
    const/4 v10, 0x1

    .line 281
    :cond_a
    move-object/from16 v4, v16

    goto/16 :goto_0

    .line 264
    :cond_b
    move-object/from16 v16, v4

    .line 263
    :goto_3
    move-object/from16 v4, v16

    goto/16 :goto_0

    :cond_c
    move-object v7, v11

    goto :goto_4

    .line 262
    :cond_d
    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 283
    :goto_4
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_e

    sput-object v7, Laurabuyfix/VivoIslandBridge;->sFavActionId:Ljava/lang/String;

    .line 284
    :cond_e
    if-nez v10, :cond_10

    sget-boolean v2, Laurabuyfix/VivoIslandBridge;->sFav:Z

    if-eqz v2, :cond_f

    goto :goto_5

    :cond_f
    const/4 v9, 0x0

    goto :goto_6

    :cond_10
    :goto_5
    const/4 v9, 0x1

    :goto_6
    sput-boolean v9, Laurabuyfix/VivoIslandBridge;->sFav:Z

    .line 286
    if-nez v12, :cond_12

    if-nez v13, :cond_12

    .line 287
    new-instance v2, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v2, v1}, Landroid/media/session/PlaybackState$Builder;-><init>(Landroid/media/session/PlaybackState;)V

    .line 288
    sget-boolean v1, Laurabuyfix/VivoIslandBridge;->sFav:Z

    if-eqz v1, :cond_11

    goto :goto_7

    :cond_11
    move-object v5, v6

    .line 289
    :goto_7
    new-instance v1, Landroid/media/session/PlaybackState$CustomAction$Builder;

    const v3, 0x108000c

    invoke-direct {v1, v8, v5, v3}, Landroid/media/session/PlaybackState$CustomAction$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v1}, Landroid/media/session/PlaybackState$CustomAction$Builder;->build()Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;

    .line 290
    invoke-virtual {v2}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 293
    :cond_12
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/VivoIslandBridge;->publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 296
    goto :goto_8

    .line 294
    :catchall_0
    move-exception v0

    .line 295
    const-string v1, "VivoIsland"

    const-string v2, "onPlaybackUpdated failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    :goto_8
    return-void

    .line 253
    :cond_13
    :goto_9
    return-void
.end method

.method private static publishExtras(Landroid/media/session/MediaSession;Landroid/media/MediaMetadata;Z)V
    .locals 6

    .line 220
    const-string v0, "|"

    invoke-static {}, Laurabuyfix/VivoIslandBridge;->isVivo()Z

    move-result v1

    if-eqz v1, :cond_d

    if-nez p0, :cond_0

    goto/16 :goto_7

    .line 222
    :cond_0
    if-nez p1, :cond_1

    .line 224
    :try_start_0
    invoke-virtual {p0}, Landroid/media/session/MediaSession;->getController()Landroid/media/session/MediaController;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    goto :goto_0

    .line 225
    :catchall_0
    move-exception v1

    .line 228
    :cond_1
    :goto_0
    const-string v1, ""

    if-eqz p1, :cond_2

    :try_start_1
    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {p1, v2}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 247
    :catchall_1
    move-exception p0

    goto/16 :goto_5

    .line 228
    :cond_2
    move-object v2, v1

    .line 229
    :goto_1
    if-nez v2, :cond_3

    move-object v2, v1

    .line 230
    :cond_3
    if-eqz p1, :cond_4

    const-string v3, "android.media.metadata.ARTIST"

    invoke-virtual {p1, v3}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v1

    .line 231
    :goto_2
    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    move-object v1, v3

    .line 232
    :goto_3
    const/4 v3, 0x0

    if-eqz p1, :cond_6

    const-string v4, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p1, v4}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_6
    move-object v4, v3

    .line 233
    :goto_4
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_9

    :cond_7
    if-eqz p1, :cond_8

    const-string v3, "android.media.metadata.MEDIA_URI"

    invoke-virtual {p1, v3}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_8
    move-object v4, v3

    .line 234
    :cond_9
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_b

    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 235
    :cond_b
    invoke-static {p1}, Laurabuyfix/VivoIslandBridge;->extractLrc(Landroid/media/MediaMetadata;)Ljava/lang/String;

    move-result-object p1

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v3, Laurabuyfix/VivoIslandBridge;->sFav:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 237
    if-nez p2, :cond_c

    sget-object p2, Laurabuyfix/VivoIslandBridge;->sLastSig:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    return-void

    .line 238
    :cond_c
    sput-object v0, Laurabuyfix/VivoIslandBridge;->sLastSig:Ljava/lang/String;

    .line 240
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 241
    const-string v0, "ofm.song_id"

    invoke-virtual {p2, v0, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    const-string v0, "ofm.title"

    invoke-virtual {p2, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const-string v0, "ofm.favorite"

    sget-boolean v1, Laurabuyfix/VivoIslandBridge;->sFav:Z

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 244
    const-string v0, "ofm.lrc"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    const-string p1, "ofm.seq"

    sget-object v0, Laurabuyfix/VivoIslandBridge;->sSeq:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 246
    invoke-virtual {p0, p2}, Landroid/media/session/MediaSession;->setExtras(Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 249
    goto :goto_6

    .line 248
    :goto_5
    const-string p1, "VivoIsland"

    const-string p2, "publishExtras failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :goto_6
    return-void

    .line 220
    :cond_d
    :goto_7
    return-void
.end method
