.class public final Laurabuyfix/ThemeFade;
.super Ljava/lang/Object;
.source "ThemeFade.java"


# static fields
.field private static sInitBg:Z = false

.field private static sLastWindowBg:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hookTheme(Ljava/lang/Object;)V
    .registers 5

    .line 16
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 18
    :cond_7
    invoke-static {p0}, Laurabuyfix/UiScale;->pageBg(Landroid/content/Context;)I

    move-result v0

    .line 19
    sget-boolean v1, Laurabuyfix/ThemeFade;->sInitBg:Z

    if-nez v1, :cond_15

    .line 20
    sput v0, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    const/4 p0, 0x1

    .line 21
    sput-boolean p0, Laurabuyfix/ThemeFade;->sInitBg:Z

    return-void

    .line 24
    :cond_15
    sget v1, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    if-eq v0, v1, :cond_25

    .line 26
    sput v0, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    const/16 v2, 0xfa

    .line 27
    invoke-static {v2}, Laurabuyfix/MotionFx;->dur(I)I

    move-result v2

    int-to-long v2, v2

    invoke-static {p0, v1, v0, v2, v3}, Laurabuyfix/ThemeFade;->runCrossfade(Landroid/app/Activity;IIJ)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_25

    :catchall_25
    :cond_25
    return-void
.end method

.method public static onNightModeChange(Landroid/app/Activity;)V
    .registers 5

    if-eqz p0, :cond_27

    .line 34
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_27

    .line 35
    :cond_9
    invoke-static {p0}, Laurabuyfix/UiScale;->pageBg(Landroid/content/Context;)I

    move-result v0

    .line 36
    sget-boolean v1, Laurabuyfix/ThemeFade;->sInitBg:Z

    if-nez v1, :cond_17

    .line 37
    sput v0, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    const/4 p0, 0x1

    .line 38
    sput-boolean p0, Laurabuyfix/ThemeFade;->sInitBg:Z

    return-void

    .line 41
    :cond_17
    sget v1, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    if-eq v0, v1, :cond_27

    .line 43
    sput v0, Laurabuyfix/ThemeFade;->sLastWindowBg:I

    const/16 v2, 0x12c

    .line 44
    invoke-static {v2}, Laurabuyfix/MotionFx;->dur(I)I

    move-result v2

    int-to-long v2, v2

    invoke-static {p0, v1, v0, v2, v3}, Laurabuyfix/ThemeFade;->runCrossfade(Landroid/app/Activity;IIJ)V
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_27

    :catchall_27
    :cond_27
    :goto_27
    return-void
.end method

.method private static runCrossfade(Landroid/app/Activity;IIJ)V
    .registers 7

    .line 51
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    :cond_7
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_16

    .line 54
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 57
    :cond_16
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 58
    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x2

    .line 59
    new-array p0, p0, [F

    fill-array-data p0, :array_3c

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 60
    invoke-virtual {p0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 61
    sget-object p3, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 62
    new-instance p3, Laurabuyfix/ThemeFade$1;

    invoke-direct {p3, v0, p1, p2}, Laurabuyfix/ThemeFade$1;-><init>(Landroid/graphics/drawable/ColorDrawable;II)V

    invoke-virtual {p0, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 68
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3b

    :catchall_3b
    return-void

    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
