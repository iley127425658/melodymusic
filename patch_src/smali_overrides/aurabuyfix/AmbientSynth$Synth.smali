.class final Laurabuyfix/AmbientSynth$Synth;
.super Ljava/lang/Object;
.source "AmbientSynth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AmbientSynth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Synth"
.end annotation


# instance fields
.field dropEnvL:F

.field dropEnvR:F

.field dropFreqL:F

.field dropFreqR:F

.field dropPhaseL:F

.field dropPhaseR:F

.field fireEmberEnvL:F

.field fireEmberEnvR:F

.field fireEmberSignL:F

.field fireEmberSignR:F

.field fireLp1L:F

.field fireLp1R:F

.field fireLp2L:F

.field fireLp2R:F

.field oceanLp1L:F

.field oceanLp1R:F

.field oceanLp2L:F

.field oceanLp2R:F

.field final oceanPhaseIncL:D

.field final oceanPhaseIncR:D

.field oceanPhaseL:D

.field oceanPhaseR:D

.field outL:F

.field outR:F

.field rB0L:F

.field rB0R:F

.field rB1L:F

.field rB1R:F

.field rB2L:F

.field rB2R:F

.field rainLpL:F

.field rainLpR:F

.field rngL:I

.field rngR:I

.field final sr:I

.field vinylPopEnvL:F

.field vinylPopEnvR:F

.field vinylPopSignL:F

.field vinylPopSignR:F

.field vinylPrevL:F

.field vinylPrevR:F


# direct methods
.method constructor <init>(I)V
    .locals 4

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x5eed1234

    .line 275
    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngL:I

    const v0, -0x61c88647

    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngR:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 277
    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignL:F

    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignR:F

    .line 281
    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignL:F

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignR:F

    const-wide/16 v0, 0x0

    .line 283
    iput-wide v0, p0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseL:D

    const-wide v0, 0x3ff2666666666666L    # 1.15

    iput-wide v0, p0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseR:D

    .line 288
    iput p1, p0, Laurabuyfix/AmbientSynth$Synth;->sr:I

    int-to-double v0, p1

    const-wide v2, 0x3fe61de768dfd5c3L    # 0.6911503837897545

    div-double/2addr v2, v0

    .line 289
    iput-wide v2, p0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseIncL:D

    const-wide v2, 0x3fe27f691b3439c4L    # 0.578053048260522

    div-double/2addr v2, v0

    .line 290
    iput-wide v2, p0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseIncR:D

    return-void
.end method

.method private whiteL()F
    .locals 2

    .line 294
    iget v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngL:I

    shl-int/lit8 v1, v0, 0xd

    xor-int/2addr v0, v1

    ushr-int/lit8 v1, v0, 0x11

    xor-int/2addr v0, v1

    shl-int/lit8 v1, v0, 0x5

    xor-int/2addr v0, v1

    .line 296
    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngL:I

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x47000000    # 32768.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    return v0
.end method

.method private whiteR()F
    .locals 2

    .line 301
    iget v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngR:I

    shl-int/lit8 v1, v0, 0xd

    xor-int/2addr v0, v1

    ushr-int/lit8 v1, v0, 0x11

    xor-int/2addr v0, v1

    shl-int/lit8 v1, v0, 0x5

    xor-int/2addr v0, v1

    .line 303
    iput v0, p0, Laurabuyfix/AmbientSynth$Synth;->rngR:I

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x47000000    # 32768.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method nextStereo(FFFFF)V
    .locals 21

    move-object/from16 v0, p0

    const v1, 0x38d1b717    # 1.0E-4f

    cmpg-float v1, p5, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    .line 308
    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->outL:F

    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->outR:F

    return-void

    :cond_0
    const v1, 0x3ba3d70a    # 0.005f

    cmpl-float v3, p1, v1

    const v4, 0x3ed70a3d    # 0.42f

    const/high16 v7, 0x3f000000    # 0.5f

    if-lez v3, :cond_5

    .line 311
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteL()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteR()F

    move-result v8

    .line 312
    iget v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPrevL:F

    const v10, 0x3f5c28f6    # 0.86f

    mul-float v11, v9, v10

    sub-float v11, v3, v11

    const/high16 v12, 0x3e800000    # 0.25f

    mul-float v13, v3, v12

    const/high16 v14, 0x3f400000    # 0.75f

    mul-float/2addr v9, v14

    add-float/2addr v13, v9

    .line 313
    iput v13, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPrevL:F

    .line 314
    iget v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPrevR:F

    mul-float v13, v9, v10

    sub-float v13, v8, v13

    mul-float/2addr v12, v8

    mul-float/2addr v9, v14

    add-float/2addr v12, v9

    .line 315
    iput v12, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPrevR:F

    const v9, 0x3f7f1aa0    # 0.9965f

    cmpl-float v12, v3, v9

    if-lez v12, :cond_2

    sub-float v9, v3, v9

    const/high16 v12, 0x42a00000    # 80.0f

    mul-float/2addr v9, v12

    const v12, 0x3f0ccccd    # 0.55f

    add-float/2addr v9, v12

    .line 316
    iput v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvL:F

    cmpl-float v9, v8, v2

    if-ltz v9, :cond_1

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/high16 v9, -0x40800000    # -1.0f

    :goto_0
    iput v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignL:F

    :cond_2
    const v9, 0x3f7f2e49    # 0.9968f

    cmpl-float v9, v8, v9

    if-lez v9, :cond_4

    const v9, 0x3f7f2e49    # 0.9968f

    sub-float/2addr v8, v9

    const/high16 v9, 0x42960000    # 75.0f

    mul-float/2addr v8, v9

    add-float/2addr v8, v7

    .line 317
    iput v8, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvR:F

    cmpl-float v3, v3, v2

    if-ltz v3, :cond_3

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    const/high16 v3, -0x40800000    # -1.0f

    :goto_1
    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignR:F

    .line 318
    :cond_4
    iget v3, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvL:F

    iget v8, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignL:F

    mul-float/2addr v8, v3

    iget v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvR:F

    iget v12, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopSignR:F

    mul-float/2addr v12, v9

    mul-float/2addr v3, v10

    .line 319
    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvL:F

    mul-float/2addr v9, v10

    iput v9, v0, Laurabuyfix/AmbientSynth$Synth;->vinylPopEnvR:F

    const v3, 0x3e75c28f    # 0.24f

    mul-float v3, v3, p1

    const v9, 0x3db851ec    # 0.09f

    mul-float/2addr v11, v9

    mul-float/2addr v8, v4

    add-float/2addr v11, v8

    mul-float/2addr v11, v3

    add-float/2addr v11, v2

    const v8, 0x3db851ec    # 0.09f

    mul-float/2addr v13, v8

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    mul-float/2addr v13, v3

    add-float/2addr v13, v2

    goto :goto_2

    :cond_5
    move v11, v2

    move v13, v11

    :goto_2
    cmpl-float v3, p2, v1

    if-lez v3, :cond_a

    .line 325
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteL()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteR()F

    move-result v8

    .line 326
    iget v9, v0, Laurabuyfix/AmbientSynth$Synth;->rB0L:F

    const v10, 0x3f7f65fe

    mul-float/2addr v9, v10

    const v12, 0x3dcad8a1    # 0.099046f

    mul-float v14, v3, v12

    add-float/2addr v9, v14

    iput v9, v0, Laurabuyfix/AmbientSynth$Synth;->rB0L:F

    .line 327
    iget v14, v0, Laurabuyfix/AmbientSynth$Synth;->rB1L:F

    const v15, 0x3f76872b    # 0.963f

    mul-float/2addr v14, v15

    const v16, 0x3e97d0ff

    mul-float v17, v3, v16

    add-float v14, v14, v17

    iput v14, v0, Laurabuyfix/AmbientSynth$Synth;->rB1L:F

    .line 328
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->rB2L:F

    const v18, 0x3f11eb85    # 0.57f

    mul-float v5, v5, v18

    const v19, 0x3f86be97

    mul-float v20, v3, v19

    add-float v5, v5, v20

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->rB2L:F

    add-float/2addr v9, v14

    add-float/2addr v9, v5

    const v5, 0x3e3d3c36    # 0.1848f

    mul-float v14, v3, v5

    add-float/2addr v9, v14

    const v14, 0x3de147ae    # 0.11f

    mul-float/2addr v9, v14

    .line 330
    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->rB0R:F

    mul-float/2addr v6, v10

    mul-float/2addr v12, v8

    add-float/2addr v6, v12

    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->rB0R:F

    .line 331
    iget v10, v0, Laurabuyfix/AmbientSynth$Synth;->rB1R:F

    mul-float/2addr v10, v15

    mul-float v16, v16, v8

    add-float v10, v10, v16

    iput v10, v0, Laurabuyfix/AmbientSynth$Synth;->rB1R:F

    .line 332
    iget v12, v0, Laurabuyfix/AmbientSynth$Synth;->rB2R:F

    mul-float v12, v12, v18

    mul-float v19, v19, v8

    add-float v12, v12, v19

    iput v12, v0, Laurabuyfix/AmbientSynth$Synth;->rB2R:F

    add-float/2addr v6, v10

    add-float/2addr v6, v12

    mul-float/2addr v5, v8

    add-float/2addr v6, v5

    mul-float/2addr v6, v14

    .line 334
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpL:F

    sub-float/2addr v9, v5

    const v10, 0x3eae147b    # 0.34f

    mul-float/2addr v9, v10

    add-float/2addr v5, v9

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpL:F

    .line 335
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpR:F

    sub-float/2addr v6, v5

    mul-float/2addr v6, v10

    add-float/2addr v5, v6

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpR:F

    .line 336
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvL:F

    const v6, 0x3b03126f    # 0.002f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_6

    const v5, 0x3f7fc505    # 0.9991f

    cmpl-float v5, v3, v5

    if-lez v5, :cond_6

    const v5, 0x3e6147ae    # 0.22f

    .line 337
    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvL:F

    mul-float v5, v8, v7

    add-float/2addr v5, v7

    const/high16 v9, 0x44610000    # 900.0f

    mul-float/2addr v5, v9

    const v9, 0x446d8000    # 950.0f

    add-float/2addr v5, v9

    .line 338
    iget v9, v0, Laurabuyfix/AmbientSynth$Synth;->sr:I

    int-to-float v9, v9

    const v10, 0x40c90fdb

    div-float/2addr v10, v9

    mul-float/2addr v5, v10

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropFreqL:F

    .line 339
    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseL:F

    .line 341
    :cond_6
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvR:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_7

    const v5, 0x3f7fcb92    # 0.9992f

    cmpl-float v5, v8, v5

    if-lez v5, :cond_7

    const v5, 0x3e4ccccd    # 0.2f

    .line 342
    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvR:F

    mul-float/2addr v3, v7

    add-float/2addr v3, v7

    const v5, 0x446d8000    # 950.0f

    mul-float/2addr v3, v5

    const v5, 0x44834000    # 1050.0f

    add-float/2addr v3, v5

    .line 343
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->sr:I

    int-to-float v5, v5

    const v6, 0x40c90fdb

    div-float/2addr v6, v5

    mul-float/2addr v3, v6

    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->dropFreqR:F

    .line 344
    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseR:F

    .line 347
    :cond_7
    iget v3, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvL:F

    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, v3, v5

    if-lez v5, :cond_8

    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseL:F

    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->dropFreqL:F

    add-float/2addr v5, v6

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseL:F

    const v6, 0x3f7c6a7f    # 0.986f

    mul-float/2addr v3, v6

    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvL:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvL:F

    mul-float/2addr v3, v5

    goto :goto_3

    :cond_8
    move v3, v2

    .line 348
    :goto_3
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvR:F

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_9

    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseR:F

    iget v7, v0, Laurabuyfix/AmbientSynth$Synth;->dropFreqR:F

    add-float/2addr v6, v7

    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->dropPhaseR:F

    const v7, 0x3f7c6a7f    # 0.986f

    mul-float/2addr v5, v7

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvR:F

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->dropEnvR:F

    mul-float/2addr v5, v6

    goto :goto_4

    :cond_9
    move v5, v2

    :goto_4
    const v6, 0x3f051eb8    # 0.52f

    mul-float v6, v6, p2

    .line 350
    iget v7, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpL:F

    const v8, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v8

    add-float/2addr v7, v3

    mul-float/2addr v7, v6

    add-float/2addr v11, v7

    .line 351
    iget v3, v0, Laurabuyfix/AmbientSynth$Synth;->rainLpR:F

    const v7, 0x3eb33333    # 0.35f

    mul-float/2addr v5, v7

    add-float/2addr v3, v5

    mul-float/2addr v3, v6

    add-float/2addr v13, v3

    :cond_a
    cmpl-float v3, p3, v1

    if-lez v3, :cond_f

    .line 354
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteL()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteR()F

    move-result v5

    .line 355
    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp1L:F

    const v7, 0x3d449ba6    # 0.048f

    sub-float v8, v3, v6

    mul-float/2addr v8, v7

    add-float/2addr v6, v8

    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp1L:F

    iget v7, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp2L:F

    const v8, 0x3cc49ba6    # 0.024f

    sub-float/2addr v6, v7

    mul-float/2addr v6, v8

    add-float/2addr v7, v6

    iput v7, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp2L:F

    .line 356
    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp1R:F

    const v8, 0x3d449ba6    # 0.048f

    sub-float v9, v5, v6

    mul-float/2addr v9, v8

    add-float/2addr v6, v9

    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp1R:F

    iget v8, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp2R:F

    const v9, 0x3cc49ba6    # 0.024f

    sub-float/2addr v6, v8

    mul-float/2addr v6, v9

    add-float/2addr v8, v6

    iput v8, v0, Laurabuyfix/AmbientSynth$Synth;->fireLp2R:F

    const v6, 0x3f7e83e4    # 0.9942f

    cmpl-float v6, v3, v6

    if-lez v6, :cond_c

    const v6, 0x3ee66666    # 0.45f

    .line 357
    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvL:F

    cmpl-float v6, v5, v2

    if-ltz v6, :cond_b

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_b
    const/high16 v6, -0x40800000    # -1.0f

    :goto_5
    iput v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignL:F

    :cond_c
    const v6, 0x3f7eab36    # 0.9948f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_e

    .line 358
    iput v4, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvR:F

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_d

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_d
    const/high16 v2, -0x40800000    # -1.0f

    :goto_6
    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignR:F

    .line 359
    :cond_e
    iget v2, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvL:F

    iget v4, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignL:F

    mul-float/2addr v4, v2

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v6

    const v6, 0x3ecccccd    # 0.4f

    add-float/2addr v3, v6

    mul-float/2addr v4, v3

    .line 360
    iget v3, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvR:F

    iget v6, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberSignR:F

    mul-float/2addr v6, v3

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v9

    const v9, 0x3ecccccd    # 0.4f

    add-float/2addr v5, v9

    mul-float/2addr v6, v5

    const v5, 0x3f6e147b    # 0.93f

    mul-float/2addr v2, v5

    .line 361
    iput v2, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvL:F

    const v2, 0x3f6e147b    # 0.93f

    mul-float/2addr v3, v2

    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->fireEmberEnvR:F

    const v2, 0x3f1eb852    # 0.62f

    mul-float v2, v2, p3

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v7, v3

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v3

    add-float/2addr v7, v4

    mul-float/2addr v7, v2

    add-float/2addr v11, v7

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v8, v3

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v6, v3

    add-float/2addr v8, v6

    mul-float/2addr v8, v2

    add-float/2addr v13, v8

    :cond_f
    cmpl-float v1, p4, v1

    if-lez v1, :cond_12

    .line 367
    iget-wide v1, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseL:D

    iget-wide v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseIncL:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseL:D

    iget-wide v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseR:D

    iget-wide v5, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseIncR:D

    add-double/2addr v3, v5

    iput-wide v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseR:D

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    cmpl-double v7, v1, v5

    if-ltz v7, :cond_10

    sub-double/2addr v1, v5

    .line 368
    iput-wide v1, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseL:D

    :cond_10
    cmpl-double v1, v3, v5

    if-ltz v1, :cond_11

    sub-double/2addr v3, v5

    .line 369
    iput-wide v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseR:D

    .line 370
    :cond_11
    iget-wide v1, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseL:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    add-double/2addr v1, v3

    const-wide v5, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v1, v5

    const-wide v5, 0x3fd6666666666666L    # 0.35

    add-double/2addr v1, v5

    double-to-float v1, v1

    .line 371
    iget-wide v5, v0, Laurabuyfix/AmbientSynth$Synth;->oceanPhaseR:D

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v5, v3

    add-double/2addr v5, v3

    const-wide v2, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v5, v2

    const-wide v2, 0x3fd6666666666666L    # 0.35

    add-double/2addr v5, v2

    double-to-float v2, v5

    .line 372
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteL()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AmbientSynth$Synth;->whiteR()F

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v1

    const v6, 0x3d23d70a    # 0.04f

    add-float/2addr v5, v6

    const v6, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, v2

    const v7, 0x3d23d70a    # 0.04f

    add-float/2addr v6, v7

    .line 374
    iget v7, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp1L:F

    sub-float/2addr v3, v7

    mul-float/2addr v5, v3

    add-float/2addr v7, v5

    iput v7, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp1L:F

    iget v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp2L:F

    const v5, 0x3da3d70a    # 0.08f

    sub-float/2addr v7, v3

    mul-float/2addr v7, v5

    add-float/2addr v3, v7

    iput v3, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp2L:F

    .line 375
    iget v5, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp1R:F

    sub-float/2addr v4, v5

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp1R:F

    iget v4, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp2R:F

    const v6, 0x3da3d70a    # 0.08f

    sub-float/2addr v5, v4

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iput v4, v0, Laurabuyfix/AmbientSynth$Synth;->oceanLp2R:F

    const v5, 0x3f147ae1    # 0.58f

    mul-float v5, v5, p4

    mul-float/2addr v3, v1

    mul-float/2addr v3, v5

    add-float/2addr v11, v3

    mul-float/2addr v4, v2

    mul-float/2addr v4, v5

    add-float/2addr v13, v4

    :cond_12
    mul-float v11, v11, p5

    .line 379
    iput v11, v0, Laurabuyfix/AmbientSynth$Synth;->outL:F

    mul-float v13, v13, p5

    .line 380
    iput v13, v0, Laurabuyfix/AmbientSynth$Synth;->outR:F

    return-void
.end method
