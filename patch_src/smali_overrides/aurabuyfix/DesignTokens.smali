.class public final Laurabuyfix/DesignTokens;
.super Ljava/lang/Object;
.source "DesignTokens.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/DesignTokens$GlyphDrawable;
    }
.end annotation


# static fields
.field public static final BLUR_BAR_DP:F = 18.0f

.field public static final BLUR_TAB_DP:F = 12.0f

.field private static final FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

.field private static final ICON_PAINT:Landroid/graphics/Paint;

.field private static final ICON_PATH:Landroid/graphics/Path;

.field private static final ICON_RECT:Landroid/graphics/RectF;

.field private static final MAIN:Landroid/os/Handler;

.field public static final PRESS_IN_MS:J = 0x78L

.field public static final PRESS_OUT_MS:J = 0xb4L

.field public static final PRESS_SCALE:F = 0.96f

.field public static final RADIUS_CARD:F = 24.0f

.field public static final RADIUS_INNER:F = 12.0f

.field private static final TAG_BUY_HDR_BG:Ljava/lang/String; = "dt_buy_hdr_backdrop"

.field private static fDensityI:Ljava/lang/reflect/Field;

.field private static fDensityJ:Ljava/lang/reflect/Field;

.field private static fDy0A:Ljava/lang/reflect/Field;

.field private static mColAccent:Ljava/lang/reflect/Method;

.field private static mColBg:Ljava/lang/reflect/Method;

.field private static mColCard:Ljava/lang/reflect/Method;

.field private static mColOutline:Ljava/lang/reflect/Method;

.field private static mColTextPri:Ljava/lang/reflect/Method;

.field private static mColTextSec:Ljava/lang/reflect/Method;

.field private static mStateGetValue:Ljava/lang/reflect/Method;

.field private static mToArgb:Ljava/lang/reflect/Method;

.field private static sColorReflInit:Z

.field private static volatile sComposeDensity:F

.field private static volatile sComposeFontScale:F

.field private static volatile sLastAccentArgb:J

.field private static volatile sLastCardArgb:J

.field private static volatile sLastPageBgArgb:J

.field private static final sSkipOrder:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sSkipOuterTopBar:Z

.field private static final sSkipTitles:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sTheme:Ljava/lang/Object;

.field private static sToastHide:Ljava/lang/Runnable;

.field private static sToastView:Landroid/view/View;

.field private static volatile sUiScale:F


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 53
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/DesignTokens;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    .line 56
    sput v2, Laurabuyfix/DesignTokens;->sComposeDensity:F

    .line 57
    sput v4, Laurabuyfix/DesignTokens;->sComposeFontScale:F

    .line 58
    sput v4, Laurabuyfix/DesignTokens;->sUiScale:F

    const/4 v0, 0x0

    .line 59
    sput-boolean v0, Laurabuyfix/DesignTokens;->sSkipOuterTopBar:Z

    .line 64
    sput-boolean v0, Laurabuyfix/DesignTokens;->sColorReflInit:Z

    const-wide/16 v0, 0x0

    .line 67
    sput-wide v0, Laurabuyfix/DesignTokens;->sLastAccentArgb:J

    .line 68
    sput-wide v0, Laurabuyfix/DesignTokens;->sLastPageBgArgb:J

    .line 69
    sput-wide v0, Laurabuyfix/DesignTokens;->sLastCardArgb:J

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/DesignTokens;->MAIN:Landroid/os/Handler;

    .line 111
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Laurabuyfix/DesignTokens;->sSkipTitles:Ljava/util/IdentityHashMap;

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/DesignTokens;->sSkipOrder:Ljava/util/ArrayList;

    .line 498
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Laurabuyfix/DesignTokens;->ICON_PATH:Landroid/graphics/Path;

    .line 499
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Laurabuyfix/DesignTokens;->ICON_PAINT:Landroid/graphics/Paint;

    .line 500
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Laurabuyfix/DesignTokens;->ICON_RECT:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accent(Z)I
    .locals 3

    .line 317
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x9d5f01

    goto :goto_0

    :cond_0
    const v0, -0xcb7d01

    .line 318
    :goto_0
    invoke-static {}, Laurabuyfix/DesignTokens;->mAcc()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v1, v0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result v1

    .line 320
    invoke-static {}, Laurabuyfix/DesignTokens;->mBg()Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz p0, :cond_1

    const p0, -0xefedea

    goto :goto_1

    :cond_1
    const p0, -0xa0908

    :goto_1
    invoke-static {v2, p0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result p0

    .line 321
    invoke-static {v1}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result v2

    invoke-static {p0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result p0

    sub-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v2, 0x3d75c28f    # 0.06f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    .line 322
    :goto_2
    invoke-static {v0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    int-to-long v1, p0

    sput-wide v1, Laurabuyfix/DesignTokens;->sLastAccentArgb:J

    .line 323
    invoke-static {v0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    return p0
.end method

.method public static accentForContext(Landroid/content/Context;)I
    .locals 0

    .line 401
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->accent(Z)I

    move-result p0

    return p0
.end method

.method static synthetic access$000()Landroid/view/animation/PathInterpolator;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/DesignTokens;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method static synthetic access$100()Landroid/graphics/RectF;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/DesignTokens;->ICON_RECT:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->doShowToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Landroid/view/View;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/DesignTokens;->sToastView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$302(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 40
    sput-object p0, Laurabuyfix/DesignTokens;->sToastView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 40
    sget-object v0, Laurabuyfix/DesignTokens;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static addBuyHeaderBackdrop(Landroid/widget/FrameLayout;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    .line 755
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 756
    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "dt_buy_hdr_backdrop"

    if-ge v2, v3, :cond_2

    .line 757
    :try_start_1
    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 762
    :cond_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_4

    .line 763
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 764
    :cond_4
    invoke-static {v0, v2}, Laurabuyfix/DesignTokens;->newGlassView(Landroid/content/Context;Landroid/view/View;)Ljava/lang/Object;

    move-result-object v2

    .line 765
    instance-of v3, v2, Landroid/view/View;

    if-nez v3, :cond_5

    return-void

    .line 766
    :cond_5
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    .line 767
    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 768
    invoke-virtual {v3, v1}, Landroid/view/View;->setClickable(Z)V

    .line 769
    invoke-virtual {v3, v1}, Landroid/view/View;->setLongClickable(Z)V

    .line 770
    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 771
    invoke-static {v2, v0}, Laurabuyfix/DesignTokens;->styleReportHeaderGlass(Ljava/lang/Object;Landroid/content/Context;)V

    .line 772
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 774
    invoke-static {v0, v4}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 775
    invoke-static {v0, v4}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v4, 0x40800000    # 4.0f

    .line 776
    invoke-static {v0, v4}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 777
    invoke-static {v0, v4}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 778
    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 779
    invoke-virtual {p0, v3, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private static alphaColor(II)I
    .locals 2

    .line 282
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static animationsEnabled(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x1

    .line 453
    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    if-eqz p0, :cond_2

    .line 455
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
    :cond_2
    :goto_0
    return v0
.end method

.method public static blend(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 274
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 275
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 276
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 277
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 278
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static blurBarPx(Landroid/content/Context;)F
    .locals 0

    const/high16 p0, 0x41900000    # 18.0f

    return p0
.end method

.method private static buildBackPath()V
    .locals 4

    .line 503
    sget-object v0, Laurabuyfix/DesignTokens;->ICON_PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x41700000    # 15.0f

    .line 504
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v3, 0x41400000    # 12.0f

    .line 505
    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x41980000    # 19.0f

    .line 506
    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private static varargs callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    .line 721
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static cardBg(Z)I
    .locals 5

    .line 334
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result p0

    .line 335
    invoke-static {p0}, Laurabuyfix/DesignTokens;->pageBg(Z)I

    move-result v0

    const/4 v1, -0x1

    if-eqz p0, :cond_0

    const v2, -0xe4e2dc

    goto :goto_0

    :cond_0
    move v2, v1

    .line 337
    :goto_0
    invoke-static {}, Laurabuyfix/DesignTokens;->mCard()Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {v3, v2}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result v2

    .line 338
    invoke-static {v2}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result v3

    invoke-static {v0}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3c449ba6    # 0.012f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_3

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v1, -0x1000000

    :goto_1
    if-eqz p0, :cond_2

    const p0, 0x3d8f5c29    # 0.07f

    goto :goto_2

    :cond_2
    const p0, 0x3d23d70a    # 0.04f

    .line 339
    :goto_2
    invoke-static {v0, v1, p0}, Laurabuyfix/DesignTokens;->blend(IIF)I

    move-result v2

    :cond_3
    int-to-long v0, v2

    .line 341
    sput-wide v0, Laurabuyfix/DesignTokens;->sLastCardArgb:J

    return v2
.end method

.method public static cardBgForContext(Landroid/content/Context;)I
    .locals 0

    .line 405
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result p0

    return p0
.end method

.method public static cardRadiusF(Landroid/content/Context;)F
    .locals 0

    .line 172
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    return p0
.end method

.method public static cardRadiusPx(Landroid/content/Context;)I
    .locals 1

    const/high16 v0, 0x41c00000    # 24.0f

    .line 164
    invoke-static {p0, v0}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v0, 0x4

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static divider(Z)I
    .locals 1

    .line 368
    invoke-static {}, Laurabuyfix/DesignTokens;->mOutline()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result p0

    invoke-static {v0, p0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result p0

    .line 369
    invoke-static {p0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    const/16 v0, 0x1c

    invoke-static {p0, v0}, Laurabuyfix/DesignTokens;->alphaColor(II)I

    move-result p0

    return p0
.end method

.method private static doShowToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    .line 843
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->getTopContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    move-object p0, v1

    .line 844
    :cond_0
    invoke-static {p0}, Laurabuyfix/DesignTokens;->unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 845
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_0

    .line 848
    :cond_1
    invoke-static {}, Laurabuyfix/DesignTokens;->removeCurrentToast()V

    .line 850
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v1

    .line 851
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 852
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 853
    invoke-static {v1}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 854
    invoke-static {p1}, Laurabuyfix/DesignTokens;->sp(F)F

    move-result p1

    invoke-static {p0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v3

    mul-float/2addr p1, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 855
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x2

    .line 856
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 857
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v4, 0x42800000    # 64.0f

    invoke-static {p0, v4}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr p1, v4

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    const/high16 p1, 0x41900000    # 18.0f

    .line 858
    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v5}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v6, p1, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 859
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 860
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 862
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 863
    invoke-static {v1}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 864
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 865
    invoke-static {p0, v3}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v6, 0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v1}, Laurabuyfix/DesignTokens;->divider(Z)I

    move-result v1

    invoke-virtual {p1, v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 866
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 868
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/4 v1, -0x2

    .line 869
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 870
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x3eb

    .line 871
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 872
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    iput-object v1, p1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/4 v1, -0x3

    .line 873
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v1, 0x118

    .line 874
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x51

    .line 877
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/high16 v1, 0x42c00000    # 96.0f

    .line 878
    invoke-static {p0, v1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 880
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    .line 881
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-interface {v1, v2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 882
    sput-object v2, Laurabuyfix/DesignTokens;->sToastView:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 887
    :try_start_1
    invoke-static {p0}, Laurabuyfix/DesignTokens;->animationsEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 888
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 889
    invoke-static {p0, v5}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 890
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v3, 0xb4

    invoke-virtual {p0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object p1, Laurabuyfix/DesignTokens;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 893
    :cond_2
    new-instance p0, Laurabuyfix/DesignTokens$3;

    invoke-direct {p0, v2, v1}, Laurabuyfix/DesignTokens$3;-><init>(Landroid/view/View;Landroid/view/WindowManager;)V

    .line 913
    sput-object p0, Laurabuyfix/DesignTokens;->sToastHide:Ljava/lang/Runnable;

    .line 914
    sget-object p1, Laurabuyfix/DesignTokens;->MAIN:Landroid/os/Handler;

    const-wide/16 v0, 0x708

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-object v0, v2

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_1
    :goto_1
    if-eqz v0, :cond_4

    .line 917
    :try_start_2
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_4
    :goto_2
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 156
    invoke-static {p0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static dpf(Landroid/content/Context;F)F
    .locals 0

    .line 160
    invoke-static {p0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    return p1
.end method

.method public static drawBackArrow(Landroid/graphics/Canvas;IILandroid/graphics/Paint;)V
    .locals 3

    if-eqz p0, :cond_3

    if-lez p1, :cond_3

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 553
    invoke-static {v0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v1, v0

    if-eqz p3, :cond_1

    .line 556
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 557
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 558
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const v2, 0x4019999a    # 2.4f

    mul-float/2addr v0, v2

    .line 559
    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 561
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    int-to-float p1, p1

    sub-float/2addr p1, v1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    int-to-float p2, p2

    sub-float/2addr p2, v1

    mul-float/2addr p2, v0

    .line 562
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 p1, 0x41c00000    # 24.0f

    div-float/2addr v1, p1

    .line 563
    invoke-virtual {p0, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 564
    invoke-static {}, Laurabuyfix/DesignTokens;->buildBackPath()V

    if-eqz p3, :cond_2

    .line 565
    sget-object p1, Laurabuyfix/DesignTokens;->ICON_PATH:Landroid/graphics/Path;

    invoke-virtual {p0, p1, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 566
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    :goto_0
    return-void
.end method

.method public static drawStandardIcon(Landroid/graphics/Canvas;IFFIF)Z
    .locals 8

    if-eqz p0, :cond_3

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 512
    invoke-static {v2}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    .line 514
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 515
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    if-ne p1, v0, :cond_1

    const/4 p2, 0x0

    cmpl-float p2, p5, p2

    if-eqz p2, :cond_1

    .line 516
    invoke-virtual {p0, p5}, Landroid/graphics/Canvas;->rotate(F)V

    .line 517
    :cond_1
    invoke-virtual {p0, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 p2, -0x3ec00000    # -12.0f

    .line 518
    invoke-virtual {p0, p2, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 520
    sget-object p2, Laurabuyfix/DesignTokens;->ICON_PAINT:Landroid/graphics/Paint;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 521
    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 522
    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 523
    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    if-ne p1, v1, :cond_2

    const p1, 0x4019999a    # 2.4f

    .line 525
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 526
    invoke-static {}, Laurabuyfix/DesignTokens;->buildBackPath()V

    .line 527
    sget-object p1, Laurabuyfix/DesignTokens;->ICON_PATH:Landroid/graphics/Path;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    const p1, 0x40133333    # 2.3f

    .line 529
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 531
    sget-object p1, Laurabuyfix/DesignTokens;->ICON_RECT:Landroid/graphics/RectF;

    const/high16 p3, 0x40800000    # 4.0f

    const/high16 p4, 0x41a00000    # 20.0f

    invoke-virtual {p1, p3, p3, p4, p4}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v5, -0x3cfb0000    # -133.0f

    const/4 v6, 0x0

    const/high16 v4, -0x3f200000    # -7.0f

    move-object v2, p0

    move-object v3, p1

    move-object v7, p2

    .line 532
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 533
    sget-object p5, Laurabuyfix/DesignTokens;->ICON_PATH:Landroid/graphics/Path;

    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    const/high16 v0, 0x41000000    # 8.0f

    .line 534
    invoke-virtual {p5, p3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 535
    invoke-virtual {p5, p3, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 536
    invoke-virtual {p5, v0, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 537
    invoke-virtual {p0, p5, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/high16 v4, 0x432d0000    # 173.0f

    .line 539
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 540
    invoke-virtual {p5}, Landroid/graphics/Path;->reset()V

    const/high16 p1, 0x41800000    # 16.0f

    .line 541
    invoke-virtual {p5, p4, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 542
    invoke-virtual {p5, p4, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 543
    invoke-virtual {p5, p1, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 544
    invoke-virtual {p0, p5, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 546
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    return v1

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static effectiveDark(Z)Z
    .locals 2

    .line 310
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->getTopContext()Landroid/content/Context;

    move-result-object v0

    .line 311
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return p0
.end method

.method private static ensureColorRefl()Z
    .locals 11

    .line 207
    sget-boolean v0, Laurabuyfix/DesignTokens;->sColorReflInit:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    sget-object v0, Laurabuyfix/DesignTokens;->mToArgb:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    move v1, v2

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x0

    .line 209
    :try_start_0
    const-string v3, "b55"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getValue"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/DesignTokens;->mStateGetValue:Ljava/lang/reflect/Method;

    .line 210
    const-string v3, "dy0"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/DesignTokens;->fDy0A:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    :catchall_0
    :try_start_1
    const-string v3, "v45"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a0"

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/DesignTokens;->mToArgb:Ljava/lang/reflect/Method;

    .line 214
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 217
    :catchall_1
    :try_start_2
    const-string v3, "xz0"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 218
    const-string v4, "I"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/DesignTokens;->mColBg:Ljava/lang/reflect/Method;

    .line 219
    const-string v4, "J"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/DesignTokens;->mColCard:Ljava/lang/reflect/Method;

    .line 220
    const-string v4, "q"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/DesignTokens;->mColAccent:Ljava/lang/reflect/Method;

    .line 221
    const-string v4, "y"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/DesignTokens;->mColTextSec:Ljava/lang/reflect/Method;

    .line 222
    const-string v4, "u"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/DesignTokens;->mColTextPri:Ljava/lang/reflect/Method;

    .line 223
    const-string v4, "z"

    invoke-virtual {v3, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    sput-object v10, Laurabuyfix/DesignTokens;->mColOutline:Ljava/lang/reflect/Method;

    .line 224
    sget-object v5, Laurabuyfix/DesignTokens;->mColBg:Ljava/lang/reflect/Method;

    sget-object v6, Laurabuyfix/DesignTokens;->mColCard:Ljava/lang/reflect/Method;

    sget-object v7, Laurabuyfix/DesignTokens;->mColAccent:Ljava/lang/reflect/Method;

    sget-object v8, Laurabuyfix/DesignTokens;->mColTextSec:Ljava/lang/reflect/Method;

    sget-object v9, Laurabuyfix/DesignTokens;->mColTextPri:Ljava/lang/reflect/Method;

    filled-new-array/range {v5 .. v10}, [Ljava/lang/reflect/Method;

    move-result-object v0

    move v3, v1

    :goto_0
    const/4 v4, 0x6

    if-ge v3, v4, :cond_3

    .line 225
    aget-object v4, v0, v3

    if-eqz v4, :cond_2

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 227
    :catchall_2
    :cond_3
    sput-boolean v2, Laurabuyfix/DesignTokens;->sColorReflInit:Z

    .line 228
    sget-object v0, Laurabuyfix/DesignTokens;->mToArgb:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    return v1
.end method

.method public static finishActionButton(Landroid/widget/TextView;Landroid/content/Context;I)V
    .locals 6

    .line 663
    const-string p2, "\u64ad\u653e"

    if-nez p0, :cond_0

    return-void

    .line 665
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 666
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 667
    :goto_0
    invoke-static {p1}, Laurabuyfix/DesignTokens;->accentForContext(Landroid/content/Context;)I

    move-result v1

    .line 668
    invoke-static {p1}, Laurabuyfix/DesignTokens;->cardBgForContext(Landroid/content/Context;)I

    move-result v2

    .line 669
    invoke-virtual {v0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    const/4 v3, -0x1

    .line 670
    invoke-virtual {v0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 673
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 674
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 675
    invoke-static {p1}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 676
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 677
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 679
    :cond_2
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, 0x3e23d70a    # 0.16f

    .line 680
    invoke-static {v2, v1, v4}, Laurabuyfix/DesignTokens;->blend(IIF)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 681
    invoke-static {p1}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 682
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 683
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    const/high16 v1, 0x41600000    # 14.0f

    .line 685
    invoke-static {v1}, Laurabuyfix/DesignTokens;->sp(F)F

    move-result v1

    invoke-static {p1}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v2

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 686
    const-string v1, "\u968f\u673a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    if-ltz v1, :cond_3

    move p2, v3

    goto :goto_2

    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    move p2, v2

    goto :goto_2

    :cond_4
    const/4 p2, 0x2

    .line 687
    :goto_2
    invoke-static {p1}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x41880000    # 17.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 688
    new-instance v4, Laurabuyfix/DesignTokens$GlyphDrawable;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v5

    invoke-direct {v4, p2, v5, v0}, Laurabuyfix/DesignTokens$GlyphDrawable;-><init>(III)V

    .line 689
    invoke-static {p1}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result p2

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 690
    invoke-virtual {v4, v2, v2, p2, p2}, Laurabuyfix/DesignTokens$GlyphDrawable;->setBounds(IIII)V

    const/4 p2, 0x0

    .line 691
    invoke-virtual {p0, v4, p2, p2, p2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 692
    invoke-static {p1, p2}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/16 p1, 0x11

    .line 693
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 694
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 695
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const p1, 0x3f75c28f    # 0.96f

    .line 696
    invoke-static {p0, p1}, Laurabuyfix/DesignTokens;->press(Landroid/view/View;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static getTopContext()Landroid/content/Context;
    .locals 3

    const/4 v0, 0x0

    .line 811
    :try_start_0
    const-string v1, "aurabuyfix.AuraUiKit"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 812
    const-string v2, "sTopActivity"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 813
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 814
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 815
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static glassTint(Z)I
    .locals 1

    .line 373
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result p0

    .line 374
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result v0

    if-eqz p0, :cond_0

    const/16 p0, 0x96

    goto :goto_0

    :cond_0
    const/16 p0, 0xb2

    .line 375
    :goto_0
    invoke-static {v0, p0}, Laurabuyfix/DesignTokens;->alphaColor(II)I

    move-result p0

    return p0
.end method

.method public static glassTintForContext(Landroid/content/Context;)I
    .locals 0

    .line 413
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->glassTint(Z)I

    move-result p0

    return p0
.end method

.method private static hex(I)Ljava/lang/String;
    .locals 2

    .line 947
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const v1, 0xffffff

    and-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "#%06x"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static innerRadiusPx(Landroid/content/Context;)I
    .locals 1

    const/high16 v0, 0x41400000    # 12.0f

    .line 168
    invoke-static {p0, v0}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v0, 0x4

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static isDark(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 287
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->mBg()Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {v2, v1}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result v2

    if-eqz v2, :cond_1

    .line 288
    invoke-static {v2}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :catchall_0
    :cond_1
    const/4 v2, 0x0

    if-eqz p0, :cond_2

    .line 292
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v2

    :goto_1
    if-eqz v3, :cond_6

    .line 294
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 295
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "t"

    invoke-virtual {v4, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v2

    :goto_2
    if-eqz v3, :cond_4

    .line 296
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "p"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 297
    :cond_4
    const-string v3, "dark"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    return v0

    .line 298
    :cond_5
    const-string v3, "light"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_6

    return v1

    .line 302
    :catchall_1
    :cond_6
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    and-int/lit8 p0, p0, 0x30

    const/16 v2, 0x20

    if-ne p0, v2, :cond_7

    goto :goto_3

    :cond_7
    move v0, v1

    :goto_3
    return v0

    :catchall_2
    return v1
.end method

.method private static mAcc()Ljava/lang/reflect/Method;
    .locals 1

    .line 233
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColAccent:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static mBg()Ljava/lang/reflect/Method;
    .locals 1

    .line 231
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColBg:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static mCard()Ljava/lang/reflect/Method;
    .locals 1

    .line 232
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColCard:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static mOutline()Ljava/lang/reflect/Method;
    .locals 1

    .line 236
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColOutline:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static mTextPri()Ljava/lang/reflect/Method;
    .locals 1

    .line 235
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColTextPri:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static mTextSec()Ljava/lang/reflect/Method;
    .locals 1

    .line 234
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    sget-object v0, Laurabuyfix/DesignTokens;->mColTextSec:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public static declared-synchronized markSkipOuterTopBar(Ljava/lang/Object;Z)V
    .locals 3

    const-class v0, Laurabuyfix/DesignTokens;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 115
    monitor-exit v0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 117
    :try_start_0
    sget-object p1, Laurabuyfix/DesignTokens;->sSkipTitles:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 118
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object p1, Laurabuyfix/DesignTokens;->sSkipOrder:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_1
    :goto_0
    sget-object p0, Laurabuyfix/DesignTokens;->sSkipOrder:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0x30

    if-le p1, v1, :cond_4

    const/4 p1, 0x0

    .line 122
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p0

    .line 123
    sget-object p1, Laurabuyfix/DesignTokens;->sSkipTitles:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 126
    :cond_2
    sget-object p1, Laurabuyfix/DesignTokens;->sSkipTitles:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object p1, Laurabuyfix/DesignTokens;->sSkipOrder:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_1
    if-ltz p1, :cond_4

    .line 128
    sget-object v1, Laurabuyfix/DesignTokens;->sSkipOrder:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_3

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 131
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static newGlassView(Landroid/content/Context;Landroid/view/View;)Ljava/lang/Object;
    .locals 3

    .line 705
    :try_start_0
    const-string v0, "aurabuyfix.NativeGlassView"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 706
    const-class v1, Landroid/content/Context;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_0

    .line 709
    :try_start_1
    const-string v1, "setBackdropSource"

    const-class v2, Landroid/view/View;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return-object p0

    :catchall_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static normRadPx(Landroid/content/Context;F)F
    .locals 2

    .line 181
    invoke-static {p0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    div-float/2addr p1, v0

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41c00000    # 24.0f

    :goto_0
    const/high16 v0, 0x41600000    # 14.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    .line 183
    invoke-static {p0}, Laurabuyfix/DesignTokens;->innerRadiusPx(Landroid/content/Context;)I

    move-result p0

    goto :goto_1

    :cond_1
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result p0

    :goto_1
    int-to-float p0, p0

    return p0
.end method

.method public static normRadPxNoCtx(F)F
    .locals 2

    const/4 v0, 0x0

    .line 187
    invoke-static {v0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    .line 188
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p0, v1

    const/high16 v1, 0x41600000    # 14.0f

    cmpg-float p0, p0, v1

    if-gez p0, :cond_0

    const/high16 p0, 0x41400000    # 12.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x41c00000    # 24.0f

    :goto_0
    mul-float/2addr v0, p0

    return v0
.end method

.method public static onDensity(Ljava/lang/Object;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 85
    :cond_0
    :try_start_0
    sget-object v0, Laurabuyfix/DesignTokens;->fDensityI:Ljava/lang/reflect/Field;

    if-nez v0, :cond_1

    .line 86
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "i"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/DesignTokens;->fDensityI:Ljava/lang/reflect/Field;

    .line 87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/DesignTokens;->fDensityJ:Ljava/lang/reflect/Field;

    .line 89
    :cond_1
    sget-object v0, Laurabuyfix/DesignTokens;->fDensityI:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    .line 90
    sget-object v1, Laurabuyfix/DesignTokens;->fDensityJ:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_2

    const/high16 v2, 0x41000000    # 8.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_2

    .line 92
    sput v0, Laurabuyfix/DesignTokens;->sComposeDensity:F

    :cond_2
    cmpl-float v0, p0, v1

    if-lez v0, :cond_3

    const/high16 v0, 0x40400000    # 3.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_3

    .line 95
    sput p0, Laurabuyfix/DesignTokens;->sComposeFontScale:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static onTheme(Ljava/lang/Object;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 79
    sput-object p0, Laurabuyfix/DesignTokens;->sTheme:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static pageBg(Z)I
    .locals 2

    .line 327
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xf4f3f0

    goto :goto_0

    :cond_0
    const p0, -0xa0908

    .line 328
    :goto_0
    invoke-static {}, Laurabuyfix/DesignTokens;->mBg()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0, p0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    int-to-long v0, p0

    .line 329
    sput-wide v0, Laurabuyfix/DesignTokens;->sLastPageBgArgb:J

    return p0
.end method

.method public static pageBgForContext(Landroid/content/Context;)I
    .locals 0

    .line 409
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->pageBg(Z)I

    move-result p0

    return p0
.end method

.method public static patchBuyHtml(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    const-string v0, "CSS + \'"

    const-string v1, ":root{--bg:"

    const/4 v2, 0x0

    if-nez p0, :cond_0

    return-object v2

    .line 958
    :cond_0
    :try_start_0
    const-string v3, "aurabuyfix.BuyGlassHeader"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 959
    const-string v4, "patch"

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 960
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p0, v2

    .line 963
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {}, Laurabuyfix/DesignTokens;->getTopContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v2

    .line 964
    invoke-static {v2}, Laurabuyfix/DesignTokens;->pageBg(Z)I

    move-result v3

    .line 965
    invoke-static {v2}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result v4

    .line 966
    invoke-static {v2}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result v5

    .line 967
    invoke-static {v2}, Laurabuyfix/DesignTokens;->textSecondary(Z)I

    move-result v6

    .line 968
    invoke-static {v2}, Laurabuyfix/DesignTokens;->accent(Z)I

    move-result v7

    .line 969
    invoke-static {v2}, Laurabuyfix/DesignTokens;->shimmerBase(Z)I

    move-result v8

    .line 970
    invoke-static {v2}, Laurabuyfix/DesignTokens;->shimmerHighlight(Z)I

    move-result v2

    .line 971
    invoke-static {}, Laurabuyfix/DesignTokens;->getTopContext()Landroid/content/Context;

    move-result-object v9

    .line 972
    invoke-static {v9}, Laurabuyfix/DesignTokens;->uiScale(Landroid/content/Context;)F

    move-result v10

    const v11, 0x3ecccccd    # 0.4f

    cmpg-float v11, v10, v11

    const/high16 v12, 0x3f800000    # 1.0f

    if-ltz v11, :cond_2

    const/high16 v11, 0x40000000    # 2.0f

    cmpl-float v11, v10, v11

    if-lez v11, :cond_3

    :cond_2
    move v10, v12

    .line 974
    :cond_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v9, :cond_4

    invoke-static {v9}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v12

    :cond_4
    const/high16 v9, 0x41c00000    # 24.0f

    mul-float/2addr v9, v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "px"

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 976
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 977
    invoke-static {v3}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--card:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--text:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--text2:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 978
    invoke-static {v6}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--text3:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--retry-bg:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";--retry-text:#ffffff;--tab-bg:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x3f59999a    # 0.85f

    .line 979
    invoke-static {v4, v1}, Laurabuyfix/DesignTokens;->rgba(IF)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}html,body,#qapp{background:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 980
    invoke-static {v3}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "!important;color:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}#qapp{zoom:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.3f"

    .line 981
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v1, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}.tabs{display:none!important}.card{border-radius:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";background:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 983
    invoke-static {v4}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";border:1px solid "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x3d8f5c29    # 0.07f

    invoke-static {v5, v1}, Laurabuyfix/DesignTokens;->rgba(IF)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";box-shadow:none;transition:transform .12s cubic-bezier(.4,0,.2,1)}.card:active{transform:scale(.96)}.coverbox{border-radius:12px}.notice{font-size:12px;border-radius:12px}.name{font-size:16px}.sub{font-size:13px}.sub2,.dur{font-size:12px}.foot{font-size:11px}.ib:active,.retry:active{transform:scale(.96)!important;background:var(--ib-active)}.ib,.retry{transition:transform .12s cubic-bezier(.4,0,.2,1),background-color .12s}.retry{border-radius:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";padding:10px 22px;background:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 990
    invoke-static {v7}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "!important;color:#ffffff!important}.skcard{background:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 991
    invoke-static {v4}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";border-radius:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";padding:18px;margin:0 0 12px}.skbar{height:12px;border-radius:7px;background:linear-gradient(90deg,"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 992
    invoke-static {v8}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " 25%,"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " 50%,"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Laurabuyfix/DesignTokens;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " 75%);background-size:200% 100%;animation:auraSk 1.15s linear infinite;margin-bottom:10px}.skbar:last-child{margin-bottom:0}@keyframes auraSk{0%{background-position:200% 0}100%{background-position:-200% 0}}"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 996
    const-string v2, "CSS + \'</style>\'"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' + \'</style>\'"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 998
    const-string v0, "\'<div class=\"state\"><div class=\"ico\">\u266a</div><div class=\"big\">\u6b63\u5728\u540c\u6b65\u5df2\u8d2d\u5185\u5bb9\u2026</div><div>\u6b63\u5728\u4ece QQ \u97f3\u4e50\u8bfb\u53d6\u4f60\u7684\u771f\u5b9e\u8ba2\u5355</div></div>\'"

    .line 999
    const-string v1, "\'<div class=\"skcard\"><div class=\"skbar\" style=\"width:52%;height:16px\"></div><div class=\"skbar\" style=\"width:100%\"></div><div class=\"skbar\" style=\"width:76%\"></div><div class=\"skbar\" style=\"width:100%;height:96px\"></div></div><div class=\"skcard\"><div class=\"skbar\" style=\"width:100%\"></div><div class=\"skbar\" style=\"width:58%\"></div></div>\'"

    .line 1001
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1002
    const-string v0, "stroke-width=\"2.1\""

    const-string v1, "stroke-width=\"2.3\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-object p0
.end method

.method public static press(Landroid/view/View;F)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 468
    :cond_0
    new-instance p1, Laurabuyfix/DesignTokens$1;

    invoke-direct {p1}, Laurabuyfix/DesignTokens$1;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static readMethodColor(Ljava/lang/reflect/Method;I)I
    .locals 4

    .line 240
    :try_start_0
    sget-object v0, Laurabuyfix/DesignTokens;->sTheme:Ljava/lang/Object;

    if-eqz v0, :cond_5

    if-nez p0, :cond_0

    goto :goto_1

    .line 242
    :cond_0
    invoke-static {}, Laurabuyfix/DesignTokens;->ensureColorRefl()Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Laurabuyfix/DesignTokens;->mToArgb:Ljava/lang/reflect/Method;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 243
    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 245
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v2, :cond_2

    .line 246
    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_5

    .line 248
    sget-object p0, Laurabuyfix/DesignTokens;->mStateGetValue:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_5

    sget-object v2, Laurabuyfix/DesignTokens;->fDy0A:Ljava/lang/reflect/Field;

    if-nez v2, :cond_3

    goto :goto_1

    .line 249
    :cond_3
    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_4

    return p1

    .line 251
    :cond_4
    sget-object v0, Laurabuyfix/DesignTokens;->fDy0A:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    .line 253
    :goto_0
    sget-object p0, Laurabuyfix/DesignTokens;->mToArgb:Ljava/lang/reflect/Method;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_5
    :goto_1
    return p1
.end method

.method public static relLuminance(I)F
    .locals 17

    .line 260
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    .line 261
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v4, v2

    .line 262
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    int-to-double v6, v6

    div-double/2addr v6, v2

    const-wide v2, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v8, v0, v2

    const-wide v9, 0x4029d70a3d70a3d7L    # 12.92

    const-wide v11, 0x4003333333333333L    # 2.4

    const-wide v13, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v15, 0x3fac28f5c28f5c29L    # 0.055

    if-gtz v8, :cond_0

    div-double/2addr v0, v9

    goto :goto_0

    :cond_0
    add-double/2addr v0, v15

    div-double/2addr v0, v13

    .line 263
    invoke-static {v0, v1, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    :goto_0
    cmpg-double v8, v4, v2

    if-gtz v8, :cond_1

    div-double/2addr v4, v9

    goto :goto_1

    :cond_1
    add-double/2addr v4, v15

    div-double/2addr v4, v13

    .line 264
    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    :goto_1
    cmpg-double v2, v6, v2

    if-gtz v2, :cond_2

    div-double/2addr v6, v9

    goto :goto_2

    :cond_2
    add-double/2addr v6, v15

    div-double/2addr v6, v13

    .line 265
    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    :goto_2
    const-wide v2, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, v2

    const-wide v2, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v4, v2

    add-double/2addr v0, v4

    const-wide v2, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v6, v2

    add-double/2addr v0, v6

    double-to-float v0, v0

    return v0
.end method

.method private static removeCurrentToast()V
    .locals 3

    .line 924
    :try_start_0
    sget-object v0, Laurabuyfix/DesignTokens;->sToastHide:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v1, Laurabuyfix/DesignTokens;->MAIN:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 925
    sput-object v0, Laurabuyfix/DesignTokens;->sToastHide:Ljava/lang/Runnable;

    .line 926
    sget-object v1, Laurabuyfix/DesignTokens;->sToastView:Landroid/view/View;

    .line 927
    sput-object v0, Laurabuyfix/DesignTokens;->sToastView:Landroid/view/View;

    if-eqz v1, :cond_2

    .line 929
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 930
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 931
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    .line 935
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 936
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static rgba(IF)Ljava/lang/String;
    .locals 3

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rgba("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 952
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.2f"

    invoke-static {p0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static scrimColor()I
    .locals 5

    const/16 v0, 0x10

    const/16 v1, 0xa

    const/16 v2, 0x8

    const/16 v3, 0x5a

    .line 392
    :try_start_0
    invoke-static {}, Laurabuyfix/DesignTokens;->getTopContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 393
    invoke-static {v4}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    const/16 v4, 0x6e

    goto :goto_1

    :cond_1
    move v4, v3

    .line 394
    :goto_1
    invoke-static {v4, v2, v1, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 396
    :catchall_0
    invoke-static {v3, v2, v1, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    return v0
.end method

.method public static sectionLabel(Z)I
    .locals 0

    .line 364
    invoke-static {p0}, Laurabuyfix/DesignTokens;->textSecondary(Z)I

    move-result p0

    return p0
.end method

.method public static setCornerRadiusScaled(Landroid/graphics/drawable/GradientDrawable;F)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 435
    :cond_0
    :try_start_0
    invoke-static {p1}, Laurabuyfix/DesignTokens;->normRadPxNoCtx(F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setGlassIconUniform(Ljava/lang/Object;II)V
    .locals 2

    .line 446
    instance-of p2, p0, Landroid/view/View;

    if-nez p2, :cond_0

    return-void

    .line 447
    :cond_0
    move-object p2, p0

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 448
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p2

    invoke-static {p2}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "setIcon"

    invoke-static {p0, p2, v0, p1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    return-void
.end method

.method public static setGlassTintUniform(Ljava/lang/Object;I)V
    .locals 2

    .line 440
    instance-of p1, p0, Landroid/view/View;

    if-nez p1, :cond_0

    return-void

    .line 441
    :cond_0
    move-object p1, p0

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 442
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {p1}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Laurabuyfix/DesignTokens;->glassTint(Z)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "setTintColor"

    invoke-static {p0, v1, v0, p1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    return-void
.end method

.method public static setSkipOuterTopBar(Z)V
    .locals 0

    .line 101
    sput-boolean p0, Laurabuyfix/DesignTokens;->sSkipOuterTopBar:Z

    return-void
.end method

.method public static setTextSizeScaled(Landroid/widget/TextView;F)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 428
    :cond_0
    :try_start_0
    invoke-static {p1}, Laurabuyfix/DesignTokens;->sp(F)F

    move-result p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/DesignTokens;->sysDensity(Landroid/content/Context;)F

    move-result v0

    mul-float/2addr p1, v0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static shimmerBase(Z)I
    .locals 2

    .line 379
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result v0

    .line 380
    invoke-static {p0}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result v1

    if-eqz p0, :cond_0

    const p0, 0x3d8f5c29    # 0.07f

    goto :goto_0

    :cond_0
    const p0, 0x3d6147ae    # 0.055f

    .line 381
    :goto_0
    invoke-static {v0, v1, p0}, Laurabuyfix/DesignTokens;->blend(IIF)I

    move-result p0

    return p0
.end method

.method public static shimmerHighlight(Z)I
    .locals 2

    .line 385
    invoke-static {p0}, Laurabuyfix/DesignTokens;->cardBg(Z)I

    move-result v0

    .line 386
    invoke-static {p0}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result v1

    if-eqz p0, :cond_0

    const p0, 0x3e0f5c29    # 0.14f

    goto :goto_0

    :cond_0
    const p0, 0x3de147ae    # 0.11f

    .line 387
    :goto_0
    invoke-static {v0, v1, p0}, Laurabuyfix/DesignTokens;->blend(IIF)I

    move-result p0

    return p0
.end method

.method public static shouldSkipOuterTopBar()Z
    .locals 1

    .line 105
    sget-boolean v0, Laurabuyfix/DesignTokens;->sSkipOuterTopBar:Z

    return v0
.end method

.method public static declared-synchronized shouldSkipOuterTopBarTitle(Ljava/lang/Object;)Z
    .locals 2

    const-class v0, Laurabuyfix/DesignTokens;

    monitor-enter v0

    if-eqz p0, :cond_0

    .line 134
    :try_start_0
    sget-object v1, Laurabuyfix/DesignTokens;->sSkipTitles:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 830
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 831
    :cond_0
    sget-object v0, Laurabuyfix/DesignTokens;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/DesignTokens$2;

    invoke-direct {v1, p0, p1}, Laurabuyfix/DesignTokens$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static sp(F)F
    .locals 4

    const/high16 v0, 0x41300000    # 11.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x413c0000    # 11.75f

    cmpg-float v1, p0, v1

    if-gez v1, :cond_1

    const/high16 p0, 0x41400000    # 12.0f

    goto :goto_0

    .line 193
    :cond_1
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-float p0, p0

    :goto_0
    const/4 v1, 0x0

    .line 194
    invoke-static {v1}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result v1

    mul-float v2, p0, v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    .line 196
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_4

    const/high16 v1, 0x41800000    # 16.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_2

    const/high16 v0, 0x41200000    # 10.0f

    goto :goto_1

    :cond_2
    cmpl-float p0, p0, v0

    if-ltz p0, :cond_3

    goto :goto_1

    :cond_3
    const/high16 v0, 0x41100000    # 9.0f

    :goto_1
    cmpg-float p0, v2, v0

    if-gez p0, :cond_4

    move v2, v0

    :cond_4
    return v2
.end method

.method public static styleReportHeaderGlass(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 728
    :cond_0
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {p1}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setCornerRadiusPx"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 729
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setBlurDp"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 730
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setDrawRim"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 731
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setPressScaleEnabled"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 732
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {p1}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Laurabuyfix/DesignTokens;->glassTint(Z)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setTintColor"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 733
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setClickable"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 735
    :try_start_0
    check-cast p0, Landroid/view/View;

    .line 736
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 737
    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_1

    .line 738
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    .line 739
    invoke-static {p1, v1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 740
    invoke-static {p1, v1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v1, 0x40800000    # 4.0f

    .line 741
    invoke-static {p1, v1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 742
    invoke-static {p1, v1}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    const/4 p1, -0x1

    .line 743
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 744
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static styleReportTopScrim(Ljava/lang/Object;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 787
    :cond_0
    :try_start_0
    move-object v0, p0

    check-cast v0, Landroid/view/View;

    .line 788
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 789
    const-string v2, "setCornerRadiusPx"

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1}, Laurabuyfix/DesignTokens;->cardRadiusPx(Landroid/content/Context;)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 790
    const-string v2, "setBlurDp"

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 791
    const-string v2, "setDrawRim"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 792
    const-string v2, "setPressScaleEnabled"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 793
    const-string v2, "setTintColor"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v4}, Laurabuyfix/DesignTokens;->glassTint(Z)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 794
    const-string v2, "setClickable"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v2, v3, v4}, Laurabuyfix/DesignTokens;->callOnGlass(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 795
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 796
    instance-of v2, p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_1

    .line 797
    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41400000    # 12.0f

    .line 798
    invoke-static {v1, v2}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 799
    invoke-static {v1, v2}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, p0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v2, 0x40800000    # 4.0f

    .line 800
    invoke-static {v1, v2}, Laurabuyfix/DesignTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 801
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private static sysDensity(Landroid/content/Context;)F
    .locals 0

    if-eqz p0, :cond_0

    .line 142
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 145
    :catchall_0
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    :catchall_1
    const/high16 p0, 0x40300000    # 2.75f

    return p0
.end method

.method public static textPrimary(Z)I
    .locals 3

    .line 346
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const v0, -0xd0b08

    goto :goto_0

    :cond_0
    const v0, -0xe8e5df

    .line 348
    :goto_0
    invoke-static {p0}, Laurabuyfix/DesignTokens;->pageBg(Z)I

    move-result p0

    .line 349
    invoke-static {}, Laurabuyfix/DesignTokens;->mTextPri()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v1, v0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result v1

    .line 350
    invoke-static {v1}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result v2

    invoke-static {p0}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result p0

    sub-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v2, 0x3e800000    # 0.25f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 351
    :goto_1
    invoke-static {v0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    return p0
.end method

.method public static textPrimaryForContext(Landroid/content/Context;)I
    .locals 0

    .line 417
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    move-result p0

    return p0
.end method

.method public static textSecondary(Z)I
    .locals 3

    .line 355
    invoke-static {p0}, Laurabuyfix/DesignTokens;->effectiveDark(Z)Z

    move-result p0

    .line 356
    invoke-static {p0}, Laurabuyfix/DesignTokens;->textPrimary(Z)I

    if-eqz p0, :cond_0

    const v0, -0x595448

    goto :goto_0

    :cond_0
    const v0, -0xa19b90

    .line 358
    :goto_0
    invoke-static {}, Laurabuyfix/DesignTokens;->mTextSec()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v1, v0}, Laurabuyfix/DesignTokens;->readMethodColor(Ljava/lang/reflect/Method;I)I

    move-result v1

    .line 359
    invoke-static {v1}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result v2

    invoke-static {v2}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result v2

    invoke-static {p0}, Laurabuyfix/DesignTokens;->pageBg(Z)I

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->relLuminance(I)F

    move-result p0

    sub-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v2, 0x3df5c28f    # 0.12f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 360
    :goto_1
    invoke-static {v0}, Laurabuyfix/DesignTokens;->withOpaque(I)I

    move-result p0

    return p0
.end method

.method public static textSecondaryForContext(Landroid/content/Context;)I
    .locals 0

    .line 421
    invoke-static {p0}, Laurabuyfix/DesignTokens;->isDark(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Laurabuyfix/DesignTokens;->textSecondary(Z)I

    move-result p0

    return p0
.end method

.method public static uiScale(Landroid/content/Context;)F
    .locals 0

    .line 152
    invoke-static {p0}, Laurabuyfix/UiTextScale;->scale(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method private static unwrapActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 821
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_1

    .line 822
    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p0, :cond_0

    goto :goto_1

    :cond_0
    move-object p0, v0

    goto :goto_0

    .line 826
    :cond_1
    :goto_1
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/app/Activity;

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method private static withOpaque(I)I
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method
