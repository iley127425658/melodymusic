.class public final Laurabuyfix/AuraMixV3;
.super Ljava/lang/Object;
.source "AuraMixV3.java"


# static fields
.field private static sSuB:Ljava/lang/reflect/Method;

.field private static sSuD:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyFadeWindow(Ljava/lang/Object;JJ)V
    .locals 6

    if-eqz p0, :cond_0

    .line 184
    :try_start_0
    const-string v0, "mix_xfade_enabled"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    cmp-long v0, p3, p1

    if-lez v0, :cond_0

    sub-long v0, p3, p1

    long-to-double v2, v0

    .line 186
    invoke-static {}, Laurabuyfix/AuraMixV3;->durationScale()D

    move-result-wide v4

    mul-double/2addr v2, v4

    const-wide v4, 0x4092c00000000000L    # 1200.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    double-to-long v2, v2

    const-wide/16 v4, 0x2

    mul-long/2addr v0, v4

    cmp-long v0, v2, v0

    if-gtz v0, :cond_0

    add-long p3, p1, v2

    .line 191
    :catchall_0
    :cond_0
    :try_start_1
    sget-object v0, Laurabuyfix/AuraMixV3;->sSuB:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 192
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "b"

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraMixV3;->sSuB:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 195
    :cond_1
    sget-object v0, Laurabuyfix/AuraMixV3;->sSuB:Ljava/lang/reflect/Method;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method public static applyMixCommand(Ljava/lang/Object;JJLjava/lang/Object;DIZDJDJJJD)V
    .locals 24

    move-object/from16 v0, p0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    .line 141
    :try_start_0
    const-string v2, "mix_xfade_enabled"

    invoke-static {v2}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    cmp-long v2, p3, p1

    if-lez v2, :cond_6

    sub-long v2, p3, p1

    long-to-double v4, v2

    .line 144
    invoke-static {}, Laurabuyfix/AuraMixV3;->durationScale()D

    move-result-wide v6

    mul-double/2addr v6, v4

    double-to-long v6, v6

    const-wide/16 v8, 0x9c4

    .line 145
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v8

    double-to-long v4, v4

    .line 146
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    cmp-long v8, v6, v4

    if-lez v8, :cond_0

    move-wide v6, v4

    :cond_0
    const-wide/16 v4, 0x2

    .line 148
    div-long/2addr v2, v4

    add-long v2, p1, v2

    .line 149
    div-long v4, v6, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v2, v4

    add-long/2addr v6, v2

    const-wide/16 v4, 0x0

    cmp-long v8, v2, v4

    if-gez v8, :cond_1

    sub-long/2addr v6, v2

    move-wide v2, v4

    :cond_1
    if-eqz p9, :cond_4

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    cmpl-double v8, p10, v4

    const/4 v9, 0x0

    if-lez v8, :cond_2

    cmpl-double v4, p14, v4

    if-lez v4, :cond_2

    sub-double v4, p10, p14

    .line 158
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    div-double v4, v4, p10

    const-wide v10, 0x3fb1eb851eb851ecL    # 0.07

    cmpl-double v4, v4, v10

    if-lez v4, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    move v4, v9

    :goto_0
    const-wide v10, 0x3fe8f5c28f5c28f6L    # 0.78

    cmpl-double v5, p22, v10

    if-lez v5, :cond_3

    move v5, v1

    goto :goto_1

    :cond_3
    move v5, v9

    :goto_1
    if-nez v4, :cond_5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    move/from16 v9, p9

    .line 163
    :cond_5
    :goto_2
    :try_start_2
    invoke-static {}, Laurabuyfix/AuraMixV3;->curveMixAlpha()D

    move-result-wide v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-wide v10, 0x3fb47ae147ae147bL    # 0.08

    mul-double/2addr v4, v10

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v10, v4

    mul-double v4, p6, v10

    goto :goto_3

    :catchall_0
    move-wide/from16 v2, p1

    move-wide/from16 v6, p3

    :catchall_1
    move/from16 v9, p9

    :catchall_2
    move-wide/from16 v4, p6

    goto :goto_3

    :cond_6
    move-wide/from16 v2, p1

    move-wide/from16 v6, p3

    move-wide/from16 v4, p6

    move/from16 v9, p9

    .line 169
    :goto_3
    :try_start_3
    sget-object v8, Laurabuyfix/AuraMixV3;->sSuD:Ljava/lang/reflect/Method;

    if-nez v8, :cond_7

    .line 170
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v10, "d"

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v13, "tu"

    invoke-static {v13}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v17, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    sget-object v18, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v19, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    sget-object v20, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v21, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v22, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v23, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v11 .. v23}, [Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    sput-object v8, Laurabuyfix/AuraMixV3;->sSuD:Ljava/lang/reflect/Method;

    .line 173
    invoke-virtual {v8, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 175
    :cond_7
    sget-object v1, Laurabuyfix/AuraMixV3;->sSuD:Ljava/lang/reflect/Method;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static/range {p10 .. p11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-static/range {p12 .. p13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static/range {p14 .. p15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    .line 176
    invoke-static/range {p16 .. p17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static/range {p18 .. p19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static/range {p20 .. p21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-static/range {p22 .. p23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    move-object/from16 p6, v2

    move-object/from16 p7, v3

    move-object/from16 p8, p5

    move-object/from16 p9, v4

    move-object/from16 p10, v5

    move-object/from16 p11, v6

    move-object/from16 p12, v7

    move-object/from16 p13, v8

    move-object/from16 p14, v9

    move-object/from16 p15, v10

    move-object/from16 p16, v11

    move-object/from16 p17, v12

    move-object/from16 p18, v13

    filled-new-array/range {p6 .. p18}, [Ljava/lang/Object;

    move-result-object v2

    .line 175
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private static curveMixAlpha()D
    .locals 3

    .line 106
    const-string v0, "mix_xfade_strength"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/AuraMixV3;->prefIndex(Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v2, :cond_0

    const-wide v0, 0x3fe3d70a3d70a3d7L    # 0.62

    goto :goto_0

    :cond_0
    const-wide v0, 0x3fd1eb851eb851ecL    # 0.28

    :goto_0
    return-wide v0
.end method

.method private static durationScale()D
    .locals 3

    .line 99
    const-string v0, "mix_xfade_duration"

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Laurabuyfix/AuraMixV3;->prefIndex(Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_0

    const-wide v0, 0x3fe6666666666666L    # 0.7

    return-wide v0

    :cond_0
    if-ne v0, v2, :cond_1

    const-wide v0, 0x3ff7333333333333L    # 1.45

    return-wide v0

    :cond_1
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public static mixCurve(D)D
    .locals 10

    .line 115
    :try_start_0
    const-string v0, "mix_xfade_enabled"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_1

    return-wide v0

    :cond_1
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, p0, v2

    if-ltz v4, :cond_2

    return-wide v2

    :cond_2
    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, p0

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    .line 118
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    .line 119
    invoke-static {}, Laurabuyfix/AuraMixV3;->curveMixAlpha()D

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-double v8, v2, v6

    mul-double/2addr v8, p0

    mul-double/2addr v6, v4

    add-double/2addr v8, v6

    cmpg-double p0, v8, v0

    if-gez p0, :cond_3

    goto :goto_0

    :cond_3
    cmpl-double p0, v8, v2

    if-lez p0, :cond_4

    move-wide v0, v2

    goto :goto_0

    :cond_4
    move-wide v0, v8

    :goto_0
    return-wide v0

    :catchall_0
    :cond_5
    :goto_1
    return-wide p0
.end method

.method private static on(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 19
    :try_start_0
    invoke-static {p0, v0}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static prefIndex(Ljava/lang/String;II)I
    .locals 0

    .line 89
    :try_start_0
    invoke-static {p0, p1}, Laurabuyfix/HubEnv;->prefInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    if-le p0, p2, :cond_1

    goto :goto_0

    :cond_1
    move p2, p0

    :goto_0
    return p2

    :catchall_0
    return p1
.end method

.method public static refineAcf(ILjava/lang/Object;ID)D
    .locals 2

    .line 25
    :try_start_0
    const-string p0, "auramix_v3_enabled"

    invoke-static {p0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    return-wide p3

    :cond_0
    if-lez p2, :cond_3

    .line 26
    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-static {p3, p4}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    int-to-double p0, p2

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    mul-double/2addr p0, v0

    const-wide v0, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v0, p0

    const-wide p0, 0x405c800000000000L    # 114.0

    div-double/2addr v0, p0

    .line 28
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide p0

    const-wide v0, 0x3fdeb851eb851eb8L    # 0.48

    div-double/2addr p0, v0

    const-wide/high16 v0, -0x4020000000000000L    # -0.5

    mul-double/2addr v0, p0

    mul-double/2addr v0, p0

    .line 29
    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide v0, 0x3fdae147ae147ae1L    # 0.42

    mul-double/2addr p0, v0

    const-wide v0, 0x3fe28f5c28f5c28fL    # 0.58

    add-double/2addr p0, v0

    mul-double/2addr p3, p0

    const-wide/16 p0, 0x0

    cmpg-double p2, p3, p0

    if-gez p2, :cond_2

    :goto_0
    move-wide p3, p0

    goto :goto_1

    :cond_2
    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    cmpl-double p2, p3, p0

    if-lez p2, :cond_3

    goto :goto_0

    :catchall_0
    :cond_3
    :goto_1
    return-wide p3
.end method

.method public static refineGainDb(Ljava/lang/Double;)Ljava/lang/Double;
    .locals 9

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 41
    :cond_0
    :try_start_0
    const-string v0, "auramix_v3_enabled"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "auramix_v3_gain"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 42
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    cmpl-double v4, v0, v2

    const-wide v5, 0x4003333333333333L    # 2.4

    if-lez v4, :cond_3

    sub-double/2addr v0, v2

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v7

    add-double/2addr v0, v2

    cmpl-double v2, v0, v5

    if-lez v2, :cond_4

    move-wide v0, v5

    goto :goto_0

    :cond_3
    const-wide/high16 v2, -0x3fe0000000000000L    # -8.0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_4

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    add-double/2addr v0, v7

    const-wide v7, 0x3feb333333333333L    # 0.85

    mul-double/2addr v0, v7

    add-double/2addr v0, v2

    const-wide/high16 v2, -0x3fdd000000000000L    # -9.5

    cmpg-double v4, v0, v2

    if-gez v4, :cond_4

    move-wide v0, v2

    :cond_4
    :goto_0
    const-wide v2, 0x3fa999999999999aL    # 0.05

    div-double/2addr v0, v2

    .line 51
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    mul-double/2addr v0, v2

    cmpl-double v2, v0, v5

    if-lez v2, :cond_5

    goto :goto_1

    :cond_5
    move-wide v5, v0

    .line 53
    :goto_1
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :goto_2
    return-object p0
.end method

.method public static refineLinearGain(D)D
    .locals 6

    .line 62
    :try_start_0
    const-string v0, "auramix_v3_enabled"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "auramix_v3_gain"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_5

    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_1

    goto :goto_1

    :cond_1
    const-wide v0, 0x3ff3333333333333L    # 1.2

    cmpl-double v2, p0, v0

    if-lez v2, :cond_2

    sub-double v2, p0, v0

    const-wide v4, 0x3fd6666666666666L    # 0.35

    mul-double/2addr v2, v4

    add-double/2addr v2, v0

    goto :goto_0

    :cond_2
    move-wide v2, p0

    :goto_0
    const-wide v0, 0x3fd47ae147ae147bL    # 0.32

    cmpg-double v4, p0, v0

    if-gez v4, :cond_3

    sub-double/2addr p0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr p0, v2

    add-double v2, p0, v0

    :cond_3
    const-wide p0, 0x3fd3333333333333L    # 0.3

    cmpg-double v0, v2, p0

    if-gez v0, :cond_4

    move-wide v2, p0

    :cond_4
    return-wide v2

    :catchall_0
    :cond_5
    :goto_1
    return-wide p0
.end method

.method public static refineTailWindow(J)J
    .locals 7

    .line 77
    :try_start_0
    const-string v0, "auramix_v3_enabled"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "auramix_tail_grid"

    invoke-static {v0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_1

    return-wide p0

    :cond_1
    long-to-double v2, p0

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    div-double/2addr v2, v4

    .line 79
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x14

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x64

    cmp-long v6, p0, v4

    if-ltz v6, :cond_2

    cmp-long v6, v2, v4

    if-gez v6, :cond_2

    move-wide v2, v4

    :cond_2
    cmp-long v0, v2, v0

    if-lez v0, :cond_3

    move-wide p0, v2

    :catchall_0
    :cond_3
    :goto_0
    return-wide p0
.end method
