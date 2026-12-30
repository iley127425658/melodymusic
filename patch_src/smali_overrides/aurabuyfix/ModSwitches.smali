.class public final Laurabuyfix/ModSwitches;
.super Ljava/lang/Object;
.source "ModSwitches.java"


# static fields
.field private static final KEY_AUTO_RESUME:Ljava/lang/String; = "auto_resume_on_start"

.field private static final KEY_HIDE_HOME_CARD:Ljava/lang/String; = "hide_home_user_card"

.field private static final PREFS:Ljava/lang/String; = "aura.settings"

.field private static volatile sCtx:Landroid/content/Context;

.field private static sHideState:Ljava/lang/Object;

.field private static sResumeState:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method private static ctx()Landroid/content/Context;
    .locals 1

    .line 35
    sget-object v0, Laurabuyfix/ModSwitches;->sCtx:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/ModSwitches;->sCtx:Landroid/content/Context;

    return-object v0

    .line 37
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/StartupGuard;->context()Landroid/content/Context;

    move-result-object v0

    .line 38
    if-eqz v0, :cond_1

    .line 39
    sput-object v0, Laurabuyfix/ModSwitches;->sCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    return-object v0

    .line 43
    :cond_1
    goto :goto_0

    .line 42
    :catchall_0
    move-exception v0

    .line 44
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static ensureContext(Landroid/content/Context;)V
    .locals 1

    .line 25
    sget-object v0, Laurabuyfix/ModSwitches;->sCtx:Landroid/content/Context;

    if-nez v0, :cond_1

    if-eqz p0, :cond_1

    .line 27
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 28
    if-eqz v0, :cond_0

    move-object p0, v0

    :cond_0
    sput-object p0, Laurabuyfix/ModSwitches;->sCtx:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 32
    :cond_1
    :goto_0
    return-void
.end method

.method public static hideState()Ljava/lang/Object;
    .locals 1

    .line 131
    invoke-static {}, Laurabuyfix/ModSwitches;->initStates()V

    .line 132
    sget-object v0, Laurabuyfix/ModSwitches;->sHideState:Ljava/lang/Object;

    return-object v0
.end method

.method private static declared-synchronized initStates()V
    .locals 7

    const-class v0, Laurabuyfix/ModSwitches;

    monitor-enter v0

    .line 115
    :try_start_0
    sget-object v1, Laurabuyfix/ModSwitches;->sHideState:Ljava/lang/Object;

    if-eqz v1, :cond_0

    sget-object v1, Laurabuyfix/ModSwitches;->sResumeState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 117
    :cond_0
    :try_start_1
    const-string v1, "xl2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 118
    const-string v2, "Z"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 119
    sget-object v2, Laurabuyfix/ModSwitches;->sHideState:Ljava/lang/Object;

    const/4 v4, 0x0

    if-nez v2, :cond_1

    .line 120
    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v2, v6

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/ModSwitches;->sHideState:Ljava/lang/Object;

    .line 122
    :cond_1
    sget-object v2, Laurabuyfix/ModSwitches;->sResumeState:Ljava/lang/Object;

    if-nez v2, :cond_2

    .line 123
    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/ModSwitches;->isAutoResume()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/ModSwitches;->sResumeState:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 126
    :cond_2
    goto :goto_0

    .line 125
    :catchall_0
    move-exception v1

    .line 127
    :goto_0
    monitor-exit v0

    return-void

    .line 114
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static isAutoResume()Z
    .locals 3

    .line 92
    invoke-static {}, Laurabuyfix/ModSwitches;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 93
    nop

    .line 94
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 96
    :try_start_0
    const-string v2, "auto_resume_on_start"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    goto :goto_0

    .line 97
    :catchall_0
    move-exception v0

    .line 101
    :cond_0
    :goto_0
    sget-object v0, Laurabuyfix/ModSwitches;->sResumeState:Ljava/lang/Object;

    invoke-static {v0, v1}, Laurabuyfix/ModSwitches;->readState(Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public static isHideHomeCard()Z
    .locals 3

    .line 69
    invoke-static {}, Laurabuyfix/ModSwitches;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 70
    nop

    .line 71
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 73
    :try_start_0
    const-string v2, "hide_home_user_card"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    .line 78
    :cond_0
    :goto_0
    sget-object v0, Laurabuyfix/ModSwitches;->sHideState:Ljava/lang/Object;

    invoke-static {v0, v1}, Laurabuyfix/ModSwitches;->readState(Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 4

    .line 48
    invoke-static {}, Laurabuyfix/ModSwitches;->ctx()Landroid/content/Context;

    move-result-object v0

    .line 49
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 51
    :cond_0
    :try_start_0
    const-string v2, "aura.settings"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    return-object v1
.end method

.method private static readState(Ljava/lang/Object;Z)Z
    .locals 4

    .line 58
    if-nez p0, :cond_0

    return p1

    .line 60
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getValue"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 61
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 62
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 64
    :cond_1
    goto :goto_0

    .line 63
    :catchall_0
    move-exception p0

    .line 65
    :goto_0
    return p1
.end method

.method public static resumeState()Ljava/lang/Object;
    .locals 1

    .line 137
    invoke-static {}, Laurabuyfix/ModSwitches;->initStates()V

    .line 138
    sget-object v0, Laurabuyfix/ModSwitches;->sResumeState:Ljava/lang/Object;

    return-object v0
.end method

.method public static setAutoResume(Z)V
    .locals 2

    .line 105
    invoke-static {}, Laurabuyfix/ModSwitches;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 106
    if-eqz v0, :cond_0

    .line 108
    :try_start_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_resume_on_start"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    goto :goto_0

    .line 109
    :catchall_0
    move-exception p0

    .line 112
    :cond_0
    :goto_0
    return-void
.end method

.method public static setHideHomeCard(Z)V
    .locals 2

    .line 82
    invoke-static {}, Laurabuyfix/ModSwitches;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 83
    if-eqz v0, :cond_0

    .line 85
    :try_start_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hide_home_user_card"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    goto :goto_0

    .line 86
    :catchall_0
    move-exception p0

    .line 89
    :cond_0
    :goto_0
    return-void
.end method
