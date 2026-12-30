.class public final Laurabuyfix/FastBitmap;
.super Ljava/lang/Object;
.source "FastBitmap.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendGrid([IIILjava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([III",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x40

    if-ge v1, v2, :cond_2

    add-int/lit8 v3, p2, -0x1

    mul-int v4, v1, p2

    .line 68
    div-int/2addr v4, v2

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/2addr v3, p1

    move v4, v0

    :goto_1
    if-ge v4, v2, :cond_1

    add-int/lit8 v5, p1, -0x1

    mul-int v6, v4, p1

    .line 71
    div-int/2addr v6, v2

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/2addr v5, v3

    .line 72
    aget v5, p0, v5

    ushr-int/lit8 v6, v5, 0x18

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x80

    if-lt v6, v7, :cond_0

    const/high16 v6, -0x1000000

    or-int/2addr v5, v6

    .line 73
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static referenceNaive([III)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([III)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x40

    if-ge v2, v3, :cond_2

    add-int/lit8 v4, p2, -0x1

    mul-int v5, v2, p2

    .line 106
    div-int/2addr v5, v3

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    mul-int/2addr v4, p1

    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_1

    add-int/lit8 v6, p1, -0x1

    mul-int v7, v5, p1

    .line 109
    div-int/2addr v7, v3

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v4

    .line 110
    aget v6, p0, v6

    ushr-int/lit8 v7, v6, 0x18

    and-int/lit16 v7, v7, 0xff

    const/16 v8, 0x80

    if-lt v7, v8, :cond_0

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    .line 111
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static sampleGridFromArray([III)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([III)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 98
    invoke-static {p0, p1, p2, v0}, Laurabuyfix/FastBitmap;->appendGrid([IIILjava/util/ArrayList;)V

    return-object v0
.end method

.method public static sampleSeedList(Landroid/graphics/Bitmap;)Ljava/util/ArrayList;
    .locals 18

    move-object/from16 v8, p0

    .line 16
    const-string v0, "cover_fast_sample"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static/range {p0 .. p0}, Laurabuyfix/FastBitmap;->slowSampleSeedList(Landroid/graphics/Bitmap;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    .line 17
    :cond_0
    new-instance v9, Ljava/util/ArrayList;

    const/16 v0, 0x1000

    invoke-direct {v9, v0}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz v8, :cond_a

    const/16 v12, 0x40

    const/4 v13, 0x0

    .line 19
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_a

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_6

    .line 20
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    mul-int v0, v14, v15

    const v2, 0x3d0900

    if-gt v0, v2, :cond_2

    .line 22
    new-array v7, v0, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move v3, v14

    move v6, v14

    move-object v10, v7

    move v7, v15

    .line 23
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 24
    invoke-static {v10, v14, v15, v9}, Laurabuyfix/FastBitmap;->appendGrid([IIILjava/util/ArrayList;)V

    return-object v9

    .line 28
    :cond_2
    invoke-static {v1, v14}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/2addr v2, v0

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    mul-int v0, v14, v10

    .line 29
    new-array v7, v0, [I

    move v6, v13

    :goto_0
    if-ge v6, v15, :cond_6

    sub-int v0, v15, v6

    .line 32
    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v16

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move v3, v14

    move v5, v6

    move v11, v6

    move v6, v14

    move-object/from16 v17, v7

    move/from16 v7, v16

    .line 33
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v0, v13

    :goto_1
    if-ge v0, v12, :cond_5

    add-int/lit8 v1, v15, -0x1

    mul-int v2, v0, v15

    .line 35
    div-int/2addr v2, v12

    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lt v1, v11, :cond_4

    add-int v6, v11, v16

    if-ge v1, v6, :cond_4

    sub-int/2addr v1, v11

    mul-int/2addr v1, v14

    move v2, v13

    :goto_2
    if-ge v2, v12, :cond_4

    add-int/lit8 v3, v14, -0x1

    mul-int v4, v2, v14

    .line 39
    div-int/2addr v4, v12

    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v3, v1

    .line 40
    aget v3, v17, v3

    ushr-int/lit8 v4, v3, 0x18

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x80

    if-lt v4, v5, :cond_3

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    .line 41
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    add-int v6, v11, v16

    move-object/from16 v7, v17

    goto :goto_0

    :cond_6
    return-object v9

    .line 50
    :catchall_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 52
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    move v3, v13

    :goto_3
    if-ge v3, v12, :cond_9

    add-int/lit8 v4, v2, -0x1

    mul-int v5, v3, v2

    .line 54
    div-int/2addr v5, v12

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v5, v13

    :goto_4
    if-ge v5, v12, :cond_8

    add-int/lit8 v6, v1, -0x1

    mul-int v7, v5, v1

    .line 56
    div-int/2addr v7, v12

    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 57
    invoke-virtual {v8, v6, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    ushr-int/lit8 v7, v6, 0x18

    and-int/lit16 v7, v7, 0xff

    const/16 v9, 0x80

    if-lt v7, v9, :cond_7

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    .line 58
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :cond_7
    const/high16 v7, -0x1000000

    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_8
    const/high16 v7, -0x1000000

    const/16 v9, 0x80

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :catchall_1
    :cond_9
    return-object v0

    :cond_a
    :goto_6
    return-object v9
.end method

.method public static slowSampleSeedList(Landroid/graphics/Bitmap;)Ljava/util/ArrayList;
    .locals 11

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    if-nez p0, :cond_0

    return-object v0

    .line 83
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x40

    if-ge v4, v5, :cond_3

    add-int/lit8 v6, v2, -0x1

    mul-int v7, v4, v2

    .line 85
    div-int/2addr v7, v5

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    move v7, v3

    :goto_1
    if-ge v7, v5, :cond_2

    add-int/lit8 v8, v1, -0x1

    mul-int v9, v7, v1

    .line 87
    div-int/2addr v9, v5

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 88
    invoke-virtual {p0, v8, v6}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8

    ushr-int/lit8 v9, v8, 0x18

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0x80

    if-lt v9, v10, :cond_1

    const/high16 v9, -0x1000000

    or-int/2addr v8, v9

    .line 89
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return-object v0
.end method
