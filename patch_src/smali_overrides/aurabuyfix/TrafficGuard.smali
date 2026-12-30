.class public final Laurabuyfix/TrafficGuard;
.super Ljava/lang/Object;
.source "TrafficGuard.java"


# static fields
.field private static volatile sLastArtWarmMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const-wide/16 v0, 0x0

    sput-wide v0, Laurabuyfix/TrafficGuard;->sLastArtWarmMs:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowArtWarm()Z
    .locals 8

    .line 38
    const-class v0, Laurabuyfix/TrafficGuard;

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 39
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 40
    :try_start_1
    sget-wide v4, Laurabuyfix/TrafficGuard;->sLastArtWarmMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7d0

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    monitor-exit v0

    return v1

    .line 41
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 42
    :try_start_2
    invoke-static {}, Laurabuyfix/TrafficGuard;->isUnmeteredNetwork()Z

    move-result v4

    if-nez v4, :cond_1

    return v1

    .line 43
    :cond_1
    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 44
    :try_start_3
    sput-wide v2, Laurabuyfix/TrafficGuard;->sLastArtWarmMs:J

    .line 45
    monitor-exit v0

    .line 46
    const/4 v0, 0x1

    return v0

    .line 45
    :catchall_0
    move-exception v2

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 41
    :catchall_1
    move-exception v2

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 47
    :catchall_2
    move-exception v0

    .line 48
    return v1
.end method

.method public static isUnmeteredNetwork()Z
    .locals 4

    .line 20
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 21
    const-string v2, "currentApplication"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 22
    instance-of v2, v1, Landroid/content/Context;

    if-nez v2, :cond_0

    return v0

    .line 23
    :cond_0
    check-cast v1, Landroid/content/Context;

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 24
    instance-of v2, v1, Landroid/net/ConnectivityManager;

    if-nez v2, :cond_1

    return v0

    .line 25
    :cond_1
    check-cast v1, Landroid/net/ConnectivityManager;

    .line 26
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 27
    if-nez v2, :cond_2

    return v0

    .line 28
    :cond_2
    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    .line 29
    if-nez v1, :cond_3

    return v0

    .line 30
    :cond_3
    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 31
    :catchall_0
    move-exception v1

    .line 32
    return v0
.end method
