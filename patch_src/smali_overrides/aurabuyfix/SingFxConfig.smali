.class public final Laurabuyfix/SingFxConfig;
.super Ljava/lang/Object;
.source "SingFxConfig.java"


# static fields
.field public static final MODE_ACC:F = 1.0f

.field public static final MODE_KARAOKE:F = 0.75f

.field public static final MODE_VOCAL:F = 0.0f

.field public static final PREFS:Ljava/lang/String; = "melody_sing_fx"

.field private static final RAMP_FAST:F = 0.28f

.field private static final RAMP_SMOOTH:F = 0.08f

.field private static volatile sDefaultTarget:F

.field private static volatile sLoaded:Z

.field public static volatile sLoudComp:Z

.field public static volatile sRampStep:F

.field private static volatile sRememberPos:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    const v0, 0x3da3d70a    # 0.08f

    sput v0, Laurabuyfix/SingFxConfig;->sRampStep:F

    .line 19
    const/4 v0, 0x1

    sput-boolean v0, Laurabuyfix/SingFxConfig;->sLoudComp:Z

    .line 21
    const/4 v1, 0x0

    sput-boolean v1, Laurabuyfix/SingFxConfig;->sLoaded:Z

    .line 22
    const/high16 v1, 0x3f800000    # 1.0f

    sput v1, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    .line 23
    sput-boolean v0, Laurabuyfix/SingFxConfig;->sRememberPos:Z

    .line 27
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    goto :goto_0

    .line 28
    :catchall_0
    move-exception v0

    .line 30
    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyMode(Landroid/content/Context;F)V
    .locals 2

    .line 131
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    .line 132
    sput p1, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    .line 134
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 135
    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "default_target"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 136
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 137
    invoke-static {}, Laurabuyfix/SingFxConfig;->isMasterOn()Z

    move-result p0

    if-nez p0, :cond_1

    .line 138
    const/4 p0, 0x1

    :try_start_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {v1, p0, v0}, Laurabuyfix/AuraToggles;->onToggle(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 140
    :cond_1
    :goto_1
    :try_start_2
    invoke-static {p1}, Laurabuyfix/MssSingBridge;->setStrength(F)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 142
    goto :goto_2

    .line 140
    :catchall_2
    move-exception p0

    .line 141
    const-string p1, "SingFxConfig"

    const-string v0, "setStrength failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 143
    :goto_2
    return-void
.end method

.method public static defaultModeIndex(Landroid/content/Context;)I
    .locals 1

    .line 155
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->getDefaultTarget(Landroid/content/Context;)F

    move-result p0

    .line 156
    const/high16 v0, 0x3f400000    # 0.75f

    cmpl-float v0, p0, v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 157
    :cond_0
    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-nez p0, :cond_1

    const/4 p0, 0x2

    return p0

    .line 158
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized ensureLoaded(Landroid/content/Context;)V
    .locals 4

    const-class v0, Laurabuyfix/SingFxConfig;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-boolean v1, Laurabuyfix/SingFxConfig;->sLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 34
    :cond_0
    if-eqz p0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 35
    :goto_0
    if-nez p0, :cond_2

    .line 36
    :try_start_2
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 38
    :cond_2
    :goto_1
    if-nez p0, :cond_3

    monitor-exit v0

    return-void

    .line 40
    :cond_3
    :try_start_3
    const-string v1, "melody_sing_fx"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 41
    const-string v1, "default_target"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    .line 42
    cmpl-float v3, v1, v2

    if-eqz v3, :cond_4

    const/high16 v3, 0x3f400000    # 0.75f

    cmpl-float v3, v1, v3

    if-eqz v3, :cond_4

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-eqz v3, :cond_4

    goto :goto_2

    .line 43
    :cond_4
    move v2, v1

    :goto_2
    sput v2, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    .line 44
    const-string v1, "remember_pos"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/SingFxConfig;->sRememberPos:Z

    .line 45
    const-string v1, "loud_comp"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/SingFxConfig;->sLoudComp:Z

    .line 46
    const-string v1, "smooth_ramp"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_5

    const p0, 0x3da3d70a    # 0.08f

    goto :goto_3

    :cond_5
    const p0, 0x3e8f5c29    # 0.28f

    :goto_3
    sput p0, Laurabuyfix/SingFxConfig;->sRampStep:F

    .line 47
    sput-boolean v2, Laurabuyfix/SingFxConfig;->sLoaded:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 50
    goto :goto_4

    .line 48
    :catchall_1
    move-exception p0

    .line 49
    :try_start_4
    const-string v1, "SingFxConfig"

    const-string v2, "load prefs failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 51
    :goto_4
    monitor-exit v0

    return-void

    .line 32
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getDefaultTarget(Landroid/content/Context;)F
    .locals 0

    .line 161
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sget p0, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    return p0
.end method

.method public static isLoudComp(Landroid/content/Context;)Z
    .locals 0

    .line 167
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sget-boolean p0, Laurabuyfix/SingFxConfig;->sLoudComp:Z

    return p0
.end method

.method public static isMasterOn()Z
    .locals 1

    .line 108
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static isRememberPos(Landroid/content/Context;)Z
    .locals 0

    .line 162
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sget-boolean p0, Laurabuyfix/SingFxConfig;->sRememberPos:Z

    return p0
.end method

.method public static isSmoothRamp(Landroid/content/Context;)Z
    .locals 1

    .line 172
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sget p0, Laurabuyfix/SingFxConfig;->sRampStep:F

    const v0, 0x3e19999a    # 0.15f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static postProcessBlock([F)V
    .locals 7

    .line 89
    sget-boolean v0, Laurabuyfix/SingFxConfig;->sLoudComp:Z

    if-eqz v0, :cond_5

    if-nez p0, :cond_0

    goto :goto_2

    .line 90
    :cond_0
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v0

    .line 91
    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    .line 92
    const v1, 0x3cf5c28f    # 0.03f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1

    return-void

    .line 93
    :cond_1
    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    .line 94
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_4

    .line 95
    aget v2, p0, v1

    mul-float/2addr v2, v0

    .line 96
    const v3, 0x3f6b851f    # 0.92f

    cmpl-float v4, v2, v3

    const v5, 0x3e4ccccd    # 0.2f

    if-lez v4, :cond_2

    .line 97
    sub-float/2addr v2, v3

    mul-float/2addr v2, v5

    add-float/2addr v2, v3

    .line 98
    const v3, 0x3f7eb852    # 0.995f

    cmpl-float v4, v2, v3

    if-lez v4, :cond_3

    move v2, v3

    goto :goto_1

    .line 99
    :cond_2
    const v4, -0x40947ae1    # -0.92f

    cmpg-float v6, v2, v4

    if-gez v6, :cond_3

    .line 100
    add-float/2addr v2, v3

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    .line 101
    const v3, -0x408147ae    # -0.995f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_3

    move v2, v3

    .line 103
    :cond_3
    :goto_1
    aput v2, p0, v1

    .line 94
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 105
    :cond_4
    return-void

    .line 89
    :cond_5
    :goto_2
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 54
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 55
    :goto_0
    if-nez p0, :cond_1

    .line 56
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 58
    :cond_1
    :goto_1
    if-eqz p0, :cond_2

    const-string v0, "melody_sing_fx"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public static resolveRestoreStrength()F
    .locals 4

    .line 73
    const/4 v0, 0x0

    invoke-static {v0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    .line 74
    sget-boolean v0, Laurabuyfix/SingFxConfig;->sRememberPos:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    sget v0, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    invoke-static {v0, v1}, Laurabuyfix/SingFxConfig;->sanitize(FF)F

    move-result v0

    return v0

    .line 75
    :cond_0
    sget v0, Laurabuyfix/SingFxConfig;->sDefaultTarget:F

    invoke-static {v0, v1}, Laurabuyfix/SingFxConfig;->sanitize(FF)F

    move-result v0

    .line 76
    nop

    .line 78
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v1

    .line 79
    if-eqz v1, :cond_1

    .line 80
    const-string v2, "vocal_mix_tflite"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "vocal_mix_strength2"

    .line 81
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 79
    :cond_1
    move v1, v0

    .line 84
    :goto_0
    goto :goto_1

    .line 83
    :catchall_0
    move-exception v1

    move v1, v0

    .line 85
    :goto_1
    invoke-static {v1, v0}, Laurabuyfix/SingFxConfig;->sanitize(FF)F

    move-result v0

    return v0
.end method

.method private static sanitize(FF)F
    .locals 3

    .line 62
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move p0, p1

    .line 63
    :cond_1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 64
    const/high16 v0, 0x3f000000    # 0.5f

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3d75c28f    # 0.06f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    .line 65
    const p0, 0x3ee147ae    # 0.44f

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_2

    const p0, 0x3f0f5c29    # 0.56f

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_2

    return v1

    .line 66
    :cond_2
    return p1

    .line 68
    :cond_3
    return p0
.end method

.method public static setLiveStrength(Landroid/content/Context;F)V
    .locals 2

    .line 146
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    .line 147
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 148
    invoke-static {}, Laurabuyfix/SingFxConfig;->isMasterOn()Z

    move-result p1

    if-nez p1, :cond_0

    const/high16 p1, 0x3f000000    # 0.5f

    sub-float p1, p0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3c23d70a    # 0.01f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    .line 149
    const/4 p1, 0x1

    :try_start_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {v1, p1, v0}, Laurabuyfix/AuraToggles;->onToggle(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 151
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->setStrength(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 152
    :goto_1
    return-void
.end method

.method public static setLoudComp(Landroid/content/Context;Z)V
    .locals 1

    .line 169
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sput-boolean p1, Laurabuyfix/SingFxConfig;->sLoudComp:Z

    .line 170
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "loud_comp"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 171
    :cond_0
    :goto_0
    return-void
.end method

.method public static setMasterOn(Landroid/content/Context;Z)V
    .locals 3

    .line 112
    const-string v0, "SingFxConfig"

    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    .line 113
    if-eqz p1, :cond_0

    .line 115
    invoke-static {}, Laurabuyfix/SingFxConfig;->resolveRestoreStrength()F

    move-result p0

    .line 116
    :try_start_0
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->setStrength(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 118
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v2, p0, v1}, Laurabuyfix/AuraToggles;->onToggle(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 120
    goto :goto_1

    .line 118
    :catchall_1
    move-exception p0

    .line 119
    const-string v1, "AuraToggles.onToggle failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    :goto_1
    :try_start_2
    invoke-static {p1}, Laurabuyfix/MssSingBridge;->onMasterToggle(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 123
    goto :goto_2

    .line 121
    :catchall_2
    move-exception p0

    .line 122
    const-string v1, "onMasterToggle failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    :goto_2
    if-eqz p1, :cond_1

    .line 125
    invoke-static {}, Laurabuyfix/SingFxConfig;->resolveRestoreStrength()F

    move-result p0

    .line 126
    :try_start_3
    invoke-static {p0}, Laurabuyfix/MssSingBridge;->setStrength(F)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    .line 128
    :cond_1
    :goto_3
    return-void
.end method

.method public static setRememberPos(Landroid/content/Context;Z)V
    .locals 1

    .line 164
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    sput-boolean p1, Laurabuyfix/SingFxConfig;->sRememberPos:Z

    .line 165
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "remember_pos"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 166
    :cond_0
    :goto_0
    return-void
.end method

.method public static setSmoothRamp(Landroid/content/Context;Z)V
    .locals 1

    .line 174
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->ensureLoaded(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    const v0, 0x3da3d70a    # 0.08f

    goto :goto_0

    :cond_0
    const v0, 0x3e8f5c29    # 0.28f

    :goto_0
    sput v0, Laurabuyfix/SingFxConfig;->sRampStep:F

    .line 175
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SingFxConfig;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "smooth_ramp"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 176
    :cond_1
    :goto_1
    return-void
.end method
