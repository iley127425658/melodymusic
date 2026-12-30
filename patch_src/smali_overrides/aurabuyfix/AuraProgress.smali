.class public final Laurabuyfix/AuraProgress;
.super Ljava/lang/Object;
.source "AuraProgress.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraProgress$AudioLevelHolder;
    }
.end annotation


# static fields
.field private static final KEY_STYLE:Ljava/lang/String; = "style"

.field private static final OPTIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PILL:Landroid/graphics/Paint;

.field private static final PILL2:Landroid/graphics/Paint;

.field private static final P_KNOB:Landroid/graphics/Paint;

.field private static final P_LINE:Landroid/graphics/Paint;

.field private static final P_RING:Landroid/graphics/Paint;

.field private static final RECT:Landroid/graphics/RectF;

.field private static final SP_NAME:Ljava/lang/String; = "aura_qq_progress"

.field private static cGn4:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsCt1:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsKh:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsL50:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsV45:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsX45:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsXd5:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsXq6:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsZ7:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static density:F

.field private static fGn4J:Ljava/lang/reflect/Field;

.field private static fJ:Ljava/lang/reflect/Field;

.field private static fK:Ljava/lang/reflect/Field;

.field private static fL:Ljava/lang/reflect/Field;

.field private static fN:Ljava/lang/reflect/Field;

.field private static fP:Ljava/lang/reflect/Field;

.field private static fQ:Ljava/lang/reflect/Field;

.field private static fR:Ljava/lang/reflect/Field;

.field private static mActivityCheck:Ljava/lang/reflect/Method;

.field private static mCanvas:Ljava/lang/reflect/Method;

.field private static mColA0:Ljava/lang/reflect/Method;

.field private static mDrawCtx:Ljava/lang/reflect/Method;

.field private static mGetCanvas:Ljava/lang/reflect/Method;

.field private static mIq6Get:Ljava/lang/reflect/Method;

.field private static mIq6Set:Ljava/lang/reflect/Method;

.field private static mIq6Val:Ljava/lang/reflect/Method;

.field private static mLi0M:Ljava/lang/reflect/Method;

.field private static mSize:Ljava/lang/reflect/Method;

.field private static mX45H:Ljava/lang/reflect/Method;

.field private static sActivitySmooth:F

.field private static sDragSmooth:F

.field private static sDragSmoothMax:F

.field private static sDragVel:F

.field private static sDraggingNow:Z

.field private static sFlowScanPhase:F

.field private static sFrameLoopPosted:Z

.field private static sFrameState:Ljava/lang/Object;

.field private static volatile sInit:Z

.field private static sKnobAlpha:F

.field private static sLastDrawMs:J

.field private static sLastFrameMs:J

.field private static sLastInteractMs:J

.field private static sLastPrefsCheckMs:J

.field private static sLastProgress:F

.field private static sLastStyle:I

.field private static sLevelSmooth:F

.field private static sLi0Ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static sNativeSynced:Z

.field private static sPhaseSec:F

.field private static volatile sStyle:I

.field private static sWasDragging:Z

.field private static styleObj:Ljava/lang/Object;

.field private static styleStateState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 20
    const-string v0, "\u97f3\u6d6a\u5f8b\u52a8"

    const-string v1, "\u523b\u5ea6\u70b9\u9635"

    const-string v2, "\u7ecf\u5178\u7ec6\u7ebf"

    const-string v3, "\u6d41\u5149\u70ab\u5f71"

    const-string v4, "\u5706\u6da6\u80f6\u56ca"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraProgress;->OPTIONS:Ljava/util/List;

    const/4 v0, 0x0

    .line 22
    sput-boolean v0, Laurabuyfix/AuraProgress;->sInit:Z

    .line 23
    sput v0, Laurabuyfix/AuraProgress;->sStyle:I

    const/4 v1, -0x1

    .line 24
    sput v1, Laurabuyfix/AuraProgress;->sLastStyle:I

    const/high16 v1, 0x40300000    # 2.75f

    .line 33
    sput v1, Laurabuyfix/AuraProgress;->density:F

    const/4 v1, 0x0

    .line 36
    sput v1, Laurabuyfix/AuraProgress;->sPhaseSec:F

    .line 37
    sput v1, Laurabuyfix/AuraProgress;->sFlowScanPhase:F

    .line 38
    sput v1, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    .line 39
    sput v1, Laurabuyfix/AuraProgress;->sDragSmooth:F

    .line 40
    sput v1, Laurabuyfix/AuraProgress;->sDragVel:F

    const/high16 v2, 0x3f800000    # 1.0f

    .line 41
    sput v2, Laurabuyfix/AuraProgress;->sDragSmoothMax:F

    .line 42
    sput v1, Laurabuyfix/AuraProgress;->sLevelSmooth:F

    .line 43
    sput v2, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    const-wide/16 v1, 0x0

    .line 44
    sput-wide v1, Laurabuyfix/AuraProgress;->sLastInteractMs:J

    .line 45
    sput-wide v1, Laurabuyfix/AuraProgress;->sLastFrameMs:J

    .line 46
    sput-wide v1, Laurabuyfix/AuraProgress;->sLastDrawMs:J

    const/high16 v3, -0x40800000    # -1.0f

    .line 47
    sput v3, Laurabuyfix/AuraProgress;->sLastProgress:F

    .line 48
    sput-boolean v0, Laurabuyfix/AuraProgress;->sWasDragging:Z

    .line 49
    sput-boolean v0, Laurabuyfix/AuraProgress;->sDraggingNow:Z

    .line 51
    sput-boolean v0, Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z

    .line 53
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v3, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    .line 54
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v3, Laurabuyfix/AuraProgress;->PILL2:Landroid/graphics/Paint;

    .line 55
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v3, Laurabuyfix/AuraProgress;->P_RING:Landroid/graphics/Paint;

    .line 56
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v3, Laurabuyfix/AuraProgress;->P_KNOB:Landroid/graphics/Paint;

    .line 57
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v3, Laurabuyfix/AuraProgress;->P_LINE:Landroid/graphics/Paint;

    .line 58
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    sput-object v3, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    .line 162
    sput-wide v1, Laurabuyfix/AuraProgress;->sLastPrefsCheckMs:J

    .line 252
    sput-boolean v0, Laurabuyfix/AuraProgress;->sNativeSynced:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .line 17
    sget-object v0, Laurabuyfix/AuraProgress;->OPTIONS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z

    return p0
.end method

.method static synthetic access$200()J
    .registers 2

    .line 17
    sget-wide v0, Laurabuyfix/AuraProgress;->sLastDrawMs:J

    return-wide v0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;

    return-object v0
.end method

.method private static appContext()Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 132
    :try_start_1
    const-string v1, "aurabuyfix.Bridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getAppContext"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    return-object v1

    .line 136
    :catchall_14
    :try_start_14
    const-string v1, "aurabuyfix.HubEnv"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "appContext"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_27

    return-object v1

    :catchall_27
    return-object v0
.end method

.method private static breathFactor()F
    .registers 7

    const v0, 0x3d23d70a    # 0.04f

    .line 626
    sget v1, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    mul-float/2addr v1, v0

    sget v0, Laurabuyfix/AuraProgress;->sDragSmooth:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v0, v2, v0

    mul-float/2addr v1, v0

    sget v0, Laurabuyfix/AuraProgress;->sPhaseSec:F

    float-to-double v3, v0

    const-wide v5, 0x401e28c731eb6950L    # 7.5398223686155035

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v0, v3

    mul-float/2addr v1, v0

    add-float/2addr v1, v2

    return v1
.end method

.method private static clampStyle(I)I
    .registers 2

    if-gez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    const/4 v0, 0x4

    if-le p0, v0, :cond_8

    move p0, v0

    :cond_8
    :goto_8
    return p0
.end method

.method private static colorToInt(Ljava/lang/Object;)I
    .registers 2

    .line 570
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static currentTrackThickness(IFF)F
    .registers 5

    const/4 v0, 0x1

    const v1, 0x3dcccccd    # 0.1f

    if-eq p0, v0, :cond_42

    const/4 v0, 0x2

    if-eq p0, v0, :cond_32

    const/4 v0, 0x3

    if-eq p0, v0, :cond_26

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1f

    const p0, 0x400ccccd    # 2.2f

    .line 556
    invoke-static {p0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p0

    const v0, 0x3da3d70a    # 0.08f

    mul-float/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_4e

    :cond_1f
    const/high16 p0, 0x3fc00000    # 1.5f

    .line 553
    invoke-static {p0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p0

    goto :goto_4e

    :cond_26
    const/high16 p0, 0x40400000    # 3.0f

    .line 550
    invoke-static {p0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p0

    mul-float/2addr p1, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_4e

    :cond_32
    const p0, 0x40b33333    # 5.6f

    .line 547
    invoke-static {p0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_4e

    :cond_42
    const p0, 0x404ccccd    # 3.2f

    .line 544
    invoke-static {p0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p0

    mul-float/2addr p1, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    :goto_4e
    const p1, 0x3e6147ae    # 0.22f

    mul-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    add-float/2addr p2, p1

    mul-float/2addr p0, p2

    return p0
.end method

.method private static dp(F)F
    .registers 2

    .line 575
    sget v0, Laurabuyfix/AuraProgress;->density:F

    mul-float/2addr p0, v0

    return p0
.end method

.method private static drawCapsule(Landroid/graphics/Canvas;FFFFFZIIF)V
    .registers 27

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p3

    move/from16 v10, p7

    const v0, 0x40b33333    # 5.6f

    .line 723
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v1, v1, p9

    const/high16 v11, 0x3f800000    # 1.0f

    add-float/2addr v1, v11

    mul-float v12, v0, v1

    sub-float v6, p2, v8

    const/16 v0, 0x2e

    .line 725
    invoke-static {v10, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move v4, v12

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    .line 727
    sget-object v0, Laurabuyfix/AuraProgress;->P_RING:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 728
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 729
    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 730
    invoke-static/range {p7 .. p7}, Landroid/graphics/Color;->red(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-static/range {p7 .. p7}, Landroid/graphics/Color;->green(I)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static/range {p7 .. p7}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    const/16 v4, 0x5a

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 731
    sget-object v13, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    const/high16 v14, 0x3f000000    # 0.5f

    add-float v1, v8, v14

    mul-float v2, v12, v14

    sub-float v15, v9, v2

    add-float v3, v15, v14

    sub-float v4, p2, v14

    add-float/2addr v2, v9

    sub-float/2addr v2, v14

    invoke-virtual {v13, v1, v3, v4, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sub-float v1, v12, v11

    mul-float/2addr v1, v14

    .line 732
    invoke-virtual {v7, v13, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 733
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz p6, :cond_9c

    mul-float v0, v6, p5

    add-float v2, v8, v0

    const v0, 0x3f6b851f    # 0.92f

    mul-float v4, v12, v0

    const/4 v0, -0x1

    const v1, 0x3ed70a3d    # 0.42f

    .line 736
    invoke-static {v10, v0, v1}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    const/16 v1, 0x48

    invoke-static {v0, v1}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v3, p3

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    :cond_9c
    mul-float v6, v6, p4

    add-float/2addr v6, v8

    const v0, 0x3f266666    # 0.65f

    move/from16 v1, p8

    .line 739
    invoke-static {v10, v1, v0}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v6

    move/from16 v3, p3

    move v4, v12

    move/from16 v5, p7

    move v14, v6

    move/from16 v6, v16

    .line 740
    invoke-static/range {v0 .. v6}, Laurabuyfix/AuraProgress;->drawGradPill(Landroid/graphics/Canvas;FFFFII)V

    sub-float v6, v14, v8

    const/high16 v0, 0x40800000    # 4.0f

    .line 743
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    cmpl-float v0, v6, v0

    const/16 v6, 0xff

    if-lez v0, :cond_f8

    const v0, 0x3fcccccd    # 1.6f

    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    cmpl-float v0, v12, v0

    if-lez v0, :cond_f8

    const v0, 0x3f4ccccd    # 0.8f

    .line 744
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    add-float/2addr v15, v0

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v12

    add-float/2addr v0, v9

    sub-float v1, v0, v15

    cmpl-float v2, v1, v11

    if-lez v2, :cond_f8

    .line 747
    sget-object v2, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    const/16 v3, 0x29

    invoke-static {v3, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-static {v2, v3}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 748
    invoke-virtual {v13, v8, v15, v14, v0}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v1, v0

    .line 750
    invoke-virtual {v7, v13, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_f8
    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v12, v0

    const/high16 v0, 0x40400000    # 3.0f

    .line 754
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3eb33333    # 0.35f

    mul-float v1, v1, p9

    add-float/2addr v1, v11

    mul-float/2addr v0, v1

    invoke-static {}, Laurabuyfix/AuraProgress;->breathFactor()F

    move-result v1

    mul-float v8, v0, v1

    .line 755
    sget v11, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    const v0, 0x40033333    # 2.05f

    mul-float v3, v8, v0

    const/16 v0, 0x30

    .line 756
    invoke-static {v10, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    move-object/from16 v0, p0

    move v1, v14

    move/from16 v2, p3

    move v5, v11

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3fc66666    # 1.55f

    mul-float v3, v8, v0

    const/16 v0, 0x24

    .line 757
    invoke-static {v10, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, v11

    .line 758
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move v3, v8

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3f23d70a    # 0.64f

    mul-float v3, v8, v0

    move-object/from16 v0, p0

    move/from16 v4, p7

    move v5, v11

    .line 759
    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3e851eb8    # 0.26f

    mul-float/2addr v0, v8

    const/4 v1, -0x1

    move-object/from16 p4, p0

    move/from16 p5, v14

    move/from16 p6, p3

    move/from16 p7, v0

    move/from16 p8, v1

    move/from16 p9, v11

    .line 760
    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    .line 761
    invoke-static {v7, v14, v9, v8}, Laurabuyfix/AuraProgress;->drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V

    return-void
.end method

.method private static drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V
    .registers 8

    const v0, 0x3d4ccccd    # 0.05f

    cmpg-float v0, p3, v0

    if-lez v0, :cond_2e

    const v0, 0x3ba3d70a    # 0.005f

    cmpg-float v0, p5, v0

    if-gtz v0, :cond_f

    goto :goto_2e

    :cond_f
    ushr-int/lit8 v0, p4, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 632
    invoke-static {v1, p5}, Ljava/lang/Math;->min(FF)F

    move-result p5

    mul-float/2addr v0, p5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p5

    if-gtz p5, :cond_22

    return-void

    .line 634
    :cond_22
    sget-object v0, Laurabuyfix/AuraProgress;->P_KNOB:Landroid/graphics/Paint;

    invoke-static {p4, p5}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result p4

    invoke-static {v0, p4}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 635
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_2e
    :goto_2e
    return-void
.end method

.method private static drawClassic(Landroid/graphics/Canvas;FFFFFZIIF)V
    .registers 23

    move/from16 v7, p7

    const v0, 0x400ccccd    # 2.2f

    .line 669
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v1, v1, p9

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v1, v8

    mul-float v9, v0, v1

    sub-float v6, p2, p1

    const/16 v0, 0x38

    .line 671
    invoke-static {v7, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move v4, v9

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    if-eqz p6, :cond_46

    mul-float v0, v6, p5

    add-float v2, p1, v0

    const/4 v0, -0x1

    const v1, 0x3ecccccd    # 0.4f

    .line 673
    invoke-static {v7, v0, v1}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    const/16 v1, 0x60

    invoke-static {v0, v1}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move/from16 v3, p3

    move v4, v9

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    :cond_46
    mul-float v6, v6, p4

    add-float v10, p1, v6

    const v11, 0x3eb33333    # 0.35f

    move/from16 v0, p8

    .line 676
    invoke-static {v7, v0, v11}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v2, v10

    move/from16 v3, p3

    move v4, v9

    move/from16 v5, p7

    invoke-static/range {v0 .. v6}, Laurabuyfix/AuraProgress;->drawGradPill(Landroid/graphics/Canvas;FFFFII)V

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v9, v6

    const v0, 0x40266666    # 2.6f

    .line 678
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v1, p9, v11

    add-float/2addr v1, v8

    mul-float/2addr v0, v1

    invoke-static {}, Laurabuyfix/AuraProgress;->breathFactor()F

    move-result v1

    mul-float v9, v0, v1

    move-object v11, p0

    move/from16 v12, p3

    .line 679
    invoke-static {p0, v10, v12, v9}, Laurabuyfix/AuraProgress;->drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V

    .line 680
    sget v5, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move-object v0, p0

    move v1, v10

    move/from16 v2, p3

    move v3, v9

    move/from16 v4, p7

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    .line 681
    invoke-static {v8}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    mul-float/2addr v9, v6

    invoke-static {v0, v9}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, -0x1

    sget v2, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move-object/from16 p4, p0

    move/from16 p5, v10

    move/from16 p6, p3

    move/from16 p7, v0

    move/from16 p8, v1

    move/from16 p9, v2

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    return-void
.end method

.method private static drawDragLanding(Landroid/graphics/Canvas;FFFFIIF)V
    .registers 14

    sub-float/2addr p2, p1

    mul-float/2addr p2, p4

    add-float/2addr p1, p2

    const p2, 0x400ccccd    # 2.2f

    .line 649
    invoke-static {p2}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p2

    const p4, 0x40333333    # 2.8f

    invoke-static {p4}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result p4

    invoke-static {p2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const p4, 0x3eb33333    # 0.35f

    mul-float/2addr p4, p7

    const/high16 p6, 0x3f800000    # 1.0f

    add-float/2addr p4, p6

    mul-float/2addr p2, p4

    .line 650
    sget p4, Laurabuyfix/AuraProgress;->sPhaseSec:F

    const v0, 0x3f333333    # 0.7f

    rem-float/2addr p4, v0

    div-float/2addr p4, v0

    const/high16 v0, 0x41200000    # 10.0f

    .line 651
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    mul-float/2addr v0, p4

    add-float/2addr v0, p2

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float p4, p6, p4

    mul-float/2addr p4, v1

    const v1, 0x3e99999a    # 0.3f

    .line 652
    invoke-static {p7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {p6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr p4, v1

    float-to-int p4, p4

    const/4 v1, 0x2

    if-le p4, v1, :cond_66

    .line 654
    sget-object v1, Laurabuyfix/AuraProgress;->P_LINE:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 655
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 656
    invoke-static {p6}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    invoke-static {p6, v2}, Ljava/lang/Math;->max(FF)F

    move-result p6

    invoke-virtual {v1, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 657
    invoke-static {p5, p4}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result p4

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 658
    invoke-virtual {p0, p1, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 659
    sget-object p4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_66
    const p4, 0x3fd33333    # 1.65f

    mul-float v3, p2, p4

    const/16 p4, 0x2e

    .line 661
    invoke-static {p5, p4}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    move-object v0, p0

    move v1, p1

    move v2, p3

    move v5, p7

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const/4 p4, -0x1

    const/high16 p6, 0x3e800000    # 0.25f

    .line 662
    invoke-static {p5, p4, p6}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    move v3, p2

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const p4, 0x3ee66666    # 0.45f

    mul-float v3, p2, p4

    const/4 v4, -0x1

    .line 663
    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    .line 664
    invoke-static {p0, p1, p3, p2}, Laurabuyfix/AuraProgress;->drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V

    return-void
.end method

.method private static drawEmergency(Landroid/graphics/Canvas;FFFI)V
    .registers 21

    move/from16 v8, p1

    move/from16 v9, p4

    .line 527
    sget-object v10, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 528
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v11, p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 530
    invoke-static {v1}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v1

    const v2, 0x404ccccd    # 3.2f

    invoke-static {v2}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    const v3, 0x3e4ccccd    # 0.2f

    mul-float v3, v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/16 v1, 0x38

    .line 531
    invoke-static {v9, v1}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v1

    invoke-static {v10, v1}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    mul-float v13, v12, v0

    sub-float v14, v11, v13

    add-float v15, v11, v13

    const/4 v1, 0x0

    move-object/from16 v0, p0

    move v2, v14

    move/from16 v3, p1

    move v4, v15

    move v5, v13

    move v6, v13

    move-object v7, v10

    .line 532
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 533
    invoke-static {v10, v9}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    mul-float v0, v8, p3

    .line 534
    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    move-object/from16 v0, p0

    move v3, v8

    .line 535
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const/4 v0, -0x1

    .line 536
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v12, v0

    move-object/from16 v0, p0

    .line 537
    invoke-virtual {v0, v8, v11, v12, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawFlowGlow(Landroid/graphics/Canvas;FFFFFZIIF)V
    .registers 32

    move/from16 v7, p1

    move/from16 v8, p7

    move/from16 v9, p8

    const v0, 0x404ccccd    # 3.2f

    .line 686
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v1, v1, p9

    const/high16 v10, 0x3f800000    # 1.0f

    add-float/2addr v1, v10

    mul-float v11, v0, v1

    sub-float v6, p2, v7

    const/16 v0, 0x2c

    .line 688
    invoke-static {v8, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move v4, v11

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    mul-float v6, v6, p4

    add-float v12, v7, v6

    const/high16 v0, 0x41b00000    # 22.0f

    .line 690
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v1, 0x3fd9999a    # 1.7f

    mul-float v6, v11, v1

    const v13, 0x3f99999a    # 1.2f

    mul-float v1, v11, v13

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 691
    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/16 v0, 0x12

    invoke-static {v8, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v12

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    const v0, 0x40266666    # 2.6f

    mul-float/2addr v0, v11

    .line 692
    invoke-static {v14, v0}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/16 v0, 0x1e

    invoke-static {v8, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    mul-float/2addr v6, v13

    .line 693
    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/16 v13, 0x2e

    invoke-static {v8, v13}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    const v0, 0x3f59999a    # 0.85f

    .line 695
    invoke-static {v8, v9, v0}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v14

    move-object/from16 v0, p0

    move v4, v11

    move/from16 v5, p7

    move v6, v14

    .line 696
    invoke-static/range {v0 .. v6}, Laurabuyfix/AuraProgress;->drawGradPill(Landroid/graphics/Canvas;FFFFII)V

    sub-float v0, v12, v7

    const/high16 v1, 0x40c00000    # 6.0f

    .line 699
    invoke-static {v1}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v1

    cmpl-float v1, v0, v1

    const v15, 0x3ed70a3d    # 0.42f

    if-lez v1, :cond_e6

    const/high16 v1, 0x41600000    # 14.0f

    .line 700
    invoke-static {v1}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v1

    mul-float v2, v0, v15

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v2, v7, v1

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    .line 701
    sget v3, Laurabuyfix/AuraProgress;->sFlowScanPhase:F

    mul-float/2addr v0, v3

    add-float/2addr v2, v0

    .line 702
    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v17

    add-float/2addr v2, v1

    .line 703
    invoke-static {v12, v2}, Ljava/lang/Math;->min(FF)F

    move-result v18

    add-float v0, v17, v10

    cmpl-float v0, v18, v0

    if-lez v0, :cond_e6

    const/high16 v0, 0x3f000000    # 0.5f

    .line 705
    invoke-static {v8, v9, v0}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    const/high16 v1, 0x42100000    # 36.0f

    .line 706
    sget v2, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    mul-float/2addr v2, v1

    const/high16 v1, 0x42380000    # 46.0f

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const v2, 0x3f051eb8    # 0.52f

    mul-float v20, v11, v2

    .line 707
    invoke-static {v0, v1}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v21

    move-object/from16 v16, p0

    move/from16 v19, p3

    invoke-static/range {v16 .. v21}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    :cond_e6
    const/16 v0, 0x46

    const/16 v1, 0xff

    .line 711
    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v12

    move/from16 v3, p3

    move v4, v11

    invoke-static/range {v0 .. v6}, Laurabuyfix/AuraProgress;->drawOutlineRing(Landroid/graphics/Canvas;FFFFIF)V

    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v11, v0

    const v0, 0x40466666    # 3.1f

    .line 713
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3eb33333    # 0.35f

    mul-float v1, v1, p9

    add-float/2addr v1, v10

    mul-float v6, v0, v1

    const v0, 0x400ccccd    # 2.2f

    mul-float v3, v6, v0

    .line 714
    invoke-static {v8, v13}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    sget v5, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move-object/from16 v0, p0

    move v1, v12

    move/from16 v2, p3

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3fc66666    # 1.55f

    mul-float v3, v6, v0

    const/16 v0, 0x60

    .line 715
    invoke-static {v14, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    sget v5, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const/4 v0, -0x1

    .line 716
    invoke-static {v8, v0, v15}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    sget v1, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move-object/from16 p4, p0

    move/from16 p5, v12

    move/from16 p6, p3

    move/from16 p7, v6

    move/from16 p8, v0

    move/from16 p9, v1

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v6

    const/4 v1, -0x1

    .line 717
    sget v2, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    move/from16 p7, v0

    move/from16 p8, v1

    move/from16 p9, v2

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    move-object/from16 v0, p0

    move/from16 v1, p3

    .line 718
    invoke-static {v0, v12, v1, v6}, Laurabuyfix/AuraProgress;->drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V

    return-void
.end method

.method private static drawGradPill(Landroid/graphics/Canvas;FFFFII)V
    .registers 19

    move v8, p1

    move v9, p2

    const v0, 0x3e4ccccd    # 0.2f

    add-float v1, v8, v0

    cmpg-float v1, v9, v1

    if-lez v1, :cond_43

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_10

    goto :goto_43

    .line 606
    :cond_10
    sget-object v10, Laurabuyfix/AuraProgress;->PILL2:Landroid/graphics/Paint;

    move/from16 v5, p5

    invoke-static {v10, v5}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 607
    new-instance v11, Landroid/graphics/LinearGradient;

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v0, v8

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, v11

    move v1, p1

    move v2, p3

    move v4, p3

    move/from16 v6, p6

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 608
    sget-object v0, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v1, v1, p4

    sub-float v2, p3, v1

    add-float v3, p3, v1

    invoke-virtual {v0, p1, v2, p2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    move-object v2, p0

    .line 609
    invoke-virtual {p0, v0, v1, v1, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 610
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_43
    :goto_43
    return-void
.end method

.method private static drawOutlineRing(Landroid/graphics/Canvas;FFFFIF)V
    .registers 10

    const v0, 0x3e4ccccd    # 0.2f

    add-float v1, p1, v0

    cmpg-float v1, p2, v1

    if-lez v1, :cond_39

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_e

    goto :goto_39

    .line 615
    :cond_e
    sget-object v0, Laurabuyfix/AuraProgress;->P_RING:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 616
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 617
    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 618
    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 619
    sget-object p5, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p4, v1

    sub-float v2, p3, p4

    add-float/2addr p3, p4

    invoke-virtual {p5, p1, v2, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    mul-float/2addr p6, v1

    sub-float p1, p4, p6

    const/4 p2, 0x0

    .line 620
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    .line 621
    invoke-virtual {p0, p5, p4, p4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 622
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_39
    :goto_39
    return-void
.end method

.method private static drawRhythm(Landroid/graphics/Canvas;FFFFFFZIIFZ)V
    .registers 42

    move/from16 v0, p8

    sub-float v1, p2, p1

    const/16 v2, 0x34

    int-to-float v3, v2

    div-float v4, v1, v3

    const v5, 0x404ccccd    # 3.2f

    .line 769
    invoke-static {v5}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v6

    const v7, 0x3f147ae1    # 0.58f

    mul-float/2addr v4, v7

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v6, 0x3e6147ae    # 0.22f

    mul-float v6, v6, p10

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v6, v8

    mul-float/2addr v4, v6

    const/high16 v6, 0x42180000    # 38.0f

    .line 770
    invoke-static {v6}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v6

    const v9, 0x3f6b851f    # 0.92f

    mul-float v9, v9, p4

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 771
    invoke-static {v5}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v5

    .line 772
    sget-object v9, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 773
    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v11, 0x0

    :goto_40
    const v12, 0x3eb33333    # 0.35f

    if-ge v11, v2, :cond_1e6

    int-to-float v13, v11

    const/high16 v14, 0x3f000000    # 0.5f

    add-float/2addr v13, v14

    div-float/2addr v13, v3

    mul-float v15, v1, v13

    add-float v15, p1, v15

    cmpg-float v16, v13, p5

    const/16 v17, 0x1

    if-gtz v16, :cond_57

    move/from16 v16, v17

    goto :goto_59

    :cond_57
    const/16 v16, 0x0

    :goto_59
    if-nez v16, :cond_62

    if-eqz p7, :cond_62

    cmpg-float v18, v13, p6

    if-gtz v18, :cond_62

    goto :goto_64

    :cond_62
    const/16 v17, 0x0

    :goto_64
    const v18, 0x3dcccccd    # 0.1f

    const v19, 0x3f0ccccd    # 0.55f

    if-eqz v16, :cond_11b

    .line 783
    sget v17, Laurabuyfix/AuraProgress;->sPhaseSec:F

    const v20, 0x3fe66666    # 1.8f

    sget v21, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    mul-float v21, v21, v20

    add-float v21, v21, v19

    mul-float v17, v17, v21

    const v20, 0x40c90fdb

    mul-float v2, v17, v20

    float-to-double v9, v2

    const-wide v21, 0x3fd6666666666666L    # 0.35

    mul-double v9, v9, v21

    int-to-double v7, v11

    const-wide v22, 0x3fe6b851eb851eb8L    # 0.71

    mul-double v22, v22, v7

    add-double v9, v9, v22

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    .line 784
    sget v10, Laurabuyfix/AuraProgress;->sPhaseSec:F

    move/from16 v22, v3

    float-to-double v2, v10

    const-wide v23, 0x4011333333333333L    # 4.3

    mul-double v2, v2, v23

    const-wide v23, 0x3ff5eb851eb851ecL    # 1.37

    mul-double v23, v23, v7

    add-double v2, v2, v23

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 785
    sget v3, Laurabuyfix/AuraProgress;->sPhaseSec:F

    move/from16 v23, v15

    float-to-double v14, v3

    const-wide v24, 0x3ffb333333333333L    # 1.7

    mul-double v14, v14, v24

    const-wide v24, 0x3fd28f5c28f5c28fL    # 0.29

    mul-double v7, v7, v24

    add-double/2addr v14, v7

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    const-wide v14, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v7, v14

    const-wide v14, 0x3fe199999999999aL    # 0.55

    add-double/2addr v7, v14

    double-to-float v3, v7

    mul-float/2addr v9, v12

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v9, v7

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v7

    add-float/2addr v9, v2

    const v2, 0x3ed70a3d    # 0.42f

    const v7, 0x3f147ae1    # 0.58f

    mul-float v8, v3, v7

    add-float/2addr v8, v2

    mul-float/2addr v9, v8

    .line 787
    sget v2, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    mul-float/2addr v9, v2

    sget v8, Laurabuyfix/AuraProgress;->sLevelSmooth:F

    mul-float v8, v8, v19

    mul-float/2addr v8, v3

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v3

    add-float/2addr v8, v2

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v3, v6, v5

    const/high16 v8, 0x3f800000    # 1.0f

    .line 788
    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v3, v2

    add-float/2addr v3, v5

    mul-float v2, p10, v18

    add-float/2addr v2, v8

    mul-float/2addr v3, v2

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v13, v2

    .line 790
    invoke-static {v8, v13}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v8, p9

    invoke-static {v0, v8, v2}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v2

    const/16 v9, 0xe8

    invoke-static {v2, v9}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v2

    goto :goto_171

    :cond_11b
    move/from16 v8, p9

    move/from16 v22, v3

    move/from16 v23, v15

    const v2, 0x3ee66666    # 0.45f

    if-eqz v17, :cond_155

    int-to-double v12, v11

    const-wide v14, 0x3fea8f5c28f5c28fL    # 0.83

    mul-double/2addr v12, v14

    .line 793
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v3, v12

    mul-float/2addr v3, v2

    add-float v3, v3, v19

    sub-float v2, v6, v5

    const v9, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v9

    mul-float/2addr v2, v3

    add-float/2addr v2, v5

    mul-float v3, p10, v18

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v3, v9

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v3, v9

    mul-float/2addr v3, v2

    const/4 v2, -0x1

    const v9, 0x3e8f5c29    # 0.28f

    .line 796
    invoke-static {v0, v2, v9}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v2

    const/16 v9, 0x5c

    invoke-static {v2, v9}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v2

    goto :goto_171

    :cond_155
    int-to-double v12, v11

    const-wide v14, 0x3fed1eb851eb851fL    # 0.91

    mul-double/2addr v12, v14

    .line 798
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v3, v12

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v3, v9

    add-float/2addr v3, v9

    const v9, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v2

    add-float/2addr v3, v9

    mul-float/2addr v3, v5

    const/16 v2, 0x36

    .line 800
    invoke-static {v0, v2}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v2

    :goto_171
    mul-float v9, p10, v18

    const/high16 v12, 0x3f800000    # 1.0f

    add-float/2addr v9, v12

    mul-float/2addr v9, v6

    .line 802
    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 803
    sget-object v9, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    invoke-static {v9, v2}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 804
    invoke-static {v12}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v14, v4, v10

    invoke-static {v2, v14}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 805
    sget-object v12, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    sub-float v15, v23, v14

    mul-float/2addr v10, v3

    sub-float v13, p3, v10

    add-float v14, v23, v14

    add-float v10, p3, v10

    invoke-virtual {v12, v15, v13, v14, v10}, Landroid/graphics/RectF;->set(FFFF)V

    move-object/from16 v10, p0

    .line 806
    invoke-virtual {v10, v12, v2, v2, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v16, :cond_1da

    const/high16 v2, 0x40800000    # 4.0f

    .line 807
    invoke-static {v2}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    cmpl-float v2, v3, v2

    if-lez v2, :cond_1da

    .line 809
    sget-object v2, Laurabuyfix/AuraProgress;->P_LINE:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 810
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v9, 0x3f800000    # 1.0f

    .line 811
    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v12, 0x5f

    const/16 v14, 0xff

    .line 812
    invoke-static {v12, v14, v14, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    const v12, 0x3ea3d70a    # 0.32f

    mul-float/2addr v12, v4

    sub-float v25, v23, v12

    add-float v28, v13, v9

    add-float v27, v23, v12

    move-object/from16 v24, p0

    move/from16 v26, v28

    move-object/from16 v29, v2

    .line 813
    invoke-virtual/range {v24 .. v29}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1db

    :cond_1da
    const/4 v3, 0x0

    :goto_1db
    add-int/lit8 v11, v11, 0x1

    move-object v10, v3

    move/from16 v3, v22

    const/16 v2, 0x34

    const/high16 v8, 0x3f800000    # 1.0f

    goto/16 :goto_40

    :cond_1e6
    move-object/from16 v10, p0

    if-eqz p11, :cond_21b

    mul-float v1, v1, p5

    add-float v1, p1, v1

    const v2, 0x40333333    # 2.8f

    .line 819
    invoke-static {v2}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    mul-float v3, p10, v12

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    const v3, 0x3ff33333    # 1.9f

    mul-float/2addr v2, v3

    const/16 v3, 0x30

    .line 820
    invoke-static {v0, v3}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v0

    const/4 v3, 0x0

    sget v4, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    move-object/from16 p4, p0

    move/from16 p5, v1

    move/from16 p6, p3

    move/from16 p7, v2

    move/from16 p8, v0

    move/from16 p9, v3

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    :cond_21b
    return-void
.end method

.method private static drawRound(Landroid/graphics/Canvas;FFFFI)V
    .registers 8

    const v0, 0x3e4ccccd    # 0.2f

    add-float v1, p1, v0

    cmpg-float v1, p2, v1

    if-lez v1, :cond_21

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_e

    goto :goto_21

    .line 599
    :cond_e
    sget-object v0, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    invoke-static {v0, p5}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 600
    sget-object p5, Laurabuyfix/AuraProgress;->RECT:Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p4, v1

    sub-float v1, p3, p4

    add-float/2addr p3, p4

    invoke-virtual {p5, p1, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 601
    invoke-virtual {p0, p5, p4, p4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_21
    :goto_21
    return-void
.end method

.method private static drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V
    .registers 7

    .line 639
    sget-object v0, Laurabuyfix/AuraProgress;->P_RING:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 640
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, 0x3fc00000    # 1.5f

    .line 641
    invoke-static {v1}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v1, 0x0

    const/16 v2, 0xff

    .line 642
    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 643
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 644
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private static drawTicks(Landroid/graphics/Canvas;FFFFFZIIF)V
    .registers 24

    move-object v6, p0

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p7

    move/from16 v10, p8

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 826
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v1, v1, p9

    const/high16 v11, 0x3f800000    # 1.0f

    add-float/2addr v1, v11

    mul-float v4, v0, v1

    sub-float v12, p2, p1

    const/16 v0, 0x36

    .line 828
    invoke-static {v9, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawRound(Landroid/graphics/Canvas;FFFFI)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 830
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    div-float v0, v12, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x10

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v1, 0x3fa00000    # 1.25f

    .line 831
    invoke-static {v1}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, p9

    add-float/2addr v2, v11

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f400000    # 0.75f

    .line 832
    invoke-static {v2}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v2

    const/4 v3, 0x0

    :goto_50
    if-ge v3, v0, :cond_96

    const/4 v4, 0x1

    if-gt v0, v4, :cond_57

    const/4 v4, 0x0

    goto :goto_5c

    :cond_57
    int-to-float v4, v3

    add-int/lit8 v5, v0, -0x1

    int-to-float v5, v5

    div-float/2addr v4, v5

    :goto_5c
    mul-float v5, v12, v4

    add-float/2addr v5, p1

    cmpg-float v13, v4, v8

    if-gtz v13, :cond_70

    .line 837
    sget-object v13, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    invoke-static {v9, v10, v4}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v4

    invoke-static {v13, v4}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 838
    invoke-virtual {p0, v5, v7, v1, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_93

    :cond_70
    if-eqz p6, :cond_85

    cmpg-float v4, v4, p5

    if-gtz v4, :cond_85

    .line 840
    sget-object v4, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    const/16 v13, 0x4e

    invoke-static {v9, v13}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v13

    invoke-static {v4, v13}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 841
    invoke-virtual {p0, v5, v7, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_93

    .line 843
    :cond_85
    sget-object v4, Laurabuyfix/AuraProgress;->PILL:Landroid/graphics/Paint;

    const/16 v13, 0x32

    invoke-static {v9, v13}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v13

    invoke-static {v4, v13}, Laurabuyfix/AuraProgress;->solid(Landroid/graphics/Paint;I)V

    .line 844
    invoke-virtual {p0, v5, v7, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_93
    add-int/lit8 v3, v3, 0x1

    goto :goto_50

    :cond_96
    mul-float/2addr v12, v8

    add-float/2addr v12, p1

    const v0, 0x3fcccccd    # 1.6f

    .line 850
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v1, 0x3eb33333    # 0.35f

    mul-float v2, p9, v1

    add-float/2addr v2, v11

    mul-float/2addr v0, v2

    invoke-static {}, Laurabuyfix/AuraProgress;->breathFactor()F

    move-result v2

    mul-float v11, v0, v2

    .line 851
    sget v0, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v13

    const v0, 0x404ccccd    # 3.2f

    mul-float v3, v11, v0

    const/16 v0, 0x2e

    .line 852
    invoke-static {v9, v0}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    move-object v0, p0

    move v1, v12

    move/from16 v2, p3

    move v5, v13

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x40066666    # 2.1f

    mul-float v3, v11, v0

    const/high16 v0, 0x3f000000    # 0.5f

    .line 853
    invoke-static {v9, v10, v0}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    const/16 v1, 0x30

    invoke-static {v0, v1}, Laurabuyfix/AuraProgress;->withAlpha(II)I

    move-result v4

    move-object v0, p0

    move v1, v12

    invoke-static/range {v0 .. v5}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    .line 854
    invoke-static {v9, v10, v8}, Laurabuyfix/AuraProgress;->lerpColor(IIF)I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    move-object/from16 p4, p0

    move/from16 p5, v12

    move/from16 p6, p3

    move/from16 p7, v11

    move/from16 p8, v0

    move/from16 p9, v1

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    const v0, 0x3f4ccccd    # 0.8f

    .line 855
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v11

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, -0x1

    const v2, 0x3f733333    # 0.95f

    move/from16 p7, v0

    move/from16 p8, v1

    move/from16 p9, v2

    invoke-static/range {p4 .. p9}, Laurabuyfix/AuraProgress;->drawCircleAlpha(Landroid/graphics/Canvas;FFFIF)V

    .line 856
    invoke-static {p0, v12, v7, v11}, Laurabuyfix/AuraProgress;->drawSliderRingGuard(Landroid/graphics/Canvas;FFF)V

    return-void
.end method

.method private static declared-synchronized ensureInit()V
    .registers 6

    const-string v0, "initRefl failed: "

    const-class v1, Laurabuyfix/AuraProgress;

    monitor-enter v1

    .line 77
    :try_start_5
    sget-boolean v2, Laurabuyfix/AuraProgress;->sInit:Z
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_150

    if-eqz v2, :cond_b

    monitor-exit v1

    return-void

    .line 79
    :cond_b
    :try_start_b
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    sput v2, Laurabuyfix/AuraProgress;->density:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_20

    const/high16 v2, 0x40300000    # 2.75f

    .line 80
    sput v2, Laurabuyfix/AuraProgress;->density:F
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_20

    .line 84
    :catchall_20
    :cond_20
    :try_start_20
    const-string v2, "xd5"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    .line 85
    const-string v3, "j"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fJ:Ljava/lang/reflect/Field;

    .line 86
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "n"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fN:Ljava/lang/reflect/Field;

    .line 87
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "k"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fK:Ljava/lang/reflect/Field;

    .line 88
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "l"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fL:Ljava/lang/reflect/Field;

    .line 89
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "p"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fP:Ljava/lang/reflect/Field;

    .line 90
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "q"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fQ:Ljava/lang/reflect/Field;

    .line 91
    sget-object v2, Laurabuyfix/AuraProgress;->clsXd5:Ljava/lang/Class;

    const-string v3, "r"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->fR:Ljava/lang/reflect/Field;

    .line 92
    const-string v2, "ct1"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsCt1:Ljava/lang/Class;

    .line 93
    const-string v3, "D0"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mDrawCtx:Ljava/lang/reflect/Method;

    .line 94
    sget-object v2, Laurabuyfix/AuraProgress;->clsCt1:Ljava/lang/Class;

    const-string v3, "b"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mSize:Ljava/lang/reflect/Method;

    .line 95
    const-string v2, "kh"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsKh:Ljava/lang/Class;

    .line 96
    const-string v3, "L"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mCanvas:Ljava/lang/reflect/Method;

    .line 97
    const-string v2, "z7"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsZ7:Ljava/lang/Class;

    .line 98
    const-string v3, "a"

    const-string v5, "rj0"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mGetCanvas:Ljava/lang/reflect/Method;

    .line 99
    const-string v2, "v45"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsV45:Ljava/lang/Class;

    .line 100
    const-string v3, "a0"

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mColA0:Ljava/lang/reflect/Method;

    .line 101
    const-string v2, "x45"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsX45:Ljava/lang/Class;

    .line 102
    const-string v3, "h"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mX45H:Ljava/lang/reflect/Method;

    .line 103
    const-string v2, "iq6"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsXq6:Ljava/lang/Class;

    .line 104
    const-string v3, "getValue"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mIq6Get:Ljava/lang/reflect/Method;

    .line 105
    sget-object v2, Laurabuyfix/AuraProgress;->clsXq6:Ljava/lang/Class;

    const-string v3, "setValue"

    const-class v5, Ljava/lang/Object;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mIq6Set:Ljava/lang/reflect/Method;

    .line 106
    const-string v2, "l50"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->clsL50:Ljava/lang/Class;

    .line 107
    const-string v3, "a"

    const-string v5, "yd2"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraProgress;->mIq6Val:Ljava/lang/reflect/Method;
    :try_end_111
    .catchall {:try_start_20 .. :try_end_111} :catchall_120

    .line 109
    :try_start_111
    const-string v0, "aurabuyfix.AudioViz"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 110
    const-string v2, "isAudioActive"

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraProgress;->mActivityCheck:Ljava/lang/reflect/Method;
    :try_end_11f
    .catchall {:try_start_111 .. :try_end_11f} :catchall_132

    goto :goto_132

    :catchall_120
    move-exception v2

    .line 114
    :try_start_121
    const-string v3, "AuraProgress"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_132
    .catchall {:try_start_121 .. :try_end_132} :catchall_150

    .line 117
    :catchall_132
    :goto_132
    :try_start_132
    invoke-static {}, Laurabuyfix/AuraProgress;->appContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_14b

    .line 119
    const-string v2, "aura_qq_progress"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "style"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Laurabuyfix/AuraProgress;->clampStyle(I)I

    move-result v0

    sput v0, Laurabuyfix/AuraProgress;->sStyle:I
    :try_end_14b
    .catchall {:try_start_132 .. :try_end_14b} :catchall_14b

    :catchall_14b
    :cond_14b
    const/4 v0, 0x1

    .line 123
    :try_start_14c
    sput-boolean v0, Laurabuyfix/AuraProgress;->sInit:Z
    :try_end_14e
    .catchall {:try_start_14c .. :try_end_14e} :catchall_150

    .line 124
    monitor-exit v1

    return-void

    :catchall_150
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static getStyleFast()I
    .registers 4

    .line 150
    sget-boolean v0, Laurabuyfix/AuraProgress;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/AuraProgress;->ensureInit()V

    .line 151
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Laurabuyfix/AuraProgress;->sLastPrefsCheckMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_2e

    .line 152
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/AuraProgress;->sLastPrefsCheckMs:J

    .line 154
    :try_start_1a
    invoke-static {}, Laurabuyfix/AuraProgress;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 155
    const-string v1, "style"

    sget v2, Laurabuyfix/AuraProgress;->sStyle:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Laurabuyfix/AuraProgress;->clampStyle(I)I

    move-result v0

    sput v0, Laurabuyfix/AuraProgress;->sStyle:I
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_2e

    .line 159
    :catchall_2e
    :cond_2e
    sget v0, Laurabuyfix/AuraProgress;->sStyle:I

    return v0
.end method

.method private static isAudioActive()Z
    .registers 3

    .line 356
    :try_start_0
    sget-object v0, Laurabuyfix/AuraProgress;->mActivityCheck:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_12

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Laurabuyfix/AuraProgress;->mActivityCheck:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return v0

    :catchall_12
    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method private static lerpColor(IIF)I
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    .line 584
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 585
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

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 586
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    add-float/2addr v2, v1

    float-to-int v2, v2

    .line 587
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v3, p0

    add-float/2addr v3, v1

    float-to-int p0, v3

    const/16 p1, 0xff

    .line 588
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p2, v0, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static onDraw(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 33

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 374
    const-string v2, "AuraProgress"

    .line 0
    const-string v3, "chap draw: "

    const-string v4, "wave draw: "

    .line 374
    invoke-static {}, Laurabuyfix/AuraProgress;->ensureInit()V

    const/4 v5, 0x0

    if-eqz v1, :cond_33e

    if-nez v0, :cond_14

    goto/16 :goto_33e

    :cond_14
    const v6, -0xc47a0b

    const/4 v7, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 381
    :try_start_1c
    sget-object v11, Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_1c .. :try_end_1e} :catchall_315

    if-nez v11, :cond_2a

    .line 382
    :try_start_20
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static {v11}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    sput-object v11, Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_2a

    .line 384
    :catchall_2a
    :cond_2a
    :try_start_2a
    sget-object v11, Laurabuyfix/AuraProgress;->sFrameState:Ljava/lang/Object;

    if-eqz v11, :cond_31

    invoke-static {v11}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_31

    .line 386
    :catchall_31
    :cond_31
    :try_start_31
    sget-object v11, Laurabuyfix/AuraProgress;->mDrawCtx:Ljava/lang/reflect/Method;

    invoke-virtual {v11, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_3a

    return v5

    .line 388
    :cond_3a
    sget-object v12, Laurabuyfix/AuraProgress;->mCanvas:Ljava/lang/reflect/Method;

    invoke-virtual {v12, v11, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_43

    return v5

    .line 390
    :cond_43
    sget-object v12, Laurabuyfix/AuraProgress;->mGetCanvas:Ljava/lang/reflect/Method;

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v12, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Canvas;
    :try_end_4f
    .catchall {:try_start_31 .. :try_end_4f} :catchall_315

    if-nez v11, :cond_52

    return v5

    .line 393
    :cond_52
    :try_start_52
    sget-object v12, Laurabuyfix/AuraProgress;->mSize:Ljava/lang/reflect/Method;

    invoke-virtual {v12, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    const/16 v0, 0x20

    shr-long v14, v12, v0

    long-to-int v0, v14

    .line 394
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    long-to-int v12, v12

    .line 395
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    cmpg-float v13, v0, v10

    if-lez v13, :cond_79

    cmpg-float v13, v12, v10

    if-gtz v13, :cond_75

    goto :goto_79

    :cond_75
    :goto_75
    move/from16 v24, v0

    move v15, v12

    goto :goto_84

    .line 397
    :cond_79
    :goto_79
    invoke-virtual {v11}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 398
    invoke-virtual {v11}, Landroid/graphics/Canvas;->getHeight()I

    move-result v12
    :try_end_82
    .catchall {:try_start_52 .. :try_end_82} :catchall_311

    int-to-float v12, v12

    goto :goto_75

    :goto_84
    cmpg-float v0, v24, v8

    if-lez v0, :cond_30f

    cmpg-float v0, v15, v8

    if-gtz v0, :cond_8e

    goto/16 :goto_30f

    .line 404
    :cond_8e
    :try_start_8e
    sget-object v0, Laurabuyfix/AuraProgress;->fJ:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 405
    sget-object v0, Laurabuyfix/AuraProgress;->fN:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v25

    const v0, 0x3b03126f    # 0.002f

    add-float/2addr v0, v14

    cmpl-float v0, v25, v0

    if-lez v0, :cond_b5

    move/from16 v26, v7

    goto :goto_b7

    :cond_b5
    move/from16 v26, v5

    .line 408
    :goto_b7
    sget-object v0, Laurabuyfix/AuraProgress;->mColA0:Ljava/lang/reflect/Method;

    sget-object v12, Laurabuyfix/AuraProgress;->fK:Ljava/lang/reflect/Field;

    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v9, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/AuraProgress;->colorToInt(Ljava/lang/Object;)I

    move-result v0

    .line 409
    sget-object v12, Laurabuyfix/AuraProgress;->mColA0:Ljava/lang/reflect/Method;

    sget-object v13, Laurabuyfix/AuraProgress;->fL:Ljava/lang/reflect/Field;

    invoke-virtual {v13, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v9, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Laurabuyfix/AuraProgress;->colorToInt(Ljava/lang/Object;)I

    move-result v12

    .line 410
    invoke-static {v0, v6}, Laurabuyfix/AuraProgress;->opaqueIfZero(II)I

    move-result v13

    .line 411
    invoke-static {v12, v13}, Laurabuyfix/AuraProgress;->opaqueIfZero(II)I

    move-result v6
    :try_end_ef
    .catchall {:try_start_8e .. :try_end_ef} :catchall_309

    .line 416
    :try_start_ef
    sget-object v0, Laurabuyfix/AuraProgress;->mIq6Get:Ljava/lang/reflect/Method;

    sget-object v12, Laurabuyfix/AuraProgress;->fP:Ljava/lang/reflect/Field;

    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v12, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 417
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v12, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_101
    .catchall {:try_start_ef .. :try_end_101} :catchall_104

    move/from16 v27, v0

    goto :goto_106

    :catchall_104
    move/from16 v27, v5

    .line 420
    :goto_106
    :try_start_106
    sput-boolean v27, Laurabuyfix/AuraProgress;->sDraggingNow:Z

    .line 421
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16
    :try_end_10c
    .catchall {:try_start_106 .. :try_end_10c} :catchall_304

    if-nez v27, :cond_128

    .line 422
    :try_start_10e
    sget-boolean v0, Laurabuyfix/AuraProgress;->sWasDragging:Z

    if-nez v0, :cond_128

    sget v0, Laurabuyfix/AuraProgress;->sLastProgress:F

    sub-float v0, v14, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0
    :try_end_11a
    .catchall {:try_start_10e .. :try_end_11a} :catchall_122

    const v12, 0x3da3d70a    # 0.08f

    cmpl-float v0, v0, v12

    if-lez v0, :cond_12a

    goto :goto_128

    :catchall_122
    move-exception v0

    move-object v9, v11

    move v6, v13

    move v4, v15

    goto/16 :goto_30c

    .line 423
    :cond_128
    :goto_128
    :try_start_128
    sput-wide v16, Laurabuyfix/AuraProgress;->sLastInteractMs:J

    .line 425
    :cond_12a
    sput v14, Laurabuyfix/AuraProgress;->sLastProgress:F

    .line 426
    sput-boolean v27, Laurabuyfix/AuraProgress;->sWasDragging:Z
    :try_end_12e
    .catchall {:try_start_128 .. :try_end_12e} :catchall_304

    .line 429
    :try_start_12e
    sget-object v0, Laurabuyfix/AuraProgress;->mX45H:Ljava/lang/reflect/Method;

    sget-object v12, Laurabuyfix/AuraProgress;->fR:Ljava/lang/reflect/Field;

    invoke-virtual {v12, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v12, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_139
    .catchall {:try_start_12e .. :try_end_139} :catchall_139

    .line 433
    :catchall_139
    :try_start_139
    invoke-static {}, Laurabuyfix/AuraProgress;->styleState()I

    move-result v9

    .line 434
    sget v0, Laurabuyfix/AuraProgress;->sLastStyle:I
    :try_end_13f
    .catchall {:try_start_139 .. :try_end_13f} :catchall_304

    if-eq v9, v0, :cond_14b

    .line 435
    :try_start_141
    sput v9, Laurabuyfix/AuraProgress;->sLastStyle:I
    :try_end_143
    .catchall {:try_start_141 .. :try_end_143} :catchall_122

    if-nez v9, :cond_147

    move v0, v7

    goto :goto_148

    :cond_147
    move v0, v5

    .line 437
    :goto_148
    :try_start_148
    invoke-static {v1, v0}, Laurabuyfix/AuraProgress;->syncNativeOff(Ljava/lang/Object;Z)V
    :try_end_14b
    .catchall {:try_start_148 .. :try_end_14b} :catchall_14b

    .line 442
    :catchall_14b
    :cond_14b
    :try_start_14b
    sput-wide v16, Laurabuyfix/AuraProgress;->sLastDrawMs:J

    .line 443
    invoke-static {}, Laurabuyfix/AuraProgress;->stepAnimations()V

    .line 444
    invoke-static {}, Laurabuyfix/AuraProgress;->scheduleFrames()V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v28, v15, v0

    const v0, 0x4099999a    # 4.8f

    .line 447
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v12, 0x404ccccd    # 3.2f

    invoke-static {v12}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v12

    const/high16 v16, 0x41300000    # 11.0f

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v8

    const v16, 0x3f4ccccd    # 0.8f

    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v16

    sub-float v5, v28, v16

    invoke-static {v8, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v12, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v5}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v8

    add-float/2addr v0, v8

    const v8, 0x3df5c28f    # 0.12f

    mul-float v8, v8, v24

    .line 448
    invoke-static {v0, v8}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v8, v24, v0

    sub-float v12, v8, v0

    const v16, 0x3ecccccd    # 0.4f

    mul-float v16, v16, v24

    cmpg-float v12, v12, v16

    if-gez v12, :cond_1a5

    move v8, v10

    move/from16 v29, v24

    goto :goto_1a8

    :cond_1a5
    move/from16 v29, v8

    move v8, v0

    .line 456
    :goto_1a8
    sget v0, Laurabuyfix/AuraProgress;->sDragSmooth:F

    const v12, 0x3f87ae14    # 1.06f

    invoke-static {v12, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 458
    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    .line 459
    invoke-static {v5}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    neg-float v0, v0

    mul-float/2addr v0, v12

    invoke-virtual {v11, v10, v0}, Landroid/graphics/Canvas;->translate(FF)V
    :try_end_1c1
    .catchall {:try_start_14b .. :try_end_1c1} :catchall_304

    .line 462
    :try_start_1c1
    invoke-static {}, Laurabuyfix/ProgressEnhance;->waveEnabled()Z

    move-result v0

    if-eqz v0, :cond_1f5

    const/high16 v0, 0x42180000    # 38.0f

    .line 463
    invoke-static {v0}, Laurabuyfix/AuraProgress;->dp(F)F

    move-result v0

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v5, v15

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v16

    sget v22, Laurabuyfix/AuraProgress;->sLevelSmooth:F
    :try_end_1d7
    .catchall {:try_start_1c1 .. :try_end_1d7} :catchall_1fc

    move v5, v12

    move-object v12, v11

    move v10, v13

    move v13, v8

    move/from16 v30, v14

    move/from16 v14, v29

    move/from16 p1, v15

    move/from16 v15, v28

    move/from16 v17, v30

    move/from16 v18, v25

    move/from16 v19, v26

    move/from16 v20, v10

    move/from16 v21, v6

    move/from16 v23, v5

    :try_start_1ef
    invoke-static/range {v12 .. v23}, Laurabuyfix/ProgressEnhance;->drawWaveform(Landroid/graphics/Canvas;FFFFFFZIIFF)V
    :try_end_1f2
    .catchall {:try_start_1ef .. :try_end_1f2} :catchall_1f3

    goto :goto_212

    :catchall_1f3
    move-exception v0

    goto :goto_203

    :cond_1f5
    move v5, v12

    move v10, v13

    move/from16 v30, v14

    move/from16 p1, v15

    goto :goto_212

    :catchall_1fc
    move-exception v0

    move v5, v12

    move v10, v13

    move/from16 v30, v14

    move/from16 p1, v15

    .line 466
    :goto_203
    :try_start_203
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_212
    if-eqz v9, :cond_293

    if-eq v9, v7, :cond_27d

    const/4 v0, 0x2

    if-eq v9, v0, :cond_267

    const/4 v0, 0x3

    if-eq v9, v0, :cond_24d

    const/4 v0, 0x4

    if-eq v9, v0, :cond_236

    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v25

    move/from16 v18, v26

    move/from16 v19, v10

    move/from16 v20, v6

    move/from16 v21, v5

    .line 486
    invoke-static/range {v12 .. v21}, Laurabuyfix/AuraProgress;->drawClassic(Landroid/graphics/Canvas;FFFFFZIIF)V

    goto/16 :goto_2a8

    :cond_236
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v25

    move/from16 v18, v26

    move/from16 v19, v10

    move/from16 v20, v6

    move/from16 v21, v5

    .line 483
    invoke-static/range {v12 .. v21}, Laurabuyfix/AuraProgress;->drawTicks(Landroid/graphics/Canvas;FFFFFZIIF)V

    goto/16 :goto_2a8

    :cond_24d
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, p1

    move/from16 v17, v30

    move/from16 v18, v25

    move/from16 v19, v26

    move/from16 v20, v10

    move/from16 v21, v6

    move/from16 v22, v5

    move/from16 v23, v27

    .line 480
    invoke-static/range {v12 .. v23}, Laurabuyfix/AuraProgress;->drawRhythm(Landroid/graphics/Canvas;FFFFFFZIIFZ)V

    goto :goto_2a8

    :cond_267
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v25

    move/from16 v18, v26

    move/from16 v19, v10

    move/from16 v20, v6

    move/from16 v21, v5

    .line 477
    invoke-static/range {v12 .. v21}, Laurabuyfix/AuraProgress;->drawCapsule(Landroid/graphics/Canvas;FFFFFZIIF)V

    goto :goto_2a8

    :cond_27d
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v25

    move/from16 v18, v26

    move/from16 v19, v10

    move/from16 v20, v6

    move/from16 v21, v5

    .line 474
    invoke-static/range {v12 .. v21}, Laurabuyfix/AuraProgress;->drawFlowGlow(Landroid/graphics/Canvas;FFFFFZIIF)V

    goto :goto_2a8

    :cond_293
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v25

    move/from16 v18, v26

    move/from16 v19, v10

    move/from16 v20, v6

    move/from16 v21, v5

    .line 471
    invoke-static/range {v12 .. v21}, Laurabuyfix/AuraProgress;->drawClassic(Landroid/graphics/Canvas;FFFFFZIIF)V
    :try_end_2a8
    .catchall {:try_start_203 .. :try_end_2a8} :catchall_2fb

    .line 491
    :goto_2a8
    :try_start_2a8
    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result v0
    :try_end_2ac
    .catchall {:try_start_2a8 .. :try_end_2ac} :catchall_2c9

    if-eqz v0, :cond_2c6

    move/from16 v4, p1

    .line 492
    :try_start_2b0
    invoke-static {v9, v4, v5}, Laurabuyfix/AuraProgress;->currentTrackThickness(IFF)F

    move-result v16

    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v17, v30

    move/from16 v18, v10

    move/from16 v19, v6

    .line 493
    invoke-static/range {v12 .. v19}, Laurabuyfix/ProgressEnhance;->drawChapters(Landroid/graphics/Canvas;FFFFFII)V
    :try_end_2c3
    .catchall {:try_start_2b0 .. :try_end_2c3} :catchall_2c4

    goto :goto_2db

    :catchall_2c4
    move-exception v0

    goto :goto_2cc

    :cond_2c6
    move/from16 v4, p1

    goto :goto_2db

    :catchall_2c9
    move-exception v0

    move/from16 v4, p1

    .line 496
    :goto_2cc
    :try_start_2cc
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2db
    const v0, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v5, v0

    if-gtz v0, :cond_2e4

    if-eqz v27, :cond_2f5

    :cond_2e4
    move-object v12, v11

    move v13, v8

    move/from16 v14, v29

    move/from16 v15, v28

    move/from16 v16, v30

    move/from16 v17, v10

    move/from16 v18, v6

    move/from16 v19, v5

    .line 500
    invoke-static/range {v12 .. v19}, Laurabuyfix/AuraProgress;->drawDragLanding(Landroid/graphics/Canvas;FFFFIIF)V
    :try_end_2f5
    .catchall {:try_start_2cc .. :try_end_2f5} :catchall_2f9

    .line 503
    :cond_2f5
    :try_start_2f5
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    return v7

    :catchall_2f9
    move-exception v0

    goto :goto_2fe

    :catchall_2fb
    move-exception v0

    move/from16 v4, p1

    :goto_2fe
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 504
    throw v0
    :try_end_302
    .catchall {:try_start_2f5 .. :try_end_302} :catchall_302

    :catchall_302
    move-exception v0

    goto :goto_307

    :catchall_304
    move-exception v0

    move v10, v13

    move v4, v15

    :goto_307
    move v6, v10

    goto :goto_30b

    :catchall_309
    move-exception v0

    move v4, v15

    :goto_30b
    move-object v9, v11

    :goto_30c
    move/from16 v10, v24

    goto :goto_317

    :cond_30f
    :goto_30f
    move v1, v5

    return v1

    :catchall_311
    move-exception v0

    move v4, v10

    move-object v9, v11

    goto :goto_317

    :catchall_315
    move-exception v0

    move v4, v10

    .line 507
    :goto_317
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "onDraw err: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v9, :cond_33c

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v10, v2

    if-lez v0, :cond_33c

    cmpl-float v0, v4, v2

    if-lez v0, :cond_33c

    .line 509
    :try_start_334
    invoke-static/range {p0 .. p0}, Laurabuyfix/AuraProgress;->progFromField(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v9, v10, v4, v0, v6}, Laurabuyfix/AuraProgress;->drawEmergency(Landroid/graphics/Canvas;FFFI)V
    :try_end_33b
    .catchall {:try_start_334 .. :try_end_33b} :catchall_33b

    :catchall_33b
    return v7

    :cond_33c
    const/4 v1, 0x0

    return v1

    :cond_33e
    :goto_33e
    move v1, v5

    return v1
.end method

.method public static onSelect()Ljava/lang/Object;
    .registers 1

    .line 212
    sget-object v0, Laurabuyfix/AuraProgress;->styleObj:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/AuraProgress;->onSelect(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static onSelect(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 216
    sput-object p0, Laurabuyfix/AuraProgress;->styleObj:Ljava/lang/Object;

    .line 217
    sget-object p0, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;

    if-nez p0, :cond_14

    .line 219
    :try_start_6
    invoke-static {}, Laurabuyfix/AuraProgress;->getStyleFast()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_14

    .line 224
    :catchall_14
    :cond_14
    :try_start_14
    new-instance p0, Laurabuyfix/AuraProgress$1;

    invoke-direct {p0}, Laurabuyfix/AuraProgress$1;-><init>()V

    invoke-static {p0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_1e

    return-object p0

    :catchall_1e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static opaqueIfZero(II)I
    .registers 3

    if-eqz p0, :cond_8

    ushr-int/lit8 v0, p0, 0x18

    if-nez v0, :cond_7

    goto :goto_8

    :cond_7
    return p0

    :cond_8
    :goto_8
    const/high16 p0, -0x1000000

    or-int/2addr p0, p1

    return p0
.end method

.method public static options()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    sget-object v0, Laurabuyfix/AuraProgress;->OPTIONS:Ljava/util/List;

    return-object v0
.end method

.method public static pcmNeeded()Z
    .registers 4

    .line 68
    invoke-static {}, Laurabuyfix/AuraProgress;->ensureInit()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x3

    .line 70
    :try_start_6
    sget v3, Laurabuyfix/AuraProgress;->sStyle:I

    if-eq v3, v2, :cond_16

    invoke-static {}, Laurabuyfix/ProgressEnhance;->waveEnabled()Z

    move-result v3

    if-nez v3, :cond_16

    invoke-static {}, Laurabuyfix/ProgressEnhance;->chapterEnabled()Z

    move-result v2
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_18

    if-eqz v2, :cond_17

    :cond_16
    move v0, v1

    :cond_17
    return v0

    .line 72
    :catchall_18
    sget v3, Laurabuyfix/AuraProgress;->sStyle:I

    if-ne v3, v2, :cond_1d

    move v0, v1

    :cond_1d
    return v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 145
    invoke-static {}, Laurabuyfix/AuraProgress;->appContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_f

    .line 146
    :cond_8
    const-string v1, "aura_qq_progress"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method private static progFromField(Ljava/lang/Object;)F
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    .line 518
    :try_start_3
    sget-object v1, Laurabuyfix/AuraProgress;->fJ:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_1c

    .line 519
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    .line 520
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1c

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1c

    return p0

    :catchall_1c
    :cond_1c
    return v0
.end method

.method public static scheduleFrames()V
    .registers 2

    .line 284
    sget-boolean v0, Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 285
    sput-boolean v0, Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z

    .line 287
    :try_start_8
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    new-instance v1, Laurabuyfix/AuraProgress$2;

    invoke-direct {v1}, Laurabuyfix/AuraProgress$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_15

    goto :goto_18

    :catchall_15
    const/4 v0, 0x0

    .line 308
    sput-boolean v0, Laurabuyfix/AuraProgress;->sFrameLoopPosted:Z

    :goto_18
    return-void
.end method

.method public static setStyle(I)V
    .registers 3

    .line 165
    invoke-static {p0}, Laurabuyfix/AuraProgress;->clampStyle(I)I

    move-result p0

    sput p0, Laurabuyfix/AuraProgress;->sStyle:I

    .line 167
    :try_start_6
    invoke-static {}, Laurabuyfix/AuraProgress;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 168
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "style"

    sget v1, Laurabuyfix/AuraProgress;->sStyle:I

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1b

    .line 172
    :catchall_1b
    :cond_1b
    :try_start_1b
    sget-object p0, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;

    if-eqz p0, :cond_28

    sget v0, Laurabuyfix/AuraProgress;->sStyle:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_28

    .line 175
    :catchall_28
    :cond_28
    sget-object p0, Laurabuyfix/AuraProgress;->styleObj:Ljava/lang/Object;

    sget v0, Laurabuyfix/AuraProgress;->sStyle:I

    if-nez v0, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    invoke-static {p0, v0}, Laurabuyfix/AuraProgress;->syncNativeOff(Ljava/lang/Object;Z)V

    .line 176
    invoke-static {}, Laurabuyfix/AuraProgress;->scheduleFrames()V

    return-void
.end method

.method private static solid(Landroid/graphics/Paint;I)V
    .registers 3

    const/4 v0, 0x0

    .line 592
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 593
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 594
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public static stepAnimations()V
    .registers 13

    .line 313
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 314
    sget-wide v2, Laurabuyfix/AuraProgress;->sLastFrameMs:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_10

    const v2, 0x3c83126f    # 0.016f

    goto :goto_24

    :cond_10
    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 315
    :goto_24
    sput-wide v0, Laurabuyfix/AuraProgress;->sLastFrameMs:J

    .line 316
    sget v3, Laurabuyfix/AuraProgress;->sPhaseSec:F

    add-float/2addr v3, v2

    sput v3, Laurabuyfix/AuraProgress;->sPhaseSec:F

    const v4, 0x461c4000    # 10000.0f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_35

    sub-float/2addr v3, v4

    .line 317
    sput v3, Laurabuyfix/AuraProgress;->sPhaseSec:F

    .line 318
    :cond_35
    sget v3, Laurabuyfix/AuraProgress;->sFlowScanPhase:F

    sget v4, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v5

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v4, v6

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    rem-float/2addr v3, v4

    sput v3, Laurabuyfix/AuraProgress;->sFlowScanPhase:F

    .line 320
    invoke-static {}, Laurabuyfix/AuraProgress;->isAudioActive()Z

    move-result v3

    const/4 v6, 0x0

    if-eqz v3, :cond_50

    move v3, v4

    goto :goto_51

    :cond_50
    move v3, v6

    .line 321
    :goto_51
    sget v7, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    sub-float/2addr v3, v7

    neg-float v8, v2

    float-to-double v9, v8

    const-wide v11, 0x3fd3333333333333L    # 0.3

    div-double v11, v9, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v11, v11

    sub-float v11, v4, v11

    mul-float/2addr v3, v11

    add-float/2addr v7, v3

    sput v7, Laurabuyfix/AuraProgress;->sActivitySmooth:F

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v7, v3

    .line 325
    :try_start_6c
    sget-object v3, Laurabuyfix/AuraProgress$AudioLevelHolder;->mLevel:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_7e

    .line 326
    sget-object v3, Laurabuyfix/AuraProgress$AudioLevelHolder;->mLevel:Ljava/lang/reflect/Method;

    const/4 v11, 0x0

    invoke-virtual {v3, v11, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3
    :try_end_7d
    .catchall {:try_start_6c .. :try_end_7d} :catchall_7e

    move v7, v3

    .line 330
    :catchall_7e
    :cond_7e
    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 331
    sget v7, Laurabuyfix/AuraProgress;->sLevelSmooth:F

    sub-float/2addr v3, v7

    const-wide v11, 0x3fb999999999999aL    # 0.1

    div-double v11, v9, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v11, v11

    sub-float v11, v4, v11

    mul-float/2addr v3, v11

    add-float/2addr v7, v3

    sput v7, Laurabuyfix/AuraProgress;->sLevelSmooth:F

    .line 333
    sget-boolean v3, Laurabuyfix/AuraProgress;->sDraggingNow:Z

    if-eqz v3, :cond_bf

    .line 334
    sget v2, Laurabuyfix/AuraProgress;->sDragSmooth:F

    sub-float v3, v4, v2

    const-wide v11, 0x3fb1eb851eb851ecL    # 0.07

    div-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    double-to-float v7, v9

    sub-float v7, v4, v7

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    sput v2, Laurabuyfix/AuraProgress;->sDragSmooth:F

    .line 335
    sput v6, Laurabuyfix/AuraProgress;->sDragVel:F

    .line 336
    sget v3, Laurabuyfix/AuraProgress;->sDragSmoothMax:F

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Laurabuyfix/AuraProgress;->sDragSmoothMax:F

    goto :goto_f4

    .line 340
    :cond_bf
    sget v3, Laurabuyfix/AuraProgress;->sDragVel:F

    sget v7, Laurabuyfix/AuraProgress;->sDragSmooth:F

    sub-float v9, v6, v7

    const v10, 0x44908000    # 1156.0f

    mul-float/2addr v9, v10

    const v10, 0x4230cccc    # 44.199997f

    mul-float/2addr v10, v3

    sub-float/2addr v9, v10

    mul-float/2addr v9, v2

    add-float/2addr v3, v9

    sput v3, Laurabuyfix/AuraProgress;->sDragVel:F

    mul-float/2addr v3, v2

    add-float/2addr v7, v3

    .line 341
    sput v7, Laurabuyfix/AuraProgress;->sDragSmooth:F

    .line 342
    sget v3, Laurabuyfix/AuraProgress;->sDragSmoothMax:F

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v2, v9

    sub-float v2, v4, v2

    mul-float/2addr v3, v2

    sput v3, Laurabuyfix/AuraProgress;->sDragSmoothMax:F

    const v2, -0x4270a3d7    # -0.07f

    cmpg-float v3, v7, v2

    if-gez v3, :cond_e9

    .line 343
    sput v2, Laurabuyfix/AuraProgress;->sDragSmooth:F

    .line 344
    :cond_e9
    sget v2, Laurabuyfix/AuraProgress;->sDragSmooth:F

    const v3, 0x3f8a3d71    # 1.08f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_f4

    sput v3, Laurabuyfix/AuraProgress;->sDragSmooth:F

    .line 347
    :cond_f4
    :goto_f4
    sget v2, Laurabuyfix/AuraProgress;->sStyle:I

    if-eqz v2, :cond_104

    sget v2, Laurabuyfix/AuraProgress;->sStyle:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_104

    sget v2, Laurabuyfix/AuraProgress;->sStyle:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_103

    goto :goto_104

    :cond_103
    move v5, v6

    .line 348
    :cond_104
    :goto_104
    sget-boolean v2, Laurabuyfix/AuraProgress;->sDraggingNow:Z

    if-nez v2, :cond_117

    invoke-static {}, Laurabuyfix/AuraProgress;->isAudioActive()Z

    move-result v2

    if-eqz v2, :cond_117

    sget-wide v2, Laurabuyfix/AuraProgress;->sLastInteractMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_118

    :cond_117
    move v5, v4

    .line 349
    :cond_118
    sget v0, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    cmpl-float v1, v5, v0

    if-lez v1, :cond_122

    const v1, 0x3d0f5c29    # 0.035f

    goto :goto_125

    :cond_122
    const v1, 0x3e6147ae    # 0.22f

    :goto_125
    sub-float v2, v5, v0

    div-float/2addr v8, v1

    float-to-double v6, v8

    .line 350
    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v1, v6

    sub-float/2addr v4, v1

    mul-float/2addr v2, v4

    add-float/2addr v0, v2

    sput v0, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    sub-float v0, v5, v0

    .line 351
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_142

    sput v5, Laurabuyfix/AuraProgress;->sKnobAlpha:F

    :cond_142
    return-void
.end method

.method public static styleState()I
    .registers 2

    .line 182
    sget-object v0, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;

    if-eqz v0, :cond_13

    .line 184
    :try_start_4
    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 185
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_13

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_13

    return v0

    .line 189
    :catchall_13
    :cond_13
    invoke-static {}, Laurabuyfix/AuraProgress;->getStyleFast()I

    move-result v0

    return v0
.end method

.method public static styleState(Ljava/lang/Object;)I
    .registers 4

    .line 193
    sput-object p0, Laurabuyfix/AuraProgress;->styleObj:Ljava/lang/Object;

    .line 194
    invoke-static {}, Laurabuyfix/AuraProgress;->getStyleFast()I

    move-result v0

    .line 195
    sget-object v1, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;

    if-nez v1, :cond_15

    .line 197
    :try_start_a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraProgress;->styleStateState:Ljava/lang/Object;

    goto :goto_27

    .line 202
    :cond_15
    invoke-static {v1}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 203
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_27

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Laurabuyfix/AuraProgress;->clampStyle(I)I

    move-result v0
    :try_end_27
    .catchall {:try_start_a .. :try_end_27} :catchall_27

    :catchall_27
    :cond_27
    :goto_27
    if-nez v0, :cond_2b

    const/4 v1, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    .line 207
    :goto_2c
    invoke-static {p0, v1}, Laurabuyfix/AuraProgress;->syncNativeOff(Ljava/lang/Object;Z)V

    return v0
.end method

.method public static syncNativeOff(Ljava/lang/Object;Z)V
    .registers 5

    if-nez p0, :cond_a

    .line 258
    sget-object v0, Laurabuyfix/AuraProgress;->sLi0Ref:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    :cond_a
    if-eqz p0, :cond_13

    .line 259
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/AuraProgress;->sLi0Ref:Ljava/lang/ref/WeakReference;

    :cond_13
    if-nez p0, :cond_16

    return-void

    .line 261
    :cond_16
    sget-boolean v0, Laurabuyfix/AuraProgress;->sNativeSynced:Z

    if-eqz v0, :cond_1c

    if-eqz p1, :cond_8d

    .line 263
    :cond_1c
    :try_start_1c
    sget-object p1, Laurabuyfix/AuraProgress;->cGn4:Ljava/lang/reflect/Constructor;

    const/4 v0, 0x1

    if-nez p1, :cond_57

    .line 264
    const-string p1, "gn4"

    invoke-static {p1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 265
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 266
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 267
    sput-object v1, Laurabuyfix/AuraProgress;->cGn4:Ljava/lang/reflect/Constructor;

    .line 268
    const-string v1, "j"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    sput-object p1, Laurabuyfix/AuraProgress;->fGn4J:Ljava/lang/reflect/Field;

    .line 269
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "M"

    const-string v2, "nc2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 270
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 271
    sput-object p1, Laurabuyfix/AuraProgress;->mLi0M:Ljava/lang/reflect/Method;

    .line 273
    :cond_57
    sget-object p1, Laurabuyfix/AuraProgress;->cGn4:Ljava/lang/reflect/Constructor;

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 274
    sget-object v1, Laurabuyfix/AuraProgress;->fGn4J:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 275
    sget-object v1, Laurabuyfix/AuraProgress;->mLi0M:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    sput-boolean v0, Laurabuyfix/AuraProgress;->sNativeSynced:Z
    :try_end_78
    .catchall {:try_start_1c .. :try_end_78} :catchall_79

    goto :goto_8d

    :catchall_79
    move-exception p0

    .line 278
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "syncNativeOff err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraProgress"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8d
    :goto_8d
    return-void
.end method

.method private static withAlpha(II)I
    .registers 4

    const/16 v0, 0xff

    .line 579
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 580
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
