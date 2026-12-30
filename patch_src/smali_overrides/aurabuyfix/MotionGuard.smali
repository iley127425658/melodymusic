.class public final Laurabuyfix/MotionGuard;
.super Ljava/lang/Object;
.source "MotionGuard.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraMotionGuard"

.field private static sComposeState:Ljava/lang/Object;

.field static volatile sCurSongKey:Ljava/lang/String;

.field private static volatile sCurSongM:Ljava/lang/reflect/Method;

.field private static volatile sIsPlayingM:Ljava/lang/reflect/Method;

.field static volatile sPlaying:Z

.field static final sSongMotion:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sStateVer:I

.field static volatile sTransitionActive:Z

.field static final sUrlSong:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MotionGuard;->sSongMotion:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MotionGuard;->sUrlSong:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alphaFactor(Ljava/lang/String;)F
    .locals 5

    invoke-static {}, Laurabuyfix/PowerGuard;->allowDynamicCover()Z

    move-result v4

    if-eqz v4, :cond_pg_alpha_allow

    const/4 v4, 0x0

    return v4

    :cond_pg_alpha_allow

    .line 133
    invoke-static {}, Laurabuyfix/MotionGuard;->touchState()V

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 135
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    invoke-static {}, Laurabuyfix/MotionGuard;->isPlayingNow()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 137
    :cond_1
    invoke-static {}, Laurabuyfix/MotionGuard;->curSongKeyNow()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 138
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 139
    :cond_2
    sget-object v2, Laurabuyfix/MotionGuard;->sUrlSong:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 140
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_3

    return v3

    .line 141
    :cond_3
    sget-object v2, Laurabuyfix/MotionGuard;->sSongMotion:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 142
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    return v3

    :catchall_0
    :cond_4
    :goto_0
    return v0
.end method

.method public static bumpState()V
    .locals 2

    .line 36
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionGuard;->ensureState()V

    .line 37
    sget-object v0, Laurabuyfix/MotionGuard;->sComposeState:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    .line 39
    :cond_0
    const-class v0, Laurabuyfix/MotionGuard;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget v1, Laurabuyfix/MotionGuard;->sStateVer:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Laurabuyfix/MotionGuard;->sStateVer:I

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :try_start_2
    sget-object v0, Laurabuyfix/MotionGuard;->sComposeState:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 39
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method

.method private static curSongKeyNow()Ljava/lang/String;
    .locals 5

    .line 84
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 86
    sget-object v1, Laurabuyfix/MotionGuard;->sCurSongM:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 87
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "g1"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/MotionGuard;->sCurSongM:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    :catchall_0
    :cond_0
    :try_start_2
    sget-object v1, Laurabuyfix/MotionGuard;->sCurSongM:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1

    .line 90
    sget-object v1, Laurabuyfix/MotionGuard;->sCurSongM:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 92
    invoke-static {v0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 94
    sput-object v0, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 102
    :catchall_1
    :cond_1
    :try_start_3
    invoke-static {}, Laurabuyfix/RandomMode;->currentSongKey()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 103
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    :cond_2
    sget-object v0, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;

    :cond_3
    return-object v0
.end method

.method private static declared-synchronized ensureState()V
    .locals 2

    const-class v0, Laurabuyfix/MotionGuard;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Laurabuyfix/MotionGuard;->sComposeState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 30
    :try_start_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/MotionGuard;->sComposeState:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    :catchall_0
    :cond_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static isPlayingNow()Z
    .locals 5

    .line 68
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 70
    sget-object v1, Laurabuyfix/MotionGuard;->sIsPlayingM:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 71
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "J1"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/MotionGuard;->sIsPlayingM:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    :catchall_0
    :cond_0
    :try_start_2
    sget-object v1, Laurabuyfix/MotionGuard;->sIsPlayingM:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1

    .line 74
    sget-object v1, Laurabuyfix/MotionGuard;->sIsPlayingM:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 75
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return v0

    .line 79
    :catchall_1
    :cond_1
    sget-boolean v0, Laurabuyfix/MotionGuard;->sPlaying:Z

    return v0
.end method

.method public static motionForSong(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 109
    invoke-static {}, Laurabuyfix/MotionGuard;->touchState()V

    const-string v0, ""

    if-eqz p0, :cond_0

    .line 111
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->keyOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p1, :cond_2

    .line 112
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 113
    sget-object v1, Laurabuyfix/MotionGuard;->sSongMotion:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    const/16 v3, 0x258

    if-le v2, v3, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    sget-object v2, Laurabuyfix/MotionGuard;->sUrlSong:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 114
    :cond_1
    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v1, Laurabuyfix/MotionGuard;->sUrlSong:Ljava/util/Map;

    invoke-interface {v1, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-eqz p1, :cond_7

    .line 117
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 121
    :cond_3
    invoke-static {}, Laurabuyfix/MotionGuard;->isPlayingNow()Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    .line 122
    :cond_4
    invoke-static {}, Laurabuyfix/MotionGuard;->curSongKeyNow()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 123
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    .line 124
    :cond_5
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_6

    return-object v0

    :cond_6
    return-object p1

    :catchall_0
    :cond_7
    :goto_1
    return-object v0
.end method

.method public static onPlaybackState(ZLjava/lang/String;)V
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/MotionGuard;->sPlaying:Z

    if-ne v0, p0, :cond_2

    sget-object v0, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;

    if-nez v0, :cond_0

    if-nez p1, :cond_2

    :cond_0
    sget-object v0, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;

    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 61
    :goto_1
    sput-boolean p0, Laurabuyfix/MotionGuard;->sPlaying:Z

    if-eqz p1, :cond_3

    .line 62
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_3

    sput-object p1, Laurabuyfix/MotionGuard;->sCurSongKey:Ljava/lang/String;

    :cond_3
    if-eqz v0, :cond_4

    .line 63
    invoke-static {}, Laurabuyfix/MotionGuard;->bumpState()V

    :cond_4
    return-void
.end method

.method public static setTransitionActive(Z)V
    .locals 1

    .line 52
    sget-boolean v0, Laurabuyfix/MotionGuard;->sTransitionActive:Z

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 53
    :goto_0
    sput-boolean p0, Laurabuyfix/MotionGuard;->sTransitionActive:Z

    if-eqz v0, :cond_1

    .line 54
    invoke-static {}, Laurabuyfix/MotionGuard;->bumpState()V

    :cond_1
    return-void
.end method

.method private static touchState()V
    .locals 1

    .line 46
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionGuard;->ensureState()V

    .line 47
    sget-object v0, Laurabuyfix/MotionGuard;->sComposeState:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
