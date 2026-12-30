.class public final Laurabuyfix/AmbientBlockHelper;
.super Ljava/lang/Object;
.source "AmbientBlockHelper.java"


# static fields
.field private static volatile sBlocked:Z = false

.field private static volatile sLastFailMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isBlocked()Z
    .locals 1

    .line 20
    sget-boolean v0, Laurabuyfix/AmbientBlockHelper;->sBlocked:Z

    return v0
.end method

.method public static lastFailMs()J
    .locals 2

    .line 24
    sget-wide v0, Laurabuyfix/AmbientBlockHelper;->sLastFailMs:J

    return-wide v0
.end method

.method public static onChannelInitFailed()V
    .locals 2

    const/4 v0, 0x1

    .line 10
    sput-boolean v0, Laurabuyfix/AmbientBlockHelper;->sBlocked:Z

    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/AmbientBlockHelper;->sLastFailMs:J

    const-wide/16 v0, 0x7d0

    .line 12
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static onChannelInitOk()V
    .locals 1

    const/4 v0, 0x0

    .line 16
    sput-boolean v0, Laurabuyfix/AmbientBlockHelper;->sBlocked:Z

    return-void
.end method
