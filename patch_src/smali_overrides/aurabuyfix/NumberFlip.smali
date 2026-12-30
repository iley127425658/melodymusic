.class public final Laurabuyfix/NumberFlip;
.super Ljava/lang/Object;
.source "NumberFlip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/NumberFlip$ChartOverlay;
    }
.end annotation


# static fields
.field private static final INTERP:Landroid/view/animation/PathInterpolator;

.field public static final SLOT_SHORT:[Ljava/lang/String;

.field private static final TAG_WRAP_HOST:I = 0x51f10005


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 26
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    const v4, 0x3f47ae14    # 0.78f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;

    .line 27
    const-string v9, "\u508d\u665a"

    const-string v10, "\u591c\u665a"

    const-string v5, "\u51cc\u6668"

    const-string v6, "\u6e05\u6668"

    const-string v7, "\u4e0a\u5348"

    const-string v8, "\u5348\u540e"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/NumberFlip;->SLOT_SHORT:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/view/animation/PathInterpolator;
    .registers 1

    .line 25
    sget-object v0, Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method static synthetic access$200(IIF)I
    .registers 3

    .line 25
    invoke-static {p0, p1, p2}, Laurabuyfix/NumberFlip;->blend(IIF)I

    move-result p0

    return p0
.end method

.method private static blend(IIF)I
    .registers 8

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v1, v0

    ushr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v1, v0

    ushr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v2, v0

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v2, v0

    ushr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-float v3, v0

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v4, v0

    int-to-float v0, v4

    mul-float/2addr v0, p2

    add-float/2addr v3, v0

    and-int/lit16 p0, p0, 0xff

    int-to-float v0, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v0, p0

    float-to-int p0, v1

    shl-int/lit8 p0, p0, 0x18

    float-to-int p1, v2

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    float-to-int p1, v3

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    float-to-int p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static flip(Landroid/view/View;JJI)V
    .registers 9

    if-nez p0, :cond_3

    return-void

    .line 35
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44480000    # 800.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setCameraDistance(F)V

    .line 36
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const v0, 0x51f10002

    .line 37
    invoke-virtual {p0, v0, p5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/4 v0, 0x2

    .line 38
    new-array v0, v0, [F

    fill-array-data v0, :array_58

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 39
    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 p1, 0xf0

    .line 40
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 41
    sget-object p1, Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 42
    new-instance p1, Laurabuyfix/NumberFlip$1;

    invoke-direct {p1, p5, p0}, Laurabuyfix/NumberFlip$1;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 60
    new-instance p1, Laurabuyfix/NumberFlip$2;

    invoke-direct {p1, p5, p0}, Laurabuyfix/NumberFlip$2;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 72
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_52
    .catchall {:try_start_3 .. :try_end_52} :catchall_53

    goto :goto_57

    :catchall_53
    move-exception p0

    .line 74
    :try_start_54
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_57

    :catchall_57
    :goto_57
    return-void

    :array_58
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static flipSwapText(Landroid/widget/TextView;Ljava/lang/String;JJ)V
    .registers 9

    if-nez p0, :cond_3

    return-void

    .line 456
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44480000    # 800.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setCameraDistance(F)V

    const/4 v0, 0x2

    .line 457
    new-array v0, v0, [F

    fill-array-data v0, :array_4e

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 458
    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {v0, p2, p3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 p2, 0xf0

    .line 459
    invoke-static {p2, p3, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {v0, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 460
    sget-object p2, Laurabuyfix/NumberFlip;->INTERP:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 461
    new-instance p2, Laurabuyfix/NumberFlip$5;

    invoke-direct {p2, p0, p1}, Laurabuyfix/NumberFlip$5;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 480
    new-instance p2, Laurabuyfix/NumberFlip$6;

    invoke-direct {p2, p0, p1}, Laurabuyfix/NumberFlip$6;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 488
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_48
    .catchall {:try_start_3 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception p0

    .line 490
    :try_start_4a
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4d

    :catchall_4d
    :goto_4d
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static installOverlay(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/View;Z[IIIZJJ)Laurabuyfix/NumberFlip$ChartOverlay;
    .registers 25

    move-object v1, p2

    const/4 v2, 0x0

    if-eqz p1, :cond_e0

    if-nez v1, :cond_8

    goto/16 :goto_e0

    .line 89
    :cond_8
    :try_start_8
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    const v3, 0x51f10005

    if-eqz v0, :cond_26

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 90
    invoke-virtual {p2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 91
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_27

    :cond_26
    move-object v0, v2

    :goto_27
    const/4 v4, 0x0

    const/4 v5, -0x1

    if-nez v0, :cond_64

    .line 93
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3a

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_3b

    :cond_3a
    move-object v0, p1

    .line 94
    :goto_3b
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 95
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 96
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 98
    invoke-virtual {v0, v8, v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move-object v0, v8

    :cond_64
    move v3, v4

    .line 106
    :goto_65
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_7d

    .line 107
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    instance-of v6, v6, Laurabuyfix/NumberFlip$ChartOverlay;

    if-eqz v6, :cond_7a

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Laurabuyfix/NumberFlip$ChartOverlay;

    goto :goto_7e

    :cond_7a
    add-int/lit8 v3, v3, 0x1

    goto :goto_65

    :cond_7d
    move-object v3, v2

    :goto_7e
    if-nez v3, :cond_a5

    .line 110
    new-instance v3, Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    move-object v6, v3

    move/from16 v8, p3

    move-object/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v12, p7

    invoke-direct/range {v6 .. v12}, Laurabuyfix/NumberFlip$ChartOverlay;-><init>(Landroid/content/Context;Z[IIIZ)V

    .line 111
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v5, Laurabuyfix/NumberFlip$3;

    invoke-direct {v5, v0, p2, v3}, Laurabuyfix/NumberFlip$3;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Laurabuyfix/NumberFlip$ChartOverlay;)V

    invoke-virtual {p2, v5}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    goto :goto_b9

    :cond_a5
    move/from16 v5, p3

    .line 129
    iput-boolean v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->isPie:Z

    move-object/from16 v5, p4

    .line 130
    iput-object v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->palette:[I

    move/from16 v5, p5

    .line 131
    iput v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->accent:I

    move/from16 v5, p6

    .line 132
    iput v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->holeColor:I

    move/from16 v5, p7

    .line 133
    iput-boolean v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->dark:Z

    .line 135
    :goto_b9
    iput-object v1, v3, Laurabuyfix/NumberFlip$ChartOverlay;->targetRef:Landroid/view/View;

    .line 136
    invoke-static {p0}, Laurabuyfix/NumberFlip;->readStats(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v3, Laurabuyfix/NumberFlip$ChartOverlay;->stats:Ljava/lang/Object;

    .line 137
    iput-boolean v4, v3, Laurabuyfix/NumberFlip$ChartOverlay;->laidOut:Z

    const/4 v4, 0x0

    .line 138
    invoke-virtual {p2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 139
    new-instance v4, Laurabuyfix/NumberFlip$4;

    invoke-direct {v4, p2}, Laurabuyfix/NumberFlip$4;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    move-wide/from16 v4, p8

    move-wide/from16 v6, p10

    .line 149
    invoke-virtual {v3, v4, v5, v6, v7}, Laurabuyfix/NumberFlip$ChartOverlay;->startSweep(JJ)V
    :try_end_d6
    .catchall {:try_start_8 .. :try_end_d6} :catchall_d7

    return-object v3

    :catchall_d7
    move-exception v0

    .line 152
    :try_start_d8
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_db

    :catchall_db
    const/high16 v0, 0x3f800000    # 1.0f

    .line 153
    :try_start_dd
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V
    :try_end_e0
    .catchall {:try_start_dd .. :try_end_e0} :catchall_e0

    :catchall_e0
    :cond_e0
    :goto_e0
    return-object v2
.end method

.method private static readStats(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 159
    const-string v0, "lastStats"

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return-object v1

    .line 161
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 162
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_13

    return-object p0

    .line 165
    :catchall_13
    :try_start_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x1

    .line 166
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 167
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_13 .. :try_end_23} :catchall_24

    return-object p0

    :catchall_24
    return-object v1
.end method
