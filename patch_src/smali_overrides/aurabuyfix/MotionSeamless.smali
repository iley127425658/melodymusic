.class public final Laurabuyfix/MotionSeamless;
.super Ljava/lang/Object;
.source "MotionSeamless.java"


# static fields
.field private static inited:Z = false

.field private static mAllowPushOrig:Ljava/lang/reflect/Method;

.field private static mDimOrig:Ljava/lang/reflect/Method;

.field private static mExpandOrig:Ljava/lang/reflect/Method;

.field private static mFavFallback:Ljava/lang/reflect/Method;

.field private static mFavOrig:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowPush(Ljava/lang/String;ZZZ)Z
    .registers 8

    .line 45
    invoke-static {}, Laurabuyfix/MotionSeamless;->init()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 47
    :try_start_5
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v2

    if-lt v2, v1, :cond_c

    return v0

    .line 51
    :cond_c
    sget-object v2, Laurabuyfix/MotionSeamless;->mAllowPushOrig:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_2c

    .line 52
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    filled-new-array {p0, v3, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {v2, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_2c

    return p0

    :catchall_2c
    :cond_2c
    if-eqz p1, :cond_35

    .line 55
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result p0

    if-nez p0, :cond_35

    move v0, v1

    :cond_35
    return v0
.end method

.method private static clamp01(F)F
    .registers 3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method public static expandScope(Ljava/lang/String;Z)Z
    .registers 6

    .line 59
    invoke-static {}, Laurabuyfix/MotionSeamless;->init()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 61
    :try_start_5
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v2

    if-lt v2, v1, :cond_c

    return v0

    .line 62
    :cond_c
    sget-object v2, Laurabuyfix/MotionSeamless;->mExpandOrig:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_24

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p0, v3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_24

    return p0

    :catchall_24
    :cond_24
    if-eqz p1, :cond_2d

    .line 64
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result p0

    if-nez p0, :cond_2d

    move v0, v1

    :cond_2d
    return v0
.end method

.method public static favTabSpec()Ljava/lang/Object;
    .registers 2

    .line 79
    invoke-static {}, Laurabuyfix/MotionSeamless;->init()V

    const/4 v0, 0x0

    .line 81
    :try_start_4
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result v1

    if-nez v1, :cond_14

    sget-object v1, Laurabuyfix/MotionSeamless;->mFavFallback:Ljava/lang/reflect/Method;

    if-nez v1, :cond_f

    goto :goto_14

    .line 84
    :cond_f
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 82
    :cond_14
    :goto_14
    sget-object v1, Laurabuyfix/MotionSeamless;->mFavOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1d

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1d

    return-object v0

    .line 87
    :catchall_1d
    :cond_1d
    :try_start_1d
    sget-object v1, Laurabuyfix/MotionSeamless;->mFavOrig:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_25

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_1d .. :try_end_25} :catchall_25

    :catchall_25
    :cond_25
    return-object v0
.end method

.method private static init()V
    .registers 8

    .line 17
    const-string v0, "aurabuyfix.SeamlessPlus"

    sget-boolean v1, Laurabuyfix/MotionSeamless;->inited:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x1

    .line 18
    sput-boolean v1, Laurabuyfix/MotionSeamless;->inited:Z

    .line 20
    :try_start_a
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "allowPushOrig"

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/MotionSeamless;->mAllowPushOrig:Ljava/lang/reflect/Method;

    .line 21
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_25
    .catchall {:try_start_a .. :try_end_25} :catchall_25

    .line 24
    :catchall_25
    :try_start_25
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "expandScopeOrig"

    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MotionSeamless;->mExpandOrig:Ljava/lang/reflect/Method;

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_3c
    .catchall {:try_start_25 .. :try_end_3c} :catchall_3c

    .line 28
    :catchall_3c
    :try_start_3c
    const-string v0, "aurabuyfix.VisualFixes"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "seamlessDimOrig"

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MotionSeamless;->mDimOrig:Ljava/lang/reflect/Method;

    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_55
    .catchall {:try_start_3c .. :try_end_55} :catchall_55

    .line 32
    :catchall_55
    :try_start_55
    const-string v0, "aurabuyfix.FavTabMotion"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 33
    const-string v2, "favTabTransitionSpecOrig"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/MotionSeamless;->mFavOrig:Ljava/lang/reflect/Method;

    .line 34
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 35
    const-string v2, "nativeFallback"

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/MotionSeamless;->mFavFallback:Ljava/lang/reflect/Method;

    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_72
    .catchall {:try_start_55 .. :try_end_72} :catchall_72

    :catchall_72
    return-void
.end method

.method public static seamlessDim(FF)F
    .registers 5

    .line 68
    invoke-static {}, Laurabuyfix/MotionSeamless;->init()V

    .line 69
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_14

    .line 70
    invoke-static {p1}, Laurabuyfix/MotionSeamless;->clamp01(F)F

    move-result p1

    invoke-static {p0}, Laurabuyfix/MotionSeamless;->clamp01(F)F

    move-result p0

    :goto_12
    mul-float/2addr p1, p0

    return p1

    .line 73
    :cond_14
    :try_start_14
    sget-object v0, Laurabuyfix/MotionSeamless;->mDimOrig:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_30

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p0
    :try_end_2f
    .catchall {:try_start_14 .. :try_end_2f} :catchall_30

    return p0

    .line 75
    :catchall_30
    :cond_30
    invoke-static {p1}, Laurabuyfix/MotionSeamless;->clamp01(F)F

    move-result p1

    invoke-static {p0}, Laurabuyfix/MotionSeamless;->clamp01(F)F

    move-result p0

    goto :goto_12
.end method
