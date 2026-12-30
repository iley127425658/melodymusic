.class public final Laurabuyfix/SingTurboBridge;
.super Ljava/lang/Object;
.source "SingTurboBridge.java"


# direct methods
.method public static makeJ54(Lzz;)Lj54;
    .locals 30
    .param p0, "zz"    # Lzz;

    move-object/from16 v2, p0

    new-instance v3, Lj54;

    iget v4, v2, Lzz;->p:I

    iget v5, v2, Lzz;->q:I

    iget v6, v2, Lzz;->r:I

    iget v7, v2, Lzz;->s:I

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput v4, v3, Lj54;->a:I

    iput v5, v3, Lj54;->b:I

    iput v6, v3, Lj54;->c:I

    iput v7, v3, Lj54;->d:I

    add-int/lit8 v8, v7, -0x1

    mul-int/2addr v8, v5

    iput v8, v3, Lj54;->e:I

    div-int/lit8 v5, v4, 0x2

    iput v5, v3, Lj54;->f:I

    const/4 v9, 0x2

    mul-int/2addr v5, v9

    sub-int/2addr v8, v5

    iput v8, v3, Lj54;->g:I

    new-instance v5, Lm70;

    const/4 v8, 0x1

    invoke-direct {v5, v8}, Lm70;-><init>(I)V

    iput v4, v5, Lm70;->b:I

    new-array v10, v4, [D

    iput-object v10, v5, Lm70;->f:Ljava/lang/Object;

    new-array v10, v4, [D

    iput-object v10, v5, Lm70;->g:Ljava/lang/Object;

    new-array v10, v4, [D

    new-array v10, v4, [D

    if-lez v4, :cond_c

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move v11, v4

    :goto_0
    rem-int/lit8 v12, v11, 0x4

    const/4 v13, 0x4

    if-nez v12, :cond_0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    div-int/lit8 v11, v11, 0x4

    goto :goto_0

    :cond_0
    :goto_1
    rem-int/lit8 v12, v11, 0x2

    if-nez v12, :cond_1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    div-int/lit8 v11, v11, 0x2

    goto :goto_1

    :cond_1
    :goto_2
    rem-int/lit8 v12, v11, 0x3

    const/4 v14, 0x3

    if-nez v12, :cond_2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    div-int/lit8 v11, v11, 0x3

    goto :goto_2

    :cond_2
    :goto_3
    rem-int/lit8 v12, v11, 0x5

    if-nez v12, :cond_3

    const/4 v12, 0x5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    div-int/lit8 v11, v11, 0x5

    goto :goto_3

    :cond_3
    if-ne v11, v8, :cond_d

    invoke-static {v10}, Lwx0;->y1(Ljava/util/List;)[I

    move-result-object v10

    iput-object v10, v5, Lm70;->c:Ljava/lang/Object;

    array-length v11, v10

    new-array v12, v11, [[D

    const/4 v15, 0x0

    move/from16 v16, v9

    move v9, v15

    :goto_4
    move/from16 v17, v14

    if-ge v9, v11, :cond_4

    new-array v14, v15, [D

    aput-object v14, v12, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v14, v17

    goto :goto_4

    :cond_4
    iput-object v12, v5, Lm70;->d:Ljava/lang/Object;

    array-length v9, v10

    new-array v11, v9, [[D

    move v12, v15

    :goto_5
    if-ge v12, v9, :cond_5

    new-array v14, v15, [D

    aput-object v14, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_5
    iput-object v11, v5, Lm70;->e:Ljava/lang/Object;

    array-length v9, v10

    move v12, v8

    move v11, v15

    :goto_6
    const-wide v18, 0x401921fb54442d18L    # 6.283185307179586

    if-ge v11, v9, :cond_8

    aget v14, v10, v11

    move/from16 v20, v15

    mul-int v15, v14, v12

    new-array v13, v15, [D

    new-array v8, v15, [D

    move-object/from16 v24, v8

    move/from16 v23, v9

    int-to-double v8, v15

    div-double v18, v18, v8

    move/from16 v8, v20

    :goto_7
    if-ge v8, v12, :cond_7

    move/from16 v9, v20

    :goto_8
    if-ge v9, v14, :cond_6

    move/from16 v25, v8

    mul-int v8, v9, v25

    move/from16 v26, v9

    int-to-double v8, v8

    mul-double v8, v8, v18

    mul-int v27, v25, v14

    add-int v27, v27, v26

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v28

    aput-wide v28, v13, v27

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    aput-wide v8, v24, v27

    add-int/lit8 v9, v26, 0x1

    move/from16 v8, v25

    goto :goto_8

    :cond_6
    move/from16 v25, v8

    add-int/lit8 v8, v25, 0x1

    goto :goto_7

    :cond_7
    iget-object v8, v5, Lm70;->d:Ljava/lang/Object;

    check-cast v8, [[D

    aput-object v13, v8, v11

    iget-object v8, v5, Lm70;->e:Ljava/lang/Object;

    check-cast v8, [[D

    aput-object v24, v8, v11

    add-int/lit8 v11, v11, 0x1

    move v12, v15

    move/from16 v15, v20

    move/from16 v9, v23

    const/4 v8, 0x1

    const/4 v13, 0x4

    goto :goto_6

    :cond_8
    move/from16 v20, v15

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v5, v3, Lj54;->h:Lm70;

    new-array v5, v4, [D

    move/from16 v8, v20

    :goto_9
    if-ge v8, v4, :cond_9

    int-to-double v9, v8

    mul-double v9, v9, v18

    int-to-double v11, v4

    div-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v11, v9

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v11, v9

    aput-wide v11, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_9
    iput-object v5, v3, Lj54;->i:[D

    new-array v5, v4, [D

    iput-object v5, v3, Lj54;->j:[D

    new-array v5, v4, [D

    iput-object v5, v3, Lj54;->k:[D

    iget v5, v3, Lj54;->e:I

    add-int/2addr v5, v4

    iput v5, v3, Lj54;->l:I

    new-array v5, v5, [D

    iget v8, v3, Lj54;->d:I

    move/from16 v9, v20

    :goto_a
    if-ge v9, v8, :cond_b

    iget v10, v3, Lj54;->b:I

    mul-int/2addr v10, v9

    move/from16 v11, v20

    :goto_b
    if-ge v11, v4, :cond_a

    iget-object v12, v3, Lj54;->i:[D

    aget-wide v12, v12, v11

    add-int v14, v10, v11

    aget-wide v18, v5, v14

    mul-double/2addr v12, v12

    add-double v12, v12, v18

    aput-wide v12, v5, v14

    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    :cond_b
    iput-object v5, v3, Lj54;->m:[D

    iget v4, v3, Lj54;->l:I

    new-array v5, v4, [D

    iput-object v5, v3, Lj54;->n:[D

    new-array v4, v4, [D

    iput-object v4, v3, Lj54;->o:[D

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    return-object v3

    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "FFT size must be positive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method
