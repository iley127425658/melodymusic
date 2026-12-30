.class public final Laurabuyfix/AuraUiKit;
.super Ljava/lang/Object;
.source "AuraUiKit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraUiKit$ShimmerView;
    }
.end annotation


# static fields
.field public static final FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

.field private static final MAIN:Landroid/os/Handler;

.field private static sHomeIntroShown:Z

.field private static volatile sLastRelayoutAt:J

.field private static sLifecycleRegistered:Z

.field private static sOverlayAnim:Landroid/animation/ValueAnimator;

.field private static sOverlayRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sTopActivity:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 42
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ecccccd    # 0.4f

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/AuraUiKit;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/AuraUiKit;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 46
    sput-boolean v0, Laurabuyfix/AuraUiKit;->sLifecycleRegistered:Z

    .line 47
    sput-boolean v0, Laurabuyfix/AuraUiKit;->sHomeIntroShown:Z

    .line 48
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/AuraUiKit;->sOverlayRef:Ljava/lang/ref/WeakReference;

    const-wide/16 v0, 0x0

    .line 375
    sput-wide v0, Laurabuyfix/AuraUiKit;->sLastRelayoutAt:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accent(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x9d5f01

    goto :goto_0

    :cond_0
    const p0, -0xcb7d01

    :goto_0
    return p0
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/AuraUiKit;->sTopActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$002(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 0

    .line 38
    sput-object p0, Laurabuyfix/AuraUiKit;->sTopActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;
    .locals 0

    .line 38
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/AuraUiKit;->bar(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraUiKit;->barLp(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/AuraUiKit;->sOverlayRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 38
    sput-object p0, Laurabuyfix/AuraUiKit;->sOverlayRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 38
    sget-object v0, Laurabuyfix/AuraUiKit;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$502(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 38
    sput-object p0, Laurabuyfix/AuraUiKit;->sOverlayAnim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$700(Landroid/view/View;I)V
    .locals 0

    .line 38
    invoke-static {p0, p1}, Laurabuyfix/AuraUiKit;->forceRelayoutTree(Landroid/view/View;I)V

    return-void
.end method

.method public static animationsEnabled(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x1

    .line 79
    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 80
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "animator_duration_scale"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v1, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float p0, p0, v1

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :catchall_0
    :goto_0
    return v0
.end method

.method public static attachContext(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_1

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x10

    if-ge v0, v3, :cond_1

    .line 154
    :try_start_0
    instance-of v0, v1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast v1, Landroid/app/Activity;

    sput-object v1, Laurabuyfix/AuraUiKit;->sTopActivity:Landroid/app/Activity;

    goto :goto_1

    .line 155
    :cond_0
    instance-of v0, v1, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    move v0, v2

    goto :goto_0

    .line 158
    :cond_1
    :goto_1
    invoke-static {p0}, Laurabuyfix/AuraUiKit;->registerApp(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static bar(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;
    .locals 2

    const/high16 v0, 0x40e00000    # 7.0f

    .line 250
    invoke-static {p0, p1, v0}, Laurabuyfix/AuraUiKit;->shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object p1

    const/4 v0, 0x0

    .line 251
    invoke-virtual {p1, v0}, Laurabuyfix/AuraUiKit$ShimmerView;->setClickable(Z)V

    .line 252
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {p0, v1}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p3, p3

    invoke-static {p0, p3}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v0, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Laurabuyfix/AuraUiKit$ShimmerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private static barLp(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 257
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 259
    invoke-static {p0, p1}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    int-to-float p1, p2

    .line 260
    invoke-static {p0, p1}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method public static cardBg(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xe4e2dc

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static cardRadiusPx(Landroid/content/Context;)I
    .locals 1

    const/high16 v0, 0x41c00000    # 24.0f

    .line 60
    invoke-static {p0, v0}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static dismissHomeLoading()V
    .locals 3

    .line 266
    :try_start_0
    sget-object v0, Laurabuyfix/AuraUiKit;->sOverlayAnim:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    .line 267
    sput-object v1, Laurabuyfix/AuraUiKit;->sOverlayAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 268
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 269
    :cond_0
    sget-object v0, Laurabuyfix/AuraUiKit;->sOverlayRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 270
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Laurabuyfix/AuraUiKit;->sOverlayRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 271
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 272
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static divider(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x16ffffff

    goto :goto_0

    :cond_0
    const/high16 p0, 0x12000000

    :goto_0
    return p0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    if-nez p0, :cond_0

    .line 64
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 65
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static fixHomeTopPadding(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    if-nez p0, :cond_0

    return-object p0

    .line 423
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    .line 424
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    const-string v2, "c"

    .line 425
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const-string v3, "d"

    .line 426
    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    const-string v3, "i35"

    .line 431
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v6, v5, v9

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v6, v5, v10

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    .line 432
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v4, v7

    const/high16 v1, 0x43040000    # 132.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v4, v8

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v4, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v4, v10

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method private static forceRelayoutTree(Landroid/view/View;I)V
    .locals 4

    if-eqz p0, :cond_1

    const/4 v0, 0x5

    if-le p1, v0, :cond_0

    goto :goto_1

    .line 402
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
    :catchall_0
    :try_start_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 405
    check-cast p0, Landroid/view/ViewGroup;

    .line 406
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/16 v1, 0x8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 407
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Laurabuyfix/AuraUiKit;->forceRelayoutTree(Landroid/view/View;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_1
    :cond_1
    :goto_1
    return-void
.end method

.method public static glassTint(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x66ffffff

    goto :goto_0

    :cond_0
    const/high16 p0, 0x33000000

    :goto_0
    return p0
.end method

.method public static innerRadiusPx(Landroid/content/Context;)I
    .locals 1

    const/high16 v0, 0x41800000    # 16.0f

    .line 61
    invoke-static {p0, v0}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static isDark(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x1

    .line 70
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 p0, p0, 0x30

    const/16 v1, 0x20

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    const/16 v1, 0x10

    if-ne p0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    :catchall_0
    :cond_1
    return v0
.end method

.method public static pageBg(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xf4f3f0

    goto :goto_0

    :cond_0
    const p0, -0xa0908

    :goto_0
    return p0
.end method

.method public static press(Landroid/view/View;F)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance v0, Laurabuyfix/AuraUiKit$1;

    invoke-direct {v0, p1}, Laurabuyfix/AuraUiKit$1;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static declared-synchronized registerApp(Landroid/content/Context;)V
    .locals 2

    const-class v0, Laurabuyfix/AuraUiKit;

    monitor-enter v0

    .line 126
    :try_start_0
    sget-boolean v1, Laurabuyfix/AuraUiKit;->sLifecycleRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 127
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_2

    .line 128
    monitor-exit v0

    return-void

    .line 129
    :cond_2
    :try_start_2
    new-instance v1, Laurabuyfix/AuraUiKit$2;

    invoke-direct {v1}, Laurabuyfix/AuraUiKit$2;-><init>()V

    invoke-virtual {p0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 p0, 0x1

    .line 144
    sput-boolean p0, Laurabuyfix/AuraUiKit;->sLifecycleRegistered:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 146
    :catchall_0
    monitor-exit v0

    return-void
.end method

.method public static relayoutHomeOnce()V
    .locals 7

    .line 380
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 381
    const-class v2, Laurabuyfix/AuraUiKit;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 382
    :try_start_1
    sget-wide v3, Laurabuyfix/AuraUiKit;->sLastRelayoutAt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x1f40

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    monitor-exit v2

    return-void

    .line 383
    :cond_0
    sput-wide v0, Laurabuyfix/AuraUiKit;->sLastRelayoutAt:J

    .line 384
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x2

    :try_start_2
    new-array v1, v0, [J

    .line 385
    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-wide v3, v1, v2

    .line 386
    sget-object v5, Laurabuyfix/AuraUiKit;->MAIN:Landroid/os/Handler;

    new-instance v6, Laurabuyfix/AuraUiKit$4;

    invoke-direct {v6}, Laurabuyfix/AuraUiKit$4;-><init>()V

    invoke-virtual {v5, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 384
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_1
    return-void

    :array_0
    .array-data 8
        0x104
        0x2ee
    .end array-data
.end method

.method public static sectionLabel(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x716450

    goto :goto_0

    :cond_0
    const p0, -0x756a5a

    :goto_0
    return p0
.end method

.method public static shimmer(Landroid/content/Context;ZF)Laurabuyfix/AuraUiKit$ShimmerView;
    .locals 1

    .line 281
    new-instance v0, Laurabuyfix/AuraUiKit$ShimmerView;

    invoke-direct {v0, p0, p1, p2}, Laurabuyfix/AuraUiKit$ShimmerView;-><init>(Landroid/content/Context;ZF)V

    return-object v0
.end method

.method public static showHomeLoading(J)V
    .locals 2

    .line 171
    sget-object v0, Laurabuyfix/AuraUiKit;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/AuraUiKit$3;

    invoke-direct {v1, p0, p1}, Laurabuyfix/AuraUiKit$3;-><init>(J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static showHomeLoadingOnce()V
    .locals 2

    .line 164
    sget-boolean v0, Laurabuyfix/AuraUiKit;->sHomeIntroShown:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 165
    sput-boolean v0, Laurabuyfix/AuraUiKit;->sHomeIntroShown:Z

    const-wide/16 v0, 0x384

    .line 166
    invoke-static {v0, v1}, Laurabuyfix/AuraUiKit;->showHomeLoading(J)V

    return-void
.end method

.method public static textPrimary(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xd0c09

    goto :goto_0

    :cond_0
    const p0, -0xe8e7e4

    :goto_0
    return p0
.end method

.method public static textSecondary(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x5f5b50

    goto :goto_0

    :cond_0
    const p0, -0x918c80

    :goto_0
    return p0
.end method
