.class public final Laurabuyfix/StreamHeadProbe;
.super Ljava/lang/Object;
.source "StreamHeadProbe.java"


# static fields
.field private static final BR_MPEG1_L1:[I

.field private static final BR_MPEG1_L2:[I

.field private static final BR_MPEG1_L3:[I

.field private static final BR_MPEG2_L1:[I

.field private static final BR_MPEG2_L23:[I

.field private static final CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final HEAD_BYTES:I = 0x40000

.field private static final INFLIGHT:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "AuraStreamProbe"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 23
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 24
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Laurabuyfix/StreamHeadProbe;->INFLIGHT:Ljava/util/Set;

    const/16 v0, 0xf

    new-array v1, v0, [I

    .line 187
    fill-array-data v1, :array_0

    sput-object v1, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L1:[I

    new-array v1, v0, [I

    .line 188
    fill-array-data v1, :array_1

    sput-object v1, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L2:[I

    new-array v1, v0, [I

    .line 189
    fill-array-data v1, :array_2

    sput-object v1, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L3:[I

    new-array v1, v0, [I

    .line 190
    fill-array-data v1, :array_3

    sput-object v1, Laurabuyfix/StreamHeadProbe;->BR_MPEG2_L1:[I

    new-array v0, v0, [I

    .line 191
    fill-array-data v0, :array_4

    sput-object v0, Laurabuyfix/StreamHeadProbe;->BR_MPEG2_L23:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x20
        0x40
        0x60
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x120
        0x140
        0x160
        0x180
        0x1a0
        0x1c0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x20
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
        0x180
    .end array-data

    :array_2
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
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x20
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0x90
        0xa0
        0xb0
        0xc0
        0xe0
        0x100
    .end array-data

    :array_4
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
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-static {p0}, Laurabuyfix/StreamHeadProbe;->runProbe(Ljava/lang/String;)V

    return-void
.end method

.method private static indexOf([BILjava/lang/String;I)I
    .locals 5

    const/4 v0, -0x1

    :try_start_0
    const-string v1, "ISO-8859-1"

    .line 241
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    array-length v1, p0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    array-length v1, p2

    sub-int/2addr p1, v1

    const/4 v1, 0x0

    .line 243
    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    :goto_0
    if-gt p3, p1, :cond_3

    move v2, v1

    .line 245
    :goto_1
    array-length v3, p2

    if-ge v2, v3, :cond_1

    add-int v3, p3, v2

    .line 246
    aget-byte v3, p0, v3

    aget-byte v4, p2, v2

    if-eq v3, v4, :cond_0

    move v2, v1

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    :goto_2
    if-eqz v2, :cond_2

    return p3

    :cond_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return v0
.end method

.method private static le16([BI)I
    .locals 1

    .line 224
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static le32([BI)J
    .locals 5

    .line 227
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static match([BILjava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-ltz p1, :cond_3

    .line 232
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, p1

    array-length v2, p0

    if-le v1, v2, :cond_0

    goto :goto_1

    :cond_0
    move v1, v0

    .line 233
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    add-int v2, p1, v1

    .line 234
    aget-byte v2, p0, v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static onStreamUri(Landroid/net/Uri;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 32
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "http://"

    .line 33
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {p0}, Laurabuyfix/StreamHeadProbe;->probeAsync(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static parse([BIJ)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    const/16 v1, 0x10

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v1, "fLaC"

    const/4 v2, 0x0

    .line 112
    invoke-static {p0, v2, v1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseFlac([BIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v1, "RIFF"

    .line 113
    invoke-static {p0, v2, v1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "WAVE"

    const/16 v3, 0x8

    invoke-static {p0, v3, v1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseWav([BIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string v1, "OggS"

    .line 114
    invoke-static {p0, v2, v1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseOgg([BIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const-string v1, "ID3"

    .line 115
    invoke-static {p0, v2, v1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p0, p1, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseMp3AfterId3([BIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p1, "ftyp"

    const/4 v1, 0x4

    .line 116
    invoke-static {p0, v1, p1}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string v3, "mp4"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-wide v7, p2

    invoke-static/range {v3 .. v8}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 117
    :cond_5
    invoke-static {p0, v2, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseMp3Frame([BIJ)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_6

    return-object p0

    :catchall_0
    :cond_6
    :goto_0
    return-object v0
.end method

.method private static parseFlac([BIJ)Ljava/lang/String;
    .locals 14

    move-object v0, p0

    const/16 v1, 0x2a

    move v2, p1

    if-ge v2, v1, :cond_0

    const-string v0, "flac"

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-wide/from16 v4, p2

    .line 124
    invoke-static/range {v0 .. v5}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/16 v1, 0x12

    .line 126
    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0xc

    const/16 v2, 0x13

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x4

    or-int/2addr v1, v2

    const/16 v2, 0x14

    aget-byte v2, v0, v2

    and-int/lit16 v3, v2, 0xf0

    ushr-int/lit8 v3, v3, 0x4

    or-int/2addr v1, v3

    shr-int/lit8 v3, v2, 0x1

    and-int/lit8 v3, v3, 0x7

    add-int/lit8 v3, v3, 0x1

    and-int/lit8 v2, v2, 0x1

    shl-int/lit8 v2, v2, 0x4

    const/16 v4, 0x15

    .line 128
    aget-byte v4, v0, v4

    and-int/lit16 v5, v4, 0xff

    ushr-int/lit8 v5, v5, 0x4

    or-int/2addr v2, v5

    add-int/lit8 v2, v2, 0x1

    and-int/lit8 v4, v4, 0xf

    int-to-long v4, v4

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    const/16 v6, 0x16

    .line 130
    invoke-static {p0, v6}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v6

    int-to-long v6, v6

    const/16 v8, 0x18

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    const/16 v6, 0x17

    invoke-static {p0, v6}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v6

    int-to-long v6, v6

    const/16 v9, 0x10

    shl-long/2addr v6, v9

    or-long/2addr v4, v6

    .line 131
    invoke-static {p0, v8}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v6

    int-to-long v6, v6

    const/16 v8, 0x8

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    const/16 v6, 0x19

    invoke-static {p0, v6}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v0

    int-to-long v6, v0

    or-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    const-wide/16 v8, 0x0

    if-lez v1, :cond_1

    cmp-long v0, v4, v8

    if-lez v0, :cond_1

    cmp-long v0, p2, v8

    if-lez v0, :cond_1

    const-wide/16 v10, 0x8

    mul-long v10, v10, p2

    int-to-long v12, v1

    .line 134
    div-long/2addr v4, v12

    div-long/2addr v10, v4

    div-long/2addr v10, v6

    goto :goto_0

    :cond_1
    move-wide v10, v8

    :goto_0
    cmp-long v0, v10, v8

    if-gtz v0, :cond_2

    if-lez v2, :cond_2

    if-lez v1, :cond_2

    int-to-long v4, v2

    int-to-long v8, v1

    mul-long/2addr v4, v8

    int-to-long v8, v3

    mul-long/2addr v4, v8

    .line 136
    div-long v10, v4, v6

    :cond_2
    const-string v0, "flac"

    long-to-int v4, v10

    move v2, v3

    move v3, v4

    move-wide/from16 v4, p2

    .line 137
    invoke-static/range {v0 .. v5}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseMp3AfterId3([BIJ)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x6

    .line 176
    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x15

    const/4 v1, 0x7

    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0x7f

    shl-int/lit8 v2, v2, 0xe

    or-int/2addr v0, v2

    const/16 v2, 0x8

    aget-byte v2, p0, v2

    and-int/lit8 v2, v2, 0x7f

    shl-int/lit8 v1, v2, 0x7

    or-int/2addr v0, v1

    const/16 v1, 0x9

    aget-byte v1, p0, v1

    and-int/lit8 v1, v1, 0x7f

    or-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    const/4 v1, 0x5

    .line 178
    aget-byte v1, p0, v1

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0xa

    :cond_0
    add-int/lit8 p1, p1, -0x4

    const/high16 v1, 0x10000

    add-int/2addr v1, v0

    .line 179
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    .line 180
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    if-gt v0, p1, :cond_2

    .line 181
    invoke-static {p0, v0, p2, p3}, Laurabuyfix/StreamHeadProbe;->parseMp3Frame([BIJ)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "mp3"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-wide v5, p2

    .line 184
    invoke-static/range {v1 .. v6}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseMp3Frame([BIJ)Ljava/lang/String;
    .locals 15

    move-object v0, p0

    add-int/lit8 v1, p1, 0x4

    .line 194
    array-length v2, v0

    const/4 v3, 0x0

    if-le v1, v2, :cond_0

    return-object v3

    .line 195
    :cond_0
    aget-byte v1, v0, p1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    const/4 v2, 0x3

    add-int/lit8 v4, p1, 0x3

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    const/high16 v1, -0x200000

    and-int v4, v0, v1

    if-eq v4, v1, :cond_1

    return-object v3

    :cond_1
    ushr-int/lit8 v1, v0, 0x13

    and-int/2addr v1, v2

    ushr-int/lit8 v4, v0, 0x11

    and-int/2addr v4, v2

    const/4 v5, 0x1

    if-eq v1, v5, :cond_11

    if-nez v4, :cond_2

    goto/16 :goto_4

    :cond_2
    ushr-int/lit8 v6, v0, 0xc

    const/16 v7, 0xf

    and-int/2addr v6, v7

    ushr-int/lit8 v8, v0, 0xa

    and-int/2addr v8, v2

    if-eqz v6, :cond_11

    if-eq v6, v7, :cond_11

    if-ne v8, v2, :cond_3

    goto/16 :goto_4

    :cond_3
    const/4 v3, 0x2

    if-ne v1, v2, :cond_6

    if-ne v4, v2, :cond_4

    .line 205
    sget-object v4, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L1:[I

    aget v4, v4, v6

    goto :goto_0

    :cond_4
    if-ne v4, v3, :cond_5

    sget-object v4, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L2:[I

    aget v4, v4, v6

    goto :goto_0

    :cond_5
    sget-object v4, Laurabuyfix/StreamHeadProbe;->BR_MPEG1_L3:[I

    aget v4, v4, v6

    goto :goto_0

    :cond_6
    if-ne v4, v2, :cond_7

    .line 207
    sget-object v4, Laurabuyfix/StreamHeadProbe;->BR_MPEG2_L1:[I

    aget v4, v4, v6

    goto :goto_0

    :cond_7
    sget-object v4, Laurabuyfix/StreamHeadProbe;->BR_MPEG2_L23:[I

    aget v4, v4, v6

    :goto_0
    move v12, v4

    if-ne v1, v2, :cond_a

    if-nez v8, :cond_8

    const v1, 0xac44

    :goto_1
    move v10, v1

    goto :goto_2

    :cond_8
    if-ne v8, v5, :cond_9

    const v1, 0xbb80

    goto :goto_1

    :cond_9
    const/16 v1, 0x7d00

    goto :goto_1

    :cond_a
    if-ne v1, v3, :cond_d

    if-nez v8, :cond_b

    const/16 v1, 0x5622

    goto :goto_1

    :cond_b
    if-ne v8, v5, :cond_c

    const/16 v1, 0x5dc0

    goto :goto_1

    :cond_c
    const/16 v1, 0x3e80

    goto :goto_1

    :cond_d
    if-nez v8, :cond_e

    const/16 v1, 0x2b11

    goto :goto_1

    :cond_e
    if-ne v8, v5, :cond_f

    const/16 v1, 0x2ee0

    goto :goto_1

    :cond_f
    const/16 v1, 0x1f40

    goto :goto_1

    :goto_2
    ushr-int/lit8 v0, v0, 0x6

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_10

    move v11, v5

    goto :goto_3

    :cond_10
    move v11, v3

    :goto_3
    const-string v9, "mp3"

    move-wide/from16 v13, p2

    .line 213
    invoke-static/range {v9 .. v14}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_11
    :goto_4
    return-object v3
.end method

.method private static parseOgg([BIJ)Ljava/lang/String;
    .locals 9

    const-string v0, "OpusHead"

    const/4 v1, 0x0

    .line 164
    invoke-static {p0, p1, v0, v1}, Laurabuyfix/StreamHeadProbe;->indexOf([BILjava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v2, v0, 0x10

    if-gt v2, p1, :cond_0

    const-string v3, "opus"

    const v4, 0xbb80

    add-int/lit8 v0, v0, 0x9

    .line 165
    invoke-static {p0, v0}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v5

    const/4 v6, 0x0

    move-wide v7, p2

    invoke-static/range {v3 .. v8}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "\u0001vorbis"

    .line 166
    invoke-static {p0, p1, v0, v1}, Laurabuyfix/StreamHeadProbe;->indexOf([BILjava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v1, v0, 0x10

    if-gt v1, p1, :cond_1

    add-int/lit8 p1, v0, 0xb

    .line 168
    invoke-static {p0, p1}, Laurabuyfix/StreamHeadProbe;->u8([BI)I

    move-result v3

    add-int/lit8 v0, v0, 0xc

    .line 169
    invoke-static {p0, v0}, Laurabuyfix/StreamHeadProbe;->le32([BI)J

    move-result-wide p0

    long-to-int v2, p0

    const-string v1, "vorbis"

    const/4 v4, 0x0

    move-wide v5, p2

    .line 170
    invoke-static/range {v1 .. v6}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "ogg"

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-wide v4, p2

    .line 172
    invoke-static/range {v0 .. v5}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseWav([BIJ)Ljava/lang/String;
    .locals 15

    move-object v0, p0

    move/from16 v1, p1

    const/16 v2, 0xc

    :goto_0
    add-int/lit8 v3, v2, 0x8

    const-wide/16 v4, 0x8

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    if-gt v3, v1, :cond_4

    add-int/lit8 v9, v2, 0x4

    .line 145
    invoke-static {p0, v9}, Laurabuyfix/StreamHeadProbe;->le32([BI)J

    move-result-wide v9

    const-string v11, "fmt "

    .line 146
    invoke-static {p0, v2, v11}, Laurabuyfix/StreamHeadProbe;->match([BILjava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    add-int/lit8 v2, v3, 0x10

    if-le v2, v1, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v3, 0x2

    .line 149
    invoke-static {p0, v1}, Laurabuyfix/StreamHeadProbe;->le16([BI)I

    move-result v1

    add-int/lit8 v2, v3, 0x4

    .line 150
    invoke-static {p0, v2}, Laurabuyfix/StreamHeadProbe;->le32([BI)J

    move-result-wide v9

    long-to-int v2, v9

    add-int/lit8 v9, v3, 0x8

    .line 151
    invoke-static {p0, v9}, Laurabuyfix/StreamHeadProbe;->le32([BI)J

    move-result-wide v9

    add-int/lit8 v3, v3, 0xe

    .line 152
    invoke-static {p0, v3}, Laurabuyfix/StreamHeadProbe;->le16([BI)I

    goto :goto_3

    :cond_1
    add-long v11, v9, v4

    const-wide/16 v13, 0x1

    and-long/2addr v9, v13

    cmp-long v3, v9, v13

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-wide v13, v7

    :goto_1
    add-long/2addr v11, v13

    cmp-long v3, v11, v7

    if-gtz v3, :cond_3

    goto :goto_2

    :cond_3
    long-to-int v3, v11

    add-int/2addr v2, v3

    goto :goto_0

    :cond_4
    :goto_2
    move v1, v6

    move v2, v1

    move-wide v9, v7

    :goto_3
    cmp-long v0, v9, v7

    if-lez v0, :cond_5

    mul-long/2addr v9, v4

    const-wide/16 v3, 0x3e8

    .line 159
    div-long/2addr v9, v3

    long-to-int v6, v9

    :cond_5
    const-string v3, "pcm"

    move v4, v2

    move v5, v1

    move-wide/from16 v7, p2

    .line 160
    invoke-static/range {v3 .. v8}, Laurabuyfix/StreamHeadProbe;->summary(Ljava/lang/String;IIIJ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static probe(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 40
    :cond_0
    sget-object v1, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 41
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    return-object v0

    :cond_2
    :try_start_0
    const-string v1, "http://"

    .line 43
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    invoke-static {p0}, Laurabuyfix/StreamHeadProbe;->probeAsync(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-object v0
.end method

.method private static probeAsync(Ljava/lang/String;)V
    .locals 3

    .line 49
    sget-object v0, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Laurabuyfix/StreamHeadProbe;->INFLIGHT:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/StreamHeadProbe$1;

    invoke-direct {v1, p0}, Laurabuyfix/StreamHeadProbe$1;-><init>(Ljava/lang/String;)V

    const-string v2, "aura-stream-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 56
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 58
    :catchall_0
    sget-object v0, Laurabuyfix/StreamHeadProbe;->INFLIGHT:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static recentSummary()Ljava/lang/String;
    .locals 8

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    sget-object v1, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    const/16 v5, 0x8

    if-lt v3, v5, :cond_1

    goto :goto_1

    .line 259
    :cond_1
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 260
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 262
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v6, 0x3f

    .line 263
    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_3

    .line 264
    invoke-virtual {v4, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 265
    :cond_3
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x60

    if-le v6, v7, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u2026"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_4
    const-string v6, "- "

    .line 266
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  <-  "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 268
    :cond_5
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_6

    const-string v0, "\uff08\u6682\u65e0\uff09\n"

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method private static runProbe(Ljava/lang/String;)V
    .locals 9

    const-string v0, ""

    const/4 v1, 0x0

    .line 65
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const/16 v1, 0x1388

    .line 66
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1f40

    .line 67
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 68
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v3, "Range"

    const-string v4, "bytes=0-262143"

    .line 69
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    .line 70
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    const-string v3, "Content-Range"

    .line 73
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    const/16 v4, 0x2f

    .line 75
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    if-lez v4, :cond_0

    add-int/2addr v4, v1

    .line 77
    :try_start_2
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    const-wide/16 v3, -0x1

    :goto_0
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gez v1, :cond_1

    .line 81
    :try_start_3
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 83
    :catchall_1
    :cond_1
    :try_start_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1, v2}, Laurabuyfix/NetMeter;->wrapPlayStream(Ljava/io/InputStream;Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v1

    const/high16 v5, 0x40000

    new-array v6, v5, [B
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_3

    sub-int v8, v5, v7

    .line 88
    :try_start_5
    invoke-virtual {v1, v6, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-gtz v8, :cond_2

    goto :goto_2

    :cond_2
    add-int/2addr v7, v8

    goto :goto_1

    :catchall_2
    move-exception v3

    .line 93
    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 94
    :catchall_3
    :try_start_7
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 93
    :cond_3
    :goto_2
    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 95
    :catchall_4
    :try_start_9
    invoke-static {v6, v7, v3, v4}, Laurabuyfix/StreamHeadProbe;->parse([BIJ)Ljava/lang/String;

    move-result-object v1

    .line 96
    sget-object v3, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_4

    move-object v4, v0

    goto :goto_3

    :cond_4
    move-object v4, v1

    :goto_3
    invoke-virtual {v3, p0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v1, :cond_5

    const-string v3, "AuraStreamProbe"

    .line 97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ProbedStreamHeader("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :cond_5
    if-eqz v2, :cond_6

    .line 101
    :try_start_a
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    goto :goto_4

    :catchall_5
    move-object v1, v2

    .line 99
    :catchall_6
    :try_start_b
    sget-object v2, Laurabuyfix/StreamHeadProbe;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    if-eqz v1, :cond_6

    .line 101
    :try_start_c
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 102
    :catchall_8
    :cond_6
    :goto_4
    sget-object v0, Laurabuyfix/StreamHeadProbe;->INFLIGHT:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private static summary(Ljava/lang/String;IIIJ)Ljava/lang/String;
    .locals 1

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 222
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method
