.class public final Laurabuyfix/AudioTagWriter;
.super Ljava/lang/Object;
.source "AudioTagWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AudioTagWriter$FlacBlock;
    }
.end annotation


# static fields
.field private static final ISO1:Ljava/nio/charset/Charset;

.field private static final UTF8:Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    .line 19
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static apicFrame([BI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 198
    array-length v0, p0

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v0, v1, :cond_0

    aget-byte v0, p0, v3

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x89

    if-ne v0, v1, :cond_0

    aget-byte v0, p0, v2

    const/16 v1, 0x50

    if-ne v0, v1, :cond_0

    .line 199
    const-string v0, "image/png"

    goto :goto_0

    :cond_0
    const-string v0, "image/jpeg"

    .line 200
    :goto_0
    sget-object v1, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 201
    array-length v1, v0

    add-int/lit8 v1, v1, 0x4

    new-array v4, v1, [B

    .line 202
    aput-byte v3, v4, v3

    .line 203
    array-length v5, v0

    invoke-static {v0, v3, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 204
    array-length v5, v0

    add-int/2addr v5, v2

    aput-byte v3, v4, v5

    .line 205
    array-length v2, v0

    add-int/lit8 v2, v2, 0x2

    const/4 v5, 0x3

    aput-byte v5, v4, v2

    .line 206
    array-length v0, v0

    add-int/2addr v0, v5

    aput-byte v3, v4, v0

    .line 207
    array-length v0, p0

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 208
    invoke-static {v4, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 209
    array-length v2, p0

    invoke-static {p0, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    const-string p0, "APIC"

    invoke-static {p0, v0, p1}, Laurabuyfix/AudioTagWriter;->frame(Ljava/lang/String;[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static detectCodec([BI)Ljava/lang/String;
    .locals 10

    .line 24
    array-length v0, p0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x43

    const/16 v1, 0x66

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x4

    if-lt p1, v6, :cond_0

    .line 25
    aget-byte v7, p0, v5

    if-ne v7, v1, :cond_0

    aget-byte v7, p0, v3

    const/16 v8, 0x4c

    if-ne v7, v8, :cond_0

    aget-byte v7, p0, v4

    const/16 v8, 0x61

    if-ne v7, v8, :cond_0

    aget-byte v7, p0, v2

    if-ne v7, v0, :cond_0

    const-string p0, "flac"

    return-object p0

    .line 26
    :cond_0
    const-string v7, "mp3"

    if-lt p1, v2, :cond_1

    aget-byte v8, p0, v5

    const/16 v9, 0x49

    if-ne v8, v9, :cond_1

    aget-byte v8, p0, v3

    const/16 v9, 0x44

    if-ne v8, v9, :cond_1

    aget-byte v8, p0, v4

    const/16 v9, 0x33

    if-ne v8, v9, :cond_1

    return-object v7

    :cond_1
    if-lt p1, v4, :cond_2

    .line 27
    aget-byte v8, p0, v5

    const/16 v9, 0xff

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_2

    aget-byte v8, p0, v3

    const/16 v9, 0xe0

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_2

    return-object v7

    :cond_2
    if-lt p1, v6, :cond_3

    .line 28
    aget-byte v7, p0, v5

    const/16 v8, 0x4f

    if-ne v7, v8, :cond_3

    aget-byte v7, p0, v3

    const/16 v8, 0x67

    if-ne v7, v8, :cond_3

    aget-byte v7, p0, v4

    if-ne v7, v8, :cond_3

    aget-byte v7, p0, v2

    const/16 v8, 0x53

    if-ne v7, v8, :cond_3

    const-string p0, "ogg"

    return-object p0

    :cond_3
    const/16 v7, 0x8

    if-lt p1, v7, :cond_4

    .line 29
    aget-byte v7, p0, v6

    if-ne v7, v1, :cond_4

    const/4 v1, 0x5

    aget-byte v1, p0, v1

    const/16 v7, 0x74

    if-ne v1, v7, :cond_4

    const/4 v1, 0x6

    aget-byte v1, p0, v1

    const/16 v7, 0x79

    if-ne v1, v7, :cond_4

    const/4 v1, 0x7

    aget-byte v1, p0, v1

    const/16 v7, 0x70

    if-ne v1, v7, :cond_4

    const-string p0, "m4a"

    return-object p0

    :cond_4
    if-lt p1, v6, :cond_5

    .line 30
    aget-byte p1, p0, v5

    const/16 v1, 0x4d

    if-ne p1, v1, :cond_5

    aget-byte p1, p0, v3

    const/16 v1, 0x41

    if-ne p1, v1, :cond_5

    aget-byte p1, p0, v4

    if-ne p1, v0, :cond_5

    aget-byte p0, p0, v2

    const/16 p1, 0x20

    if-ne p0, p1, :cond_5

    const-string p0, "ape"

    return-object p0

    .line 31
    :cond_5
    const-string p0, ""

    return-object p0
.end method

.method private static flacPictureBody([B)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 375
    array-length v0, p0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x89

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    aget-byte v0, p0, v0

    const/16 v1, 0x50

    if-ne v0, v1, :cond_0

    .line 376
    const-string v0, "image/png"

    goto :goto_0

    :cond_0
    const-string v0, "image/jpeg"

    :goto_0
    sget-object v1, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 377
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v3, 0x3

    .line 378
    invoke-static {v1, v3}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    .line 379
    array-length v3, v0

    invoke-static {v1, v3}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    array-length v3, v0

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 380
    invoke-static {v1, v2}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    .line 381
    invoke-static {v1, v2}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    invoke-static {v1, v2}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v0, 0x18

    invoke-static {v1, v0}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    .line 382
    array-length v0, p0

    invoke-static {v1, v0}, Laurabuyfix/AudioTagWriter;->writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V

    array-length v0, p0

    invoke-virtual {v1, p0, v2, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 383
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static frame(Ljava/lang/String;[BI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 214
    array-length v0, p1

    const/16 v1, 0xa

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 215
    sget-object v2, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v2, 0x0

    const/4 v3, 0x4

    .line 216
    invoke-static {p0, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-ne p2, v3, :cond_0

    .line 217
    array-length p0, p1

    invoke-static {p0, v0, v3}, Laurabuyfix/AudioTagWriter;->writeSyncsafe(I[BI)V

    goto :goto_0

    .line 218
    :cond_0
    array-length p0, p1

    invoke-static {p0, v0, v3}, Laurabuyfix/AudioTagWriter;->writeIntBE(I[BI)V

    :goto_0
    const/16 p0, 0x8

    .line 219
    aput-byte v2, v0, p0

    const/16 p0, 0x9

    aput-byte v2, v0, p0

    .line 220
    array-length p0, p1

    invoke-static {p1, v2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static mergeVorbis([BLjava/util/Map;)[B
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 318
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/16 v3, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-eqz v0, :cond_2

    .line 320
    array-length v6, v0

    if-lt v6, v3, :cond_2

    .line 321
    invoke-static {v0, v5}, Laurabuyfix/AudioTagWriter;->readIntLE([BI)I

    move-result v6

    if-ltz v6, :cond_2

    add-int/lit8 v7, v6, 0x4

    add-int/lit8 v8, v6, 0x8

    .line 322
    array-length v9, v0

    if-gt v8, v9, :cond_2

    .line 323
    new-instance v9, Ljava/lang/String;

    sget-object v10, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v0, v4, v6, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 325
    invoke-static {v0, v7}, Laurabuyfix/AudioTagWriter;->readIntLE([BI)I

    move-result v6

    move v7, v5

    :goto_0
    if-ge v7, v6, :cond_3

    add-int/lit8 v10, v8, 0x4

    .line 327
    array-length v11, v0

    if-gt v10, v11, :cond_3

    .line 328
    invoke-static {v0, v8}, Laurabuyfix/AudioTagWriter;->readIntLE([BI)I

    move-result v8

    if-ltz v8, :cond_3

    add-int v11, v10, v8

    .line 329
    array-length v12, v0

    if-le v11, v12, :cond_0

    goto :goto_1

    .line 330
    :cond_0
    new-instance v12, Ljava/lang/String;

    sget-object v13, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v0, v10, v8, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v8, 0x3d

    .line 332
    invoke-virtual {v12, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-lez v8, :cond_1

    .line 333
    invoke-virtual {v12, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v12, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v10, v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    move v8, v11

    goto :goto_0

    .line 337
    :cond_2
    const-string v9, "AuraPlayer TagHub"

    :cond_3
    :goto_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 338
    const-string v6, "TITLE"

    const-string v7, "title"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v10

    const-string v6, "ARTIST"

    const-string v7, "artist"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v11

    const-string v6, "ALBUM"

    const-string v7, "album"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v12

    const-string v6, "COMPOSER"

    const-string v7, "composer"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v13

    const-string v6, "LYRICIST"

    const-string v7, "lyricist"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v14

    const-string v6, "TRACKNUMBER"

    const-string v7, "track"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v15

    const-string v6, "album_artist"

    const-string v7, "ALBUMARTIST"

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v16

    const-string v6, "albumartist"

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v17

    filled-new-array/range {v10 .. v17}, [[Ljava/lang/String;

    move-result-object v6

    move v7, v5

    :goto_2
    const/4 v8, 0x1

    if-ge v7, v3, :cond_5

    .line 342
    aget-object v10, v6, v7

    .line 343
    aget-object v8, v10, v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_4

    .line 344
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_4

    aget-object v11, v10, v5

    invoke-interface {v0, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4

    aget-object v10, v10, v5

    invoke-interface {v0, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 346
    :cond_5
    const-string v3, "year"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 347
    const-string v6, "release_date"

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_7

    :cond_6
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_7

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v4, :cond_7

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_7
    if-eqz v3, :cond_8

    .line 348
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8

    const-string v4, "DATE"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    :cond_8
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "RELEASEDATE"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 352
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "="

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v6, v3, v5

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v3, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v3, v8

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 353
    :cond_b
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 355
    :cond_c
    sget-object v0, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 356
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 357
    array-length v3, v0

    invoke-static {v2, v3}, Laurabuyfix/AudioTagWriter;->writeIntLE(Ljava/io/ByteArrayOutputStream;I)V

    array-length v3, v0

    invoke-virtual {v2, v0, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 358
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v2, v0}, Laurabuyfix/AudioTagWriter;->writeIntLE(Ljava/io/ByteArrayOutputStream;I)V

    .line 359
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 360
    sget-object v3, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 361
    array-length v3, v1

    invoke-static {v2, v3}, Laurabuyfix/AudioTagWriter;->writeIntLE(Ljava/io/ByteArrayOutputStream;I)V

    array-length v3, v1

    invoke-virtual {v2, v1, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_5

    .line 363
    :cond_d
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static normalizeMap(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    .line 308
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 309
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 310
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_0

    .line 312
    :cond_1
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static readIntBE([BI)I
    .locals 2

    .line 236
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static readIntLE([BI)I
    .locals 2

    .line 367
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static readSyncsafe([BI)I
    .locals 2

    .line 225
    aget-byte v0, p0, p1

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x15

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit8 p0, p0, 0x7f

    or-int/2addr p0, v0

    return p0
.end method

.method private static replacedId3Ids(Ljava/util/Map;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 136
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 137
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 138
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 139
    const-string v2, "title"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    const-string v1, "TIT2"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 140
    :cond_2
    const-string v2, "artist"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "TPE1"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 141
    :cond_3
    const-string v2, "album"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v1, "TALB"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 142
    :cond_4
    const-string v2, "composer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v1, "TCOM"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 143
    :cond_5
    const-string v2, "lyricist"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v1, "TEXT"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 144
    :cond_6
    const-string v2, "track"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v1, "TRCK"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 145
    :cond_7
    const-string v2, "album_artist"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "albumartist"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_1

    .line 146
    :cond_8
    const-string v2, "year"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "TDRC"

    const-string v5, "TYER"

    if-eqz v2, :cond_9

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 147
    :cond_9
    const-string v2, "release_date"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "TXXX"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 145
    :cond_a
    :goto_1
    const-string v1, "TPE2"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_b
    return-object v0
.end method

.method public static tagFlac([BLjava/util/Map;[B)[B
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 253
    array-length v2, v0

    const/4 v3, 0x4

    if-lt v2, v3, :cond_c

    const/4 v2, 0x0

    aget-byte v4, v0, v2

    const/16 v5, 0x66

    if-ne v4, v5, :cond_c

    const/4 v4, 0x1

    aget-byte v6, v0, v4

    const/16 v7, 0x4c

    if-ne v6, v7, :cond_c

    const/4 v6, 0x2

    aget-byte v6, v0, v6

    const/16 v8, 0x61

    if-ne v6, v8, :cond_c

    const/4 v6, 0x3

    aget-byte v6, v0, v6

    const/16 v9, 0x43

    if-ne v6, v9, :cond_c

    .line 255
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move v10, v3

    :goto_0
    add-int/lit8 v11, v10, 0x4

    .line 257
    array-length v12, v0

    if-gt v11, v12, :cond_3

    .line 258
    aget-byte v12, v0, v10

    and-int/lit16 v13, v12, 0x80

    if-eqz v13, :cond_0

    move v13, v4

    goto :goto_1

    :cond_0
    move v13, v2

    :goto_1
    and-int/lit8 v12, v12, 0x7f

    add-int/lit8 v14, v10, 0x1

    .line 261
    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/lit8 v14, v14, 0x10

    add-int/lit8 v15, v10, 0x2

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v14, v15

    add-int/lit8 v15, v10, 0x3

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    or-int/2addr v14, v15

    add-int v15, v11, v14

    .line 262
    array-length v9, v0

    if-le v15, v9, :cond_1

    goto :goto_2

    .line 263
    :cond_1
    new-array v9, v14, [B

    .line 264
    invoke-static {v0, v11, v9, v2, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 265
    new-instance v11, Laurabuyfix/AudioTagWriter$FlacBlock;

    invoke-direct {v11, v12, v9}, Laurabuyfix/AudioTagWriter$FlacBlock;-><init>(I[B)V

    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x4

    add-int/2addr v10, v14

    if-eqz v13, :cond_2

    goto :goto_2

    :cond_2
    const/16 v9, 0x43

    goto :goto_0

    .line 270
    :cond_3
    :goto_2
    invoke-static/range {p1 .. p1}, Laurabuyfix/AudioTagWriter;->normalizeMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v9

    .line 273
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 274
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v12, v2

    move v13, v12

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const/4 v15, 0x6

    if-eqz v14, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Laurabuyfix/AudioTagWriter$FlacBlock;

    .line 275
    iget v2, v14, Laurabuyfix/AudioTagWriter$FlacBlock;->type:I

    if-ne v2, v4, :cond_4

    :goto_4
    const/4 v2, 0x0

    goto :goto_3

    .line 276
    :cond_4
    iget v2, v14, Laurabuyfix/AudioTagWriter$FlacBlock;->type:I

    if-ne v2, v3, :cond_5

    .line 278
    new-instance v2, Laurabuyfix/AudioTagWriter$FlacBlock;

    iget-object v12, v14, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    invoke-static {v12, v9}, Laurabuyfix/AudioTagWriter;->mergeVorbis([BLjava/util/Map;)[B

    move-result-object v12

    invoke-direct {v2, v3, v12}, Laurabuyfix/AudioTagWriter$FlacBlock;-><init>(I[B)V

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v12, v4

    goto :goto_4

    .line 280
    :cond_5
    iget v2, v14, Laurabuyfix/AudioTagWriter$FlacBlock;->type:I

    if-ne v2, v15, :cond_6

    move v13, v4

    .line 281
    :cond_6
    invoke-interface {v11, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    if-nez v12, :cond_8

    .line 284
    new-instance v2, Laurabuyfix/AudioTagWriter$FlacBlock;

    const/4 v6, 0x0

    invoke-static {v6, v9}, Laurabuyfix/AudioTagWriter;->mergeVorbis([BLjava/util/Map;)[B

    move-result-object v6

    invoke-direct {v2, v3, v6}, Laurabuyfix/AudioTagWriter$FlacBlock;-><init>(I[B)V

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    if-eqz v1, :cond_9

    .line 285
    array-length v2, v1

    if-lez v2, :cond_9

    if-nez v13, :cond_9

    new-instance v2, Laurabuyfix/AudioTagWriter$FlacBlock;

    invoke-static/range {p2 .. p2}, Laurabuyfix/AudioTagWriter;->flacPictureBody([B)[B

    move-result-object v1

    invoke-direct {v2, v15, v1}, Laurabuyfix/AudioTagWriter$FlacBlock;-><init>(I[B)V

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    const/16 v1, 0x100

    .line 287
    new-array v1, v1, [B

    .line 288
    new-instance v2, Laurabuyfix/AudioTagWriter$FlacBlock;

    invoke-direct {v2, v4, v1}, Laurabuyfix/AudioTagWriter$FlacBlock;-><init>(I[B)V

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 291
    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v1, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0x43

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v2, 0x0

    .line 292
    :goto_5
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 293
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/AudioTagWriter$FlacBlock;

    .line 294
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    if-ne v2, v5, :cond_a

    const/16 v5, 0x80

    goto :goto_6

    :cond_a
    const/4 v5, 0x0

    .line 295
    :goto_6
    iget v6, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->type:I

    and-int/lit8 v6, v6, 0x7f

    or-int/2addr v5, v6

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 296
    iget-object v5, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    array-length v5, v5

    shr-int/lit8 v5, v5, 0x10

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 297
    iget-object v5, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    array-length v5, v5

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 298
    iget-object v5, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    array-length v5, v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 299
    iget-object v5, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    iget-object v3, v3, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    array-length v3, v3

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 301
    :cond_b
    array-length v2, v0

    sub-int/2addr v2, v10

    invoke-virtual {v1, v0, v10, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 302
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 254
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "not a FLAC stream"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static tagMp3([BLjava/util/Map;[B)[B
    .locals 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 48
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-static/range {p1 .. p1}, Laurabuyfix/AudioTagWriter;->normalizeMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 51
    array-length v4, v0

    const/16 v5, 0x49

    const/4 v6, 0x1

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/16 v10, 0xa

    if-lt v4, v10, :cond_9

    aget-byte v4, v0, v9

    if-ne v4, v5, :cond_9

    aget-byte v4, v0, v6

    const/16 v11, 0x44

    if-ne v4, v11, :cond_9

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    const/16 v11, 0x33

    if-ne v4, v11, :cond_9

    .line 52
    aget-byte v4, v0, v8

    if-ne v4, v7, :cond_0

    move v4, v7

    goto :goto_0

    :cond_0
    move v4, v8

    :goto_0
    const/4 v11, 0x5

    .line 53
    aget-byte v11, v0, v11

    const/4 v12, 0x6

    .line 54
    invoke-static {v0, v12}, Laurabuyfix/AudioTagWriter;->readSyncsafe([BI)I

    move-result v12

    .line 55
    array-length v13, v0

    add-int/2addr v12, v10

    and-int/lit8 v14, v11, 0x10

    if-eqz v14, :cond_1

    move v14, v10

    goto :goto_1

    :cond_1
    move v14, v9

    :goto_1
    add-int/2addr v12, v14

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    and-int/lit8 v11, v11, 0x40

    if-eqz v11, :cond_3

    const/16 v11, 0x10

    if-ge v11, v12, :cond_3

    if-ne v4, v7, :cond_2

    .line 58
    invoke-static {v0, v10}, Laurabuyfix/AudioTagWriter;->readSyncsafe([BI)I

    move-result v11

    add-int/2addr v11, v10

    goto :goto_2

    .line 59
    :cond_2
    invoke-static {v0, v10}, Laurabuyfix/AudioTagWriter;->readIntBE([BI)I

    move-result v11

    add-int/lit8 v11, v11, 0xe

    goto :goto_2

    :cond_3
    move v11, v10

    .line 61
    :goto_2
    invoke-static {v3}, Laurabuyfix/AudioTagWriter;->replacedId3Ids(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v13

    if-eqz v1, :cond_4

    .line 62
    array-length v14, v1

    if-lez v14, :cond_4

    const-string v14, "APIC"

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v13, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_3
    add-int/lit8 v14, v11, 0xa

    if-gt v14, v12, :cond_a

    .line 64
    new-array v14, v7, [B

    .line 65
    invoke-static {v0, v11, v14, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 66
    new-instance v15, Ljava/lang/String;

    sget-object v10, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-direct {v15, v14, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 67
    const-string v10, "[A-Z0-9]{4}"

    invoke-virtual {v15, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_5

    :cond_5
    add-int/lit8 v10, v11, 0x4

    if-ne v4, v7, :cond_6

    .line 68
    invoke-static {v0, v10}, Laurabuyfix/AudioTagWriter;->readSyncsafe([BI)I

    move-result v10

    goto :goto_4

    :cond_6
    invoke-static {v0, v10}, Laurabuyfix/AudioTagWriter;->readIntBE([BI)I

    move-result v10

    :goto_4
    add-int/lit8 v14, v10, 0xa

    if-ltz v10, :cond_a

    add-int v10, v11, v14

    if-le v10, v12, :cond_7

    goto :goto_5

    .line 71
    :cond_7
    invoke-interface {v13, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_8

    .line 72
    new-array v15, v14, [B

    .line 73
    invoke-static {v0, v11, v15, v9, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 74
    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    move v11, v10

    const/16 v10, 0xa

    goto :goto_3

    :cond_9
    move v4, v8

    move v12, v9

    .line 80
    :cond_a
    :goto_5
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 81
    const-string v2, "track"

    const-string v11, "TRCK"

    const-string v13, "lyricist"

    const-string v14, "TEXT"

    const-string v15, "composer"

    const-string v5, "TCOM"

    const-string v8, "album"

    const-string v9, "TALB"

    const-string v6, "artist"

    const-string v7, "TPE1"

    move/from16 v17, v12

    const-string v12, "title"

    const-string v0, "TIT2"

    const-string v1, "albumartist"

    move-object/from16 v18, v10

    const-string v10, "album_artist"

    move-object/from16 v19, v3

    const-string v3, "TPE2"

    move-object/from16 v20, v1

    const/4 v1, 0x4

    if-ne v4, v1, :cond_b

    .line 82
    filled-new-array {v0, v12}, [Ljava/lang/String;

    move-result-object v21

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v22

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v23

    filled-new-array {v5, v15}, [Ljava/lang/String;

    move-result-object v24

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v25

    filled-new-array {v11, v2}, [Ljava/lang/String;

    move-result-object v26

    filled-new-array {v3, v10}, [Ljava/lang/String;

    move-result-object v27

    move-object/from16 v1, v20

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v28

    filled-new-array/range {v21 .. v28}, [[Ljava/lang/String;

    goto :goto_6

    :cond_b
    move-object/from16 v1, v20

    .line 83
    filled-new-array {v0, v12}, [Ljava/lang/String;

    move-result-object v29

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v30

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v31

    filled-new-array {v5, v15}, [Ljava/lang/String;

    move-result-object v32

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v33

    filled-new-array {v11, v2}, [Ljava/lang/String;

    move-result-object v34

    filled-new-array {v3, v10}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v36

    filled-new-array/range {v29 .. v36}, [[Ljava/lang/String;

    .line 85
    :goto_6
    filled-new-array {v0, v12}, [Ljava/lang/String;

    move-result-object v20

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v21

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v22

    filled-new-array {v5, v15}, [Ljava/lang/String;

    move-result-object v23

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v24

    filled-new-array {v11, v2}, [Ljava/lang/String;

    move-result-object v25

    filled-new-array {v3, v10}, [Ljava/lang/String;

    move-result-object v26

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v27

    filled-new-array/range {v20 .. v27}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    .line 86
    new-array v5, v2, [Z

    const/16 v16, 0x0

    aput-boolean v16, v5, v16

    move/from16 v6, v16

    :goto_7
    const/16 v7, 0x8

    if-ge v6, v7, :cond_13

    .line 87
    aget-object v7, v0, v6

    .line 88
    aget-object v8, v7, v2

    .line 89
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 90
    aget-boolean v2, v5, v16

    if-eqz v2, :cond_c

    move-object/from16 v9, v18

    move-object/from16 v2, v19

    goto :goto_8

    :cond_c
    move-object/from16 v2, v19

    .line 91
    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_d

    .line 92
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    :cond_d
    if-eqz v7, :cond_e

    .line 93
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_e

    invoke-static {v3, v7, v4}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v7

    move-object/from16 v9, v18

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    const/4 v11, 0x0

    aput-boolean v7, v5, v11

    goto :goto_8

    :cond_e
    move-object/from16 v9, v18

    goto :goto_8

    :cond_f
    move/from16 v11, v16

    move-object/from16 v9, v18

    move-object/from16 v2, v19

    .line 96
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 97
    aget-boolean v12, v5, v11

    if-eqz v12, :cond_10

    goto :goto_8

    .line 99
    :cond_10
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_12

    .line 100
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_11

    goto :goto_8

    .line 101
    :cond_11
    aget-object v7, v7, v11

    invoke-static {v7, v12, v4}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    const/4 v7, 0x1

    aput-boolean v7, v5, v11

    :cond_12
    :goto_8
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v19, v2

    move-object/from16 v18, v9

    const/4 v2, 0x1

    const/16 v16, 0x0

    goto :goto_7

    :cond_13
    move-object/from16 v9, v18

    move-object/from16 v2, v19

    .line 104
    const-string v0, "year"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 105
    const-string v1, "release_date"

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_16

    .line 106
    :cond_14
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_16

    .line 107
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x4

    if-lt v5, v6, :cond_15

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_15
    const/4 v5, 0x0

    goto :goto_9

    :cond_16
    const/4 v5, 0x0

    const/4 v6, 0x4

    :goto_9
    if-eqz v0, :cond_19

    .line 109
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v3, v6, :cond_19

    .line 110
    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    if-ne v4, v6, :cond_18

    .line 111
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_17

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v3, v6, :cond_17

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_17
    const-string v3, "TDRC"

    invoke-static {v3, v0, v6}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 112
    :cond_18
    const-string v3, "TYER"

    const/4 v5, 0x3

    invoke-static {v3, v0, v5}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_19
    :goto_a
    const/4 v5, 0x3

    .line 114
    :goto_b
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1a

    .line 115
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_1a

    if-ne v4, v5, :cond_1a

    .line 116
    const-string v1, "TXXX"

    const-string v2, "RELEASEDATE"

    invoke-static {v1, v2, v0, v5}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a
    move-object/from16 v0, p2

    if-eqz v0, :cond_1b

    .line 118
    array-length v1, v0

    if-lez v1, :cond_1b

    invoke-static {v0, v4}, Laurabuyfix/AudioTagWriter;->apicFrame([BI)[B

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_1b
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    array-length v2, v2

    add-int/2addr v1, v2

    goto :goto_c

    :cond_1c
    add-int/lit8 v0, v1, 0xa

    .line 122
    new-array v2, v0, [B

    const/16 v3, 0x49

    const/4 v5, 0x0

    .line 123
    aput-byte v3, v2, v5

    const/16 v3, 0x44

    const/4 v6, 0x1

    aput-byte v3, v2, v6

    const/4 v3, 0x2

    const/16 v6, 0x33

    aput-byte v6, v2, v3

    int-to-byte v3, v4

    const/4 v4, 0x3

    aput-byte v3, v2, v4

    const/4 v3, 0x4

    aput-byte v5, v2, v3

    const/4 v3, 0x5

    aput-byte v5, v2, v3

    const/4 v3, 0x6

    .line 124
    invoke-static {v1, v2, v3}, Laurabuyfix/AudioTagWriter;->writeSyncsafe(I[BI)V

    .line 126
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v10, 0xa

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v4, v3

    invoke-static {v3, v5, v2, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v10, v3

    goto :goto_d

    :cond_1d
    move-object/from16 v3, p0

    .line 128
    array-length v1, v3

    sub-int v1, v1, v17

    add-int/2addr v1, v0

    new-array v1, v1, [B

    .line 129
    invoke-static {v2, v5, v1, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 130
    array-length v2, v3

    sub-int v2, v2, v17

    move/from16 v9, v17

    invoke-static {v3, v9, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method private static textFrame(Ljava/lang/String;Ljava/lang/String;I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 153
    invoke-static {p0, v0, p1, p2}, Laurabuyfix/AudioTagWriter;->textFrame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method private static textFrame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 159
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x7f

    if-le v2, v4, :cond_0

    move v1, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_1
    if-eqz v1, :cond_2

    if-nez p1, :cond_2

    .line 161
    sget-object p1, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 162
    array-length p2, p1

    add-int/lit8 v1, p2, 0x2

    new-array v1, v1, [B

    .line 163
    aput-byte v0, v1, v0

    .line 164
    array-length v2, p1

    invoke-static {p1, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v3

    .line 165
    aput-byte v0, v1, p2

    goto/16 :goto_2

    :cond_2
    const/4 v2, 0x2

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    .line 167
    sget-object v1, Laurabuyfix/AudioTagWriter;->ISO1:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 168
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 169
    array-length v1, p1

    add-int/2addr v1, v2

    array-length v4, p2

    add-int/2addr v1, v4

    new-array v1, v1, [B

    .line 170
    aput-byte v0, v1, v0

    .line 171
    array-length v4, p1

    invoke-static {p1, v0, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 172
    array-length v4, p1

    add-int/2addr v4, v3

    aput-byte v0, v1, v4

    .line 173
    array-length p1, p1

    add-int/2addr p1, v2

    array-length v2, p2

    invoke-static {p2, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    :cond_3
    const/4 v1, 0x4

    const/4 v4, 0x3

    if-ne p3, v1, :cond_5

    .line 175
    sget-object v1, Laurabuyfix/AudioTagWriter;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    if-eqz p1, :cond_4

    .line 177
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 178
    array-length v1, p1

    add-int/2addr v1, v2

    array-length v5, p2

    add-int/2addr v1, v5

    add-int/2addr v1, v3

    new-array v1, v1, [B

    .line 179
    aput-byte v4, v1, v0

    .line 180
    array-length v4, p1

    invoke-static {p1, v0, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 181
    array-length v4, p1

    add-int/2addr v4, v3

    aput-byte v0, v1, v4

    .line 182
    array-length p1, p1

    add-int/2addr p1, v2

    array-length v2, p2

    invoke-static {p2, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    .line 184
    :cond_4
    array-length p1, p2

    add-int/2addr p1, v2

    new-array p1, p1, [B

    .line 185
    aput-byte v4, p1, v0

    .line 186
    array-length v1, p2

    invoke-static {p2, v0, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, p1

    goto :goto_2

    .line 189
    :cond_5
    const-string p1, "UTF-16LE"

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 190
    array-length p2, p1

    add-int/lit8 p2, p2, 0x5

    new-array v1, p2, [B

    .line 191
    aput-byte v3, v1, v0

    const/4 p2, -0x1

    aput-byte p2, v1, v3

    const/4 p2, -0x2

    aput-byte p2, v1, v2

    .line 192
    array-length p2, p1

    invoke-static {p1, v0, v1, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 194
    :goto_2
    invoke-static {p0, v1, p3}, Laurabuyfix/AudioTagWriter;->frame(Ljava/lang/String;[BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static vorbisKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 36
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 37
    const-string v0, "YEAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "DATE"

    return-object p0

    .line 38
    :cond_0
    const-string v0, "TRACK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "TRACKNUMBER"

    return-object p0

    .line 39
    :cond_1
    const-string v0, "ALBUM_ARTIST"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "ALBUMARTIST"

    if-nez v0, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    return-object p0

    :cond_3
    :goto_0
    return-object v1
.end method

.method private static writeIntBE(I[BI)V
    .locals 2

    shr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 240
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 241
    aput-byte v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return-void
.end method

.method private static writeIntBEto(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    .line 387
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeIntLE(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 371
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeSyncsafe(I[BI)V
    .locals 2

    shr-int/lit8 v0, p0, 0x15

    and-int/lit8 v0, v0, 0x7f

    int-to-byte v0, v0

    .line 229
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p0, 0xe

    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    .line 230
    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p0, 0x7

    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    .line 231
    aput-byte v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    and-int/lit8 p0, p0, 0x7f

    int-to-byte p0, p0

    .line 232
    aput-byte p0, p1, p2

    return-void
.end method
