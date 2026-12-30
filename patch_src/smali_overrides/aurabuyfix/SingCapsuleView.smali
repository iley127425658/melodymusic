.class public final Laurabuyfix/SingCapsuleView;
.super Landroid/view/View;
.source "SingCapsuleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/SingCapsuleView$Cursor;
    }
.end annotation


# static fields
.field private static final H_MAX_DP:F = 96.0f

.field private static final H_MIN_DP:F = 40.0f

.field private static final ICON_DARK:I

.field private static final ICON_DP:F = 28.0f

.field private static final ICON_PATHS:[Ljava/lang/String;

.field private static final NAVY:I

.field private static final OMEGA:D

.field private static final OMEGA_D:D

.field private static final SNAP_CENTER:F = 0.5f

.field private static final SNAP_ESCAPE:F = 0.088f

.field private static final SNAP_LOCK:F = 0.01f

.field private static final SNAP_RESIST:F = 0.26f

.field private static final SNAP_ZONE:F = 0.052f

.field private static final SPRING_SECONDS:F = 0.38f

.field private static final TAG:Ljava/lang/String; = "SingCapsuleView"

.field private static final W_DP:F = 40.0f

.field private static final ZETA:D = 0.7

.field private static sActiveRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/SingCapsuleView;",
            ">;"
        }
    .end annotation
.end field

.field private static sIconPaths:[Landroid/graphics/Path;


# instance fields
.field private activePointer:I

.field private af0:F

.field private af1:F

.field private ah0:F

.field private ah1:F

.field private animActive:Z

.field private animDurMs:I

.field private animSpring:Z

.field private animStartMs:J

.field private final bgPaint:Landroid/graphics/Paint;

.field private final clipPath:Landroid/graphics/Path;

.field private curFill:F

.field private curH:F

.field private dark:Z

.field private final density:F

.field private downX:F

.field private downY:F

.field private dragStartS:F

.field private volatile dragging:Z

.field private volatile expanded:Z

.field private final handler:Landroid/os/Handler;

.field private horizontalCeded:Z

.field private final iconPaint:Landroid/graphics/Paint;

.field private final idleCollapseRun:Ljava/lang/Runnable;

.field private lastThemeCheck:J

.field private final linePaint:Landroid/graphics/Paint;

.field private final rf:Landroid/graphics/RectF;

.field private s:F

.field private volatile sheetAllowed:Z

.field private snapLatched:Z

.field private verticalDragStarted:Z

.field private wasExpandedAtDown:Z

.field private final whitePaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 39
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/SingCapsuleView;->sActiveRef:Ljava/lang/ref/WeakReference;

    const/16 v0, 0x3a

    const/16 v1, 0x63

    const/16 v2, 0x12

    .line 55
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Laurabuyfix/SingCapsuleView;->NAVY:I

    const/16 v0, 0x2a

    const/16 v1, 0x40

    const/16 v2, 0x1a

    .line 56
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Laurabuyfix/SingCapsuleView;->ICON_DARK:I

    const-string v0, "M14.9304,22.7856C15.0354,22.7856 15.1293,22.729 15.1474,22.617C15.3574,21.49 15.3277,21.5291 16.4494,21.3057C16.5608,21.2876 16.6303,21.1948 16.6303,21.0892C16.6303,20.9842 16.5608,20.9032 16.4494,20.8851C15.3277,20.6617 15.3574,20.7008 15.1474,19.5732C15.1293,19.4618 15.0354,19.3929 14.9304,19.3929C14.826,19.3929 14.7443,19.4618 14.7257,19.5732C14.5163,20.7008 14.5454,20.6617 13.4237,20.8851C13.3128,20.9032 13.2428,20.9842 13.2428,21.0892C13.2428,21.1948 13.3128,21.2876 13.4237,21.3057C14.5454,21.5291 14.5163,21.49 14.7257,22.617C14.7443,22.729 14.826,22.7856 14.9304,22.7856Z"

    const-string v1, "M7.3611,11.4578C7.5011,11.4578 7.6195,11.3727 7.644,11.2239C7.924,9.7212 7.8838,9.7714 9.3794,9.4739C9.5276,9.4494 9.6262,9.3333 9.6262,9.1933C9.6262,9.0528 9.5276,8.9466 9.3794,8.9221C7.8838,8.6246 7.924,8.6748 7.644,7.1721C7.6195,7.0233 7.5011,6.9283 7.3611,6.9283C7.2217,6.9283 7.112,7.0233 7.0869,7.1721C6.8075,8.6748 6.8478,8.6246 5.3521,8.9221C5.2039,8.9466 5.1053,9.0528 5.1053,9.1933C5.1053,9.3333 5.2039,9.4494 5.3521,9.4739C6.8478,9.7714 6.8075,9.7212 7.0869,11.2239C7.112,11.3727 7.2217,11.4578 7.3611,11.4578Z"

    const-string v2, "M16.1443,6.825C15.1789,7.7613 14.7782,8.8118 14.924,9.8373L6.4587,18.76C6.1128,19.1258 6.0533,19.6321 6.4814,20.0509L5.3171,21.5233C5.208,21.6656 5.1987,21.8721 5.3626,22.0331L5.6222,22.3043C5.7773,22.456 5.9897,22.463 6.1536,22.3388L7.6568,21.1837C8.0663,21.6026 8.5919,21.5565 8.9565,21.2176L13.692,16.9371L15.3422,15.4198L18.0658,12.9628C19.1042,13.0964 20.2061,12.6758 21.1628,11.7396L16.1443,6.825ZM15.4327,11.151L7.3967,19.4962L8.2332,20.3117L16.6985,12.4647C16.4617,12.3218 16.2161,12.11 15.9973,11.8872C15.7698,11.6463 15.5873,11.4094 15.4327,11.151Z"

    const-string v3, "M22.2023,5.8059C20.6722,4.3266 18.6632,4.3616 17.0602,5.9308L22.078,10.8337C23.6816,9.2826 23.7417,7.3039 22.2023,5.8059Z"

    const-string v4, "M20.5018,19.3871C20.6768,19.3871 20.825,19.2809 20.8559,19.0948C21.2053,17.2165 21.1552,17.2789 23.0253,16.9073C23.2103,16.8764 23.3333,16.7318 23.3333,16.5562C23.3333,16.3812 23.2103,16.2482 23.0253,16.2172C21.1552,15.8457 21.2053,15.9081 20.8559,14.0297C20.825,13.8437 20.6768,13.7253 20.5018,13.7253C20.3274,13.7253 20.1903,13.8437 20.1594,14.0297C19.81,15.9081 19.8607,15.8457 17.9906,16.2172C17.8057,16.2482 17.6826,16.3812 17.6826,16.5562C17.6826,16.7318 17.8057,16.8764 17.9906,16.9073C19.8607,17.2789 19.81,17.2165 20.1594,19.0948C20.1903,19.2809 20.3274,19.3871 20.5018,19.3871Z"

    .line 58
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/SingCapsuleView;->ICON_PATHS:[Ljava/lang/String;

    const-wide v0, 0x4085e00000000000L    # 700.0

    .line 104
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    sput-wide v0, Laurabuyfix/SingCapsuleView;->OMEGA:D

    const-wide v2, 0x3fe051eb851eb852L    # 0.51

    .line 106
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    sput-wide v0, Laurabuyfix/SingCapsuleView;->OMEGA_D:D

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;F)V
    .locals 11

    .line 136
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 69
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    .line 71
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Laurabuyfix/SingCapsuleView;->bgPaint:Landroid/graphics/Paint;

    .line 72
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/SingCapsuleView;->whitePaint:Landroid/graphics/Paint;

    .line 73
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/SingCapsuleView;->linePaint:Landroid/graphics/Paint;

    .line 74
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/SingCapsuleView;->iconPaint:Landroid/graphics/Paint;

    .line 75
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, p0, Laurabuyfix/SingCapsuleView;->clipPath:Landroid/graphics/Path;

    .line 76
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Laurabuyfix/SingCapsuleView;->rf:Landroid/graphics/RectF;

    const/high16 v4, 0x3f800000    # 1.0f

    .line 80
    iput v4, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    const/high16 v5, 0x3f000000    # 0.5f

    .line 81
    iput v5, p0, Laurabuyfix/SingCapsuleView;->s:F

    const/4 v6, 0x0

    .line 82
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->expanded:Z

    .line 83
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->dragging:Z

    const/4 v7, 0x0

    .line 85
    iput v7, p0, Laurabuyfix/SingCapsuleView;->downX:F

    iput v7, p0, Laurabuyfix/SingCapsuleView;->downY:F

    iput v5, p0, Laurabuyfix/SingCapsuleView;->dragStartS:F

    .line 86
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    .line 87
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z

    .line 88
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->wasExpandedAtDown:Z

    .line 89
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    const/4 v7, -0x1

    .line 90
    iput v7, p0, Laurabuyfix/SingCapsuleView;->activePointer:I

    .line 91
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->sheetAllowed:Z

    .line 94
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    .line 95
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->animSpring:Z

    const-wide/16 v8, 0x0

    .line 96
    iput-wide v8, p0, Laurabuyfix/SingCapsuleView;->animStartMs:J

    const/16 v10, 0x168

    .line 97
    iput v10, p0, Laurabuyfix/SingCapsuleView;->animDurMs:I

    .line 100
    iput-wide v8, p0, Laurabuyfix/SingCapsuleView;->lastThemeCheck:J

    .line 101
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->dark:Z

    .line 334
    new-instance v8, Laurabuyfix/SingCapsuleView$2;

    invoke-direct {v8, p0}, Laurabuyfix/SingCapsuleView$2;-><init>(Laurabuyfix/SingCapsuleView;)V

    iput-object v8, p0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    .line 137
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    iput v8, p0, Laurabuyfix/SingCapsuleView;->density:F

    .line 138
    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v8, Laurabuyfix/SingCapsuleView;->sActiveRef:Ljava/lang/ref/WeakReference;

    .line 140
    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 141
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 142
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 145
    invoke-direct {p0, v4}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 146
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 148
    :try_start_0
    invoke-static {p1}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Laurabuyfix/SingCapsuleView;->dark:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    :catchall_0
    invoke-direct {p0}, Laurabuyfix/SingCapsuleView;->ensureIconPaths()V

    .line 151
    :try_start_1
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result p1

    iput p1, p0, Laurabuyfix/SingCapsuleView;->s:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 153
    :catchall_1
    iput-boolean v6, p0, Laurabuyfix/SingCapsuleView;->expanded:Z

    const/high16 p1, 0x42200000    # 40.0f

    .line 154
    invoke-direct {p0, p1}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result p1

    iput p1, p0, Laurabuyfix/SingCapsuleView;->curH:F

    .line 155
    iget p1, p0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {p1}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result p1

    iput p1, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    .line 158
    :try_start_2
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 160
    :catchall_2
    invoke-virtual {p0, v0}, Laurabuyfix/SingCapsuleView;->setClickable(Z)V

    .line 161
    invoke-virtual {p0, v6}, Laurabuyfix/SingCapsuleView;->setFocusable(Z)V

    .line 162
    invoke-virtual {p0, v4}, Laurabuyfix/SingCapsuleView;->setAlpha(F)V

    .line 163
    iget p1, p0, Laurabuyfix/SingCapsuleView;->s:F

    sub-float/2addr p1, v5

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3c23d70a    # 0.01f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v6

    :goto_0
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    .line 164
    invoke-static {}, Laurabuyfix/SingCapsuleUi;->isAllowed()Z

    move-result p1

    invoke-virtual {p0, p1}, Laurabuyfix/SingCapsuleView;->setSheetAllowed(Z)V

    return-void
.end method

.method static synthetic access$100(Laurabuyfix/SingCapsuleView;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Laurabuyfix/SingCapsuleView;->dragging:Z

    return p0
.end method

.method static synthetic access$200(Laurabuyfix/SingCapsuleView;)I
    .locals 0

    .line 37
    iget p0, p0, Laurabuyfix/SingCapsuleView;->activePointer:I

    return p0
.end method

.method static synthetic access$300(Laurabuyfix/SingCapsuleView;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Laurabuyfix/SingCapsuleView;->expanded:Z

    return p0
.end method

.method static synthetic access$302(Laurabuyfix/SingCapsuleView;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Laurabuyfix/SingCapsuleView;->expanded:Z

    return p1
.end method

.method static synthetic access$400(Laurabuyfix/SingCapsuleView;F)F
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$500(Laurabuyfix/SingCapsuleView;)F
    .locals 0

    .line 37
    iget p0, p0, Laurabuyfix/SingCapsuleView;->s:F

    return p0
.end method

.method static synthetic access$600(F)F
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$700(Laurabuyfix/SingCapsuleView;FFIZ)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3, p4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    return-void
.end method

.method private advanceAnim()Z
    .locals 8

    .line 299
    iget-boolean v0, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 300
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 301
    iget-wide v4, p0, Laurabuyfix/SingCapsuleView;->animStartMs:J

    sub-long/2addr v2, v4

    long-to-float v0, v2

    iget v2, p0, Laurabuyfix/SingCapsuleView;->animDurMs:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 302
    iget-boolean v3, p0, Laurabuyfix/SingCapsuleView;->animSpring:Z

    invoke-static {v3, v0}, Laurabuyfix/SingCapsuleView;->curve(ZF)F

    move-result v3

    .line 303
    iget v4, p0, Laurabuyfix/SingCapsuleView;->ah0:F

    iget v5, p0, Laurabuyfix/SingCapsuleView;->ah1:F

    sub-float/2addr v5, v4

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    .line 304
    iget v5, p0, Laurabuyfix/SingCapsuleView;->af0:F

    iget v6, p0, Laurabuyfix/SingCapsuleView;->af1:F

    sub-float/2addr v6, v5

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    const/high16 v3, 0x42200000    # 40.0f

    .line 305
    invoke-direct {p0, v3}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v3

    const/high16 v6, 0x42c00000    # 96.0f

    invoke-direct {p0, v6}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v6

    .line 306
    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, p0, Laurabuyfix/SingCapsuleView;->curH:F

    .line 307
    invoke-static {v5}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result v4

    iput v4, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    .line 309
    iget v0, p0, Laurabuyfix/SingCapsuleView;->ah1:F

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->curH:F

    .line 310
    iget v0, p0, Laurabuyfix/SingCapsuleView;->af1:F

    invoke-static {v0}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    .line 311
    iput-boolean v1, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static applySheetVisibility(Z)V
    .locals 3

    .line 115
    invoke-static {}, Laurabuyfix/SingCapsuleView;->peekActive()Laurabuyfix/SingCapsuleView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 117
    :cond_0
    new-instance v1, Laurabuyfix/SingCapsuleView$1;

    invoke-direct {v1, v0, p0}, Laurabuyfix/SingCapsuleView$1;-><init>(Laurabuyfix/SingCapsuleView;Z)V

    .line 120
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne p0, v2, :cond_1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 121
    :cond_1
    iget-object p0, v0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private static blendColor(IIF)I
    .locals 4

    .line 442
    invoke-static {p2}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result p2

    .line 443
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

    .line 444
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

    .line 445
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

    .line 446
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static clamp01(F)F
    .locals 2

    .line 450
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 p0, 0x3f000000    # 0.5f

    return p0

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_1

    :goto_0
    move p0, v0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return p0
.end method

.method private static curve(ZF)F
    .locals 10

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_1

    return v0

    :cond_1
    if-eqz p0, :cond_2

    const p0, 0x3ec28f5c    # 0.38f

    mul-float/2addr p1, p0

    .line 268
    sget-wide v0, Laurabuyfix/SingCapsuleView;->OMEGA:D

    const-wide v2, -0x401999999999999aL    # -0.7

    mul-double/2addr v2, v0

    float-to-double p0, p1

    mul-double/2addr v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    .line 269
    sget-wide v4, Laurabuyfix/SingCapsuleView;->OMEGA_D:D

    mul-double v6, v4, p0

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide v8, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v0, v8

    div-double/2addr v0, v4

    mul-double/2addr v4, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double/2addr v0, p0

    add-double/2addr v6, v0

    mul-double/2addr v2, v6

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p0, v2

    double-to-float p0, p0

    return p0

    :cond_2
    sub-float p0, v0, p1

    mul-float p1, p0, p0

    mul-float/2addr p1, p0

    sub-float/2addr v0, p1

    return v0
.end method

.method private dp(F)F
    .locals 0

    .line 206
    iget p0, p0, Laurabuyfix/SingCapsuleView;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static dpOf(Landroid/content/Context;F)F
    .locals 0

    .line 205
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private ensureIconPaths()V
    .locals 4

    .line 174
    sget-object p0, Laurabuyfix/SingCapsuleView;->sIconPaths:[Landroid/graphics/Path;

    if-eqz p0, :cond_0

    return-void

    .line 175
    :cond_0
    const-class p0, Laurabuyfix/SingCapsuleView;

    monitor-enter p0

    .line 176
    :try_start_0
    sget-object v0, Laurabuyfix/SingCapsuleView;->sIconPaths:[Landroid/graphics/Path;

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    .line 177
    :cond_1
    sget-object v0, Laurabuyfix/SingCapsuleView;->ICON_PATHS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Path;

    const/4 v1, 0x0

    .line 178
    :goto_0
    sget-object v2, Laurabuyfix/SingCapsuleView;->ICON_PATHS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    aget-object v2, v2, v1

    invoke-static {v2}, Laurabuyfix/SingCapsuleView;->parsePathStrict(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 179
    :cond_2
    sput-object v0, Laurabuyfix/SingCapsuleView;->sIconPaths:[Landroid/graphics/Path;

    .line 180
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static fillFromS(F)F
    .locals 0

    .line 170
    invoke-static {p0}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result p0

    return p0
.end method

.method private static num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F
    .locals 3

    .line 251
    invoke-static {p0, p1}, Laurabuyfix/SingCapsuleView;->skipSep(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)V

    .line 252
    iget v0, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    .line 253
    :goto_0
    iget v1, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 254
    iget v1, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-lt v1, v2, :cond_0

    const/16 v2, 0x39

    if-le v1, v2, :cond_1

    :cond_0
    const/16 v2, 0x2e

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_1

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_1

    const/16 v2, 0x65

    if-eq v1, v2, :cond_1

    const/16 v2, 0x45

    if-ne v1, v2, :cond_2

    .line 255
    :cond_1
    iget v1, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    goto :goto_0

    .line 258
    :cond_2
    :try_start_0
    iget p1, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static parsePathStrict(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 11

    .line 212
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 213
    new-instance v8, Laurabuyfix/SingCapsuleView$Cursor;

    const/4 v0, 0x0

    invoke-direct {v8, v0}, Laurabuyfix/SingCapsuleView$Cursor;-><init>(Laurabuyfix/SingCapsuleView$1;)V

    const/4 v9, 0x0

    :goto_0
    move v10, v9

    .line 216
    :goto_1
    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->skipSep(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)V

    .line 217
    iget v0, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-object v7

    .line 218
    :cond_0
    iget v0, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x41

    const/16 v2, 0x7a

    const/16 v3, 0x5a

    if-lt v0, v1, :cond_1

    if-le v0, v3, :cond_2

    :cond_1
    const/16 v1, 0x61

    if-lt v0, v1, :cond_5

    if-gt v0, v2, :cond_5

    .line 221
    :cond_2
    iget v1, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    if-eq v0, v3, :cond_4

    if-ne v0, v2, :cond_3

    goto :goto_2

    :cond_3
    move v10, v0

    goto :goto_1

    .line 222
    :cond_4
    :goto_2
    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    goto :goto_0

    :cond_5
    const/16 v0, 0x4d

    const/16 v1, 0x4c

    if-ne v10, v0, :cond_6

    .line 226
    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v0

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v2

    .line 227
    invoke-virtual {v7, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    move v10, v1

    goto :goto_1

    :cond_6
    if-ne v10, v1, :cond_7

    .line 230
    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v0

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v1

    .line 231
    invoke-virtual {v7, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1

    :cond_7
    const/16 v0, 0x43

    if-ne v10, v0, :cond_8

    .line 233
    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v1

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v2

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v3

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v4

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v5

    invoke-static {p0, v8}, Laurabuyfix/SingCapsuleView;->num(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)F

    move-result v6

    move-object v0, v7

    .line 234
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto :goto_1

    .line 236
    :cond_8
    iget v0, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v8, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    goto :goto_1
.end method

.method static peekActive()Laurabuyfix/SingCapsuleView;
    .locals 1

    .line 110
    sget-object v0, Laurabuyfix/SingCapsuleView;->sActiveRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/SingCapsuleView;

    return-object v0
.end method

.method private scheduleIdleCollapse(J)V
    .locals 2

    .line 345
    iget-object v0, p0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 346
    iget-object v0, p0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    iget-object p0, p0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static skipSep(Ljava/lang/String;Laurabuyfix/SingCapsuleView$Cursor;)V
    .locals 2

    .line 243
    :goto_0
    iget v0, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 244
    iget v0, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    .line 245
    :cond_0
    iget v0, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Laurabuyfix/SingCapsuleView$Cursor;->pos:I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private startAnim(FFIZ)V
    .locals 3

    const/high16 v0, 0x42200000    # 40.0f

    .line 277
    invoke-direct {p0, v0}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v0

    .line 278
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 279
    invoke-static {p2}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result p2

    .line 280
    iget v0, p0, Laurabuyfix/SingCapsuleView;->curH:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3e99999a    # 0.3f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    sub-float v0, p2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3b03126f    # 0.002f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 281
    iput p1, p0, Laurabuyfix/SingCapsuleView;->curH:F

    iput p2, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->invalidate()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    .line 285
    iput-boolean p4, p0, Laurabuyfix/SingCapsuleView;->animSpring:Z

    .line 286
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Laurabuyfix/SingCapsuleView;->animStartMs:J

    .line 287
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Laurabuyfix/SingCapsuleView;->animDurMs:I

    .line 288
    iget p3, p0, Laurabuyfix/SingCapsuleView;->curH:F

    iput p3, p0, Laurabuyfix/SingCapsuleView;->ah0:F

    iput p1, p0, Laurabuyfix/SingCapsuleView;->ah1:F

    .line 289
    iget p1, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    iput p1, p0, Laurabuyfix/SingCapsuleView;->af0:F

    iput p2, p0, Laurabuyfix/SingCapsuleView;->af1:F

    .line 290
    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->postInvalidateOnAnimation()V

    return-void
.end method

.method private stopAnim()V
    .locals 1

    const/4 v0, 0x0

    .line 294
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-static {p0, p1}, Laurabuyfix/SingLongPress;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 351
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 352
    :try_start_0
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->s:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 357
    iget-object v0, p0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 358
    invoke-direct {p0}, Laurabuyfix/SingCapsuleView;->stopAnim()V

    .line 359
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 367
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 368
    :cond_0
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->sheetAllowed:Z

    if-eqz v1, :cond_c

    invoke-static {}, Laurabuyfix/SingCapsuleUi;->isAllowed()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_7

    .line 372
    :cond_1
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 373
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->advanceAnim()Z

    move-result v9

    .line 374
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getWidth()I

    move-result v1

    const/high16 v2, 0x42200000    # 40.0f

    if-lez v1, :cond_2

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    goto :goto_0

    :cond_2
    invoke-direct {v0, v2}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    :goto_0
    move v10, v1

    .line 375
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getHeight()I

    move-result v1

    const/high16 v3, 0x42c00000    # 96.0f

    if-lez v1, :cond_3

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    goto :goto_1

    :cond_3
    invoke-direct {v0, v3}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    :goto_1
    move v11, v1

    .line 376
    invoke-direct {v0, v2}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    .line 377
    invoke-direct {v0, v3}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v2

    invoke-static {v2, v11}, Ljava/lang/Math;->min(FF)F

    move-result v2

    cmpg-float v3, v2, v1

    if-gez v3, :cond_4

    move v2, v1

    .line 380
    :cond_4
    iget v3, v0, Laurabuyfix/SingCapsuleView;->curH:F

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v12

    sub-float v13, v11, v12

    cmpl-float v3, v2, v1

    const/high16 v14, 0x3f800000    # 1.0f

    if-lez v3, :cond_5

    sub-float v3, v12, v1

    sub-float/2addr v2, v1

    div-float/2addr v3, v2

    .line 383
    invoke-static {v3}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result v1

    move v15, v1

    goto :goto_2

    :cond_5
    move v15, v14

    .line 384
    :goto_2
    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v1, v1, v16

    const/4 v2, 0x0

    cmpg-float v3, v10, v2

    if-lez v3, :cond_a

    cmpg-float v3, v12, v2

    if-gtz v3, :cond_6

    goto/16 :goto_6

    .line 387
    :cond_6
    iget-object v3, v0, Laurabuyfix/SingCapsuleView;->rf:Landroid/graphics/RectF;

    invoke-virtual {v3, v2, v13, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 388
    iget-object v2, v0, Laurabuyfix/SingCapsuleView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 389
    iget-object v2, v0, Laurabuyfix/SingCapsuleView;->clipPath:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/SingCapsuleView;->rf:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v1, v1, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 391
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 392
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, v15

    const v2, 0x3ecccccd    # 0.4f

    sub-float/2addr v2, v1

    .line 396
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->bgPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 397
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->bgPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v2, 0x0

    .line 398
    iget-object v6, v0, Laurabuyfix/SingCapsuleView;->bgPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v13

    move v4, v10

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 401
    iget v1, v0, Laurabuyfix/SingCapsuleView;->curFill:F

    invoke-static {v1}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result v1

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v2, v15, v2

    if-lez v2, :cond_7

    const v2, 0x3b83126f    # 0.004f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_3

    :cond_7
    const/4 v2, 0x0

    :goto_3
    const/16 v6, 0xff

    if-eqz v2, :cond_8

    mul-float/2addr v1, v12

    .line 405
    iget-object v2, v0, Laurabuyfix/SingCapsuleView;->whitePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v2, 0x0

    sub-float v3, v11, v1

    .line 406
    iget-object v5, v0, Laurabuyfix/SingCapsuleView;->whitePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v10

    move-object/from16 v17, v5

    move v5, v11

    move v8, v6

    move-object/from16 v6, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 409
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->linePaint:Landroid/graphics/Paint;

    sget v2, Laurabuyfix/SingCapsuleView;->NAVY:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->linePaint:Landroid/graphics/Paint;

    const v2, 0x42b28000    # 89.25f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 411
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->linePaint:Landroid/graphics/Paint;

    invoke-direct {v0, v14}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3e3851ec    # 0.18f

    mul-float v2, v10, v1

    mul-float v1, v12, v16

    add-float v5, v13, v1

    const v1, 0x3f51eb85    # 0.82f

    mul-float v4, v10, v1

    .line 412
    iget-object v6, v0, Laurabuyfix/SingCapsuleView;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_8
    move v8, v6

    :goto_4
    const/high16 v1, 0x41e00000    # 28.0f

    .line 416
    invoke-direct {v0, v1}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v2

    div-float v1, v2, v1

    sub-float/2addr v10, v2

    mul-float v10, v10, v16

    sub-float/2addr v12, v2

    mul-float v12, v12, v16

    add-float/2addr v13, v12

    sub-float/2addr v11, v2

    const/high16 v2, 0x40800000    # 4.0f

    .line 420
    invoke-direct {v0, v2}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v2

    sub-float/2addr v11, v2

    sub-float/2addr v14, v15

    mul-float/2addr v13, v14

    mul-float/2addr v11, v15

    add-float/2addr v13, v11

    .line 423
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 424
    invoke-virtual {v7, v10, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 425
    invoke-virtual {v7, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    const v1, -0x41333333    # -0.4f

    const v2, 0x3ee66666    # 0.45f

    .line 426
    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 427
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->iconPaint:Landroid/graphics/Paint;

    sget v2, Laurabuyfix/SingCapsuleView;->ICON_DARK:I

    sget v3, Laurabuyfix/SingCapsuleView;->NAVY:I

    invoke-static {v2, v3, v15}, Laurabuyfix/SingCapsuleView;->blendColor(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 428
    iget-object v1, v0, Laurabuyfix/SingCapsuleView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 429
    sget-object v1, Laurabuyfix/SingCapsuleView;->sIconPaths:[Landroid/graphics/Path;

    array-length v2, v1

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v2, :cond_9

    aget-object v3, v1, v8

    .line 430
    iget-object v4, v0, Laurabuyfix/SingCapsuleView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 432
    :cond_9
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 433
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v9, :cond_e

    .line 435
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->postInvalidateOnAnimation()V

    goto :goto_8

    :cond_a
    :goto_6
    if-eqz v9, :cond_b

    .line 385
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->postInvalidateOnAnimation()V

    :cond_b
    return-void

    .line 369
    :cond_c
    :goto_7
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_d

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Laurabuyfix/SingCapsuleView;->setSheetAllowed(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_d
    return-void

    :catchall_0
    move-exception v0

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDraw err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SingCapsuleView"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    :goto_8
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 459
    :cond_0
    invoke-static {}, Laurabuyfix/AuraToggles;->isSingEnabledFast()Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    :cond_1
    const/4 v3, -0x1

    const/4 v4, 0x1

    .line 461
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    .line 462
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getHeight()I

    move-result v6

    const/high16 v7, 0x42c00000    # 96.0f

    if-lez v6, :cond_2

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    goto :goto_0

    :cond_2
    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v6

    :goto_0
    const/high16 v8, 0x40c00000    # 6.0f

    const/high16 v9, 0x42200000    # 40.0f

    const/16 v10, 0x17c

    const v11, 0x3c23d70a    # 0.01f

    const/high16 v12, 0x3f000000    # 0.5f

    if-nez v5, :cond_7

    .line 466
    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    if-nez v5, :cond_3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {v0, v9}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v9

    sub-float/2addr v6, v9

    invoke-direct {v0, v8}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v8

    sub-float/2addr v6, v8

    cmpg-float v5, v5, v6

    if-gez v5, :cond_3

    return v2

    .line 468
    :cond_3
    move-object/from16 v16, p0

    const/16 v17, 0x1

    invoke-static/range {v16 .. v17}, Laurabuyfix/CapsulePress;->state(Ljava/lang/Object;Z)V

    iget-object v5, v0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    iget-object v6, v0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 469
    invoke-direct/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->stopAnim()V

    .line 470
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    iput v5, v0, Laurabuyfix/SingCapsuleView;->activePointer:I

    .line 471
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    iput v5, v0, Laurabuyfix/SingCapsuleView;->downX:F

    .line 472
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, v0, Laurabuyfix/SingCapsuleView;->downY:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 473
    :try_start_1
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v1

    iput v1, v0, Laurabuyfix/SingCapsuleView;->s:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 474
    :catchall_0
    :try_start_2
    iget v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    iput v1, v0, Laurabuyfix/SingCapsuleView;->dragStartS:F

    sub-float/2addr v1, v12

    .line 475
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v11

    if-gez v1, :cond_4

    move v1, v4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    iput-boolean v1, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    .line 476
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    .line 477
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z

    .line 478
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    iput-boolean v1, v0, Laurabuyfix/SingCapsuleView;->wasExpandedAtDown:Z

    .line 479
    iget v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v1}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v1

    iput v1, v0, Laurabuyfix/SingCapsuleView;->curFill:F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    .line 480
    :try_start_3
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 481
    :catchall_1
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 483
    :catchall_2
    :cond_5
    :try_start_5
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    if-nez v1, :cond_6

    .line 484
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    .line 485
    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v5}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v5

    invoke-direct {v0, v1, v5, v10, v4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    :cond_6
    return v4

    .line 489
    :cond_7
    iget v13, v0, Laurabuyfix/SingCapsuleView;->activePointer:I

    if-gez v13, :cond_8

    return v2

    :cond_8
    const/4 v14, 0x2

    const/high16 v15, 0x3f800000    # 1.0f

    if-ne v5, v14, :cond_12

    .line 492
    invoke-virtual {v1, v13}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v5

    if-gez v5, :cond_9

    move v5, v2

    .line 494
    :cond_9
    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    .line 495
    iget v5, v0, Laurabuyfix/SingCapsuleView;->downX:F

    sub-float/2addr v6, v5

    iget v5, v0, Laurabuyfix/SingCapsuleView;->downY:F

    sub-float/2addr v1, v5

    .line 496
    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    if-nez v5, :cond_c

    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z

    if-nez v5, :cond_c

    .line 497
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-direct {v0, v8}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v8

    cmpl-float v5, v5, v8

    if-lez v5, :cond_b

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v8, 0x3f933333    # 1.15f

    mul-float/2addr v6, v8

    cmpl-float v5, v5, v6

    if-lez v5, :cond_b

    .line 498
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    .line 499
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    :cond_a
    return v4

    .line 502
    :cond_b
    :try_start_7
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_c

    .line 503
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    .line 504
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->dragging:Z

    .line 505
    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    iput v5, v0, Laurabuyfix/SingCapsuleView;->dragStartS:F
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    .line 506
    :try_start_8
    invoke-static {}, Laurabuyfix/MssSingBridge;->preloadModelAsync()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 509
    :catchall_4
    :cond_c
    :try_start_9
    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    if-eqz v5, :cond_11

    .line 511
    invoke-direct {v0, v15}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v5

    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 512
    iget v6, v0, Laurabuyfix/SingCapsuleView;->dragStartS:F

    div-float/2addr v1, v5

    sub-float/2addr v6, v1

    invoke-static {v6}, Laurabuyfix/SingCapsuleView;->clamp01(F)F

    move-result v1

    .line 516
    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    if-eqz v5, :cond_d

    sub-float v5, v1, v12

    .line 517
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3db43958    # 0.088f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_10

    .line 518
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    goto :goto_2

    :cond_d
    sub-float v5, v1, v12

    .line 523
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3d54fdf4    # 0.052f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_f

    const v1, 0x3e851eb8    # 0.26f

    mul-float/2addr v5, v1

    add-float/2addr v5, v12

    sub-float v1, v5, v12

    .line 525
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v11

    if-gez v1, :cond_e

    .line 527
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    .line 529
    :try_start_a
    invoke-virtual {v0, v4}, Laurabuyfix/SingCapsuleView;->performHapticFeedback(I)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_3

    :cond_e
    move v12, v5

    goto :goto_3

    :cond_f
    :goto_2
    move v12, v1

    .line 535
    :catchall_5
    :cond_10
    :goto_3
    :try_start_b
    iget v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    sub-float v1, v12, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v5

    if-lez v1, :cond_11

    .line 536
    iput v12, v0, Laurabuyfix/SingCapsuleView;->s:F

    .line 537
    invoke-static {v12}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v1

    iput v1, v0, Laurabuyfix/SingCapsuleView;->curFill:F
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 538
    :try_start_c
    iget v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v1}, Laurabuyfix/MssSingBridge;->setStrength(F)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 539
    :catchall_6
    :try_start_d
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->invalidate()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    :cond_11
    return v4

    :cond_12
    const/4 v8, 0x3

    if-eq v5, v4, :cond_13

    if-ne v5, v8, :cond_21

    .line 546
    :cond_13
    move-object/from16 v16, p0

    const/16 v17, 0x0

    invoke-static/range {v16 .. v17}, Laurabuyfix/CapsulePress;->state(Ljava/lang/Object;Z)V

    :try_start_e
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v13

    if-eqz v13, :cond_14

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v13

    invoke-interface {v13, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 547
    :catchall_7
    :cond_14
    :try_start_f
    iput v3, v0, Laurabuyfix/SingCapsuleView;->activePointer:I

    .line 548
    iget-boolean v13, v0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z

    const-wide/16 v11, 0x7d0

    if-eqz v13, :cond_16

    .line 549
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->horizontalCeded:Z

    .line 550
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->dragging:Z

    if-nez v1, :cond_15

    invoke-direct {v0, v11, v12}, Laurabuyfix/SingCapsuleView;->scheduleIdleCollapse(J)V

    :cond_15
    return v4

    .line 553
    :cond_16
    iget-boolean v13, v0, Laurabuyfix/SingCapsuleView;->dragging:Z

    const/16 v14, 0xf0

    if-nez v13, :cond_1d

    iget-boolean v13, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    if-eqz v13, :cond_17

    goto :goto_6

    :cond_17
    if-ne v5, v8, :cond_19

    .line 568
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    if-nez v1, :cond_18

    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v5}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v5

    invoke-direct {v0, v1, v5, v10, v4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    .line 569
    :cond_18
    invoke-direct {v0, v11, v12}, Laurabuyfix/SingCapsuleView;->scheduleIdleCollapse(J)V

    return v4

    .line 573
    :cond_19
    iget-boolean v5, v0, Laurabuyfix/SingCapsuleView;->wasExpandedAtDown:Z

    if-nez v5, :cond_1a

    .line 575
    invoke-direct {v0, v11, v12}, Laurabuyfix/SingCapsuleView;->scheduleIdleCollapse(J)V

    goto :goto_5

    .line 578
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v5

    sub-float/2addr v6, v5

    sub-float/2addr v1, v6

    .line 579
    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {v0, v6}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_1b

    move v1, v4

    goto :goto_4

    :cond_1b
    move v1, v2

    :goto_4
    if-eqz v1, :cond_1c

    const/high16 v1, 0x3f000000    # 0.5f

    .line 581
    iput v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    .line 582
    iput-boolean v4, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 583
    :try_start_10
    invoke-static {v1}, Laurabuyfix/MssSingBridge;->setStrength(F)V

    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 584
    :catchall_8
    :try_start_11
    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    invoke-direct {v0, v1, v15, v14, v4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    .line 585
    invoke-direct {v0, v11, v12}, Laurabuyfix/SingCapsuleView;->scheduleIdleCollapse(J)V

    goto :goto_5

    .line 587
    :cond_1c
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->expanded:Z

    .line 588
    invoke-direct {v0, v9}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v5}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v5

    invoke-direct {v0, v1, v5, v10, v4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    :goto_5
    return v4

    .line 554
    :cond_1d
    :goto_6
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->dragging:Z

    .line 555
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->verticalDragStarted:Z

    .line 556
    iget-boolean v1, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z

    if-eqz v1, :cond_1e

    const/high16 v1, 0x3f000000    # 0.5f

    .line 557
    iput v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    .line 558
    invoke-static {v1}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v1

    iput v1, v0, Laurabuyfix/SingCapsuleView;->curFill:F

    goto :goto_8

    :cond_1e
    const/high16 v1, 0x3f000000    # 0.5f

    .line 560
    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    sub-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_1f

    move v1, v4

    goto :goto_7

    :cond_1f
    move v1, v2

    :goto_7
    iput-boolean v1, v0, Laurabuyfix/SingCapsuleView;->snapLatched:Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 562
    :goto_8
    :try_start_12
    iget v1, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v1}, Laurabuyfix/MssSingBridge;->setStrength(F)V

    invoke-static {}, Laurabuyfix/MssSingBridge;->syncNativeState()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 563
    :catchall_9
    :try_start_13
    invoke-direct {v0, v7}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v1

    iget v5, v0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v5}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v5

    invoke-direct {v0, v1, v5, v14, v4}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V

    .line 564
    invoke-direct {v0, v11, v12}, Laurabuyfix/SingCapsuleView;->scheduleIdleCollapse(J)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    return v4

    .line 594
    :catchall_a
    :try_start_14
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_20

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/SingCapsuleView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    .line 595
    :catchall_b
    :cond_20
    iput-boolean v2, v0, Laurabuyfix/SingCapsuleView;->dragging:Z

    .line 596
    iput v3, v0, Laurabuyfix/SingCapsuleView;->activePointer:I

    :cond_21
    return v4
.end method

.method public performClick()Z
    .locals 0

    .line 603
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 p0, 0x1

    return p0
.end method

.method setSheetAllowed(Z)V
    .locals 4

    .line 125
    iget-boolean v0, p0, Laurabuyfix/SingCapsuleView;->sheetAllowed:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->getVisibility()I

    move-result v0

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-ne v0, v3, :cond_1

    return-void

    .line 126
    :cond_1
    iput-boolean p1, p0, Laurabuyfix/SingCapsuleView;->sheetAllowed:Z

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    .line 128
    :goto_1
    :try_start_0
    invoke-virtual {p0, v1}, Laurabuyfix/SingCapsuleView;->setVisibility(I)V

    .line 129
    invoke-virtual {p0, p1}, Laurabuyfix/SingCapsuleView;->setClickable(Z)V

    if-eqz p1, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    .line 130
    :goto_2
    invoke-virtual {p0, v0}, Laurabuyfix/SingCapsuleView;->setAlpha(F)V

    if-eqz p1, :cond_4

    .line 131
    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method showSquareExternal()V
    .locals 2

    .line 322
    :try_start_0
    iget-object v0, p0, Laurabuyfix/SingCapsuleView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/SingCapsuleView;->idleCollapseRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->dragging:Z

    const/4 v1, -0x1

    .line 324
    iput v1, p0, Laurabuyfix/SingCapsuleView;->activePointer:I

    .line 325
    iput-boolean v0, p0, Laurabuyfix/SingCapsuleView;->expanded:Z

    .line 326
    invoke-direct {p0}, Laurabuyfix/SingCapsuleView;->stopAnim()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 327
    :try_start_1
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->s:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    const/high16 v0, 0x42200000    # 40.0f

    .line 328
    :try_start_2
    invoke-direct {p0, v0}, Laurabuyfix/SingCapsuleView;->dp(F)F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->curH:F

    .line 329
    iget v0, p0, Laurabuyfix/SingCapsuleView;->s:F

    invoke-static {v0}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result v0

    iput v0, p0, Laurabuyfix/SingCapsuleView;->curFill:F

    .line 330
    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->invalidate()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method updateParams(FJ)V
    .locals 2

    .line 186
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Laurabuyfix/SingCapsuleView;->lastThemeCheck:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x320

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    .line 187
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Laurabuyfix/SingCapsuleView;->lastThemeCheck:J

    .line 188
    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result p1

    .line 189
    iget-boolean p2, p0, Laurabuyfix/SingCapsuleView;->dark:Z

    if-eq p1, p2, :cond_0

    iput-boolean p1, p0, Laurabuyfix/SingCapsuleView;->dark:Z

    invoke-virtual {p0}, Laurabuyfix/SingCapsuleView;->postInvalidate()V

    .line 192
    :cond_0
    iget-boolean p1, p0, Laurabuyfix/SingCapsuleView;->dragging:Z

    if-nez p1, :cond_2

    iget p1, p0, Laurabuyfix/SingCapsuleView;->activePointer:I

    if-gez p1, :cond_2

    .line 193
    invoke-static {}, Laurabuyfix/MssSingBridge;->getStrength()F

    move-result p1

    .line 194
    iget p2, p0, Laurabuyfix/SingCapsuleView;->s:F

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const p3, 0x3b83126f    # 0.004f

    cmpl-float p2, p2, p3

    if-lez p2, :cond_2

    .line 195
    iput p1, p0, Laurabuyfix/SingCapsuleView;->s:F

    .line 196
    invoke-static {p1}, Laurabuyfix/SingCapsuleView;->fillFromS(F)F

    move-result p1

    .line 197
    iget-boolean p2, p0, Laurabuyfix/SingCapsuleView;->animActive:Z

    if-eqz p2, :cond_1

    iget p2, p0, Laurabuyfix/SingCapsuleView;->animDurMs:I

    if-gtz p2, :cond_2

    .line 198
    :cond_1
    iget p2, p0, Laurabuyfix/SingCapsuleView;->curH:F

    const/16 p3, 0xc8

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, p3, v0}, Laurabuyfix/SingCapsuleView;->startAnim(FFIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method
