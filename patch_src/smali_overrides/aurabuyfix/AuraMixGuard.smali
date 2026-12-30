.class public final Laurabuyfix/AuraMixGuard;
.super Ljava/lang/Object;
.source "AuraMixGuard.java"


# static fields
.field private static volatile cancelArmedFade:Ljava/lang/reflect/Method;

.field private static volatile cleanupCount:I

.field private static volatile clearMethod:Ljava/lang/reflect/Method;

.field private static volatile clearMethodSearched:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized afterOverlapHandoff(Ljava/lang/Object;)V
    .locals 5

    const-class v0, Laurabuyfix/AuraMixGuard;

    monitor-enter v0

    if-eqz p0, :cond_5

    .line 21
    :try_start_0
    const-string v1, "mix_handoff_guard_v2"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-nez v1, :cond_0

    goto :goto_2

    .line 23
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 24
    sget-boolean v3, Laurabuyfix/AuraMixGuard;->clearMethodSearched:Z

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 25
    sput-boolean v2, Laurabuyfix/AuraMixGuard;->clearMethodSearched:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 27
    :try_start_2
    const-string v3, "clearHandoffFadeIn"

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 29
    :catchall_0
    :try_start_3
    const-string v3, "clearHandoffFadeIn"

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 32
    :catchall_1
    :cond_1
    :goto_0
    :try_start_4
    sget-object v3, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_2

    .line 33
    sget-object v1, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 34
    sget-object v1, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget p0, Laurabuyfix/AuraMixGuard;->cleanupCount:I

    add-int/2addr p0, v2

    sput p0, Laurabuyfix/AuraMixGuard;->cleanupCount:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 36
    monitor-exit v0

    return-void

    .line 38
    :cond_2
    :try_start_5
    sget-object v3, Laurabuyfix/AuraMixGuard;->cancelArmedFade:Ljava/lang/reflect/Method;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-nez v3, :cond_3

    .line 40
    :try_start_6
    const-string v3, "x"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraMixGuard;->cancelArmedFade:Ljava/lang/reflect/Method;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 43
    :catchall_2
    :cond_3
    :try_start_7
    sget-object v1, Laurabuyfix/AuraMixGuard;->cancelArmedFade:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_4

    .line 44
    sget-object v1, Laurabuyfix/AuraMixGuard;->cancelArmedFade:Ljava/lang/reflect/Method;

    const-string v3, "overlap-handoff residual fade guard"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget p0, Laurabuyfix/AuraMixGuard;->cleanupCount:I

    add-int/2addr p0, v2

    sput p0, Laurabuyfix/AuraMixGuard;->cleanupCount:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p0

    .line 48
    :try_start_8
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 50
    :catchall_4
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    :catchall_5
    move-exception p0

    monitor-exit v0

    throw p0

    .line 21
    :cond_5
    :goto_2
    monitor-exit v0

    return-void
.end method

.method public static clampCounts(Ljava/util/Map;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    .line 67
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 68
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-nez v2, :cond_1

    move-wide v5, v3

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    :goto_1
    cmp-long v2, v5, v3

    if-gez v2, :cond_2

    goto :goto_2

    :cond_2
    move-wide v3, v5

    :goto_2
    const-wide/32 v5, 0xf4240

    cmp-long v2, v3, v5

    if-lez v2, :cond_3

    move-wide v3, v5

    .line 71
    :cond_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    long-to-int v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public static isPersistedPresetId(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 59
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_3

    const/16 v3, 0xc0

    if-le v1, v3, :cond_1

    goto :goto_0

    .line 61
    :cond_1
    const-string v1, "imported-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "workshop:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v0, v2

    :cond_3
    :goto_0
    return v0
.end method

.method public static status()Ljava/lang/String;
    .locals 2

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u89e6\u53d1\u4ea4\u63a5\u6e05\u7406 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Laurabuyfix/AuraMixGuard;->cleanupCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6b21"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Laurabuyfix/AuraMixGuard;->clearMethod:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    const-string v1, "\uff08\u539f\u751f clearHandoffFadeIn \u76f4\u8c03\uff09"

    goto :goto_0

    :cond_0
    const-string v1, "\uff08armed fade \u53d6\u6d88\u4fdd\u62a4\uff09"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
