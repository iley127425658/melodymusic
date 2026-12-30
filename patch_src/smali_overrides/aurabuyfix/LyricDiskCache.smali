.class public final Laurabuyfix/LyricDiskCache;
.super Ljava/lang/Object;
.source "LyricDiskCache.java"


# static fields
.field private static final IO:Ljava/util/concurrent/ExecutorService;

.field private static final MAX_BYTES:J = 0x3200000L

.field private static final MAX_FILES:I = 0x7d0

.field private static final NEG:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final NEG_MAX:I = 0x80

.field private static final NEG_TTL:J = 0x927c0L

.field private static final UTF8:Ljava/nio/charset/Charset;

.field private static sDir:Ljava/io/File;

.field private static sLastEnforce:J

.field private static sWritesSinceEnforce:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 24
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricDiskCache;->UTF8:Ljava/nio/charset/Charset;

    .line 30
    new-instance v0, Laurabuyfix/LyricDiskCache$1;

    invoke-direct {v0}, Laurabuyfix/LyricDiskCache$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricDiskCache;->IO:Ljava/util/concurrent/ExecutorService;

    .line 38
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    const-wide/16 v0, 0x0

    .line 40
    sput-wide v0, Laurabuyfix/LyricDiskCache;->sLastEnforce:J

    const/4 v0, 0x0

    .line 41
    sput v0, Laurabuyfix/LyricDiskCache;->sWritesSinceEnforce:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/io/File;
    .registers 1

    .line 23
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/nio/charset/Charset;
    .registers 1

    .line 23
    sget-object v0, Laurabuyfix/LyricDiskCache;->UTF8:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method static synthetic access$200(J)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Laurabuyfix/LyricDiskCache;->maybeEnforce(J)V

    return-void
.end method

.method static synthetic access$300()V
    .registers 0

    .line 23
    invoke-static {}, Laurabuyfix/LyricDiskCache;->enforceLimitsNow()V

    return-void
.end method

.method static synthetic access$400()Ljava/io/File;
    .registers 1

    .line 23
    invoke-static {}, Laurabuyfix/LyricDiskCache;->dir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private static cleanLine(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0xa

    const/16 v1, 0x20

    .line 95
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x9

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static clearAllAsync()V
    .registers 2

    .line 253
    sget-object v0, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_12

    .line 254
    sget-object v0, Laurabuyfix/LyricDiskCache;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/LyricDiskCache$5;

    invoke-direct {v1}, Laurabuyfix/LyricDiskCache$5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_12
    move-exception v1

    .line 253
    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public static clearNeg(Ljava/lang/String;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    .line 290
    :cond_3
    sget-object v0, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_6
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static declared-synchronized dir()Ljava/io/File;
    .registers 4

    const-class v0, Laurabuyfix/LyricDiskCache;

    monitor-enter v0

    .line 46
    :try_start_3
    sget-object v1, Laurabuyfix/LyricDiskCache;->sDir:Ljava/io/File;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_21

    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    .line 47
    :cond_9
    :try_start_9
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_21

    if-nez v1, :cond_12

    .line 48
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 49
    :cond_12
    :try_start_12
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "aura_lyric_cache"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Laurabuyfix/LyricDiskCache;->sDir:Ljava/io/File;
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_21

    .line 50
    monitor-exit v0

    return-object v2

    :catchall_21
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static enforceLimitsAsync()V
    .registers 2

    .line 193
    sget-object v0, Laurabuyfix/LyricDiskCache;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/LyricDiskCache$3;

    invoke-direct {v1}, Laurabuyfix/LyricDiskCache$3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static enforceLimitsNow()V
    .registers 14

    .line 202
    :try_start_0
    invoke-static {}, Laurabuyfix/LyricDiskCache;->dir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_9a

    .line 203
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_9a

    .line 204
    :cond_e
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_15

    return-void

    .line 206
    :cond_15
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 208
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 209
    array-length v4, v0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move v8, v5

    :goto_23
    if-ge v8, v4, :cond_58

    aget-object v9, v0, v8

    .line 210
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 211
    const-string v11, ".tmp"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_44

    .line 212
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    sub-long v10, v2, v10

    const-wide/32 v12, 0x927c0

    cmp-long v10, v10, v12

    if-lez v10, :cond_55

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    goto :goto_55

    .line 215
    :cond_44
    const-string v11, ".txt"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4d

    goto :goto_55

    .line 216
    :cond_4d
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    add-long/2addr v6, v9

    :cond_55
    :goto_55
    add-int/lit8 v8, v8, 0x1

    goto :goto_23

    .line 219
    :cond_58
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x7d0

    if-gt v0, v2, :cond_68

    const-wide/32 v2, 0x3200000

    cmp-long v0, v6, v2

    if-gtz v0, :cond_68

    return-void

    .line 220
    :cond_68
    new-array v0, v5, [Ljava/io/File;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/io/File;

    .line 221
    new-instance v1, Laurabuyfix/LyricDiskCache$4;

    invoke-direct {v1}, Laurabuyfix/LyricDiskCache$4;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 227
    array-length v1, v0

    .line 232
    :goto_79
    array-length v2, v0

    if-ge v5, v2, :cond_9a

    const/16 v2, 0x7a8

    if-gt v1, v2, :cond_87

    const-wide/32 v2, 0x2d00000

    cmp-long v2, v6, v2

    if-lez v2, :cond_9a

    :cond_87
    add-int/lit8 v2, v5, 0x1

    .line 233
    aget-object v3, v0, v5

    .line 234
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 235
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3
    :try_end_93
    .catchall {:try_start_0 .. :try_end_93} :catchall_9a

    if-eqz v3, :cond_98

    add-int/lit8 v1, v1, -0x1

    sub-long/2addr v6, v4

    :cond_98
    move v5, v2

    goto :goto_79

    :catchall_9a
    :cond_9a
    :goto_9a
    return-void
.end method

.method private static fileFor(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 89
    invoke-static {}, Laurabuyfix/LyricDiskCache;->dir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 91
    :cond_8
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->sha256Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".txt"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const/4 v0, 0x0

    if-eqz p0, :cond_be

    .line 116
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_be

    .line 117
    :cond_b
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_be

    .line 118
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_be

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0xa

    cmp-long v2, v2, v4

    if-ltz v2, :cond_be

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x400000

    cmp-long v2, v2, v4

    if-lez v2, :cond_2e

    goto/16 :goto_be

    .line 119
    :cond_2e
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_be

    .line 123
    :try_start_32
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v6, Laurabuyfix/LyricDiskCache;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    const/16 v5, 0x2000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_45
    .catchall {:try_start_32 .. :try_end_45} :catchall_b6

    .line 124
    :try_start_45
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b0

    .line 125
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x1770

    if-le v6, v7, :cond_54

    goto :goto_b0

    :cond_54
    const/16 v6, 0x9

    .line 126
    invoke-virtual {v4, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_61

    .line 127
    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 128
    :cond_61
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_75

    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->cleanLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_6f
    .catchall {:try_start_45 .. :try_end_6f} :catchall_b4

    if-nez p0, :cond_75

    .line 140
    :try_start_71
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_74

    :catchall_74
    return-object v0

    .line 131
    :cond_75
    :try_start_75
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0x200000

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v2, v8

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 132
    new-array v2, v5, [C

    .line 134
    :cond_88
    invoke-virtual {v3, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_9a

    .line 135
    invoke-virtual {p0, v2, v7, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/high16 v5, 0x200000

    if-le v4, v5, :cond_88

    .line 138
    :cond_9a
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9e
    .catchall {:try_start_75 .. :try_end_9e} :catchall_b4

    .line 140
    :try_start_9e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a1

    .line 142
    :catchall_a1
    :try_start_a1
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->isCacheable(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a8

    return-object v0

    .line 143
    :cond_a8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setLastModified(J)Z
    :try_end_af
    .catchall {:try_start_a1 .. :try_end_af} :catchall_be

    return-object p0

    .line 140
    :cond_b0
    :goto_b0
    :try_start_b0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b3

    :catchall_b3
    return-object v0

    :catchall_b4
    move-exception p0

    goto :goto_b8

    :catchall_b6
    move-exception p0

    move-object v3, v0

    :goto_b8
    if-eqz v3, :cond_bd

    :try_start_ba
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_bd
    .catchall {:try_start_ba .. :try_end_bd} :catchall_bd

    .line 141
    :catchall_bd
    :cond_bd
    :try_start_bd
    throw p0
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_be

    :catchall_be
    :cond_be
    :goto_be
    return-object v0
.end method

.method public static isCacheable(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 100
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x18

    if-lt v1, v2, :cond_5b

    const/high16 v2, 0x200000

    if-le v1, v2, :cond_15

    goto :goto_5b

    .line 103
    :cond_15
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3c

    if-ne v2, v3, :cond_1e

    return v0

    :cond_1e
    const/16 v2, 0x320

    if-ge v1, v2, :cond_59

    .line 105
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 106
    const-string v1, "\u65e0\u6b4c\u8bcd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "\u6682\u65e0\u6b4c\u8bcd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "\u6ca1\u6709\u6b4c\u8bcd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "nolyric"

    .line 107
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "no lyric"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    const-string v1, "lyric_not_found"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_59

    :cond_58
    return v0

    :cond_59
    const/4 p0, 0x1

    return p0

    :cond_5b
    :goto_5b
    return v0
.end method

.method public static isNeg(Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 268
    :cond_4
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 269
    sget-object v1, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    monitor-enter v1

    .line 270
    :try_start_b
    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-nez v2, :cond_15

    .line 271
    monitor-exit v1

    return v0

    .line 272
    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x927c0

    cmp-long v2, v3, v5

    if-lez v2, :cond_2a

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    return v0

    .line 273
    :cond_2a
    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catchall_2d
    move-exception p0

    .line 274
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_b .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method public static markNeg(Ljava/lang/String;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    .line 279
    :cond_3
    sget-object v0, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 280
    :try_start_6
    invoke-static {p0}, Laurabuyfix/LyricDiskCache;->normalizeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    :goto_15
    sget-object p0, Laurabuyfix/LyricDiskCache;->NEG:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/16 v2, 0x80

    if-le v1, v2, :cond_34

    .line 282
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 283
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_15

    .line 285
    :cond_34
    monitor-exit v0

    return-void

    :catchall_36
    move-exception p0

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_6 .. :try_end_38} :catchall_36

    throw p0
.end method

.method private static maybeEnforce(J)V
    .registers 7

    .line 185
    sget v0, Laurabuyfix/LyricDiskCache;->sWritesSinceEnforce:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Laurabuyfix/LyricDiskCache;->sWritesSinceEnforce:I

    .line 186
    sget-wide v1, Laurabuyfix/LyricDiskCache;->sLastEnforce:J

    sub-long v1, p0, v1

    const-wide/16 v3, 0x4e20

    cmp-long v1, v1, v3

    if-gez v1, :cond_15

    const/16 v1, 0xc

    if-ge v0, v1, :cond_15

    return-void

    .line 187
    :cond_15
    sput-wide p0, Laurabuyfix/LyricDiskCache;->sLastEnforce:J

    const/4 p0, 0x0

    .line 188
    sput p0, Laurabuyfix/LyricDiskCache;->sWritesSinceEnforce:I

    .line 189
    invoke-static {}, Laurabuyfix/LyricDiskCache;->enforceLimitsNow()V

    return-void
.end method

.method public static normalizeKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    if-nez p0, :cond_5

    .line 54
    const-string p0, ""

    return-object p0

    .line 55
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3f

    .line 56
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_12

    return-object p0

    :cond_12
    const/4 v1, 0x0

    .line 58
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    .line 59
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 60
    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 61
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    array-length v2, p0

    move v4, v1

    :goto_2a
    if-ge v4, v2, :cond_b8

    aget-object v5, p0, v4

    if-eqz v5, :cond_b4

    .line 63
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_38

    goto/16 :goto_b4

    :cond_38
    const/16 v6, 0x3d

    .line 64
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_45

    .line 65
    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_46

    :cond_45
    move-object v6, v5

    :goto_46
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 66
    const-string v7, "timestamp"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "ts"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "time"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "t"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "_"

    .line 67
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "sign"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "sig"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "rand"

    .line 68
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "random"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "r"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    const-string v7, "nocache"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a5

    goto :goto_b4

    .line 71
    :cond_a5
    const-string v6, "?"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_ae

    move-object v6, v0

    :cond_ae
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b4
    :goto_b4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2a

    .line 73
    :cond_b8
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static putAsync(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 151
    invoke-static {p1}, Laurabuyfix/LyricDiskCache;->isCacheable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 152
    :cond_7
    sget-object v0, Laurabuyfix/LyricDiskCache;->IO:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/LyricDiskCache$2;

    invoke-direct {v1, p0, p1}, Laurabuyfix/LyricDiskCache$2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static sha256Hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 78
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 79
    sget-object v1, Laurabuyfix/LyricDiskCache;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 80
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 81
    array-length v2, v0

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_36

    aget-byte v4, v0, v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%02x"

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 82
    :cond_36
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    return-object p0

    .line 84
    :catchall_3b
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static sizeBytes()J
    .registers 10

    const-wide/16 v0, 0x0

    .line 242
    :try_start_2
    invoke-static {}, Laurabuyfix/LyricDiskCache;->dir()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 243
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_32

    .line 244
    :cond_f
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_16

    return-wide v0

    .line 247
    :cond_16
    array-length v3, v2

    const/4 v4, 0x0

    move-wide v5, v0

    :goto_19
    if-ge v4, v3, :cond_31

    aget-object v7, v2, v4

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".txt"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2e

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_2d
    .catchall {:try_start_2 .. :try_end_2d} :catchall_32

    add-long/2addr v5, v7

    :cond_2e
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_31
    return-wide v5

    :catchall_32
    :cond_32
    :goto_32
    return-wide v0
.end method
