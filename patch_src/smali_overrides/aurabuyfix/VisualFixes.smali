.class public final Laurabuyfix/VisualFixes;
.super Ljava/lang/Object;
.source "VisualFixes.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cfDamping()F
    .locals 2

    .line 36
    const-string v0, "coverflow_plus_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3f666666    # 0.9f

    goto :goto_0

    :cond_0
    const v0, 0x3f5c28f6    # 0.86f

    :goto_0
    return v0
.end method

.method public static cfShadowElevation()F
    .locals 2

    .line 45
    const-string v0, "coverflow_shadow_fix"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x41900000    # 18.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41400000    # 12.0f

    :goto_0
    return v0
.end method

.method public static cfStiffness()F
    .locals 2

    .line 39
    const-string v0, "coverflow_plus_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x43aa0000    # 340.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x43a00000    # 320.0f

    :goto_0
    return v0
.end method

.method public static cfVelocityFactor()F
    .locals 2

    .line 42
    const-string v0, "coverflow_plus_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_0
    const v0, 0x3e6147ae    # 0.22f

    :goto_0
    return v0
.end method

.method public static edgeAlphas(Z)[F
    .locals 9

    .line 71
    const-string v0, "home_edge_fade_fix"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x4

    if-nez v0, :cond_1

    const v0, 0x3f2e147b    # 0.68f

    const v8, 0x3eae147b    # 0.34f

    if-eqz p0, :cond_0

    .line 72
    new-array p0, v7, [F

    aput v2, p0, v6

    aput v0, p0, v1

    aput v8, p0, v4

    aput v5, p0, v3

    goto :goto_0

    :cond_0
    new-array p0, v7, [F

    aput v5, p0, v6

    aput v8, p0, v1

    aput v0, p0, v4

    aput v2, p0, v3

    :goto_0
    return-object p0

    :cond_1
    const v0, 0x3f4ccccd    # 0.8f

    const v8, 0x3ee147ae    # 0.44f

    if-eqz p0, :cond_2

    .line 74
    new-array p0, v7, [F

    aput v2, p0, v6

    aput v0, p0, v1

    aput v8, p0, v4

    aput v5, p0, v3

    goto :goto_1

    :cond_2
    new-array p0, v7, [F

    aput v5, p0, v6

    aput v8, p0, v1

    aput v0, p0, v4

    aput v2, p0, v3

    :goto_1
    return-object p0
.end method

.method public static edgePositions()[F
    .locals 8

    .line 66
    const-string v0, "home_edge_fade_fix"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x4

    if-eqz v0, :cond_0

    new-array v0, v7, [F

    aput v5, v0, v6

    const v5, 0x3e99999a    # 0.3f

    aput v5, v0, v1

    const v1, 0x3f1eb852    # 0.62f

    aput v1, v0, v4

    aput v2, v0, v3

    goto :goto_0

    :cond_0
    new-array v0, v7, [F

    aput v5, v0, v6

    const v5, 0x3eae147b    # 0.34f

    aput v5, v0, v1

    const v1, 0x3f2e147b    # 0.68f

    aput v1, v0, v4

    aput v2, v0, v3

    :goto_0
    return-object v0
.end method

.method public static fmHorizontalPaddingDp()F
    .locals 2

    .line 48
    const-string v0, "heartbeat_full_bleed"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41900000    # 18.0f

    :goto_0
    return v0
.end method

.method public static isMixHandoffProtected(ZZ)Z
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static seamlessBlurScale()F
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 58
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "seamlessBackdropBlurScale"

    const/high16 v3, -0x40800000    # -1.0f

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_0

    cmpg-float v2, v1, v0

    if-gtz v2, :cond_0

    move v0, v1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static seamlessDimOrig(FF)F
    .locals 4

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    cmpl-float v1, p0, v2

    if-lez v1, :cond_1

    move p0, v2

    .line 20
    :cond_1
    :goto_0
    :try_start_0
    const-string v1, "seamless_dim_fix"

    const/4 v3, 0x1

    invoke-static {v1, v3}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_4

    cmpg-float v1, p1, v0

    if-gez v1, :cond_2

    move p1, v0

    goto :goto_1

    :cond_2
    cmpl-float v0, p1, v2

    if-lez v0, :cond_3

    move p1, v2

    :cond_3
    :goto_1
    mul-float/2addr p1, p0

    return p1

    :catchall_0
    :cond_4
    cmpg-float v1, p1, v0

    if-gez v1, :cond_5

    move p1, v0

    goto :goto_2

    :cond_5
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_6

    move p1, v1

    :cond_6
    :goto_2
    const v1, 0x3e3851ec    # 0.18f

    .line 26
    invoke-static {v0, v1, p0}, Laurabuyfix/VisualFixes;->smoothstep(FFF)F

    move-result p0

    mul-float/2addr p1, p0

    return p1
.end method

.method public static seamlessDimDefault(F)F
    .locals 1

    const v0, 0x3f0ccccd    # 0.55f

    .line 52
    invoke-static {p0, v0}, Laurabuyfix/VisualFixes;->seamlessDim(FF)F

    move-result p0

    return p0
.end method

.method public static seamlessDimPure(FF)F
    .locals 3

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_1

    move p1, v1

    :cond_1
    :goto_0
    cmpg-float v1, p0, v0

    if-gez v1, :cond_2

    move p0, v0

    goto :goto_1

    :cond_2
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p0, v1

    if-lez v2, :cond_3

    move p0, v1

    :cond_3
    :goto_1
    const v1, 0x3e3851ec    # 0.18f

    .line 32
    invoke-static {v0, v1, p0}, Laurabuyfix/VisualFixes;->smoothstep(FFF)F

    move-result p0

    mul-float/2addr p1, p0

    return p1
.end method

.method public static smoothstep(FFF)F
    .locals 2

    cmpl-float v0, p1, p0

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    :goto_0
    const/4 p0, 0x0

    cmpg-float p1, p2, p0

    if-gez p1, :cond_1

    move v1, p0

    goto :goto_1

    :cond_1
    cmpl-float p0, p2, v1

    if-lez p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, p2

    :goto_1
    mul-float p0, v1, v1

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr v1, p1

    const/high16 p1, 0x40400000    # 3.0f

    sub-float/2addr p1, v1

    mul-float/2addr p0, p1

    return p0
.end method

.method public static seamlessDim(FF)F
    .locals 1
    invoke-static {p0, p1}, Laurabuyfix/MotionSeamless;->seamlessDim(FF)F
    move-result v0
    return v0
.end method

