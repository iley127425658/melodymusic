.class public final Laurabuyfix/IntroDots;
.super Ljava/lang/Object;
.source "IntroDots.java"


# static fields
.field private static final BREATH_MS:F = 4300.0f

.field private static final HANDOFF_MS:F = 420.0f

.field private static final MIN_INTRO_MS:F = 1200.0f

.field private static volatile cachedLines:Ljava/util/List;

.field private static final dotPaint:Landroid/graphics/Paint;

.field private static volatile hasInkColor:Z

.field private static volatile hi5LinesField:Ljava/lang/reflect/Field;

.field private static volatile hi5PosField:Ljava/lang/reflect/Field;

.field private static volatile inkColor:I

.field private static volatile lastPosUpdateWall:J

.field private static volatile positionMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Laurabuyfix/IntroDots;->dotPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activeFor(Ljava/util/List;J)Z
    .locals 2

    .line 54
    invoke-static {p0}, Laurabuyfix/IntroDotsOpt;->firstSungCached(Ljava/util/List;)I

    move-result p0

    int-to-float v0, p0

    const/high16 v1, 0x44960000    # 1200.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    int-to-long v0, p0

    cmp-long p0, p1, v0

    if-gez p0, :cond_0

    const-wide/16 v0, -0x7d0

    cmp-long p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static dpFallback()F
    .locals 1

    .line 131
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40200000    # 2.5f

    :goto_0
    return v0
.end method

.method public static drawOn(Landroid/graphics/Canvas;Ljava/lang/Object;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_11

    .line 64
    const-string v2, "intro_wait_dots"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 65
    :cond_0
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 66
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    .line 67
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_2

    :cond_1
    return-void

    .line 69
    :cond_2
    sget-object v2, Laurabuyfix/IntroDots;->cachedLines:Ljava/util/List;

    .line 70
    sget-wide v3, Laurabuyfix/IntroDots;->positionMs:J

    const-wide/16 v5, 0x0

    .line 72
    :try_start_0
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 73
    iget-wide v8, v7, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    cmp-long v8, v8, v5

    if-ltz v8, :cond_3

    iget-wide v3, v7, Laurabuyfix/PlaybackProbe$Track;->positionMs:J

    sput-wide v3, Laurabuyfix/IntroDots;->positionMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sput-wide v7, Laurabuyfix/IntroDots;->lastPosUpdateWall:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    if-eqz v1, :cond_8

    .line 75
    sget-wide v7, Laurabuyfix/IntroDots;->positionMs:J

    cmp-long v7, v7, v5

    if-nez v7, :cond_8

    .line 77
    :try_start_1
    sget-object v7, Laurabuyfix/IntroDots;->hi5LinesField:Ljava/lang/reflect/Field;

    if-nez v7, :cond_4

    .line 78
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "m"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    sput-object v7, Laurabuyfix/IntroDots;->hi5LinesField:Ljava/lang/reflect/Field;

    .line 79
    :cond_4
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 80
    instance-of v8, v7, Ljava/util/List;

    if-eqz v8, :cond_5

    check-cast v7, Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    sput-object v7, Laurabuyfix/IntroDots;->cachedLines:Ljava/util/List;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-object v2, v7

    .line 83
    :catchall_2
    :cond_5
    :try_start_3
    sget-object v7, Laurabuyfix/IntroDots;->hi5PosField:Ljava/lang/reflect/Field;

    if-nez v7, :cond_6

    .line 84
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "r0"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    sput-object v7, Laurabuyfix/IntroDots;->hi5PosField:Ljava/lang/reflect/Field;

    .line 85
    :cond_6
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v7

    cmp-long v9, v7, v5

    if-gtz v9, :cond_7

    .line 87
    sget-wide v9, Laurabuyfix/IntroDots;->positionMs:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    cmp-long v5, v9, v5

    if-nez v5, :cond_8

    :cond_7
    :try_start_4
    sput-wide v7, Laurabuyfix/IntroDots;->positionMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Laurabuyfix/IntroDots;->lastPosUpdateWall:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-wide v3, v7

    .line 90
    :catchall_4
    :cond_8
    invoke-static {v2, v3, v4}, Laurabuyfix/IntroDots;->activeFor(Ljava/util/List;J)Z

    move-result v5

    if-nez v5, :cond_9

    return-void

    .line 92
    :cond_9
    :try_start_5
    invoke-static {v2}, Laurabuyfix/IntroDotsOpt;->firstSungCached(Ljava/util/List;)I

    move-result v2

    int-to-long v5, v2

    sub-long v7, v5, v3

    long-to-float v7, v7

    const/4 v8, 0x0

    .line 93
    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    if-lez v2, :cond_a

    long-to-float v9, v3

    int-to-float v10, v2

    div-float/2addr v9, v10

    goto :goto_0

    :cond_a
    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    .line 94
    invoke-static {v9, v8, v10}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v9

    const-wide/16 v11, 0x10cc

    .line 95
    rem-long v11, v3, v11

    long-to-float v11, v11

    const v12, 0x45866000    # 4300.0f

    div-float/2addr v11, v12

    float-to-double v11, v11

    const-wide v13, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v11, v12

    add-float/2addr v11, v12

    long-to-float v13, v3

    int-to-float v2, v2

    const/high16 v14, 0x43d20000    # 420.0f

    sub-float/2addr v2, v14

    cmpl-float v2, v13, v2

    if-ltz v2, :cond_c

    cmp-long v2, v3, v5

    if-gez v2, :cond_c

    div-float/2addr v7, v14

    sub-float v2, v10, v7

    const v3, 0x3ee66666    # 0.45f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_b

    const v4, 0x3e8f5c29    # 0.28f

    div-float/2addr v2, v3

    mul-float/2addr v2, v4

    add-float/2addr v2, v10

    goto :goto_1

    :cond_b
    sub-float/2addr v2, v3

    const v3, 0x3f0ccccd    # 0.55f

    div-float/2addr v2, v3

    const v3, 0x3f2147ae    # 0.63f

    mul-float/2addr v2, v3

    const v3, 0x3fa3d70a    # 1.28f

    sub-float/2addr v3, v2

    const v2, 0x3f266666    # 0.65f

    .line 101
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 102
    :goto_1
    invoke-static {v7, v8, v10}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v3

    goto :goto_2

    :cond_c
    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v11, v2

    const v2, 0x3f6b851f    # 0.92f

    add-float/2addr v2, v11

    move v3, v10

    .line 107
    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getDensity()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v4, v8

    if-lez v4, :cond_d

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getDensity()I

    move-result v4

    int-to-float v4, v4

    goto :goto_3

    :cond_d
    invoke-static {}, Laurabuyfix/IntroDots;->dpFallback()F

    move-result v4

    :goto_3
    const v5, 0x40accccd    # 5.4f

    mul-float/2addr v5, v4

    mul-float/2addr v5, v2

    const/high16 v2, 0x41840000    # 16.5f

    mul-float/2addr v2, v4

    .line 110
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v12

    sub-float/2addr v6, v2

    sub-float/2addr v6, v5

    .line 111
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const v11, 0x3e19999a    # 0.15f

    mul-float/2addr v7, v11

    add-float/2addr v7, v5

    const/high16 v11, 0x40c00000    # 6.0f

    mul-float/2addr v4, v11

    add-float/2addr v7, v4

    .line 113
    invoke-static/range {p1 .. p1}, Laurabuyfix/IntroDotsOpt;->inkColorCached(Ljava/lang/Object;)I

    move-result v4

    const/4 v11, 0x0

    move v12, v11

    :goto_4
    const/4 v13, 0x3

    if-ge v12, v13, :cond_10

    const v13, 0x4049999a    # 3.15f

    mul-float/2addr v13, v9

    int-to-float v14, v12

    sub-float/2addr v13, v14

    .line 115
    invoke-static {v13, v8, v10}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result v13

    mul-float/2addr v14, v2

    add-float/2addr v14, v6

    .line 117
    sget-object v15, Laurabuyfix/IntroDots;->dotPaint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    invoke-virtual {v15, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v8, 0x3f47ae14    # 0.78f

    mul-float/2addr v13, v8

    const v8, 0x3e6147ae    # 0.22f

    add-float/2addr v13, v8

    mul-float/2addr v13, v3

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v13, v8

    float-to-int v8, v13

    if-gez v8, :cond_e

    move v8, v11

    :cond_e
    const/16 v13, 0xff

    if-le v8, v13, :cond_f

    move v8, v13

    .line 121
    :cond_f
    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 122
    invoke-virtual {v0, v14, v7, v5, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    const/4 v8, 0x0

    goto :goto_4

    .line 124
    :cond_10
    instance-of v0, v1, Landroid/view/View;

    if-eqz v0, :cond_11

    .line 125
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_11
    :goto_5
    return-void
.end method

.method public static drawOn(Ljava/lang/Object;Landroid/graphics/Canvas;)V
    .locals 0

    .line 60
    invoke-static {p1, p0}, Laurabuyfix/IntroDots;->drawOn(Landroid/graphics/Canvas;Ljava/lang/Object;)V

    return-void
.end method

.method public static firstSungStartMs(Ljava/util/List;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 41
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    .line 43
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 44
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 46
    :cond_1
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->startOf(Ljava/lang/Object;)I

    move-result v3

    if-nez v1, :cond_2

    if-lez v3, :cond_2

    move v1, v3

    .line 48
    :cond_2
    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->textOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/AiWordLyrics;->isSungText(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    :goto_2
    return v0
.end method

.method private static resolveInkColor(Ljava/lang/Object;)I
    .locals 11

    .line 136
    sget-boolean v0, Laurabuyfix/IntroDots;->hasInkColor:Z

    if-eqz v0, :cond_0

    if-nez p0, :cond_0

    sget p0, Laurabuyfix/IntroDots;->inkColor:I

    return p0

    .line 138
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 139
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/util/List;

    if-ne v5, v6, :cond_3

    .line 140
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 141
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_3

    move-object v5, v4

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 142
    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 143
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x4

    if-le v5, v6, :cond_1

    goto :goto_2

    .line 145
    :cond_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v5

    array-length v6, v5

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_3

    aget-object v8, v5, v7

    .line 146
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "android.text.TextPaint"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x1

    .line 147
    invoke-virtual {v8, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 148
    invoke-virtual {v8, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/text/TextPaint;

    if-eqz v8, :cond_2

    .line 149
    invoke-virtual {v8}, Landroid/text/TextPaint;->getColor()I

    move-result v10

    if-eqz v10, :cond_2

    .line 150
    invoke-virtual {v8}, Landroid/text/TextPaint;->getColor()I

    move-result p0

    sput p0, Laurabuyfix/IntroDots;->inkColor:I

    .line 151
    sput-boolean v9, Laurabuyfix/IntroDots;->hasInkColor:Z

    .line 152
    sget p0, Laurabuyfix/IntroDots;->inkColor:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public static setLines(Ljava/util/List;)V
    .locals 0

    .line 32
    sput-object p0, Laurabuyfix/IntroDots;->cachedLines:Ljava/util/List;

    return-void
.end method

.method public static setPos(J)V
    .locals 0

    .line 36
    sput-wide p0, Laurabuyfix/IntroDots;->positionMs:J

    .line 37
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Laurabuyfix/IntroDots;->lastPosUpdateWall:J

    return-void
.end method
