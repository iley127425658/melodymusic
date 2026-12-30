.class Laurabuyfix/ProgressEnhance$4;
.super Ljava/lang/Object;
.source "ProgressEnhance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ProgressEnhance;->loadAsync(Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dur:J

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Laurabuyfix/ProgressEnhance$4;->val$key:Ljava/lang/String;

    iput-wide p2, p0, Laurabuyfix/ProgressEnhance$4;->val$dur:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 558
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ProgressEnhance$4;->val$key:Ljava/lang/String;

    # invokes: Laurabuyfix/ProgressEnhance;->cacheFile(Ljava/lang/String;)Ljava/io/File;
    invoke-static {v0}, Laurabuyfix/ProgressEnhance;->access$1000(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_f7

    .line 559
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_f7

    .line 560
    :cond_10
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    new-array v2, v1, [B

    .line 561
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v0, 0x0

    move v4, v0

    :goto_25
    if-ge v4, v1, :cond_32

    sub-int v5, v1, v4

    .line 564
    invoke-virtual {v3, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    if-gez v5, :cond_30

    goto :goto_32

    :cond_30
    add-int/2addr v4, v5

    goto :goto_25

    .line 568
    :cond_32
    :goto_32
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    const/16 v1, 0x8

    if-ge v4, v1, :cond_3a

    return-void

    .line 570
    :cond_3a
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v2, v0, v4}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 571
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    const v3, 0x41573336    # 13.450003f

    if-eq v2, v3, :cond_4e

    return-void

    .line 572
    :cond_4e
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_56

    return-void

    .line 574
    :cond_56
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v2

    .line 575
    iget-wide v4, p0, Laurabuyfix/ProgressEnhance$4;->val$dur:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_80

    sub-long v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    long-to-double v4, v4

    iget-wide v6, p0, Laurabuyfix/ProgressEnhance$4;->val$dur:J

    long-to-double v6, v6

    const-wide v8, 0x3fa47ae147ae147bL    # 0.04

    mul-double/2addr v6, v8

    const-wide v8, 0x40af400000000000L    # 4000.0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    cmpl-double v4, v4, v6

    if-lez v4, :cond_80

    return-void

    :cond_80
    const/16 v4, 0xf0

    .line 576
    new-array v5, v4, [B

    .line 577
    invoke-virtual {v1, v5}, Ljava/io/DataInputStream;->readFully([B)V

    .line 578
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    const/16 v7, 0xc8

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 579
    new-array v7, v6, [F

    move v8, v0

    :goto_98
    if-ge v8, v6, :cond_a6

    .line 580
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    int-to-float v9, v9

    long-to-float v10, v2

    div-float/2addr v9, v10

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_98

    .line 581
    :cond_a6
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 582
    new-array v9, v8, [F

    move v10, v0

    :goto_b7
    if-ge v10, v8, :cond_c5

    .line 583
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v11

    int-to-float v11, v11

    long-to-float v12, v2

    div-float/2addr v11, v12

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_b7

    .line 585
    :cond_c5
    iget-object v1, p0, Laurabuyfix/ProgressEnhance$4;->val$key:Ljava/lang/String;

    # getter for: Laurabuyfix/ProgressEnhance;->sTrackKey:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$000()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10c

    .line 587
    # getter for: Laurabuyfix/ProgressEnhance;->sWave:[B
    invoke-static {}, Laurabuyfix/ProgressEnhance;->access$200()[B

    move-result-object v1

    :goto_d5
    if-ge v0, v4, :cond_e9

    .line 589
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    .line 590
    aget-byte v3, v5, v0

    and-int/lit16 v3, v3, 0xff

    if-le v2, v3, :cond_e2

    goto :goto_e3

    :cond_e2
    move v2, v3

    :goto_e3
    int-to-byte v2, v2

    .line 591
    aput-byte v2, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_d5

    .line 593
    :cond_e9
    # setter for: Laurabuyfix/ProgressEnhance;->sWave:[B
    invoke-static {v5}, Laurabuyfix/ProgressEnhance;->access$202([B)[B

    if-lez v6, :cond_f1

    .line 594
    # setter for: Laurabuyfix/ProgressEnhance;->sChapterFracs:[F
    invoke-static {v7}, Laurabuyfix/ProgressEnhance;->access$502([F)[F

    :cond_f1
    if-lez v8, :cond_10c

    .line 595
    # setter for: Laurabuyfix/ProgressEnhance;->sClimaxFracs:[F
    invoke-static {v9}, Laurabuyfix/ProgressEnhance;->access$602([F)[F
    :try_end_f6
    .catchall {:try_start_0 .. :try_end_f6} :catchall_f8

    goto :goto_10c

    :cond_f7
    :goto_f7
    return-void

    :catchall_f8
    move-exception v0

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadBin: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ProgressEnh"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10c
    :goto_10c
    return-void
.end method
