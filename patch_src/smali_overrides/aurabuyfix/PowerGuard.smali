.class public final Laurabuyfix/PowerGuard;
.super Ljava/lang/Object;
.source "PowerGuard.java"


# static fields
.field private static volatile sForeground:Z = true

.field private static volatile sInteractive:Z = true

.field private static volatile sLastCheckMs:J = 0x0L

.field private static volatile sLastDynCoverState:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowDynamicCover()Z
    .locals 5

    .line 63
    invoke-static {}, Laurabuyfix/PowerGuard;->enabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/PowerGuard;->isBackgroundOrLocked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 64
    :goto_1
    sget-boolean v2, Laurabuyfix/PowerGuard;->sLastDynCoverState:Z

    if-eq v0, v2, :cond_2

    .line 65
    sput-boolean v0, Laurabuyfix/PowerGuard;->sLastDynCoverState:Z

    .line 67
    :try_start_0
    const-string v2, "aurabuyfix.MotionGuard"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "bumpState"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 68
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 69
    invoke-virtual {v2, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return v0
.end method

.method public static allowGyroscope()Z
    .locals 1

    .line 77
    invoke-static {}, Laurabuyfix/PowerGuard;->enabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Laurabuyfix/PowerGuard;->isBackgroundOrLocked()Z

    move-result v0

    if-nez v0, :cond_0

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

.method public static enabled()Z
    .locals 2

    const/4 v0, 0x1

    .line 22
    :try_start_0
    const-string v1, "bg_power_adapt_enabled"

    invoke-static {v1, v0}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method public static isBackgroundOrLocked()Z
    .locals 1

    .line 57
    invoke-static {}, Laurabuyfix/PowerGuard;->refreshIfNeeded()V

    .line 58
    sget-boolean v0, Laurabuyfix/PowerGuard;->sForeground:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Laurabuyfix/PowerGuard;->sInteractive:Z

    if-nez v0, :cond_0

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

.method private static refreshIfNeeded()V
    .locals 6

    .line 26
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 27
    sget-wide v2, Laurabuyfix/PowerGuard;->sLastCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 28
    :cond_0
    sput-wide v0, Laurabuyfix/PowerGuard;->sLastCheckMs:J

    const/4 v0, 0x1

    .line 32
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 34
    const-string v2, "power"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    if-eqz v2, :cond_1

    .line 35
    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    move v2, v0

    .line 36
    :goto_0
    :try_start_1
    const-string v3, "activity"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-eqz v1, :cond_5

    .line 38
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 40
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    .line 41
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 42
    iget v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v5, v3, :cond_2

    .line 43
    iget v1, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v3, 0xc8

    if-gt v1, v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :catchall_0
    :cond_4
    move v2, v0

    .line 52
    :catchall_1
    :cond_5
    :goto_1
    sput-boolean v0, Laurabuyfix/PowerGuard;->sForeground:Z

    .line 53
    sput-boolean v2, Laurabuyfix/PowerGuard;->sInteractive:Z

    return-void
.end method
