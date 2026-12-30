.class public final Laurabuyfix/StreamTrialOpt;
.super Ljava/lang/Object;
.source "StreamTrialOpt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/StreamTrialOpt$Verdict;
    }
.end annotation


# static fields
.field private static final MAX_VERDICT:I = 0x100

.field private static final NEUTRAL_TTL:J = 0xea60L

.field private static final PROBING:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final TTL:J = 0xdbba0L

.field private static final VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Laurabuyfix/StreamTrialOpt$Verdict;",
            ">;"
        }
    .end annotation
.end field

.field private static mHeadParse:Ljava/lang/reflect/Method;

.field private static mShortlistOrig:Ljava/lang/reflect/Method;

.field private static sPool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/StreamTrialOpt;->PROBING:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;J)V
    .registers 3

    .line 16
    invoke-static {p0, p1, p2}, Laurabuyfix/StreamTrialOpt;->probeOne(Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 16
    sget-object v0, Laurabuyfix/StreamTrialOpt;->PROBING:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private static callOrig(Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 98
    invoke-static {}, Laurabuyfix/StreamTrialOpt;->origMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 100
    :try_start_6
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_16

    check-cast v0, Ljava/util/List;
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_16

    return-object v0

    :catchall_16
    :cond_16
    if-eqz p0, :cond_19

    goto :goto_1e

    .line 102
    :cond_19
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :goto_1e
    return-object p0
.end method

.method private static extractUrlAndDur(Ljava/lang/Object;)[Ljava/lang/String;
    .registers 10

    .line 106
    const-string v0, "g"

    const-string v1, "h"

    const-string v2, "c"

    const-string v3, "0"

    const-string v4, ""

    if-nez p0, :cond_11

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 109
    :try_start_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_1c

    goto :goto_29

    .line 110
    :catchall_1c
    :try_start_1c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_24
    .catchall {:try_start_1c .. :try_end_24} :catchall_28

    :try_start_24
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_29

    goto :goto_29

    :catchall_28
    move-object v2, v6

    :catchall_29
    :goto_29
    if-eqz v2, :cond_30

    .line 112
    :try_start_2b
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_a1

    goto :goto_31

    :cond_30
    move-object p0, v6

    :goto_31
    if-eqz p0, :cond_a1

    .line 115
    :try_start_33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3c

    goto :goto_49

    .line 116
    :catchall_3c
    :try_start_3c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_48

    :try_start_44
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_49

    goto :goto_49

    :catchall_48
    move-object v1, v6

    .line 118
    :catchall_49
    :goto_49
    :try_start_49
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_51
    .catchall {:try_start_49 .. :try_end_51} :catchall_52

    goto :goto_5f

    .line 119
    :catchall_52
    :try_start_52
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_5a
    .catchall {:try_start_52 .. :try_end_5a} :catchall_5e

    :try_start_5a
    invoke-virtual {v0, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5f

    goto :goto_5f

    :catchall_5e
    move-object v0, v6

    :catchall_5f
    :goto_5f
    if-eqz v1, :cond_65

    .line 121
    :try_start_61
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 122
    :cond_65
    instance-of v1, v6, Ljava/lang/String;

    if-eqz v1, :cond_6c

    check-cast v6, Ljava/lang/String;

    goto :goto_6d

    :cond_6c
    move-object v6, v4

    :goto_6d
    if-eqz v6, :cond_a1

    .line 123
    const-string v1, "http"

    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a1

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_8a

    .line 125
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_8a

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    goto :goto_8b

    :cond_8a
    move-wide v7, v1

    :goto_8b
    cmp-long p0, v7, v1

    if-lez p0, :cond_98

    const-wide/16 v0, 0x2710

    cmp-long p0, v7, v0

    if-gez p0, :cond_98

    const-wide/16 v0, 0x3e8

    mul-long/2addr v7, v0

    .line 127
    :cond_98
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v6, p0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_a0
    .catchall {:try_start_61 .. :try_end_a0} :catchall_a1

    return-object p0

    .line 131
    :catchall_a1
    :cond_a1
    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static looksLikeAudio([BI)Z
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-ge p1, v1, :cond_5

    return v0

    .line 209
    :cond_5
    aget-byte v2, p0, v0

    const/16 v3, 0x66

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne v2, v3, :cond_21

    aget-byte v6, p0, v5

    const/16 v7, 0x4c

    if-ne v6, v7, :cond_21

    aget-byte v6, p0, v4

    const/16 v7, 0x61

    if-ne v6, v7, :cond_21

    const/4 v6, 0x3

    aget-byte v6, p0, v6

    const/16 v7, 0x43

    if-ne v6, v7, :cond_21

    return v5

    :cond_21
    const/16 v6, 0x49

    if-ne v2, v6, :cond_32

    .line 210
    aget-byte v2, p0, v5

    const/16 v6, 0x44

    if-ne v2, v6, :cond_32

    aget-byte v2, p0, v4

    const/16 v4, 0x33

    if-ne v2, v4, :cond_32

    return v5

    :cond_32
    move v2, v0

    :goto_33
    add-int/lit8 v4, p1, -0x2

    const/16 v6, 0x200

    .line 211
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v2, v4, :cond_51

    .line 212
    aget-byte v4, p0, v2

    const/16 v6, 0xff

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_4e

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    const/16 v6, 0xe0

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_4e

    return v5

    :cond_4e
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_51
    const/16 v2, 0xc

    if-lt p1, v2, :cond_6f

    .line 214
    aget-byte p1, p0, v1

    if-ne p1, v3, :cond_6f

    const/4 p1, 0x5

    aget-byte p1, p0, p1

    const/16 v1, 0x74

    if-ne p1, v1, :cond_6f

    const/4 p1, 0x6

    aget-byte p1, p0, p1

    const/16 v1, 0x79

    if-ne p1, v1, :cond_6f

    const/4 p1, 0x7

    aget-byte p0, p0, p1

    const/16 p1, 0x70

    if-ne p0, p1, :cond_6f

    move v0, v5

    :cond_6f
    return v0
.end method

.method private static origMethod()Ljava/lang/reflect/Method;
    .registers 3

    .line 89
    sget-object v0, Laurabuyfix/StreamTrialOpt;->mShortlistOrig:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_5

    return-object v0

    .line 91
    :cond_5
    :try_start_5
    const-string v0, "aurabuyfix.SmartSwapEngine"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "shortlistOrig"

    const-class v2, Ljava/util/List;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/StreamTrialOpt;->mShortlistOrig:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1d

    .line 94
    :catchall_1d
    sget-object v0, Laurabuyfix/StreamTrialOpt;->mShortlistOrig:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static parseLong(Ljava/lang/String;)J
    .registers 3

    .line 85
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-wide v0

    :catchall_5
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static parseMp3Bitrate([BI)I
    .registers 11

    const/16 v0, 0x10

    .line 218
    new-array v1, v0, [I

    fill-array-data v1, :array_4e

    .line 219
    new-array v0, v0, [I

    fill-array-data v0, :array_72

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    add-int/lit8 v4, p1, -0x4

    const/16 v5, 0x800

    .line 220
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_4c

    .line 221
    aget-byte v4, p0, v3

    const/16 v5, 0xff

    and-int/2addr v4, v5

    add-int/lit8 v6, v3, 0x1

    aget-byte v7, p0, v6

    and-int/lit16 v8, v7, 0xff

    add-int/lit8 v3, v3, 0x2

    aget-byte v3, p0, v3

    and-int/2addr v3, v5

    if-ne v4, v5, :cond_4a

    and-int/lit16 v4, v7, 0xe0

    const/16 v5, 0xe0

    if-ne v4, v5, :cond_4a

    shr-int/lit8 v4, v8, 0x3

    const/4 v5, 0x3

    and-int/2addr v4, v5

    const/4 v7, 0x1

    shr-int/2addr v8, v7

    and-int/2addr v8, v5

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    if-ne v8, v7, :cond_4a

    if-ne v4, v5, :cond_42

    .line 225
    aget p0, v1, v3

    return p0

    :cond_42
    const/4 v5, 0x2

    if-eq v4, v5, :cond_47

    if-nez v4, :cond_4a

    .line 226
    :cond_47
    aget p0, v0, v3

    return p0

    :cond_4a
    move v3, v6

    goto :goto_e

    :cond_4c
    return v2

    nop

    :array_4e
    .array-data 4
        0x0
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x140
        0x0
    .end array-data

    :array_72
    .array-data 4
        0x0
        0x8
        0x10
        0x18
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0x90
        0xa0
        0x0
    .end array-data
.end method

.method private static declared-synchronized pool()Ljava/util/concurrent/ExecutorService;
    .registers 3

    const-class v0, Laurabuyfix/StreamTrialOpt;

    monitor-enter v0

    .line 36
    :try_start_3
    sget-object v1, Laurabuyfix/StreamTrialOpt;->sPool:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_13

    .line 37
    new-instance v1, Laurabuyfix/StreamTrialOpt$1;

    invoke-direct {v1}, Laurabuyfix/StreamTrialOpt$1;-><init>()V

    const/4 v2, 0x2

    invoke-static {v2, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Laurabuyfix/StreamTrialOpt;->sPool:Ljava/util/concurrent/ExecutorService;

    .line 45
    :cond_13
    sget-object v1, Laurabuyfix/StreamTrialOpt;->sPool:Ljava/util/concurrent/ExecutorService;
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_17

    monitor-exit v0

    return-object v1

    :catchall_17
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static probeOne(Ljava/lang/String;J)V
    .registers 19

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    const/4 v4, 0x0

    const/4 v0, 0x0

    .line 137
    :try_start_6
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_176

    const/16 v6, 0xbb8

    .line 139
    :try_start_13
    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 140
    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v6, 0x1

    .line 141
    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 142
    const-string v7, "GET"

    invoke-virtual {v5, v7}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 143
    const-string v7, "Range"

    const-string v8, "bytes=0-65535"

    invoke-virtual {v5, v7, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    const/16 v8, 0x194

    const/4 v9, 0x2

    if-eq v7, v8, :cond_16a

    const/16 v8, 0x19a

    if-ne v7, v8, :cond_38

    goto/16 :goto_16a

    :cond_38
    const/16 v8, 0xc8

    if-eq v7, v8, :cond_49

    const/16 v8, 0xce

    if-eq v7, v8, :cond_49

    .line 146
    invoke-static {v1, v4}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_43
    .catchall {:try_start_13 .. :try_end_43} :catchall_177

    if-eqz v5, :cond_48

    .line 193
    :try_start_45
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_48

    :catchall_48
    :cond_48
    return-void

    .line 147
    :cond_49
    :try_start_49
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v7

    .line 149
    const-string v8, "Content-Range"

    invoke-virtual {v5, v8}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_77

    const/16 v12, 0x2f

    .line 150
    invoke-virtual {v8, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-lez v13, :cond_77

    .line 151
    invoke-virtual {v8, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    add-int/2addr v12, v6

    invoke-virtual {v8, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 152
    const-string v12, "*"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_77

    invoke-static {v8}, Laurabuyfix/StreamTrialOpt;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    goto :goto_79

    :cond_77
    const-wide/16 v12, -0x1

    :goto_79
    const-wide/16 v14, 0x0

    cmp-long v8, v12, v14

    if-gtz v8, :cond_83

    .line 154
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v12

    :cond_83
    const/high16 v8, 0x10000

    .line 156
    new-array v10, v8, [B

    .line 158
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11
    :try_end_8b
    .catchall {:try_start_49 .. :try_end_8b} :catchall_177

    move v14, v4

    :goto_8c
    if-ge v14, v8, :cond_9f

    sub-int v15, v8, v14

    .line 161
    :try_start_90
    invoke-virtual {v11, v10, v14, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v15
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_99

    if-gez v15, :cond_97

    goto :goto_9f

    :cond_97
    add-int/2addr v14, v15

    goto :goto_8c

    :catchall_99
    move-exception v0

    move-object v2, v0

    .line 165
    :try_start_9b
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9e

    :catchall_9e
    :try_start_9e
    throw v2
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_177

    :cond_9f
    :goto_9f
    :try_start_9f
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a2

    :catchall_a2
    const/16 v8, 0x80

    if-ge v14, v8, :cond_af

    .line 166
    :try_start_a6
    invoke-static {v1, v4}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_a9
    .catchall {:try_start_a6 .. :try_end_a9} :catchall_177

    if-eqz v5, :cond_ae

    .line 193
    :try_start_ab
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_ae

    :catchall_ae
    :cond_ae
    return-void

    :cond_af
    if-eqz v7, :cond_ce

    .line 167
    :try_start_b1
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "text/html"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ce

    invoke-static {v10, v14}, Laurabuyfix/StreamTrialOpt;->looksLikeAudio([BI)Z

    move-result v7

    if-nez v7, :cond_ce

    .line 168
    invoke-static {v1, v9}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_c8
    .catchall {:try_start_b1 .. :try_end_c8} :catchall_177

    if-eqz v5, :cond_cd

    .line 193
    :try_start_ca
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_cd

    :catchall_cd
    :cond_cd
    return-void

    .line 172
    :cond_ce
    :try_start_ce
    invoke-static {v10, v14}, Laurabuyfix/StreamTrialOpt;->parseMp3Bitrate([BI)I

    move-result v7
    :try_end_d2
    .catchall {:try_start_ce .. :try_end_d2} :catchall_177

    if-gtz v7, :cond_11d

    .line 175
    :try_start_d4
    sget-object v8, Laurabuyfix/StreamTrialOpt;->mHeadParse:Ljava/lang/reflect/Method;

    if-nez v8, :cond_f3

    .line 176
    const-string v8, "aurabuyfix.StreamHeadProbe"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const-string v11, "parse"

    const-class v15, [B

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v15, v4, v9}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v8, v11, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/StreamTrialOpt;->mHeadParse:Ljava/lang/reflect/Method;

    .line 177
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 179
    :cond_f3
    sget-object v4, Laurabuyfix/StreamTrialOpt;->mHeadParse:Ljava/lang/reflect/Method;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v10, v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v4, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 180
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "\\|"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 181
    array-length v4, v0

    if-le v4, v6, :cond_11d

    aget-object v0, v0, v6

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_11c
    .catchall {:try_start_d4 .. :try_end_11c} :catchall_11d

    move v7, v0

    :catchall_11d
    :cond_11d
    const-wide/16 v8, 0x0

    cmp-long v0, v12, v8

    if-lez v0, :cond_12e

    const/16 v4, 0x10

    if-le v7, v4, :cond_12e

    const-wide/16 v8, 0x8

    mul-long/2addr v8, v12

    int-to-long v10, v7

    .line 184
    :try_start_12b
    div-long v10, v8, v10

    goto :goto_130

    :cond_12e
    const-wide/16 v10, -0x1

    :goto_130
    const-wide/32 v7, 0x15f90

    cmp-long v4, v2, v7

    if-lez v4, :cond_161

    const-wide/16 v7, 0x0

    cmp-long v4, v10, v7

    if-lez v4, :cond_150

    long-to-float v4, v10

    long-to-float v7, v2

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    cmpg-float v4, v4, v7

    if-gez v4, :cond_150

    sub-long v7, v2, v10

    const-wide/32 v9, 0xea60

    cmp-long v4, v7, v9

    if-lez v4, :cond_150

    goto :goto_160

    :cond_150
    if-lez v0, :cond_161

    const-wide/32 v7, 0xaae60

    cmp-long v0, v12, v7

    if-gez v0, :cond_161

    const-wide/32 v7, 0x1d4c0

    cmp-long v0, v2, v7

    if-lez v0, :cond_161

    :goto_160
    const/4 v6, 0x2

    .line 189
    :cond_161
    invoke-static {v1, v6}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_164
    .catchall {:try_start_12b .. :try_end_164} :catchall_174

    if-eqz v5, :cond_17e

    .line 193
    :goto_166
    :try_start_166
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_17e

    goto :goto_17e

    :cond_16a
    :goto_16a
    move v0, v9

    .line 145
    :try_start_16b
    invoke-static {v1, v0}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_174

    if-eqz v5, :cond_173

    .line 193
    :try_start_170
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_173
    .catchall {:try_start_170 .. :try_end_173} :catchall_173

    :catchall_173
    :cond_173
    return-void

    :catchall_174
    const/4 v2, 0x0

    goto :goto_178

    :catchall_176
    move-object v5, v0

    :catchall_177
    move v2, v4

    .line 191
    :goto_178
    :try_start_178
    invoke-static {v1, v2}, Laurabuyfix/StreamTrialOpt;->putVerdict(Ljava/lang/String;I)V
    :try_end_17b
    .catchall {:try_start_178 .. :try_end_17b} :catchall_17f

    if-eqz v5, :cond_17e

    goto :goto_166

    :catchall_17e
    :cond_17e
    :goto_17e
    return-void

    :catchall_17f
    move-exception v0

    move-object v1, v0

    if-eqz v5, :cond_186

    .line 193
    :try_start_183
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_186
    .catchall {:try_start_183 .. :try_end_186} :catchall_186

    .line 194
    :catchall_186
    :cond_186
    throw v1
.end method

.method private static putVerdict(Ljava/lang/String;I)V
    .registers 10

    .line 198
    sget-object v0, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x100

    if-le v1, v2, :cond_3d

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 200
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 201
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/StreamTrialOpt$Verdict;

    iget-wide v4, v4, Laurabuyfix/StreamTrialOpt$Verdict;->ts:J

    sub-long v4, v1, v4

    const-wide/32 v6, 0xdbba0

    cmp-long v4, v4, v6

    if-lez v4, :cond_16

    sget-object v4, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 204
    :cond_3d
    sget-object v0, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Laurabuyfix/StreamTrialOpt$Verdict;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Laurabuyfix/StreamTrialOpt$Verdict;-><init>(IJ)V

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static shortlist(Ljava/util/List;)Ljava/util/List;
    .registers 17

    .line 49
    invoke-static/range {p0 .. p0}, Laurabuyfix/StreamTrialOpt;->callOrig(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 51
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_a7

    .line 52
    :cond_e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 53
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 55
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 56
    invoke-static {v7}, Laurabuyfix/StreamTrialOpt;->extractUrlAndDur(Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v8

    .line 57
    aget-object v9, v8, v5

    const/4 v10, 0x1

    .line 58
    aget-object v8, v8, v10

    invoke-static {v8}, Laurabuyfix/StreamTrialOpt;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v8, 0x0

    if-eqz v9, :cond_46

    .line 59
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_46

    sget-object v12, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v12, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Laurabuyfix/StreamTrialOpt$Verdict;

    goto :goto_47

    :cond_46
    move-object v12, v8

    :goto_47
    if-eqz v12, :cond_63

    .line 61
    iget v13, v12, Laurabuyfix/StreamTrialOpt$Verdict;->code:I

    if-nez v13, :cond_51

    const-wide/32 v13, 0xea60

    goto :goto_54

    :cond_51
    const-wide/32 v13, 0xdbba0

    :goto_54
    move v15, v6

    .line 62
    iget-wide v5, v12, Laurabuyfix/StreamTrialOpt$Verdict;->ts:J

    sub-long v5, v2, v5

    cmp-long v5, v5, v13

    if-lez v5, :cond_64

    sget-object v5, Laurabuyfix/StreamTrialOpt;->VERDICTS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    :cond_63
    move v15, v6

    :cond_64
    move-object v8, v12

    :goto_65
    if-eqz v8, :cond_6e

    .line 64
    iget v5, v8, Laurabuyfix/StreamTrialOpt$Verdict;->code:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_6e

    :cond_6c
    move v6, v15

    goto :goto_9c

    .line 65
    :cond_6e
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v8, :cond_6c

    if-eqz v9, :cond_6c

    .line 66
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6c

    const/4 v5, 0x4

    if-ge v15, v5, :cond_6c

    sget-object v5, Laurabuyfix/StreamTrialOpt;->PROBING:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v9, v6}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_86
    .catchall {:try_start_6 .. :try_end_86} :catchall_a7

    if-nez v5, :cond_6c

    add-int/lit8 v6, v15, 0x1

    .line 71
    :try_start_8a
    invoke-static {}, Laurabuyfix/StreamTrialOpt;->pool()Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    new-instance v7, Laurabuyfix/StreamTrialOpt$2;

    invoke-direct {v7, v9, v10, v11}, Laurabuyfix/StreamTrialOpt$2;-><init>(Ljava/lang/String;J)V

    invoke-interface {v5, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_96
    .catchall {:try_start_8a .. :try_end_96} :catchall_97

    goto :goto_9c

    .line 77
    :catchall_97
    :try_start_97
    sget-object v5, Laurabuyfix/StreamTrialOpt;->PROBING:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_9c
    const/4 v5, 0x0

    goto/16 :goto_1d

    .line 80
    :cond_9f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2
    :try_end_a3
    .catchall {:try_start_97 .. :try_end_a3} :catchall_a7

    if-eqz v2, :cond_a6

    goto :goto_a7

    :cond_a6
    move-object v0, v1

    :catchall_a7
    :cond_a7
    :goto_a7
    return-object v0
.end method
