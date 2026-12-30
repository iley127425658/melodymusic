.class public final Laurabuyfix/BuyOverlay;
.super Ljava/lang/Object;
.source "BuyOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BuyOverlay$SnapDrawView;,
        Laurabuyfix/BuyOverlay$BuyBackCallback;,
        Laurabuyfix/BuyOverlay$ContextLike;
    }
.end annotation


# static fields
.field private static final ANCHOR_D_RATIO:F = 0.1278f

.field private static final ANCHOR_X_RATIO:F = 0.8792f

.field private static final ANCHOR_Y_RATIO:F = 0.5795f

.field private static final CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;

.field private static final HANDLER:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "BuyOverlay"

.field private static attachedParent:Landroid/view/ViewGroup;

.field private static backAnimEnabled:Z

.field private static backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

.field private static backDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field private static baseH:I

.field private static baseW:I

.field private static bgColor:I

.field private static cardView:Landroid/widget/FrameLayout;

.field private static classicDurMs:F

.field private static classicElapsed:F

.field private static classicFrom:F

.field private static classicRunning:Z

.field private static classicTo:F

.field private static curCornerRadius:F

.field private static curH:F

.field private static curV:F

.field private static damping:F

.field private static dimMax:F

.field private static dimView:Landroid/view/View;

.field private static fh:Ljava/lang/reflect/Field;

.field private static fi:Ljava/lang/reflect/Field;

.field private static filteredVel:F

.field private static fj:Ljava/lang/reflect/Field;

.field private static fk:Ljava/lang/reflect/Field;

.field private static fl:Ljava/lang/reflect/Field;

.field private static fm:Ljava/lang/reflect/Field;

.field private static fp:Ljava/lang/reflect/Field;

.field private static final frameCallback:Landroid/view/Choreographer$FrameCallback;

.field private static framePosted:Z

.field private static gestureStartH:F

.field private static glassWebRef:Landroid/webkit/WebView;

.field private static h5Ready:Z

.field private static inited:Z

.field private static innerContainer:Landroid/widget/FrameLayout;

.field private static isClosing:Z

.field private static lastComposeMs:J

.field private static lastDark:Z

.field private static lastEventNanos:J

.field private static lastFrameNanos:J

.field private static lohInit:Z

.field private static mT:Ljava/lang/reflect/Method;

.field private static mX:Ljava/lang/reflect/Method;

.field private static maxBackProgress:F

.field private static nativeGlassBar:Landroid/widget/FrameLayout;

.field private static nativeGlassDark:Z

.field private static overlayRoot:Landroid/widget/FrameLayout;

.field private static prevH:F

.field private static prewarmScheduled:Z

.field private static readyChecks:I

.field private static resumedActRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static seamlessMode:Z

.field private static snapBitmap:Landroid/graphics/Bitmap;

.field private static snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

.field private static snapHasContent:Z

.field private static speedVal:F

.field private static springRunning:Z

.field private static statusBarH:I

.field private static stiffness:F

.field private static targetH:F

.field private static tracking:Z

.field private static webDarkLoaded:Z

.field private static webShownInFull:Z

.field private static webStarted:Z

.field private static webView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/BuyOverlay;->HANDLER:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 71
    sput-boolean v0, Laurabuyfix/BuyOverlay;->inited:Z

    .line 72
    new-instance v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Laurabuyfix/BuyOverlay;->resumedActRef:Ljava/lang/ref/WeakReference;

    const-wide/16 v1, 0x0

    .line 73
    sput-wide v1, Laurabuyfix/BuyOverlay;->lastComposeMs:J

    .line 74
    sput-boolean v0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    .line 84
    sput-boolean v0, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    .line 85
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    .line 88
    sput v0, Laurabuyfix/BuyOverlay;->baseW:I

    sput v0, Laurabuyfix/BuyOverlay;->baseH:I

    sput v0, Laurabuyfix/BuyOverlay;->statusBarH:I

    const/high16 v3, -0x1000000

    .line 89
    sput v3, Laurabuyfix/BuyOverlay;->bgColor:I

    .line 92
    sput-boolean v0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    .line 93
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webStarted:Z

    const/4 v3, 0x1

    .line 94
    sput-boolean v3, Laurabuyfix/BuyOverlay;->lastDark:Z

    .line 95
    sput-boolean v3, Laurabuyfix/BuyOverlay;->webDarkLoaded:Z

    .line 96
    sput v0, Laurabuyfix/BuyOverlay;->readyChecks:I

    const/4 v4, 0x0

    .line 100
    sput v4, Laurabuyfix/BuyOverlay;->curH:F

    .line 101
    sput v4, Laurabuyfix/BuyOverlay;->curV:F

    const/high16 v5, 0x3f800000    # 1.0f

    .line 102
    sput v5, Laurabuyfix/BuyOverlay;->targetH:F

    const v6, 0x3f70a3d7    # 0.94f

    .line 103
    sput v6, Laurabuyfix/BuyOverlay;->damping:F

    const/high16 v6, 0x43aa0000    # 340.0f

    .line 104
    sput v6, Laurabuyfix/BuyOverlay;->stiffness:F

    .line 105
    sput-boolean v0, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 106
    sput-boolean v0, Laurabuyfix/BuyOverlay;->classicRunning:Z

    .line 107
    sput-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    .line 108
    sput v4, Laurabuyfix/BuyOverlay;->classicFrom:F

    sput v5, Laurabuyfix/BuyOverlay;->classicTo:F

    sput v4, Laurabuyfix/BuyOverlay;->classicElapsed:F

    const/high16 v6, 0x43960000    # 300.0f

    sput v6, Laurabuyfix/BuyOverlay;->classicDurMs:F

    .line 111
    sput-boolean v3, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    .line 112
    sput v5, Laurabuyfix/BuyOverlay;->speedVal:F

    const v6, 0x3ea3d70a    # 0.32f

    .line 113
    sput v6, Laurabuyfix/BuyOverlay;->dimMax:F

    .line 114
    sput-boolean v3, Laurabuyfix/BuyOverlay;->backAnimEnabled:Z

    const v3, 0x3f666666    # 0.9f

    .line 115
    sput v3, Laurabuyfix/BuyOverlay;->maxBackProgress:F

    .line 118
    sput-boolean v0, Laurabuyfix/BuyOverlay;->tracking:Z

    .line 119
    sput v5, Laurabuyfix/BuyOverlay;->gestureStartH:F

    sput v5, Laurabuyfix/BuyOverlay;->prevH:F

    sput v4, Laurabuyfix/BuyOverlay;->filteredVel:F

    .line 120
    sput-wide v1, Laurabuyfix/BuyOverlay;->lastEventNanos:J

    .line 123
    sput-boolean v0, Laurabuyfix/BuyOverlay;->framePosted:Z

    .line 124
    sput-wide v1, Laurabuyfix/BuyOverlay;->lastFrameNanos:J

    .line 125
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v2, v4, v4, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;

    .line 132
    sput-boolean v0, Laurabuyfix/BuyOverlay;->lohInit:Z

    .line 949
    new-instance v0, Laurabuyfix/BuyOverlay$7;

    invoke-direct {v0}, Laurabuyfix/BuyOverlay$7;-><init>()V

    sput-object v0, Laurabuyfix/BuyOverlay;->frameCallback:Landroid/view/Choreographer$FrameCallback;

    const/high16 v0, 0x41900000    # 18.0f

    .line 1029
    sput v0, Laurabuyfix/BuyOverlay;->curCornerRadius:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)Z
    .locals 0

    .line 58
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->isAuxActivity(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 58
    sget-object v0, Laurabuyfix/BuyOverlay;->resumedActRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 58
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->adoptSnapshot(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 58
    sput-object p0, Laurabuyfix/BuyOverlay;->resumedActRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1100()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->pollWebReady()V

    return-void
.end method

.method static synthetic access$1202(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    return p0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->isVisible()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1400()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    return v0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->isClosing:Z

    return p0
.end method

.method static synthetic access$1500()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->curH:F

    return v0
.end method

.method static synthetic access$1502(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->curH:F

    return p0
.end method

.method static synthetic access$1600()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->showLiveWebViewIfReady()V

    return-void
.end method

.method static synthetic access$1700()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->applyFrame()V

    return-void
.end method

.method static synthetic access$1800()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleReadyPoll()V

    return-void
.end method

.method static synthetic access$200()Landroid/view/ViewGroup;
    .locals 1

    .line 58
    sget-object v0, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$2000()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->backAnimEnabled:Z

    return v0
.end method

.method static synthetic access$202(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 0

    .line 58
    sput-object p0, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$2100()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    return v0
.end method

.method static synthetic access$2200()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->captureSnapshot()V

    return-void
.end method

.method static synthetic access$2300()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->useSnapshotForAnim()V

    return-void
.end method

.method static synthetic access$2400()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->springRunning:Z

    return v0
.end method

.method static synthetic access$2402(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->springRunning:Z

    return p0
.end method

.method static synthetic access$2500()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->classicRunning:Z

    return v0
.end method

.method static synthetic access$2502(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->classicRunning:Z

    return p0
.end method

.method static synthetic access$2600()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->tracking:Z

    return v0
.end method

.method static synthetic access$2602(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->tracking:Z

    return p0
.end method

.method static synthetic access$2700()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->gestureStartH:F

    return v0
.end method

.method static synthetic access$2702(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->gestureStartH:F

    return p0
.end method

.method static synthetic access$2800(FFF)F
    .locals 0

    .line 58
    invoke-static {p0, p1, p2}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$2900()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->prevH:F

    return v0
.end method

.method static synthetic access$2902(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->prevH:F

    return p0
.end method

.method static synthetic access$300()Landroid/webkit/WebView;
    .locals 1

    .line 58
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$3000()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->filteredVel:F

    return v0
.end method

.method static synthetic access$3002(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->filteredVel:F

    return p0
.end method

.method static synthetic access$3100()J
    .locals 2

    .line 58
    sget-wide v0, Laurabuyfix/BuyOverlay;->lastEventNanos:J

    return-wide v0
.end method

.method static synthetic access$3102(J)J
    .locals 0

    .line 58
    sput-wide p0, Laurabuyfix/BuyOverlay;->lastEventNanos:J

    return-wide p0
.end method

.method static synthetic access$3200()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->maxBackProgress:F

    return v0
.end method

.method static synthetic access$3300()Z
    .locals 1

    .line 58
    sget-boolean v0, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    return v0
.end method

.method static synthetic access$3400()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->speedVal:F

    return v0
.end method

.method static synthetic access$3500()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->curV:F

    return v0
.end method

.method static synthetic access$3502(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->curV:F

    return p0
.end method

.method static synthetic access$3600()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->targetH:F

    return v0
.end method

.method static synthetic access$3602(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->targetH:F

    return p0
.end method

.method static synthetic access$3700()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->damping:F

    return v0
.end method

.method static synthetic access$3702(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->damping:F

    return p0
.end method

.method static synthetic access$3800()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->stiffness:F

    return v0
.end method

.method static synthetic access$3802(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->stiffness:F

    return p0
.end method

.method static synthetic access$3900(FFZ)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2}, Laurabuyfix/BuyOverlay;->startClassicAnim(FFZ)V

    return-void
.end method

.method static synthetic access$400()Landroid/widget/FrameLayout;
    .locals 1

    .line 58
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$4000()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleFrame()V

    return-void
.end method

.method static synthetic access$4100(F)V
    .locals 0

    .line 58
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->closeAnimated(F)V

    return-void
.end method

.method static synthetic access$4202(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->framePosted:Z

    return p0
.end method

.method static synthetic access$4300()J
    .locals 2

    .line 58
    sget-wide v0, Laurabuyfix/BuyOverlay;->lastFrameNanos:J

    return-wide v0
.end method

.method static synthetic access$4302(J)J
    .locals 0

    .line 58
    sput-wide p0, Laurabuyfix/BuyOverlay;->lastFrameNanos:J

    return-wide p0
.end method

.method static synthetic access$4400()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->finishHide()V

    return-void
.end method

.method static synthetic access$4500()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->classicElapsed:F

    return v0
.end method

.method static synthetic access$4502(F)F
    .locals 0

    .line 58
    sput p0, Laurabuyfix/BuyOverlay;->classicElapsed:F

    return p0
.end method

.method static synthetic access$4600()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->classicDurMs:F

    return v0
.end method

.method static synthetic access$4700()Landroid/view/animation/PathInterpolator;
    .locals 1

    .line 58
    sget-object v0, Laurabuyfix/BuyOverlay;->CLASSIC_INTERP:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method static synthetic access$4800()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->classicFrom:F

    return v0
.end method

.method static synthetic access$4900()F
    .locals 1

    .line 58
    sget v0, Laurabuyfix/BuyOverlay;->classicTo:F

    return v0
.end method

.method static synthetic access$502(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    return p0
.end method

.method static synthetic access$600()J
    .locals 2

    .line 58
    sget-wide v0, Laurabuyfix/BuyOverlay;->lastComposeMs:J

    return-wide v0
.end method

.method static synthetic access$700()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->onMyPageComposedInternalDelay()V

    return-void
.end method

.method static synthetic access$800()V
    .locals 0

    .line 58
    invoke-static {}, Laurabuyfix/BuyOverlay;->prewarmNow()V

    return-void
.end method

.method static synthetic access$900(Landroid/graphics/Bitmap;)Z
    .locals 0

    .line 58
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->bitmapLooksValid(Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method private static adoptSnapshot(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 528
    sget-object v0, Laurabuyfix/BuyOverlay;->snapBitmap:Landroid/graphics/Bitmap;

    .line 529
    sput-object p0, Laurabuyfix/BuyOverlay;->snapBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    .line 530
    sput-boolean v1, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    .line 531
    sget-object v1, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p0}, Laurabuyfix/BuyOverlay$SnapDrawView;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    .line 532
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_1

    .line 533
    :try_start_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private static applyFrame()V
    .locals 21

    .line 1064
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_b

    sget-object v1, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_b

    sget-object v1, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_b

    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_b

    sget-object v1, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 1066
    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    sget-object v1, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    const/16 v2, 0x64

    if-le v0, v2, :cond_2

    if-le v1, v2, :cond_2

    .line 1067
    sget v2, Laurabuyfix/BuyOverlay;->baseW:I

    if-ne v0, v2, :cond_1

    sget v2, Laurabuyfix/BuyOverlay;->baseH:I

    if-eq v1, v2, :cond_2

    .line 1068
    :cond_1
    sput v0, Laurabuyfix/BuyOverlay;->baseW:I

    sput v1, Laurabuyfix/BuyOverlay;->baseH:I

    .line 1069
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1070
    sget v1, Laurabuyfix/BuyOverlay;->baseW:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sget v1, Laurabuyfix/BuyOverlay;->baseH:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1071
    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    :cond_2
    sget v0, Laurabuyfix/BuyOverlay;->baseW:I

    if-lez v0, :cond_3

    goto :goto_0

    :cond_3
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    .line 1074
    sget v1, Laurabuyfix/BuyOverlay;->baseH:I

    if-lez v1, :cond_4

    goto :goto_1

    :cond_4
    sget-object v1, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    :goto_1
    int-to-float v1, v1

    move v6, v1

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v2, v0, v1

    if-ltz v2, :cond_b

    cmpg-float v1, v6, v1

    if-gez v1, :cond_5

    goto/16 :goto_5

    .line 1076
    :cond_5
    sget-object v1, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 1078
    sget-boolean v2, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    const v3, 0x3f7f9db2    # 0.9985f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-nez v2, :cond_8

    .line 1080
    sget v1, Laurabuyfix/BuyOverlay;->curH:F

    invoke-static {v1, v5, v4}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v1

    sub-float v2, v4, v1

    const v7, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v7

    mul-float v7, v2, v0

    .line 1082
    sget-object v2, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    sget v8, Laurabuyfix/BuyOverlay;->dimMax:F

    mul-float/2addr v8, v1

    invoke-virtual {v2, v8}, Landroid/view/View;->setAlpha(F)V

    .line 1083
    sget-boolean v2, Laurabuyfix/BuyOverlay;->isClosing:Z

    if-nez v2, :cond_6

    cmpl-float v2, v1, v3

    if-ltz v2, :cond_6

    sget-boolean v2, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v2, :cond_6

    .line 1084
    invoke-static {}, Laurabuyfix/BuyOverlay;->showLiveWebViewIfReady()V

    goto :goto_3

    .line 1086
    :cond_6
    invoke-static {}, Laurabuyfix/BuyOverlay;->useSnapshotForAnim()V

    .line 1087
    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    const/4 v8, 0x0

    add-float/2addr v0, v7

    const/4 v9, 0x0

    sget-boolean v3, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v3, :cond_7

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v3

    .line 1088
    invoke-static {v1, v5, v4}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v1

    goto :goto_2

    :cond_7
    move v1, v4

    :goto_2
    sget-boolean v10, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    move v3, v7

    move v4, v8

    move v5, v0

    move v7, v9

    move v8, v1

    move v9, v10

    .line 1087
    invoke-virtual/range {v2 .. v9}, Laurabuyfix/BuyOverlay$SnapDrawView;->setFrameValues(FFFFFFZ)V

    :goto_3
    return-void

    .line 1094
    :cond_8
    sget v2, Laurabuyfix/BuyOverlay;->curH:F

    invoke-static {v2, v5, v4}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v2

    const v7, 0x3e02de01    # 0.1278f

    mul-float/2addr v7, v0

    const v8, 0x3f611340    # 0.8792f

    mul-float/2addr v8, v0

    const v9, 0x3f145a1d    # 0.5795f

    mul-float/2addr v9, v6

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v7, v10

    sub-float v11, v8, v7

    sub-float v12, v9, v7

    add-float/2addr v8, v7

    add-float/2addr v9, v7

    .line 1101
    invoke-static {v11, v5, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v14

    .line 1102
    invoke-static {v12, v5, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v15

    .line 1103
    invoke-static {v8, v0, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v16

    .line 1104
    invoke-static {v9, v6, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v17

    const/high16 v0, 0x41900000    # 18.0f

    mul-float/2addr v0, v1

    .line 1108
    sget-object v6, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    const/high16 v7, 0x41e00000    # 28.0f

    mul-float/2addr v7, v1

    invoke-static {v6, v7}, Laurabuyfix/BuyOverlay;->getScreenCorners(Landroid/view/View;F)[F

    move-result-object v6

    sub-float/2addr v4, v2

    const/4 v7, 0x0

    .line 1110
    aget v7, v6, v7

    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v1, v8

    mul-float/2addr v1, v4

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v0, v4, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v4

    const/4 v7, 0x2

    .line 1111
    aget v6, v6, v7

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1, v2}, Laurabuyfix/BuyOverlay;->lerp(FFF)F

    move-result v0

    add-float/2addr v4, v0

    mul-float/2addr v4, v10

    const v0, 0x3f7fbe77    # 0.999f

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_9

    move/from16 v18, v5

    goto :goto_4

    :cond_9
    move/from16 v18, v4

    .line 1117
    :goto_4
    sget-object v0, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    const v1, 0x3e3851ec    # 0.18f

    invoke-static {v5, v1, v2}, Laurabuyfix/BuyOverlay;->smoothstep(FFF)F

    move-result v1

    sget v4, Laurabuyfix/BuyOverlay;->dimMax:F

    mul-float/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1121
    sget-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    if-nez v0, :cond_a

    cmpl-float v0, v2, v3

    if-ltz v0, :cond_a

    sget-boolean v0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v0, :cond_a

    .line 1122
    invoke-static {}, Laurabuyfix/BuyOverlay;->showLiveWebViewIfReady()V

    goto :goto_5

    .line 1124
    :cond_a
    invoke-static {}, Laurabuyfix/BuyOverlay;->useSnapshotForAnim()V

    .line 1125
    sget-object v13, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    const/high16 v19, 0x3f800000    # 1.0f

    sget-boolean v20, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    invoke-virtual/range {v13 .. v20}, Laurabuyfix/BuyOverlay$SnapDrawView;->setFrameValues(FFFFFFZ)V

    :cond_b
    :goto_5
    return-void
.end method

.method private static attachOverlayTo(Landroid/view/ViewGroup;)V
    .locals 2

    .line 688
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 690
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 691
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 693
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 695
    sget-object v1, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    sput-object p0, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "attach err "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BuyOverlay"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method private static bitmapLooksValid(Landroid/graphics/Bitmap;)Z
    .locals 9

    const/4 v0, 0x0

    .line 516
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 517
    div-int/lit8 v3, v1, 0x18

    const/4 v4, 0x6

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    div-int/lit8 v5, v2, 0x24

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v5, v0

    :goto_0
    if-ge v5, v2, :cond_2

    move v6, v0

    :goto_1
    if-ge v6, v1, :cond_1

    .line 520
    invoke-virtual {p0, v6, v5}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    sget v8, Laurabuyfix/BuyOverlay;->bgColor:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v7, v8, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/2addr v6, v3

    goto :goto_1

    :cond_1
    add-int/2addr v5, v4

    goto :goto_0

    :catchall_0
    :cond_2
    return v0
.end method

.method private static captureSnapshot()V
    .locals 6

    const/4 v0, 0x0

    .line 539
    sput-boolean v0, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    .line 540
    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_7

    sget-boolean v2, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 542
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_1
    sget v1, Laurabuyfix/BuyOverlay;->baseW:I

    .line 543
    :goto_0
    sget-object v2, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    sget-object v2, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getHeight()I

    move-result v2

    goto :goto_1

    :cond_2
    sget v2, Laurabuyfix/BuyOverlay;->baseH:I

    :goto_1
    const/16 v3, 0xa

    if-lt v1, v3, :cond_6

    if-ge v2, v3, :cond_3

    goto :goto_2

    .line 545
    :cond_3
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 546
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 547
    sget v5, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 548
    sget-object v5, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v5, v4}, Landroid/webkit/WebView;->draw(Landroid/graphics/Canvas;)V

    .line 549
    invoke-static {v3}, Laurabuyfix/BuyOverlay;->bitmapLooksValid(Landroid/graphics/Bitmap;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 550
    invoke-static {v3}, Laurabuyfix/BuyOverlay;->adoptSnapshot(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 554
    :cond_4
    :try_start_1
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 555
    :catchall_0
    :try_start_2
    invoke-static {}, Laurabuyfix/BuyOverlay;->currentActivity()Landroid/app/Activity;

    move-result-object v3

    if-nez v3, :cond_5

    return-void

    .line 557
    :cond_5
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 558
    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v0, v0, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Laurabuyfix/BuyOverlay$4;

    invoke-direct {v1, v4}, Laurabuyfix/BuyOverlay$4;-><init>(Landroid/graphics/Bitmap;)V

    sget-object v2, Laurabuyfix/BuyOverlay;->HANDLER:Landroid/os/Handler;

    invoke-static {v3, v5, v4, v1, v2}, Landroid/view/PixelCopy;->request(Landroid/view/Window;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :cond_6
    :goto_2
    return-void

    :catchall_1
    move-exception v1

    .line 569
    sput-boolean v0, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "snapshot err "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BuyOverlay"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_3
    return-void
.end method

.method private static clamp(FFF)F
    .locals 1

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method public static close()Z
    .locals 3

    const/4 v0, 0x1

    .line 354
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 355
    :cond_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->closeAnimated()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const-string v1, "BuyOverlay"

    const-string v2, "close err"

    .line 358
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static closeAnimated()V
    .locals 1

    const/4 v0, 0x0

    .line 768
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->closeAnimated(F)V

    return-void
.end method

.method private static closeAnimated(F)V
    .locals 6

    .line 772
    invoke-static {}, Laurabuyfix/BuyOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 773
    :cond_0
    sget-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    if-eqz v0, :cond_1

    return-void

    .line 774
    :cond_1
    sget-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    if-eqz v0, :cond_2

    .line 775
    invoke-static {}, Laurabuyfix/BuyOverlay;->captureSnapshot()V

    .line 777
    :cond_2
    invoke-static {}, Laurabuyfix/BuyOverlay;->useSnapshotForAnim()V

    const/4 v0, 0x1

    .line 778
    sput-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    const/4 v1, 0x0

    .line 779
    sput-boolean v1, Laurabuyfix/BuyOverlay;->tracking:Z

    .line 780
    invoke-static {}, Laurabuyfix/BuyOverlay;->loadSettingsIfOverlayOpen()V

    .line 781
    sget-boolean v2, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 782
    sput v3, Laurabuyfix/BuyOverlay;->targetH:F

    const v2, 0x3f75c28f    # 0.96f

    .line 783
    sput v2, Laurabuyfix/BuyOverlay;->damping:F

    .line 784
    sget v2, Laurabuyfix/BuyOverlay;->speedVal:F

    const v4, 0x3dcccccd    # 0.1f

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v2, v4, v5}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v2

    const/high16 v4, 0x43c30000    # 390.0f

    mul-float/2addr v4, v2

    mul-float/2addr v4, v2

    const/high16 v2, 0x42c80000    # 100.0f

    const/high16 v5, 0x44e10000    # 1800.0f

    .line 785
    invoke-static {v4, v2, v5}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v2

    sput v2, Laurabuyfix/BuyOverlay;->stiffness:F

    float-to-double v4, v2

    .line 787
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v2, v4

    neg-float v2, v2

    sget v4, Laurabuyfix/BuyOverlay;->curH:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v2, v4

    invoke-static {p0, v2, v3}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/BuyOverlay;->curV:F

    .line 788
    sput-boolean v0, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 789
    sput-boolean v1, Laurabuyfix/BuyOverlay;->classicRunning:Z

    goto :goto_0

    .line 791
    :cond_3
    sget p0, Laurabuyfix/BuyOverlay;->curH:F

    invoke-static {p0, v3, v0}, Laurabuyfix/BuyOverlay;->startClassicAnim(FFZ)V

    .line 793
    :goto_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleFrame()V

    return-void
.end method

.method private static createBuyClient()Landroid/webkit/WebViewClient;
    .locals 3

    :try_start_0
    const-string v0, "btm.m.auraplayer.qqbuy.QQBuyClient"

    .line 633
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 634
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebViewClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 636
    :catchall_0
    new-instance v0, Landroid/webkit/WebViewClient;

    invoke-direct {v0}, Landroid/webkit/WebViewClient;-><init>()V

    return-object v0
.end method

.method private static createConfiguredWebView(Landroid/app/Activity;I)Landroid/webkit/WebView;
    .locals 3

    .line 613
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 614
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    const/4 v1, 0x1

    .line 615
    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 616
    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v2, 0x0

    .line 617
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    .line 618
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 619
    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 620
    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 621
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p0

    .line 622
    invoke-virtual {p0, v1}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 623
    invoke-virtual {p0, v0, v1}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 624
    invoke-static {}, Laurabuyfix/BuyOverlay;->createBuyClient()Landroid/webkit/WebViewClient;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 625
    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 p0, 0x0

    .line 627
    invoke-virtual {v0, p0}, Landroid/webkit/WebView;->setAlpha(F)V

    return-object v0
.end method

.method private static currentActivity()Landroid/app/Activity;
    .locals 3

    .line 190
    sget-object v0, Laurabuyfix/BuyOverlay;->resumedActRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 191
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_1

    .line 192
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    return-object v0

    :cond_1
    return-object v1
.end method

.method private static ensureInit(Laurabuyfix/BuyOverlay$ContextLike;)V
    .locals 3

    .line 139
    sget-boolean v0, Laurabuyfix/BuyOverlay;->inited:Z

    if-eqz v0, :cond_0

    return-void

    .line 140
    :cond_0
    const-class v0, Laurabuyfix/BuyOverlay;

    monitor-enter v0

    .line 141
    :try_start_0
    sget-boolean v1, Laurabuyfix/BuyOverlay;->inited:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 142
    sput-boolean v1, Laurabuyfix/BuyOverlay;->inited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 145
    :try_start_1
    iget-object v2, p0, Laurabuyfix/BuyOverlay$ContextLike;->raw:Landroid/content/Context;

    if-eqz v2, :cond_2

    iget-object p0, p0, Laurabuyfix/BuyOverlay$ContextLike;->raw:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, p0

    :catchall_0
    :cond_2
    if-eqz v1, :cond_3

    .line 148
    :try_start_2
    new-instance p0, Laurabuyfix/BuyOverlay$1;

    invoke-direct {p0}, Laurabuyfix/BuyOverlay$1;-><init>()V

    invoke-virtual {v1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 171
    :cond_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static ensureViews(Landroid/app/Activity;Z)V
    .locals 7

    .line 386
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->getContentParent(Landroid/app/Activity;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 387
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_0
    if-eqz v0, :cond_1

    .line 388
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    :goto_1
    const/high16 v2, -0x1000000

    if-eqz p1, :cond_2

    move v3, v2

    goto :goto_2

    :cond_2
    const v3, -0x80809

    .line 389
    :goto_2
    sput v3, Laurabuyfix/BuyOverlay;->bgColor:I

    .line 390
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->readStatusBarHeight(Landroid/content/Context;)I

    move-result v3

    .line 392
    sget-object v4, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_5

    sget v5, Laurabuyfix/BuyOverlay;->baseW:I

    if-ne v5, v1, :cond_5

    sget v5, Laurabuyfix/BuyOverlay;->baseH:I

    if-ne v5, v0, :cond_5

    sget v5, Laurabuyfix/BuyOverlay;->statusBarH:I

    if-ne v5, v3, :cond_5

    .line 394
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz p0, :cond_3

    sget p1, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 395
    :cond_3
    sget-object p0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz p0, :cond_4

    sget p1, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {p0, p1}, Laurabuyfix/BuyOverlay$SnapDrawView;->setBgColor(I)V

    :cond_4
    return-void

    .line 399
    :cond_5
    sput v1, Laurabuyfix/BuyOverlay;->baseW:I

    .line 400
    sput v0, Laurabuyfix/BuyOverlay;->baseH:I

    .line 401
    sput v3, Laurabuyfix/BuyOverlay;->statusBarH:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v3, -0x1

    if-nez v4, :cond_6

    .line 404
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v4, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    .line 405
    invoke-virtual {v4, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 406
    sget-object v4, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 408
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v4, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    .line 409
    invoke-virtual {v4, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 410
    sget-object v2, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 411
    sget-object v2, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    sget-object v5, Laurabuyfix/BuyOverlay;->dimView:Landroid/view/View;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    .line 418
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 419
    sget-object v2, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 420
    sget-object v2, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    sget-object v5, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    .line 424
    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setPivotX(F)V

    .line 425
    sget-object v2, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setPivotY(F)V

    .line 426
    sget-object v2, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    sget-object v4, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 430
    :cond_6
    sget-object v2, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 431
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 432
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 433
    sget-object v4, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    sget-object v2, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 436
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 437
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 438
    sget-object v4, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    :goto_3
    sget-object v2, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 442
    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz v2, :cond_9

    .line 444
    invoke-virtual {v2}, Laurabuyfix/BuyOverlay$SnapDrawView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 445
    sget-object v4, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    if-eq v2, v4, :cond_8

    if-eqz v2, :cond_7

    .line 446
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 447
    :cond_7
    sget-object v0, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    .line 448
    :cond_8
    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eq v0, v2, :cond_9

    .line 449
    sget-object v0, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 450
    sget-object v0, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 453
    :cond_9
    :goto_4
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_b

    .line 455
    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 456
    sget-object v2, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    if-eq v0, v2, :cond_b

    if-eqz v0, :cond_a

    .line 457
    sget-object v2, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 459
    :cond_a
    :try_start_0
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 461
    sput-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    .line 462
    sput-boolean v1, Laurabuyfix/BuyOverlay;->h5Ready:Z

    .line 463
    sput-boolean v1, Laurabuyfix/BuyOverlay;->webStarted:Z

    .line 466
    :cond_b
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_c

    .line 467
    sget v0, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->createConfiguredWebView(Landroid/app/Activity;I)Landroid/webkit/WebView;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    .line 469
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    sget v2, Laurabuyfix/BuyOverlay;->baseW:I

    sget v4, Laurabuyfix/BuyOverlay;->baseH:I

    invoke-direct {v0, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x33

    .line 470
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 471
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 472
    sget-object v1, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    sget-object v2, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 475
    :cond_c
    invoke-virtual {v0}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 476
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sget v4, Laurabuyfix/BuyOverlay;->baseW:I

    if-ne v2, v4, :cond_d

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sget v4, Laurabuyfix/BuyOverlay;->baseH:I

    if-ne v2, v4, :cond_d

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-eqz v2, :cond_e

    .line 477
    :cond_d
    sget v2, Laurabuyfix/BuyOverlay;->baseW:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sget v2, Laurabuyfix/BuyOverlay;->baseH:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 478
    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    :cond_e
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    sget v1, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 484
    :goto_5
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    const/4 v1, 0x4

    if-nez v0, :cond_f

    .line 485
    new-instance v0, Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-direct {v0, p0}, Laurabuyfix/BuyOverlay$SnapDrawView;-><init>(Landroid/content/Context;)V

    sput-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    .line 486
    sget v2, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {v0, v2}, Laurabuyfix/BuyOverlay$SnapDrawView;->setBgColor(I)V

    .line 487
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v0, v1}, Laurabuyfix/BuyOverlay$SnapDrawView;->setVisibility(I)V

    .line 488
    sget-object v0, Laurabuyfix/BuyOverlay;->cardView:Landroid/widget/FrameLayout;

    sget-object v2, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    :cond_f
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    sget v2, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {v0, v2}, Laurabuyfix/BuyOverlay$SnapDrawView;->setBgColor(I)V

    .line 494
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_10

    sget-boolean v2, Laurabuyfix/BuyOverlay;->nativeGlassDark:Z

    if-ne v2, p1, :cond_10

    sget-object v2, Laurabuyfix/BuyOverlay;->glassWebRef:Landroid/webkit/WebView;

    sget-object v4, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eq v2, v4, :cond_12

    :cond_10
    if-eqz v0, :cond_11

    .line 495
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 496
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 498
    :cond_11
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-static {p0, v0, p1}, Laurabuyfix/BuyGlassNativeHeader;->create(Landroid/app/Activity;Landroid/webkit/WebView;Z)Landroid/widget/FrameLayout;

    move-result-object p0

    sput-object p0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    .line 499
    sput-boolean p1, Laurabuyfix/BuyOverlay;->nativeGlassDark:Z

    .line 500
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    sput-object p0, Laurabuyfix/BuyOverlay;->glassWebRef:Landroid/webkit/WebView;

    .line 502
    :cond_12
    sget-object p0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    sget-object p1, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    if-eq p0, p1, :cond_14

    .line 503
    sget-object p0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 504
    sget-object p0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    sget-object p1, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 506
    :cond_13
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x2

    invoke-direct {p0, v3, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x30

    .line 508
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 509
    sget-object p1, Laurabuyfix/BuyOverlay;->innerContainer:Landroid/widget/FrameLayout;

    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    :cond_14
    sget-object p0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private static finishHide()V
    .locals 3

    const/4 v0, 0x0

    .line 802
    sput-boolean v0, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 803
    sput-boolean v0, Laurabuyfix/BuyOverlay;->classicRunning:Z

    .line 804
    sput-boolean v0, Laurabuyfix/BuyOverlay;->tracking:Z

    .line 805
    sput-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    const/4 v1, 0x0

    .line 806
    sput v1, Laurabuyfix/BuyOverlay;->curH:F

    .line 807
    sput v1, Laurabuyfix/BuyOverlay;->curV:F

    .line 808
    sput v1, Laurabuyfix/BuyOverlay;->filteredVel:F

    .line 809
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    .line 810
    invoke-static {}, Laurabuyfix/BuyOverlay;->unregisterBack()V

    .line 812
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    .line 813
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 814
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 816
    :cond_0
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 817
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 818
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 822
    :cond_1
    sget-object v0, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    sget-object v1, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_2

    .line 823
    :try_start_0
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    const/4 v0, 0x0

    .line 825
    sput-object v0, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    return-void
.end method

.method private static getBool(Ljava/lang/reflect/Field;Ljava/lang/Object;Z)Z
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 241
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return p2
.end method

.method private static getContentParent(Landroid/app/Activity;)Landroid/view/ViewGroup;
    .locals 1

    .line 371
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getFloat(Ljava/lang/reflect/Field;Ljava/lang/Object;F)F
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 245
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return p2
.end method

.method private static getScreenCorners(Landroid/view/View;F)[F
    .locals 8

    const/4 v0, 0x4

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v2, 0x1

    aput p1, v0, v2

    const/4 v3, 0x2

    aput p1, v0, v3

    const/4 v4, 0x3

    aput p1, v0, v4

    if-eqz p0, :cond_4

    .line 1047
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 1049
    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v5

    .line 1050
    invoke-virtual {p0, v2}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v6

    .line 1051
    invoke-virtual {p0, v3}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v7

    .line 1052
    invoke-virtual {p0, v4}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object p0

    if-eqz v5, :cond_0

    .line 1053
    invoke-virtual {v5}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v5

    int-to-float v5, v5

    goto :goto_0

    :cond_0
    move v5, p1

    :goto_0
    aput v5, v0, v1

    if-eqz v6, :cond_1

    .line 1054
    invoke-virtual {v6}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v1

    int-to-float v1, v1

    goto :goto_1

    :cond_1
    move v1, p1

    :goto_1
    aput v1, v0, v2

    if-eqz v7, :cond_2

    .line 1055
    invoke-virtual {v7}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v1

    int-to-float v1, v1

    goto :goto_2

    :cond_2
    move v1, p1

    :goto_2
    aput v1, v0, v3

    if-eqz p0, :cond_3

    .line 1056
    invoke-virtual {p0}, Landroid/view/RoundedCorner;->getRadius()I

    move-result p0

    int-to-float p1, p0

    :cond_3
    aput p1, v0, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-object v0
.end method

.method private static initLoh(Ljava/lang/Object;)V
    .locals 4

    .line 201
    sget-boolean v0, Laurabuyfix/BuyOverlay;->lohInit:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 202
    sput-boolean v0, Laurabuyfix/BuyOverlay;->lohInit:Z

    .line 204
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "x"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->mX:Ljava/lang/reflect/Method;

    new-array v1, v2, [Ljava/lang/Object;

    .line 205
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    .line 207
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "t"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->mT:Ljava/lang/reflect/Method;

    new-array v1, v2, [Ljava/lang/Object;

    .line 208
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 210
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "j"

    .line 211
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fj:Ljava/lang/reflect/Field;

    const-string v0, "k"

    .line 212
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fk:Ljava/lang/reflect/Field;

    const-string v0, "l"

    .line 213
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fl:Ljava/lang/reflect/Field;

    const-string v0, "h"

    .line 214
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fh:Ljava/lang/reflect/Field;

    const-string v0, "i"

    .line 215
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fi:Ljava/lang/reflect/Field;

    const-string v0, "p"

    .line 216
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/BuyOverlay;->fp:Ljava/lang/reflect/Field;

    const-string v0, "m"

    .line 217
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Laurabuyfix/BuyOverlay;->fm:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p0, "BuyOverlay"

    const-string v0, "initLoh err"

    .line 220
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method private static isAuxActivity(Landroid/app/Activity;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 182
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "WebActivity"

    .line 183
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "OfficialLoginActivity"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :cond_2
    :goto_0
    return v0

    :catchall_0
    return v1
.end method

.method private static isDark(Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 3

    .line 249
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p0, v0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v2

    .line 251
    :goto_0
    :try_start_0
    sget-object v0, Laurabuyfix/BuyOverlay;->fp:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    .line 252
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_2

    const-string v0, "dark"

    .line 254
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const-string v0, "light"

    .line 255
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    return v2

    :catchall_0
    :cond_2
    return p0
.end method

.method private static isVisible()Z
    .locals 2

    .line 364
    sget-object v0, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    sget-object v1, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static lerp(FFF)F
    .locals 0

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static loadSettings(Landroid/content/Context;)V
    .locals 6

    .line 263
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    .line 264
    sget-object v1, Laurabuyfix/BuyOverlay;->fj:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Laurabuyfix/BuyOverlay;->getBool(Ljava/lang/reflect/Field;Ljava/lang/Object;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    .line 265
    sget-object v1, Laurabuyfix/BuyOverlay;->fk:Ljava/lang/reflect/Field;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v3}, Laurabuyfix/BuyOverlay;->getFloat(Ljava/lang/reflect/Field;Ljava/lang/Object;F)F

    move-result v1

    const v4, 0x3d4ccccd    # 0.05f

    cmpg-float v4, v1, v4

    if-gez v4, :cond_0

    move v1, v3

    .line 266
    :cond_0
    sput v1, Laurabuyfix/BuyOverlay;->speedVal:F

    .line 267
    sget-object v1, Laurabuyfix/BuyOverlay;->fl:Ljava/lang/reflect/Field;

    const v4, 0x3ea3d70a    # 0.32f

    invoke-static {v1, v0, v4}, Laurabuyfix/BuyOverlay;->getFloat(Ljava/lang/reflect/Field;Ljava/lang/Object;F)F

    move-result v1

    const/4 v4, 0x0

    const v5, 0x3f59999a    # 0.85f

    .line 268
    invoke-static {v1, v4, v5}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/BuyOverlay;->dimMax:F

    .line 269
    sget-object v1, Laurabuyfix/BuyOverlay;->fh:Ljava/lang/reflect/Field;

    invoke-static {v1, v0, v2}, Laurabuyfix/BuyOverlay;->getBool(Ljava/lang/reflect/Field;Ljava/lang/Object;Z)Z

    move-result v1

    sput-boolean v1, Laurabuyfix/BuyOverlay;->backAnimEnabled:Z

    .line 270
    sget-object v1, Laurabuyfix/BuyOverlay;->fi:Ljava/lang/reflect/Field;

    const v2, 0x3f666666    # 0.9f

    invoke-static {v1, v0, v2}, Laurabuyfix/BuyOverlay;->getFloat(Ljava/lang/reflect/Field;Ljava/lang/Object;F)F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    .line 271
    invoke-static {v1, v2, v3}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result v1

    sput v1, Laurabuyfix/BuyOverlay;->maxBackProgress:F

    .line 272
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->isDark(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_1
    const v0, -0x80809

    .line 273
    :goto_0
    sput v0, Laurabuyfix/BuyOverlay;->bgColor:I

    .line 274
    sput-boolean p0, Laurabuyfix/BuyOverlay;->lastDark:Z

    return-void
.end method

.method private static loadSettingsIfOverlayOpen()V
    .locals 1

    .line 797
    invoke-static {}, Laurabuyfix/BuyOverlay;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 798
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->loadSettings(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onMyPageComposed()V
    .locals 4

    .line 282
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/BuyOverlay;->lastComposeMs:J

    .line 283
    sget-boolean v0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 284
    sput-boolean v0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    .line 285
    sget-object v0, Laurabuyfix/BuyOverlay;->HANDLER:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/BuyOverlay$2;

    invoke-direct {v1}, Laurabuyfix/BuyOverlay$2;-><init>()V

    const-wide/16 v2, 0x79e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static onMyPageComposedInternalDelay()V
    .locals 4

    .line 300
    sget-boolean v0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 301
    sput-boolean v0, Laurabuyfix/BuyOverlay;->prewarmScheduled:Z

    .line 302
    sget-object v0, Laurabuyfix/BuyOverlay;->HANDLER:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/BuyOverlay$3;

    invoke-direct {v1}, Laurabuyfix/BuyOverlay$3;-><init>()V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static pollWebReady()V
    .locals 3

    .line 663
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    sget-boolean v1, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 664
    :cond_0
    sget v1, Laurabuyfix/BuyOverlay;->readyChecks:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Laurabuyfix/BuyOverlay;->readyChecks:I

    const/16 v2, 0xa0

    if-le v1, v2, :cond_1

    return-void

    :cond_1
    :try_start_0
    const-string v1, "(function(){return document.getElementById(\'rf\')?1:0;})()"

    .line 667
    new-instance v2, Laurabuyfix/BuyOverlay$6;

    invoke-direct {v2}, Laurabuyfix/BuyOverlay$6;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 683
    :catchall_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleReadyPoll()V

    :cond_2
    :goto_0
    return-void
.end method

.method private static prewarmNow()V
    .locals 4

    .line 317
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 319
    :cond_0
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->readLoh(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    .line 320
    invoke-static {v0, v1}, Laurabuyfix/BuyOverlay;->isDark(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result v1

    .line 322
    invoke-static {}, Laurabuyfix/BuyOverlay;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 323
    :cond_1
    invoke-static {v0, v1}, Laurabuyfix/BuyOverlay;->ensureViews(Landroid/app/Activity;Z)V

    .line 324
    sget-boolean v2, Laurabuyfix/BuyOverlay;->webStarted:Z

    if-nez v2, :cond_4

    .line 326
    invoke-static {v0}, Laurabuyfix/BuyOverlay;->getContentParent(Landroid/app/Activity;)Landroid/view/ViewGroup;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 327
    sget-object v3, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-eq v3, v2, :cond_2

    .line 328
    invoke-static {v2}, Laurabuyfix/BuyOverlay;->attachOverlayTo(Landroid/view/ViewGroup;)V

    .line 330
    :cond_2
    sget-object v2, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_3

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 331
    :cond_3
    invoke-static {v0, v1}, Laurabuyfix/BuyOverlay;->startLoadUrl(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 334
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "prewarm err "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BuyOverlay"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method

.method private static readLoh(Landroid/content/Context;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    .line 230
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 231
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->initLoh(Ljava/lang/Object;)V

    .line 232
    sget-object v1, Laurabuyfix/BuyOverlay;->mX:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    sget-object v2, Laurabuyfix/BuyOverlay;->mT:Ljava/lang/reflect/Method;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    .line 233
    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 234
    :cond_1
    sget-object v1, Laurabuyfix/BuyOverlay;->mT:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static readStatusBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 378
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 380
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 382
    :catchall_0
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private static registerBack(Landroid/app/Activity;)V
    .locals 4

    .line 831
    invoke-static {}, Laurabuyfix/BuyOverlay;->unregisterBack()V

    const/4 v0, 0x0

    .line 833
    :try_start_0
    new-instance v1, Laurabuyfix/BuyOverlay$BuyBackCallback;

    invoke-direct {v1, v0}, Laurabuyfix/BuyOverlay$BuyBackCallback;-><init>(Laurabuyfix/BuyOverlay$1;)V

    sput-object v1, Laurabuyfix/BuyOverlay;->backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

    .line 834
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    sput-object v1, Laurabuyfix/BuyOverlay;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 839
    sget-object v2, Laurabuyfix/BuyOverlay;->backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

    const/4 v3, 0x0

    invoke-interface {v1, v3, v2}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 840
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    sput-object p0, Laurabuyfix/BuyOverlay;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 842
    :catchall_0
    sput-object v0, Laurabuyfix/BuyOverlay;->backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

    .line 843
    sput-object v0, Laurabuyfix/BuyOverlay;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    :goto_0
    return-void
.end method

.method private static safeField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 225
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static scheduleFrame()V
    .locals 2

    .line 943
    sget-boolean v0, Laurabuyfix/BuyOverlay;->framePosted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 944
    sput-boolean v0, Laurabuyfix/BuyOverlay;->framePosted:Z

    const-wide/16 v0, 0x0

    .line 945
    sput-wide v0, Laurabuyfix/BuyOverlay;->lastFrameNanos:J

    .line 946
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Laurabuyfix/BuyOverlay;->frameCallback:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private static scheduleReadyPoll()V
    .locals 4

    .line 657
    sget-object v0, Laurabuyfix/BuyOverlay;->HANDLER:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/BuyOverlay$5;

    invoke-direct {v1}, Laurabuyfix/BuyOverlay$5;-><init>()V

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static show(Landroid/app/Activity;)V
    .locals 7

    .line 705
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->loadSettings(Landroid/content/Context;)V

    .line 706
    sget-boolean v0, Laurabuyfix/BuyOverlay;->lastDark:Z

    .line 707
    sget-boolean v1, Laurabuyfix/BuyOverlay;->webStarted:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    sget-boolean v1, Laurabuyfix/BuyOverlay;->webDarkLoaded:Z

    if-eq v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 708
    :goto_0
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->ensureViews(Landroid/app/Activity;Z)V

    .line 710
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->getContentParent(Landroid/app/Activity;)Landroid/view/ViewGroup;

    move-result-object v4

    if-nez v4, :cond_1

    return-void

    .line 714
    :cond_1
    sget-object v5, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-eq v5, v4, :cond_2

    .line 715
    invoke-static {v4}, Laurabuyfix/BuyOverlay;->attachOverlayTo(Landroid/view/ViewGroup;)V

    .line 717
    :cond_2
    sget-object v4, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 718
    sget-object v4, Laurabuyfix/BuyOverlay;->overlayRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 721
    sget-boolean v4, Laurabuyfix/BuyOverlay;->isClosing:Z

    .line 723
    sget-boolean v5, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    if-eqz v5, :cond_3

    .line 724
    invoke-static {}, Laurabuyfix/BuyOverlay;->captureSnapshot()V

    goto :goto_1

    .line 725
    :cond_3
    sget-boolean v5, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    if-nez v5, :cond_4

    sget-boolean v5, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v5, :cond_4

    sget-object v5, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-eqz v5, :cond_4

    sget-object v5, Laurabuyfix/BuyOverlay;->attachedParent:Landroid/view/ViewGroup;

    if-eqz v5, :cond_4

    .line 726
    invoke-static {}, Laurabuyfix/BuyOverlay;->captureSnapshot()V

    .line 728
    :cond_4
    :goto_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->useSnapshotForAnim()V

    .line 729
    sput-boolean v3, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 730
    sput-boolean v3, Laurabuyfix/BuyOverlay;->classicRunning:Z

    .line 731
    sput-boolean v3, Laurabuyfix/BuyOverlay;->tracking:Z

    .line 732
    sput-boolean v3, Laurabuyfix/BuyOverlay;->isClosing:Z

    const/4 v5, 0x0

    .line 733
    sput v5, Laurabuyfix/BuyOverlay;->curV:F

    .line 735
    invoke-static {p0}, Laurabuyfix/BuyOverlay;->registerBack(Landroid/app/Activity;)V

    .line 738
    sget-boolean v6, Laurabuyfix/BuyOverlay;->webStarted:Z

    if-eqz v6, :cond_6

    if-eqz v1, :cond_5

    goto :goto_2

    .line 741
    :cond_5
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    sget v0, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 742
    sget-boolean p0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-nez p0, :cond_7

    sget p0, Laurabuyfix/BuyOverlay;->readyChecks:I

    const/16 v0, 0x96

    if-le p0, v0, :cond_7

    .line 743
    sput v3, Laurabuyfix/BuyOverlay;->readyChecks:I

    .line 744
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleReadyPoll()V

    goto :goto_3

    .line 739
    :cond_6
    :goto_2
    invoke-static {p0, v0}, Laurabuyfix/BuyOverlay;->startLoadUrl(Landroid/app/Activity;Z)V

    :cond_7
    :goto_3
    if-eqz v4, :cond_8

    .line 749
    sget p0, Laurabuyfix/BuyOverlay;->curH:F

    const v0, 0x3a83126f    # 0.001f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_8

    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_8

    goto :goto_4

    :cond_8
    move p0, v5

    .line 750
    :goto_4
    sput p0, Laurabuyfix/BuyOverlay;->curH:F

    .line 751
    sput v5, Laurabuyfix/BuyOverlay;->curV:F

    .line 753
    sget-boolean v0, Laurabuyfix/BuyOverlay;->seamlessMode:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_9

    .line 754
    sput v1, Laurabuyfix/BuyOverlay;->targetH:F

    const p0, 0x3f70a3d7    # 0.94f

    .line 755
    sput p0, Laurabuyfix/BuyOverlay;->damping:F

    .line 756
    sget p0, Laurabuyfix/BuyOverlay;->speedVal:F

    const v0, 0x3dcccccd    # 0.1f

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v0, v1}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    const/high16 v0, 0x43aa0000    # 340.0f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    const/high16 p0, 0x42b40000    # 90.0f

    const/high16 v1, 0x44c80000    # 1600.0f

    .line 757
    invoke-static {v0, p0, v1}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/BuyOverlay;->stiffness:F

    .line 758
    sput-boolean v2, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 759
    sput-boolean v3, Laurabuyfix/BuyOverlay;->classicRunning:Z

    goto :goto_5

    .line 761
    :cond_9
    invoke-static {p0, v1, v3}, Laurabuyfix/BuyOverlay;->startClassicAnim(FFZ)V

    .line 763
    :goto_5
    invoke-static {}, Laurabuyfix/BuyOverlay;->applyFrame()V

    .line 764
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleFrame()V

    return-void
.end method

.method public static showDefault()Z
    .locals 4

    const/4 v0, 0x0

    .line 341
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyOverlay;->currentActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 342
    invoke-static {v1}, Laurabuyfix/BuyOverlay;->isAuxActivity(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 343
    :cond_0
    invoke-static {v1}, Laurabuyfix/BuyOverlay;->show(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0

    :catchall_0
    move-exception v1

    .line 346
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "showDefault err "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BuyOverlay"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static showLiveWebViewIfReady()V
    .locals 3

    .line 576
    invoke-static {}, Laurabuyfix/BuyOverlay;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Laurabuyfix/BuyOverlay;->isClosing:Z

    if-nez v0, :cond_4

    sget-boolean v0, Laurabuyfix/BuyOverlay;->tracking:Z

    if-nez v0, :cond_4

    sget v0, Laurabuyfix/BuyOverlay;->curH:F

    const v1, 0x3f7f9db2    # 0.9985f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4

    sget-boolean v0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    if-eqz v0, :cond_4

    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 577
    :cond_0
    sget-boolean v1, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    const/4 v2, 0x4

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz v0, :cond_1

    .line 578
    invoke-virtual {v0}, Laurabuyfix/BuyOverlay$SnapDrawView;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 579
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 580
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    return-void

    .line 584
    :cond_1
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    sget v1, Laurabuyfix/BuyOverlay;->bgColor:I

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 585
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 586
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 587
    sget-object v0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->bringToFront()V

    .line 588
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 589
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 590
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 591
    sget-object v0, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-static {v0, v1}, Laurabuyfix/BuyGlassNativeHeader;->syncPage(Landroid/widget/FrameLayout;Landroid/webkit/WebView;)V

    .line 593
    :cond_2
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Laurabuyfix/BuyOverlay$SnapDrawView;->setVisibility(I)V

    :cond_3
    const/4 v0, 0x1

    .line 594
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    :cond_4
    :goto_0
    return-void
.end method

.method private static smoothstep(FFF)F
    .locals 3

    cmpl-float v0, p1, p0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-nez v0, :cond_1

    cmpl-float p0, p2, p1

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    :cond_1
    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    .line 1039
    invoke-static {p2, v2, v1}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method private static startClassicAnim(FFZ)V
    .locals 1

    .line 930
    sput p0, Laurabuyfix/BuyOverlay;->classicFrom:F

    .line 931
    sput p1, Laurabuyfix/BuyOverlay;->classicTo:F

    const/4 p0, 0x0

    .line 932
    sput p0, Laurabuyfix/BuyOverlay;->classicElapsed:F

    .line 933
    sget p0, Laurabuyfix/BuyOverlay;->speedVal:F

    const p1, 0x3e99999a    # 0.3f

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p0, p1, v0}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    const/high16 p1, 0x43a00000    # 320.0f

    div-float/2addr p1, p0

    const/high16 p0, 0x430c0000    # 140.0f

    const/high16 v0, 0x442f0000    # 700.0f

    .line 934
    invoke-static {p1, p0, v0}, Laurabuyfix/BuyOverlay;->clamp(FFF)F

    move-result p0

    sput p0, Laurabuyfix/BuyOverlay;->classicDurMs:F

    const/4 p0, 0x1

    .line 935
    sput-boolean p0, Laurabuyfix/BuyOverlay;->classicRunning:Z

    const/4 p0, 0x0

    .line 936
    sput-boolean p0, Laurabuyfix/BuyOverlay;->springRunning:Z

    .line 937
    sput-boolean p2, Laurabuyfix/BuyOverlay;->isClosing:Z

    return-void
.end method

.method private static startLoadUrl(Landroid/app/Activity;Z)V
    .locals 1

    .line 641
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 642
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webStarted:Z

    .line 643
    sput-boolean p1, Laurabuyfix/BuyOverlay;->webDarkLoaded:Z

    const/4 v0, 0x0

    .line 644
    sput-boolean v0, Laurabuyfix/BuyOverlay;->h5Ready:Z

    .line 645
    sput v0, Laurabuyfix/BuyOverlay;->readyChecks:I

    const/4 v0, 0x0

    .line 646
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 647
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    if-eqz p1, :cond_1

    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_1
    const p1, -0x80809

    :goto_0
    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 649
    :try_start_0
    sget-object p0, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const-string p1, "https://y.qq.com/n/ryqq/profile"

    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const-string p0, "BuyOverlay"

    const-string p1, "loadUrl err"

    .line 651
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    :goto_1
    invoke-static {}, Laurabuyfix/BuyOverlay;->scheduleReadyPoll()V

    return-void
.end method

.method private static unregisterBack()V
    .locals 2

    .line 848
    sget-object v0, Laurabuyfix/BuyOverlay;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_0

    sget-object v1, Laurabuyfix/BuyOverlay;->backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

    if-eqz v1, :cond_0

    .line 849
    :try_start_0
    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 851
    sput-object v0, Laurabuyfix/BuyOverlay;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 852
    sput-object v0, Laurabuyfix/BuyOverlay;->backCallback:Laurabuyfix/BuyOverlay$BuyBackCallback;

    return-void
.end method

.method private static useSnapshotForAnim()V
    .locals 4

    const/4 v0, 0x0

    .line 599
    sput-boolean v0, Laurabuyfix/BuyOverlay;->webShownInFull:Z

    .line 600
    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const/4 v2, 0x4

    if-eqz v1, :cond_1

    .line 601
    invoke-virtual {v1}, Landroid/webkit/WebView;->getVisibility()I

    move-result v1

    if-eq v1, v2, :cond_0

    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 602
    :cond_0
    sget-object v1, Laurabuyfix/BuyOverlay;->webView:Landroid/webkit/WebView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 604
    :cond_1
    sget-object v1, Laurabuyfix/BuyOverlay;->nativeGlassBar:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 605
    :cond_2
    sget-object v1, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    if-eqz v1, :cond_5

    .line 606
    invoke-virtual {v1}, Laurabuyfix/BuyOverlay$SnapDrawView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v1, v0}, Laurabuyfix/BuyOverlay$SnapDrawView;->setVisibility(I)V

    .line 607
    :cond_3
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    sget-boolean v1, Laurabuyfix/BuyOverlay;->snapHasContent:Z

    if-eqz v1, :cond_4

    sget-object v1, Laurabuyfix/BuyOverlay;->snapBitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Laurabuyfix/BuyOverlay$SnapDrawView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 608
    sget-object v0, Laurabuyfix/BuyOverlay;->snapDraw:Laurabuyfix/BuyOverlay$SnapDrawView;

    invoke-virtual {v0}, Laurabuyfix/BuyOverlay$SnapDrawView;->bringToFront()V

    :cond_5
    return-void
.end method
