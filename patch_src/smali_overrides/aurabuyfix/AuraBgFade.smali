.class public final Laurabuyfix/AuraBgFade;
.super Ljava/lang/Object;
.source "AuraBgFade.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraBgFade$ContextHolder;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static mPeekReal:Ljava/lang/reflect/Method;

.field private static mSharedGet:Ljava/lang/reflect/Method;

.field private static sAnim:Landroid/animation/ValueAnimator;

.field private static sCurrentColor:I

.field private static sDrawable:Landroid/graphics/drawable/ColorDrawable;

.field private static sHasColor:Z

.field private static sLastRun:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/AuraBgFade;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 18
    sput v0, Laurabuyfix/AuraBgFade;->sCurrentColor:I

    .line 19
    sput-boolean v0, Laurabuyfix/AuraBgFade;->sHasColor:Z

    const-wide/16 v0, 0x0

    .line 20
    sput-wide v0, Laurabuyfix/AuraBgFade;->sLastRun:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()J
    .registers 2

    .line 14
    sget-wide v0, Laurabuyfix/AuraBgFade;->sLastRun:J

    return-wide v0
.end method

.method static synthetic access$002(J)J
    .registers 2

    .line 14
    sput-wide p0, Laurabuyfix/AuraBgFade;->sLastRun:J

    return-wide p0
.end method

.method static synthetic access$100(Ljava/lang/String;)I
    .registers 1

    .line 14
    invoke-static {p0}, Laurabuyfix/AuraBgFade;->resolveColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$200()Landroid/graphics/drawable/ColorDrawable;
    .registers 1

    .line 14
    sget-object v0, Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;

    return-object v0
.end method

.method public static crossfadeWindowBg(Landroid/app/Activity;IJZ)V
    .registers 7

    .line 44
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 46
    :cond_7
    sget-object v0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    :cond_11
    if-eqz p4, :cond_1a

    .line 47
    sget-boolean p4, Laurabuyfix/AuraBgFade;->sHasColor:Z

    if-eqz p4, :cond_1a

    sget p4, Laurabuyfix/AuraBgFade;->sCurrentColor:I

    goto :goto_1b

    :cond_1a
    move p4, p1

    .line 48
    :goto_1b
    sput p1, Laurabuyfix/AuraBgFade;->sCurrentColor:I

    const/4 v0, 0x1

    .line 49
    sput-boolean v0, Laurabuyfix/AuraBgFade;->sHasColor:Z

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_64

    if-ne p4, p1, :cond_29

    goto :goto_64

    .line 54
    :cond_29
    sget-object v0, Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;

    if-nez v0, :cond_34

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    sput-object v0, Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;

    .line 55
    :cond_34
    sget-object v0, Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0, p4}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    .line 56
    sget-object v0, Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x2

    .line 57
    new-array p0, p0, [F

    fill-array-data p0, :array_6e

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    sput-object p0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    .line 58
    invoke-virtual {p0, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 59
    sget-object p0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    sget-object p2, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 60
    sget-object p0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    new-instance p2, Laurabuyfix/AuraBgFade$2;

    invoke-direct {p2, p4, p1}, Laurabuyfix/AuraBgFade$2;-><init>(II)V

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 66
    sget-object p0, Laurabuyfix/AuraBgFade;->sAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_6c

    .line 51
    :cond_64
    :goto_64
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_6c
    .catchall {:try_start_0 .. :try_end_6c} :catchall_6c

    :catchall_6c
    :goto_6c
    return-void

    nop

    :array_6e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static onTrackChange(Ljava/lang/String;)V
    .registers 3

    .line 27
    sget-object v0, Laurabuyfix/AuraBgFade;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/AuraBgFade$1;

    invoke-direct {v1, p0}, Laurabuyfix/AuraBgFade$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static resolveColor(Ljava/lang/String;)I
    .registers 18

    const v0, -0xededee

    .line 74
    :try_start_3
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 75
    invoke-static {v1}, Laurabuyfix/UiScale;->pageBg(Landroid/content/Context;)I

    move-result v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    const/4 v1, 0x0

    .line 80
    :try_start_e
    sget-object v2, Laurabuyfix/AuraBgFade;->mSharedGet:Ljava/lang/reflect/Method;

    if-nez v2, :cond_26

    .line 81
    const-string v2, "aurabuyfix.SharedArtCache"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getNativeBitmap"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraBgFade;->mSharedGet:Ljava/lang/reflect/Method;

    :cond_26
    if-eqz p0, :cond_3f

    .line 83
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3f

    .line 84
    sget-object v2, Laurabuyfix/AuraBgFade;->mSharedGet:Ljava/lang/reflect/Method;

    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 85
    instance-of v3, v2, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_3f

    check-cast v2, Landroid/graphics/Bitmap;
    :try_end_3e
    .catchall {:try_start_e .. :try_end_3e} :catchall_3f

    goto :goto_40

    :catchall_3f
    :cond_3f
    move-object v2, v1

    :goto_40
    if-nez v2, :cond_73

    .line 90
    :try_start_42
    sget-object v3, Laurabuyfix/AuraBgFade;->mPeekReal:Ljava/lang/reflect/Method;

    if-nez v3, :cond_5a

    .line 91
    const-string v3, "aurabuyfix.CoverOverlay"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "peekReal"

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraBgFade;->mPeekReal:Ljava/lang/reflect/Method;

    :cond_5a
    if-eqz p0, :cond_73

    .line 93
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_73

    .line 94
    sget-object v3, Laurabuyfix/AuraBgFade;->mPeekReal:Ljava/lang/reflect/Method;

    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 95
    instance-of v3, v1, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_73

    check-cast v1, Landroid/graphics/Bitmap;
    :try_end_72
    .catchall {:try_start_42 .. :try_end_72} :catchall_73

    move-object v2, v1

    :catchall_73
    :cond_73
    if-eqz v2, :cond_f4

    .line 99
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_7d

    goto/16 :goto_f4

    .line 101
    :cond_7d
    :try_start_7d
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-lez v1, :cond_f4

    if-gtz v3, :cond_8b

    goto/16 :goto_f4

    :cond_8b
    const-wide/16 v4, 0x0

    const/4 v7, 0x0

    move-wide v9, v4

    move v11, v7

    const/4 v12, 0x1

    move-wide v7, v9

    :goto_92
    const/4 v13, 0x6

    if-gt v12, v13, :cond_da

    const/4 v14, 0x1

    :goto_96
    if-gt v14, v13, :cond_d4

    add-int/lit8 v15, v1, -0x1

    mul-int v6, v1, v14

    int-to-float v6, v6

    const/high16 v16, 0x40e00000    # 7.0f

    div-float v6, v6, v16

    float-to-int v6, v6

    .line 107
    invoke-static {v15, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/lit8 v15, v3, -0x1

    mul-int v13, v3, v12

    int-to-float v13, v13

    div-float v13, v13, v16

    float-to-int v13, v13

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-virtual {v2, v6, v13}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 108
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v13

    move/from16 v16, v1

    move-object v15, v2

    int-to-long v1, v13

    add-long/2addr v4, v1

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v7, v1

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v9, v1

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v14, v14, 0x1

    move-object v2, v15

    move/from16 v1, v16

    const/4 v13, 0x6

    goto :goto_96

    :cond_d4
    move/from16 v16, v1

    move-object v15, v2

    add-int/lit8 v12, v12, 0x1

    goto :goto_92

    :cond_da
    if-nez v11, :cond_dd

    return v0

    :cond_dd
    int-to-long v1, v11

    .line 113
    div-long/2addr v4, v1

    long-to-int v3, v4

    div-long/2addr v7, v1

    long-to-int v4, v7

    div-long/2addr v9, v1

    long-to-int v1, v9

    int-to-float v2, v3

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v4, v4

    mul-float/2addr v4, v3

    float-to-int v4, v4

    int-to-float v1, v1

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 115
    invoke-static {v2, v4, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0
    :try_end_f4
    .catchall {:try_start_7d .. :try_end_f4} :catchall_f4

    :catchall_f4
    :cond_f4
    :goto_f4
    return v0
.end method
