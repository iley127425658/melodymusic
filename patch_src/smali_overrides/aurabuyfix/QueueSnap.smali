.class public final Laurabuyfix/QueueSnap;
.super Ljava/lang/Object;
.source "QueueSnap.java"


# static fields
.field private static fAnchorWall:Ljava/lang/reflect/Field; = null

.field private static fCnt:Ljava/lang/reflect/Field; = null

.field private static fCt:Ljava/lang/reflect/Field; = null

.field private static fDur:Ljava/lang/reflect/Field; = null

.field private static fId:Ljava/lang/reflect/Field; = null

.field private static fIdx:Ljava/lang/reflect/Field; = null

.field private static fKey:Ljava/lang/reflect/Field; = null

.field private static fMid:Ljava/lang/reflect/Field; = null

.field private static fPlay:Ljava/lang/reflect/Field; = null

.field private static fPos:Ljava/lang/reflect/Field; = null

.field private static fTitle:Ljava/lang/reflect/Field; = null

.field private static mCurrentOrig:Ljava/lang/reflect/Method; = null

.field private static sInited:Z = false

.field private static sSnap:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static current()Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 32
    :try_start_1
    invoke-static {}, Laurabuyfix/QueueSnap;->init()V

    .line 33
    sget-boolean v1, Laurabuyfix/QueueSnap;->sInited:Z

    if-nez v1, :cond_11

    sget-object v1, Laurabuyfix/QueueSnap;->mCurrentOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_10

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_10
    return-object v0

    .line 34
    :cond_11
    sget-object v1, Laurabuyfix/QueueSnap;->fCt:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1a

    return-object v0

    .line 36
    :cond_1a
    sget-object v2, Laurabuyfix/QueueSnap;->sSnap:Ljava/lang/Object;

    if-eqz v2, :cond_26

    invoke-static {v2, v1}, Laurabuyfix/QueueSnap;->sameTrack(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    sput-object v0, Laurabuyfix/QueueSnap;->sSnap:Ljava/lang/Object;

    .line 37
    :cond_26
    sget-object v2, Laurabuyfix/QueueSnap;->sSnap:Ljava/lang/Object;

    if-nez v2, :cond_33

    .line 38
    sget-object v1, Laurabuyfix/QueueSnap;->mCurrentOrig:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->sSnap:Ljava/lang/Object;

    goto :goto_36

    .line 40
    :cond_33
    invoke-static {v2, v1}, Laurabuyfix/QueueSnap;->updateSnapshotFields(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 42
    :goto_36
    sget-object v0, Laurabuyfix/QueueSnap;->sSnap:Ljava/lang/Object;
    :try_end_38
    .catchall {:try_start_1 .. :try_end_38} :catchall_39

    return-object v0

    .line 44
    :catchall_39
    :try_start_39
    sget-object v1, Laurabuyfix/QueueSnap;->mCurrentOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_41

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_41

    :catchall_41
    :cond_41
    return-object v0
.end method

.method private static eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    if-eq p0, p1, :cond_d

    if-eqz p0, :cond_b

    .line 54
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p0, 0x1

    :goto_e
    return p0
.end method

.method private static init()V
    .registers 4

    .line 16
    sget-boolean v0, Laurabuyfix/QueueSnap;->sInited:Z

    if-eqz v0, :cond_5

    return-void

    .line 18
    :cond_5
    :try_start_5
    const-string v0, "aurabuyfix.PlaybackProbe"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 19
    const-string v1, "cachedTrack"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fCt:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 20
    const-string v1, "posAnchorWallMs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fAnchorWall:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 21
    const-string v1, "currentOriginal"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/QueueSnap;->mCurrentOrig:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 22
    const-string v0, "aurabuyfix.PlaybackProbe$Track"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 23
    const-string v1, "positionMs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fPos:Ljava/lang/reflect/Field;

    const-string v1, "durationMs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fDur:Ljava/lang/reflect/Field;

    const-string v1, "playing"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fPlay:Ljava/lang/reflect/Field;

    .line 24
    const-string v1, "id"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fId:Ljava/lang/reflect/Field;

    const-string v1, "mid"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fMid:Ljava/lang/reflect/Field;

    const-string v1, "key"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fKey:Ljava/lang/reflect/Field;

    .line 25
    const-string v1, "index"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fIdx:Ljava/lang/reflect/Field;

    const-string v1, "count"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/QueueSnap;->fCnt:Ljava/lang/reflect/Field;

    const-string v1, "title"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/QueueSnap;->fTitle:Ljava/lang/reflect/Field;

    .line 26
    sput-boolean v2, Laurabuyfix/QueueSnap;->sInited:Z
    :try_end_7e
    .catchall {:try_start_5 .. :try_end_7e} :catchall_7e

    :catchall_7e
    return-void
.end method

.method private static sameTrack(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    sget-object v0, Laurabuyfix/QueueSnap;->fKey:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Laurabuyfix/QueueSnap;->fKey:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/QueueSnap;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Laurabuyfix/QueueSnap;->fId:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/QueueSnap;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fMid:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Laurabuyfix/QueueSnap;->fMid:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Laurabuyfix/QueueSnap;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fDur:Ljava/lang/reflect/Field;

    .line 50
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    sget-object v2, Laurabuyfix/QueueSnap;->fDur:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sget-object v1, Laurabuyfix/QueueSnap;->fIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    if-ne v0, v1, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fCnt:Ljava/lang/reflect/Field;

    .line 51
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sget-object v1, Laurabuyfix/QueueSnap;->fCnt:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    if-ne v0, v1, :cond_76

    sget-object v0, Laurabuyfix/QueueSnap;->fTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Laurabuyfix/QueueSnap;->fTitle:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/QueueSnap;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_76

    const/4 p0, 0x1

    goto :goto_77

    :cond_76
    const/4 p0, 0x0

    :goto_77
    return p0
.end method

.method private static updateSnapshotFields(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 58
    sget-object v2, Laurabuyfix/QueueSnap;->fPos:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    .line 59
    sget-object v4, Laurabuyfix/QueueSnap;->fPlay:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v4

    .line 60
    sget-object v5, Laurabuyfix/QueueSnap;->fAnchorWall:Ljava/lang/reflect/Field;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    if-eqz v4, :cond_2b

    cmp-long v9, v5, v7

    if-lez v9, :cond_2b

    sub-long/2addr v0, v5

    cmp-long v5, v0, v7

    if-lez v5, :cond_2b

    const-wide/16 v5, 0x3a98

    cmp-long v5, v0, v5

    if-gez v5, :cond_2b

    add-long/2addr v2, v0

    .line 62
    :cond_2b
    sget-object v0, Laurabuyfix/QueueSnap;->fDur:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    cmp-long v5, v0, v7

    if-lez v5, :cond_3a

    cmp-long v5, v2, v0

    if-lez v5, :cond_3a

    move-wide v2, v0

    .line 64
    :cond_3a
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 65
    sget-object v5, Laurabuyfix/QueueSnap;->fPos:Ljava/lang/reflect/Field;

    invoke-virtual {v5, p0, v2, v3}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    sget-object v2, Laurabuyfix/QueueSnap;->fPlay:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 66
    sget-object v2, Laurabuyfix/QueueSnap;->fIdx:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    sget-object v2, Laurabuyfix/QueueSnap;->fCnt:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    sget-object p1, Laurabuyfix/QueueSnap;->fDur:Ljava/lang/reflect/Field;

    invoke-virtual {p1, p0, v0, v1}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    return-void
.end method
