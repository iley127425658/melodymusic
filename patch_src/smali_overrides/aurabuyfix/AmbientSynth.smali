.class public final Laurabuyfix/AmbientSynth;
.super Ljava/lang/Object;
.source "AmbientSynth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AmbientSynth$Synth;
    }
.end annotation


# static fields
.field private static final CHUNK_FRAMES:I = 0x200

.field private static final K_FIRE:Ljava/lang/String; = "fire_level"

.field private static final K_FOLLOW:Ljava/lang/String; = "follow_playback"

.field private static final K_MASTER:Ljava/lang/String; = "master_volume"

.field private static final K_OCEAN:Ljava/lang/String; = "ocean_level"

.field private static final K_PRESET:Ljava/lang/String; = "active_preset_id"

.field private static final K_RAIN:Ljava/lang/String; = "rain_level"

.field private static final K_VINYL:Ljava/lang/String; = "vinyl_level"

.field private static final PREFS_NAME:Ljava/lang/String; = "aura.ambient_soundscape"

.field public static final PRESET_IDS:[Ljava/lang/String;

.field public static final PRESET_LEVELS:[[F

.field public static final PRESET_NAMES:[Ljava/lang/String;

.field private static final SAMPLE_RATE:I = 0x5dc0

.field private static volatile activePresetId:Ljava/lang/String;

.field private static volatile enabled:Z

.field private static volatile followPlayback:Z

.field private static volatile inited:Z

.field private static volatile isOutputting:Z

.field private static volatile musicPlaying:Z

.field private static poller:Ljava/util/concurrent/ScheduledExecutorService;

.field private static volatile shouldRun:Z

.field private static volatile targetFire:F

.field private static volatile targetMaster:F

.field private static volatile targetOcean:F

.field private static volatile targetRain:F

.field private static volatile targetVinyl:F

.field private static final workerLock:Ljava/lang/Object;

.field private static workerThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 20
    const-string v0, "winter_hearth"

    const-string v1, "deep_tide"

    const-string v2, "vinyl_cafe"

    const-string v3, "rainy_study"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AmbientSynth;->PRESET_IDS:[Ljava/lang/String;

    .line 21
    const-string v0, "\u51ac\u65e5\u58c1\u7089"

    const-string v1, "\u6df1\u6d77\u6f6e\u6c50"

    const-string v2, "\u9ed1\u80f6\u5496\u5561\u9986"

    const-string v3, "\u96e8\u591c\u4e66\u623f"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AmbientSynth;->PRESET_NAMES:[Ljava/lang/String;

    const/4 v0, 0x4

    .line 22
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Laurabuyfix/AmbientSynth;->PRESET_LEVELS:[[F

    const/4 v0, 0x0

    .line 40
    sput-boolean v0, Laurabuyfix/AmbientSynth;->enabled:Z

    const/4 v1, 0x1

    .line 41
    sput-boolean v1, Laurabuyfix/AmbientSynth;->followPlayback:Z

    const v1, 0x3ee66666    # 0.45f

    .line 42
    sput v1, Laurabuyfix/AmbientSynth;->targetMaster:F

    .line 43
    sput-boolean v0, Laurabuyfix/AmbientSynth;->musicPlaying:Z

    .line 44
    sput-boolean v0, Laurabuyfix/AmbientSynth;->shouldRun:Z

    .line 45
    sput-boolean v0, Laurabuyfix/AmbientSynth;->isOutputting:Z

    const/4 v0, 0x0

    .line 46
    sput-object v0, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/AmbientSynth;->workerLock:Ljava/lang/Object;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f266666    # 0.65f
        0x3e800000    # 0.25f
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f3851ec    # 0.72f
        0x3e6147ae    # 0.22f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3e800000    # 0.25f
        0x0
        0x3f333333    # 0.7f
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3e3851ec    # 0.18f
        0x0
        0x3f47ae14    # 0.78f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 19
    invoke-static {}, Laurabuyfix/AmbientSynth;->renderLoop()V

    return-void
.end method

.method public static activeLayerCount()I
    .locals 3

    .line 94
    sget v0, Laurabuyfix/AmbientSynth;->targetVinyl:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 95
    :goto_0
    sget v2, Laurabuyfix/AmbientSynth;->targetRain:F

    cmpl-float v2, v2, v1

    if-lez v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 96
    :cond_1
    sget v2, Laurabuyfix/AmbientSynth;->targetFire:F

    cmpl-float v2, v2, v1

    if-lez v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 97
    :cond_2
    sget v2, Laurabuyfix/AmbientSynth;->targetOcean:F

    cmpl-float v1, v2, v1

    if-lez v1, :cond_3

    add-int/lit8 v0, v0, 0x1

    :cond_3
    return v0
.end method

.method public static activePresetId()Ljava/lang/String;
    .locals 1

    .line 90
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget-object v0, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    return-object v0
.end method

.method public static applyPreset(I)V
    .locals 2

    .line 146
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    const/4 v0, 0x0

    if-ltz p0, :cond_0

    .line 147
    sget-object v1, Laurabuyfix/AmbientSynth;->PRESET_IDS:[Ljava/lang/String;

    array-length v1, v1

    if-lt p0, v1, :cond_1

    :cond_0
    move p0, v0

    .line 148
    :cond_1
    sget-object v1, Laurabuyfix/AmbientSynth;->PRESET_LEVELS:[[F

    aget-object v1, v1, p0

    .line 149
    aget v0, v1, v0

    sput v0, Laurabuyfix/AmbientSynth;->targetVinyl:F

    const/4 v0, 0x1

    aget v0, v1, v0

    sput v0, Laurabuyfix/AmbientSynth;->targetRain:F

    const/4 v0, 0x2

    aget v0, v1, v0

    sput v0, Laurabuyfix/AmbientSynth;->targetFire:F

    const/4 v0, 0x3

    aget v0, v1, v0

    sput v0, Laurabuyfix/AmbientSynth;->targetOcean:F

    .line 150
    sget-object v0, Laurabuyfix/AmbientSynth;->PRESET_IDS:[Ljava/lang/String;

    aget-object p0, v0, p0

    sput-object p0, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 151
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 152
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method public static clearLevels()V
    .locals 1

    .line 156
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    const/4 v0, 0x0

    .line 157
    sput-boolean v0, Laurabuyfix/AmbientSynth;->enabled:Z

    const/4 v0, 0x0

    .line 158
    sput v0, Laurabuyfix/AmbientSynth;->targetVinyl:F

    sput v0, Laurabuyfix/AmbientSynth;->targetRain:F

    sput v0, Laurabuyfix/AmbientSynth;->targetFire:F

    sput v0, Laurabuyfix/AmbientSynth;->targetOcean:F

    const/4 v0, 0x0

    .line 159
    sput-object v0, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 160
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 161
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method private static finishWorker()V
    .locals 5

    .line 197
    sget-object v0, Laurabuyfix/AmbientSynth;->workerLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 198
    :try_start_0
    sput-object v1, Laurabuyfix/AmbientSynth;->workerThread:Ljava/lang/Thread;

    .line 199
    sget-boolean v1, Laurabuyfix/AmbientSynth;->shouldRun:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 200
    sput-boolean v1, Laurabuyfix/AmbientSynth;->isOutputting:Z

    .line 201
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Laurabuyfix/AmbientSynth$3;

    invoke-direct {v3}, Laurabuyfix/AmbientSynth$3;-><init>()V

    const-string v4, "AuraAmbientSynth"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 205
    sput-object v2, Laurabuyfix/AmbientSynth;->workerThread:Ljava/lang/Thread;

    .line 206
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 208
    sput-boolean v1, Laurabuyfix/AmbientSynth;->isOutputting:Z

    .line 210
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static fireLevel()F
    .locals 1

    .line 88
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget v0, Laurabuyfix/AmbientSynth;->targetFire:F

    return v0
.end method

.method public static hasAnyLevel()Z
    .locals 2

    .line 102
    sget v0, Laurabuyfix/AmbientSynth;->targetVinyl:F

    const v1, 0x3ba3d70a    # 0.005f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    sget v0, Laurabuyfix/AmbientSynth;->targetRain:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    sget v0, Laurabuyfix/AmbientSynth;->targetFire:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    sget v0, Laurabuyfix/AmbientSynth;->targetOcean:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static declared-synchronized init()V
    .locals 9

    const-class v0, Laurabuyfix/AmbientSynth;

    monitor-enter v0

    .line 55
    :try_start_0
    sget-boolean v1, Laurabuyfix/AmbientSynth;->inited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 56
    :cond_0
    :try_start_1
    invoke-static {}, Laurabuyfix/HubEnv;->ensureInit()V

    .line 57
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 58
    monitor-exit v0

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 59
    :try_start_2
    sput-boolean v1, Laurabuyfix/AmbientSynth;->inited:Z

    .line 60
    invoke-static {}, Laurabuyfix/AmbientSynth;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 61
    const-string v3, "follow_playback"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/AmbientSynth;->followPlayback:Z

    const-string v3, "enabled"

    const/4 v1, 0x0

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/AmbientSynth;->enabled:Z

    .line 62
    const-string v1, "master_volume"

    const v3, 0x3ee66666    # 0.45f

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-static {v1, v4, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/AmbientSynth;->targetMaster:F

    .line 63
    const-string v1, "vinyl_level"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1, v4, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/AmbientSynth;->targetVinyl:F

    .line 64
    const-string v1, "rain_level"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1, v4, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/AmbientSynth;->targetRain:F

    .line 65
    const-string v1, "fire_level"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1, v4, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/AmbientSynth;->targetFire:F

    .line 66
    const-string v1, "ocean_level"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1, v4, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/AmbientSynth;->targetOcean:F

    .line 67
    const-string v1, "active_preset_id"

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 68
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v1

    iget-boolean v1, v1, Laurabuyfix/PlaybackProbe$Track;->playing:Z

    sput-boolean v1, Laurabuyfix/AmbientSynth;->musicPlaying:Z

    .line 69
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    sput-object v2, Laurabuyfix/AmbientSynth;->poller:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    .line 70
    new-instance v3, Laurabuyfix/AmbientSynth$1;

    invoke-direct {v3}, Laurabuyfix/AmbientSynth$1;-><init>()V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 75
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static isEnabled()Z
    .locals 1

    .line 82
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget-boolean v0, Laurabuyfix/AmbientSynth;->enabled:Z

    return v0
.end method

.method public static isFollowPlayback()Z
    .locals 1

    .line 83
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget-boolean v0, Laurabuyfix/AmbientSynth;->followPlayback:Z

    return v0
.end method

.method public static isOutputting()Z
    .locals 1

    .line 84
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget-boolean v0, Laurabuyfix/AmbientSynth;->isOutputting:Z

    return v0
.end method

.method public static masterVolume()F
    .locals 1

    .line 85
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget v0, Laurabuyfix/AmbientSynth;->targetMaster:F

    return v0
.end method

.method public static oceanLevel()F
    .locals 1

    .line 89
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget v0, Laurabuyfix/AmbientSynth;->targetOcean:F

    return v0
.end method

.method public static onMusicPlayingChanged(Z)V
    .locals 1

    sput-boolean p0, Laurabuyfix/AmbientSynth;->musicPlaying:Z

    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method private static persist()V
    .locals 3

    .line 166
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 167
    const-string v1, "follow_playback"

    sget-boolean v2, Laurabuyfix/AmbientSynth;->followPlayback:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    sget-boolean v2, Laurabuyfix/AmbientSynth;->enabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "master_volume"

    sget v2, Laurabuyfix/AmbientSynth;->targetMaster:F

    .line 168
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vinyl_level"

    sget v2, Laurabuyfix/AmbientSynth;->targetVinyl:F

    .line 169
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "rain_level"

    sget v2, Laurabuyfix/AmbientSynth;->targetRain:F

    .line 170
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fire_level"

    sget v2, Laurabuyfix/AmbientSynth;->targetFire:F

    .line 171
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ocean_level"

    sget v2, Laurabuyfix/AmbientSynth;->targetOcean:F

    .line 172
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "active_preset_id"

    sget-object v2, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 173
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 174
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 78
    invoke-static {}, Laurabuyfix/HubEnv;->ensureInit()V

    .line 79
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "aura.ambient_soundscape"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static rainLevel()F
    .locals 1

    .line 87
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget v0, Laurabuyfix/AmbientSynth;->targetRain:F

    return v0
.end method

.method private static releaseQuiet(Landroid/media/AudioTrack;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 269
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/AudioTrack;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Landroid/media/AudioTrack;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private static renderLoop()V
    .locals 20

    const/16 v0, -0x10

    .line 214
    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/16 v0, 0x5dc0

    const/16 v1, 0xc

    const/4 v2, 0x2

    .line 215
    invoke-static {v0, v1, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v3

    const/16 v4, 0x2000

    .line 216
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, 0x0

    .line 219
    :try_start_1
    new-instance v5, Landroid/media/AudioTrack$Builder;

    invoke-direct {v5}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v6, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v6}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v7, 0x1

    .line 221
    invoke-virtual {v6, v7}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v6

    .line 222
    invoke-virtual {v6, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v6

    .line 223
    invoke-virtual {v6}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v6

    .line 220
    invoke-virtual {v5, v6}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v5

    new-instance v6, Landroid/media/AudioFormat$Builder;

    invoke-direct {v6}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 225
    invoke-virtual {v6, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v6

    .line 226
    invoke-virtual {v6, v0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v6

    .line 227
    invoke-virtual {v6, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 228
    invoke-virtual {v1}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v1

    .line 224
    invoke-virtual {v5, v1}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v1

    .line 229
    invoke-virtual {v1, v7}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v1

    mul-int/2addr v3, v2

    .line 230
    invoke-virtual {v1, v3}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v1

    .line 231
    invoke-virtual {v1}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v4

    .line 232
    invoke-virtual {v4}, Landroid/media/AudioTrack;->getState()I

    move-result v1

    if-eq v1, v7, :cond_0

    invoke-static {}, Laurabuyfix/AmbientBlockHelper;->onChannelInitFailed()V

    .line 233
    invoke-static {}, Laurabuyfix/AmbientSynth;->finishWorker()V

    .line 234
    invoke-static {v4}, Laurabuyfix/AmbientSynth;->releaseQuiet(Landroid/media/AudioTrack;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 262
    invoke-static {v4}, Laurabuyfix/AmbientSynth;->releaseQuiet(Landroid/media/AudioTrack;)V

    .line 263
    invoke-static {}, Laurabuyfix/AmbientSynth;->finishWorker()V

    return-void

    :cond_0

    invoke-static {}, Laurabuyfix/AmbientBlockHelper;->onChannelInitOk()V
    const/16 v1, 0x400

    .line 237
    :try_start_2
    new-array v2, v1, [S

    .line 238
    new-instance v3, Laurabuyfix/AmbientSynth$Synth;

    invoke-direct {v3, v0}, Laurabuyfix/AmbientSynth$Synth;-><init>(I)V

    .line 241
    invoke-virtual {v4}, Landroid/media/AudioTrack;->play()V

    const/4 v0, 0x0

    move v5, v0

    .line 243
    :goto_0
    sget-boolean v11, Laurabuyfix/AmbientSynth;->shouldRun:Z

    .line 244
    sget v12, Laurabuyfix/AmbientSynth;->targetMaster:F

    sget v13, Laurabuyfix/AmbientSynth;->targetVinyl:F

    sget v14, Laurabuyfix/AmbientSynth;->targetRain:F

    sget v15, Laurabuyfix/AmbientSynth;->targetFire:F

    sget v16, Laurabuyfix/AmbientSynth;->targetOcean:F

    const/4 v10, 0x0

    move v9, v10

    :goto_1
    const/16 v6, 0x200

    if-ge v9, v6, :cond_6

    const v6, 0x392ec33e

    if-eqz v11, :cond_1

    const/high16 v7, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    .line 246
    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    goto :goto_2

    :cond_1
    sub-float/2addr v5, v6

    .line 247
    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    :goto_2
    move/from16 v17, v5

    mul-float v18, v12, v17

    move-object v5, v3

    move v6, v13

    move v7, v14

    move v8, v15

    move/from16 v19, v9

    move/from16 v9, v16

    move v0, v10

    move/from16 v10, v18

    .line 248
    invoke-virtual/range {v5 .. v10}, Laurabuyfix/AmbientSynth$Synth;->nextStereo(FFFFF)V

    .line 249
    iget v5, v3, Laurabuyfix/AmbientSynth$Synth;->outL:F

    float-to-double v5, v5

    const-wide/high16 v7, 0x4032000000000000L

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v5

    const-wide v7, 0x40dfffc000000000L    # 32767.0

    mul-double/2addr v5, v7

    double-to-int v5, v5

    .line 250
    iget v6, v3, Laurabuyfix/AmbientSynth$Synth;->outR:F

    float-to-double v9, v6

    const-wide/high16 v7, 0x4032000000000000L

    mul-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v9

    const-wide v7, 0x40dfffc000000000L

    mul-double/2addr v9, v7

    double-to-int v6, v9

    const/16 v7, 0x7fff

    if-le v5, v7, :cond_2

    move v5, v7

    :cond_2
    const/16 v8, -0x8000

    if-ge v5, v8, :cond_3

    move v5, v8

    :cond_3
    if-le v6, v7, :cond_4

    move v6, v7

    :cond_4
    if-ge v6, v8, :cond_5

    goto :goto_3

    :cond_5
    move v8, v6

    :goto_3
    mul-int/lit8 v9, v19, 0x2

    int-to-short v5, v5

    .line 253
    aput-short v5, v2, v9

    add-int/lit8 v9, v9, 0x1

    int-to-short v5, v8

    .line 254
    aput-short v5, v2, v9

    add-int/lit8 v9, v19, 0x1

    move v10, v0

    move/from16 v5, v17

    const/4 v0, 0x0

    goto :goto_1

    :cond_6
    move v0, v10

    .line 256
    invoke-virtual {v4, v2, v0, v1, v0}, Landroid/media/AudioTrack;->write([SIII)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-gez v0, :cond_7

    goto :goto_4

    :cond_7
    if-nez v11, :cond_8

    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, v5, v0

    if-gtz v0, :cond_8

    :goto_4
    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 262
    :catchall_1
    :goto_5
    invoke-static {v4}, Laurabuyfix/AmbientSynth;->releaseQuiet(Landroid/media/AudioTrack;)V

    .line 263
    invoke-static {}, Laurabuyfix/AmbientSynth;->finishWorker()V

    return-void
.end method

.method public static setEnabled(Z)V
    .locals 0

    .line 112
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    .line 113
    sput-boolean p0, Laurabuyfix/AmbientSynth;->enabled:Z

    if-eqz p0, :cond_0

    .line 114
    invoke-static {}, Laurabuyfix/AmbientSynth;->hasAnyLevel()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Laurabuyfix/AmbientSynth;->applyPreset(I)V

    .line 115
    :cond_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 116
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method public static setFollowPlayback(Z)V
    .locals 0

    .line 120
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    .line 121
    sput-boolean p0, Laurabuyfix/AmbientSynth;->followPlayback:Z

    .line 122
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 123
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method public static setLayer(IF)V
    .locals 2

    .line 134
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 135
    invoke-static {p1, v0, v1}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result p1

    if-nez p0, :cond_0

    .line 136
    sput p1, Laurabuyfix/AmbientSynth;->targetVinyl:F

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 137
    sput p1, Laurabuyfix/AmbientSynth;->targetRain:F

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    .line 138
    sput p1, Laurabuyfix/AmbientSynth;->targetFire:F

    goto :goto_0

    .line 139
    :cond_2
    sput p1, Laurabuyfix/AmbientSynth;->targetOcean:F

    :goto_0
    const/4 p0, 0x0

    .line 140
    sput-object p0, Laurabuyfix/AmbientSynth;->activePresetId:Ljava/lang/String;

    .line 141
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 142
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method public static setMasterVolume(F)V
    .locals 2

    .line 127
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 128
    invoke-static {p0, v0, v1}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/AmbientSynth;->targetMaster:F

    .line 129
    invoke-static {}, Laurabuyfix/AmbientSynth;->persist()V

    .line 130
    invoke-static {}, Laurabuyfix/AmbientSynth;->syncTargetsAndWorker()V

    return-void
.end method

.method private static syncTargetsAndWorker()V
    .locals 5

    .line 179
    sget-boolean v0, Laurabuyfix/AmbientSynth;->enabled:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/AmbientSynth;->hasAnyLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Laurabuyfix/AmbientSynth;->followPlayback:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Laurabuyfix/AmbientSynth;->musicPlaying:Z

    if-eqz v0, :cond_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 180
    :goto_0
    sput-boolean v0, Laurabuyfix/AmbientSynth;->shouldRun:Z

    if-eqz v0, :cond_4

    .line 182
    sget-object v0, Laurabuyfix/AmbientSynth;->workerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 183
    :try_start_0
    sget-object v2, Laurabuyfix/AmbientSynth;->workerThread:Ljava/lang/Thread;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-nez v2, :cond_3

    .line 184
    :cond_2
    sput-boolean v1, Laurabuyfix/AmbientSynth;->isOutputting:Z

    .line 185
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Laurabuyfix/AmbientSynth$2;

    invoke-direct {v3}, Laurabuyfix/AmbientSynth$2;-><init>()V

    const-string v4, "AuraAmbientSynth"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 189
    sput-object v2, Laurabuyfix/AmbientSynth;->workerThread:Ljava/lang/Thread;

    .line 190
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 192
    :cond_3
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_4
    :goto_1
    return-void
.end method

.method public static vinylLevel()F
    .locals 1

    .line 86
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V

    sget v0, Laurabuyfix/AmbientSynth;->targetVinyl:F

    return v0
.end method
