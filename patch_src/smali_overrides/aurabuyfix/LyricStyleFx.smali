.class public final Laurabuyfix/LyricStyleFx;
.super Ljava/lang/Object;
.source "LyricStyleFx.java"


# static fields
.field private static final PREF_FILE:Ljava/lang/String; = "aura_lyric_style_fx"

.field private static final PREF_KEY:Ljava/lang/String; = "mode"

.field private static final TAG:Ljava/lang/String; = "AuraLyricStyle"

.field private static fAccentC:Ljava/lang/reflect/Field;

.field private static fAccentD:Ljava/lang/reflect/Field;

.field private static fDensity:Ljava/lang/reflect/Field;

.field private static fEnds:Ljava/lang/reflect/Field;

.field private static fLineEnd:Ljava/lang/reflect/Field;

.field private static fLineStart:Ljava/lang/reflect/Field;

.field private static fOffsets:Ljava/lang/reflect/Field;

.field private static fRh5View:Ljava/lang/reflect/Field;

.field private static fStarts:Ljava/lang/reflect/Field;

.field private static fText:Ljava/lang/reflect/Field;

.field private static fTheme:Ljava/lang/reflect/Field;

.field private static mIyPos:Ljava/lang/reflect/Method;

.field private static mRh5B:Ljava/lang/reflect/Method;

.field private static mRh5V:Ljava/lang/reflect/Method;

.field private static volatile sCachedMode:I

.field private static sFillAlpha:I

.field private static sFillC0:I

.field private static sFillC1:I

.field private static sFillGrad:Landroid/graphics/LinearGradient;

.field private static sFillX0:F

.field private static sFillX1:F

.field private static volatile sModeLoadedMs:J

.field private static sPrefs:Landroid/content/SharedPreferences;

.field private static sReflectOk:Z

.field private static sSheenCoreCol:I

.field private static sSheenGrad:Landroid/graphics/LinearGradient;

.field private static final sSheenMat:Landroid/graphics/Matrix;

.field private static final sSheenPos:[F

.field private static sSheenTint:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    const/4 v0, 0x0

    sput v0, Laurabuyfix/LyricStyleFx;->sCachedMode:I

    .line 38
    const-wide/16 v1, 0x0

    sput-wide v1, Laurabuyfix/LyricStyleFx;->sModeLoadedMs:J

    .line 39
    const/4 v1, 0x0

    sput-object v1, Laurabuyfix/LyricStyleFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 41
    sput-boolean v0, Laurabuyfix/LyricStyleFx;->sReflectOk:Z

    .line 58
    sput-object v1, Laurabuyfix/LyricStyleFx;->sFillGrad:Landroid/graphics/LinearGradient;

    .line 60
    const/4 v0, -0x1

    sput v0, Laurabuyfix/LyricStyleFx;->sFillAlpha:I

    .line 62
    sput-object v1, Laurabuyfix/LyricStyleFx;->sSheenGrad:Landroid/graphics/LinearGradient;

    .line 63
    sput v0, Laurabuyfix/LyricStyleFx;->sSheenTint:I

    .line 64
    sput v0, Laurabuyfix/LyricStyleFx;->sSheenCoreCol:I

    .line 65
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Laurabuyfix/LyricStyleFx;->sSheenMat:Landroid/graphics/Matrix;

    .line 66
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Laurabuyfix/LyricStyleFx;->sSheenPos:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f000000    # 0.5f
        0x3f28f5c3    # 0.66f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    return-void
.end method

.method private static appContext()Landroid/content/Context;
    .locals 5

    .line 73
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 74
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 75
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 76
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 77
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_0

    .line 78
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 81
    :cond_0
    goto :goto_0

    .line 80
    :catchall_0
    move-exception v1

    .line 82
    :goto_0
    return-object v0
.end method

.method private static clamp(FFF)F
    .locals 1

    .line 471
    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static clamp(III)I
    .locals 0

    .line 479
    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static clamp01(F)F
    .locals 2

    .line 475
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method private static currentMode()I
    .locals 6

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 109
    sget-wide v2, Laurabuyfix/LyricStyleFx;->sModeLoadedMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x15e

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 110
    sput-wide v0, Laurabuyfix/LyricStyleFx;->sModeLoadedMs:J

    .line 111
    invoke-static {}, Laurabuyfix/LyricStyleFx;->readMode()I

    move-result v0

    sput v0, Laurabuyfix/LyricStyleFx;->sCachedMode:I

    .line 113
    :cond_0
    sget v0, Laurabuyfix/LyricStyleFx;->sCachedMode:I

    return v0
.end method

.method private static drawCharPop(Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/String;Landroid/text/StaticLayout;Landroid/text/TextPaint;Ljava/lang/Object;FIIIFFI)V
    .locals 14

    .line 339
    move-object v11, p0

    move-object v0, p1

    move-object/from16 v1, p3

    move-object/from16 v10, p4

    move/from16 v2, p6

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    int-to-float v6, v4

    cmpg-float v6, v2, v6

    if-lez v6, :cond_7

    int-to-float v6, v5

    cmpl-float v6, v2, v6

    if-ltz v6, :cond_0

    goto/16 :goto_6

    .line 340
    :cond_0
    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 341
    if-lt v6, v4, :cond_6

    if-lt v6, v5, :cond_1

    goto/16 :goto_5

    .line 343
    :cond_1
    int-to-float v4, v6

    sub-float/2addr v2, v4

    .line 345
    :try_start_0
    sget-object v4, Laurabuyfix/LyricStyleFx;->fOffsets:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    check-cast v4, [I

    .line 346
    sget-object v5, Laurabuyfix/LyricStyleFx;->fStarts:Ljava/lang/reflect/Field;

    invoke-virtual {v5, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    check-cast v5, [I

    .line 347
    sget-object v7, Laurabuyfix/LyricStyleFx;->fEnds:Ljava/lang/reflect/Field;

    invoke-virtual {v7, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    .line 348
    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    if-eqz v0, :cond_4

    array-length v7, v4

    array-length v8, v5

    if-ne v7, v8, :cond_4

    array-length v7, v4

    array-length v8, v0

    if-ne v7, v8, :cond_4

    .line 349
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    array-length v9, v4

    if-ge v8, v9, :cond_4

    .line 350
    if-nez v8, :cond_2

    move v9, v7

    goto :goto_1

    :cond_2
    add-int/lit8 v9, v8, -0x1

    aget v9, v4, v9

    .line 351
    :goto_1
    aget v12, v4, v8

    .line 352
    if-lt v6, v9, :cond_3

    if-ge v6, v12, :cond_3

    .line 353
    aget v4, v5, v8

    aget v0, v0, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 354
    if-lt v3, v4, :cond_4

    if-ge v3, v0, :cond_4

    if-le v0, v4, :cond_4

    .line 355
    sub-int v2, v3, v4

    int-to-float v2, v2

    sub-int/2addr v0, v4

    int-to-float v0, v0

    div-float/2addr v2, v0

    goto :goto_2

    .line 349
    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 362
    :cond_4
    :goto_2
    goto :goto_3

    .line 361
    :catchall_0
    move-exception v0

    .line 363
    :goto_3
    invoke-static {v2}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v0

    .line 364
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, v0

    float-to-double v4, v0

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v3, v0

    .line 365
    const v0, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    .line 367
    invoke-virtual {v1, v6}, Landroid/text/StaticLayout;->getLineForOffset(I)I

    move-result v0

    .line 368
    invoke-virtual {v1, v0}, Landroid/text/StaticLayout;->getLineLeft(I)F

    move-result v2

    .line 369
    invoke-static {v1, v6, v2}, Laurabuyfix/LyricStyleFx;->primaryX(Landroid/text/StaticLayout;IF)F

    move-result v2

    .line 370
    add-int/lit8 v6, v6, 0x1

    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    add-float/2addr v4, v2

    invoke-static {v1, v6, v4}, Laurabuyfix/LyricStyleFx;->primaryX(Landroid/text/StaticLayout;IF)F

    move-result v4

    .line 371
    const/high16 v5, 0x41000000    # 8.0f

    sub-float v6, v4, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 372
    add-float/2addr v2, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    .line 373
    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v4, v6

    sub-float v4, p10, v4

    .line 374
    const v6, 0x3f0f5c29    # 0.56f

    mul-float/2addr v5, v6

    .line 376
    invoke-virtual {v1, v0}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v6

    .line 377
    invoke-virtual {v1, v0}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v7

    .line 378
    invoke-virtual {v1, v0}, Landroid/text/StaticLayout;->getLineLeft(I)F

    move-result v0

    .line 380
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 381
    mul-float/2addr v5, v3

    sub-float v1, v2, v5

    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v8

    const v9, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v9

    sub-float v8, p10, v8

    add-float/2addr v5, v2

    .line 382
    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    const v13, 0x3ee66666    # 0.45f

    mul-float/2addr v9, v13

    add-float v9, p10, v9

    .line 381
    invoke-virtual {p0, v1, v8, v5, v9}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 383
    invoke-virtual {p0, v3, v3, v2, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 384
    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 385
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 386
    const v1, 0x3f59999a    # 0.85f

    move/from16 v2, p11

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move-object/from16 v2, p5

    invoke-static {v2, v1}, Laurabuyfix/LyricStyleFx;->invokeRh5B(Ljava/lang/Object;F)Ljava/lang/Long;

    move-result-object v1

    .line 387
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v10, v1, v2}, Landroid/text/TextPaint;->setColor(J)V

    goto :goto_4

    .line 388
    :cond_5
    const/16 v1, 0xff

    move/from16 v2, p12

    invoke-static {v2, v1}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 389
    :goto_4
    const/4 v9, 0x0

    move-object v1, p0

    move-object/from16 v2, p2

    move v3, v6

    move v4, v7

    move v5, v6

    move v6, v7

    move v7, v0

    move/from16 v8, p10

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 390
    invoke-virtual {p0, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 391
    return-void

    .line 341
    :cond_6
    :goto_5
    return-void

    .line 339
    :cond_7
    :goto_6
    return-void
.end method

.method private static drawUnsungLine(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;Ljava/lang/Object;FZIIFF)V
    .locals 10

    .line 281
    move-object v9, p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 282
    invoke-virtual {p2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 283
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 284
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0xd2

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/4 v3, 0x0

    move-object v0, p2

    move-object v1, p3

    move v2, p4

    move v4, p5

    invoke-static/range {v0 .. v5}, Laurabuyfix/LyricStyleFx;->setNativeColor(Landroid/text/TextPaint;Ljava/lang/Object;FFZI)V

    .line 285
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p6

    move/from16 v3, p7

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    invoke-virtual/range {v0 .. v9}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 286
    return-void
.end method

.method private static fractionalCharPos(Ljava/lang/Object;II)F
    .locals 5

    .line 441
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Laurabuyfix/LyricStyleFx;->mIyPos:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 442
    instance-of v2, v1, Ljava/lang/Float;

    if-eqz v2, :cond_0

    .line 443
    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 444
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_0

    int-to-float v2, p2

    invoke-static {v1, v0, v2}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 447
    :cond_0
    goto :goto_0

    .line 446
    :catchall_0
    move-exception v1

    .line 449
    :goto_0
    :try_start_1
    sget-object v1, Laurabuyfix/LyricStyleFx;->fLineStart:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    .line 450
    add-int/lit8 v2, v1, 0x1

    sget-object v3, Laurabuyfix/LyricStyleFx;->fLineEnd:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 451
    sub-int/2addr p1, v1

    int-to-float p1, p1

    sub-int/2addr p0, v1

    int-to-float p0, p0

    div-float/2addr p1, p0

    .line 452
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p1, v0, p0}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    int-to-float p1, p2

    mul-float/2addr p0, p1

    return p0

    .line 453
    :catchall_1
    move-exception p0

    .line 454
    return v0
.end method

.method private static getFillGrad(FFIII)Landroid/graphics/LinearGradient;
    .locals 9

    .line 394
    const/4 v0, 0x0

    const/16 v1, 0xff

    invoke-static {p4, v0, v1}, Laurabuyfix/LyricStyleFx;->clamp(III)I

    move-result p4

    .line 395
    const/4 v0, -0x1

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {p2, v0, v1}, Laurabuyfix/LyricStyleFx;->lerpColor(IIF)I

    move-result v0

    invoke-static {v0, p4}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v0

    .line 396
    const v1, 0x3ee66666    # 0.45f

    invoke-static {p2, p3, v1}, Laurabuyfix/LyricStyleFx;->lerpColor(IIF)I

    move-result p2

    invoke-static {p2, p4}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result p2

    .line 397
    sget-object p3, Laurabuyfix/LyricStyleFx;->sFillGrad:Landroid/graphics/LinearGradient;

    if-eqz p3, :cond_0

    sget p3, Laurabuyfix/LyricStyleFx;->sFillAlpha:I

    if-ne p3, p4, :cond_0

    sget p3, Laurabuyfix/LyricStyleFx;->sFillC0:I

    if-ne p3, v0, :cond_0

    sget p3, Laurabuyfix/LyricStyleFx;->sFillC1:I

    if-ne p3, p2, :cond_0

    sget p3, Laurabuyfix/LyricStyleFx;->sFillX0:F

    sub-float/2addr p3, p0

    .line 398
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float p3, p3, v1

    if-gtz p3, :cond_0

    sget p3, Laurabuyfix/LyricStyleFx;->sFillX1:F

    sub-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, v1

    if-lez p3, :cond_1

    .line 399
    :cond_0
    new-instance p3, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v1, p0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v5, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, p3

    move v2, p0

    move v6, v0

    move v7, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    sput-object p3, Laurabuyfix/LyricStyleFx;->sFillGrad:Landroid/graphics/LinearGradient;

    .line 400
    sput p0, Laurabuyfix/LyricStyleFx;->sFillX0:F

    sput p1, Laurabuyfix/LyricStyleFx;->sFillX1:F

    sput v0, Laurabuyfix/LyricStyleFx;->sFillC0:I

    sput p2, Laurabuyfix/LyricStyleFx;->sFillC1:I

    sput p4, Laurabuyfix/LyricStyleFx;->sFillAlpha:I

    .line 402
    :cond_1
    sget-object p0, Laurabuyfix/LyricStyleFx;->sFillGrad:Landroid/graphics/LinearGradient;

    return-object p0
.end method

.method private static getSheenGrad(FIFIF)Landroid/graphics/LinearGradient;
    .locals 14

    .line 407
    move v0, p1

    const/4 v1, -0x1

    const v2, 0x3f51eb85    # 0.82f

    invoke-static {p1, v1, v2}, Laurabuyfix/LyricStyleFx;->lerpColor(IIF)I

    move-result v2

    const/high16 v3, 0x434d0000    # 205.0f

    mul-float v3, v3, p4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v2

    .line 408
    sget-object v3, Laurabuyfix/LyricStyleFx;->sSheenGrad:Landroid/graphics/LinearGradient;

    if-eqz v3, :cond_0

    sget v3, Laurabuyfix/LyricStyleFx;->sSheenTint:I

    if-ne v3, v0, :cond_0

    sget v3, Laurabuyfix/LyricStyleFx;->sSheenCoreCol:I

    if-eq v3, v2, :cond_1

    .line 409
    :cond_0
    const/4 v3, 0x0

    invoke-static {p1, v3}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v4

    .line 410
    const v5, 0x3f0ccccd    # 0.55f

    invoke-static {p1, v1, v5}, Laurabuyfix/LyricStyleFx;->lerpColor(IIF)I

    move-result v1

    const/high16 v5, 0x42aa0000    # 85.0f

    mul-float v5, v5, p4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v1, v5}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v1

    .line 411
    new-instance v13, Landroid/graphics/LinearGradient;

    const/high16 v6, -0x40800000    # -1.0f

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v5, 0x5

    new-array v10, v5, [I

    aput v4, v10, v3

    const/4 v3, 0x1

    aput v1, v10, v3

    const/4 v3, 0x2

    aput v2, v10, v3

    const/4 v3, 0x3

    aput v1, v10, v3

    const/4 v1, 0x4

    aput v4, v10, v1

    sget-object v11, Laurabuyfix/LyricStyleFx;->sSheenPos:[F

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v13, Laurabuyfix/LyricStyleFx;->sSheenGrad:Landroid/graphics/LinearGradient;

    .line 413
    sput v0, Laurabuyfix/LyricStyleFx;->sSheenTint:I

    .line 414
    sput v2, Laurabuyfix/LyricStyleFx;->sSheenCoreCol:I

    .line 416
    :cond_1
    const/high16 v0, 0x42380000    # 46.0f

    mul-float v0, v0, p2

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 417
    const-wide/16 v1, 0xa8c

    .line 418
    move/from16 v3, p3

    int-to-long v3, v3

    rem-long/2addr v3, v1

    add-long/2addr v3, v1

    rem-long/2addr v3, v1

    long-to-float v3, v3

    long-to-float v1, v1

    div-float/2addr v3, v1

    .line 419
    neg-float v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    add-float/2addr v2, p0

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 420
    sget-object v2, Laurabuyfix/LyricStyleFx;->sSheenMat:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 421
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 422
    const/4 v0, 0x0

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 423
    sget-object v0, Laurabuyfix/LyricStyleFx;->sSheenGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 424
    sget-object v0, Laurabuyfix/LyricStyleFx;->sSheenGrad:Landroid/graphics/LinearGradient;

    return-object v0
.end method

.method private static initReflect()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 129
    sget-boolean v0, Laurabuyfix/LyricStyleFx;->sReflectOk:Z

    if-eqz v0, :cond_0

    return-void

    .line 130
    :cond_0
    const-string v0, "iy3"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 131
    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->fText:Ljava/lang/reflect/Field;

    .line 132
    const-string v1, "g"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->fStarts:Ljava/lang/reflect/Field;

    .line 133
    const-string v1, "h"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->fEnds:Ljava/lang/reflect/Field;

    .line 134
    const-string v1, "i"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->fOffsets:Ljava/lang/reflect/Field;

    .line 135
    const-string v1, "d"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/LyricStyleFx;->fLineStart:Ljava/lang/reflect/Field;

    .line 136
    const-string v2, "e"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/LyricStyleFx;->fLineEnd:Ljava/lang/reflect/Field;

    .line 137
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "b"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricStyleFx;->mIyPos:Ljava/lang/reflect/Method;

    .line 139
    const-string v0, "hi5"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 140
    const-string v3, "D"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/LyricStyleFx;->fTheme:Ljava/lang/reflect/Field;

    .line 141
    const-string v3, "J"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricStyleFx;->fDensity:Ljava/lang/reflect/Field;

    .line 143
    const-string v0, "d14"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 144
    const-string v3, "c"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/LyricStyleFx;->fAccentC:Ljava/lang/reflect/Field;

    .line 145
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricStyleFx;->fAccentD:Ljava/lang/reflect/Field;

    .line 147
    const-string v0, "rh5"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 148
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v5

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v1, v3

    const-string v3, "v"

    invoke-virtual {v0, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->mRh5V:Ljava/lang/reflect/Method;

    .line 149
    new-array v1, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v5

    const-string v3, "B"

    invoke-virtual {v0, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleFx;->mRh5B:Ljava/lang/reflect/Method;

    .line 150
    const-string v1, "j"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricStyleFx;->fRh5View:Ljava/lang/reflect/Field;

    .line 151
    sput-boolean v2, Laurabuyfix/LyricStyleFx;->sReflectOk:Z

    .line 152
    return-void
.end method

.method private static invokeRh5B(Ljava/lang/Object;F)Ljava/lang/Long;
    .locals 3

    .line 304
    :try_start_0
    sget-object v0, Laurabuyfix/LyricStyleFx;->mRh5B:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 305
    instance-of p1, p0, Ljava/lang/Long;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Long;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 307
    :cond_0
    goto :goto_0

    .line 306
    :catchall_0
    move-exception p0

    .line 308
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static lerpColor(IIF)I
    .locals 4

    .line 459
    invoke-static {p2}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result p2

    .line 460
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 461
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 462
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 463
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static lineProgressX(Landroid/text/StaticLayout;IIIFFF)F
    .locals 2

    .line 313
    int-to-float p1, p2

    cmpg-float p1, p4, p1

    if-gtz p1, :cond_0

    return p5

    .line 314
    :cond_0
    int-to-float p1, p3

    cmpl-float p1, p4, p1

    if-ltz p1, :cond_1

    return p6

    .line 315
    :cond_1
    float-to-double v0, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 316
    if-ge p1, p2, :cond_2

    goto :goto_0

    :cond_2
    move p2, p1

    .line 317
    :goto_0
    if-lt p2, p3, :cond_3

    return p6

    .line 318
    :cond_3
    int-to-float p1, p2

    sub-float/2addr p4, p1

    invoke-static {p4}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result p1

    .line 319
    invoke-static {p0, p2, p5}, Laurabuyfix/LyricStyleFx;->primaryX(Landroid/text/StaticLayout;IF)F

    move-result p4

    .line 320
    add-int/lit8 p2, p2, 0x1

    if-lt p2, p3, :cond_4

    move p0, p6

    goto :goto_1

    :cond_4
    invoke-static {p0, p2, p6}, Laurabuyfix/LyricStyleFx;->primaryX(Landroid/text/StaticLayout;IF)F

    move-result p0

    .line 321
    :goto_1
    sub-float/2addr p0, p4

    mul-float/2addr p0, p1

    add-float/2addr p4, p0

    .line 322
    invoke-static {p5, p6}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p5, p6}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p4, p0, p1}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method public static onWordDrawOrig(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 40

    move-object/from16 v0, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v13, p4

    move/from16 v12, p11

    move-object/from16 v11, p13

    .line 159
    const/16 v16, 0x0

    :try_start_0
    invoke-static {}, Laurabuyfix/LyricStyleFx;->currentMode()I

    move-result v9

    .line 160
    const/4 v8, 0x1

    if-lt v9, v8, :cond_11

    const/4 v1, 0x4

    if-le v9, v1, :cond_0

    goto/16 :goto_7

    .line 161
    :cond_0
    if-eqz v0, :cond_10

    if-eqz v15, :cond_10

    if-eqz v13, :cond_10

    if-eqz v14, :cond_10

    if-nez v11, :cond_1

    goto/16 :goto_6

    .line 162
    :cond_1
    invoke-static {}, Laurabuyfix/LyricStyleFx;->initReflect()V

    .line 164
    sget-object v1, Laurabuyfix/LyricStyleFx;->fText:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Ljava/lang/String;

    .line 165
    if-eqz v17, :cond_f

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual/range {p3 .. p3}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_5

    .line 167
    :cond_2
    invoke-static/range {p13 .. p13}, Laurabuyfix/LyricStyleFx;->readDensity(Ljava/lang/Object;)F

    move-result v7

    .line 168
    sget-object v1, Laurabuyfix/LyricStyleFx;->fRh5View:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v11}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 169
    sget-object v2, Laurabuyfix/LyricStyleFx;->fAccentC:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/LyricStyleFx;->fTheme:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    .line 170
    sget-object v2, Laurabuyfix/LyricStyleFx;->fAccentD:Ljava/lang/reflect/Field;

    sget-object v3, Laurabuyfix/LyricStyleFx;->fTheme:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    .line 172
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v14, v12, v1}, Laurabuyfix/LyricStyleFx;->fractionalCharPos(Ljava/lang/Object;II)F

    move-result v18

    .line 173
    move/from16 v1, p10

    if-ne v1, v8, :cond_3

    move/from16 v19, v8

    goto :goto_0

    :cond_3
    move/from16 v19, v16

    .line 174
    :goto_0
    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v1, p8

    invoke-static {v1, v4, v3}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result v20

    .line 175
    move/from16 v1, p7

    invoke-static {v1, v4, v3}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result v2

    .line 177
    invoke-virtual/range {p3 .. p3}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    .line 178
    move/from16 v8, v16

    :goto_1
    if-ge v8, v1, :cond_e

    .line 179
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v3

    .line 180
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v11

    .line 181
    if-gt v11, v3, :cond_4

    move/from16 v21, v1

    move v15, v2

    move/from16 v26, v4

    move/from16 v27, v5

    move v14, v6

    move v12, v7

    move/from16 v33, v8

    move/from16 v35, v9

    const/4 v1, 0x0

    const/high16 v24, 0x3f800000    # 1.0f

    const/16 v34, 0x1

    goto/16 :goto_4

    .line 182
    :cond_4
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v4

    int-to-float v4, v4

    .line 183
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineLeft(I)F

    move-result v12

    .line 184
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineRight(I)F

    move-result v14

    .line 185
    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v10

    int-to-float v10, v10

    .line 186
    move/from16 p7, v1

    invoke-virtual {v15, v8}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v1

    int-to-float v1, v1

    .line 187
    move/from16 p8, v1

    sub-float v1, v14, v12

    move/from16 p10, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 188
    move/from16 v21, p7

    move/from16 v22, p8

    move v15, v1

    move-object/from16 v1, p3

    move/from16 p5, v15

    move v15, v2

    move v2, v8

    move/from16 v23, p10

    move/from16 v24, v3

    move/from16 v3, v23

    move/from16 v25, v4

    move v4, v11

    move/from16 v27, v5

    move/from16 v5, v18

    move/from16 v28, v6

    move v6, v12

    move/from16 v29, v7

    move v7, v14

    invoke-static/range {v1 .. v7}, Laurabuyfix/LyricStyleFx;->lineProgressX(Landroid/text/StaticLayout;IIIFFF)F

    move-result v7

    .line 190
    const/high16 v30, 0x437f0000    # 255.0f

    const/high16 v31, 0x3f000000    # 0.5f

    const/high16 v32, 0x40000000    # 2.0f

    const/4 v6, 0x1

    if-ne v9, v6, :cond_6

    .line 191
    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, p4

    move-object/from16 v4, p13

    move/from16 v5, v20

    move/from16 v33, v6

    move/from16 v6, v19

    move/from16 p0, v14

    move v14, v7

    move/from16 v7, v23

    move/from16 v34, v33

    move/from16 v33, v8

    move v8, v11

    move/from16 v35, v9

    move v9, v12

    move/from16 v36, v10

    move/from16 v10, v25

    invoke-static/range {v1 .. v10}, Laurabuyfix/LyricStyleFx;->drawUnsungLine(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;Ljava/lang/Object;FZIIFF)V

    .line 192
    add-float v1, v12, v31

    cmpl-float v1, v14, v1

    if-lez v1, :cond_5

    .line 193
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 194
    invoke-static {v12, v14}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v1, v1, v24

    sub-float v2, v36, v32

    invoke-static {v12, v14}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v3, v3, v31

    add-float v4, v22, v32

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 195
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v1}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 196
    mul-float v2, v15, v30

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    move/from16 v8, p0

    move/from16 v9, v27

    move/from16 v14, v28

    invoke-static {v12, v8, v14, v9, v1}, Laurabuyfix/LyricStyleFx;->getFillGrad(FFIII)Landroid/graphics/LinearGradient;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 197
    const/16 v22, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move/from16 v8, v25

    move/from16 v27, v9

    move/from16 v9, v22

    move v11, v10

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 198
    const/4 v10, 0x0

    :try_start_1
    invoke-virtual {v13, v10}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 199
    invoke-virtual {v0, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    move-object v1, v10

    move/from16 v12, v29

    const/16 v26, 0x0

    goto/16 :goto_4

    .line 264
    :catchall_0
    move-exception v0

    move-object v1, v10

    goto/16 :goto_9

    .line 192
    :cond_5
    move/from16 v14, v28

    const/4 v10, 0x0

    move-object v1, v10

    move/from16 v12, v29

    const/16 v26, 0x0

    goto/16 :goto_4

    .line 201
    :cond_6
    move/from16 v34, v6

    move/from16 v33, v8

    move/from16 v35, v9

    move/from16 v36, v10

    move v8, v14

    move/from16 v9, v28

    const/4 v10, 0x0

    move v14, v7

    const/4 v1, 0x2

    move/from16 v7, v35

    if-ne v7, v1, :cond_8

    .line 202
    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, p4

    move-object/from16 v4, p13

    move/from16 v5, v20

    move/from16 v6, v19

    move v8, v7

    move/from16 v7, v23

    move/from16 v37, v8

    move v8, v11

    move v13, v9

    move v9, v12

    move/from16 v10, v25

    :try_start_2
    invoke-static/range {v1 .. v10}, Laurabuyfix/LyricStyleFx;->drawUnsungLine(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;Ljava/lang/Object;FZIIFF)V

    .line 203
    add-float v1, v12, v31

    cmpl-float v1, v14, v1

    if-lez v1, :cond_7

    .line 204
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 205
    sub-float v1, v12, v24

    sub-float v2, v36, v32

    add-float v7, v14, v31

    add-float v3, v22, v32

    invoke-virtual {v0, v1, v2, v7, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 206
    invoke-static/range {p6 .. p6}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v4

    mul-float v2, v15, v30

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v13, v1}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v6

    move-object/from16 v1, p4

    move-object/from16 v2, p13

    move v3, v15

    move/from16 v5, v19

    invoke-static/range {v1 .. v6}, Laurabuyfix/LyricStyleFx;->setNativeColor(Landroid/text/TextPaint;Ljava/lang/Object;FFZI)V

    .line 207
    const/4 v9, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move/from16 v8, v25

    move v12, v10

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 208
    invoke-virtual {v0, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 210
    :cond_7
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v17

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p13

    move/from16 v7, v18

    move/from16 v8, p11

    move/from16 v9, v23

    move v10, v11

    move-object/from16 v14, p13

    move/from16 v11, v25

    move/from16 v0, p11

    move v12, v15

    move/from16 v28, v13

    invoke-static/range {v1 .. v13}, Laurabuyfix/LyricStyleFx;->drawCharPop(Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/String;Landroid/text/StaticLayout;Landroid/text/TextPaint;Ljava/lang/Object;FIIIFFI)V

    move-object/from16 v0, p1

    move-object/from16 v13, p4

    move/from16 v14, v28

    move/from16 v12, v29

    move/from16 v35, v37

    const/4 v1, 0x0

    const/16 v26, 0x0

    goto/16 :goto_4

    .line 264
    :catchall_1
    move-exception v0

    move-object/from16 v13, p4

    goto/16 :goto_8

    .line 212
    :cond_8
    move/from16 v0, p11

    move-object/from16 v13, p13

    move/from16 v37, v7

    move/from16 v28, v9

    const/4 v1, 0x3

    const v10, 0x3eb33333    # 0.35f

    move/from16 v9, v37

    if-ne v9, v1, :cond_b

    .line 213
    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, p4

    move-object/from16 v4, p13

    move/from16 v5, v20

    move/from16 v6, v19

    move/from16 v7, v23

    move v8, v11

    move/from16 v35, v9

    move v9, v12

    move/from16 v10, v25

    invoke-static/range {v1 .. v10}, Laurabuyfix/LyricStyleFx;->drawUnsungLine(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;Ljava/lang/Object;FZIIFF)V

    .line 214
    add-float v31, v12, v31

    cmpl-float v1, v14, v31

    if-lez v1, :cond_a

    .line 215
    const v1, 0x3f666666    # 0.9f

    const v2, 0x3dcccccd    # 0.1f

    int-to-double v3, v0

    const-wide v5, 0x3f7a9fbe76c8b439L    # 0.0065

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v3, v1

    .line 216
    const/high16 v1, 0x40b00000    # 5.5f

    const/high16 v2, 0x40600000    # 3.5f

    invoke-static/range {p6 .. p6}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v4

    mul-float/2addr v4, v2

    add-float/2addr v4, v1

    move/from16 v10, v29

    mul-float/2addr v4, v10

    mul-float/2addr v4, v3

    .line 217
    const/high16 v1, 0x42be0000    # 95.0f

    invoke-static/range {p6 .. p6}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v2

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    const/high16 v1, 0x43250000    # 165.0f

    invoke-static {v2, v3, v1}, Laurabuyfix/LyricStyleFx;->clamp(FFF)F

    move-result v1

    mul-float/2addr v1, v15

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 218
    move/from16 v9, v28

    invoke-static {v9, v1}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v1

    .line 220
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 221
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v7, v10, v2

    sub-float v2, v12, v7

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v7, v10, v3

    sub-float v3, v36, v7

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v10

    add-float/2addr v5, v14

    add-float v6, v22, v7

    move v14, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v5, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 223
    move-object/from16 v7, p4

    const/4 v6, 0x0

    :try_start_3
    invoke-virtual {v7, v6}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 224
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v2}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 225
    invoke-static {v13, v15}, Laurabuyfix/LyricStyleFx;->invokeRh5B(Ljava/lang/Object;F)Ljava/lang/Long;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 226
    if-eqz v2, :cond_9

    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v7, v2, v3}, Landroid/text/TextPaint;->setColor(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    .line 264
    :catchall_2
    move-exception v0

    move-object v1, v6

    move-object v13, v7

    goto/16 :goto_9

    .line 227
    :cond_9
    mul-float v2, v15, v30

    :try_start_5
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v9, v2}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 228
    :goto_2
    const/4 v5, 0x0

    invoke-virtual {v7, v4, v5, v5, v1}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 229
    const/16 v22, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v26, v5

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move v13, v8

    move/from16 v8, v25

    move v14, v9

    move/from16 v9, v22

    move/from16 v38, v10

    move-object/from16 v10, p4

    :try_start_6
    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 230
    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 232
    invoke-static/range {p6 .. p6}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v1

    const v10, 0x3eb33333    # 0.35f

    invoke-static {v1, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float v2, v15, v30

    .line 233
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v14, v1}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v6

    .line 232
    move-object/from16 v1, p4

    move-object/from16 v2, p13

    move v3, v15

    move/from16 v5, v19

    invoke-static/range {v1 .. v6}, Laurabuyfix/LyricStyleFx;->setNativeColor(Landroid/text/TextPaint;Ljava/lang/Object;FFZI)V

    .line 234
    const/4 v9, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move/from16 v8, v25

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 235
    invoke-virtual {v0, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 236
    move-object/from16 v13, p4

    move/from16 v12, v38

    const/4 v1, 0x0

    goto/16 :goto_4

    .line 264
    :catchall_3
    move-exception v0

    move-object/from16 v13, p4

    move-object v1, v6

    goto/16 :goto_9

    .line 214
    :cond_a
    move-object/from16 v0, p1

    move/from16 v14, v28

    move/from16 v38, v29

    const/16 v26, 0x0

    move-object/from16 v13, p4

    move/from16 v12, v38

    const/4 v1, 0x0

    goto/16 :goto_4

    .line 238
    :cond_b
    move v13, v0

    move/from16 v35, v9

    move v9, v14

    move/from16 v14, v28

    move/from16 v38, v29

    const/16 v26, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move-object/from16 v3, p4

    move-object/from16 v4, p13

    move/from16 v5, v20

    move/from16 v6, v19

    move/from16 v7, v23

    move/from16 v39, v8

    move v8, v11

    move v13, v9

    move v9, v12

    move/from16 v28, v10

    move/from16 v10, v25

    invoke-static/range {v1 .. v10}, Laurabuyfix/LyricStyleFx;->drawUnsungLine(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;Ljava/lang/Object;FZIIFF)V

    .line 239
    add-float v1, v12, v31

    cmpl-float v1, v13, v1

    if-lez v1, :cond_c

    .line 240
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 241
    sub-float v1, v12, v24

    sub-float v2, v36, v32

    add-float v7, v13, v31

    add-float v3, v22, v32

    invoke-virtual {v0, v1, v2, v7, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 242
    const v4, 0x3df5c28f    # 0.12f

    mul-float v2, v15, v30

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v14, v1}, Laurabuyfix/LyricStyleFx;->withAlpha(II)I

    move-result v6

    move-object/from16 v1, p4

    move-object/from16 v2, p13

    move v3, v15

    move/from16 v5, v19

    invoke-static/range {v1 .. v6}, Laurabuyfix/LyricStyleFx;->setNativeColor(Landroid/text/TextPaint;Ljava/lang/Object;FFZI)V

    .line 243
    const/4 v9, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move/from16 v8, v25

    move/from16 p0, v13

    move v13, v10

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 244
    invoke-virtual {v0, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_3

    .line 239
    :cond_c
    move/from16 p0, v13

    .line 246
    :goto_3
    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float v1, p6, v1

    if-lez v1, :cond_d

    .line 247
    invoke-static/range {p6 .. p6}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result v1

    .line 248
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 v13, p4

    :try_start_7
    invoke-virtual {v13, v2}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    move/from16 v3, p0

    move/from16 v2, p5

    move/from16 v10, p11

    move/from16 v9, v38

    invoke-static {v2, v14, v9, v10, v1}, Laurabuyfix/LyricStyleFx;->getSheenGrad(FIFIF)Landroid/graphics/LinearGradient;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 250
    mul-float v2, v2, v28

    mul-float/2addr v2, v1

    add-float/2addr v2, v12

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move/from16 v2, v39

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 251
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 252
    sub-float v2, v12, v24

    sub-float v3, v36, v32

    add-float v1, v1, v24

    add-float v4, v22, v32

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 253
    const/16 v22, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v23

    move v4, v11

    move/from16 v5, v23

    move v6, v11

    move v7, v12

    move v11, v8

    move/from16 v8, v25

    move v12, v9

    move/from16 v9, v22

    move-object/from16 v10, p4

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V

    .line 254
    invoke-virtual {v0, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 255
    const/4 v1, 0x0

    :try_start_8
    invoke-virtual {v13, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_4

    .line 246
    :cond_d
    move-object/from16 v13, p4

    move/from16 v12, v38

    const/4 v1, 0x0

    .line 178
    :goto_4
    add-int/lit8 v8, v33, 0x1

    move-object/from16 v11, p13

    move v7, v12

    move v6, v14

    move v2, v15

    move/from16 v1, v21

    move/from16 v3, v24

    move/from16 v4, v26

    move/from16 v5, v27

    move/from16 v9, v35

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move/from16 v12, p11

    goto/16 :goto_1

    .line 260
    :cond_e
    const/4 v1, 0x0

    const/16 v34, 0x1

    invoke-virtual {v13, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 261
    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 262
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v0}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 263
    return v34

    .line 264
    :catchall_4
    move-exception v0

    goto :goto_9

    .line 165
    :cond_f
    :goto_5
    return v16

    .line 161
    :cond_10
    :goto_6
    return v16

    .line 160
    :cond_11
    :goto_7
    return v16

    .line 264
    :catchall_5
    move-exception v0

    :goto_8
    const/4 v1, 0x0

    .line 266
    :goto_9
    :try_start_9
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 268
    goto :goto_a

    .line 267
    :catchall_6
    move-exception v0

    .line 270
    :goto_a
    :try_start_a
    invoke-virtual {v13, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 271
    invoke-virtual/range {p4 .. p4}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 272
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v0}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 274
    goto :goto_b

    .line 273
    :catchall_7
    move-exception v0

    .line 275
    :goto_b
    return v16
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 86
    sget-object v0, Laurabuyfix/LyricStyleFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 87
    if-eqz v0, :cond_0

    return-object v0

    .line 88
    :cond_0
    invoke-static {}, Laurabuyfix/LyricStyleFx;->appContext()Landroid/content/Context;

    move-result-object v1

    .line 89
    if-eqz v1, :cond_1

    .line 90
    const/4 v0, 0x0

    const-string v2, "aura_lyric_style_fx"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 91
    sput-object v0, Laurabuyfix/LyricStyleFx;->sPrefs:Landroid/content/SharedPreferences;

    .line 93
    :cond_1
    return-object v0
.end method

.method private static primaryX(Landroid/text/StaticLayout;IF)F
    .locals 1

    .line 327
    :try_start_0
    invoke-virtual {p0}, Landroid/text/StaticLayout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/text/StaticLayout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p1

    .line 328
    :goto_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    .line 329
    :cond_1
    if-le p1, v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, p1

    .line 330
    :goto_1
    invoke-virtual {p0, v0}, Landroid/text/StaticLayout;->getPrimaryHorizontal(I)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 331
    :catchall_0
    move-exception p0

    .line 332
    return p2
.end method

.method private static readDensity(Ljava/lang/Object;)F
    .locals 1

    .line 429
    :try_start_0
    sget-object v0, Laurabuyfix/LyricStyleFx;->fRh5View:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 430
    if-eqz p0, :cond_0

    .line 431
    sget-object v0, Laurabuyfix/LyricStyleFx;->fDensity:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    const v0, 0x3dcccccd    # 0.1f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    const/high16 v0, 0x41200000    # 10.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    return p0

    .line 435
    :cond_0
    goto :goto_0

    .line 434
    :catchall_0
    move-exception p0

    .line 436
    :goto_0
    const/high16 p0, 0x40400000    # 3.0f

    return p0
.end method

.method public static readMode()I
    .locals 3

    .line 97
    invoke-static {}, Laurabuyfix/LyricStyleFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 98
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 100
    :try_start_0
    const-string v2, "mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Laurabuyfix/LyricStyleFx;->clamp(III)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 101
    :catchall_0
    move-exception v0

    .line 104
    :cond_0
    return v1
.end method

.method public static saveMode(I)V
    .locals 2

    .line 117
    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Laurabuyfix/LyricStyleFx;->clamp(III)I

    move-result p0

    .line 118
    sput p0, Laurabuyfix/LyricStyleFx;->sCachedMode:I

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/LyricStyleFx;->sModeLoadedMs:J

    .line 121
    :try_start_0
    invoke-static {}, Laurabuyfix/LyricStyleFx;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 122
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mode"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    :cond_0
    goto :goto_0

    .line 123
    :catchall_0
    move-exception p0

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveMode err: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraLyricStyle"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :goto_0
    return-void
.end method

.method private static setNativeColor(Landroid/text/TextPaint;Ljava/lang/Object;FFZI)V
    .locals 3

    .line 291
    :try_start_0
    sget-object v0, Laurabuyfix/LyricStyleFx;->mRh5V:Ljava/lang/reflect/Method;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    aput-object p2, v1, v2

    const/4 p2, 0x1

    .line 292
    invoke-static {p3}, Laurabuyfix/LyricStyleFx;->clamp01(F)F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    aput-object p3, v1, p2

    const/4 p2, 0x2

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    aput-object p3, v1, p2

    .line 291
    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 293
    instance-of p2, p1, Ljava/lang/Long;

    if-eqz p2, :cond_0

    .line 294
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Landroid/text/TextPaint;->setColor(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    return-void

    .line 298
    :cond_0
    goto :goto_0

    .line 297
    :catchall_0
    move-exception p1

    .line 299
    :goto_0
    invoke-virtual {p0, p5}, Landroid/text/TextPaint;->setColor(I)V

    .line 300
    return-void
.end method

.method private static withAlpha(II)I
    .locals 2

    .line 467
    const/4 v0, 0x0

    const/16 v1, 0xff

    invoke-static {p1, v0, v1}, Laurabuyfix/LyricStyleFx;->clamp(III)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static onWordDraw(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 1
    invoke-static {}, Laurabuyfix/VisibilityGate;->allowAmbientMotion()Z
    move-result v0
    if-eqz v0, :owd_run
    const/4 v0, 0x0
    return v0
    :owd_run
    invoke-static/range {p0 .. p13}, Laurabuyfix/LyricStyleFx;->onWordDrawOrig(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

