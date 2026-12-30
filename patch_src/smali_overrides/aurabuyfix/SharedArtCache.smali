.class public final Laurabuyfix/SharedArtCache;
.super Ljava/lang/Object;
.source "SharedArtCache.java"


# static fields
.field private static final FAIL_COOLDOWN_MS:J = 0x7530L

.field private static final MAIN:Landroid/os/Handler;

.field private static final THROTTLE_MS:J = 0x44cL

.field private static cRc4:Ljava/lang/reflect/Constructor;

.field private static fKb0Bmp:Ljava/lang/reflect/Field;

.field private static fSc4Image:Ljava/lang/reflect/Field;

.field private static mPs5Get:Ljava/lang/reflect/Method;

.field private static mPzPut:Ljava/lang/reflect/Method;

.field private static mUl2X:Ljava/lang/reflect/Method;

.field private static final sFailUntil:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sInFlight:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sInitTried:Z

.field private static final sLastTouch:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static sLoader:Ljava/lang/Object;

.field private static sMemCache:Ljava/lang/Object;

.field private static sMemLock:Ljava/lang/Object;

.field private static sPz:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/SharedArtCache;->MAIN:Landroid/os/Handler;

    .line 26
    new-instance v0, Laurabuyfix/SharedArtCache$1;

    const/16 v1, 0x100

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Laurabuyfix/SharedArtCache$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/SharedArtCache;->sLastTouch:Ljava/util/Map;

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Laurabuyfix/SharedArtCache;->sInFlight:Ljava/util/Set;

    .line 32
    new-instance v0, Laurabuyfix/SharedArtCache$2;

    const/16 v1, 0x40

    invoke-direct {v0, v1, v2, v3}, Laurabuyfix/SharedArtCache$2;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/SharedArtCache;->sFailUntil:Ljava/util/Map;

    const/4 v0, 0x0

    .line 38
    sput-boolean v0, Laurabuyfix/SharedArtCache;->sInitTried:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Set;
    .locals 1

    .line 21
    sget-object v0, Laurabuyfix/SharedArtCache;->sInFlight:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/Map;
    .locals 1

    .line 21
    sget-object v0, Laurabuyfix/SharedArtCache;->sFailUntil:Ljava/util/Map;

    return-object v0
.end method

.method private static declared-synchronized ensureNative()Z
    .locals 10

    const-class v0, Laurabuyfix/SharedArtCache;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-boolean v1, Laurabuyfix/SharedArtCache;->sInitTried:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    sget-object v1, Laurabuyfix/SharedArtCache;->sMemCache:Ljava/lang/Object;

    if-eqz v1, :cond_0

    sget-object v1, Laurabuyfix/SharedArtCache;->mPs5Get:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    sget-object v1, Laurabuyfix/SharedArtCache;->mPzPut:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    monitor-exit v0

    return v2

    .line 54
    :cond_1
    :try_start_1
    sput-boolean v2, Laurabuyfix/SharedArtCache;->sInitTried:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v1, "android.app.ActivityThread"

    .line 56
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "currentApplication"

    new-array v5, v3, [Ljava/lang/Class;

    .line 57
    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 58
    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    if-nez v1, :cond_2

    .line 60
    sput-boolean v3, Laurabuyfix/SharedArtCache;->sInitTried:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 61
    monitor-exit v0

    return v3

    :cond_2
    :try_start_3
    const-string v4, "mg6"

    .line 63
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v6, "ps5"

    .line 64
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "a"

    new-array v8, v2, [Ljava/lang/Class;

    .line 65
    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v3

    invoke-virtual {v4, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    .line 66
    sput-boolean v3, Laurabuyfix/SharedArtCache;->sInitTried:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return v3

    .line 67
    :cond_3
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "d"

    new-array v7, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4

    .line 68
    sput-boolean v3, Laurabuyfix/SharedArtCache;->sInitTried:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return v3

    .line 69
    :cond_4
    :try_start_5
    sput-object v1, Laurabuyfix/SharedArtCache;->sLoader:Ljava/lang/Object;

    .line 70
    sput-object v4, Laurabuyfix/SharedArtCache;->sMemCache:Ljava/lang/Object;

    const-string v1, "c"

    .line 71
    invoke-virtual {v6, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->sMemLock:Ljava/lang/Object;

    const-string v1, "a"

    .line 72
    invoke-virtual {v6, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->sPz:Ljava/lang/Object;

    const-string v1, "b"

    new-array v4, v2, [Ljava/lang/Class;

    const-string v5, "rc4"

    .line 73
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-virtual {v6, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->mPs5Get:Ljava/lang/reflect/Method;

    const-string v1, "rc4"

    .line 74
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v3

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->cRc4:Ljava/lang/reflect/Constructor;

    const-string v1, "pz"

    .line 75
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "f"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Class;

    const-string v6, "rc4"

    .line 76
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v3

    const-string v6, "zx2"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    const-class v6, Ljava/util/Map;

    const/4 v7, 0x2

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x3

    aput-object v6, v5, v7

    .line 75
    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->mPzPut:Ljava/lang/reflect/Method;

    const-string v1, "ul2"

    .line 77
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "x"

    new-array v5, v2, [Ljava/lang/Class;

    const-class v6, Landroid/graphics/Bitmap;

    aput-object v6, v5, v3

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->mUl2X:Ljava/lang/reflect/Method;

    const-string v1, "sc4"

    .line 78
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "a"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->fSc4Image:Ljava/lang/reflect/Field;

    const-string v1, "kb0"

    .line 79
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "a"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SharedArtCache;->fKb0Bmp:Ljava/lang/reflect/Field;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 80
    monitor-exit v0

    return v2

    .line 82
    :catchall_0
    :try_start_6
    sput-boolean v3, Laurabuyfix/SharedArtCache;->sInitTried:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 83
    monitor-exit v0

    return v3

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getNativeBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 92
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Laurabuyfix/SharedArtCache;->ensureNative()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    :try_start_0
    sget-object v1, Laurabuyfix/SharedArtCache;->sMemLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 95
    :try_start_1
    sget-object v2, Laurabuyfix/SharedArtCache;->mPs5Get:Ljava/lang/reflect/Method;

    sget-object v3, Laurabuyfix/SharedArtCache;->sMemCache:Ljava/lang/Object;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/SharedArtCache;->keyObj(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    .line 96
    monitor-exit v1

    return-object v0

    .line 97
    :cond_1
    sget-object v2, Laurabuyfix/SharedArtCache;->fSc4Image:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    .line 98
    monitor-exit v1

    return-object v0

    .line 99
    :cond_2
    sget-object v2, Laurabuyfix/SharedArtCache;->fKb0Bmp:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    if-eqz p0, :cond_3

    .line 100
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_3

    monitor-exit v1

    return-object p0

    .line 101
    :cond_3
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_4
    :goto_0
    return-object v0
.end method

.method public static hasMemory(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    .line 108
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CoverOverlay;->peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 109
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    return v0

    .line 111
    :catchall_0
    :cond_0
    invoke-static {p0}, Laurabuyfix/SharedArtCache;->getNativeBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static keyObj(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    sget-object v0, Laurabuyfix/SharedArtCache;->cRc4:Ljava/lang/reflect/Constructor;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "aura-art-thumbnail:v1:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static onCover(Ljava/lang/String;)V
    .locals 7

    if-eqz p0, :cond_7

    .line 131
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    goto/16 :goto_1

    .line 132
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 133
    sget-object v2, Laurabuyfix/SharedArtCache;->sLastTouch:Ljava/util/Map;

    monitor-enter v2

    .line 134
    :try_start_0
    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_1

    .line 135
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, v0, v3

    const-wide/16 v5, 0x44c

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    monitor-exit v2

    return-void

    .line 136
    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object v3, Laurabuyfix/SharedArtCache;->sFailUntil:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_2

    .line 138
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v0, v3

    if-gez v0, :cond_2

    monitor-exit v2

    return-void

    .line 139
    :cond_2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 141
    :try_start_1
    invoke-static {p0}, Laurabuyfix/CoverOverlay;->peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 142
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_3

    .line 143
    invoke-static {p0, v0}, Laurabuyfix/SharedArtCache;->putNativeBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void

    .line 146
    :cond_3
    invoke-static {p0}, Laurabuyfix/SharedArtCache;->getNativeBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 148
    invoke-static {p0, v0}, Laurabuyfix/CoverOverlay;->putRealShared(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void

    .line 151
    :cond_4
    sget-object v0, Laurabuyfix/SharedArtCache;->sInFlight:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_6

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    .line 152
    :cond_5
    new-instance v0, Laurabuyfix/SharedArtCache$3;

    invoke-direct {v0, p0}, Laurabuyfix/SharedArtCache$3;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x140

    invoke-static {p0, v1, v0}, Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :catchall_0
    :cond_6
    :goto_0
    return-void

    :catchall_1
    move-exception p0

    .line 139
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_7
    :goto_1
    return-void
.end method

.method public static onSong(Ljava/lang/Object;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 172
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/FavLib;->artworkOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 173
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-static {p0}, Laurabuyfix/SharedArtCache;->onCover(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static putNativeBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 7

    if-eqz p1, :cond_3

    .line 115
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Laurabuyfix/SharedArtCache;->ensureNative()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/SharedArtCache;->sMemLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 118
    :try_start_1
    invoke-static {p0}, Laurabuyfix/SharedArtCache;->keyObj(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 119
    sget-object v1, Laurabuyfix/SharedArtCache;->mPs5Get:Ljava/lang/reflect/Method;

    sget-object v2, Laurabuyfix/SharedArtCache;->sMemCache:Ljava/lang/Object;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 120
    monitor-exit v0

    return-void

    .line 121
    :cond_1
    sget-object v1, Laurabuyfix/SharedArtCache;->mUl2X:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 122
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gtz v4, :cond_2

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-long v4, p1

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    .line 124
    :cond_2
    sget-object p1, Laurabuyfix/SharedArtCache;->mPzPut:Ljava/lang/reflect/Method;

    sget-object v4, Laurabuyfix/SharedArtCache;->sPz:Ljava/lang/Object;

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    const/4 p0, 0x1

    aput-object v1, v5, p0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    const/4 v1, 0x2

    aput-object p0, v5, v1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const/4 v1, 0x3

    aput-object p0, v5, v1

    invoke-virtual {p1, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    :goto_0
    return-void
.end method

.method public static warmSongs(Ljava/lang/Object;)V
    .locals 5

    .line 179
    invoke-static {}, Laurabuyfix/TrafficGuard;->allowArtWarm()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_1

    return-void

    .line 180
    :cond_1
    invoke-static {p0}, Laurabuyfix/ArtFx;->noteDataList(Ljava/lang/Object;)V

    .line 181
    check-cast p0, Ljava/util/List;

    .line 182
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 185
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 186
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "nk6"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 187
    :cond_2
    invoke-static {v2}, Laurabuyfix/SharedArtCache;->onSong(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_4
    return-void
.end method
