.class public final Laurabuyfix/ListenStatTracker;
.super Ljava/lang/Object;
.source "ListenStatTracker.java"


# static fields
.field private static final KEY_CUTOFF:Ljava/lang/String; = "cutoff_ts"

.field private static final SAMPLE_MS:J = 0x3e8L

.field private static final SP_NAME:Ljava/lang/String; = "aura_listen_stat"

.field private static final THRESH:F = 0.4f

.field private static fAa4Album:Ljava/lang/reflect/Field; = null

.field private static fAa4Artist:Ljava/lang/reflect/Field; = null

.field private static fAa4Extras:Ljava/lang/reflect/Field; = null

.field private static fAa4Title:Ljava/lang/reflect/Field; = null

.field private static fCtrlU:Ljava/lang/reflect/Field; = null

.field private static fSvcH0:Ljava/lang/reflect/Field; = null

.field private static fT94A:Ljava/lang/reflect/Field; = null

.field private static fT94D:Ljava/lang/reflect/Field; = null

.field private static mCurT94:Ljava/lang/reflect/Method; = null

.field private static mDur:Ljava/lang/reflect/Method; = null

.field private static mIdx:Ljava/lang/reflect/Method; = null

.field private static mPos:Ljava/lang/reflect/Method; = null

.field private static sAlbum:Ljava/lang/String; = ""

.field private static sAppCtx:Landroid/content/Context; = null

.field private static sArtist:Ljava/lang/String; = ""

.field private static sArtistsJson:Ljava/lang/String; = "[]"

.field private static sArtwork:Ljava/lang/String; = ""

.field private static sDurMs:J = 0x0L

.field private static sHandler:Landroid/os/Handler; = null

.field private static sIdx:J = -0x3e7L

.field private static sLastPos:J = -0x1L

.field private static sLastWallTick:J = 0x0L

.field private static sListenedMs:J = 0x0L

.field private static sMediaId:Ljava/lang/String; = ""

.field private static sMid:Ljava/lang/String; = ""

.field private static sReached:Z = false

.field private static sSongKey:Ljava/lang/String; = ""

.field private static sSource:Ljava/lang/String; = ""

.field private static sStartTs:J = 0x0L

.field private static volatile sStarted:Z = false

.field private static sT94:Ljava/lang/Object; = null

.field private static sTitle:Ljava/lang/String; = ""

.field private static sTrackKey:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 24
    invoke-static {}, Laurabuyfix/ListenStatTracker;->tick()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Throwable;)V
    .registers 1

    .line 24
    invoke-static {p0}, Laurabuyfix/ListenStatTracker;->logErr(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 24
    sget-object v0, Laurabuyfix/ListenStatTracker;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private static beginNew(Ljava/lang/Object;Ljava/lang/String;JJJ)V
    .registers 11

    .line 153
    sput-object p0, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    if-nez p1, :cond_7

    .line 154
    const-string v0, ""

    goto :goto_8

    :cond_7
    move-object v0, p1

    :goto_8
    sput-object v0, Laurabuyfix/ListenStatTracker;->sMediaId:Ljava/lang/String;

    if-eqz p1, :cond_14

    .line 155
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_14

    move-object v0, p1

    goto :goto_2c

    :cond_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Laurabuyfix/ListenStatTracker;->curTitleOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2c
    sput-object v0, Laurabuyfix/ListenStatTracker;->sTrackKey:Ljava/lang/String;

    .line 156
    sput-wide p2, Laurabuyfix/ListenStatTracker;->sIdx:J

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sput-wide p2, Laurabuyfix/ListenStatTracker;->sStartTs:J

    const-wide/16 p2, 0x0

    cmp-long v0, p6, p2

    if-lez v0, :cond_3e

    move-wide v1, p6

    goto :goto_3f

    :cond_3e
    move-wide v1, p2

    .line 158
    :goto_3f
    sput-wide v1, Laurabuyfix/ListenStatTracker;->sDurMs:J

    .line 159
    sput-wide p4, Laurabuyfix/ListenStatTracker;->sLastPos:J

    .line 160
    sput-wide p2, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    cmp-long p2, p4, p2

    if-lez p2, :cond_57

    if-lez v0, :cond_57

    long-to-float p2, p4

    const p3, 0x3ecccccd    # 0.4f

    long-to-float p4, p6

    mul-float/2addr p4, p3

    cmpl-float p2, p2, p4

    if-ltz p2, :cond_57

    const/4 p2, 0x1

    goto :goto_58

    :cond_57
    const/4 p2, 0x0

    .line 161
    :goto_58
    sput-boolean p2, Laurabuyfix/ListenStatTracker;->sReached:Z

    .line 162
    invoke-static {p0, p1}, Laurabuyfix/ListenStatTracker;->readMeta(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static declared-synchronized bindRefs()Z
    .registers 5

    const-class v0, Laurabuyfix/ListenStatTracker;

    monitor-enter v0

    .line 283
    :try_start_3
    sget-object v1, Laurabuyfix/ListenStatTracker;->mCurT94:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    sget-object v1, Laurabuyfix/ListenStatTracker;->fSvcH0:Ljava/lang/reflect/Field;
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_96

    if-eqz v1, :cond_e

    monitor-exit v0

    return v2

    .line 285
    :cond_e
    :try_start_e
    const-string v1, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 286
    const-string v3, "H0"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->fSvcH0:Ljava/lang/reflect/Field;

    .line 287
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 288
    const-string v3, "u"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/ListenStatTracker;->fCtrlU:Ljava/lang/reflect/Field;

    .line 289
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 290
    const-string v1, "y12"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 291
    const-string v3, "K0"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->mPos:Ljava/lang/reflect/Method;

    .line 292
    const-string v3, "getDuration"

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->mDur:Ljava/lang/reflect/Method;

    .line 293
    const-string v3, "n0"

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->mIdx:Ljava/lang/reflect/Method;

    .line 294
    const-string v3, "M0"

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/ListenStatTracker;->mCurT94:Ljava/lang/reflect/Method;

    .line 295
    const-string v1, "t94"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 296
    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->fT94A:Ljava/lang/reflect/Field;

    .line 297
    const-string v3, "d"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/ListenStatTracker;->fT94D:Ljava/lang/reflect/Field;

    .line 298
    const-string v1, "aa4"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 299
    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->fAa4Title:Ljava/lang/reflect/Field;

    .line 300
    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->fAa4Artist:Ljava/lang/reflect/Field;

    .line 301
    const-string v3, "c"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->fAa4Album:Ljava/lang/reflect/Field;

    .line 302
    const-string v3, "I"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/ListenStatTracker;->fAa4Extras:Ljava/lang/reflect/Field;
    :try_end_8d
    .catchall {:try_start_e .. :try_end_8d} :catchall_8f

    .line 303
    monitor-exit v0

    return v2

    :catchall_8f
    move-exception v1

    .line 305
    :try_start_90
    invoke-static {v1}, Laurabuyfix/ListenStatTracker;->logErr(Ljava/lang/Throwable;)V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_96

    .line 306
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :catchall_96
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static curTitleOf(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 265
    const-string v0, ""

    :try_start_2
    sget-object v1, Laurabuyfix/ListenStatTracker;->fT94D:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 266
    sget-object v1, Laurabuyfix/ListenStatTracker;->fAa4Title:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    if-eqz p0, :cond_18

    .line 267
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_18

    :catchall_18
    :cond_18
    return-object v0
.end method

.method public static cutoffTs(Landroid/content/Context;)J
    .registers 7

    .line 62
    const-string v0, "cutoff_ts"

    const-wide/16 v1, 0x0

    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "aura_listen_stat"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 63
    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v5, v3, v1

    if-gtz v5, :cond_26

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 66
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_26
    .catchall {:try_start_4 .. :try_end_26} :catchall_27

    :cond_26
    return-wide v3

    :catchall_27
    return-wide v1
.end method

.method private static flushIfNeeded(Landroid/content/Context;)V
    .registers 5

    .line 167
    sget-object v0, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    if-eqz v0, :cond_1c

    sget-wide v0, Laurabuyfix/ListenStatTracker;->sStartTs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1c

    .line 168
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Laurabuyfix/ListenStatTracker;->sLastWallTick:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3a98

    cmp-long v0, v0, v2

    if-lez v0, :cond_1c

    .line 169
    invoke-static {p0}, Laurabuyfix/ListenStatTracker;->settleCurrent(Landroid/content/Context;)V

    .line 171
    :cond_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/ListenStatTracker;->sLastWallTick:J

    return-void
.end method

.method private static logErr(Ljava/lang/Throwable;)V
    .registers 1

    .line 341
    :try_start_0
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private static readMediaId(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 275
    const-string v0, ""

    :try_start_2
    sget-object v1, Laurabuyfix/ListenStatTracker;->fT94A:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 276
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_e

    :catchall_e
    :cond_e
    return-object v0
.end method

.method private static readMeta(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 10

    .line 199
    const-string v0, ""

    sput-object v0, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    sput-object v0, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    sput-object v0, Laurabuyfix/ListenStatTracker;->sAlbum:Ljava/lang/String;

    sput-object v0, Laurabuyfix/ListenStatTracker;->sArtwork:Ljava/lang/String;

    sput-object v0, Laurabuyfix/ListenStatTracker;->sMid:Ljava/lang/String;

    .line 200
    const-string v1, "local"

    sput-object v1, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    .line 202
    :try_start_10
    sget-object v2, Laurabuyfix/ListenStatTracker;->fT94D:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_ca

    .line 204
    sget-object v3, Laurabuyfix/ListenStatTracker;->fAa4Title:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 205
    sget-object v4, Laurabuyfix/ListenStatTracker;->fAa4Artist:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 206
    sget-object v5, Laurabuyfix/ListenStatTracker;->fAa4Album:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v3, :cond_35

    .line 207
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_36

    :cond_35
    move-object v3, v0

    :goto_36
    sput-object v3, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    if-eqz v4, :cond_43

    .line 208
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_44

    :cond_43
    move-object v3, v0

    :goto_44
    sput-object v3, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    if-eqz v5, :cond_51

    .line 209
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    goto :goto_52

    :cond_51
    move-object v3, v0

    :goto_52
    sput-object v3, Laurabuyfix/ListenStatTracker;->sAlbum:Ljava/lang/String;

    .line 211
    sget-object v3, Laurabuyfix/ListenStatTracker;->fAa4Extras:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 212
    instance-of v3, v2, Landroid/os/Bundle;

    if-eqz v3, :cond_ca

    .line 213
    move-object v3, v2

    check-cast v3, Landroid/os/Bundle;

    const-string v4, "artists"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b2

    .line 214
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, "["

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b2

    .line 215
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 216
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    .line 217
    :goto_80
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_a6

    .line 218
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 219
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_95

    goto :goto_a3

    .line 220
    :cond_95
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_a0

    const-string v7, " / "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    :cond_a0
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_a3
    add-int/lit8 v5, v5, 0x1

    goto :goto_80

    .line 223
    :cond_a6
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_b2

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    .line 225
    :cond_b2
    check-cast v2, Landroid/os/Bundle;

    const-string v3, "albumRemoteId"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_ca

    .line 226
    sget-object v3, Laurabuyfix/ListenStatTracker;->sAlbum:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_ca

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Laurabuyfix/ListenStatTracker;->sAlbum:Ljava/lang/String;
    :try_end_ca
    .catchall {:try_start_10 .. :try_end_ca} :catchall_ca

    :catchall_ca
    :cond_ca
    if-nez p1, :cond_cd

    move-object p1, v0

    .line 234
    :cond_cd
    const-string v0, "cloud:qq:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_df

    const-string v0, "qq"

    sput-object v0, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    goto :goto_12f

    .line 235
    :cond_df
    const-string v0, "cloud:kugou:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v2, 0xc

    if-eqz v0, :cond_f1

    const-string v0, "kugou"

    sput-object v0, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    goto :goto_12f

    .line 236
    :cond_f1
    const-string v0, "cloud:netease:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "netease"

    if-eqz v0, :cond_103

    sput-object v3, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    goto :goto_12f

    .line 237
    :cond_103
    const-string v0, "cloud:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x6

    if-eqz v0, :cond_122

    .line 238
    sput-object v3, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    .line 239
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    .line 240
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_12f

    if-ge v1, v2, :cond_12f

    add-int/lit8 v1, v1, 0x1

    .line 241
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    goto :goto_12f

    .line 242
    :cond_122
    const-string v0, "local:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12f

    sput-object v1, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 243
    :cond_12f
    :goto_12f
    sput-object p1, Laurabuyfix/ListenStatTracker;->sMid:Ljava/lang/String;

    .line 244
    sget-object p1, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_13d

    const-string p1, "\u672a\u77e5\u6b4c\u66f2"

    sput-object p1, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    .line 246
    :cond_13d
    sget-object p1, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    sget-object v0, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    invoke-static {p1, v0}, Laurabuyfix/StatDedupe;->songKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Laurabuyfix/ListenStatTracker;->sSongKey:Ljava/lang/String;

    .line 247
    sget-object p1, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    invoke-static {p1}, Laurabuyfix/StatDedupe;->splitArtists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 248
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 249
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_156
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_166

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_156

    .line 250
    :cond_166
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Laurabuyfix/ListenStatTracker;->sArtistsJson:Ljava/lang/String;

    .line 254
    :try_start_16c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "d"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_17a
    .catchall {:try_start_16c .. :try_end_17a} :catchall_192

    .line 256
    :try_start_17a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "m"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_188
    .catchall {:try_start_17a .. :try_end_188} :catchall_189

    goto :goto_18a

    :catchall_189
    const/4 p0, 0x0

    :goto_18a
    if-eqz p0, :cond_192

    .line 257
    :try_start_18c
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/ListenStatTracker;->sArtwork:Ljava/lang/String;
    :try_end_192
    .catchall {:try_start_18c .. :try_end_192} :catchall_192

    :catchall_192
    :cond_192
    return-void
.end method

.method private static settleCurrent(Landroid/content/Context;)V
    .registers 25

    move-object/from16 v0, p0

    const-string v14, "SETTLE keep="

    const-string v1, "DROP dur="

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/4 v15, 0x0

    .line 178
    :try_start_b
    sget-boolean v2, Laurabuyfix/ListenStatTracker;->sReached:Z

    if-eqz v2, :cond_1f

    sget-wide v2, Laurabuyfix/ListenStatTracker;->sDurMs:J
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_c2

    cmp-long v4, v2, v17

    if-lez v4, :cond_1f

    const-wide/32 v4, 0x5265c00

    cmp-long v2, v2, v4

    if-gez v2, :cond_1f

    const/4 v2, 0x1

    move v12, v2

    goto :goto_20

    :cond_1f
    move v12, v15

    .line 179
    :goto_20
    const-string v13, " title="

    if-eqz v12, :cond_99

    .line 180
    :try_start_24
    sget-wide v1, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    cmp-long v3, v1, v17

    if-gtz v3, :cond_32

    .line 181
    sget-wide v1, Laurabuyfix/ListenStatTracker;->sDurMs:J

    const-wide/16 v3, 0x7530

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :cond_32
    move-wide/from16 v19, v1

    .line 182
    sget-wide v2, Laurabuyfix/ListenStatTracker;->sStartTs:J

    sget-object v4, Laurabuyfix/ListenStatTracker;->sSongKey:Ljava/lang/String;

    sget-object v5, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    sget-object v6, Laurabuyfix/ListenStatTracker;->sArtist:Ljava/lang/String;

    sget-object v7, Laurabuyfix/ListenStatTracker;->sArtistsJson:Ljava/lang/String;

    sget-object v8, Laurabuyfix/ListenStatTracker;->sAlbum:Ljava/lang/String;

    sget-object v9, Laurabuyfix/ListenStatTracker;->sSource:Ljava/lang/String;

    sget-object v10, Laurabuyfix/ListenStatTracker;->sMid:Ljava/lang/String;

    sget-object v11, Laurabuyfix/ListenStatTracker;->sArtwork:Ljava/lang/String;

    sget-wide v21, Laurabuyfix/ListenStatTracker;->sDurMs:J
    :try_end_48
    .catchall {:try_start_24 .. :try_end_48} :catchall_c2

    move-object/from16 v1, p0

    move v0, v12

    move-object/from16 v23, v13

    move-wide/from16 v12, v21

    move/from16 v21, v0

    move-object v0, v14

    move-wide/from16 v14, v19

    :try_start_54
    invoke-static/range {v1 .. v15}, Laurabuyfix/ListenStatStore;->insertEvent(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)Z

    move-result v1

    .line 184
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v15, v21

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " ok="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-object/from16 v0, v23

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " sec="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0x3e8

    div-long v3, v19, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v3, Laurabuyfix/ListenStatTracker;->sDurMs:J

    div-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8f
    .catchall {:try_start_54 .. :try_end_8f} :catchall_96

    move-object/from16 v2, p0

    const/4 v3, 0x0

    :try_start_92
    invoke-static {v2, v0, v3}, Laurabuyfix/ListenStatTracker;->writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_c7

    :catchall_96
    move-exception v0

    const/4 v3, 0x0

    goto :goto_c4

    :cond_99
    move-object v2, v0

    move-object v0, v13

    move v3, v15

    .line 187
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v5, Laurabuyfix/ListenStatTracker;->sDurMs:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " reached="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Laurabuyfix/ListenStatTracker;->sReached:Z

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v3}, Laurabuyfix/ListenStatTracker;->writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_bf
    .catchall {:try_start_92 .. :try_end_bf} :catchall_c0

    goto :goto_c7

    :catchall_c0
    move-exception v0

    goto :goto_c4

    :catchall_c2
    move-exception v0

    move v3, v15

    .line 190
    :goto_c4
    :try_start_c4
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->logErr(Ljava/lang/Throwable;)V
    :try_end_c7
    .catchall {:try_start_c4 .. :try_end_c7} :catchall_ce

    .line 192
    :goto_c7
    sput-object v16, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    .line 193
    sput-boolean v3, Laurabuyfix/ListenStatTracker;->sReached:Z

    .line 194
    sput-wide v17, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    return-void

    :catchall_ce
    move-exception v0

    move-object v1, v0

    .line 192
    sput-object v16, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    .line 193
    sput-boolean v3, Laurabuyfix/ListenStatTracker;->sReached:Z

    .line 194
    sput-wide v17, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    .line 195
    throw v1
.end method

.method public static declared-synchronized start(Landroid/content/Context;)V
    .registers 3

    const-class v0, Laurabuyfix/ListenStatTracker;

    monitor-enter v0

    if-nez p0, :cond_7

    .line 75
    monitor-exit v0

    return-void

    .line 76
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Laurabuyfix/ListenStatTracker;->sAppCtx:Landroid/content/Context;

    .line 77
    invoke-static {p0}, Laurabuyfix/ListenStatTracker;->cutoffTs(Landroid/content/Context;)J

    .line 78
    sget-boolean p0, Laurabuyfix/ListenStatTracker;->sStarted:Z
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_2e

    if-eqz p0, :cond_16

    monitor-exit v0

    return-void

    :cond_16
    const/4 p0, 0x1

    .line 79
    :try_start_17
    sput-boolean p0, Laurabuyfix/ListenStatTracker;->sStarted:Z

    .line 80
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Laurabuyfix/ListenStatTracker;->sHandler:Landroid/os/Handler;

    .line 81
    new-instance v1, Laurabuyfix/ListenStatTracker$1;

    invoke-direct {v1}, Laurabuyfix/ListenStatTracker$1;-><init>()V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2c
    .catchall {:try_start_17 .. :try_end_2c} :catchall_2e

    .line 92
    monitor-exit v0

    return-void

    :catchall_2e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static tick()V
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 95
    sget-object v0, Laurabuyfix/ListenStatTracker;->sAppCtx:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    .line 97
    :cond_5
    invoke-static {}, Laurabuyfix/ListenStatTracker;->bindRefs()Z

    move-result v1

    if-nez v1, :cond_c

    return-void

    .line 99
    :cond_c
    sget-object v1, Laurabuyfix/ListenStatTracker;->fSvcH0:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_19

    .line 101
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->flushIfNeeded(Landroid/content/Context;)V

    return-void

    .line 104
    :cond_19
    sget-object v3, Laurabuyfix/ListenStatTracker;->fCtrlU:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_25

    .line 106
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->flushIfNeeded(Landroid/content/Context;)V

    return-void

    .line 109
    :cond_25
    sget-object v3, Laurabuyfix/ListenStatTracker;->mPos:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    .line 110
    sget-object v3, Laurabuyfix/ListenStatTracker;->mDur:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .line 111
    sget-object v3, Laurabuyfix/ListenStatTracker;->mIdx:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    int-to-long v14, v3

    .line 112
    sget-object v3, Laurabuyfix/ListenStatTracker;->mCurT94:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1ae

    const-wide/16 v1, 0x0

    cmp-long v3, v12, v1

    if-lez v3, :cond_1ae

    cmp-long v5, v8, v1

    if-gez v5, :cond_5e

    goto/16 :goto_1ae

    .line 117
    :cond_5e
    invoke-static {v4}, Laurabuyfix/ListenStatTracker;->readMediaId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_6c

    .line 118
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6c

    move-object v5, v10

    goto :goto_84

    :cond_6c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Laurabuyfix/ListenStatTracker;->curTitleOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 120
    :goto_84
    sget-object v6, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    const/4 v7, 0x1

    const/4 v11, 0x0

    if-eqz v6, :cond_9a

    sget-object v6, Laurabuyfix/ListenStatTracker;->sTrackKey:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_98

    sget-wide v5, Laurabuyfix/ListenStatTracker;->sIdx:J

    cmp-long v5, v14, v5

    if-eqz v5, :cond_9a

    :cond_98
    move v5, v7

    goto :goto_9b

    :cond_9a
    move v5, v11

    .line 121
    :goto_9b
    sget-object v6, Laurabuyfix/ListenStatTracker;->sT94:Ljava/lang/Object;

    if-eqz v6, :cond_175

    if-eqz v5, :cond_a3

    goto/16 :goto_175

    .line 129
    :cond_a3
    sget-wide v5, Laurabuyfix/ListenStatTracker;->sDurMs:J

    cmp-long v16, v5, v1

    if-lez v16, :cond_e9

    sget-wide v1, Laurabuyfix/ListenStatTracker;->sLastPos:J

    long-to-float v1, v1

    long-to-float v2, v5

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v5

    const v5, 0x466a6000    # 15000.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e9

    sget-wide v1, Laurabuyfix/ListenStatTracker;->sLastPos:J

    const-wide/16 v5, 0x1388

    sub-long/2addr v1, v5

    cmp-long v1, v8, v1

    if-gez v1, :cond_e9

    const-wide/16 v1, 0x1770

    cmp-long v1, v8, v1

    if-gez v1, :cond_e9

    .line 130
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->settleCurrent(Landroid/content/Context;)V

    move-object v5, v10

    move-wide v6, v14

    move v1, v11

    move-wide v10, v12

    .line 131
    invoke-static/range {v4 .. v11}, Laurabuyfix/ListenStatTracker;->beginNew(Ljava/lang/Object;Ljava/lang/String;JJJ)V

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "LOOP_RESTART title="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Laurabuyfix/ListenStatTracker;->writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void

    .line 136
    :cond_e9
    sget-wide v1, Laurabuyfix/ListenStatTracker;->sLastPos:J

    sub-long v4, v8, v1

    cmp-long v1, v8, v1

    const-wide/16 v10, 0x3e8

    if-ltz v1, :cond_111

    sub-long v1, v4, v10

    .line 137
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v14, 0x5dc

    cmp-long v1, v1, v14

    if-lez v1, :cond_100

    goto :goto_111

    :cond_100
    const-wide/16 v1, 0x0

    cmp-long v6, v4, v1

    if-lez v6, :cond_111

    const-wide/16 v1, 0xbb8

    cmp-long v1, v4, v1

    if-gez v1, :cond_111

    .line 139
    sget-wide v1, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    add-long/2addr v1, v4

    sput-wide v1, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    .line 141
    :cond_111
    :goto_111
    sput-wide v8, Laurabuyfix/ListenStatTracker;->sLastPos:J

    if-lez v3, :cond_117

    .line 142
    sput-wide v12, Laurabuyfix/ListenStatTracker;->sDurMs:J

    .line 143
    :cond_117
    sget-wide v1, Laurabuyfix/ListenStatTracker;->sDurMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_12d

    long-to-double v3, v8

    const-wide v5, 0x3fd99999a0000000L    # 0.4000000059604645

    long-to-double v1, v1

    mul-double/2addr v1, v5

    cmpl-double v1, v3, v1

    if-ltz v1, :cond_12d

    .line 144
    sput-boolean v7, Laurabuyfix/ListenStatTracker;->sReached:Z

    .line 146
    :cond_12d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    div-long/2addr v1, v10

    const-wide/16 v3, 0x1e

    rem-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_174

    .line 147
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PLAYING title="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " pos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Laurabuyfix/ListenStatTracker;->sDurMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " listenedMs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Laurabuyfix/ListenStatTracker;->sListenedMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " reached="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Laurabuyfix/ListenStatTracker;->sReached:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v7}, Laurabuyfix/ListenStatTracker;->writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_174
    return-void

    :cond_175
    :goto_175
    move v1, v11

    if-eqz v6, :cond_17b

    .line 122
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->settleCurrent(Landroid/content/Context;)V

    :cond_17b
    move-object v5, v10

    move-wide v6, v14

    move-object v2, v10

    move-wide v10, v12

    .line 123
    invoke-static/range {v4 .. v11}, Laurabuyfix/ListenStatTracker;->beginNew(Ljava/lang/Object;Ljava/lang/String;JJJ)V

    .line 124
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "START idx="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " title="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Laurabuyfix/ListenStatTracker;->sTitle:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " dur="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " mediaId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Laurabuyfix/ListenStatTracker;->writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void

    .line 114
    :cond_1ae
    :goto_1ae
    invoke-static {v0}, Laurabuyfix/ListenStatTracker;->flushIfNeeded(Landroid/content/Context;)V

    return-void
.end method

.method private static writeDebug(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 13

    .line 311
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "aura_listen_stat_debug.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 313
    :try_start_b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 314
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_c0

    const-string v2, "\n"

    const-string v3, "UTF-8"

    const-string v4, "PLAYING "

    const/4 v5, 0x0

    if-eqz v1, :cond_72

    :try_start_1d
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/32 v8, 0x10000

    cmp-long v1, v6, v8

    if-gez v1, :cond_72

    .line 315
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 316
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v6, v6

    new-array v7, v6, [B

    move v8, v5

    :goto_35
    if-ge v8, v6, :cond_41

    sub-int v9, v6, v8

    .line 318
    invoke-virtual {v1, v7, v8, v9}, Ljava/io/FileInputStream;->read([BII)I

    move-result v9

    if-lez v9, :cond_41

    add-int/2addr v8, v9

    goto :goto_35

    .line 319
    :cond_41
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 320
    new-instance v1, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v1, v7, v5, v8, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 321
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 322
    array-length v6, v1

    add-int/lit8 v6, v6, -0x50

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 323
    :goto_58
    array-length v7, v1

    if-ge v6, v7, :cond_75

    if-eqz p2, :cond_65

    .line 324
    aget-object v7, v1, v6

    invoke-virtual {v7, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6f

    .line 325
    :cond_65
    aget-object v7, v1, v6

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0xa

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6f
    add-int/lit8 v6, v6, 0x1

    goto :goto_58

    .line 328
    :cond_72
    invoke-virtual {v0}, Ljava/io/File;->length()J

    .line 331
    :cond_75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_7d

    goto :goto_7f

    :cond_7d
    const-string v4, ""

    :goto_7f
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v4, "MM-dd HH:mm:ss"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p2, v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 332
    invoke-virtual {p2, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 333
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 335
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 336
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_c0
    .catchall {:try_start_1d .. :try_end_c0} :catchall_c0

    :catchall_c0
    return-void
.end method
