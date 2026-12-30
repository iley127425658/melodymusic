.class public final Laurabuyfix/AuraViz;
.super Ljava/lang/Object;
.source "AuraViz.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraViz$VizView;
    }
.end annotation


# static fields
.field private static final BAND_HI:[I

.field private static final BAND_LO:[I

.field private static final COS_T:[F

.field private static final DEFAULT_COL_A:I = -0x85b3

.field private static final DEFAULT_COL_B:I = -0x9cb8

.field private static final FFT_N:I = 0x800

.field private static final FFT_SCRATCH:[F

.field private static final FS:F = 24000.0f

.field private static final GROUP_KEY:I = 0x5a170085

.field private static final GROUP_KEY_SETTINGS:I = 0x5a170086

.field private static final HANN:[F

.field private static final KEY_AMP:Ljava/lang/String; = "amplitude_pct"

.field private static final KEY_POS:Ljava/lang/String; = "pos_mode"

.field private static final KEY_RENDER:Ljava/lang/String; = "render_mode"

.field private static final KEY_STYLE:Ljava/lang/String; = "style_mode"

.field private static final KEY_STYLE_V2:Ljava/lang/String; = "style_v2"

.field private static final KEY_STYLE_V3:Ljava/lang/String; = "style_v3"

.field private static final NB:I = 0x30

.field private static final POS_NAMES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "aura_audio_viz"

.field private static final RENDER_NAMES:[Ljava/lang/String;

.field private static final REV:[I

.field private static final SIN_T:[F

.field private static final STYLE_NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AuraViz"

.field private static final WAVE_N:I = 0x80

.field private static fAudioColA:Ljava/lang/reflect/Field;

.field private static fAudioColB:Ljava/lang/reflect/Field;

.field private static mAudioIsOn:Ljava/lang/reflect/Method;

.field private static mAudioIsOnFast:Ljava/lang/reflect/Method;

.field private static mAudioTickCover:Ljava/lang/reflect/Method;

.field private static mComposerK:Ljava/lang/reflect/Method;

.field private static mCoordsSize:Ljava/lang/reflect/Method;

.field private static mH21e:Ljava/lang/reflect/Method;

.field private static mMatrixToWindow:Ljava/lang/reflect/Method;

.field private static mModThen:Ljava/lang/reflect/Method;

.field private static mOnGloballyPos:Ljava/lang/reflect/Method;

.field private static mPf2d:Ljava/lang/reflect/Method;

.field private static mUl2z0:Ljava/lang/reflect/Method;

.field private static volatile sAmpCb:Ljava/lang/Object;

.field private static volatile sAmpPct:I

.field private static sAmpRange:Ljava/lang/Object;

.field private static volatile sAmpState:Ljava/lang/Object;

.field private static final sAnchor:[[F

.field private static final sAnchorMs:[J

.field private static sAudioReflTried:Z

.field private static sAudioVizCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sCachedTrackObj:Ljava/lang/Object;

.field private static sChannels:I

.field private static sCvCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sEncoding:I

.field private static sFieldEncoding:Ljava/lang/reflect/Field;

.field private static sFieldFormat:Ljava/lang/reflect/Field;

.field private static sFieldTrack:Ljava/lang/reflect/Field;

.field private static volatile sIgnoredLabelCount:I

.field private static final sIm:[F

.field private static volatile sInited:Z

.field private static final sLabeledCbs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastAcceptedLabel:Ljava/lang/String;

.field private static volatile sLastIgnoredLabel:Ljava/lang/String;

.field private static sLastKickMs:J

.field private static volatile sLastPcmMs:J

.field private static sLastTrackInfoMs:J

.field private static sModBase:Ljava/lang/Object;

.field private static final sPcmLock:Ljava/lang/Object;

.field private static final sPcmRing:[F

.field private static sPcmWrite:I

.field private static volatile sPosCb:Ljava/lang/Object;

.field private static volatile sPosList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPosMode:I

.field private static volatile sPosState:Ljava/lang/Object;

.field private static final sRawBands:[F

.field private static final sRe:[F

.field private static volatile sRenderCb:Ljava/lang/Object;

.field private static volatile sRenderList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sRenderMode:I

.field private static volatile sRenderState:Ljava/lang/Object;

.field private static sResampPos:D

.field private static final sResampTmp:[F

.field private static sSampleRate:I

.field private static volatile sStyleCb:Ljava/lang/Object;

.field private static volatile sStyleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sStyleMode:I

.field private static volatile sStyleState:Ljava/lang/Object;

.field private static final sTagCbs:[Ljava/lang/Object;

.field private static volatile sTargetBase:I

.field private static volatile sTargetColA:I

.field private static volatile sTargetColB:I

.field private static volatile sTargetMid:I

.field private static volatile sTargetTip:I

.field private static volatile sTrackLabelForNextWrap:Ljava/lang/String;

.field private static volatile sViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/AuraViz$VizView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 45
    const-string v0, "\u8fdb\u5ea6\u6761\u4e0a\u65b9"

    const-string v1, "\u8fdb\u5ea6\u6761\u4e0a\u4e0b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->POS_NAMES:[Ljava/lang/String;

    .line 46
    const-string v0, "\u7fe1\u7fe0\u6d41\u5149"

    const-string v1, "\u7eaf\u767d\u51c0\u900f"

    const-string v2, "\u5c01\u9762\u9b54\u6cd5\u8272"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->RENDER_NAMES:[Ljava/lang/String;

    .line 47
    const-string v0, "\u7c92\u5b50\u6d41\u4f53"

    const-string v1, "\u66f2\u7ebf\u6ce2\u5f62"

    const-string v2, "\u5706\u89d2\u67f1\u5f8b\u52a8"

    const-string v3, "LED\u65b9\u683c\u9891\u8c31"

    const-string v4, "\u73af\u5f62\u5f8b\u52a8"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->STYLE_NAMES:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 49
    sput v0, Laurabuyfix/AuraViz;->sPosMode:I

    const/16 v1, 0x64

    .line 50
    sput v1, Laurabuyfix/AuraViz;->sAmpPct:I

    .line 51
    sput v0, Laurabuyfix/AuraViz;->sRenderMode:I

    const/4 v1, 0x4

    .line 52
    sput v1, Laurabuyfix/AuraViz;->sStyleMode:I

    .line 53
    sput-boolean v0, Laurabuyfix/AuraViz;->sInited:Z

    const v2, -0x85b3

    .line 74
    sput v2, Laurabuyfix/AuraViz;->sTargetColA:I

    const v2, -0x9cb8

    .line 75
    sput v2, Laurabuyfix/AuraViz;->sTargetColB:I

    const v2, -0xc47d0a

    .line 76
    sput v2, Laurabuyfix/AuraViz;->sTargetBase:I

    const v2, -0x9d490a

    .line 77
    sput v2, Laurabuyfix/AuraViz;->sTargetMid:I

    const v2, -0x631f01

    .line 78
    sput v2, Laurabuyfix/AuraViz;->sTargetTip:I

    const/16 v2, 0x800

    .line 87
    new-array v3, v2, [F

    sput-object v3, Laurabuyfix/AuraViz;->HANN:[F

    const/16 v3, 0x400

    .line 88
    new-array v4, v3, [F

    sput-object v4, Laurabuyfix/AuraViz;->COS_T:[F

    .line 89
    new-array v4, v3, [F

    sput-object v4, Laurabuyfix/AuraViz;->SIN_T:[F

    .line 90
    new-array v4, v2, [I

    sput-object v4, Laurabuyfix/AuraViz;->REV:[I

    const/16 v4, 0x30

    .line 91
    new-array v5, v4, [I

    sput-object v5, Laurabuyfix/AuraViz;->BAND_LO:[I

    .line 92
    new-array v5, v4, [I

    sput-object v5, Laurabuyfix/AuraViz;->BAND_HI:[I

    .line 93
    new-array v5, v2, [F

    sput-object v5, Laurabuyfix/AuraViz;->FFT_SCRATCH:[F

    move v5, v0

    :goto_70
    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    const/4 v8, 0x1

    if-ge v5, v2, :cond_a4

    .line 97
    sget-object v9, Laurabuyfix/AuraViz;->HANN:[F

    int-to-double v10, v5

    mul-double/2addr v10, v6

    const-wide v6, 0x409ffc0000000000L    # 2047.0

    div-double/2addr v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v10

    sub-double/2addr v10, v6

    double-to-float v6, v10

    aput v6, v9, v5

    move v6, v0

    move v7, v6

    move v9, v5

    :goto_90
    const/16 v10, 0xb

    if-ge v6, v10, :cond_9d

    shl-int/lit8 v7, v7, 0x1

    and-int/lit8 v10, v9, 0x1

    or-int/2addr v7, v10

    shr-int/2addr v9, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_90

    .line 104
    :cond_9d
    sget-object v6, Laurabuyfix/AuraViz;->REV:[I

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_70

    :cond_a4
    move v5, v0

    :goto_a5
    if-ge v5, v3, :cond_c2

    int-to-double v9, v5

    mul-double/2addr v9, v6

    const-wide/high16 v11, 0x40a0000000000000L    # 2048.0

    div-double/2addr v9, v11

    .line 108
    sget-object v11, Laurabuyfix/AuraViz;->COS_T:[F

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    aput v12, v11, v5

    .line 109
    sget-object v11, Laurabuyfix/AuraViz;->SIN_T:[F

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    neg-double v9, v9

    double-to-float v9, v9

    aput v9, v11, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_a5

    :cond_c2
    const/high16 v5, 0x438c0000    # 280.0f

    float-to-double v5, v5

    const-wide v9, 0x3f95555555555555L    # 0.020833333333333332

    .line 114
    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    move v6, v0

    :goto_d0
    if-ge v6, v4, :cond_10d

    float-to-double v9, v5

    int-to-double v11, v6

    .line 116
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    double-to-float v7, v9

    const/high16 v9, 0x42200000    # 40.0f

    mul-float/2addr v9, v7

    mul-float v7, v9, v5

    const v10, 0x413b8000    # 11.71875f

    div-float/2addr v9, v10

    float-to-double v11, v9

    .line 118
    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v9, v11

    div-float/2addr v7, v10

    float-to-double v10, v7

    .line 119
    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v7, v10

    if-ge v9, v8, :cond_f2

    move v9, v8

    :cond_f2
    if-gt v7, v9, :cond_f6

    add-int/lit8 v7, v9, 0x1

    :cond_f6
    const/16 v10, 0x3ff

    if-le v7, v10, :cond_fb

    move v7, v10

    :cond_fb
    if-lt v9, v7, :cond_ff

    add-int/lit8 v9, v7, -0x1

    :cond_ff
    if-ge v9, v8, :cond_102

    move v9, v8

    .line 125
    :cond_102
    sget-object v10, Laurabuyfix/AuraViz;->BAND_LO:[I

    aput v9, v10, v6

    .line 126
    sget-object v9, Laurabuyfix/AuraViz;->BAND_HI:[I

    aput v7, v9, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_d0

    :cond_10d
    const/16 v5, 0x1000

    .line 131
    new-array v5, v5, [F

    sput-object v5, Laurabuyfix/AuraViz;->sPcmRing:[F

    .line 132
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sput-object v5, Laurabuyfix/AuraViz;->sPcmLock:Ljava/lang/Object;

    .line 133
    sput v0, Laurabuyfix/AuraViz;->sPcmWrite:I

    const-wide/16 v5, 0x0

    .line 134
    sput-wide v5, Laurabuyfix/AuraViz;->sLastPcmMs:J

    const-wide/16 v9, 0x0

    .line 135
    sput-wide v9, Laurabuyfix/AuraViz;->sResampPos:D

    .line 136
    sput-wide v5, Laurabuyfix/AuraViz;->sLastKickMs:J

    const/4 v7, 0x2

    .line 143
    sput v7, Laurabuyfix/AuraViz;->sChannels:I

    .line 144
    sput v7, Laurabuyfix/AuraViz;->sEncoding:I

    const v9, 0xbb80

    .line 145
    sput v9, Laurabuyfix/AuraViz;->sSampleRate:I

    .line 146
    sput-wide v5, Laurabuyfix/AuraViz;->sLastTrackInfoMs:J

    .line 149
    new-array v5, v2, [F

    sput-object v5, Laurabuyfix/AuraViz;->sRe:[F

    .line 150
    new-array v2, v2, [F

    sput-object v2, Laurabuyfix/AuraViz;->sIm:[F

    .line 154
    new-array v2, v7, [I

    aput v1, v2, v8

    const/4 v1, 0x5

    aput v1, v2, v0

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[F

    sput-object v2, Laurabuyfix/AuraViz;->sAnchor:[[F

    .line 155
    new-array v2, v1, [J

    sput-object v2, Laurabuyfix/AuraViz;->sAnchorMs:[J

    .line 164
    new-instance v2, Ljava/lang/ref/WeakReference;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;

    .line 173
    sput-boolean v0, Laurabuyfix/AuraViz;->sAudioReflTried:Z

    .line 415
    new-array v2, v3, [F

    sput-object v2, Laurabuyfix/AuraViz;->sResampTmp:[F

    .line 528
    const-string v2, ""

    sput-object v2, Laurabuyfix/AuraViz;->sTrackLabelForNextWrap:Ljava/lang/String;

    .line 585
    new-array v1, v1, [Ljava/lang/Object;

    sput-object v1, Laurabuyfix/AuraViz;->sTagCbs:[Ljava/lang/Object;

    .line 586
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Laurabuyfix/AuraViz;->sLabeledCbs:Ljava/util/HashMap;

    .line 587
    sput-object v2, Laurabuyfix/AuraViz;->sLastAcceptedLabel:Ljava/lang/String;

    .line 588
    sput-object v2, Laurabuyfix/AuraViz;->sLastIgnoredLabel:Ljava/lang/String;

    .line 589
    sput v0, Laurabuyfix/AuraViz;->sIgnoredLabelCount:I

    .line 2021
    new-array v0, v4, [F

    sput-object v0, Laurabuyfix/AuraViz;->sRawBands:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 34
    invoke-static {p0}, Laurabuyfix/AuraViz;->renderInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100()Landroid/content/Context;
    .registers 1

    .line 34
    invoke-static {}, Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000()Ljava/lang/Object;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sPosState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1100()[Ljava/lang/String;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->RENDER_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/util/List;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sRenderList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1300()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sRenderMode:I

    return v0
.end method

.method static synthetic access$1302(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sRenderMode:I

    return p0
.end method

.method static synthetic access$1400()Ljava/lang/Object;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1500()[Ljava/lang/String;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->STYLE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600()Ljava/util/List;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sStyleList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1700()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sStyleMode:I

    return v0
.end method

.method static synthetic access$1702(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sStyleMode:I

    return p0
.end method

.method static synthetic access$1800()Ljava/lang/Object;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sStyleState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->onAnchorPositionedLabeled(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$2000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$2002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 34
    sput-object p0, Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$2100()V
    .registers 0

    .line 34
    invoke-static {}, Laurabuyfix/AuraViz;->ensureAudioRefl()V

    return-void
.end method

.method static synthetic access$2200()Ljava/lang/reflect/Method;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->mAudioTickCover:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$2300()Ljava/lang/reflect/Field;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->fAudioColA:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$2400()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sTargetColA:I

    return v0
.end method

.method static synthetic access$2402(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sTargetColA:I

    return p0
.end method

.method static synthetic access$2500()Ljava/lang/reflect/Field;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->fAudioColB:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$2600()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sTargetColB:I

    return v0
.end method

.method static synthetic access$2602(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sTargetColB:I

    return p0
.end method

.method static synthetic access$2700(II)[I
    .registers 2

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->makeCoverTrio(II)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2800()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sTargetBase:I

    return v0
.end method

.method static synthetic access$2802(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sTargetBase:I

    return p0
.end method

.method static synthetic access$2900()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sTargetMid:I

    return v0
.end method

.method static synthetic access$2902(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sTargetMid:I

    return p0
.end method

.method static synthetic access$300(ILjava/lang/Object;)V
    .registers 2

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->onAnchorPositioned(ILjava/lang/Object;)V

    return-void
.end method

.method static synthetic access$3000()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sTargetTip:I

    return v0
.end method

.method static synthetic access$3002(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sTargetTip:I

    return p0
.end method

.method static synthetic access$3100(I)F
    .registers 1

    .line 34
    invoke-static {p0}, Laurabuyfix/AuraViz;->lumOf(I)F

    move-result p0

    return p0
.end method

.method static synthetic access$3200(IIF)I
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->lerpHsl(IIF)I

    move-result p0

    return p0
.end method

.method static synthetic access$3300(FFF)F
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$3400(II)I
    .registers 2

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$3500(I)[F
    .registers 1

    .line 34
    invoke-static {p0}, Laurabuyfix/AuraViz;->rgbToHsl(I)[F

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(FFF)F
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->lerpF(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$3700(FFF)I
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->hslToRgb(FFF)I

    move-result p0

    return p0
.end method

.method static synthetic access$3800(III)I
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$3900()J
    .registers 2

    .line 34
    sget-wide v0, Laurabuyfix/AuraViz;->sLastPcmMs:J

    return-wide v0
.end method

.method static synthetic access$400(Ljava/lang/Object;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 34
    invoke-static {p0}, Laurabuyfix/AuraViz;->renderSettingsInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$4000()Ljava/lang/Object;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sPcmLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$4100()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sPcmWrite:I

    return v0
.end method

.method static synthetic access$4200()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->FFT_SCRATCH:[F

    return-object v0
.end method

.method static synthetic access$4300()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sPcmRing:[F

    return-object v0
.end method

.method static synthetic access$4400()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sRawBands:[F

    return-object v0
.end method

.method static synthetic access$4500()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sRe:[F

    return-object v0
.end method

.method static synthetic access$4600()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->HANN:[F

    return-object v0
.end method

.method static synthetic access$4700()[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sIm:[F

    return-object v0
.end method

.method static synthetic access$4800()[I
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->BAND_LO:[I

    return-object v0
.end method

.method static synthetic access$4900()[I
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->BAND_HI:[I

    return-object v0
.end method

.method static synthetic access$500()[Ljava/lang/String;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->POS_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5000()Ljava/lang/String;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sLastAcceptedLabel:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5100()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sIgnoredLabelCount:I

    return v0
.end method

.method static synthetic access$5200()Ljava/lang/String;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sLastIgnoredLabel:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5300()[J
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sAnchorMs:[J

    return-object v0
.end method

.method static synthetic access$5400()[[F
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sAnchor:[[F

    return-object v0
.end method

.method static synthetic access$5500()Z
    .registers 1

    .line 34
    invoke-static {}, Laurabuyfix/AuraViz;->isOnFast()Z

    move-result v0

    return v0
.end method

.method static synthetic access$5600()Ljava/lang/Class;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$5602(Ljava/lang/Class;)Ljava/lang/Class;
    .registers 1

    .line 34
    sput-object p0, Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic access$5700(IIF)I
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->lerpColor(IIF)I

    move-result p0

    return p0
.end method

.method static synthetic access$600()Ljava/util/List;
    .registers 1

    .line 34
    sget-object v0, Laurabuyfix/AuraViz;->sPosList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$700(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I
    .registers 3

    .line 34
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->resolveIndex(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I

    move-result p0

    return p0
.end method

.method static synthetic access$800()I
    .registers 1

    .line 34
    sget v0, Laurabuyfix/AuraViz;->sPosMode:I

    return v0
.end method

.method static synthetic access$802(I)I
    .registers 1

    .line 34
    sput p0, Laurabuyfix/AuraViz;->sPosMode:I

    return p0
.end method

.method static synthetic access$900(Ljava/lang/String;I)V
    .registers 2

    .line 34
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->savePrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method private static buildModifier()Ljava/lang/Object;
    .registers 9

    .line 513
    const-string v0, "a"

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    :try_start_5
    invoke-static {v1}, Laurabuyfix/CRef;->fillMaxS(F)Ljava/lang/Object;

    move-result-object v3

    .line 515
    const-string v4, "if0"

    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 516
    const-string v5, "e5"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "j"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 517
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "kf4"

    invoke-static {v7}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const-string v8, "f5"

    invoke-static {v8}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 518
    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_47
    .catchall {:try_start_5 .. :try_end_47} :catchall_48

    return-object v0

    .line 521
    :catchall_48
    :try_start_48
    invoke-static {v1}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object v0
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4d

    return-object v0

    :catchall_4d
    return-object v2
.end method

.method private static clamp(III)I
    .registers 3

    if-ge p0, p1, :cond_4

    move p0, p1

    goto :goto_7

    :cond_4
    if-le p0, p2, :cond_7

    move p0, p2

    :cond_7
    :goto_7
    return p0
.end method

.method private static clampF(FFF)F
    .registers 4

    cmpg-float v0, p0, p1

    if-gez v0, :cond_6

    move p0, p1

    goto :goto_b

    :cond_6
    cmpl-float p1, p0, p2

    if-lez p1, :cond_b

    move p0, p2

    :cond_b
    :goto_b
    return p0
.end method

.method private static ctx()Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 184
    :try_start_1
    const-string v1, "aurabuyfix.Bridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 185
    const-string v2, "getAppContext"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 186
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_18

    check-cast v1, Landroid/content/Context;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_18

    move-object v0, v1

    :catchall_18
    :cond_18
    return-object v0
.end method

.method private static ensureAudioRefl()V
    .registers 4

    .line 261
    sget-boolean v0, Laurabuyfix/AuraViz;->sAudioReflTried:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 262
    sput-boolean v0, Laurabuyfix/AuraViz;->sAudioReflTried:Z

    .line 264
    :try_start_8
    const-string v1, "aurabuyfix.AudioViz"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->sAudioVizCls:Ljava/lang/Class;

    .line 265
    const-string v2, "isOn"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mAudioIsOn:Ljava/lang/reflect/Method;

    .line 266
    sget-object v1, Laurabuyfix/AuraViz;->sAudioVizCls:Ljava/lang/Class;

    const-string v2, "isOnFast"

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mAudioIsOnFast:Ljava/lang/reflect/Method;

    .line 267
    sget-object v1, Laurabuyfix/AuraViz;->sAudioVizCls:Ljava/lang/Class;

    const-string v2, "tickCoverColor"

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mAudioTickCover:Ljava/lang/reflect/Method;

    .line 268
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 269
    sget-object v1, Laurabuyfix/AuraViz;->sAudioVizCls:Ljava/lang/Class;

    const-string v2, "sTargetColA"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->fAudioColA:Ljava/lang/reflect/Field;

    .line 270
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 271
    sget-object v1, Laurabuyfix/AuraViz;->sAudioVizCls:Ljava/lang/Class;

    const-string v2, "sTargetColB"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->fAudioColB:Ljava/lang/reflect/Field;

    .line 272
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_4a
    .catchall {:try_start_8 .. :try_end_4a} :catchall_4b

    goto :goto_5f

    :catchall_4b
    move-exception v0

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ensureAudioRefl err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraViz"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5f
    return-void
.end method

.method private static ensureInit()V
    .registers 9

    .line 193
    sget-boolean v0, Laurabuyfix/AuraViz;->sInited:Z

    if-eqz v0, :cond_5

    return-void

    .line 194
    :cond_5
    const-class v0, Laurabuyfix/AuraViz;

    monitor-enter v0

    .line 195
    :try_start_8
    sget-boolean v1, Laurabuyfix/AuraViz;->sInited:Z

    if-eqz v1, :cond_e

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_99

    return-void

    :cond_e
    const/4 v1, 0x1

    .line 197
    :try_start_f
    invoke-static {}, Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1d

    .line 198
    const-string v4, "aura_audio_viz"

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x0

    :goto_1e
    if-eqz v2, :cond_95

    .line 201
    sput v3, Laurabuyfix/AuraViz;->sPosMode:I

    const/16 v4, 0x64

    .line 202
    sput v4, Laurabuyfix/AuraViz;->sAmpPct:I

    .line 203
    const-string v4, "render_mode"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x2

    invoke-static {v4, v3, v5}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v4

    sput v4, Laurabuyfix/AuraViz;->sRenderMode:I

    .line 204
    const-string v4, "style_v3"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v6, 0x4

    if-nez v4, :cond_85

    .line 205
    const-string v4, "style_v2"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 206
    const-string v7, "style_mode"

    invoke-interface {v2, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 208
    const-string v8, "style_mode"

    invoke-interface {v2, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_52

    :cond_50
    move v3, v6

    goto :goto_69

    :cond_52
    const/4 v8, 0x3

    if-eqz v4, :cond_63

    if-nez v7, :cond_58

    goto :goto_69

    :cond_58
    if-ne v7, v1, :cond_5b

    goto :goto_68

    :cond_5b
    if-ne v7, v5, :cond_5f

    move v3, v5

    goto :goto_69

    :cond_5f
    if-ne v7, v6, :cond_50

    move v3, v8

    goto :goto_69

    :cond_63
    if-nez v7, :cond_66

    goto :goto_69

    :cond_66
    if-ne v7, v8, :cond_50

    :goto_68
    move v3, v1

    .line 223
    :goto_69
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "style_mode"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "style_v2"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "style_v3"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 224
    sput v3, Laurabuyfix/AuraViz;->sStyleMode:I

    goto :goto_95

    .line 226
    :cond_85
    const-string v4, "style_mode"

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v4, Laurabuyfix/AuraViz;->STYLE_NAMES:[Ljava/lang/String;

    array-length v4, v4

    sub-int/2addr v4, v1

    invoke-static {v2, v3, v4}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v2

    sput v2, Laurabuyfix/AuraViz;->sStyleMode:I
    :try_end_95
    .catchall {:try_start_f .. :try_end_95} :catchall_95

    .line 231
    :catchall_95
    :cond_95
    :goto_95
    :try_start_95
    sput-boolean v1, Laurabuyfix/AuraViz;->sInited:Z

    .line 232
    monitor-exit v0

    return-void

    :catchall_99
    move-exception v1

    monitor-exit v0
    :try_end_9b
    .catchall {:try_start_95 .. :try_end_9b} :catchall_99

    throw v1
.end method

.method private static ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;
    .registers 7

    .line 741
    const-string v0, "pos"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "style"

    const-string v3, "render"

    if-eqz v1, :cond_f

    sget-object v1, Laurabuyfix/AuraViz;->sPosState:Ljava/lang/Object;

    goto :goto_23

    .line 742
    :cond_f
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    sget-object v1, Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;

    goto :goto_23

    .line 743
    :cond_18
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    sget-object v1, Laurabuyfix/AuraViz;->sStyleState:Ljava/lang/Object;

    goto :goto_23

    .line 744
    :cond_21
    sget-object v1, Laurabuyfix/AuraViz;->sAmpState:Ljava/lang/Object;

    :goto_23
    if-eqz v1, :cond_26

    return-object v1

    .line 747
    :cond_26
    :try_start_26
    const-string v4, "amp"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3f

    :cond_37
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-float p1, p1

    :goto_3f
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 748
    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 749
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    sput-object v1, Laurabuyfix/AuraViz;->sPosState:Ljava/lang/Object;

    goto :goto_79

    .line 750
    :cond_50
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    sput-object v1, Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;

    goto :goto_79

    .line 751
    :cond_59
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_62

    sput-object v1, Laurabuyfix/AuraViz;->sStyleState:Ljava/lang/Object;

    goto :goto_79

    .line 752
    :cond_62
    sput-object v1, Laurabuyfix/AuraViz;->sAmpState:Ljava/lang/Object;
    :try_end_64
    .catchall {:try_start_26 .. :try_end_64} :catchall_65

    goto :goto_79

    :catchall_65
    move-exception p0

    .line 754
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ensureIntState err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraViz"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_79
    return-object v1
.end method

.method private static declared-synchronized ensureSettingsPreflight()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Laurabuyfix/AuraViz;

    monitor-enter v0

    .line 760
    :try_start_3
    invoke-static {}, Laurabuyfix/AuraViz;->ensureInit()V

    .line 761
    const-string v1, "pos"

    sget v2, Laurabuyfix/AuraViz;->sPosMode:I

    invoke-static {v1, v2}, Laurabuyfix/AuraViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    .line 762
    const-string v1, "render"

    sget v2, Laurabuyfix/AuraViz;->sRenderMode:I

    invoke-static {v1, v2}, Laurabuyfix/AuraViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    .line 763
    const-string v1, "style"

    sget v2, Laurabuyfix/AuraViz;->sStyleMode:I

    invoke-static {v1, v2}, Laurabuyfix/AuraViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    .line 764
    sget-object v1, Laurabuyfix/AuraViz;->sPosList:Ljava/util/List;

    if-nez v1, :cond_2c

    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Laurabuyfix/AuraViz;->POS_NAMES:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v1, Laurabuyfix/AuraViz;->sPosList:Ljava/util/List;

    .line 765
    :cond_2c
    sget-object v1, Laurabuyfix/AuraViz;->sRenderList:Ljava/util/List;

    if-nez v1, :cond_3d

    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Laurabuyfix/AuraViz;->RENDER_NAMES:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v1, Laurabuyfix/AuraViz;->sRenderList:Ljava/util/List;

    .line 766
    :cond_3d
    sget-object v1, Laurabuyfix/AuraViz;->sStyleList:Ljava/util/List;

    if-nez v1, :cond_4e

    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Laurabuyfix/AuraViz;->STYLE_NAMES:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v1, Laurabuyfix/AuraViz;->sStyleList:Ljava/util/List;

    .line 767
    :cond_4e
    sget-object v1, Laurabuyfix/AuraViz;->mPf2d:Ljava/lang/reflect/Method;

    if-nez v1, :cond_8c

    .line 768
    const-string v1, "pf2"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "d"

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/util/List;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v6, "kf4"

    .line 769
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v8, "b70"

    invoke-static {v8}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v10, Ljava/util/Set;

    const-string v11, "nc2"

    .line 770
    invoke-static {v11}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    const-string v12, "yd2"

    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v3 .. v14}, [Ljava/lang/Class;

    move-result-object v3

    .line 768
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mPf2d:Ljava/lang/reflect/Method;

    .line 772
    :cond_8c
    sget-object v1, Laurabuyfix/AuraViz;->sPosCb:Ljava/lang/Object;

    if-nez v1, :cond_9b

    .line 773
    new-instance v1, Laurabuyfix/AuraViz$7;

    invoke-direct {v1}, Laurabuyfix/AuraViz$7;-><init>()V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->sPosCb:Ljava/lang/Object;

    .line 788
    :cond_9b
    sget-object v1, Laurabuyfix/AuraViz;->sRenderCb:Ljava/lang/Object;

    if-nez v1, :cond_aa

    .line 789
    new-instance v1, Laurabuyfix/AuraViz$8;

    invoke-direct {v1}, Laurabuyfix/AuraViz$8;-><init>()V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->sRenderCb:Ljava/lang/Object;

    .line 804
    :cond_aa
    sget-object v1, Laurabuyfix/AuraViz;->sStyleCb:Ljava/lang/Object;

    if-nez v1, :cond_b9

    .line 805
    new-instance v1, Laurabuyfix/AuraViz$9;

    invoke-direct {v1}, Laurabuyfix/AuraViz$9;-><init>()V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->sStyleCb:Ljava/lang/Object;
    :try_end_b9
    .catchall {:try_start_3 .. :try_end_b9} :catchall_bb

    .line 820
    :cond_b9
    monitor-exit v0

    return-void

    :catchall_bb
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static fft2048([F[F)V
    .registers 17

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/16 v2, 0x800

    if-ge v1, v2, :cond_1f

    .line 449
    sget-object v2, Laurabuyfix/AuraViz;->REV:[I

    aget v2, v2, v1

    if-le v2, v1, :cond_1c

    .line 451
    aget v3, p0, v1

    aget v4, p0, v2

    aput v4, p0, v1

    aput v3, p0, v2

    .line 452
    aget v3, p1, v1

    aget v4, p1, v2

    aput v4, p1, v1

    aput v3, p1, v2

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1f
    const/4 v1, 0x2

    :goto_20
    if-gt v1, v2, :cond_62

    shr-int/lit8 v3, v1, 0x1

    .line 457
    div-int v4, v2, v1

    move v5, v0

    :goto_27
    if-ge v5, v2, :cond_5f

    move v7, v0

    move v6, v5

    :goto_2b
    add-int v8, v5, v3

    if-ge v6, v8, :cond_5d

    .line 461
    sget-object v8, Laurabuyfix/AuraViz;->COS_T:[F

    aget v8, v8, v7

    .line 462
    sget-object v9, Laurabuyfix/AuraViz;->SIN_T:[F

    aget v9, v9, v7

    add-int v10, v6, v3

    .line 464
    aget v11, p0, v10

    mul-float v12, v11, v8

    aget v13, p1, v10

    mul-float v14, v13, v9

    sub-float/2addr v12, v14

    mul-float/2addr v11, v9

    mul-float/2addr v13, v8

    add-float/2addr v11, v13

    .line 466
    aget v8, p0, v6

    sub-float/2addr v8, v12

    aput v8, p0, v10

    .line 467
    aget v8, p1, v6

    sub-float/2addr v8, v11

    aput v8, p1, v10

    .line 468
    aget v8, p0, v6

    add-float/2addr v8, v12

    aput v8, p0, v6

    .line 469
    aget v8, p1, v6

    add-float/2addr v8, v11

    aput v8, p1, v6

    add-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_5d
    add-int/2addr v5, v1

    goto :goto_27

    :cond_5f
    shl-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_62
    return-void
.end method

.method private static hslToRgb(FFF)I
    .registers 7

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p0, v0

    div-float/2addr p0, v0

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_c

    add-float/2addr p0, v2

    .line 894
    :cond_c
    invoke-static {p1, v0, v2}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result p1

    .line 895
    invoke-static {p2, v0, v2}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result p2

    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, p1, v0

    const/high16 v1, 0x437f0000    # 255.0f

    if-gez v0, :cond_27

    mul-float/2addr p2, v1

    .line 897
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 898
    invoke-static {p0, p0, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0

    :cond_27
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_30

    add-float/2addr p1, v2

    mul-float/2addr p1, p2

    goto :goto_35

    :cond_30
    add-float v0, p2, p1

    mul-float/2addr p1, p2

    sub-float p1, v0, p1

    :goto_35
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p2, v0

    sub-float/2addr p2, p1

    const v0, 0x3eaaaaab

    add-float v2, p0, v0

    .line 902
    invoke-static {p2, p1, v2}, Laurabuyfix/AuraViz;->hue2rgb(FFF)F

    move-result v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 903
    invoke-static {p2, p1, p0}, Laurabuyfix/AuraViz;->hue2rgb(FFF)F

    move-result v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-float/2addr p0, v0

    .line 904
    invoke-static {p2, p1, p0}, Laurabuyfix/AuraViz;->hue2rgb(FFF)F

    move-result p0

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x0

    const/16 p2, 0xff

    .line 905
    invoke-static {v2, p1, p2}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v0

    invoke-static {v3, p1, p2}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v1

    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p0

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static hue2rgb(FFF)F
    .registers 6

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez v0, :cond_8

    add-float/2addr p2, v1

    :cond_8
    cmpl-float v0, p2, v1

    if-lez v0, :cond_d

    sub-float/2addr p2, v1

    :cond_d
    const v0, 0x3e2aaaab

    cmpg-float v0, p2, v0

    const/high16 v1, 0x40c00000    # 6.0f

    if-gez v0, :cond_1b

    sub-float/2addr p1, p0

    mul-float/2addr p1, v1

    mul-float/2addr p1, p2

    :goto_19
    add-float/2addr p0, p1

    return p0

    :cond_1b
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_22

    return p1

    :cond_22
    const v0, 0x3f2aaaab

    cmpg-float v2, p2, v0

    if-gez v2, :cond_2e

    sub-float/2addr p1, p0

    sub-float/2addr v0, p2

    mul-float/2addr p1, v0

    mul-float/2addr p1, v1

    goto :goto_19

    :cond_2e
    return p0
.end method

.method public static isOn()Z
    .registers 4

    .line 279
    invoke-static {}, Laurabuyfix/AuraViz;->ensureAudioRefl()V

    .line 281
    :try_start_3
    sget-object v0, Laurabuyfix/AuraViz;->mAudioIsOn:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_15

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Laurabuyfix/AuraViz;->mAudioIsOn:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    return v0

    .line 284
    :catchall_15
    :cond_15
    invoke-static {}, Laurabuyfix/AuraViz;->ensureInit()V

    const/4 v0, 0x1

    .line 286
    :try_start_19
    invoke-static {}, Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 287
    const-string v2, "aura_audio_viz"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_2c
    .catchall {:try_start_19 .. :try_end_2c} :catchall_30

    if-eqz v1, :cond_2f

    goto :goto_30

    :cond_2f
    move v0, v3

    :catchall_30
    :cond_30
    :goto_30
    return v0
.end method

.method private static isOnFast()Z
    .registers 3

    .line 294
    invoke-static {}, Laurabuyfix/AuraViz;->ensureAudioRefl()V

    .line 296
    :try_start_3
    sget-object v0, Laurabuyfix/AuraViz;->mAudioIsOnFast:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_15

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Laurabuyfix/AuraViz;->mAudioIsOnFast:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    return v0

    .line 299
    :catchall_15
    :cond_15
    invoke-static {}, Laurabuyfix/AuraViz;->isOn()Z

    move-result v0

    return v0
.end method

.method private static isSongProgressLabel(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_48

    .line 680
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_48

    .line 681
    :cond_a
    const-string v1, "\u97f3\u91cf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "volume"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_48

    .line 682
    :cond_21
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 683
    const-string v2, "\u64ad\u653e\u8fdb\u5ea6"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_47

    const-string p0, "playback_progress"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_47

    const-string p0, "playback progress"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_47

    const-string p0, "seek_position"

    .line 684
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_48

    :cond_47
    const/4 v0, 0x1

    :cond_48
    :goto_48
    return v0
.end method

.method private static kickView()V
    .registers 1

    .line 246
    :try_start_0
    sget-object v0, Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/AuraViz$VizView;

    if-eqz v0, :cond_d

    .line 247
    invoke-virtual {v0}, Laurabuyfix/AuraViz$VizView;->postInvalidate()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    return-void
.end method

.method private static lerpColor(IIF)I
    .registers 9

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    const/high16 v1, -0x1000000

    if-gtz v0, :cond_9

    or-int/2addr p0, v1

    return p0

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_12

    or-int p0, p1, v1

    return p0

    :cond_12
    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v2, v0

    ushr-int/lit8 v3, p1, 0x18

    and-int/2addr v3, v1

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v2, v0

    float-to-int v0, v2

    shr-int/lit8 v2, p0, 0x10

    and-int/2addr v2, v1

    int-to-float v3, v2

    shr-int/lit8 v4, p1, 0x10

    and-int/2addr v4, v1

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float/2addr v2, p2

    add-float/2addr v3, v2

    float-to-int v2, v3

    shr-int/lit8 v3, p0, 0x8

    and-int/2addr v3, v1

    int-to-float v4, v3

    shr-int/lit8 v5, p1, 0x8

    and-int/2addr v5, v1

    sub-int/2addr v5, v3

    int-to-float v3, v5

    mul-float/2addr v3, p2

    add-float/2addr v4, v3

    float-to-int v3, v4

    and-int/2addr p0, v1

    int-to-float v4, p0

    and-int/2addr p1, v1

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v4, p0

    float-to-int p0, v4

    const/4 p1, 0x0

    .line 853
    invoke-static {v0, p1, v1}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p2

    invoke-static {v2, p1, v1}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v0

    invoke-static {v3, p1, v1}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result v2

    invoke-static {p0, p1, v1}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p0

    invoke-static {p2, v0, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private static lerpF(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static lerpHsl(IIF)I
    .registers 7

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    const/high16 v1, -0x1000000

    if-gtz v0, :cond_9

    or-int/2addr p0, v1

    return p0

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_12

    or-int p0, p1, v1

    return p0

    .line 911
    :cond_12
    invoke-static {p0}, Laurabuyfix/AuraViz;->rgbToHsl(I)[F

    move-result-object p0

    .line 912
    invoke-static {p1}, Laurabuyfix/AuraViz;->rgbToHsl(I)[F

    move-result-object p1

    const/4 v0, 0x0

    .line 913
    aget v1, p1, v0

    aget v0, p0, v0

    sub-float/2addr v1, v0

    const/high16 v2, 0x43340000    # 180.0f

    cmpl-float v2, v1, v2

    const/high16 v3, 0x43b40000    # 360.0f

    if-lez v2, :cond_29

    sub-float/2addr v1, v3

    :cond_29
    const/high16 v2, -0x3ccc0000    # -180.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_30

    add-float/2addr v1, v3

    :cond_30
    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    const/4 v1, 0x1

    .line 916
    aget v2, p0, v1

    aget v1, p1, v1

    invoke-static {v2, v1, p2}, Laurabuyfix/AuraViz;->lerpF(FFF)F

    move-result v1

    const/4 v2, 0x2

    aget p0, p0, v2

    aget p1, p1, v2

    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->lerpF(FFF)F

    move-result p0

    invoke-static {v0, v1, p0}, Laurabuyfix/AuraViz;->hslToRgb(FFF)I

    move-result p0

    return p0
.end method

.method private static lumOf(I)F
    .registers 4

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const v1, 0x3e991687    # 0.299f

    mul-float/2addr v0, v1

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    const/high16 p0, 0x437f0000    # 255.0f

    div-float/2addr v0, p0

    return v0
.end method

.method private static makeCoverTrio(II)[I
    .registers 12

    .line 924
    invoke-static {p0}, Laurabuyfix/AuraViz;->rgbToHsl(I)[F

    move-result-object p0

    .line 925
    invoke-static {p1}, Laurabuyfix/AuraViz;->rgbToHsl(I)[F

    move-result-object p1

    const/4 v0, 0x0

    .line 926
    aget v1, p0, v0

    aget v2, p1, v0

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x43b40000    # 360.0f

    sub-float v3, v2, v1

    .line 927
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v3, 0x420c0000    # 35.0f

    cmpg-float v1, v1, v3

    const v3, 0x3f0ccccd    # 0.55f

    const/4 v4, 0x1

    if-ltz v1, :cond_2d

    .line 928
    aget v1, p1, v4

    const v5, 0x3df5c28f    # 0.12f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_3d

    .line 929
    :cond_2d
    aget v1, p0, v0

    const/high16 v5, 0x43160000    # 150.0f

    add-float/2addr v1, v5

    rem-float/2addr v1, v2

    aput v1, p1, v0

    .line 930
    aget v1, p1, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, p1, v4

    .line 932
    :cond_3d
    aget v1, p0, v0

    aget v2, p0, v4

    const v5, 0x3f733333    # 0.95f

    invoke-static {v2, v3, v5}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result v2

    const/4 v6, 0x2

    aget v7, p0, v6

    const v8, 0x3f47ae14    # 0.78f

    mul-float/2addr v7, v8

    const v8, 0x3e851eb8    # 0.26f

    const v9, 0x3f051eb8    # 0.52f

    invoke-static {v7, v8, v9}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result v7

    invoke-static {v1, v2, v7}, Laurabuyfix/AuraViz;->hslToRgb(FFF)I

    move-result v1

    .line 933
    aget v2, p0, v0

    aget v7, p0, v4

    invoke-static {v7, v3, v5}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result v3

    aget p0, p0, v6

    const v7, 0x3eeb851f    # 0.46f

    const v8, 0x3f23d70a    # 0.64f

    invoke-static {p0, v7, v8}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result p0

    invoke-static {v2, v3, p0}, Laurabuyfix/AuraViz;->hslToRgb(FFF)I

    move-result p0

    .line 934
    aget v0, p1, v0

    aget v2, p1, v4

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v2, v3, v5}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result v2

    aget p1, p1, v6

    const v3, 0x3f8a3d71    # 1.08f

    mul-float/2addr p1, v3

    const v3, 0x3da3d70a    # 0.08f

    add-float/2addr p1, v3

    const v3, 0x3f1eb852    # 0.62f

    const v4, 0x3f51eb85    # 0.82f

    invoke-static {p1, v3, v4}, Laurabuyfix/AuraViz;->clampF(FFF)F

    move-result p1

    invoke-static {v0, v2, p1}, Laurabuyfix/AuraViz;->hslToRgb(FFF)I

    move-result p1

    .line 935
    filled-new-array {v1, p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method private static onAnchorPositioned(ILjava/lang/Object;)V
    .registers 16

    if-eqz p1, :cond_f8

    if-ltz p0, :cond_f8

    const/4 v0, 0x5

    if-lt p0, v0, :cond_9

    goto/16 :goto_f8

    .line 626
    :cond_9
    :try_start_9
    sget-object v1, Laurabuyfix/AuraViz;->mMatrixToWindow:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    sget-object v1, Laurabuyfix/AuraViz;->mCoordsSize:Ljava/lang/reflect/Method;

    if-nez v1, :cond_2e

    .line 629
    :cond_12
    const-string v1, "nd3"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 630
    const-string v3, "m"

    const-class v4, [F

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraViz;->mMatrixToWindow:Ljava/lang/reflect/Method;

    .line 631
    const-string v3, "r"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mCoordsSize:Ljava/lang/reflect/Method;

    .line 633
    :cond_2e
    sget-object v1, Laurabuyfix/AuraViz;->mCoordsSize:Ljava/lang/reflect/Method;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 634
    instance-of v2, v1, Ljava/lang/Long;

    if-nez v2, :cond_39

    return-void

    .line 635
    :cond_39
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long v3, v1, v3

    long-to-int v3, v3

    int-to-float v3, v3

    const-wide v4, 0xffffffffL

    and-long/2addr v1, v4

    long-to-int v1, v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float v2, v3, v2

    if-lez v2, :cond_f8

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v4, v1, v2

    if-gtz v4, :cond_5b

    goto/16 :goto_f8

    :cond_5b
    const/16 v4, 0x10

    .line 641
    new-array v4, v4, [F

    const/4 v5, 0x0

    .line 642
    aput v2, v4, v5

    aput v2, v4, v0

    const/16 v6, 0xa

    aput v2, v4, v6

    const/16 v6, 0xf

    aput v2, v4, v6

    .line 643
    sget-object v6, Laurabuyfix/AuraViz;->mMatrixToWindow:Ljava/lang/reflect/Method;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0xc

    .line 645
    aget p1, v4, p1

    const/16 v6, 0xd

    .line 646
    aget v6, v4, v6

    .line 647
    aget v7, v4, v5

    mul-float v8, v7, v3

    add-float/2addr v8, p1

    const/4 v9, 0x1

    .line 648
    aget v10, v4, v9

    mul-float v11, v10, v3

    add-float/2addr v11, v6

    const/4 v12, 0x4

    .line 649
    aget v12, v4, v12

    mul-float v13, v12, v1

    add-float/2addr v13, p1

    .line 650
    aget v0, v4, v0

    mul-float v4, v0, v1

    add-float/2addr v4, v6

    mul-float/2addr v7, v3

    mul-float/2addr v12, v1

    add-float/2addr v7, v12

    add-float/2addr v7, p1

    mul-float/2addr v10, v3

    mul-float/2addr v0, v1

    add-float/2addr v10, v0

    add-float/2addr v10, v6

    .line 654
    invoke-static {p1, v8}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 655
    invoke-static {p1, v8}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v13, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 656
    invoke-static {v6, v11}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v4, v10}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 657
    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sub-float v4, p1, v0

    const/high16 v6, 0x40800000    # 4.0f

    cmpg-float v4, v4, v6

    if-lez v4, :cond_f8

    sub-float v4, v3, v1

    cmpg-float v2, v4, v2

    if-gtz v2, :cond_da

    goto :goto_f8

    .line 660
    :cond_da
    const-class v2, Laurabuyfix/AuraViz;

    monitor-enter v2
    :try_end_dd
    .catchall {:try_start_9 .. :try_end_dd} :catchall_f8

    .line 661
    :try_start_dd
    sget-object v4, Laurabuyfix/AuraViz;->sAnchor:[[F

    aget-object v4, v4, p0

    .line 662
    aput v0, v4, v5

    aput v1, v4, v9

    const/4 v0, 0x2

    aput p1, v4, v0

    const/4 p1, 0x3

    aput v3, v4, p1

    .line 663
    sget-object p1, Laurabuyfix/AuraViz;->sAnchorMs:[J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    aput-wide v0, p1, p0

    .line 664
    monitor-exit v2

    goto :goto_f8

    :catchall_f5
    move-exception p0

    monitor-exit v2
    :try_end_f7
    .catchall {:try_start_dd .. :try_end_f7} :catchall_f5

    :try_start_f7
    throw p0
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_f8

    :catchall_f8
    :cond_f8
    :goto_f8
    return-void
.end method

.method private static onAnchorPositionedLabeled(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 670
    invoke-static {p0}, Laurabuyfix/AuraViz;->isSongProgressLabel(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 671
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/AuraViz;->sLastIgnoredLabel:Ljava/lang/String;

    .line 672
    sget p0, Laurabuyfix/AuraViz;->sIgnoredLabelCount:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Laurabuyfix/AuraViz;->sIgnoredLabelCount:I

    return-void

    .line 675
    :cond_13
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Laurabuyfix/AuraViz;->sLastAcceptedLabel:Ljava/lang/String;

    const/4 p0, 0x0

    .line 676
    invoke-static {p0, p1}, Laurabuyfix/AuraViz;->onAnchorPositioned(ILjava/lang/Object;)V

    return-void
.end method

.method public static onPcm(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 308
    :try_start_4
    invoke-static {}, Laurabuyfix/AuraViz;->isOnFast()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 309
    :cond_b
    instance-of v2, v1, Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_181

    if-nez v0, :cond_13

    goto/16 :goto_181

    .line 310
    :cond_13
    check-cast v1, Ljava/nio/ByteBuffer;

    .line 311
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 312
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    sub-int/2addr v3, v2

    const/16 v4, 0x40

    if-ge v3, v4, :cond_23

    return-void

    .line 317
    :cond_23
    sget-object v4, Laurabuyfix/AuraViz;->sFieldTrack:Ljava/lang/reflect/Field;
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_181

    if-nez v4, :cond_33

    .line 319
    :try_start_27
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "a"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AuraViz;->sFieldTrack:Ljava/lang/reflect/Field;
    :try_end_33
    .catchall {:try_start_27 .. :try_end_33} :catchall_33

    .line 323
    :catchall_33
    :cond_33
    :try_start_33
    sget-object v4, Laurabuyfix/AuraViz;->sFieldTrack:Ljava/lang/reflect/Field;
    :try_end_35
    .catchall {:try_start_33 .. :try_end_35} :catchall_181

    if-eqz v4, :cond_3c

    .line 325
    :try_start_37
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    :catchall_3c
    :cond_3c
    const/4 v4, 0x0

    .line 329
    :goto_3d
    :try_start_3d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 330
    instance-of v7, v4, Landroid/media/AudioTrack;

    const/4 v8, 0x3

    if-eqz v7, :cond_50

    .line 331
    move-object v7, v4

    check-cast v7, Landroid/media/AudioTrack;
    :try_end_49
    .catchall {:try_start_3d .. :try_end_49} :catchall_181

    .line 333
    :try_start_49
    invoke-virtual {v7}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v7
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_50

    if-eq v7, v8, :cond_50

    return-void

    .line 337
    :catchall_50
    :cond_50
    :try_start_50
    sget-object v7, Laurabuyfix/AuraViz;->sCachedTrackObj:Ljava/lang/Object;

    if-ne v4, v7, :cond_5e

    sget-wide v9, Laurabuyfix/AuraViz;->sLastTrackInfoMs:J

    sub-long v9, v5, v9

    const-wide/16 v11, 0x320

    cmp-long v7, v9, v11

    if-lez v7, :cond_c0

    .line 338
    :cond_5e
    sput-object v4, Laurabuyfix/AuraViz;->sCachedTrackObj:Ljava/lang/Object;

    .line 339
    sput-wide v5, Laurabuyfix/AuraViz;->sLastTrackInfoMs:J
    :try_end_62
    .catchall {:try_start_50 .. :try_end_62} :catchall_181

    .line 341
    :try_start_62
    instance-of v7, v4, Landroid/media/AudioTrack;

    if-eqz v7, :cond_86

    .line 342
    move-object v7, v4

    check-cast v7, Landroid/media/AudioTrack;

    invoke-virtual {v7}, Landroid/media/AudioTrack;->getChannelCount()I

    move-result v7

    .line 343
    check-cast v4, Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result v4

    if-lez v7, :cond_7b

    const/16 v9, 0x8

    if-gt v7, v9, :cond_7b

    .line 344
    sput v7, Laurabuyfix/AuraViz;->sChannels:I

    :cond_7b
    const/16 v7, 0x1f40

    if-lt v4, v7, :cond_86

    const v7, 0x2ee00

    if-gt v4, v7, :cond_86

    .line 345
    sput v4, Laurabuyfix/AuraViz;->sSampleRate:I
    :try_end_86
    .catchall {:try_start_62 .. :try_end_86} :catchall_86

    .line 350
    :catchall_86
    :cond_86
    :try_start_86
    sget-object v4, Laurabuyfix/AuraViz;->sFieldFormat:Ljava/lang/reflect/Field;

    if-nez v4, :cond_96

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "b"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AuraViz;->sFieldFormat:Ljava/lang/reflect/Field;

    .line 351
    :cond_96
    sget-object v4, Laurabuyfix/AuraViz;->sFieldFormat:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_c0

    .line 353
    sget-object v4, Laurabuyfix/AuraViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    if-eqz v4, :cond_ac

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    if-eq v4, v7, :cond_b8

    .line 354
    :cond_ac
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "a"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AuraViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    .line 356
    :cond_b8
    sget-object v4, Laurabuyfix/AuraViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sput v0, Laurabuyfix/AuraViz;->sEncoding:I
    :try_end_c0
    .catchall {:try_start_86 .. :try_end_c0} :catchall_c0

    .line 363
    :catchall_c0
    :cond_c0
    :try_start_c0
    sget v0, Laurabuyfix/AuraViz;->sEncoding:I

    const/4 v4, 0x2

    const/4 v7, 0x4

    if-eq v0, v8, :cond_d0

    if-eq v0, v7, :cond_ce

    const/16 v8, 0x16

    if-eq v0, v8, :cond_ce

    move v0, v4

    goto :goto_d1

    :cond_ce
    move v0, v7

    goto :goto_d1

    :cond_d0
    const/4 v0, 0x1

    .line 370
    :goto_d1
    sget v8, Laurabuyfix/AuraViz;->sChannels:I

    if-lez v8, :cond_d6

    move v4, v8

    :cond_d6
    mul-int v8, v0, v4

    if-gtz v8, :cond_db

    return-void

    .line 373
    :cond_db
    div-int/2addr v3, v8

    if-ge v3, v7, :cond_df

    return-void

    .line 377
    :cond_df
    sget v7, Laurabuyfix/AuraViz;->sSampleRate:I

    int-to-double v9, v7

    const-wide v11, 0x40d7700000000000L    # 24000.0

    div-double/2addr v9, v11

    const-wide/high16 v11, 0x3fd0000000000000L    # 0.25

    cmpg-double v7, v9, v11

    if-gez v7, :cond_ef

    move-wide v9, v11

    .line 379
    :cond_ef
    sget-object v7, Laurabuyfix/AuraViz;->sResampTmp:[F

    .line 381
    sget-wide v11, Laurabuyfix/AuraViz;->sResampPos:D

    const/16 p1, 0x0

    :goto_f5
    int-to-double v13, v3

    cmpg-double v15, v11, v13

    if-gez v15, :cond_142

    .line 382
    array-length v15, v7

    move-wide/from16 v16, v5

    move/from16 v5, p1

    if-ge v5, v15, :cond_146

    double-to-int v6, v11

    int-to-double v13, v6

    sub-double v13, v11, v13

    mul-int v15, v6, v8

    add-int/2addr v15, v2

    .line 385
    invoke-static {v1, v15, v0, v4}, Laurabuyfix/AuraViz;->readMonoFrame(Ljava/nio/ByteBuffer;III)F

    move-result v15

    move-wide/from16 v18, v9

    add-int/lit8 v9, v6, 0x1

    if-ge v9, v3, :cond_113

    move v6, v9

    :cond_113
    mul-int/2addr v6, v8

    add-int/2addr v6, v2

    .line 387
    invoke-static {v1, v6, v0, v4}, Laurabuyfix/AuraViz;->readMonoFrame(Ljava/nio/ByteBuffer;III)F

    move-result v6

    float-to-double v9, v15

    sub-float/2addr v6, v15

    move v15, v0

    move-object/from16 p1, v1

    float-to-double v0, v6

    mul-double/2addr v0, v13

    add-double/2addr v9, v0

    double-to-float v0, v9

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v6, v0, v1

    if-lez v6, :cond_129

    move v0, v1

    :cond_129
    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v6, v0, v1

    if-gez v6, :cond_130

    move v0, v1

    :cond_130
    add-int/lit8 v1, v5, 0x1

    .line 391
    aput v0, v7, v5

    add-double v11, v11, v18

    move v0, v15

    move-wide/from16 v5, v16

    move-wide/from16 v9, v18

    move/from16 v20, v1

    move-object/from16 v1, p1

    move/from16 p1, v20

    goto :goto_f5

    :cond_142
    move-wide/from16 v16, v5

    move/from16 v5, p1

    :cond_146
    sub-double/2addr v11, v13

    .line 394
    sput-wide v11, Laurabuyfix/AuraViz;->sResampPos:D

    const-wide/16 v0, 0x0

    cmpg-double v2, v11, v0

    if-gez v2, :cond_151

    .line 395
    sput-wide v0, Laurabuyfix/AuraViz;->sResampPos:D

    :cond_151
    if-gtz v5, :cond_154

    return-void

    .line 398
    :cond_154
    sget-object v1, Laurabuyfix/AuraViz;->sPcmLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_157
    .catchall {:try_start_c0 .. :try_end_157} :catchall_181

    .line 399
    :try_start_157
    sget v0, Laurabuyfix/AuraViz;->sPcmWrite:I

    const/4 v13, 0x0

    :goto_15a
    if-ge v13, v5, :cond_169

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xfff

    .line 402
    sget-object v2, Laurabuyfix/AuraViz;->sPcmRing:[F

    aget v3, v7, v13

    aput v3, v2, v0

    add-int/lit8 v13, v13, 0x1

    goto :goto_15a

    .line 404
    :cond_169
    sput v0, Laurabuyfix/AuraViz;->sPcmWrite:I

    .line 405
    monitor-exit v1
    :try_end_16c
    .catchall {:try_start_157 .. :try_end_16c} :catchall_17e

    .line 406
    :try_start_16c
    sput-wide v16, Laurabuyfix/AuraViz;->sLastPcmMs:J

    .line 407
    sget-wide v0, Laurabuyfix/AuraViz;->sLastKickMs:J

    sub-long v5, v16, v0

    const-wide/16 v0, 0x21

    cmp-long v0, v5, v0

    if-lez v0, :cond_181

    .line 408
    sput-wide v16, Laurabuyfix/AuraViz;->sLastKickMs:J

    .line 409
    invoke-static {}, Laurabuyfix/AuraViz;->kickView()V
    :try_end_17d
    .catchall {:try_start_16c .. :try_end_17d} :catchall_181

    goto :goto_181

    :catchall_17e
    move-exception v0

    .line 405
    :try_start_17f
    monitor-exit v1
    :try_end_180
    .catchall {:try_start_17f .. :try_end_180} :catchall_17e

    :try_start_180
    throw v0
    :try_end_181
    .catchall {:try_start_180 .. :try_end_181} :catchall_181

    :catchall_181
    :cond_181
    :goto_181
    return-void
.end method

.method private static readIntState(Ljava/lang/Object;III)I
    .registers 5

    .line 728
    invoke-static {}, Laurabuyfix/AuraViz;->ensureInit()V

    if-eqz p0, :cond_18

    .line 731
    :try_start_5
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 732
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_18

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0, p2, p3}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_18

    return p0

    .line 736
    :catchall_18
    :cond_18
    invoke-static {p1, p2, p3}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p0

    return p0
.end method

.method private static readMonoFrame(Ljava/nio/ByteBuffer;III)F
    .registers 5

    const/4 v0, 0x2

    if-lt p3, v0, :cond_11

    .line 420
    :try_start_3
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->readSample(Ljava/nio/ByteBuffer;II)F

    move-result p3

    add-int/2addr p1, p2

    .line 421
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->readSample(Ljava/nio/ByteBuffer;II)F

    move-result p0

    add-float/2addr p3, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr p3, p0

    return p3

    .line 424
    :cond_11
    invoke-static {p0, p1, p2}, Laurabuyfix/AuraViz;->readSample(Ljava/nio/ByteBuffer;II)F

    move-result p0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_16

    return p0

    :catchall_16
    const/4 p0, 0x0

    return p0
.end method

.method private static readSample(Ljava/nio/ByteBuffer;II)F
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_33

    const/4 v0, 0x4

    if-eq p2, v0, :cond_19

    add-int/lit8 p2, p1, 0x2

    .line 441
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-le p2, v0, :cond_10

    return v1

    .line 442
    :cond_10
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x47000000    # 32768.0f

    :goto_17
    div-float/2addr p0, p1

    return p0

    :cond_19
    add-int/lit8 p2, p1, 0x4

    .line 433
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    if-le p2, v2, :cond_22

    return v1

    .line 434
    :cond_22
    sget p2, Laurabuyfix/AuraViz;->sEncoding:I

    if-ne p2, v0, :cond_2b

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p0

    return p0

    .line 435
    :cond_2b
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x4f000000

    goto :goto_17

    :cond_33
    add-int/lit8 p2, p1, 0x1

    .line 437
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-le p2, v0, :cond_3c

    return v1

    .line 438
    :cond_3c
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p0, p0, -0x80

    int-to-float p0, p0

    const/high16 p1, 0x43000000    # 128.0f

    goto :goto_17
.end method

.method public static render(Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 483
    :cond_3
    :try_start_3
    new-instance v0, Laurabuyfix/AuraViz$1;

    invoke-direct {v0, p0}, Laurabuyfix/AuraViz$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x5a170085

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    goto :goto_23

    :catchall_f
    move-exception p0

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "render err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraViz"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_23
    return-void
.end method

.method private static renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 715
    sget-object v0, Laurabuyfix/AuraViz;->mPf2d:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_81

    if-nez p4, :cond_8

    goto/16 :goto_81

    .line 716
    :cond_8
    sget-object v0, Laurabuyfix/AuraViz;->mComposerK:Ljava/lang/reflect/Method;

    if-nez v0, :cond_22

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "so5"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "k"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->mComposerK:Ljava/lang/reflect/Method;

    .line 717
    :cond_22
    sget-object v0, Laurabuyfix/AuraViz;->mComposerK:Ljava/lang/reflect/Method;

    const-string v1, "h21"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    move-object v10, p0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_41

    return-void

    .line 720
    :cond_41
    :try_start_41
    sget-object v0, Laurabuyfix/AuraViz;->mPf2d:Ljava/lang/reflect/Method;

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    .line 721
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v1, 0xd8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v4, 0x0

    const/4 v8, 0x0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v9, p4

    move-object v10, p0

    filled-new-array/range {v1 .. v12}, [Ljava/lang/Object;

    move-result-object v1

    .line 720
    invoke-virtual {v0, v13, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_65
    .catchall {:try_start_41 .. :try_end_65} :catchall_66

    goto :goto_81

    :catchall_66
    move-exception v0

    .line 723
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " dropdown err: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraViz"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_81
    :goto_81
    return-void
.end method

.method private static renderInner(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 495
    invoke-static {}, Laurabuyfix/AuraViz;->isOn()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 496
    :cond_7
    invoke-static {}, Laurabuyfix/AuraViz;->buildModifier()Ljava/lang/Object;

    move-result-object v0

    .line 497
    new-instance v1, Laurabuyfix/AuraViz$2;

    invoke-direct {v1}, Laurabuyfix/AuraViz$2;-><init>()V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Laurabuyfix/AuraViz$3;

    invoke-direct {v2}, Laurabuyfix/AuraViz$3;-><init>()V

    .line 503
    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 497
    invoke-static {v1, v0, v2, p0, v3}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

.method public static renderSettings(Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 694
    :cond_3
    :try_start_3
    new-instance v0, Laurabuyfix/AuraViz$6;

    invoke-direct {v0, p0}, Laurabuyfix/AuraViz$6;-><init>(Ljava/lang/Object;)V

    const v1, 0x5a170086

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    goto :goto_23

    :catchall_f
    move-exception p0

    .line 701
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "renderSettings err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraViz"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_23
    return-void
.end method

.method private static renderSettingsInner(Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 706
    invoke-static {}, Laurabuyfix/AuraViz;->isOn()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 707
    :cond_7
    invoke-static {}, Laurabuyfix/AuraViz;->ensureSettingsPreflight()V

    .line 708
    sget-object v0, Laurabuyfix/AuraViz;->sPosList:Ljava/util/List;

    sget-object v1, Laurabuyfix/AuraViz;->sPosState:Ljava/lang/Object;

    sget v2, Laurabuyfix/AuraViz;->sPosMode:I

    sget-object v3, Laurabuyfix/AuraViz;->POS_NAMES:[Ljava/lang/String;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    invoke-static {v1, v2, v4, v3}, Laurabuyfix/AuraViz;->readIntState(Ljava/lang/Object;III)I

    move-result v1

    sget-object v2, Laurabuyfix/AuraViz;->sPosCb:Ljava/lang/Object;

    const-string v3, "\u663e\u793a\u4f4d\u7f6e"

    invoke-static {p0, v3, v0, v1, v2}, Laurabuyfix/AuraViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    .line 710
    sget-object v0, Laurabuyfix/AuraViz;->sRenderList:Ljava/util/List;

    sget-object v1, Laurabuyfix/AuraViz;->sRenderState:Ljava/lang/Object;

    sget v2, Laurabuyfix/AuraViz;->sRenderMode:I

    sget-object v3, Laurabuyfix/AuraViz;->RENDER_NAMES:[Ljava/lang/String;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v1, v2, v4, v3}, Laurabuyfix/AuraViz;->readIntState(Ljava/lang/Object;III)I

    move-result v1

    sget-object v2, Laurabuyfix/AuraViz;->sRenderCb:Ljava/lang/Object;

    const-string v3, "\u6e32\u67d3\u65b9\u5f0f"

    invoke-static {p0, v3, v0, v1, v2}, Laurabuyfix/AuraViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    .line 711
    sget-object v0, Laurabuyfix/AuraViz;->sStyleList:Ljava/util/List;

    sget-object v1, Laurabuyfix/AuraViz;->sStyleState:Ljava/lang/Object;

    sget v2, Laurabuyfix/AuraViz;->sStyleMode:I

    sget-object v3, Laurabuyfix/AuraViz;->STYLE_NAMES:[Ljava/lang/String;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v1, v2, v4, v3}, Laurabuyfix/AuraViz;->readIntState(Ljava/lang/Object;III)I

    move-result v1

    sget-object v2, Laurabuyfix/AuraViz;->sStyleCb:Ljava/lang/Object;

    const-string v3, "\u5f8b\u52a8\u6837\u5f0f"

    invoke-static {p0, v3, v0, v1, v2}, Laurabuyfix/AuraViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method

.method private static resolveIndex(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, -0x1

    .line 824
    :try_start_1
    array-length v1, p1

    .line 825
    instance-of v2, p0, Ljava/lang/Number;

    if-eqz v2, :cond_12

    .line 826
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ltz p0, :cond_11

    if-ge p0, v1, :cond_11

    move v0, p0

    :cond_11
    return v0

    .line 829
    :cond_12
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_4b

    .line 830
    check-cast p0, Ljava/lang/String;

    const/4 v2, 0x0

    move v3, v2

    :goto_1a
    if-ge v3, v1, :cond_28

    .line 831
    aget-object v4, p1, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    return v3

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_28
    if-eqz p2, :cond_3e

    .line 833
    :goto_2a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_3e

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    return v2

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 836
    :cond_3e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_4b

    if-ltz p0, :cond_4b

    if-ge p0, v1, :cond_4b

    return p0

    :catchall_4b
    :cond_4b
    return v0
.end method

.method private static rgbToHsl(I)[F
    .registers 11

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v1

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 868
    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 869
    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    add-float v4, v1, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v4, v5

    cmpl-float v7, v1, v3

    const/4 v8, 0x0

    if-eqz v7, :cond_5c

    sub-float v7, v1, v3

    const/high16 v9, 0x3f000000    # 0.5f

    cmpl-float v9, v6, v9

    if-lez v9, :cond_38

    sub-float v4, v5, v1

    sub-float/2addr v4, v3

    :cond_38
    div-float v3, v7, v4

    cmpl-float v4, v1, v0

    if-nez v4, :cond_49

    sub-float v0, v2, p0

    div-float/2addr v0, v7

    cmpg-float p0, v2, p0

    if-gez p0, :cond_47

    const/high16 v8, 0x40c00000    # 6.0f

    :cond_47
    add-float/2addr v0, v8

    goto :goto_57

    :cond_49
    cmpl-float v1, v1, v2

    if-nez v1, :cond_52

    sub-float/2addr p0, v0

    div-float/2addr p0, v7

    add-float v0, p0, v5

    goto :goto_57

    :cond_52
    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    const/high16 p0, 0x40800000    # 4.0f

    add-float/2addr v0, p0

    :goto_57
    const/high16 p0, 0x42700000    # 60.0f

    mul-float v8, v0, p0

    goto :goto_5d

    :cond_5c
    move v3, v8

    :goto_5d
    const/4 p0, 0x3

    .line 879
    new-array p0, p0, [F

    const/4 v0, 0x0

    aput v8, p0, v0

    const/4 v0, 0x1

    aput v3, p0, v0

    const/4 v0, 0x2

    aput v6, p0, v0

    return-object p0
.end method

.method private static savePrefInt(Ljava/lang/String;I)V
    .registers 5

    .line 237
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 238
    const-string v1, "aura_audio_viz"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_18

    .line 241
    :catchall_18
    :cond_18
    invoke-static {}, Laurabuyfix/AuraViz;->kickView()V

    return-void
.end method

.method public static setTrackLabel(Ljava/lang/Object;)V
    .registers 1

    if-nez p0, :cond_5

    .line 532
    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_9
    sput-object p0, Laurabuyfix/AuraViz;->sTrackLabelForNextWrap:Ljava/lang/String;

    return-void
.end method

.method private static smoothSample([FF)F
    .registers 7

    .line 939
    array-length v0, p0

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_7

    move p1, v1

    :cond_7
    int-to-float v0, v0

    const v1, 0x3f8020c5    # 1.001f

    sub-float/2addr v0, v1

    cmpl-float v1, p1, v0

    if-lez v1, :cond_11

    move p1, v0

    :cond_11
    float-to-int v0, p1

    int-to-float v1, v0

    sub-float/2addr p1, v1

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    float-to-double v3, p1

    mul-double/2addr v3, v1

    .line 945
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    sub-double/2addr v3, v1

    double-to-float p1, v3

    .line 946
    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    aget p0, p0, v0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    return v1
.end method

.method public static tagP(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x3

    .line 582
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static tagQ(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    .line 536
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static tagQ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    if-nez p1, :cond_3

    return-object p1

    :cond_3
    if-nez p0, :cond_8

    .line 552
    :try_start_5
    const-string p0, ""

    goto :goto_c

    :cond_8
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 553
    :goto_c
    sget-object v0, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_14

    sget-object v0, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    if-nez v0, :cond_50

    .line 554
    :cond_14
    const-string v0, "qr5"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "C"

    const-string v2, "kf4"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "nc2"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    .line 555
    const-string v0, "kf4"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "d"

    const-string v2, "kf4"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    .line 556
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->sModBase:Ljava/lang/Object;

    .line 559
    :cond_50
    sget-object v0, Laurabuyfix/AuraViz;->sLabeledCbs:Ljava/util/HashMap;

    monitor-enter v0
    :try_end_53
    .catchall {:try_start_5 .. :try_end_53} :catchall_8c

    .line 560
    :try_start_53
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_6d

    .line 562
    new-instance v1, Laurabuyfix/AuraViz$4;

    invoke-direct {v1, p0}, Laurabuyfix/AuraViz$4;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 569
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v2

    const/16 v3, 0x20

    if-ge v2, v3, :cond_6d

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    :cond_6d
    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_53 .. :try_end_6e} :catchall_89

    .line 572
    :try_start_6e
    sget-object p0, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    sget-object v0, Laurabuyfix/AuraViz;->sModBase:Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 573
    sget-object v0, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_85
    .catchall {:try_start_6e .. :try_end_85} :catchall_8c

    if-eqz p0, :cond_88

    move-object p1, p0

    :cond_88
    return-object p1

    :catchall_89
    move-exception p0

    .line 571
    :try_start_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_89

    :try_start_8b
    throw p0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8c

    :catchall_8c
    return-object p1
.end method

.method public static tagS(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x4

    .line 583
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static tagTrack(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 540
    const-string v0, "xl2.p_track"

    sput-object v0, Laurabuyfix/AuraViz;->sLastAcceptedLabel:Ljava/lang/String;

    const/4 v0, 0x0

    .line 541
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static tagV(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x1

    .line 580
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static tagW(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x2

    .line 581
    invoke-static {v0, p0}, Laurabuyfix/AuraViz;->wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static withAlpha(II)I
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0xff

    .line 857
    invoke-static {p1, v0, v1}, Laurabuyfix/AuraViz;->clamp(III)I

    move-result p1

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

.method private static wrapAnchorMod(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 593
    const-string v0, "kf4"

    if-nez p1, :cond_5

    return-object p1

    .line 594
    :cond_5
    :try_start_5
    sget-object v1, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_d

    sget-object v1, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    if-nez v1, :cond_43

    .line 595
    :cond_d
    const-string v1, "qr5"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "C"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "nc2"

    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    .line 596
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "d"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    .line 597
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraViz;->sModBase:Ljava/lang/Object;

    .line 599
    :cond_43
    sget-object v0, Laurabuyfix/AuraViz;->sTagCbs:[Ljava/lang/Object;

    aget-object v1, v0, p0

    if-nez v1, :cond_54

    .line 602
    new-instance v1, Laurabuyfix/AuraViz$5;

    invoke-direct {v1, p0}, Laurabuyfix/AuraViz$5;-><init>(I)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 609
    aput-object v1, v0, p0

    .line 611
    :cond_54
    sget-object p0, Laurabuyfix/AuraViz;->mOnGloballyPos:Ljava/lang/reflect/Method;

    sget-object v0, Laurabuyfix/AuraViz;->sModBase:Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 612
    sget-object v0, Laurabuyfix/AuraViz;->mModThen:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_6b
    .catchall {:try_start_5 .. :try_end_6b} :catchall_6e

    if-eqz p0, :cond_6e

    move-object p1, p0

    :catchall_6e
    :cond_6e
    return-object p1
.end method
