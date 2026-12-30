.class public final Laurabuyfix/UiScale;
.super Ljava/lang/Object;
.source "UiScale.java"


# static fields
.field private static inited:Z = false

.field private static mPageBg:Ljava/lang/reflect/Method;

.field private static mScrim:Ljava/lang/reflect/Method;

.field private static mSetText:Ljava/lang/reflect/Method;

.field private static mSp:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .registers 2

    if-eqz p0, :cond_d

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_f

    :cond_d
    const/high16 p0, 0x40400000    # 3.0f

    :goto_f
    mul-float/2addr p1, p0

    .line 69
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static init()V
    .registers 5

    .line 21
    sget-boolean v0, Laurabuyfix/UiScale;->inited:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 22
    sput-boolean v0, Laurabuyfix/UiScale;->inited:Z

    .line 24
    :try_start_8
    const-string v1, "aurabuyfix.DesignTokens"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_4f

    .line 26
    :try_start_e
    const-string v2, "setTextSizeScaled"

    const-class v3, Landroid/widget/TextView;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/UiScale;->mSetText:Ljava/lang/reflect/Method;

    .line 27
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_21

    .line 30
    :catchall_21
    :try_start_21
    const-string v2, "sp"

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/UiScale;->mSp:Ljava/lang/reflect/Method;

    .line 31
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_32
    .catchall {:try_start_21 .. :try_end_32} :catchall_32

    .line 34
    :catchall_32
    :try_start_32
    const-string v2, "pageBgForContext"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/UiScale;->mPageBg:Ljava/lang/reflect/Method;

    .line 35
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_43
    .catchall {:try_start_32 .. :try_end_43} :catchall_43

    .line 38
    :catchall_43
    :try_start_43
    const-string v2, "scrimColor"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/UiScale;->mScrim:Ljava/lang/reflect/Method;

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_4f
    .catchall {:try_start_43 .. :try_end_4f} :catchall_4f

    :catchall_4f
    return-void
.end method

.method public static isDark(Landroid/content/Context;)Z
    .registers 3

    .line 90
    invoke-static {p0}, Laurabuyfix/UiScale;->pageBg(Landroid/content/Context;)I

    move-result p0

    .line 91
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x12b

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x24b

    add-int/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x72

    add-int/2addr v0, p0

    const p0, 0x1f400

    if-ge v0, p0, :cond_1f

    const/4 p0, 0x1

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    return p0
.end method

.method public static lerpColor(IIF)I
    .registers 8

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_d

    return p1

    .line 97
    :cond_d
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    .line 98
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    .line 99
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    .line 100
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v3, p0

    .line 101
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static pageBg(Landroid/content/Context;)I
    .registers 4

    .line 73
    invoke-static {}, Laurabuyfix/UiScale;->init()V

    .line 75
    :try_start_3
    sget-object v0, Laurabuyfix/UiScale;->mPageBg:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_17

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_17

    return p0

    :catchall_17
    :cond_17
    if-eqz p0, :cond_2c

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_2c

    const/high16 p0, -0x1000000

    goto :goto_2d

    :cond_2c
    const/4 p0, -0x1

    :goto_2d
    return p0
.end method

.method public static scrim()I
    .registers 2

    .line 82
    invoke-static {}, Laurabuyfix/UiScale;->init()V

    .line 84
    :try_start_3
    sget-object v0, Laurabuyfix/UiScale;->mScrim:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_13

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    return v0

    :catchall_13
    :cond_13
    const/high16 v0, 0x52000000

    return v0
.end method

.method public static setText(Landroid/widget/TextView;F)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 46
    :cond_3
    invoke-static {}, Laurabuyfix/UiScale;->init()V

    .line 48
    :try_start_6
    sget-object v0, Laurabuyfix/UiScale;->mSetText:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_17

    .line 49
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    :cond_17
    const/4 v0, 0x2

    .line 53
    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public static textPx(Landroid/content/Context;F)F
    .registers 5

    .line 58
    invoke-static {}, Laurabuyfix/UiScale;->init()V

    .line 61
    :try_start_3
    sget-object v0, Laurabuyfix/UiScale;->mSp:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1a

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1a

    :catchall_1a
    :cond_1a
    if-eqz p0, :cond_27

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_29

    :cond_27
    const/high16 p0, 0x40400000    # 3.0f

    :goto_29
    mul-float/2addr p1, p0

    return p1
.end method
