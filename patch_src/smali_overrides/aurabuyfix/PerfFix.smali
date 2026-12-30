.class public final Laurabuyfix/PerfFix;
.super Ljava/lang/Object;
.source "PerfFix.java"


# static fields
.field private static final BUCKETS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_BUCKETS:I = 0x100


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/PerfFix;->LOCK:Ljava/lang/Object;

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/PerfFix;->BUCKETS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowDiagLog(Ljava/lang/String;)Z
    .locals 13

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    .line 19
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v1, 0x1

    :try_start_0
    const-string v2, "fail"

    .line 21
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "Fail"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "error"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "Error"

    .line 22
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "Exception"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "EOF"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v2, v1

    :goto_1
    if-eqz v2, :cond_3

    const-wide/16 v3, 0xfa

    goto :goto_2

    :cond_3
    const-wide/16 v3, 0x4b0

    .line 24
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x28

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/16 v6, 0x20

    .line 27
    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/16 v7, 0xc

    if-le v6, v7, :cond_4

    add-int/2addr v6, v7

    .line 28
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 29
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_5

    const-string p0, "#e"

    goto :goto_3

    :cond_5
    const-string p0, "#n"

    :goto_3
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 31
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 32
    sget-object v2, Laurabuyfix/PerfFix;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 33
    :try_start_1
    sget-object v7, Laurabuyfix/PerfFix;->BUCKETS:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v8

    const/16 v9, 0x100

    if-lt v8, v9, :cond_6

    .line 34
    invoke-interface {v7}, Ljava/util/Map;->clear()V

    .line 36
    :cond_6
    invoke-interface {v7, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [J

    const-wide/16 v9, 0x1

    if-nez v8, :cond_7

    const/4 v3, 0x2

    new-array v3, v3, [J

    aput-wide v5, v3, v0

    aput-wide v9, v3, v1

    .line 39
    invoke-interface {v7, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    monitor-exit v2

    return v1

    .line 42
    :cond_7
    aget-wide v11, v8, v0

    sub-long v11, v5, v11

    cmp-long p0, v11, v3

    if-ltz p0, :cond_8

    .line 43
    aput-wide v5, v8, v0

    .line 44
    aput-wide v9, v8, v1

    .line 45
    monitor-exit v2

    return v1

    .line 47
    :cond_8
    aget-wide v3, v8, v1

    const-wide/16 v5, 0x2

    cmp-long p0, v3, v5

    if-gez p0, :cond_9

    add-long/2addr v3, v9

    .line 48
    aput-wide v3, v8, v1

    .line 49
    monitor-exit v2

    return v1

    .line 51
    :cond_9
    monitor-exit v2

    return v0

    :catchall_0
    move-exception p0

    .line 52
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return v1

    :cond_a
    :goto_4
    return v0
.end method
