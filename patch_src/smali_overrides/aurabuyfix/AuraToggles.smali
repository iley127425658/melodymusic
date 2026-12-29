.class public final Laurabuyfix/AuraToggles;
.super Ljava/lang/Object;
.source "AuraToggles.java"


# static fields
.field private static final K_SING:Ljava/lang/String; = "aura_sing_separation"

.field private static final PREFS:Ljava/lang/String; = "aura_feature_toggles"

.field private static final TAG:Ljava/lang/String; = "AuraToggles"

.field private static volatile mGet:Ljava/lang/reflect/Method; = null

.field private static volatile mMk:Ljava/lang/reflect/Method; = null

.field private static volatile mSet:Ljava/lang/reflect/Method; = null

.field private static volatile sInited:Z = false

.field private static volatile sSingState:Ljava/lang/Object; = null

.field private static volatile sSingVal:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ctx()Landroid/content/Context;
    .locals 1

    .line 24
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static ensureInit()V
    .locals 4

    .line 35
    sget-boolean v0, Laurabuyfix/AuraToggles;->sInited:Z

    if-eqz v0, :cond_0

    return-void

    .line 36
    :cond_0
    const-class v0, Laurabuyfix/AuraToggles;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-boolean v1, Laurabuyfix/AuraToggles;->sInited:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 38
    :cond_1
    invoke-static {}, Laurabuyfix/AuraToggles;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 39
    const-string v3, "aura_sing_separation"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    sput-boolean v1, Laurabuyfix/AuraToggles;->sSingVal:Z

    .line 40
    sput-boolean v2, Laurabuyfix/AuraToggles;->sInited:Z

    .line 41
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static declared-synchronized ensureState()Ljava/lang/Object;
    .locals 5

    const-class v0, Laurabuyfix/AuraToggles;

    monitor-enter v0

    .line 45
    :try_start_0
    sget-object v1, Laurabuyfix/AuraToggles;->sSingState:Ljava/lang/Object;

    if-eqz v1, :cond_0

    sget-object v1, Laurabuyfix/AuraToggles;->sSingState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object v1

    .line 46
    :cond_0
    :try_start_1
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureInit()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v1, 0x0

    .line 48
    :try_start_2
    const-string v2, "xl2"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 49
    sget-object v3, Laurabuyfix/AuraToggles;->mMk:Ljava/lang/reflect/Method;

    if-nez v3, :cond_1

    const-string v3, "Z"

    const-class v4, Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraToggles;->mMk:Ljava/lang/reflect/Method;

    .line 50
    :cond_1
    sget-object v2, Laurabuyfix/AuraToggles;->mMk:Ljava/lang/reflect/Method;

    sget-boolean v3, Laurabuyfix/AuraToggles;->sSingVal:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 51
    sput-object v2, Laurabuyfix/AuraToggles;->sSingState:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 52
    monitor-exit v0

    return-object v2

    .line 54
    :catchall_0
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static isSingEnabled()Z
    .locals 1

    .line 83
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->readSing()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isSingEnabledFast()Z
    .locals 1

    .line 88
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureInit()V

    .line 89
    sget-boolean v0, Laurabuyfix/AuraToggles;->sSingVal:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x1

    return v0
.end method

.method public static onToggle(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 95
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureInit()V

    .line 96
    invoke-static {}, Laurabuyfix/AuraToggles;->readSing()Z

    move-result p0

    .line 98
    instance-of p2, p1, Ljava/lang/Boolean;

    if-eqz p2, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    xor-int/lit8 p0, p0, 0x1

    .line 100
    :goto_0
    invoke-static {}, Laurabuyfix/AuraToggles;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 101
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "aura_sing_separation"

    invoke-interface {p1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 102
    :cond_1
    invoke-static {p0}, Laurabuyfix/AuraToggles;->writeSing(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    :try_start_1
    const-string p1, "aurabuyfix.MssSingBridge"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string p2, "onMasterToggle"

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 107
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onToggle err: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraToggles"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :catchall_1
    :goto_1
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 4

    const/4 v0, 0x0

    .line 29
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->ctx()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    const-string v2, "aura_feature_toggles"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method private static readSing()Z
    .locals 4

    .line 59
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureState()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 62
    :try_start_0
    sget-object v1, Laurabuyfix/AuraToggles;->mGet:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getValue"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraToggles;->mGet:Ljava/lang/reflect/Method;

    .line 63
    :cond_0
    sget-object v1, Laurabuyfix/AuraToggles;->mGet:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 64
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 67
    :catchall_0
    :cond_1
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureInit()V

    .line 68
    sget-boolean v0, Laurabuyfix/AuraToggles;->sSingVal:Z

    return v0
.end method

.method private static writeSing(Z)V
    .locals 4

    .line 72
    sput-boolean p0, Laurabuyfix/AuraToggles;->sSingVal:Z

    .line 73
    invoke-static {}, Laurabuyfix/AuraToggles;->ensureState()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 76
    :try_start_0
    sget-object v1, Laurabuyfix/AuraToggles;->mSet:Ljava/lang/reflect/Method;

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setValue"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraToggles;->mSet:Ljava/lang/reflect/Method;

    .line 77
    :cond_0
    sget-object v1, Laurabuyfix/AuraToggles;->mSet:Ljava/lang/reflect/Method;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method
