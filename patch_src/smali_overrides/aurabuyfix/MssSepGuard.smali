.class public final Laurabuyfix/MssSepGuard;
.super Ljava/lang/Object;
.source "MssSepGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/MssSepGuard$St;
    }
.end annotation


# static fields
.field private static final CROSS_FRAMES:I = 0x800

.field private static final DRY_RING_FRAMES:I = 0x8000

.field private static final FIFO_CAP_FRAMES:I = 0x8000

.field private static final LOCK:Ljava/lang/Object;

.field private static final PRE_DELAY_44:J = 0x3000L

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Laurabuyfix/MssSepGuard$St;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "MelodySing"

.field private static final TARGET_KEEP_44:J = 0x2000L

.field private static sEmitMethod:Ljava/lang/reflect/Method;

.field private static sEngineField:Ljava/lang/reflect/Field;

.field private static sFifoFramesField:Ljava/lang/reflect/Field;

.field private static sFifoHeadField:Ljava/lang/reflect/Field;

.field private static sReflectInit:Z

.field private static sResetMField:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/MssSepGuard;->sReflectInit:Z

    .line 51
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/MssSepGuard;->LOCK:Ljava/lang/Object;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Laurabuyfix/MssSepGuard;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendDryToRing(Laurabuyfix/MssSepGuard$St;[FI)V
    .locals 11

    .line 231
    iget-object v0, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    if-nez v0, :cond_0

    .line 232
    const/high16 v0, 0x10000

    new-array v0, v0, [F

    iput-object v0, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    .line 234
    :cond_0
    iget-wide v0, p0, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 235
    const-wide/32 v2, 0x8000

    cmp-long v4, v0, v2

    if-gez v4, :cond_6

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-gez v6, :cond_1

    goto :goto_3

    .line 236
    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-ge v4, p2, :cond_5

    .line 237
    int-to-long v5, v4

    add-long/2addr v5, v0

    .line 238
    cmp-long v7, v5, v2

    if-ltz v7, :cond_2

    goto :goto_2

    .line 239
    :cond_2
    mul-int/lit8 v7, v4, 0x2

    .line 240
    array-length v8, p1

    const/4 v9, 0x0

    if-ge v7, v8, :cond_3

    aget v8, p1, v7

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    .line 241
    :goto_1
    add-int/lit8 v7, v7, 0x1

    array-length v10, p1

    if-ge v7, v10, :cond_4

    aget v9, p1, v7

    .line 242
    :cond_4
    long-to-int v6, v5

    mul-int/lit8 v6, v6, 0x2

    .line 243
    iget-object v5, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    aput v8, v5, v6

    .line 244
    iget-object v5, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    add-int/lit8 v6, v6, 0x1

    aput v9, v5, v6

    .line 236
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 246
    :cond_5
    :goto_2
    return-void

    .line 235
    :cond_6
    :goto_3
    return-void
.end method

.method public static emitSafe(Laurabuyfix/MssSingBridge$StreamState;Ljava/nio/ByteBuffer;IIII)V
    .locals 29

    .line 262
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p4

    if-eqz v1, :cond_25

    if-nez v2, :cond_0

    goto/16 :goto_1c

    .line 263
    :cond_0
    if-gtz v3, :cond_1

    return-void

    .line 264
    :cond_1
    const/4 v0, 0x4

    const/4 v5, 0x2

    if-eq v4, v0, :cond_2

    if-eq v4, v5, :cond_2

    return-void

    .line 265
    :cond_2
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->initReflect(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    return-void

    .line 267
    :cond_3
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    .line 268
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v7

    .line 269
    if-ne v4, v0, :cond_4

    const/4 v8, 0x4

    goto :goto_0

    :cond_4
    const/4 v8, 0x2

    :goto_0
    mul-int/lit8 v8, v8, 0x2

    .line 270
    if-lez p3, :cond_5

    move/from16 v9, p3

    goto :goto_1

    :cond_5
    const v9, 0xac44

    .line 273
    :goto_1
    :try_start_0
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;

    move-result-object v10

    .line 274
    monitor-enter v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    .line 276
    :try_start_1
    iget v11, v10, Laurabuyfix/MssSepGuard$St;->sr:I

    const/4 v12, 0x0

    if-eqz v11, :cond_6

    iget v11, v10, Laurabuyfix/MssSepGuard$St;->sr:I

    if-eq v11, v9, :cond_6

    .line 277
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->markUnprimed(Ljava/lang/Object;)V

    .line 278
    sget-object v11, Laurabuyfix/MssSepGuard;->sFifoHeadField:Ljava/lang/reflect/Field;

    invoke-virtual {v11, v1, v12}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 279
    sget-object v11, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    invoke-virtual {v11, v1, v12}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 280
    invoke-static/range {p0 .. p0}, Laurabuyfix/MssSepGuard;->stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;

    move-result-object v11

    .line 281
    monitor-enter v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    .line 282
    :try_start_2
    iput v9, v11, Laurabuyfix/MssSepGuard$St;->sr:I

    .line 283
    monitor-exit v11

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0

    .line 285
    :cond_6
    move-object v11, v10

    :goto_2
    iput v9, v11, Laurabuyfix/MssSepGuard$St;->sr:I

    .line 287
    int-to-long v13, v9

    const-wide/16 v15, 0x3000

    mul-long v15, v15, v13

    const-wide/16 v17, 0x5622

    add-long v15, v15, v17

    const-wide/32 v17, 0xac44

    div-long v15, v15, v17

    .line 288
    mul-int/lit8 v5, v3, 0x2

    invoke-static {v2, v5, v4, v6}, Laurabuyfix/MssSepGuard;->readFloatsAt(Ljava/nio/ByteBuffer;III)[F

    move-result-object v0

    .line 289
    invoke-static {v11, v0, v3}, Laurabuyfix/MssSepGuard;->appendDryToRing(Laurabuyfix/MssSepGuard$St;[FI)V

    .line 291
    move-wide/from16 v20, v13

    iget-wide v12, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 292
    sub-long/2addr v12, v15

    .line 294
    iget-boolean v0, v11, Laurabuyfix/MssSepGuard$St;->primed:Z

    if-nez v0, :cond_d

    .line 295
    const-wide/16 v15, 0x0

    cmp-long v0, v12, v15

    if-gez v0, :cond_7

    .line 297
    new-array v0, v5, [F

    .line 298
    invoke-static {v2, v0, v5, v4, v6}, Laurabuyfix/MssSepGuard;->writeFloatsAt(Ljava/nio/ByteBuffer;[FIII)V

    .line 299
    iget-wide v0, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    int-to-long v3, v3

    add-long/2addr v0, v3

    iput-wide v0, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 300
    monitor-exit v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    .line 434
    :try_start_4
    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 435
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 437
    goto :goto_3

    .line 436
    :catchall_1
    move-exception v0

    .line 300
    :goto_3
    return-void

    .line 303
    :cond_7
    :try_start_5
    sget-object v0, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    int-to-long v14, v0

    .line 304
    mul-long v22, v12, v17

    div-long v22, v22, v20

    .line 305
    move/from16 v24, v8

    move/from16 v25, v9

    iget-wide v8, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    add-long/2addr v8, v14

    .line 307
    iget-boolean v0, v11, Laurabuyfix/MssSepGuard$St;->lastGood:Z

    if-eqz v0, :cond_b

    move/from16 v26, v5

    iget-wide v4, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    const-wide/16 v27, 0x40

    add-long v27, v22, v27

    cmp-long v0, v4, v27

    if-gtz v0, :cond_c

    const-wide/16 v4, 0x2000

    add-long v4, v22, v4

    cmp-long v0, v8, v4

    if-ltz v0, :cond_c

    .line 309
    iget-wide v4, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    sub-long v4, v22, v4

    .line 310
    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-gez v0, :cond_8

    const-wide/16 v4, 0x0

    .line 311
    :cond_8
    cmp-long v0, v4, v14

    if-lez v0, :cond_9

    move-wide v4, v14

    .line 312
    :cond_9
    long-to-int v0, v4

    .line 313
    if-lez v0, :cond_a

    .line 314
    sget-object v8, Laurabuyfix/MssSepGuard;->sFifoHeadField:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    .line 315
    add-int/2addr v8, v0

    const v9, 0x8000

    rem-int/2addr v8, v9

    .line 316
    sget-object v9, Laurabuyfix/MssSepGuard;->sFifoHeadField:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v1, v8}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 317
    sget-object v8, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    long-to-int v9, v14

    sub-int/2addr v9, v0

    invoke-virtual {v8, v1, v9}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 318
    iget-wide v8, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    add-long/2addr v8, v4

    iput-wide v8, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    .line 320
    :cond_a
    const/4 v4, 0x1

    iput-boolean v4, v11, Laurabuyfix/MssSepGuard$St;->primed:Z

    .line 321
    const/4 v4, 0x0

    iput v4, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    .line 322
    const/16 v0, 0x800

    iput v0, v11, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    .line 323
    const-wide/16 v4, 0x0

    iput-wide v4, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    .line 324
    const-string v0, "MelodySing"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "aligned prime outSongMs="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide/16 v8, 0x3e8

    mul-long v12, v12, v8

    div-long v12, v12, v20

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " headPos44="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v8, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " fifoFrames="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    .line 326
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 324
    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    move/from16 v4, p4

    move/from16 v5, v26

    goto :goto_5

    .line 307
    :cond_b
    move/from16 v26, v5

    .line 329
    :cond_c
    invoke-static {v11, v12, v13, v3}, Laurabuyfix/MssSepGuard;->readDryFromRing(Laurabuyfix/MssSepGuard$St;JI)[F

    move-result-object v0

    .line 330
    move/from16 v4, p4

    move/from16 v5, v26

    invoke-static {v2, v0, v5, v4, v6}, Laurabuyfix/MssSepGuard;->writeFloatsAt(Ljava/nio/ByteBuffer;[FIII)V

    .line 331
    iget-wide v0, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    int-to-long v3, v3

    add-long/2addr v0, v3

    iput-wide v0, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 332
    monitor-exit v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    .line 434
    :try_start_6
    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 435
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 437
    goto :goto_4

    .line 436
    :catchall_2
    move-exception v0

    .line 332
    :goto_4
    return-void

    .line 294
    :cond_d
    move/from16 v24, v8

    move/from16 v25, v9

    .line 340
    :goto_5
    :try_start_7
    iget-object v0, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    const/high16 v8, 0x10000

    if-nez v0, :cond_e

    .line 341
    new-array v0, v8, [F

    iput-object v0, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    .line 343
    :cond_e
    nop

    .line 345
    add-int/lit16 v0, v3, 0x800

    iget v9, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    sub-int/2addr v0, v9

    .line 346
    if-lez v0, :cond_16

    .line 347
    if-ge v0, v3, :cond_f

    move v0, v3

    .line 348
    :cond_f
    const/16 v9, 0x3e80

    if-le v0, v9, :cond_10

    const/16 v0, 0x3e80

    .line 349
    :cond_10
    mul-int v9, v0, v24

    .line 350
    if-ge v9, v8, :cond_11

    goto :goto_6

    :cond_11
    move v8, v9

    .line 351
    :goto_6
    :try_start_8
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 352
    sget-object v12, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 353
    sget-object v12, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v12
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 355
    :try_start_9
    sget-object v13, Laurabuyfix/MssSepGuard;->sEmitMethod:Ljava/lang/reflect/Method;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 356
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move/from16 v22, v7

    const/4 v7, 0x6

    :try_start_a
    new-array v7, v7, [Ljava/lang/Object;

    const/16 v23, 0x0

    aput-object v1, v7, v23

    const/16 v16, 0x1

    aput-object v9, v7, v16

    const/16 v23, 0x2

    aput-object v0, v7, v23

    const/4 v0, 0x3

    aput-object v14, v7, v0

    const/4 v0, 0x4

    aput-object v15, v7, v0

    const/4 v0, 0x5

    aput-object v8, v7, v0

    .line 355
    const/4 v0, 0x0

    invoke-virtual {v13, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 359
    goto :goto_8

    .line 357
    :catchall_3
    move-exception v0

    goto :goto_7

    :catchall_4
    move-exception v0

    move/from16 v22, v7

    .line 358
    :goto_7
    :try_start_b
    const-string v7, "MelodySing"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "emitFifoToBuf invoke failed: "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    :goto_8
    sget-object v0, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 361
    sub-int/2addr v12, v0

    .line 362
    if-lez v12, :cond_12

    iget-wide v0, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    int-to-long v7, v12

    add-long/2addr v0, v7

    iput-wide v0, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    .line 364
    :cond_12
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    div-int v0, v0, v24

    .line 365
    if-gez v0, :cond_13

    const/4 v0, 0x0

    .line 366
    :cond_13
    iget-object v1, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    array-length v1, v1

    const/4 v7, 0x2

    div-int/2addr v1, v7

    iget v7, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    sub-int/2addr v1, v7

    .line 367
    if-ge v0, v1, :cond_14

    goto :goto_9

    :cond_14
    move v0, v1

    .line 368
    :goto_9
    if-lez v0, :cond_17

    .line 369
    const/4 v1, 0x2

    mul-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    invoke-static {v9, v0, v4, v1}, Laurabuyfix/MssSepGuard;->readFloatsAt(Ljava/nio/ByteBuffer;III)[F

    move-result-object v7

    .line 370
    array-length v1, v7

    if-ge v0, v1, :cond_15

    goto :goto_a

    :cond_15
    array-length v0, v7

    .line 371
    :goto_a
    iget-object v1, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    iget v8, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    const/4 v9, 0x2

    mul-int/lit8 v8, v8, 0x2

    const/4 v12, 0x0

    invoke-static {v7, v12, v1, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 372
    iget v1, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    div-int/2addr v0, v9

    add-int/2addr v1, v0

    iput v1, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    goto :goto_b

    .line 429
    :catchall_5
    move-exception v0

    move/from16 v22, v7

    goto/16 :goto_15

    .line 346
    :cond_16
    move/from16 v22, v7

    .line 378
    :cond_17
    :goto_b
    iget-wide v0, v11, Laurabuyfix/MssSepGuard$St;->headPos44:J

    iget v7, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    int-to-double v7, v7

    const-wide v12, 0x40e5888000000000L    # 44100.0

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v12

    move/from16 v9, v25

    int-to-double v12, v9

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v12

    :try_start_c
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    sub-long/2addr v0, v7

    .line 380
    new-array v7, v5, [F

    .line 381
    iget v8, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    if-ge v8, v3, :cond_18

    iget v8, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_c

    :cond_18
    move v8, v3

    .line 382
    :goto_c
    if-lez v8, :cond_1a

    .line 383
    :try_start_d
    iget-object v9, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    mul-int/lit8 v12, v8, 0x2

    const/4 v13, 0x0

    invoke-static {v9, v13, v7, v13, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 384
    iget v9, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    sub-int/2addr v9, v8

    .line 385
    if-lez v9, :cond_19

    .line 386
    iget-object v13, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    iget-object v14, v11, Laurabuyfix/MssSepGuard$St;->outCarry:[F

    mul-int/lit8 v15, v9, 0x2

    const/4 v2, 0x0

    invoke-static {v13, v12, v14, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_d

    .line 385
    :cond_19
    const/4 v2, 0x0

    .line 388
    :goto_d
    iput v9, v11, Laurabuyfix/MssSepGuard$St;->carryLen:I

    goto :goto_e

    .line 429
    :catchall_6
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_16

    .line 382
    :cond_1a
    const/4 v2, 0x0

    .line 391
    :goto_e
    if-ge v8, v3, :cond_1e

    .line 393
    iget-wide v12, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    const-wide/16 v14, 0x1

    add-long/2addr v12, v14

    iput-wide v12, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    .line 394
    const/16 v9, 0x40

    if-ge v8, v9, :cond_1b

    move v9, v8

    .line 395
    :cond_1b
    const/4 v12, 0x0

    :goto_f
    if-ge v12, v9, :cond_1c

    .line 396
    sub-int v13, v9, v12

    int-to-float v13, v13

    add-int/lit8 v14, v9, 0x1

    int-to-float v14, v14

    div-float/2addr v13, v14

    .line 397
    sub-int v14, v8, v9

    add-int/2addr v14, v12

    const/4 v15, 0x2

    mul-int/lit8 v14, v14, 0x2

    .line 398
    aget v19, v7, v14

    mul-float v19, v19, v13

    aput v19, v7, v14

    .line 399
    add-int/lit8 v14, v14, 0x1

    aget v19, v7, v14

    mul-float v19, v19, v13

    aput v19, v7, v14

    .line 395
    add-int/lit8 v12, v12, 0x1

    goto :goto_f

    .line 401
    :cond_1c
    iget-wide v12, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    const-wide/16 v14, 0x5

    cmp-long v9, v12, v14

    if-lez v9, :cond_1d

    iget-wide v12, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    const-wide/16 v14, 0x32

    rem-long/2addr v12, v14

    const-wide/16 v14, 0x0

    cmp-long v9, v12, v14

    if-nez v9, :cond_1e

    .line 402
    :cond_1d
    const-string v9, "MelodySing"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "fifo underrun (monotonic) #"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-wide v13, v11, Laurabuyfix/MssSepGuard$St;->underrunCount:J

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " avail="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, " need="

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    :cond_1e
    iget v8, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    iget v9, v11, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    if-ge v8, v9, :cond_23

    .line 408
    mul-long v0, v0, v20

    div-long v0, v0, v17

    .line 409
    invoke-static {v11, v0, v1, v3}, Laurabuyfix/MssSepGuard;->readDryFromRing(Laurabuyfix/MssSepGuard$St;JI)[F

    move-result-object v0

    .line 410
    iget v1, v11, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    if-lez v1, :cond_1f

    iget v1, v11, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    goto :goto_10

    :cond_1f
    const/4 v1, 0x1

    .line 411
    :goto_10
    const/4 v12, 0x0

    :goto_11
    if-ge v12, v5, :cond_22

    .line 412
    shr-int/lit8 v2, v12, 0x1

    .line 413
    iget v8, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    add-int/2addr v8, v2

    .line 414
    const/high16 v2, 0x3f800000    # 1.0f

    if-lt v8, v1, :cond_20

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_20
    if-gtz v8, :cond_21

    const/4 v8, 0x0

    goto :goto_12

    :cond_21
    int-to-float v8, v8

    int-to-float v9, v1

    div-float/2addr v8, v9

    .line 415
    :goto_12
    aget v9, v0, v12

    sub-float/2addr v2, v8

    mul-float v9, v9, v2

    aget v2, v7, v12

    mul-float v2, v2, v8

    add-float/2addr v9, v2

    aput v9, v7, v12

    .line 411
    add-int/lit8 v12, v12, 0x1

    goto :goto_11

    .line 417
    :cond_22
    iget v0, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    add-int/2addr v0, v3

    iput v0, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    .line 418
    iget v0, v11, Laurabuyfix/MssSepGuard$St;->crossDone:I

    iget v1, v11, Laurabuyfix/MssSepGuard$St;->crossTotal:I

    if-lt v0, v1, :cond_24

    iget-boolean v0, v11, Laurabuyfix/MssSepGuard$St;->loggedActive:Z

    if-nez v0, :cond_24

    .line 419
    const/4 v1, 0x1

    iput-boolean v1, v11, Laurabuyfix/MssSepGuard$St;->loggedActive:Z

    .line 420
    const-string v0, "MelodySing"

    const-string v1, "separation ACTIVE (aligned crossfade complete)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    .line 422
    :cond_23
    iget-boolean v0, v11, Laurabuyfix/MssSepGuard$St;->loggedActive:Z

    if-nez v0, :cond_24

    .line 423
    const/4 v1, 0x1

    iput-boolean v1, v11, Laurabuyfix/MssSepGuard$St;->loggedActive:Z

    .line 424
    const-string v0, "MelodySing"

    const-string v1, "separation ACTIVE (steady monotonic)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_14

    .line 422
    :cond_24
    :goto_13
    nop

    .line 427
    :goto_14
    move-object/from16 v1, p1

    :try_start_e
    invoke-static {v1, v7, v5, v4, v6}, Laurabuyfix/MssSepGuard;->writeFloatsAt(Ljava/nio/ByteBuffer;[FIII)V

    .line 428
    iget-wide v4, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    int-to-long v2, v3

    add-long/2addr v4, v2

    iput-wide v4, v11, Laurabuyfix/MssSepGuard$St;->outSlotSr:J

    .line 429
    monitor-exit v10
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 434
    move/from16 v2, v22

    :try_start_f
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 435
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_19

    .line 429
    :catchall_7
    move-exception v0

    goto :goto_16

    :catchall_8
    move-exception v0

    :goto_15
    move-object v1, v2

    :goto_16
    move/from16 v2, v22

    goto :goto_17

    :catchall_9
    move-exception v0

    move-object v1, v2

    move v2, v7

    :goto_17
    :try_start_10
    monitor-exit v10
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    :try_start_11
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 430
    :catchall_a
    move-exception v0

    goto :goto_18

    .line 429
    :catchall_b
    move-exception v0

    goto :goto_17

    .line 430
    :catchall_c
    move-exception v0

    move-object v1, v2

    move v2, v7

    .line 431
    :goto_18
    :try_start_12
    const-string v3, "MelodySing"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "emitSafe guard err: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    .line 434
    :try_start_13
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 435
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    .line 437
    :goto_19
    goto :goto_1a

    .line 436
    :catchall_d
    move-exception v0

    .line 438
    nop

    .line 439
    :goto_1a
    return-void

    .line 433
    :catchall_e
    move-exception v0

    move-object v3, v0

    .line 434
    :try_start_14
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 435
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    .line 437
    goto :goto_1b

    .line 436
    :catchall_f
    move-exception v0

    .line 438
    :goto_1b
    throw v3

    .line 262
    :cond_25
    :goto_1c
    return-void
.end method

.method private static initReflect(Ljava/lang/Object;)Z
    .locals 8

    .line 99
    sget-boolean p0, Laurabuyfix/MssSepGuard;->sReflectInit:Z

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    sget-object p0, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_1

    sget-object p0, Laurabuyfix/MssSepGuard;->sFifoHeadField:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_1

    sget-object p0, Laurabuyfix/MssSepGuard;->sEmitMethod:Ljava/lang/reflect/Method;

    if-nez p0, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    return v0

    .line 101
    :cond_1
    :goto_0
    const/4 p0, 0x0

    :try_start_0
    const-string v1, "aurabuyfix.MssSingBridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 102
    const-string v2, "aurabuyfix.MssSingBridge$StreamState"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 103
    const-string v3, "fifoFrames"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 104
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 105
    const-string v4, "fifoHead"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 106
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 107
    const-string v5, "emitFifoToBuf"

    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/Class;

    aput-object v2, v6, p0

    const-class v2, Ljava/nio/ByteBuffer;

    aput-object v2, v6, v0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v2, v6, v7

    const/4 v7, 0x3

    aput-object v2, v6, v7

    const/4 v7, 0x4

    aput-object v2, v6, v7

    const/4 v7, 0x5

    aput-object v2, v6, v7

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 109
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 110
    sput-object v3, Laurabuyfix/MssSepGuard;->sFifoFramesField:Ljava/lang/reflect/Field;

    .line 111
    sput-object v4, Laurabuyfix/MssSepGuard;->sFifoHeadField:Ljava/lang/reflect/Field;

    .line 112
    sput-object v2, Laurabuyfix/MssSepGuard;->sEmitMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 114
    const/4 v2, 0x0

    :try_start_1
    const-string v3, "sEngine"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 115
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 116
    sput-object v3, Laurabuyfix/MssSepGuard;->sEngineField:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 119
    goto :goto_1

    .line 117
    :catchall_0
    move-exception v3

    .line 118
    :try_start_2
    sput-object v2, Laurabuyfix/MssSepGuard;->sEngineField:Ljava/lang/reflect/Field;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 121
    :goto_1
    :try_start_3
    const-string v3, "sResetM"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 122
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 123
    sput-object v1, Laurabuyfix/MssSepGuard;->sResetMField:Ljava/lang/reflect/Field;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 126
    goto :goto_2

    .line 124
    :catchall_1
    move-exception v1

    .line 125
    :try_start_4
    sput-object v2, Laurabuyfix/MssSepGuard;->sResetMField:Ljava/lang/reflect/Field;

    .line 127
    :goto_2
    sput-boolean v0, Laurabuyfix/MssSepGuard;->sReflectInit:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 128
    return v0

    .line 129
    :catchall_2
    move-exception v0

    .line 130
    return p0
.end method

.method public static markGoodBlock(Ljava/lang/Object;)V
    .locals 1

    .line 164
    if-nez p0, :cond_0

    return-void

    .line 165
    :cond_0
    invoke-static {p0}, Laurabuyfix/MssSepGuard;->stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;

    move-result-object p0

    .line 166
    monitor-enter p0

    .line 167
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Laurabuyfix/MssSepGuard$St;->lastGood:Z

    .line 168
    monitor-exit p0

    .line 169
    return-void

    .line 168
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static markUnprimed(Ljava/lang/Object;)V
    .locals 2

    .line 137
    if-nez p0, :cond_0

    return-void

    .line 138
    :cond_0
    sget-object v0, Laurabuyfix/MssSepGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 139
    :try_start_0
    sget-object v1, Laurabuyfix/MssSepGuard;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 144
    :try_start_1
    invoke-static {p0}, Laurabuyfix/MssSepGuard;->initReflect(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Laurabuyfix/MssSepGuard;->sEngineField:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_1

    sget-object p0, Laurabuyfix/MssSepGuard;->sResetMField:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_1

    .line 145
    sget-object p0, Laurabuyfix/MssSepGuard;->sEngineField:Ljava/lang/reflect/Field;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 146
    sget-object v1, Laurabuyfix/MssSepGuard;->sResetMField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 147
    if-eqz p0, :cond_1

    instance-of v1, v0, Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1

    .line 148
    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 152
    :cond_1
    goto :goto_0

    .line 151
    :catchall_0
    move-exception p0

    .line 153
    :goto_0
    return-void

    .line 140
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static markZeroBlock(Ljava/lang/Object;)V
    .locals 1

    .line 156
    if-nez p0, :cond_0

    return-void

    .line 157
    :cond_0
    invoke-static {p0}, Laurabuyfix/MssSepGuard;->stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;

    move-result-object p0

    .line 158
    monitor-enter p0

    .line 159
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Laurabuyfix/MssSepGuard$St;->lastGood:Z

    .line 160
    monitor-exit p0

    .line 161
    return-void

    .line 160
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static readDryFromRing(Laurabuyfix/MssSepGuard$St;JI)[F
    .locals 9

    .line 249
    mul-int/lit8 v0, p3, 0x2

    new-array v0, v0, [F

    .line 250
    iget-object v1, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    if-eqz v1, :cond_4

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    goto :goto_2

    .line 251
    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-ge v3, p3, :cond_3

    .line 252
    int-to-long v4, v3

    add-long/2addr v4, p1

    .line 253
    cmp-long v6, v4, v1

    if-ltz v6, :cond_2

    const-wide/32 v6, 0x8000

    cmp-long v8, v4, v6

    if-ltz v8, :cond_1

    goto :goto_1

    .line 254
    :cond_1
    long-to-int v5, v4

    mul-int/lit8 v5, v5, 0x2

    .line 255
    mul-int/lit8 v4, v3, 0x2

    iget-object v6, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    aget v6, v6, v5

    aput v6, v0, v4

    .line 256
    add-int/lit8 v4, v4, 0x1

    iget-object v6, p0, Laurabuyfix/MssSepGuard$St;->dryRing:[F

    add-int/lit8 v5, v5, 0x1

    aget v5, v6, v5

    aput v5, v0, v4

    .line 251
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 258
    :cond_3
    return-object v0

    .line 250
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static readFloatsAt(Ljava/nio/ByteBuffer;III)[F
    .locals 2

    .line 181
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 182
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 183
    const/4 v0, 0x0

    if-gez p3, :cond_0

    const/4 p3, 0x0

    .line 184
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    if-le p3, v1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p3

    .line 185
    :cond_1
    invoke-virtual {p0, p3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 186
    const/4 p3, 0x4

    if-ne p2, p3, :cond_3

    .line 187
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    .line 188
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 189
    if-gez p1, :cond_2

    const/4 p1, 0x0

    .line 190
    :cond_2
    new-array p2, p1, [F

    .line 191
    invoke-virtual {p0, p2, v0, p1}, Ljava/nio/FloatBuffer;->get([FII)Ljava/nio/FloatBuffer;

    .line 192
    return-object p2

    .line 194
    :cond_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    .line 195
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->remaining()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 196
    if-gez p1, :cond_4

    const/4 p1, 0x0

    .line 197
    :cond_4
    new-array p2, p1, [S

    .line 198
    invoke-virtual {p0, p2, v0, p1}, Ljava/nio/ShortBuffer;->get([SII)Ljava/nio/ShortBuffer;

    .line 199
    new-array p0, p1, [F

    .line 200
    nop

    :goto_0
    if-ge v0, p1, :cond_5

    aget-short p3, p2, v0

    int-to-float p3, p3

    const/high16 v1, 0x47000000    # 32768.0f

    div-float/2addr p3, v1

    aput p3, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 201
    :cond_5
    return-object p0
.end method

.method public static shouldPushFifo(Ljava/lang/Object;)Z
    .locals 2

    .line 172
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 173
    :cond_0
    invoke-static {p0}, Laurabuyfix/MssSepGuard;->stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;

    move-result-object p0

    .line 174
    monitor-enter p0

    .line 175
    :try_start_0
    iget-boolean v1, p0, Laurabuyfix/MssSepGuard$St;->primed:Z

    if-eqz v1, :cond_1

    monitor-exit p0

    return v0

    .line 176
    :cond_1
    iget-boolean v0, p0, Laurabuyfix/MssSepGuard$St;->lastGood:Z

    monitor-exit p0

    return v0

    .line 177
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static stFor(Ljava/lang/Object;)Laurabuyfix/MssSepGuard$St;
    .locals 3

    .line 88
    sget-object v0, Laurabuyfix/MssSepGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_0
    sget-object v1, Laurabuyfix/MssSepGuard;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/MssSepGuard$St;

    .line 90
    if-nez v1, :cond_0

    .line 91
    new-instance v1, Laurabuyfix/MssSepGuard$St;

    invoke-direct {v1}, Laurabuyfix/MssSepGuard$St;-><init>()V

    .line 92
    sget-object v2, Laurabuyfix/MssSepGuard;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_0
    monitor-exit v0

    return-object v1

    .line 95
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static writeFloatsAt(Ljava/nio/ByteBuffer;[FIII)V
    .locals 3

    .line 206
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 207
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 208
    const/4 v0, 0x0

    if-gez p4, :cond_0

    const/4 p4, 0x0

    .line 209
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    if-le p4, v1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p4

    .line 210
    :cond_1
    invoke-virtual {p0, p4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 211
    const/4 p4, 0x4

    if-ne p3, p4, :cond_3

    .line 212
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    .line 213
    array-length p3, p1

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 214
    if-lez p2, :cond_2

    invoke-virtual {p0, p1, v0, p2}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 215
    :cond_2
    goto :goto_2

    .line 216
    :cond_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    .line 217
    array-length p3, p1

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->remaining()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 218
    if-gtz p2, :cond_4

    return-void

    .line 219
    :cond_4
    new-array p3, p2, [S

    .line 220
    const/4 p4, 0x0

    :goto_0
    if-ge p4, p2, :cond_7

    .line 221
    aget v1, p1, p4

    .line 222
    const/high16 v2, -0x40800000    # -1.0f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_5

    const/16 v1, -0x8000

    aput-short v1, p3, p4

    goto :goto_1

    .line 223
    :cond_5
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_6

    const/16 v1, 0x7fff

    aput-short v1, p3, p4

    goto :goto_1

    .line 224
    :cond_6
    const v2, 0x46fffe00    # 32767.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    int-to-short v1, v1

    aput-short v1, p3, p4

    .line 220
    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 226
    :cond_7
    invoke-virtual {p0, p3, v0, p2}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;

    .line 228
    :goto_2
    return-void
.end method
