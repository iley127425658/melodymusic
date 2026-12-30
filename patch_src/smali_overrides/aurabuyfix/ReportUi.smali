.class public final Laurabuyfix/ReportUi;
.super Ljava/lang/Object;
.source "ReportUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportUi$WordCloudView;,
        Laurabuyfix/ReportUi$RhythmChartView;,
        Laurabuyfix/ReportUi$GenrePieView;,
        Laurabuyfix/ReportUi$ChevronView;,
        Laurabuyfix/ReportUi$Controller;
    }
.end annotation


# static fields
.field static final APPLE_EASE:Landroid/view/animation/PathInterpolator;

.field private static final COVER_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field static final FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

.field private static final IO_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field static final REFRESH_SPIN_MS:J = 0x1a4L

.field private static active:Laurabuyfix/ReportUi$Controller;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ReportUi;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x2

    .line 46
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportUi;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    .line 50
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea3d70a    # 0.32f

    const v2, 0x3f3851ec    # 0.72f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    .line 52
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/ReportUi;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    .line 862
    new-instance v0, Laurabuyfix/ReportUi$1;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Laurabuyfix/ReportUi$1;-><init>(I)V

    sput-object v0, Laurabuyfix/ReportUi;->COVER_CACHE:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Z
    .locals 0

    .line 44
    invoke-static {p0}, Laurabuyfix/ReportUi;->isDark(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000()Landroid/util/LruCache;
    .locals 1

    .line 44
    sget-object v0, Laurabuyfix/ReportUi;->COVER_CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;F)I
    .locals 0

    .line 44
    invoke-static {p0, p1}, Laurabuyfix/ReportUi;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 44
    invoke-static/range {p0 .. p6}, Laurabuyfix/ReportUi;->lp(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 44
    invoke-static {p0, p1, p2}, Laurabuyfix/ReportUi;->roundBg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Landroid/content/Context;F)F
    .locals 0

    .line 44
    invoke-static {p0, p1}, Laurabuyfix/ReportUi;->dpf(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .locals 1

    .line 44
    sget-object v0, Laurabuyfix/ReportUi;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 44
    sget-object v0, Laurabuyfix/ReportUi;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$900(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Laurabuyfix/ReportUi;->loadCoverInto(Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method static createInlineController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 2

    .line 92
    new-instance v0, Laurabuyfix/ReportUi$Controller;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1, p2}, Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method static createRouteController(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 2

    .line 88
    new-instance v0, Laurabuyfix/ReportUi$Controller;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p2}, Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;ZLandroid/view/View;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method static darkOf(Landroid/content/Context;)Z
    .locals 0

    .line 104
    invoke-static {p0}, Laurabuyfix/ReportUi;->isDark(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static disposeInlineController(Ljava/lang/Object;)V
    .locals 1

    .line 100
    instance-of v0, p0, Laurabuyfix/ReportUi$Controller;

    if-eqz v0, :cond_0

    check-cast p0, Laurabuyfix/ReportUi$Controller;

    invoke-virtual {p0}, Laurabuyfix/ReportUi$Controller;->disposeInline()V

    :cond_0
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 124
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

.method private static dpf(Landroid/content/Context;F)F
    .locals 0

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method static inlineRoot(Ljava/lang/Object;)Landroid/view/View;
    .locals 0

    .line 96
    check-cast p0, Laurabuyfix/ReportUi$Controller;

    iget-object p0, p0, Laurabuyfix/ReportUi$Controller;->root:Landroid/view/View;

    return-object p0
.end method

.method private static isDark(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 109
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 110
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "x"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 112
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "t"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 114
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "p"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "dark"

    .line 115
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v0

    :cond_0
    const-string v3, "light"

    .line 116
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    return v1

    .line 120
    :catchall_0
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v2, 0x20

    if-ne p0, v2, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method

.method private static loadCoverInto(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    .line 867
    invoke-virtual {p1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 868
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 869
    :cond_0
    sget-object v0, Laurabuyfix/ReportUi;->COVER_CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 870
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 871
    :cond_1
    sget-object v0, Laurabuyfix/ReportUi;->IO_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Laurabuyfix/ReportUi$2;

    invoke-direct {v1, p0, p1}, Laurabuyfix/ReportUi$2;-><init>(Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static lp(IIIIIILandroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 139
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p0, p2

    .line 140
    invoke-static {p6, p0}, Laurabuyfix/ReportUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p1, p3

    invoke-static {p6, p1}, Laurabuyfix/ReportUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p2, p4

    invoke-static {p6, p2}, Laurabuyfix/ReportUi;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p3, p5

    invoke-static {p6, p3}, Laurabuyfix/ReportUi;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method public static openFromMyPage()V
    .locals 0

    .line 66
    invoke-static {}, Laurabuyfix/ReportNav;->open()V

    return-void
.end method

.method static remainMs(JFJ)J
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-gez v1, :cond_0

    :goto_0
    move p2, v0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p2, v0

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    long-to-float p0, p0

    mul-float/2addr p0, p2

    .line 59
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-long p0, p0

    cmp-long p2, p0, p3

    if-gez p2, :cond_2

    goto :goto_2

    :cond_2
    move-wide p3, p0

    :goto_2
    return-wide p3
.end method

.method private static roundBg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 132
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 133
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 134
    invoke-static {p2, p1}, Laurabuyfix/ReportUi;->dpf(Landroid/content/Context;F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 3

    .line 71
    :try_start_0
    new-instance v0, Laurabuyfix/ReportUi$Controller;

    invoke-direct {v0, p0}, Laurabuyfix/ReportUi$Controller;-><init>(Landroid/app/Activity;)V

    .line 72
    sget-object v1, Laurabuyfix/ReportUi;->active:Laurabuyfix/ReportUi$Controller;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    iput-boolean v2, v1, Laurabuyfix/ReportUi$Controller;->disposed:Z

    .line 73
    :cond_0
    sput-object v0, Laurabuyfix/ReportUi;->active:Laurabuyfix/ReportUi$Controller;

    .line 74
    iget-object v0, v0, Laurabuyfix/ReportUi$Controller;->root:Landroid/view/View;

    invoke-static {v0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static teardown(Landroid/app/Activity;)V
    .locals 2

    .line 79
    sget-object v0, Laurabuyfix/ReportUi;->active:Laurabuyfix/ReportUi$Controller;

    if-eqz v0, :cond_0

    .line 80
    iget-object v1, v0, Laurabuyfix/ReportUi$Controller;->act:Landroid/app/Activity;

    if-ne v1, p0, :cond_0

    const/4 p0, 0x1

    .line 81
    iput-boolean p0, v0, Laurabuyfix/ReportUi$Controller;->disposed:Z

    const/4 p0, 0x0

    .line 82
    invoke-static {p0}, Laurabuyfix/ReportData;->setListener(Laurabuyfix/ReportData$DataUpdated;)V

    .line 83
    sput-object p0, Laurabuyfix/ReportUi;->active:Laurabuyfix/ReportUi$Controller;

    :cond_0
    return-void
.end method
