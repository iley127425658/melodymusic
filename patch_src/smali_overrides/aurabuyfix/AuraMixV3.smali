.class public final Laurabuyfix/AuraMixV3;
.super Ljava/lang/Object;
.source "AuraMixV3.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static on(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 10
    :try_start_0
    invoke-static {p0, v0}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method public static refineAcf(ILjava/lang/Object;ID)D
    .locals 2

    .line 16
    :try_start_0
    const-string p0, "auramix_v3_enabled"

    invoke-static {p0}, Laurabuyfix/AuraMixV3;->on(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    return-wide p3

    :cond_0
    if-lez p2, :cond_3

    .line 17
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

    .line 19
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide p0

    const-wide v0, 0x3fdeb851eb851eb8L    # 0.48

    div-double/2addr p0, v0

    const-wide/high16 v0, -0x4020000000000000L    # -0.5

    mul-double/2addr v0, p0

    mul-double/2addr v0, p0

    .line 20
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

    .line 32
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

    .line 33
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 34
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

    .line 42
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    mul-double/2addr v0, v2

    cmpl-double v2, v0, v5

    if-lez v2, :cond_5

    goto :goto_1

    :cond_5
    move-wide v5, v0

    .line 44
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

    .line 53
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

    .line 54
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

    .line 68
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

    .line 70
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
