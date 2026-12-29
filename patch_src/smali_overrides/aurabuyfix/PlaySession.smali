.class public final Laurabuyfix/PlaySession;
.super Ljava/lang/Object;
.source "PlaySession.java"


# static fields
.field private static sApp:Landroid/content/Context; = null

.field private static sHandler:Landroid/os/Handler; = null

.field private static volatile sInternalResume:Z = false

.field private static sLastPosMs:J = -0x1L

.field private static sLastPosWall:J = 0x0L

.field private static volatile sStarted:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 12
    invoke-static {}, Laurabuyfix/PlaySession;->tickSavePosition()V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 12
    sget-object v0, Laurabuyfix/PlaySession;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 12
    invoke-static {}, Laurabuyfix/PlaySession;->queueCount()I

    move-result v0

    return v0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-static {}, Laurabuyfix/PlaySession;->getY12()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 12
    sput-boolean p0, Laurabuyfix/PlaySession;->sInternalResume:Z

    return p0
.end method

.method static synthetic access$500(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    invoke-static {p0}, Laurabuyfix/PlaySession;->getZ22(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static autoResumeEnabled()Z
    .locals 4

    const/4 v0, 0x0

    .line 116
    :try_start_0
    const-string v1, "aurabuyfix.ModSwitches"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isAutoResume"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 117
    invoke-virtual {v1, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 118
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 120
    :catchall_0
    :try_start_1
    const-string v1, "auto_resume_on_start"

    invoke-static {v1, v0}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return v0
.end method

.method private static getY12()Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    .line 29
    :try_start_0
    const-string v1, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 30
    const-string v2, "H0"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 31
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 33
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "u"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 34
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method private static getZ22(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 40
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "S"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 42
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    return-object p0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static notePlayCommand(Z)V
    .locals 5

    .line 50
    :try_start_0
    sget-boolean v0, Laurabuyfix/PlaySession;->sInternalResume:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 51
    invoke-static {v0}, Laurabuyfix/PlaySession;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 53
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 54
    const-string v1, "ps_paused_by_user"

    xor-int/lit8 v2, p0, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    if-nez p0, :cond_2

    .line 56
    invoke-static {}, Laurabuyfix/PlaySession;->readPosMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_2

    .line 57
    const-string p0, "ps_pos_ms"

    invoke-interface {v0, p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 59
    :cond_2
    const-string p0, "ps_cmd_wall"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static onColdStart(Landroid/content/Context;)V
    .locals 8

    .line 125
    invoke-static {p0}, Laurabuyfix/PlaySession;->start(Landroid/content/Context;)V

    .line 126
    invoke-static {p0}, Laurabuyfix/PlaySession;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    if-nez v5, :cond_0

    return-void

    .line 128
    :cond_0
    const-string p0, "ps_pos_ms"

    const-wide/16 v0, 0x0

    invoke-interface {v5, p0, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 129
    const-string p0, "ps_index"

    const/4 v4, 0x0

    invoke-interface {v5, p0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 130
    const-string v6, "ps_paused_by_user"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 131
    invoke-static {}, Laurabuyfix/PlaySession;->autoResumeEnabled()Z

    move-result v7

    if-eqz v7, :cond_1

    if-nez v6, :cond_1

    const/4 v4, 0x1

    :cond_1
    if-nez v4, :cond_2

    cmp-long v0, v2, v0

    if-gtz v0, :cond_2

    return-void

    .line 136
    :cond_2
    sget-object v6, Laurabuyfix/PlaySession;->sHandler:Landroid/os/Handler;

    new-instance v7, Laurabuyfix/PlaySession$2;

    move-object v0, v7

    move v1, p0

    invoke-direct/range {v0 .. v5}, Laurabuyfix/PlaySession$2;-><init>(IJZLandroid/content/SharedPreferences;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {v6, v7, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static queueCount()I
    .locals 5

    const/4 v0, 0x0

    .line 74
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaySession;->getY12()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 76
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "P0"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 77
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return v0
.end method

.method private static readPosMs()J
    .locals 6

    const-wide/16 v0, -0x1

    .line 65
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaySession;->getY12()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    return-wide v0

    .line 67
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "K0"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 68
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-wide v0
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    if-eqz p0, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    sget-object p0, Laurabuyfix/PlaySession;->sApp:Landroid/content/Context;

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    .line 24
    :cond_1
    const-string v0, "aura.playback.queue"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public static start(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :cond_0

    .line 100
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/PlaySession;->sApp:Landroid/content/Context;

    .line 101
    :cond_0
    invoke-static {}, Laurabuyfix/LoginHealth;->startSampling()V

    .line 102
    sget-boolean p0, Laurabuyfix/PlaySession;->sStarted:Z

    if-eqz p0, :cond_1

    return-void

    :cond_1
    const/4 p0, 0x1

    .line 103
    sput-boolean p0, Laurabuyfix/PlaySession;->sStarted:Z

    .line 104
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Laurabuyfix/PlaySession;->sHandler:Landroid/os/Handler;

    .line 105
    new-instance v0, Laurabuyfix/PlaySession$1;

    invoke-direct {v0}, Laurabuyfix/PlaySession$1;-><init>()V

    const-wide/16 v1, 0xfa0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static tickSavePosition()V
    .locals 8

    const/4 v0, 0x0

    .line 83
    :try_start_0
    invoke-static {v0}, Laurabuyfix/PlaySession;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 85
    :cond_0
    invoke-static {}, Laurabuyfix/PlaySession;->queueCount()I

    move-result v2

    if-gtz v2, :cond_1

    return-void

    .line 87
    :cond_1
    invoke-static {}, Laurabuyfix/PlaySession;->readPosMs()J

    move-result-wide v3

    .line 88
    invoke-static {}, Laurabuyfix/PlaySession;->getY12()Ljava/lang/Object;

    move-result-object v5

    .line 89
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "n0"

    invoke-virtual {v6, v7, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 90
    instance-of v5, v0, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 91
    :goto_0
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_3

    .line 92
    const-string v5, "ps_pos_ms"

    invoke-interface {v1, v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 93
    :cond_3
    const-string v3, "ps_index"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "count"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "ps_save_wall"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 94
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
