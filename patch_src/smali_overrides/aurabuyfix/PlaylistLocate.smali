.class public final Laurabuyfix/PlaylistLocate;
.super Ljava/lang/Object;
.source "PlaylistLocate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/PlaylistLocate$Anim;,
        Laurabuyfix/PlaylistLocate$OverlayView;,
        Laurabuyfix/PlaylistLocate$Ctx;
    }
.end annotation


# static fields
.field private static final BY_ROUTE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Laurabuyfix/PlaylistLocate$Ctx;",
            ">;"
        }
    .end annotation
.end field

.field private static final BY_STATE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Laurabuyfix/PlaylistLocate$Ctx;",
            ">;"
        }
    .end annotation
.end field

.field private static final C_ACCENT:I = -0xff8e1d

.field private static final C_HAIRLINE:I = 0x1f000000

.field private static final C_RING:I = -0x71716d

.field private static final C_SURFACE:I = -0x8000001

.field private static final DBG:Z = false

.field private static final DP_GAP:F = 12.0f

.field private static final DP_NAV_FIX:F = 0.0f

.field private static final DP_RIGHT:F = 16.0f

.field private static final DP_SIZE:F = 40.0f

.field private static final DP_STROKE:F = 1.5f

.field private static final FAR_SPEED_DP:F = 2200.0f

.field private static final FIELDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final FRAME:Landroid/view/Choreographer$FrameCallback;

.field private static final METHODS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final MS_FADE:I = 0x96

.field private static final MS_RING:I = 0x2a8

.field private static final NEAR_TAU:D = 0.07

.field private static final NS_SCROLL_MAX:J = 0x35a4e900L

.field private static final TAG:Ljava/lang/String; = "PlaylistLocate"

.field private static sAct:Landroid/app/Activity;

.field private static sActive:Laurabuyfix/PlaylistLocate$Ctx;

.field private static sAnim:Laurabuyfix/PlaylistLocate$Anim;

.field private static volatile sAw:Ljava/lang/Object;

.field private static sDensity:F

.field private static sFabAlpha:F

.field private static sFabCenterY:F

.field private static sFabFrom:F

.field private static sFabStartNs:J

.field private static sFabTo:F

.field private static sFramePosted:Z

.field private static sLoggedPagesOk:Z

.field private static volatile sPages:Ljava/lang/Object;

.field private static sPressed:Z

.field private static sRingAlpha:F

.field private static sRingBottom:F

.field private static sRingIndex:I

.field private static sRingInsetPx:F

.field private static sRingStartNs:J

.field private static sRingTop:F

.field private static sTargetIndex:I

.field private static sView:Laurabuyfix/PlaylistLocate$OverlayView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/PlaylistLocate;->BY_STATE:Ljava/util/Map;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/PlaylistLocate;->BY_ROUTE:Ljava/util/Map;

    const/high16 v0, 0x40400000    # 3.0f

    .line 79
    sput v0, Laurabuyfix/PlaylistLocate;->sDensity:F

    const/4 v0, -0x1

    .line 81
    sput v0, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    const/high16 v1, -0x3b860000    # -1000.0f

    .line 87
    sput v1, Laurabuyfix/PlaylistLocate;->sFabCenterY:F

    .line 89
    sput v0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 91
    sput v0, Laurabuyfix/PlaylistLocate;->sRingTop:F

    sput v0, Laurabuyfix/PlaylistLocate;->sRingBottom:F

    const/4 v0, 0x0

    .line 92
    sput v0, Laurabuyfix/PlaylistLocate;->sRingInsetPx:F

    .line 156
    new-instance v0, Laurabuyfix/PlaylistLocate$1;

    invoke-direct {v0}, Laurabuyfix/PlaylistLocate$1;-><init>()V

    sput-object v0, Laurabuyfix/PlaylistLocate;->FRAME:Landroid/view/Choreographer$FrameCallback;

    .line 537
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/PlaylistLocate;->FIELDS:Ljava/util/Map;

    .line 538
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/PlaylistLocate;->METHODS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .locals 1

    .line 31
    invoke-static {}, Laurabuyfix/PlaylistLocate;->topActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()Laurabuyfix/PlaylistLocate$OverlayView;
    .locals 1

    .line 31
    sget-object v0, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    return-object v0
.end method

.method static synthetic access$1000()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sRingInsetPx:F

    return v0
.end method

.method static synthetic access$1100()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    return v0
.end method

.method static synthetic access$1200()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sFabCenterY:F

    return v0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .line 31
    sget-boolean v0, Laurabuyfix/PlaylistLocate;->sPressed:Z

    return v0
.end method

.method static synthetic access$1302(Z)Z
    .locals 0

    .line 31
    sput-boolean p0, Laurabuyfix/PlaylistLocate;->sPressed:Z

    return p0
.end method

.method static synthetic access$1402(Laurabuyfix/PlaylistLocate$Anim;)Laurabuyfix/PlaylistLocate$Anim;
    .locals 0

    .line 31
    sput-object p0, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    return-object p0
.end method

.method static synthetic access$1500()V
    .locals 0

    .line 31
    invoke-static {}, Laurabuyfix/PlaylistLocate;->triggerLocate()V

    return-void
.end method

.method static synthetic access$200()V
    .locals 0

    .line 31
    invoke-static {}, Laurabuyfix/PlaylistLocate;->detachView()V

    return-void
.end method

.method static synthetic access$300()Landroid/app/Activity;
    .locals 1

    .line 31
    sget-object v0, Laurabuyfix/PlaylistLocate;->sAct:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$400(Landroid/app/Activity;)V
    .locals 0

    .line 31
    invoke-static {p0}, Laurabuyfix/PlaylistLocate;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$500(J)V
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->tick(J)V

    return-void
.end method

.method static synthetic access$600()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sDensity:F

    return v0
.end method

.method static synthetic access$700()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    return v0
.end method

.method static synthetic access$800()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sRingBottom:F

    return v0
.end method

.method static synthetic access$900()F
    .locals 1

    .line 31
    sget v0, Laurabuyfix/PlaylistLocate;->sRingTop:F

    return v0
.end method

.method private static activeCtx()Laurabuyfix/PlaylistLocate$Ctx;
    .locals 3

    .line 299
    sget-object v0, Laurabuyfix/PlaylistLocate;->sPages:Ljava/lang/Object;

    .line 300
    instance-of v1, v0, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 301
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 302
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v2

    .line 304
    :cond_1
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    instance-of v1, v0, Ljava/lang/String;

    if-nez v1, :cond_2

    return-object v2

    .line 306
    :cond_2
    check-cast v0, Ljava/lang/String;

    .line 307
    const-string v1, "collection:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    return-object v2

    .line 308
    :cond_3
    sget-object v1, Laurabuyfix/PlaylistLocate;->BY_ROUTE:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/PlaylistLocate$Ctx;

    if-eqz v0, :cond_5

    .line 309
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$Ctx;->bj:Ljava/lang/Object;

    if-eqz v1, :cond_5

    iget-object v1, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    return-object v0

    :catchall_0
    :cond_5
    :goto_0
    return-object v2
.end method

.method private static attach(Landroid/app/Activity;)V
    .locals 4

    .line 183
    invoke-static {}, Laurabuyfix/PlaylistLocate;->detachView()V

    const v0, 0x1020002

    .line 185
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    sput v1, Laurabuyfix/PlaylistLocate;->sDensity:F

    .line 188
    new-instance v1, Laurabuyfix/PlaylistLocate$OverlayView;

    invoke-direct {v1, p0}, Laurabuyfix/PlaylistLocate$OverlayView;-><init>(Landroid/app/Activity;)V

    .line 189
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    sput-object p0, Laurabuyfix/PlaylistLocate;->sAct:Landroid/app/Activity;

    sput-object v1, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    .line 192
    invoke-static {}, Laurabuyfix/PlaylistLocate;->ensureFrame()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 193
    const-string v0, "PlaylistLocate"

    const-string v1, "attach"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 594
    :try_start_0
    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {p0, p1, v0}, Laurabuyfix/PlaylistLocate;->methodOf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 595
    :cond_0
    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v1
.end method

.method private static detachView()V
    .locals 2

    .line 198
    :try_start_0
    sget-object v0, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Laurabuyfix/PlaylistLocate$OverlayView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 199
    sget-object v0, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    invoke-virtual {v0}, Laurabuyfix/PlaylistLocate$OverlayView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 202
    sput-object v0, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    sput-object v0, Laurabuyfix/PlaylistLocate;->sAct:Landroid/app/Activity;

    const/4 v1, 0x0

    .line 203
    sput-boolean v1, Laurabuyfix/PlaylistLocate;->sPressed:Z

    sput-object v0, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    const/4 v0, -0x1

    sput v0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    const/4 v0, 0x0

    sput v0, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    .line 204
    sput v0, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    sput v0, Laurabuyfix/PlaylistLocate;->sFabTo:F

    return-void
.end method

.method private static dispatchDelta(Ljava/lang/Object;F)F
    .locals 3

    const/4 v0, 0x0

    .line 390
    :try_start_0
    const-string v1, "e"

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-static {p0, v1, v2}, Laurabuyfix/PlaylistLocate;->methodOf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 392
    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 393
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return v0
.end method

.method private static ensureFrame()V
    .locals 3

    .line 172
    sget-boolean v0, Laurabuyfix/PlaylistLocate;->sFramePosted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 174
    :try_start_0
    sput-boolean v0, Laurabuyfix/PlaylistLocate;->sFramePosted:Z

    .line 175
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Laurabuyfix/PlaylistLocate;->FRAME:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    .line 177
    sput-boolean v1, Laurabuyfix/PlaylistLocate;->sFramePosted:Z

    .line 178
    const-string v1, "PlaylistLocate"

    const-string v2, "ensureFrame"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static fadeFab(ZJ)Z
    .locals 7

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    .line 401
    :goto_0
    sget v2, Laurabuyfix/PlaylistLocate;->sFabTo:F

    cmpl-float v3, v2, p0

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 402
    sget v0, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    sput v0, Laurabuyfix/PlaylistLocate;->sFabFrom:F

    sput p0, Laurabuyfix/PlaylistLocate;->sFabTo:F

    sput-wide p1, Laurabuyfix/PlaylistLocate;->sFabStartNs:J

    return v4

    .line 405
    :cond_1
    sget p0, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    cmpl-float p0, p0, v2

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return p0

    .line 406
    :cond_2
    sget-wide v5, Laurabuyfix/PlaylistLocate;->sFabStartNs:J

    sub-long/2addr p1, v5

    long-to-float p0, p1

    const p1, 0x4d0f0d18    # 1.5E8f

    div-float/2addr p0, p1

    cmpl-float p1, p0, v0

    if-ltz p1, :cond_3

    .line 407
    sput v2, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    return v4

    :cond_3
    cmpg-float p1, p0, v1

    if-gez p1, :cond_4

    goto :goto_1

    :cond_4
    move v1, p0

    .line 409
    :goto_1
    sget p0, Laurabuyfix/PlaylistLocate;->sFabFrom:F

    sub-float/2addr v2, p0

    mul-float/2addr v2, v1

    add-float/2addr p0, v2

    sput p0, Laurabuyfix/PlaylistLocate;->sFabAlpha:F

    return v4
.end method

.method private static fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 542
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 543
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x23

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 544
    sget-object v2, Laurabuyfix/PlaylistLocate;->FIELDS:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    :goto_0
    if-eqz p0, :cond_2

    .line 547
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sget-object v3, Laurabuyfix/PlaylistLocate;->FIELDS:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 546
    :catchall_0
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static findItem(Ljava/util/List;I)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 473
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 474
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 475
    const-string v3, "a"

    invoke-static {v2, v3}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    if-ne v3, p1, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static findLj6(Ljava/lang/Object;ILjava/util/IdentityHashMap;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const/4 v1, 0x2

    if-gt p1, v1, :cond_7

    .line 512
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p0, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 513
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 514
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "lj6"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object p0

    .line 515
    :cond_1
    instance-of v3, p0, Ljava/lang/String;

    if-nez v3, :cond_7

    instance-of v3, p0, Ljava/lang/Number;

    if-nez v3, :cond_7

    instance-of v3, p0, Ljava/lang/Boolean;

    if-nez v3, :cond_7

    instance-of v3, p0, Ljava/util/List;

    if-eqz v3, :cond_2

    goto :goto_2

    .line 516
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 517
    const-string v5, "java."

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "android."

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "androidx."

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "kotlin."

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 519
    :cond_3
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    .line 520
    :goto_0
    array-length v5, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v3, v5, :cond_7

    .line 522
    :try_start_1
    aget-object v5, v2, v3

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 523
    aget-object v5, v2, v3

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_1

    .line 525
    :cond_4
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    return-object v5

    :cond_5
    if-ge p1, v1, :cond_6

    add-int/lit8 v6, p1, 0x1

    .line 527
    invoke-static {v5, v6, p2}, Laurabuyfix/PlaylistLocate;->findLj6(Ljava/lang/Object;ILjava/util/IdentityHashMap;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_6

    return-object v5

    :catchall_0
    :cond_6
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_1
    :cond_7
    :goto_2
    return-object v0
.end method

.method private static findPages(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 492
    const-string v0, "k"

    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "l"

    invoke-static {p0, v1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "p"

    invoke-static {p0, v2}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 494
    aget-object v3, v0, v2

    new-instance v4, Ljava/util/IdentityHashMap;

    invoke-direct {v4}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v3, v1, v4}, Laurabuyfix/PlaylistLocate;->findLj6(Ljava/lang/Object;ILjava/util/IdentityHashMap;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 498
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 499
    new-instance v2, Ljava/util/IdentityHashMap;

    invoke-direct {v2}, Ljava/util/IdentityHashMap;-><init>()V

    move v3, v1

    .line 500
    :goto_1
    array-length v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v3, v4, :cond_3

    .line 502
    :try_start_1
    aget-object v4, v0, v3

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 503
    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v1, v2}, Laurabuyfix/PlaylistLocate;->findLj6(Ljava/lang/Object;ILjava/util/IdentityHashMap;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_2

    return-object v4

    :catchall_0
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_1
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 554
    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 556
    :cond_0
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static floatFld(Ljava/lang/Object;Ljava/lang/String;)F
    .locals 0

    .line 563
    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 564
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static indexOfSong(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;Ljava/lang/String;)I
    .locals 5

    const/4 v0, -0x1

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_1

    .line 443
    :cond_0
    iget-object v1, p0, Laurabuyfix/PlaylistLocate$Ctx;->tracksRef:Ljava/lang/Object;

    if-eq v1, p1, :cond_3

    .line 444
    new-instance v1, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    const/4 v2, 0x0

    .line 445
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 446
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/PlaylistLocate;->songKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 447
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 449
    :cond_2
    iput-object p1, p0, Laurabuyfix/PlaylistLocate$Ctx;->tracksRef:Ljava/lang/Object;

    iput-object v1, p0, Laurabuyfix/PlaylistLocate$Ctx;->trackIndex:Ljava/util/HashMap;

    .line 451
    :cond_3
    iget-object p0, p0, Laurabuyfix/PlaylistLocate$Ctx;->trackIndex:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_4

    goto :goto_1

    .line 452
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_5
    :goto_1
    return v0
.end method

.method private static intFld(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 559
    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 560
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static varargs methodOf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 573
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 574
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x23

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    .line 575
    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_1

    aget-object v3, p2, v2

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v2, 0x29

    .line 576
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 577
    sget-object v2, Laurabuyfix/PlaylistLocate;->METHODS:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    const/4 v3, 0x1

    .line 580
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 581
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 582
    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    :catchall_0
    :goto_1
    if-eqz p0, :cond_3

    .line 586
    :try_start_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sget-object v4, Laurabuyfix/PlaylistLocate;->METHODS:Ljava/util/Map;

    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v2

    .line 585
    :catchall_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method public static onContent(Ljava/lang/Object;)V
    .locals 7

    .line 130
    const-string v0, "PlaylistLocate"

    .line 0
    const-string v1, "new ctx route="

    if-nez p0, :cond_0

    return-void

    .line 131
    :cond_0
    :try_start_0
    const-string v2, "r"

    invoke-static {p0, v2}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    .line 133
    :cond_1
    sget-object v3, Laurabuyfix/PlaylistLocate;->BY_STATE:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laurabuyfix/PlaylistLocate$Ctx;

    if-nez v4, :cond_4

    .line 135
    new-instance v4, Laurabuyfix/PlaylistLocate$Ctx;

    invoke-direct {v4}, Laurabuyfix/PlaylistLocate$Ctx;-><init>()V

    .line 136
    iput-object v2, v4, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    .line 137
    sget-object v5, Laurabuyfix/PlaylistLocate;->sAw:Ljava/lang/Object;

    .line 138
    iput-object v5, v4, Laurabuyfix/PlaylistLocate$Ctx;->aw:Ljava/lang/Object;

    if-eqz v5, :cond_2

    .line 140
    const-string v6, "n"

    invoke-static {v5, v6}, Laurabuyfix/PlaylistLocate;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Laurabuyfix/PlaylistLocate$Ctx;->route:Ljava/lang/String;

    .line 141
    const-string v6, "U"

    invoke-static {v5, v6}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v4, Laurabuyfix/PlaylistLocate$Ctx;->searchQ:Ljava/lang/Object;

    .line 142
    const-string v6, "V"

    invoke-static {v5, v6}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v4, Laurabuyfix/PlaylistLocate$Ctx;->searchExp:Ljava/lang/Object;

    .line 144
    :cond_2
    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    iget-object v2, v4, Laurabuyfix/PlaylistLocate$Ctx;->route:Ljava/lang/String;

    if-eqz v2, :cond_3

    sget-object v2, Laurabuyfix/PlaylistLocate;->BY_ROUTE:Ljava/util/Map;

    iget-object v3, v4, Laurabuyfix/PlaylistLocate$Ctx;->route:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v4, Laurabuyfix/PlaylistLocate$Ctx;->route:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_4
    iput-object p0, v4, Laurabuyfix/PlaylistLocate$Ctx;->bj:Ljava/lang/Object;

    .line 149
    const-string v1, "B"

    invoke-static {p0, v1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v4, Laurabuyfix/PlaylistLocate$Ctx;->model:Ljava/lang/Object;

    .line 150
    const-string v1, "s"

    invoke-static {p0, v1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v4, Laurabuyfix/PlaylistLocate$Ctx;->padding:Ljava/lang/Object;

    .line 151
    invoke-static {}, Laurabuyfix/PlaylistLocate;->ensureFrame()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 152
    const-string v1, "onContent"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static onHost(Ljava/lang/Object;)V
    .locals 3

    .line 100
    const-string v0, "PlaylistLocate"

    .line 0
    const-string v1, "pages ok, route="

    if-nez p0, :cond_0

    return-void

    .line 101
    :cond_0
    :try_start_0
    sput-object p0, Laurabuyfix/PlaylistLocate;->sAw:Ljava/lang/Object;

    .line 102
    sget-object v2, Laurabuyfix/PlaylistLocate;->sPages:Ljava/lang/Object;

    if-nez v2, :cond_1

    invoke-static {p0}, Laurabuyfix/PlaylistLocate;->findPages(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/PlaylistLocate;->sPages:Ljava/lang/Object;

    .line 103
    :cond_1
    sget-object v2, Laurabuyfix/PlaylistLocate;->sPages:Ljava/lang/Object;

    if-eqz v2, :cond_2

    sget-boolean v2, Laurabuyfix/PlaylistLocate;->sLoggedPagesOk:Z

    if-nez v2, :cond_2

    const/4 v2, 0x1

    .line 104
    sput-boolean v2, Laurabuyfix/PlaylistLocate;->sLoggedPagesOk:Z

    .line 105
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "n"

    invoke-static {p0, v1}, Laurabuyfix/PlaylistLocate;->strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :cond_2
    invoke-static {}, Laurabuyfix/PlaylistLocate;->ensureFrame()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 110
    const-string v1, "onHost"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static resolveBase(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;Ljava/util/List;)I
    .locals 6

    const/high16 v0, -0x80000000

    const/4 v1, 0x0

    move v2, v0

    .line 457
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 458
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 459
    const-string v4, "j"

    invoke-static {v3, v4}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 460
    instance-of v5, v4, Ljava/lang/String;

    if-nez v5, :cond_0

    goto :goto_1

    .line 461
    :cond_0
    check-cast v4, Ljava/lang/String;

    .line 462
    const-string v5, "a"

    invoke-static {v3, v5}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 463
    const-string v5, "cloud_song_paging"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    sub-int v2, v3, v2

    .line 464
    :cond_1
    const-string v5, "rank-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 465
    :cond_2
    invoke-static {p0, p2, v4}, Laurabuyfix/PlaylistLocate;->indexOfSong(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_3

    sub-int/2addr v3, v4

    return v3

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-ne v2, v0, :cond_5

    const/4 v2, -0x1

    :cond_5
    return v2
.end method

.method private static searchActive(Laurabuyfix/PlaylistLocate$Ctx;)Z
    .locals 2

    .line 314
    iget-object v0, p0, Laurabuyfix/PlaylistLocate$Ctx;->searchExp:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/PlaylistLocate;->stateVal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 315
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 316
    :cond_0
    iget-object p0, p0, Laurabuyfix/PlaylistLocate$Ctx;->searchQ:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/PlaylistLocate;->stateVal(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 317
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static selectionOn(Laurabuyfix/PlaylistLocate$Ctx;)Z
    .locals 1

    .line 321
    iget-object p0, p0, Laurabuyfix/PlaylistLocate$Ctx;->bj:Ljava/lang/Object;

    const-string v0, "i"

    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 322
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static setPages(Ljava/lang/Object;)V
    .locals 3

    .line 116
    const-string v0, "PlaylistLocate"

    .line 0
    const-string v1, "pages ok via setPages size="

    .line 116
    :try_start_0
    instance-of v2, p0, Ljava/util/List;

    if-eqz v2, :cond_1

    .line 117
    sput-object p0, Laurabuyfix/PlaylistLocate;->sPages:Ljava/lang/Object;

    .line 118
    sget-boolean v2, Laurabuyfix/PlaylistLocate;->sLoggedPagesOk:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 119
    sput-boolean v2, Laurabuyfix/PlaylistLocate;->sLoggedPagesOk:Z

    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :cond_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->ensureFrame()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 124
    const-string v1, "setPages"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private static sizeOf(Ljava/lang/Object;)I
    .locals 1

    .line 481
    const-string v0, "b"

    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 482
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static snapTo(Ljava/lang/Object;IIII)V
    .locals 2

    if-ltz p2, :cond_0

    sub-int/2addr p2, p3

    neg-int p2, p2

    goto :goto_0

    :cond_0
    sub-int/2addr p4, p3

    .line 382
    :try_start_0
    div-int/lit8 p4, p4, 0x2

    add-int/lit8 p4, p4, -0x28

    neg-int p2, p4

    .line 383
    :goto_0
    const-string p3, "m"

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {p4, v0, v1}, [Ljava/lang/Class;

    move-result-object p4

    invoke-static {p0, p3, p4}, Laurabuyfix/PlaylistLocate;->methodOf(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 384
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p1, p2, p4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 385
    const-string p1, "PlaylistLocate"

    const-string p2, "snap"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method

.method private static songKey(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 486
    const-string v0, "g"

    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 487
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static startRing(IJ)V
    .locals 0

    .line 415
    sput p0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    sput-wide p1, Laurabuyfix/PlaylistLocate;->sRingStartNs:J

    const/4 p0, 0x0

    sput p0, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Laurabuyfix/PlaylistLocate;->sRingTop:F

    sput p0, Laurabuyfix/PlaylistLocate;->sRingBottom:F

    .line 416
    sget-object p0, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    :cond_0
    return-void
.end method

.method private static stateVal(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 601
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 602
    :catchall_0
    const-string v0, "getValue"

    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static stepScroll(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;IIJ)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-wide/from16 v4, p4

    .line 337
    sget-object v6, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    .line 338
    iget-wide v7, v6, Laurabuyfix/PlaylistLocate$Anim;->startNs:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_0

    iput-wide v4, v6, Laurabuyfix/PlaylistLocate$Anim;->startNs:J

    iput-wide v4, v6, Laurabuyfix/PlaylistLocate$Anim;->lastNs:J

    .line 339
    :cond_0
    iget-wide v7, v6, Laurabuyfix/PlaylistLocate$Anim;->lastNs:J

    sub-long v7, v4, v7

    .line 340
    iput-wide v4, v6, Laurabuyfix/PlaylistLocate$Anim;->lastNs:J

    cmp-long v9, v7, v9

    if-gtz v9, :cond_1

    const-wide/32 v7, 0xf42400

    :cond_1
    long-to-double v7, v7

    const-wide v9, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v7, v9

    .line 344
    iget v9, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    invoke-static {v1, v9}, Laurabuyfix/PlaylistLocate;->findItem(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    const v10, 0x3c23d70a    # 0.01f

    const/high16 v11, 0x3f000000    # 0.5f

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v9, :cond_5

    .line 346
    const-string v1, "n"

    invoke-static {v9, v1}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    .line 347
    invoke-static {v9}, Laurabuyfix/PlaylistLocate;->sizeOf(Ljava/lang/Object;)I

    move-result v9

    add-int v15, v2, v3

    .line 348
    div-int/lit8 v15, v15, 0x2

    .line 349
    div-int/lit8 v9, v9, 0x2

    sub-int/2addr v15, v9

    sub-int/2addr v1, v15

    .line 351
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-gt v9, v14, :cond_2

    return v14

    :cond_2
    neg-double v7, v7

    const-wide v16, 0x3fb1eb851eb851ecL    # 0.07

    div-double v7, v7, v16

    .line 352
    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    sub-double v16, v16, v7

    int-to-double v7, v1

    mul-double v7, v7, v16

    double-to-float v7, v7

    .line 354
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v11

    if-gez v8, :cond_3

    int-to-float v7, v1

    .line 355
    :cond_3
    iget-object v1, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    invoke-static {v1, v7}, Laurabuyfix/PlaylistLocate;->dispatchDelta(Ljava/lang/Object;F)F

    move-result v1

    .line 356
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v10

    if-gez v1, :cond_4

    .line 357
    iget-object v0, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    iget v1, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    invoke-static {v0, v1, v15, v2, v3}, Laurabuyfix/PlaylistLocate;->snapTo(Ljava/lang/Object;IIII)V

    return v14

    :cond_4
    move v1, v14

    goto :goto_4

    .line 361
    :cond_5
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v9

    const-string v15, "a"

    if-eqz v9, :cond_6

    move v9, v13

    goto :goto_0

    :cond_6
    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v15}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v9

    .line 362
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_7

    move v1, v13

    goto :goto_1

    :cond_7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v16

    add-int/lit8 v13, v16, -0x1

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v15}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    .line 363
    :goto_1
    iget v13, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    if-le v13, v1, :cond_9

    :cond_8
    move v1, v14

    goto :goto_2

    :cond_9
    iget v1, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    if-ge v1, v9, :cond_8

    move v1, v12

    :goto_2
    int-to-float v1, v1

    const v9, 0x45098000    # 2200.0f

    mul-float/2addr v9, v1

    .line 364
    sget v13, Laurabuyfix/PlaylistLocate;->sDensity:F

    mul-float/2addr v9, v13

    float-to-double v14, v9

    mul-double/2addr v14, v7

    double-to-float v7, v14

    .line 365
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v11

    if-gez v8, :cond_a

    goto :goto_3

    :cond_a
    move v1, v7

    .line 366
    :goto_3
    iget-object v7, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    invoke-static {v7, v1}, Laurabuyfix/PlaylistLocate;->dispatchDelta(Ljava/lang/Object;F)F

    move-result v1

    .line 367
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v10

    if-gez v1, :cond_b

    .line 368
    iget-object v0, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    iget v1, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    invoke-static {v0, v1, v12, v2, v3}, Laurabuyfix/PlaylistLocate;->snapTo(Ljava/lang/Object;IIII)V

    const/4 v1, 0x1

    return v1

    :cond_b
    const/4 v1, 0x1

    .line 372
    :goto_4
    iget-wide v7, v6, Laurabuyfix/PlaylistLocate$Anim;->startNs:J

    sub-long/2addr v4, v7

    const-wide/32 v7, 0x35a4e900

    cmp-long v4, v4, v7

    if-lez v4, :cond_c

    .line 373
    iget-object v0, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    iget v4, v6, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    invoke-static {v0, v4, v12, v2, v3}, Laurabuyfix/PlaylistLocate;->snapTo(Ljava/lang/Object;IIII)V

    return v1

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private static strFld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 567
    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 568
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static tick(J)V
    .locals 17

    move-wide/from16 v6, p0

    .line 209
    sget-object v8, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    if-nez v8, :cond_0

    return-void

    .line 212
    :cond_0
    invoke-static {}, Laurabuyfix/PlaylistLocate;->activeCtx()Laurabuyfix/PlaylistLocate$Ctx;

    move-result-object v9

    .line 213
    sput-object v9, Laurabuyfix/PlaylistLocate;->sActive:Laurabuyfix/PlaylistLocate$Ctx;

    const/4 v10, 0x0

    const/4 v0, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-nez v9, :cond_3

    .line 216
    sput-object v12, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    sput v0, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    .line 217
    sget v1, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    if-ltz v1, :cond_1

    sput v0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    sput v10, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    const/4 v11, 0x1

    goto :goto_0

    :cond_1
    move v11, v13

    .line 218
    :goto_0
    invoke-static {v13, v6, v7}, Laurabuyfix/PlaylistLocate;->fadeFab(ZJ)Z

    move-result v0

    or-int/2addr v0, v11

    if-eqz v0, :cond_2

    .line 219
    invoke-virtual {v8}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    :cond_2
    return-void

    .line 224
    :cond_3
    invoke-static {v9}, Laurabuyfix/PlaylistLocate;->searchActive(Laurabuyfix/PlaylistLocate$Ctx;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v9}, Laurabuyfix/PlaylistLocate;->selectionOn(Laurabuyfix/PlaylistLocate$Ctx;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    move v1, v13

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v1, 0x1

    :goto_2
    if-eqz v1, :cond_6

    move-object v2, v12

    goto :goto_3

    .line 225
    :cond_6
    iget-object v2, v9, Laurabuyfix/PlaylistLocate$Ctx;->model:Ljava/lang/Object;

    const-string v3, "g1"

    invoke-static {v2, v3}, Laurabuyfix/PlaylistLocate;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    :goto_3
    if-eqz v2, :cond_8

    .line 229
    invoke-static {v9}, Laurabuyfix/PlaylistLocate;->tracksOf(Laurabuyfix/PlaylistLocate$Ctx;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 230
    invoke-static {v2}, Laurabuyfix/PlaylistLocate;->songKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v3, v2}, Laurabuyfix/PlaylistLocate;->indexOfSong(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;Ljava/lang/String;)I

    move-result v2

    goto :goto_4

    :cond_7
    move v2, v0

    goto :goto_4

    :cond_8
    move v2, v0

    move-object v3, v12

    :goto_4
    if-nez v1, :cond_16

    if-gez v2, :cond_9

    goto/16 :goto_a

    .line 240
    :cond_9
    iget-object v0, v9, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    const-string v1, "j"

    invoke-static {v0, v1}, Laurabuyfix/PlaylistLocate;->callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 241
    const-string v14, "n"

    if-eqz v0, :cond_a

    invoke-static {v0, v14}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    move-object v15, v1

    goto :goto_5

    :cond_a
    move-object v15, v12

    :goto_5
    if-nez v15, :cond_c

    .line 242
    invoke-static {v13, v6, v7}, Laurabuyfix/PlaylistLocate;->fadeFab(ZJ)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v8}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    :cond_b
    return-void

    .line 244
    :cond_c
    const-string v1, "o"

    invoke-static {v0, v1}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    .line 245
    const-string v1, "p"

    invoke-static {v0, v1}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    .line 246
    invoke-static {v9, v15, v3}, Laurabuyfix/PlaylistLocate;->resolveBase(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;Ljava/util/List;)I

    move-result v0

    if-gez v0, :cond_d

    const/4 v0, 0x1

    :cond_d
    add-int/2addr v0, v2

    if-gez v0, :cond_e

    move v3, v13

    goto :goto_6

    :cond_e
    move v3, v0

    .line 250
    :goto_6
    sput v3, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    .line 253
    sget-object v0, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    if-eqz v0, :cond_10

    .line 254
    iget-object v0, v0, Laurabuyfix/PlaylistLocate$Anim;->fh3:Ljava/lang/Object;

    iget-object v1, v9, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    if-eq v0, v1, :cond_f

    .line 255
    sput-object v12, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    goto :goto_7

    :cond_f
    move-object v0, v9

    move-object v1, v15

    move v2, v4

    move v10, v3

    move v3, v5

    move v11, v4

    move/from16 v16, v5

    move-wide/from16 v4, p0

    .line 256
    invoke-static/range {v0 .. v5}, Laurabuyfix/PlaylistLocate;->stepScroll(Laurabuyfix/PlaylistLocate$Ctx;Ljava/util/List;IIJ)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 257
    sput-object v12, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    .line 258
    invoke-static {v13, v6, v7}, Laurabuyfix/PlaylistLocate;->fadeFab(ZJ)Z

    .line 259
    invoke-static {v10, v6, v7}, Laurabuyfix/PlaylistLocate;->startRing(IJ)V

    goto :goto_8

    :cond_10
    :goto_7
    move v10, v3

    move v11, v4

    move/from16 v16, v5

    .line 264
    :cond_11
    :goto_8
    sget-object v0, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    if-nez v0, :cond_13

    .line 265
    invoke-static {v15, v10}, Laurabuyfix/PlaylistLocate;->findItem(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 268
    invoke-static {v0, v14}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    .line 269
    invoke-static {v0}, Laurabuyfix/PlaylistLocate;->sizeOf(Ljava/lang/Object;)I

    move-result v0

    if-lt v1, v11, :cond_12

    add-int/2addr v1, v0

    move/from16 v0, v16

    if-gt v1, v0, :cond_12

    const/4 v13, 0x1

    :cond_12
    const/4 v1, 0x1

    xor-int/lit8 v0, v13, 0x1

    .line 272
    invoke-static {v0, v6, v7}, Laurabuyfix/PlaylistLocate;->fadeFab(ZJ)Z

    move-result v13

    .line 276
    :cond_13
    invoke-static {v15, v6, v7}, Laurabuyfix/PlaylistLocate;->updateRing(Ljava/util/List;J)Z

    move-result v0

    or-int/2addr v0, v13

    .line 279
    iget-object v1, v9, Laurabuyfix/PlaylistLocate$Ctx;->padding:Ljava/lang/Object;

    if-eqz v1, :cond_14

    iget-object v1, v9, Laurabuyfix/PlaylistLocate$Ctx;->padding:Ljava/lang/Object;

    const-string v2, "d"

    invoke-static {v1, v2}, Laurabuyfix/PlaylistLocate;->floatFld(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    goto :goto_9

    :cond_14
    const/4 v1, 0x0

    .line 280
    :goto_9
    invoke-virtual {v8}, Laurabuyfix/PlaylistLocate$OverlayView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41400000    # 12.0f

    add-float/2addr v1, v3

    const/4 v3, 0x0

    add-float/2addr v1, v3

    sget v3, Laurabuyfix/PlaylistLocate;->sDensity:F

    mul-float/2addr v1, v3

    sub-float/2addr v2, v1

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v3, v1

    sub-float/2addr v2, v3

    sput v2, Laurabuyfix/PlaylistLocate;->sFabCenterY:F

    if-eqz v0, :cond_15

    .line 282
    invoke-virtual {v8}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    :cond_15
    return-void

    :cond_16
    :goto_a
    const/4 v1, 0x1

    .line 233
    sput-object v12, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    sput v0, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    .line 234
    sget v2, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    if-ltz v2, :cond_17

    sput v0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    const/4 v0, 0x0

    sput v0, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    move v11, v1

    goto :goto_b

    :cond_17
    move v11, v13

    .line 235
    :goto_b
    invoke-static {v13, v6, v7}, Laurabuyfix/PlaylistLocate;->fadeFab(ZJ)Z

    move-result v0

    or-int/2addr v0, v11

    if-eqz v0, :cond_18

    .line 236
    invoke-virtual {v8}, Laurabuyfix/PlaylistLocate$OverlayView;->invalidate()V

    :cond_18
    return-void
.end method

.method private static topActivity()Landroid/app/Activity;
    .locals 3

    const/4 v0, 0x0

    .line 608
    :try_start_0
    const-string v1, "aurabuyfix.HubEnv"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 609
    const-string v2, "topActivity"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 610
    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private static tracksOf(Laurabuyfix/PlaylistLocate$Ctx;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Laurabuyfix/PlaylistLocate$Ctx;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 287
    iget-object v0, p0, Laurabuyfix/PlaylistLocate$Ctx;->bj:Ljava/lang/Object;

    const-string v1, "A"

    invoke-static {v0, v1}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 288
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/util/List;

    return-object v0

    .line 289
    :cond_0
    iget-object v2, p0, Laurabuyfix/PlaylistLocate$Ctx;->aw:Ljava/lang/Object;

    if-eqz v2, :cond_1

    iget-object p0, p0, Laurabuyfix/PlaylistLocate$Ctx;->aw:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object p0, Laurabuyfix/PlaylistLocate;->sAw:Ljava/lang/Object;

    .line 290
    :goto_0
    const-string v2, "C"

    const-string v3, "D"

    const-string v4, "B"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x3

    if-ge v3, v4, :cond_3

    .line 292
    aget-object v4, v2, v3

    invoke-static {p0, v4}, Laurabuyfix/PlaylistLocate;->fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 293
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_2

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_4

    .line 295
    check-cast v0, Ljava/util/List;

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    return-object v0
.end method

.method private static triggerLocate()V
    .locals 3

    .line 327
    sget-object v0, Laurabuyfix/PlaylistLocate;->sActive:Laurabuyfix/PlaylistLocate$Ctx;

    .line 328
    sget-object v1, Laurabuyfix/PlaylistLocate;->sView:Laurabuyfix/PlaylistLocate$OverlayView;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    sget v2, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    if-ltz v2, :cond_1

    sget-object v2, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    .line 329
    :try_start_0
    invoke-virtual {v1, v2}, Laurabuyfix/PlaylistLocate$OverlayView;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    :catchall_0
    new-instance v1, Laurabuyfix/PlaylistLocate$Anim;

    invoke-direct {v1}, Laurabuyfix/PlaylistLocate$Anim;-><init>()V

    .line 331
    iget-object v0, v0, Laurabuyfix/PlaylistLocate$Ctx;->fh3:Ljava/lang/Object;

    iput-object v0, v1, Laurabuyfix/PlaylistLocate$Anim;->fh3:Ljava/lang/Object;

    sget v0, Laurabuyfix/PlaylistLocate;->sTargetIndex:I

    iput v0, v1, Laurabuyfix/PlaylistLocate$Anim;->targetIndex:I

    .line 332
    sput-object v1, Laurabuyfix/PlaylistLocate;->sAnim:Laurabuyfix/PlaylistLocate$Anim;

    :cond_1
    :goto_0
    return-void
.end method

.method private static updateRing(Ljava/util/List;J)Z
    .locals 7

    .line 420
    sget v0, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 421
    :cond_0
    sget-wide v1, Laurabuyfix/PlaylistLocate;->sRingStartNs:J

    sub-long/2addr p1, v1

    const-wide/32 v1, 0xf4240

    div-long/2addr p1, v1

    const-wide/16 v1, 0x2a8

    cmp-long v1, p1, v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_1

    .line 422
    sput v2, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    sput v4, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    return v3

    .line 423
    :cond_1
    invoke-static {p0, v0}, Laurabuyfix/PlaylistLocate;->findItem(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    .line 424
    sput v2, Laurabuyfix/PlaylistLocate;->sRingIndex:I

    sput v4, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    return v3

    :cond_2
    const-wide/16 v0, 0x50

    cmp-long v0, p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez v0, :cond_3

    long-to-float v0, p1

    const/high16 v2, 0x42a00000    # 80.0f

    div-float/2addr v0, v2

    goto :goto_0

    :cond_3
    const-wide/16 v5, 0x1a4

    cmp-long v0, p1, v5

    if-gez v0, :cond_4

    move v0, v1

    goto :goto_0

    :cond_4
    long-to-float v0, p1

    const/high16 v2, 0x43d20000    # 420.0f

    sub-float/2addr v0, v2

    const/high16 v2, 0x43820000    # 260.0f

    div-float/2addr v0, v2

    sub-float v0, v1, v0

    :goto_0
    cmpg-float v2, v0, v4

    if-gez v2, :cond_5

    goto :goto_1

    :cond_5
    move v4, v0

    :goto_1
    cmpl-float v0, v4, v1

    if-lez v0, :cond_6

    move v4, v1

    :cond_6
    const-wide/16 v5, 0xa0

    cmp-long v0, p1, v5

    if-gez v0, :cond_7

    long-to-float p1, p1

    const/high16 p2, 0x43200000    # 160.0f

    div-float/2addr p1, p2

    goto :goto_2

    :cond_7
    move p1, v1

    :goto_2
    sub-float p1, v1, p1

    mul-float/2addr p1, p1

    sub-float/2addr v1, p1

    const/high16 p1, 0x41600000    # 14.0f

    mul-float/2addr v1, p1

    const/high16 p1, 0x41d00000    # 26.0f

    sub-float/2addr p1, v1

    .line 433
    sget p2, Laurabuyfix/PlaylistLocate;->sDensity:F

    mul-float/2addr p1, p2

    sput p1, Laurabuyfix/PlaylistLocate;->sRingInsetPx:F

    .line 434
    const-string p1, "n"

    invoke-static {p0, p1}, Laurabuyfix/PlaylistLocate;->intFld(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p1

    int-to-float p2, p1

    .line 435
    sput p2, Laurabuyfix/PlaylistLocate;->sRingTop:F

    invoke-static {p0}, Laurabuyfix/PlaylistLocate;->sizeOf(Ljava/lang/Object;)I

    move-result p0

    add-int/2addr p1, p0

    int-to-float p0, p1

    sput p0, Laurabuyfix/PlaylistLocate;->sRingBottom:F

    .line 436
    sput v4, Laurabuyfix/PlaylistLocate;->sRingAlpha:F

    return v3
.end method
