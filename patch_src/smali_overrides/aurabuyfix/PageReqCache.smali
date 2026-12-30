.class public final Laurabuyfix/PageReqCache;
.super Ljava/lang/Object;
.source "PageReqCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/PageReqCache$Entry;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Laurabuyfix/PageReqCache$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static final INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/FutureTask<",
            "Lorg/json/JSONObject;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final MAX_ENTRIES:I = 0x40

.field private static final NEG_TTL:J = 0x7530L

.field private static final POS_TTL:J = 0x2bf20L

.field private static mTOrig:Ljava/lang/reflect/Method;

.field private static sFpCheckedAt:J

.field private static sLastFingerprint:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 30
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    .line 31
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/PageReqCache;->INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    const-string v0, ""

    sput-object v0, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 34
    sput-wide v0, Laurabuyfix/PageReqCache;->sFpCheckedAt:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/reflect/Method;
    .registers 1

    .line 18
    invoke-static {}, Laurabuyfix/PageReqCache;->origMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;
    .registers 5

    .line 18
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/PageReqCache;->callOrig(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static cacheableEndpoint(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_62

    .line 48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_62

    .line 49
    :cond_a
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 50
    const-string v1, "lyric"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_62

    const-string v1, "user/playlist"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_62

    const-string v1, "likelist"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_62

    const-string v1, "collect"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_31

    goto :goto_62

    .line 51
    :cond_31
    const-string v1, "recommend/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "personalized/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "banner"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "homepage/"

    .line 52
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "personal_fm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "toplist/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_62

    :cond_61
    const/4 v0, 0x1

    :cond_62
    :goto_62
    return v0
.end method

.method private static callOrig(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;
    .registers 5

    if-eqz p0, :cond_24

    if-nez p1, :cond_5

    goto :goto_24

    .line 157
    :cond_5
    :try_start_5
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 158
    instance-of p1, p0, Lorg/json/JSONObject;

    if-eqz p1, :cond_18

    check-cast p0, Lorg/json/JSONObject;

    goto :goto_1d

    :cond_18
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1e

    :goto_1d
    return-object p0

    .line 160
    :catchall_1e
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 155
    :cond_24
    :goto_24
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method public static clearAll()V
    .registers 2

    .line 165
    sget-object v0, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_d

    sget-object v0, Laurabuyfix/PageReqCache;->INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void

    :catchall_d
    move-exception v1

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v1
.end method

.method private static copyOf(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 110
    :cond_4
    :try_start_4
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_e

    return-object v0

    :catchall_e
    return-object p0
.end method

.method private static fingerprint()Ljava/lang/String;
    .registers 7

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 66
    sget-wide v2, Laurabuyfix/PageReqCache;->sFpCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_19

    sget-object v2, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    sget-object v0, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    return-object v0

    .line 67
    :cond_19
    sput-wide v0, Laurabuyfix/PageReqCache;->sFpCheckedAt:J

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 70
    :try_start_21
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_a8

    .line 72
    const-string v3, "aura.settings"

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 73
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_39
    :goto_39
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 74
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 75
    const-string v5, "cookie"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "token"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "uin"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "uid"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "account"

    .line 76
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "login"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "cloudsource"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 77
    :cond_89
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x3d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3b

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_a7
    .catchall {:try_start_21 .. :try_end_a7} :catchall_a8

    goto :goto_39

    .line 82
    :catchall_a8
    :cond_a8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 85
    :try_start_ac
    const-string v2, "SHA-1"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 86
    const-string v3, "UTF-8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    .line 87
    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x10

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_c3
    const/16 v4, 0x8

    if-ge v1, v4, :cond_e1

    .line 88
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%02x"

    aget-byte v6, v2, v1

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_c3

    .line 89
    :cond_e1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_e5
    .catchall {:try_start_ac .. :try_end_e5} :catchall_e6

    goto :goto_ee

    .line 90
    :catchall_e6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 91
    :goto_ee
    sget-object v1, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_101

    sget-object v1, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    invoke-static {}, Laurabuyfix/PageReqCache;->clearAll()V

    .line 92
    :cond_101
    sput-object v0, Laurabuyfix/PageReqCache;->sLastFingerprint:Ljava/lang/String;

    return-object v0
.end method

.method public static getHq4(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;
    .registers 13

    .line 114
    invoke-static {}, Laurabuyfix/PageReqCache;->origMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    .line 115
    invoke-static {p1}, Laurabuyfix/PageReqCache;->cacheableEndpoint(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {v0, p0, p1, p2, p3}, Laurabuyfix/PageReqCache;->callOrig(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 117
    :cond_f
    invoke-static {}, Laurabuyfix/PageReqCache;->fingerprint()Ljava/lang/String;

    move-result-object v0

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Laurabuyfix/PageReqCache;->sortedParams(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 121
    sget-object v3, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter v3

    .line 122
    :try_start_42
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/PageReqCache$Entry;

    if-eqz v4, :cond_66

    .line 124
    iget-boolean v5, v4, Laurabuyfix/PageReqCache$Entry;->neg:Z

    if-eqz v5, :cond_51

    const-wide/16 v5, 0x7530

    goto :goto_54

    :cond_51
    const-wide/32 v5, 0x2bf20

    .line 125
    :goto_54
    iget-wide v7, v4, Laurabuyfix/PageReqCache$Entry;->time:J

    sub-long/2addr v1, v7

    cmp-long v1, v1, v5

    if-gez v1, :cond_63

    iget-object p0, v4, Laurabuyfix/PageReqCache$Entry;->json:Lorg/json/JSONObject;

    invoke-static {p0}, Laurabuyfix/PageReqCache;->copyOf(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    monitor-exit v3

    return-object p0

    .line 126
    :cond_63
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    :cond_66
    monitor-exit v3
    :try_end_67
    .catchall {:try_start_42 .. :try_end_67} :catchall_e1

    .line 130
    new-instance v1, Ljava/util/concurrent/FutureTask;

    new-instance v2, Laurabuyfix/PageReqCache$1;

    invoke-direct {v2, p0, p1, p2, p3}, Laurabuyfix/PageReqCache$1;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-direct {v1, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 135
    sget-object p0, Laurabuyfix/PageReqCache;->INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/FutureTask;

    if-nez p1, :cond_7d

    const/4 p2, 0x1

    goto :goto_7e

    :cond_7d
    const/4 p2, 0x0

    :goto_7e
    if-eqz p2, :cond_81

    move-object p1, v1

    :cond_81
    if-eqz p2, :cond_86

    .line 138
    invoke-virtual {v1}, Ljava/util/concurrent/FutureTask;->run()V

    .line 141
    :cond_86
    :try_start_86
    sget-object p3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x19

    invoke-virtual {p1, v2, v3, p3}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;
    :try_end_90
    .catchall {:try_start_86 .. :try_end_90} :catchall_96

    if-eqz p2, :cond_a0

    .line 142
    :goto_92
    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_a0

    .line 141
    :catchall_96
    :try_start_96
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V
    :try_end_9b
    .catchall {:try_start_96 .. :try_end_9b} :catchall_d8

    if-eqz p2, :cond_a0

    .line 142
    sget-object p0, Laurabuyfix/PageReqCache;->INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    goto :goto_92

    .line 144
    :cond_a0
    :goto_a0
    sget-object p0, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter p0

    .line 145
    :goto_a3
    :try_start_a3
    sget-object p2, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->size()I

    move-result p3

    const/16 v1, 0x40

    if-lt p3, v1, :cond_bf

    .line 146
    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 147
    invoke-virtual {p2, p3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a3

    .line 149
    :cond_bf
    new-instance p3, Laurabuyfix/PageReqCache$Entry;

    invoke-static {p1}, Laurabuyfix/PageReqCache;->copyOf(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p1}, Laurabuyfix/PageReqCache;->isFailure(Lorg/json/JSONObject;)Z

    move-result v4

    invoke-direct {p3, v1, v2, v3, v4}, Laurabuyfix/PageReqCache$Entry;-><init>(Lorg/json/JSONObject;JZ)V

    invoke-virtual {p2, v0, p3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    monitor-exit p0

    return-object p1

    :catchall_d5
    move-exception p1

    monitor-exit p0
    :try_end_d7
    .catchall {:try_start_a3 .. :try_end_d7} :catchall_d5

    throw p1

    :catchall_d8
    move-exception p0

    if-eqz p2, :cond_e0

    .line 142
    sget-object p1, Laurabuyfix/PageReqCache;->INFLIGHT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_e0
    throw p0

    :catchall_e1
    move-exception p0

    .line 128
    :try_start_e2
    monitor-exit v3
    :try_end_e3
    .catchall {:try_start_e2 .. :try_end_e3} :catchall_e1

    throw p0
.end method

.method private static isFailure(Lorg/json/JSONObject;)Z
    .registers 5

    .line 97
    const-string v0, "code"

    const/4 v1, 0x1

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-nez v2, :cond_c

    goto :goto_24

    :cond_c
    const/4 v2, 0x0

    .line 99
    :try_start_d
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    const/16 v3, 0xc8

    .line 100
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_23

    if-eqz p0, :cond_23

    if-lt p0, v3, :cond_22

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_22

    goto :goto_23

    :cond_22
    return v1

    :catchall_23
    :cond_23
    :goto_23
    return v2

    :cond_24
    :goto_24
    return v1
.end method

.method public static onManualRefresh()V
    .registers 2

    .line 164
    sget-object v0, Laurabuyfix/PageReqCache;->CACHE:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static origMethod()Ljava/lang/reflect/Method;
    .registers 5

    .line 39
    sget-object v0, Laurabuyfix/PageReqCache;->mTOrig:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_5

    return-object v0

    .line 41
    :cond_5
    :try_start_5
    const-string v0, "hq4"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "TOrig"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/util/Map;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/PageReqCache;->mTOrig:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_21

    .line 44
    :catchall_21
    sget-object v0, Laurabuyfix/PageReqCache;->mTOrig:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static sortedParams(Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_3c

    .line 56
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3c

    .line 58
    :cond_9
    :try_start_9
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 59
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 60
    :cond_32
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_36
    .catchall {:try_start_9 .. :try_end_36} :catchall_37

    return-object p0

    .line 61
    :catchall_37
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :cond_3c
    :goto_3c
    const-string p0, ""

    return-object p0
.end method
