.class public final Laurabuyfix/TopBlur;
.super Ljava/lang/Object;
.source "TopBlur.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/TopBlur$BarState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraTopBlur"

.field private static final sCaptureLock:Ljava/lang/Object;

.field private static final sCapturing:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sDecorView:Landroid/view/View;

.field private static volatile sGlassProgress:F

.field private static sHwCanvasPath:[Ljava/lang/reflect/Field;

.field private static volatile sLastComposeMs:J

.field private static volatile sLastDiagMs:J

.field private static volatile sLoggedFirstDraw:Z

.field private static volatile sLoggedSentinel:Z

.field private static final sProbed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile sProgress:F

.field private static volatile sSentinelUntilMs:J

.field private static volatile sSizeMethod:Ljava/lang/reflect/Method;

.field private static volatile sSizeMethodTried:Z

.field private static final sStates:Ljava/util/Map;
.field private static sSolidBgPaint:Landroid/graphics/Paint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Laurabuyfix/TopBlur$BarState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 41
    new-instance v0, Laurabuyfix/TopBlur$1;

    invoke-direct {v0}, Laurabuyfix/TopBlur$1;-><init>()V

    sput-object v0, Laurabuyfix/TopBlur;->sCapturing:Ljava/lang/ThreadLocal;

    const/4 v0, 0x0

    .line 49
    sput v0, Laurabuyfix/TopBlur;->sProgress:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 51
    sput v0, Laurabuyfix/TopBlur;->sGlassProgress:F

    const-wide/16 v0, 0x0

    .line 52
    sput-wide v0, Laurabuyfix/TopBlur;->sLastComposeMs:J

    .line 53
    sput-wide v0, Laurabuyfix/TopBlur;->sSentinelUntilMs:J

    const/4 v2, 0x0

    .line 54
    sput-boolean v2, Laurabuyfix/TopBlur;->sLoggedSentinel:Z

    .line 55
    sput-boolean v2, Laurabuyfix/TopBlur;->sLoggedFirstDraw:Z

    .line 56
    sput-wide v0, Laurabuyfix/TopBlur;->sLastDiagMs:J

    .line 137
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Laurabuyfix/TopBlur;->sStates:Ljava/util/Map;

    .line 138
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Laurabuyfix/TopBlur;->sCaptureLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 139
    sput-object v0, Laurabuyfix/TopBlur;->sDecorView:Landroid/view/View;

    .line 140
    sput-object v0, Laurabuyfix/TopBlur;->sSizeMethod:Ljava/lang/reflect/Method;

    .line 141
    sput-boolean v2, Laurabuyfix/TopBlur;->sSizeMethodTried:Z

    .line 173
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v1, Laurabuyfix/TopBlur;->sProbed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 351
    sput-object v0, Laurabuyfix/TopBlur;->sHwCanvasPath:[Ljava/lang/reflect/Field;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildOut(Laurabuyfix/TopBlur$BarState;IIZZ)V
    .locals 3

    .line 436
    iget-object p3, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    if-nez p3, :cond_0

    new-instance p3, Landroid/graphics/RenderNode;

    const-string v0, "AuraTopBlurOutSafe"

    invoke-direct {p3, v0}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    .line 437
    :cond_0
    iget-object p3, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    const/4 v0, 0x0

    invoke-virtual {p3, v0, v0, p1, p2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 439
    iget p3, p0, Laurabuyfix/TopBlur$BarState;->lastRadius:F

    const/high16 v1, 0x42380000    # 22.0f

    cmpl-float p3, p3, v1

    if-eqz p3, :cond_1

    .line 440
    iget-object p3, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, v1, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 441
    iput v1, p0, Laurabuyfix/TopBlur$BarState;->lastRadius:F

    .line 443
    :cond_1
    iget-object p3, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    invoke-virtual {p3}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object p3

    .line 445
    :try_start_0
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    if-eqz p4, :cond_2

    .line 446
    iget-object p4, p0, Laurabuyfix/TopBlur$BarState;->bmp:Landroid/graphics/Bitmap;

    if-eqz p4, :cond_2

    iget-object p4, p0, Laurabuyfix/TopBlur$BarState;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p4

    if-nez p4, :cond_2

    .line 448
    iget-object p4, p0, Laurabuyfix/TopBlur$BarState;->bmp:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0, v0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p1, p0, Laurabuyfix/TopBlur$BarState;->bmpPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p3, p4, p2, v1, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 451
    :cond_2
    iget-object p0, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 452
    throw p1
.end method

.method private static dfsHwCanvas(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/IdentityHashMap;I)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/reflect/Field;",
            ">;",
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;I)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_f

    const/4 v1, 0x6

    if-gt p3, v1, :cond_f

    .line 380
    invoke-virtual {p2, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 381
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p0, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 383
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "java."

    .line 384
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    const-string v4, "kotlin."

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f

    instance-of v2, p0, Ljava/util/Collection;

    if-nez v2, :cond_f

    instance-of v2, p0, Ljava/util/Map;

    if-nez v2, :cond_f

    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_1

    goto/16 :goto_6

    :cond_1
    move-object v2, v1

    :goto_0
    const/4 v5, 0x1

    if-eqz v2, :cond_5

    .line 385
    const-class v6, Ljava/lang/Object;

    if-eq v2, v6, :cond_5

    .line 387
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    move v8, v0

    :goto_1
    if-ge v8, v7, :cond_4

    aget-object v9, v6, v8

    .line 388
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_2

    .line 389
    :cond_2
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v10

    const-class v11, Landroid/graphics/Canvas;

    if-ne v10, v11, :cond_3

    .line 390
    invoke-virtual {v9, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 391
    invoke-virtual {v9, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    .line 392
    instance-of v11, v10, Landroid/graphics/Canvas;

    if-eqz v11, :cond_3

    check-cast v10, Landroid/graphics/Canvas;

    invoke-virtual {v10}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 393
    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v5

    :cond_3
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 385
    :catchall_0
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_0

    :cond_5
    :goto_3
    if-eqz v1, :cond_f

    .line 400
    const-class v2, Ljava/lang/Object;

    if-eq v1, v2, :cond_f

    .line 402
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 403
    array-length v6, v2

    move v7, v0

    :goto_4
    if-ge v7, v6, :cond_e

    aget-object v8, v2, v7

    .line 404
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v9

    .line 405
    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-nez v10, :cond_d

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isTransient(I)Z

    move-result v9

    if-eqz v9, :cond_6

    goto/16 :goto_5

    .line 406
    :cond_6
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v9

    .line 407
    invoke-virtual {v9}, Ljava/lang/Class;->isPrimitive()Z

    move-result v10

    if-nez v10, :cond_d

    const-class v10, Ljava/lang/String;

    if-eq v9, v10, :cond_d

    invoke-virtual {v9}, Ljava/lang/Class;->isEnum()Z

    move-result v10

    if-nez v10, :cond_d

    invoke-virtual {v9}, Ljava/lang/Class;->isArray()Z

    move-result v10

    if-eqz v10, :cond_7

    goto :goto_5

    .line 408
    :cond_7
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_d

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    goto :goto_5

    .line 409
    :cond_8
    const-class v10, Landroid/view/View;

    invoke-virtual {v10, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_5

    .line 410
    :cond_9
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "android.graphics.Paint"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_d

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "android.graphics.Path"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    goto :goto_5

    .line 412
    :cond_a
    :try_start_2
    invoke-virtual {v8, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 413
    invoke-virtual {v8, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_d

    .line 414
    invoke-virtual {p2, v9}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    goto :goto_5

    .line 415
    :cond_b
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, p3, 0x1

    .line 416
    invoke-static {v9, p1, p2, v8}, Laurabuyfix/TopBlur;->dfsHwCanvas(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/IdentityHashMap;I)Z

    move-result v8

    if-eqz v8, :cond_c

    return v5

    .line 417
    :cond_c
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_d
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_4

    .line 400
    :catchall_2
    :cond_e
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto/16 :goto_3

    :cond_f
    :goto_6
    return v0
.end method

.method private static diag(Ljava/lang/String;)V
    .locals 6

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 60
    sget-wide v2, Laurabuyfix/TopBlur;->sLastDiagMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 61
    sput-wide v0, Laurabuyfix/TopBlur;->sLastDiagMs:J

    const-string v0, "AuraTopBlur"

    .line 62
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static drawOut(Landroid/graphics/Canvas;Laurabuyfix/TopBlur$BarState;II)V
    .locals 20

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    .line 456
    iget-object v1, v0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    if-nez v1, :cond_0

    return-void

    .line 457
    :cond_0
    iget-boolean v8, v0, Laurabuyfix/TopBlur$BarState;->lastDark:Z

    .line 459
    sget v1, Laurabuyfix/TopBlur;->sGlassProgress:F

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_1

    goto :cond_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_2

    move v9, v2

    goto :goto_0

    :cond_2
    move v9, v2

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 v1, p2

    int-to-float v10, v1

    move/from16 v1, p3

    int-to-float v15, v1

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v4, v10

    move v5, v15

    .line 463
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v6

    .line 465
    :try_start_0
    iget-object v1, v0, Laurabuyfix/TopBlur$BarState;->outNode:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    const v5, 0x141820

    if-eqz v8, :cond_3

    const v1, -0x19ebe7e0

    const v2, -0x33ebe7e0    # -3.8822016E7f

    .line 466
    filled-new-array {v1, v2, v5}, [I

    move-result-object v1

    goto :goto_1

    :cond_3
    const v1, -0x170b0905

    const v2, -0x2d0b0905

    const v3, 0xf4f6fb

    filled-new-array {v1, v2, v3}, [I

    move-result-object v1

    :goto_1
    move-object/from16 v16, v1

    .line 469
    iget-object v1, v0, Laurabuyfix/TopBlur$BarState;->maskPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v3, 0x3

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v2

    move/from16 v19, v15

    move-object/from16 v17, v4

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v4, 0xffffff

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v15, 0x2

    if-eqz v8, :cond_4

    new-array v11, v3, [I

    const v12, 0xf6141820

    .line 472
    invoke-static {v12, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v12

    aput v12, v11, v2

    const v2, 0xee141820

    invoke-static {v2, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v2

    aput v2, v11, v1

    const v12, 0xd0141820

    aput v12, v11, v15

    goto :goto_2

    :cond_4
    new-array v11, v3, [I

    const v12, 0xf6ffffff

    .line 473
    invoke-static {v12, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v12

    aput v12, v11, v2

    const v2, 0xeeffffff

    invoke-static {v2, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v2

    aput v2, v11, v1

    const v12, 0xd0ffffff

    aput v12, v11, v15

    :goto_2
    move-object/from16 v16, v11

    .line 474
    iget-object v1, v0, Laurabuyfix/TopBlur$BarState;->maskPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-array v3, v3, [F

    fill-array-data v3, :array_1

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v2

    move/from16 v15, v19

    move-object/from16 v17, v3

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 475
    iget-object v11, v0, Laurabuyfix/TopBlur$BarState;->maskPaint:Landroid/graphics/Paint;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v1, p0

    move v12, v4

    move v4, v10

    move v13, v5

    move/from16 v5, v19

    move v14, v6

    move-object v6, v11

    :try_start_1
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 477
    invoke-virtual {v7, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 480
    iget-object v1, v0, Laurabuyfix/TopBlur$BarState;->tintPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v14, 0x0

    if-eqz v8, :cond_5

    const v5, 0x2e141820

    .line 481
    invoke-static {v5, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v5

    filled-new-array {v5, v13}, [I

    move-result-object v5

    goto :goto_3

    :cond_5
    const v5, 0x2effffff

    invoke-static {v5, v9}, Laurabuyfix/TopBlur;->mulAlpha(IF)I

    move-result v5

    filled-new-array {v5, v12}, [I

    move-result-object v5

    :goto_3
    move-object/from16 v16, v5

    const/4 v5, 0x2

    new-array v5, v5, [F

    fill-array-data v5, :array_2

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v2

    move v12, v3

    move v13, v4

    move/from16 v15, v19

    move-object/from16 v17, v5

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 480
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 483
    iget-object v6, v0, Laurabuyfix/TopBlur$BarState;->tintPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v4, v10

    move/from16 v5, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move v14, v6

    .line 477
    :goto_4
    invoke-virtual {v7, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 478
    throw v0

    :array_0
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f51eb85    # 0.65f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static findHardwareCanvas(Ljava/lang/Object;Ljava/util/IdentityHashMap;I)Landroid/graphics/Canvas;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;I)",
            "Landroid/graphics/Canvas;"
        }
    .end annotation

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 355
    :cond_0
    sget-object p2, Laurabuyfix/TopBlur;->sHwCanvasPath:[Ljava/lang/reflect/Field;

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 358
    array-length v1, p2

    move-object v3, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p2, v2

    if-nez v3, :cond_1

    goto :goto_1

    .line 360
    :cond_1
    :try_start_0
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-object v3, p1

    .line 362
    :cond_2
    :goto_1
    instance-of p2, v3, Landroid/graphics/Canvas;

    if-eqz p2, :cond_3

    check-cast v3, Landroid/graphics/Canvas;

    invoke-virtual {v3}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result p2

    if-eqz p2, :cond_3

    return-object v3

    .line 363
    :cond_3
    sput-object p1, Laurabuyfix/TopBlur;->sHwCanvasPath:[Ljava/lang/reflect/Field;

    .line 365
    :cond_4
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 366
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {p0, p2, v1, v0}, Laurabuyfix/TopBlur;->dfsHwCanvas(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/IdentityHashMap;I)Z

    move-result v1

    if-eqz v1, :cond_6

    new-array v1, v0, [Ljava/lang/reflect/Field;

    .line 367
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/reflect/Field;

    sput-object p2, Laurabuyfix/TopBlur;->sHwCanvasPath:[Ljava/lang/reflect/Field;

    .line 369
    array-length v1, p2

    :goto_2
    if-ge v0, v1, :cond_5

    aget-object v2, p2, v0

    invoke-static {v2, p0}, Laurabuyfix/TopBlur;->getF(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 370
    :cond_5
    instance-of p2, p0, Landroid/graphics/Canvas;

    if-eqz p2, :cond_6

    check-cast p0, Landroid/graphics/Canvas;

    return-object p0

    :cond_6
    return-object p1
.end method

.method private static getF(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 376
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getHardwareCanvas(Ljava/lang/Object;)Landroid/graphics/Canvas;
    .locals 2

    .line 348
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Laurabuyfix/TopBlur;->findHardwareCanvas(Ljava/lang/Object;Ljava/util/IdentityHashMap;I)Landroid/graphics/Canvas;

    move-result-object p0

    return-object p0
.end method

.method public static isCapturingFrame()Z
    .locals 2

    .line 46
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Laurabuyfix/TopBlur;->sCapturing:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static isDark()Z
    .locals 3

    const/4 v0, 0x0

    .line 426
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 428
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method private static mulAlpha(IF)I
    .locals 2

    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v0, p1

    float-to-int p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    if-le p1, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, p1

    :goto_0
    shl-int/lit8 p1, v1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static obtainDecorView()Landroid/view/View;
    .locals 7

    .line 144
    sget-object v0, Laurabuyfix/TopBlur;->sDecorView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 147
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 148
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "mActivities"

    .line 149
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x1

    .line 150
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 151
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_4

    .line 153
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 155
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "activity"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 156
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 157
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    if-eqz v4, :cond_1

    .line 158
    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 159
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "paused"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 160
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 161
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 162
    :cond_3
    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 163
    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 164
    sput-object v2, Laurabuyfix/TopBlur;->sDecorView:Landroid/view/View;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v2

    :catchall_1
    :cond_4
    return-object v0
.end method

.method private static obtainNodeSize(Ljava/lang/Object;)J
    .locals 24

    move-object/from16 v0, p0

    const-string v1, ","

    const-wide/16 v2, 0x0

    if-nez v0, :cond_0

    return-wide v2

    .line 178
    :cond_0
    sget-object v4, Laurabuyfix/TopBlur;->sSizeMethod:Ljava/lang/reflect/Method;

    const v5, 0x44a28000    # 1300.0f

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v7, 0x45160000    # 2400.0f

    const/high16 v8, 0x44160000    # 600.0f

    const/16 v9, 0x20

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v4, :cond_1

    :try_start_0
    new-array v12, v11, [Ljava/lang/Object;

    .line 181
    invoke-virtual {v4, v0, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    shr-long v14, v12, v9

    long-to-int v4, v14

    .line 182
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    long-to-int v14, v12

    .line 183
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpl-float v15, v4, v8

    if-ltz v15, :cond_1

    cmpg-float v4, v4, v7

    if-gtz v4, :cond_1

    cmpl-float v4, v14, v6

    if-ltz v4, :cond_1

    cmpg-float v4, v14, v5

    if-gtz v4, :cond_1

    return-wide v12

    .line 185
    :catchall_0
    sput-object v10, Laurabuyfix/TopBlur;->sSizeMethod:Ljava/lang/reflect/Method;

    .line 188
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 192
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v12

    .line 193
    array-length v13, v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move v14, v11

    :goto_0
    if-ge v14, v13, :cond_a

    :try_start_2
    aget-object v15, v12, v14

    .line 194
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    if-nez v5, :cond_8

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v5, v6, :cond_2

    goto/16 :goto_3

    .line 195
    :cond_2
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-ne v5, v6, :cond_3

    goto/16 :goto_3

    :cond_3
    :try_start_3
    new-array v5, v11, [Ljava/lang/Object;

    .line 197
    invoke-virtual {v15, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 198
    instance-of v6, v5, Ljava/lang/Long;

    if-nez v6, :cond_4

    goto/16 :goto_3

    .line 199
    :cond_4
    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    move-object/from16 v18, v12

    shr-long v11, v5, v9

    long-to-int v9, v11

    .line 200
    :try_start_4
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    long-to-int v7, v5

    .line 201
    :try_start_5
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const-wide v20, 0xffffffffL

    and-long v11, v11, v20

    move/from16 v23, v9

    and-long v8, v5, v20

    .line 203
    :try_start_6
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "=f("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, v23

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-wide/from16 v20, v2

    :try_start_7
    const-string v2, ") i("

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "); "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const/high16 v2, 0x44160000    # 600.0f

    cmpl-float v3, v0, v2

    if-ltz v3, :cond_5

    const/high16 v3, 0x45160000    # 2400.0f

    cmpg-float v19, v0, v3

    if-gtz v19, :cond_6

    const/high16 v17, 0x42200000    # 40.0f

    cmpl-float v19, v7, v17

    const v16, 0x44a28000    # 1300.0f

    if-ltz v19, :cond_7

    cmpg-float v7, v7, v16

    if-gtz v7, :cond_7

    if-nez v10, :cond_7

    move-wide/from16 v20, v5

    move-object v10, v15

    goto :goto_1

    :cond_5
    const/high16 v3, 0x45160000    # 2400.0f

    :cond_6
    const v16, 0x44a28000    # 1300.0f

    const/high16 v17, 0x42200000    # 40.0f

    :cond_7
    :goto_1
    const-wide/16 v22, 0x320

    cmp-long v7, v11, v22

    if-ltz v7, :cond_9

    const-wide/16 v22, 0x960

    cmp-long v7, v11, v22

    if-gtz v7, :cond_9

    const-wide/16 v11, 0x32

    cmp-long v7, v8, v11

    if-ltz v7, :cond_9

    const-wide/16 v11, 0x514

    cmp-long v7, v8, v11

    if-gtz v7, :cond_9

    const v7, 0x3c23d70a    # 0.01f

    cmpg-float v7, v0, v7

    if-gez v7, :cond_9

    .line 210
    :try_start_8
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    const v7, 0x358637bd    # 1.0E-6f

    cmpl-float v0, v0, v7

    if-lez v0, :cond_9

    move-wide v2, v5

    move-object v10, v15

    goto :goto_6

    :catchall_1
    move-wide/from16 v20, v2

    :catchall_2
    const/high16 v2, 0x44160000    # 600.0f

    goto :goto_2

    :catchall_3
    move-wide/from16 v20, v2

    move v2, v8

    :goto_2
    const/high16 v3, 0x45160000    # 2400.0f

    goto :goto_4

    :catchall_4
    move-wide/from16 v20, v2

    move v3, v7

    move v2, v8

    goto :goto_4

    :catchall_5
    :goto_3
    move-wide/from16 v20, v2

    move v3, v7

    move v2, v8

    move-object/from16 v18, v12

    :goto_4
    const v16, 0x44a28000    # 1300.0f

    const/high16 v17, 0x42200000    # 40.0f

    goto :goto_5

    :cond_8
    move-wide/from16 v20, v2

    move/from16 v17, v6

    move v3, v7

    move v2, v8

    move-object/from16 v18, v12

    const v16, 0x44a28000    # 1300.0f

    :catchall_6
    :cond_9
    :goto_5
    add-int/lit8 v14, v14, 0x1

    const/16 v9, 0x20

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move v8, v2

    move v7, v3

    move/from16 v5, v16

    move/from16 v6, v17

    move-object/from16 v12, v18

    move-wide/from16 v2, v20

    goto/16 :goto_0

    :catchall_7
    :cond_a
    move-wide/from16 v20, v2

    :catchall_8
    :goto_6
    const-string v0, "AuraTopBlur"

    if-eqz v10, :cond_b

    .line 218
    sput-object v10, Laurabuyfix/TopBlur;->sSizeMethod:Ljava/lang/reflect/Method;

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "size method selected: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " val="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    :cond_b
    sget-object v1, Laurabuyfix/TopBlur;->sProbed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "size probe on "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    return-wide v2
.end method

.method public static onDraw(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    if-nez p1, :tb_bg_ret

    :try_start_0
    invoke-static {p1}, Laurabuyfix/TopBlur;->getHardwareCanvas(Ljava/lang/Object;)Landroid/graphics/Canvas;

    move-result-object v0

    if-eqz v0, :tb_bg_end

    sget-object v1, Laurabuyfix/TopBlur;->sSolidBgPaint:Landroid/graphics/Paint;

    if-nez v1, :tb_bg_paint_ok

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v1, Laurabuyfix/TopBlur;->sSolidBgPaint:Landroid/graphics/Paint;

    :tb_bg_paint_ok
    invoke-static {}, Laurabuyfix/TopBlur;->isDark()Z

    move-result v2

    if-eqz v2, :tb_bg_dark

    const v2, -855562

    goto :tb_bg_setc

    :tb_bg_dark
    const v2, -15066338

    :tb_bg_setc
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :tb_bg_end
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :tb_bg_catch

    return-void

    :tb_bg_catch
    move-exception v0

    :tb_bg_ret
    return-void
.end method

.method public static onTopBarCompose(Ljava/lang/Object;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 70
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "C"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 71
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "__aura_buy_inline_glass_no_topbar__"

    .line 72
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x5dc

    add-long/2addr v0, v2

    sput-wide v0, Laurabuyfix/TopBlur;->sSentinelUntilMs:J

    .line 74
    sget-boolean v0, Laurabuyfix/TopBlur;->sLoggedSentinel:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Laurabuyfix/TopBlur;->sLoggedSentinel:Z

    const-string v0, "AuraTopBlur"

    const-string v1, "buy sentinel active, blur skipped"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    .line 80
    :catchall_0
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 81
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 82
    invoke-static {p0}, Laurabuyfix/TopBlur;->readStateValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 83
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_5

    .line 84
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_3

    move p0, v0

    :cond_3
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_4

    move p0, v0

    .line 87
    :cond_4
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_5

    sput p0, Laurabuyfix/TopBlur;->sGlassProgress:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/TopBlur;->sLastComposeMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_5
    return-void
.end method

.method private static readStateValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const-string v0, "getValue"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 96
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    .line 97
    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 100
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    .line 101
    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 102
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_1

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    .line 103
    invoke-virtual {v6, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_1
    :cond_2
    return-object v1
.end method
