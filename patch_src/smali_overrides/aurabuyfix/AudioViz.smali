.class public final Laurabuyfix/AudioViz;
.super Ljava/lang/Object;
.source "AudioViz.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AudioViz$WaveView;
    }
.end annotation


# static fields
.field private static final DEFAULT_COL_A:I = -0x85b3

.field private static final DEFAULT_COL_B:I = -0x9cb8

.field private static final GROUP_KEY:I = 0x5a170021

.field private static final GROUP_KEY_SETTINGS:I = 0x5a170022

.field private static final KEY_AMP:Ljava/lang/String; = "amplitude_pct"

.field private static final KEY_ENABLED:Ljava/lang/String; = "enabled"

.field private static final KEY_POS:Ljava/lang/String; = "pos_mode"

.field private static final KEY_RENDER:Ljava/lang/String; = "render_mode"

.field private static final KEY_STYLE:Ljava/lang/String; = "style_mode"

.field private static final POS_DESC:[Ljava/lang/String;

.field private static final POS_NAMES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "aura_audio_viz"

.field private static final RENDER_DESC:[Ljava/lang/String;

.field private static final RENDER_NAMES:[Ljava/lang/String;

.field private static final RING_MASK:I = 0xff

.field private static final STYLE_NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AuraAudioViz"

.field private static mChannelCount:Ljava/lang/reflect/Method; = null

.field private static volatile mComposerK:Ljava/lang/reflect/Method; = null

.field private static volatile mH21e:Ljava/lang/reflect/Method; = null

.field private static volatile mPf2d:Ljava/lang/reflect/Method; = null

.field private static mPlayState:Ljava/lang/reflect/Method; = null

.field private static volatile mUl2z0:Ljava/lang/reflect/Method; = null

.field private static volatile sAmpCb:Ljava/lang/Object; = null

.field private static volatile sAmpPct:I = 0x64

.field private static volatile sAmpRange:Ljava/lang/Object;

.field private static volatile sAmpState:Ljava/lang/Object;

.field private static final sColorCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private static volatile sCurCoverUrl:Ljava/lang/String;

.field private static volatile sEnabled:Z

.field private static volatile sEncodingOwner:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sFieldEncoding:Ljava/lang/reflect/Field;

.field private static sFieldFormat:Ljava/lang/reflect/Field;

.field private static sFieldTrack:Ljava/lang/reflect/Field;

.field private static volatile sInited:Z

.field private static volatile sLastPcmMs:J

.field private static sLastUrlCheckMs:J

.field private static volatile sLoadingCoverUrl:Ljava/lang/String;

.field private static sMethodG1:Ljava/lang/reflect/Method;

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

.field private static final sRing:[F

.field private static volatile sState:Ljava/lang/Object;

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

.field private static volatile sTargetColA:I

.field private static volatile sTargetColB:I

.field private static final sTmpSub:[F

.field private static sTriedG1:Z

.field private static volatile sWritePos:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "\u64ad\u653e\u952e\u4e0a\u4e0b"

    const-string v1, "\u64ad\u653e\u952e\u4e0b\u65b9"

    const-string v2, "\u64ad\u653e\u952e\u4e0a\u65b9"

    .line 64
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->POS_NAMES:[Ljava/lang/String;

    const-string v0, "\u64ad\u653e\u952e\u4e0a\u4e0b\u4e24\u4fa7\u7a7a\u6863\u540c\u65f6\u5f8b\u52a8"

    const-string v1, "\u64ad\u653e\u952e\u4e0e\u97f3\u91cf\u6761\u4e4b\u95f4\u7a7a\u6863"

    const-string v2, "\u65f6\u95f4\u884c\u4e0e\u64ad\u653e\u952e\u4e4b\u95f4\u7a7a\u6863"

    .line 65
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->POS_DESC:[Ljava/lang/String;

    const-string v0, "\u9713\u8679\u53d1\u5149"

    const-string v1, "\u6781\u7b80\u7ebf\u6761"

    const-string v2, "\u67d4\u548c\u5149\u6655"

    .line 66
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->RENDER_NAMES:[Ljava/lang/String;

    const-string v0, "\u9ad8\u4eae\u8367\u5149\u53d1\u5149\u706f\u7ba1"

    const-string v1, "\u65e0\u8f89\u5149\u6e05\u6670\u7ec6\u7ebf"

    const-string v2, "\u67d4\u548c\u534a\u900f\u660e\u8f89\u5149"

    .line 67
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->RENDER_DESC:[Ljava/lang/String;

    const-string v0, "\u955c\u50cf\u5bf9\u79f0"

    const-string v1, "\u7075\u52a8\u4ea4\u7ec7"

    const-string v2, "\u7ecf\u5178\u53cc\u6d41"

    .line 68
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->STYLE_NAMES:[Ljava/lang/String;

    const/16 v0, 0x100

    new-array v0, v0, [F

    .line 72
    sput-object v0, Laurabuyfix/AudioViz;->sRing:[F

    const/4 v0, 0x0

    .line 73
    sput v0, Laurabuyfix/AudioViz;->sWritePos:I

    const-wide/16 v1, 0x0

    .line 74
    sput-wide v1, Laurabuyfix/AudioViz;->sLastPcmMs:J

    .line 77
    sput-boolean v0, Laurabuyfix/AudioViz;->sInited:Z

    const/4 v3, 0x1

    .line 78
    sput-boolean v3, Laurabuyfix/AudioViz;->sEnabled:Z

    const/4 v4, 0x0

    .line 79
    sput-object v4, Laurabuyfix/AudioViz;->sState:Ljava/lang/Object;

    const v5, -0x85b3

    .line 90
    sput v5, Laurabuyfix/AudioViz;->sTargetColA:I

    const v5, -0x9cb8

    .line 91
    sput v5, Laurabuyfix/AudioViz;->sTargetColB:I

    .line 92
    sput-object v4, Laurabuyfix/AudioViz;->sCurCoverUrl:Ljava/lang/String;

    .line 93
    sput-object v4, Laurabuyfix/AudioViz;->sLoadingCoverUrl:Ljava/lang/String;

    .line 94
    sput-wide v1, Laurabuyfix/AudioViz;->sLastUrlCheckMs:J

    .line 95
    sput-object v4, Laurabuyfix/AudioViz;->sMethodG1:Ljava/lang/reflect/Method;

    .line 96
    sput-boolean v0, Laurabuyfix/AudioViz;->sTriedG1:Z

    .line 97
    new-instance v0, Laurabuyfix/AudioViz$1;

    const/16 v1, 0x40

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2, v3}, Laurabuyfix/AudioViz$1;-><init>(IFZ)V

    sput-object v0, Laurabuyfix/AudioViz;->sColorCache:Ljava/util/Map;

    .line 216
    sput-object v4, Laurabuyfix/AudioViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    .line 217
    sput-object v4, Laurabuyfix/AudioViz;->sEncodingOwner:Ljava/lang/Class;

    const/16 v0, 0x8

    new-array v0, v0, [F

    .line 218
    sput-object v0, Laurabuyfix/AudioViz;->sTmpSub:[F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Laurabuyfix/AudioViz;->renderInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100()Landroid/content/Context;
    .locals 1

    .line 37
    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sPosMode:I

    return v0
.end method

.method static synthetic access$1002(I)I
    .locals 0

    .line 37
    sput p0, Laurabuyfix/AudioViz;->sPosMode:I

    return p0
.end method

.method static synthetic access$1100(Ljava/lang/String;I)V
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/AudioViz;->savePrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1200()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sPosState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1300()[Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->RENDER_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400()Ljava/util/List;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sRenderList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1500()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sRenderMode:I

    return v0
.end method

.method static synthetic access$1502(I)I
    .locals 0

    .line 37
    sput p0, Laurabuyfix/AudioViz;->sRenderMode:I

    return p0
.end method

.method static synthetic access$1600()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sRenderState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1700()[Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->STYLE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800()Ljava/util/List;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sStyleList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1900()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sStyleMode:I

    return v0
.end method

.method static synthetic access$1902(I)I
    .locals 0

    .line 37
    sput p0, Laurabuyfix/AudioViz;->sStyleMode:I

    return p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sCurCoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2000()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sStyleState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2100(III)I
    .locals 0

    .line 37
    invoke-static {p0, p1, p2}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sAmpPct:I

    return v0
.end method

.method static synthetic access$2202(I)I
    .locals 0

    .line 37
    sput p0, Laurabuyfix/AudioViz;->sAmpPct:I

    return p0
.end method

.method static synthetic access$2300()Ljava/lang/Object;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sAmpState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2400()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sTargetColA:I

    return v0
.end method

.method static synthetic access$2500()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sTargetColB:I

    return v0
.end method

.method static synthetic access$2600()[F
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sRing:[F

    return-object v0
.end method

.method static synthetic access$2700()V
    .locals 0

    .line 37
    invoke-static {}, Laurabuyfix/AudioViz;->tickCoverColor()V

    return-void
.end method

.method static synthetic access$2800(IIF)I
    .locals 0

    .line 37
    invoke-static {p0, p1, p2}, Laurabuyfix/AudioViz;->lerpColor(IIF)I

    move-result p0

    return p0
.end method

.method static synthetic access$2900()I
    .locals 1

    .line 37
    sget v0, Laurabuyfix/AudioViz;->sWritePos:I

    return v0
.end method

.method static synthetic access$300(Landroid/graphics/Bitmap;)[I
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/AudioViz;->extractWaveColors(Landroid/graphics/Bitmap;)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3000()J
    .locals 2

    .line 37
    sget-wide v0, Laurabuyfix/AudioViz;->sLastPcmMs:J

    return-wide v0
.end method

.method static synthetic access$3100(IIF)I
    .locals 0

    .line 37
    invoke-static {p0, p1, p2}, Laurabuyfix/AudioViz;->mixColor(IIF)I

    move-result p0

    return p0
.end method

.method static synthetic access$3200(II)I
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/AudioViz;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ljava/lang/String;[I)V
    .locals 0

    .line 37
    invoke-static {p0, p1}, Laurabuyfix/AudioViz;->rememberCoverColor(Ljava/lang/String;[I)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sLoadingCoverUrl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 37
    sput-object p0, Laurabuyfix/AudioViz;->sLoadingCoverUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Laurabuyfix/AudioViz;->renderSettingsInner(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->POS_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800()Ljava/util/List;
    .locals 1

    .line 37
    sget-object v0, Laurabuyfix/AudioViz;->sPosList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$900(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I
    .locals 0

    .line 37
    invoke-static {p0, p1, p2}, Laurabuyfix/AudioViz;->resolveIndex(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I

    move-result p0

    return p0
.end method

.method private static bucketAvgColor(I[F[F[F[F)I
    .locals 7

    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    move v3, v2

    move v4, v1

    move v1, v3

    :goto_0
    const/4 v5, 0x1

    if-gt v4, v5, :cond_0

    add-int v5, p0, v4

    add-int/lit8 v5, v5, 0x24

    .line 555
    rem-int/lit8 v5, v5, 0x24

    .line 556
    aget v6, p1, v5

    add-float/2addr v1, v6

    aget v6, p2, v5

    add-float/2addr v2, v6

    aget v6, p3, v5

    add-float/2addr v3, v6

    aget v5, p4, v5

    add-float/2addr v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const p0, 0x38d1b717    # 1.0E-4f

    cmpg-float p0, v0, p0

    if-gtz p0, :cond_1

    const p0, -0x85b3

    return p0

    :cond_1
    div-float/2addr v1, v0

    float-to-int p0, v1

    div-float/2addr v2, v0

    float-to-int p1, v2

    div-float/2addr v3, v0

    float-to-int p2, v3

    .line 559
    invoke-static {p0, p1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static buildModifier()Ljava/lang/Object;
    .locals 9

    const-string v0, "a"

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 350
    :try_start_0
    invoke-static {v1}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "e5"

    .line 351
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "q"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "kf4"

    .line 352
    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "f5"

    .line 353
    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "if0"

    .line 354
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 356
    :try_start_1
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    return-object v0

    :catchall_0
    :try_start_2
    const-string v7, "hf0"

    .line 359
    invoke-static {v7}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v7, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_0

    return-object v0

    :catchall_1
    move-exception v0

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "buildModifier err: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraAudioViz"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v2
.end method

.method private static clamp(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static ctx()Landroid/content/Context;
    .locals 1

    .line 106
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static currentCoverUrl()Ljava/lang/String;
    .locals 10

    const-string v0, ""

    .line 433
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 435
    :cond_0
    sget-boolean v2, Laurabuyfix/AudioViz;->sTriedG1:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    sget-object v2, Laurabuyfix/AudioViz;->sMethodG1:Ljava/lang/reflect/Method;

    if-nez v2, :cond_4

    :cond_1
    const/4 v2, 0x1

    .line 436
    sput-boolean v2, Laurabuyfix/AudioViz;->sTriedG1:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 438
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "g1"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_3

    .line 440
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v6, v3

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 441
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    if-nez v8, :cond_2

    const-string v8, "nk6"

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move-object v2, v7

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 447
    :cond_3
    :goto_2
    sput-object v2, Laurabuyfix/AudioViz;->sMethodG1:Ljava/lang/reflect/Method;

    .line 449
    :cond_4
    sget-object v2, Laurabuyfix/AudioViz;->sMethodG1:Ljava/lang/reflect/Method;

    if-nez v2, :cond_5

    return-object v0

    :cond_5
    new-array v3, v3, [Ljava/lang/Object;

    .line 450
    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_6

    return-object v0

    .line 452
    :cond_6
    invoke-static {v1}, Laurabuyfix/FavLib;->artworkOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_7

    move-object v0, v1

    :catchall_1
    :cond_7
    return-object v0
.end method

.method private static ensureInit()V
    .locals 8

    .line 121
    sget-boolean v0, Laurabuyfix/AudioViz;->sInited:Z

    if-eqz v0, :cond_0

    return-void

    .line 122
    :cond_0
    const-class v0, Laurabuyfix/AudioViz;

    monitor-enter v0

    .line 123
    :try_start_0
    sget-boolean v1, Laurabuyfix/AudioViz;->sInited:Z

    if-eqz v1, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 125
    :try_start_1
    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v2

    const-string v4, "aura_audio_viz"

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_3

    const-string v4, "enabled"

    .line 127
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Laurabuyfix/AudioViz;->sEnabled:Z

    const-string v4, "pos_mode"

    .line 128
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x2

    invoke-static {v4, v3, v5}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result v4

    sput v4, Laurabuyfix/AudioViz;->sPosMode:I

    const-string v4, "amplitude_pct"

    const/16 v6, 0x64

    .line 129
    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v6, 0x28

    const/16 v7, 0xc8

    invoke-static {v4, v6, v7}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result v4

    sput v4, Laurabuyfix/AudioViz;->sAmpPct:I

    const-string v4, "render_mode"

    .line 130
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4, v3, v5}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result v4

    sput v4, Laurabuyfix/AudioViz;->sRenderMode:I

    const-string v4, "style_mode"

    .line 131
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2, v3, v5}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result v2

    sput v2, Laurabuyfix/AudioViz;->sStyleMode:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    :catchall_0
    :cond_3
    :try_start_2
    sput-boolean v1, Laurabuyfix/AudioViz;->sInited:Z

    .line 135
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private static ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;
    .locals 6

    const-string v0, "pos"

    .line 671
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "style"

    const-string v3, "render"

    const-string v4, "amp"

    if-eqz v1, :cond_0

    sget-object v1, Laurabuyfix/AudioViz;->sPosState:Ljava/lang/Object;

    goto :goto_0

    .line 672
    :cond_0
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Laurabuyfix/AudioViz;->sRenderState:Ljava/lang/Object;

    goto :goto_0

    .line 673
    :cond_1
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Laurabuyfix/AudioViz;->sStyleState:Ljava/lang/Object;

    goto :goto_0

    .line 674
    :cond_2
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Laurabuyfix/AudioViz;->sAmpState:Ljava/lang/Object;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    return-object v1

    .line 677
    :cond_4
    :try_start_0
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_1

    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-float p1, p1

    :goto_1
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 678
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sput-object v1, Laurabuyfix/AudioViz;->sPosState:Ljava/lang/Object;

    goto :goto_2

    .line 679
    :cond_6
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sput-object v1, Laurabuyfix/AudioViz;->sRenderState:Ljava/lang/Object;

    goto :goto_2

    .line 680
    :cond_7
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    sput-object v1, Laurabuyfix/AudioViz;->sStyleState:Ljava/lang/Object;

    goto :goto_2

    .line 681
    :cond_8
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    sput-object v1, Laurabuyfix/AudioViz;->sAmpState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 683
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ensureIntState err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraAudioViz"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_2
    return-object v1
.end method

.method private static declared-synchronized ensureSettingsPreflight()V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v1, "h21.e preflight failed: "

    const-string v2, "pf2.d preflight failed: "

    const-class v3, Laurabuyfix/AudioViz;

    monitor-enter v3

    .line 689
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    const-string v0, "pos"

    .line 690
    sget v4, Laurabuyfix/AudioViz;->sPosMode:I

    invoke-static {v0, v4}, Laurabuyfix/AudioViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    const-string v0, "amp"

    .line 691
    sget v4, Laurabuyfix/AudioViz;->sAmpPct:I

    invoke-static {v0, v4}, Laurabuyfix/AudioViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    const-string v0, "render"

    .line 692
    sget v4, Laurabuyfix/AudioViz;->sRenderMode:I

    invoke-static {v0, v4}, Laurabuyfix/AudioViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    const-string v0, "style"

    .line 693
    sget v4, Laurabuyfix/AudioViz;->sStyleMode:I

    invoke-static {v0, v4}, Laurabuyfix/AudioViz;->ensureIntState(Ljava/lang/String;I)Ljava/lang/Object;

    .line 695
    sget-object v0, Laurabuyfix/AudioViz;->sPosList:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    sget-object v4, Laurabuyfix/AudioViz;->POS_NAMES:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/AudioViz;->sPosList:Ljava/util/List;

    .line 696
    :cond_0
    sget-object v0, Laurabuyfix/AudioViz;->sRenderList:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    sget-object v4, Laurabuyfix/AudioViz;->RENDER_NAMES:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/AudioViz;->sRenderList:Ljava/util/List;

    .line 697
    :cond_1
    sget-object v0, Laurabuyfix/AudioViz;->sStyleList:Ljava/util/List;

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    sget-object v4, Laurabuyfix/AudioViz;->STYLE_NAMES:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Laurabuyfix/AudioViz;->sStyleList:Ljava/util/List;

    .line 699
    :cond_2
    sget-object v0, Laurabuyfix/AudioViz;->mPf2d:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v6, 0x9

    const/16 v7, 0x8

    const/4 v8, 0x7

    const/4 v9, 0x6

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/4 v12, 0x3

    const/16 v13, 0xc

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/16 v16, 0x0

    if-nez v0, :cond_3

    :try_start_1
    const-string v0, "pf2"

    .line 701
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v4, "d"

    new-array v5, v13, [Ljava/lang/Class;

    const-class v19, Ljava/lang/String;

    aput-object v19, v5, v16

    const-class v19, Ljava/util/List;

    aput-object v19, v5, v15

    sget-object v19, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v19, v5, v14

    const-string v19, "kf4"

    .line 702
    invoke-static/range {v19 .. v19}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v19

    aput-object v19, v5, v12

    sget-object v19, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v19, v5, v11

    const-string v19, "b70"

    invoke-static/range {v19 .. v19}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v19

    aput-object v19, v5, v10

    sget-object v19, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v19, v5, v9

    const-class v19, Ljava/util/Set;

    aput-object v19, v5, v8

    const-string v19, "nc2"

    .line 703
    invoke-static/range {v19 .. v19}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v19

    aput-object v19, v5, v7

    const-string v19, "yd2"

    invoke-static/range {v19 .. v19}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v19

    aput-object v19, v5, v6

    sget-object v19, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v18, 0xa

    aput-object v19, v5, v18

    sget-object v19, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0xb

    aput-object v19, v5, v17

    .line 701
    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->mPf2d:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    const-string v4, "AuraAudioViz"

    .line 705
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    :cond_3
    :goto_0
    sget-object v0, Laurabuyfix/AudioViz;->mH21e:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_4

    sget-object v0, Laurabuyfix/AudioViz;->mUl2z0:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v0, :cond_5

    :cond_4
    :try_start_3
    const-string v0, "h21"

    .line 710
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "e"

    new-array v4, v13, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v16

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v15

    const-string v5, "hq0"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v14

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v12

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v11

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v10

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v9

    const-class v5, Ljava/lang/Float;

    aput-object v5, v4, v8

    const-string v5, "nc2"

    .line 712
    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v7

    const-string v5, "yd2"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v6, 0xa

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v6, 0xb

    aput-object v5, v4, v6

    .line 710
    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->mH21e:Ljava/lang/reflect/Method;

    const-string v0, "ul2"

    .line 713
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "z0"

    new-array v4, v14, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v16

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v15

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->mUl2z0:Ljava/lang/reflect/Method;

    .line 714
    sget-object v0, Laurabuyfix/AudioViz;->mUl2z0:Ljava/lang/reflect/Method;

    new-array v2, v14, [Ljava/lang/Object;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v16

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v15

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->sAmpRange:Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    const-string v2, "AuraAudioViz"

    .line 716
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    :cond_5
    :goto_1
    sget-object v0, Laurabuyfix/AudioViz;->sPosCb:Ljava/lang/Object;

    if-nez v0, :cond_6

    .line 721
    new-instance v0, Laurabuyfix/AudioViz$7;

    invoke-direct {v0}, Laurabuyfix/AudioViz$7;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->sPosCb:Ljava/lang/Object;

    .line 733
    :cond_6
    sget-object v0, Laurabuyfix/AudioViz;->sRenderCb:Ljava/lang/Object;

    if-nez v0, :cond_7

    .line 734
    new-instance v0, Laurabuyfix/AudioViz$8;

    invoke-direct {v0}, Laurabuyfix/AudioViz$8;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->sRenderCb:Ljava/lang/Object;

    .line 746
    :cond_7
    sget-object v0, Laurabuyfix/AudioViz;->sStyleCb:Ljava/lang/Object;

    if-nez v0, :cond_8

    .line 747
    new-instance v0, Laurabuyfix/AudioViz$9;

    invoke-direct {v0}, Laurabuyfix/AudioViz$9;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->sStyleCb:Ljava/lang/Object;

    .line 759
    :cond_8
    sget-object v0, Laurabuyfix/AudioViz;->sAmpCb:Ljava/lang/Object;

    if-nez v0, :cond_9

    .line 760
    new-instance v0, Laurabuyfix/AudioViz$10;

    invoke-direct {v0}, Laurabuyfix/AudioViz$10;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AudioViz;->sAmpCb:Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 776
    :cond_9
    monitor-exit v3

    return-void

    :catchall_2
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static ensureState()Ljava/lang/Object;
    .locals 4

    .line 139
    sget-object v0, Laurabuyfix/AudioViz;->sState:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    .line 141
    :cond_0
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    .line 143
    :try_start_0
    sget-boolean v1, Laurabuyfix/AudioViz;->sEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 144
    sput-object v0, Laurabuyfix/AudioViz;->sState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 146
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ensureState err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AuraAudioViz"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v0
.end method

.method private static extractWaveColors(Landroid/graphics/Bitmap;)[I
    .locals 30

    move-object/from16 v0, p0

    if-eqz v0, :cond_16

    .line 468
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_16

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-lez v3, :cond_16

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-gtz v3, :cond_0

    goto/16 :goto_b

    .line 469
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const/16 v4, 0x40

    const/4 v5, 0x1

    if-gt v3, v4, :cond_2

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-le v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :catchall_0
    move-object/from16 v23, v0

    const/4 v2, 0x0

    goto/16 :goto_a

    .line 470
    :cond_2
    :goto_0
    :try_start_2
    invoke-static {v0, v4, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    move v3, v5

    .line 473
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/16 v7, 0x24

    new-array v8, v7, [F

    new-array v9, v7, [F

    new-array v10, v7, [F

    new-array v11, v7, [F

    new-array v12, v7, [F

    new-array v13, v7, [F

    new-array v14, v7, [F

    const/4 v15, 0x3

    new-array v1, v15, [F

    const-wide/16 v16, 0x0

    move-wide/from16 v18, v16

    const/4 v15, 0x0

    :goto_2
    const/16 v20, 0x2

    if-ge v15, v6, :cond_8

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v4, :cond_7

    .line 486
    invoke-virtual {v0, v7, v15}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v21

    .line 487
    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    const/16 v2, 0x78

    if-ge v5, v2, :cond_3

    move-object/from16 v23, v0

    move-object/from16 v24, v1

    move/from16 v22, v4

    move/from16 v25, v6

    move/from16 v26, v7

    move-object v1, v14

    move/from16 v29, v15

    goto/16 :goto_5

    .line 488
    :cond_3
    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->green(I)I

    move-result v5

    move/from16 v22, v4

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    invoke-static {v2, v5, v4, v1}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    const/4 v2, 0x0

    aget v4, v1, v2

    const/4 v2, 0x1

    aget v5, v1, v2

    aget v2, v1, v20
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object/from16 v23, v0

    move-object/from16 v24, v1

    float-to-double v0, v5

    cmpl-double v25, v0, v18

    if-lez v25, :cond_4

    move-wide/from16 v18, v0

    :cond_4
    const/high16 v0, 0x41200000    # 10.0f

    div-float v0, v4, v0

    float-to-int v0, v0

    const/16 v1, 0x24

    .line 491
    :try_start_4
    rem-int/2addr v0, v1

    if-gez v0, :cond_5

    add-int/lit8 v0, v0, 0x24

    :cond_5
    mul-float v1, v5, v5

    move/from16 v25, v6

    move/from16 v26, v7

    float-to-double v6, v1

    const-wide v27, 0x3ffccccccccccccdL    # 1.8

    mul-double v6, v6, v27

    const-wide v27, 0x3fa47ae147ae147bL    # 0.04

    add-double v6, v6, v27

    const/high16 v1, 0x3e800000    # 0.25f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_6

    const-wide v27, 0x3fd6666666666666L    # 0.35

    move-object v1, v14

    move/from16 v29, v15

    goto :goto_4

    :cond_6
    const-wide v27, 0x3fe6666666666666L    # 0.7

    move-object v1, v14

    move/from16 v29, v15

    float-to-double v14, v2

    mul-double v14, v14, v27

    const-wide v27, 0x3fd3333333333333L    # 0.3

    add-double v27, v14, v27

    :goto_4
    mul-double v6, v6, v27

    double-to-float v6, v6

    .line 494
    aget v7, v8, v0

    add-float/2addr v7, v6

    aput v7, v8, v0

    .line 495
    aget v7, v9, v0

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->red(I)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v6

    add-float/2addr v7, v14

    aput v7, v9, v0

    .line 496
    aget v7, v10, v0

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->green(I)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v6

    add-float/2addr v7, v14

    aput v7, v10, v0

    .line 497
    aget v7, v11, v0

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v6

    add-float/2addr v7, v14

    aput v7, v11, v0

    .line 498
    aget v7, v12, v0

    mul-float/2addr v4, v6

    add-float/2addr v7, v4

    aput v7, v12, v0

    .line 499
    aget v4, v13, v0

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    aput v4, v13, v0

    .line 500
    aget v4, v1, v0

    mul-float/2addr v2, v6

    add-float/2addr v4, v2

    aput v4, v1, v0

    float-to-double v4, v6

    add-double v16, v16, v4

    :goto_5
    add-int/lit8 v7, v26, 0x1

    move-object v14, v1

    move/from16 v4, v22

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    move/from16 v6, v25

    move/from16 v15, v29

    const/4 v5, 0x1

    goto/16 :goto_3

    :cond_7
    move-object/from16 v23, v0

    move-object/from16 v24, v1

    move/from16 v22, v4

    move/from16 v25, v6

    move-object v1, v14

    move/from16 v29, v15

    add-int/lit8 v15, v29, 0x1

    move-object/from16 v1, v24

    const/4 v5, 0x1

    const/16 v7, 0x24

    goto/16 :goto_2

    :cond_8
    move-object/from16 v23, v0

    const-wide v0, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v0, v16, v0

    if-gtz v0, :cond_a

    const v0, -0x85b3

    const v1, -0x9cb8

    .line 504
    filled-new-array {v0, v1}, [I

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-eqz v3, :cond_9

    if-eqz v23, :cond_9

    .line 547
    :try_start_5
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    :cond_9
    return-object v0

    :cond_a
    const-wide v0, 0x3fb99999a0000000L    # 0.10000000149011612

    cmpg-double v0, v18, v0

    if-gez v0, :cond_c

    const/16 v0, 0xe8

    const/16 v1, 0xf0

    const/16 v2, 0xe4

    .line 508
    :try_start_6
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/16 v1, 0xbc

    const/16 v2, 0xce

    const/16 v4, 0xb0

    .line 509
    invoke-static {v4, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 510
    filled-new-array {v0, v1}, [I

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v3, :cond_b

    if-eqz v23, :cond_b

    .line 547
    :try_start_7
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    :cond_b
    return-object v0

    :cond_c
    const/4 v0, 0x0

    const/16 v1, 0x24

    const/4 v2, 0x1

    :goto_6
    if-ge v2, v1, :cond_e

    .line 514
    :try_start_8
    aget v1, v8, v2

    aget v4, v8, v0

    cmpl-float v1, v1, v4

    if-lez v1, :cond_d

    move v0, v2

    :cond_d
    add-int/lit8 v2, v2, 0x1

    const/16 v1, 0x24

    goto :goto_6

    .line 516
    :cond_e
    invoke-static {v0, v9, v10, v11, v8}, Laurabuyfix/AudioViz;->bucketAvgColor(I[F[F[F[F)I

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    const v4, 0x3f5c28f6    # 0.86f

    const v5, 0x3f6b851f    # 0.92f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 517
    invoke-static {v1, v2, v5, v4, v6}, Laurabuyfix/AudioViz;->tuneVivid(IFFFF)I

    move-result v1

    const/4 v2, 0x0

    const/4 v7, -0x1

    move v14, v2

    move v13, v7

    const/4 v7, 0x0

    :goto_7
    const/high16 v15, 0x43b40000    # 360.0f

    const/16 v4, 0x24

    if-ge v7, v4, :cond_12

    .line 523
    aget v4, v8, v7

    cmpg-float v17, v4, v2

    if-gtz v17, :cond_f

    goto :goto_8

    .line 524
    :cond_f
    aget v17, v12, v7

    const v2, 0x38d1b717    # 1.0E-4f

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float v17, v17, v4

    aget v4, v12, v0

    aget v5, v8, v0

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v4, v2

    sub-float v17, v17, v4

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x43340000    # 180.0f

    cmpl-float v4, v2, v4

    if-lez v4, :cond_10

    sub-float v2, v15, v2

    :cond_10
    const/high16 v4, 0x41f00000    # 30.0f

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_11

    .line 526
    aget v2, v8, v7

    cmpl-float v4, v2, v14

    if-lez v4, :cond_11

    move v14, v2

    move v13, v7

    :cond_11
    :goto_8
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x0

    const v4, 0x3f5c28f6    # 0.86f

    const v5, 0x3f6b851f    # 0.92f

    goto :goto_7

    :cond_12
    const v2, 0x3f6147ae    # 0.88f

    if-ltz v13, :cond_13

    .line 530
    aget v0, v8, v0

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v4

    cmpl-float v0, v14, v0

    if-ltz v0, :cond_13

    .line 531
    invoke-static {v13, v9, v10, v11, v8}, Laurabuyfix/AudioViz;->bucketAvgColor(I[F[F[F[F)I

    move-result v0

    const v4, 0x3f147ae1    # 0.58f

    const v5, 0x3f6b851f    # 0.92f

    .line 532
    invoke-static {v0, v4, v5, v2, v6}, Laurabuyfix/AudioViz;->tuneVivid(IFFFF)I

    move-result v0

    goto :goto_9

    :cond_13
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 536
    invoke-static {v1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v4, 0x0

    aget v5, v0, v4

    const/high16 v7, 0x42000000    # 32.0f

    add-float/2addr v5, v7

    rem-float/2addr v5, v15

    aput v5, v0, v4

    const/4 v4, 0x1

    aget v5, v0, v4

    const v7, 0x3f5c28f6    # 0.86f

    mul-float/2addr v5, v7

    .line 538
    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v0, v4

    aput v6, v0, v20

    .line 540
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    :goto_9
    const/high16 v2, -0x1000000

    or-int/2addr v1, v2

    or-int/2addr v0, v2

    .line 542
    filled-new-array {v1, v0}, [I

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v3, :cond_14

    if-eqz v23, :cond_14

    .line 547
    :try_start_9
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    :cond_14
    return-object v0

    :catchall_4
    move-object/from16 v23, v0

    :catchall_5
    move v2, v3

    goto :goto_a

    :catchall_6
    const/4 v4, 0x0

    move-object/from16 v23, v0

    move v2, v4

    :goto_a
    if-eqz v2, :cond_15

    if-eqz v23, :cond_15

    :try_start_a
    invoke-virtual/range {v23 .. v23}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :catchall_7
    :cond_15
    const/4 v0, 0x0

    return-object v0

    :cond_16
    :goto_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isAudioActive()Z
    .locals 4

    .line 187
    sget-wide v0, Laurabuyfix/AudioViz;->sLastPcmMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Laurabuyfix/AudioViz;->sLastPcmMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x104

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isOn()Z
    .locals 2

    .line 153
    invoke-static {}, Laurabuyfix/AudioViz;->ensureState()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 157
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 160
    :catchall_0
    :cond_0
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    .line 161
    sget-boolean v0, Laurabuyfix/AudioViz;->sEnabled:Z

    return v0
.end method

.method public static isOnFast()Z
    .locals 1

    .line 165
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    .line 166
    sget-boolean v0, Laurabuyfix/AudioViz;->sEnabled:Z

    return v0
.end method

.method private static lerpColor(IIF)I
    .locals 6

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    return p0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    const/high16 v1, -0x1000000

    if-ltz v0, :cond_1

    or-int p0, p1, v1

    return p0

    :cond_1
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p0, p0, 0xff

    shr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v5, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v5, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v5, v0

    float-to-int v3, v5

    int-to-float v5, v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float/2addr v2, p2

    add-float/2addr v5, v2

    add-float/2addr v5, v0

    float-to-int v2, v5

    int-to-float v4, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v4, p0

    add-float/2addr v4, v0

    float-to-int p0, v4

    shl-int/lit8 p1, v3, 0x10

    or-int/2addr p1, v1

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method public static levelNow()F
    .locals 7

    const/4 v0, 0x0

    .line 172
    :try_start_0
    sget v1, Laurabuyfix/AudioViz;->sWritePos:I

    .line 175
    sget-object v2, Laurabuyfix/AudioViz;->sRing:[F

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    move v4, v0

    :goto_0
    const/16 v5, 0x18

    if-ge v3, v5, :cond_0

    .line 176
    :try_start_1
    sget-object v5, Laurabuyfix/AudioViz;->sRing:[F

    sub-int v6, v1, v3

    and-int/lit16 v6, v6, 0xff

    aget v5, v5, v6

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 177
    :cond_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-float v1, v5

    div-float/2addr v4, v1

    const v1, 0x3dcccccd    # 0.1f

    sub-float/2addr v4, v1

    const v1, 0x3f19999a    # 0.6f

    div-float/2addr v4, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 179
    :try_start_2
    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return v0

    :catchall_0
    move-exception v1

    .line 177
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return v0
.end method

.method private static mixColor(IIF)I
    .locals 0

    .line 584
    invoke-static {p0, p1, p2}, Laurabuyfix/AudioViz;->lerpColor(IIF)I

    move-result p0

    return p0
.end method

.method public static onPcm(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 223
    :try_start_0
    sget-boolean v2, Laurabuyfix/AudioViz;->sEnabled:Z

    if-nez v2, :cond_0

    invoke-static {}, Laurabuyfix/AuraProgress;->pcmNeeded()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 224
    :cond_0
    instance-of v2, v1, Ljava/nio/ByteBuffer;

    if-nez v2, :cond_1

    return-void

    .line 225
    :cond_1
    check-cast v1, Ljava/nio/ByteBuffer;

    .line 226
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 227
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    sub-int/2addr v3, v2

    const/16 v4, 0x40

    if-ge v3, v4, :cond_2

    return-void

    .line 233
    :cond_2
    sget-object v4, Laurabuyfix/AudioViz;->sFieldTrack:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-nez v4, :cond_3

    .line 234
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "a"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    sput-object v4, Laurabuyfix/AudioViz;->sFieldTrack:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 236
    :catchall_0
    :cond_3
    :try_start_2
    sget-object v4, Laurabuyfix/AudioViz;->sFieldTrack:Ljava/lang/reflect/Field;

    if-eqz v4, :cond_4

    .line 237
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 238
    instance-of v5, v4, Landroid/media/AudioTrack;

    if-eqz v5, :cond_4

    check-cast v4, Landroid/media/AudioTrack;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eqz v4, :cond_6

    .line 243
    :try_start_3
    invoke-virtual {v4}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v7

    if-eq v7, v5, :cond_5

    return-void

    .line 244
    :cond_5
    invoke-virtual {v4}, Landroid/media/AudioTrack;->getChannelCount()I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-lez v4, :cond_6

    goto :goto_1

    :catchall_1
    :cond_6
    move v4, v6

    :goto_1
    const/16 v7, 0x16

    const/4 v8, 0x4

    .line 251
    :try_start_4
    sget-object v9, Laurabuyfix/AudioViz;->sFieldFormat:Ljava/lang/reflect/Field;

    if-nez v9, :cond_7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "b"

    invoke-virtual {v9, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    sput-object v9, Laurabuyfix/AudioViz;->sFieldFormat:Ljava/lang/reflect/Field;

    .line 252
    :cond_7
    sget-object v9, Laurabuyfix/AudioViz;->sFieldFormat:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 254
    sget-object v9, Laurabuyfix/AudioViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    if-eqz v9, :cond_8

    sget-object v9, Laurabuyfix/AudioViz;->sEncodingOwner:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    if-eq v9, v10, :cond_9

    .line 255
    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "a"

    invoke-virtual {v9, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 256
    sput-object v9, Laurabuyfix/AudioViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    .line 257
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    sput-object v9, Laurabuyfix/AudioViz;->sEncodingOwner:Ljava/lang/Class;

    .line 259
    :cond_9
    sget-object v9, Laurabuyfix/AudioViz;->sFieldEncoding:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eq v0, v6, :cond_b

    if-eq v0, v5, :cond_b

    if-eq v0, v8, :cond_b

    if-ne v0, v7, :cond_a

    goto :goto_2

    :catchall_2
    :cond_a
    move v0, v6

    :cond_b
    :goto_2
    const/4 v9, 0x1

    if-eq v0, v8, :cond_d

    if-ne v0, v7, :cond_c

    goto :goto_3

    :cond_c
    if-ne v0, v5, :cond_e

    move v6, v9

    goto :goto_4

    :cond_d
    :goto_3
    move v6, v8

    :cond_e
    :goto_4
    mul-int/2addr v6, v4

    if-gtz v6, :cond_f

    move v6, v8

    .line 268
    :cond_f
    :try_start_5
    div-int/2addr v3, v6

    const/16 v4, 0x8

    if-ge v3, v4, :cond_10

    return-void

    .line 272
    :cond_10
    div-int/lit8 v10, v3, 0x8

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 274
    sget-object v11, Laurabuyfix/AudioViz;->sTmpSub:[F

    monitor-enter v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_5
    if-ge v13, v4, :cond_17

    mul-int v15, v13, v10

    if-lt v15, v3, :cond_11

    goto/16 :goto_a

    :cond_11
    add-int v4, v15, v10

    .line 278
    :try_start_6
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int v12, v4, v15

    .line 279
    div-int/lit16 v12, v12, 0x80

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/16 v16, 0x0

    move/from16 v17, v16

    const/4 v9, 0x0

    :goto_6
    if-ge v15, v4, :cond_15

    mul-int v18, v15, v6

    add-int v5, v2, v18

    if-ne v0, v8, :cond_12

    .line 286
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v5

    :goto_7
    const/4 v7, 0x3

    goto :goto_9

    :cond_12
    if-ne v0, v7, :cond_13

    .line 288
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    int-to-float v5, v5

    const/high16 v18, 0x4f000000

    div-float v5, v5, v18

    goto :goto_7

    :cond_13
    const/4 v7, 0x3

    if-ne v0, v7, :cond_14

    .line 290
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    int-to-float v5, v5

    const/high16 v19, 0x43000000    # 128.0f

    goto :goto_8

    .line 292
    :cond_14
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    int-to-float v5, v5

    const/high16 v19, 0x47000000    # 32768.0f

    :goto_8
    div-float v5, v5, v19

    .line 294
    :goto_9
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float v17, v17, v5

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v15, v12

    move v5, v7

    const/16 v7, 0x16

    goto :goto_6

    :cond_15
    move v7, v5

    .line 297
    sget-object v4, Laurabuyfix/AudioViz;->sTmpSub:[F

    add-int/lit8 v5, v14, 0x1

    if-lez v9, :cond_16

    int-to-float v9, v9

    div-float v16, v17, v9

    :cond_16
    aput v16, v4, v14

    add-int/lit8 v13, v13, 0x1

    move v14, v5

    move v5, v7

    const/16 v4, 0x8

    const/16 v7, 0x16

    const/4 v9, 0x1

    goto :goto_5

    .line 300
    :cond_17
    :goto_a
    sget v0, Laurabuyfix/AudioViz;->sWritePos:I

    .line 301
    sget-object v1, Laurabuyfix/AudioViz;->sRing:[F

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/4 v12, 0x0

    :goto_b
    if-ge v12, v14, :cond_18

    .line 303
    :try_start_7
    sget-object v2, Laurabuyfix/AudioViz;->sTmpSub:[F

    aget v2, v2, v12

    const v3, 0x4099999a    # 4.8f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    .line 304
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-double v2, v2

    const-wide v4, 0x3fe70a3d70a3d70aL    # 0.72

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xff

    .line 306
    sget-object v3, Laurabuyfix/AudioViz;->sRing:[F

    aput v2, v3, v0

    add-int/lit8 v12, v12, 0x1

    goto :goto_b

    .line 308
    :cond_18
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 309
    :try_start_8
    sput v0, Laurabuyfix/AudioViz;->sWritePos:I

    .line 310
    monitor-exit v11
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 311
    :try_start_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Laurabuyfix/AudioViz;->sLastPcmMs:J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_c

    :catchall_3
    move-exception v0

    .line 308
    :try_start_a
    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    throw v0

    :catchall_4
    move-exception v0

    .line 310
    monitor-exit v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    :goto_c
    return-void
.end method

.method public static onToggle(Ljava/lang/Object;)V
    .locals 6

    const-string v0, "AuraAudioViz"

    const-string v1, "audio viz toggle -> "

    const-string v2, "onToggle stSet err: "

    .line 193
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    .line 194
    instance-of v3, p0, Ljava/lang/Boolean;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    sget-boolean p0, Laurabuyfix/AudioViz;->sEnabled:Z

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    move p0, v4

    .line 195
    :goto_0
    sput-boolean p0, Laurabuyfix/AudioViz;->sEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 197
    :try_start_1
    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v3

    const-string v5, "aura_audio_viz"

    invoke-virtual {v3, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_3

    .line 198
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "enabled"

    invoke-interface {v3, v4, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 201
    :catchall_0
    :cond_3
    :try_start_2
    invoke-static {}, Laurabuyfix/AudioViz;->ensureState()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 202
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v3, v4}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    .line 204
    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :cond_4
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    .line 208
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onToggle err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method private static readIntState(Ljava/lang/Object;III)I
    .locals 1

    .line 659
    invoke-static {}, Laurabuyfix/AudioViz;->ensureInit()V

    if-eqz p0, :cond_0

    .line 662
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 663
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0, p2, p3}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 666
    :catchall_0
    :cond_0
    invoke-static {p1, p2, p3}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result p0

    return p0
.end method

.method private static rememberCoverColor(Ljava/lang/String;[I)V
    .locals 1

    .line 422
    sget-object v0, Laurabuyfix/AudioViz;->sColorCache:Ljava/util/Map;

    monitor-enter v0

    .line 423
    :try_start_0
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 425
    sget-object v0, Laurabuyfix/AudioViz;->sCurCoverUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 426
    aget p0, p1, p0

    sput p0, Laurabuyfix/AudioViz;->sTargetColA:I

    const/4 p0, 0x1

    .line 427
    aget p0, p1, p0

    sput p0, Laurabuyfix/AudioViz;->sTargetColB:I

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    .line 424
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 320
    :cond_0
    :try_start_0
    new-instance v0, Laurabuyfix/AudioViz$2;

    invoke-direct {v0, p0}, Laurabuyfix/AudioViz$2;-><init>(Ljava/lang/Object;)V

    const v1, 0x5a170021

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "render err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraAudioViz"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V
    .locals 7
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

    const-string v0, "AuraAudioViz"

    .line 638
    sget-object v1, Laurabuyfix/AudioViz;->mPf2d:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_3

    if-nez p4, :cond_0

    goto/16 :goto_1

    .line 641
    :cond_0
    :try_start_0
    sget-object v1, Laurabuyfix/AudioViz;->mComposerK:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "k"

    new-array v5, v2, [Ljava/lang/Class;

    const-string v6, "so5"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/AudioViz;->mComposerK:Ljava/lang/reflect/Method;

    :cond_1
    const-string v1, "h21"

    .line 642
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "a"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 643
    sget-object v5, Laurabuyfix/AudioViz;->mComposerK:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_2

    return-void

    .line 650
    :cond_2
    :try_start_1
    sget-object v5, Laurabuyfix/AudioViz;->mPf2d:Ljava/lang/reflect/Method;

    const/16 v6, 0xc

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v3

    aput-object p2, v6, v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x2

    aput-object p2, v6, p3

    const/4 p2, 0x3

    aput-object v4, v6, p2

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 p3, 0x4

    aput-object p2, v6, p3

    const/4 p2, 0x5

    aput-object v1, v6, p2

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 p3, 0x6

    aput-object p2, v6, p3

    const/4 p2, 0x7

    aput-object v4, v6, p2

    const/16 p2, 0x8

    aput-object p4, v6, p2

    const/16 p2, 0x9

    aput-object p0, v6, p2

    .line 652
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/16 p2, 0xa

    aput-object p0, v6, p2

    const/16 p0, 0xd8

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/16 p2, 0xb

    aput-object p0, v6, p2

    .line 650
    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 654
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " dropdown row err: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :catchall_1
    move-exception p0

    .line 645
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "b70 lookup err: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method private static renderInner(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 331
    invoke-static {}, Laurabuyfix/AudioViz;->isOn()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 332
    :cond_0
    invoke-static {}, Laurabuyfix/AudioViz;->buildModifier()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 334
    :cond_1
    new-instance v1, Laurabuyfix/AudioViz$3;

    invoke-direct {v1}, Laurabuyfix/AudioViz$3;-><init>()V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 340
    new-instance v2, Laurabuyfix/AudioViz$4;

    invoke-direct {v2}, Laurabuyfix/AudioViz$4;-><init>()V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 345
    invoke-static {v1, v0, v2, p0, v3}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

.method public static renderSettings(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 595
    :cond_0
    :try_start_0
    new-instance v0, Laurabuyfix/AudioViz$6;

    invoke-direct {v0, p0}, Laurabuyfix/AudioViz$6;-><init>(Ljava/lang/Object;)V

    const v1, 0x5a170022

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 601
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "renderSettings err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraAudioViz"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static renderSettingsInner(Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 606
    invoke-static {}, Laurabuyfix/AudioViz;->isOn()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 607
    :cond_0
    invoke-static {}, Laurabuyfix/AudioViz;->ensureSettingsPreflight()V

    .line 610
    sget-object v0, Laurabuyfix/AudioViz;->sPosState:Ljava/lang/Object;

    sget v1, Laurabuyfix/AudioViz;->sPosMode:I

    sget-object v2, Laurabuyfix/AudioViz;->POS_NAMES:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2}, Laurabuyfix/AudioViz;->readIntState(Ljava/lang/Object;III)I

    move-result v0

    .line 611
    sget-object v1, Laurabuyfix/AudioViz;->sPosList:Ljava/util/List;

    sget-object v2, Laurabuyfix/AudioViz;->sPosCb:Ljava/lang/Object;

    const-string v5, "\u663e\u793a\u4f4d\u7f6e"

    invoke-static {p0, v5, v1, v0, v2}, Laurabuyfix/AudioViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    .line 614
    sget-object v0, Laurabuyfix/AudioViz;->sAmpState:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 615
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0

    :cond_1
    sget v0, Laurabuyfix/AudioViz;->sAmpPct:I

    :goto_0
    const/16 v1, 0x28

    const/16 v2, 0xc8

    .line 616
    invoke-static {v0, v1, v2}, Laurabuyfix/AudioViz;->clamp(III)I

    move-result v0

    .line 617
    sget-object v1, Laurabuyfix/AudioViz;->mH21e:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    sget-object v1, Laurabuyfix/AudioViz;->mComposerK:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    .line 619
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 620
    sget-object v2, Laurabuyfix/AudioViz;->mH21e:Ljava/lang/reflect/Method;

    const/16 v5, 0xc

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "\u632f\u5e45\u5927\u5c0f"

    aput-object v6, v5, v4

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v3

    sget-object v0, Laurabuyfix/AudioViz;->sAmpRange:Ljava/lang/Object;

    const/4 v6, 0x2

    aput-object v0, v5, v6

    const/4 v0, 0x3

    aput-object v1, v5, v0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x4

    aput-object v0, v5, v1

    .line 621
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v5, v1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v5, v1

    const/4 v0, 0x7

    const/4 v1, 0x0

    aput-object v1, v5, v0

    sget-object v0, Laurabuyfix/AudioViz;->sAmpCb:Ljava/lang/Object;

    const/16 v6, 0x8

    aput-object v0, v5, v6

    const/16 v0, 0x9

    aput-object p0, v5, v0

    .line 622
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v6, 0xa

    aput-object v0, v5, v6

    const/16 v0, 0xf0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v6, 0xb

    aput-object v0, v5, v6

    .line 620
    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 624
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "amp slider row err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AuraAudioViz"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    :cond_2
    :goto_1
    sget-object v0, Laurabuyfix/AudioViz;->sRenderState:Ljava/lang/Object;

    sget v1, Laurabuyfix/AudioViz;->sRenderMode:I

    sget-object v2, Laurabuyfix/AudioViz;->RENDER_NAMES:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v3

    invoke-static {v0, v1, v4, v2}, Laurabuyfix/AudioViz;->readIntState(Ljava/lang/Object;III)I

    move-result v0

    .line 630
    sget-object v1, Laurabuyfix/AudioViz;->sRenderList:Ljava/util/List;

    sget-object v2, Laurabuyfix/AudioViz;->sRenderCb:Ljava/lang/Object;

    const-string v5, "\u6e32\u67d3\u65b9\u5f0f"

    invoke-static {p0, v5, v1, v0, v2}, Laurabuyfix/AudioViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    .line 633
    sget-object v0, Laurabuyfix/AudioViz;->sStyleState:Ljava/lang/Object;

    sget v1, Laurabuyfix/AudioViz;->sStyleMode:I

    sget-object v2, Laurabuyfix/AudioViz;->STYLE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v3

    invoke-static {v0, v1, v4, v2}, Laurabuyfix/AudioViz;->readIntState(Ljava/lang/Object;III)I

    move-result v0

    .line 634
    sget-object v1, Laurabuyfix/AudioViz;->sStyleList:Ljava/util/List;

    sget-object v2, Laurabuyfix/AudioViz;->sStyleCb:Ljava/lang/Object;

    const-string v3, "\u66f2\u7ebf\u6837\u5f0f"

    invoke-static {p0, v3, v1, v0, v2}, Laurabuyfix/AudioViz;->renderDropdown(Ljava/lang/Object;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)V

    return-void
.end method

.method private static resolveIndex(Ljava/lang/Object;[Ljava/lang/String;Ljava/util/List;)I
    .locals 5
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

    .line 779
    array-length v0, p1

    .line 781
    :try_start_0
    instance-of v1, p0, Ljava/lang/Integer;

    if-nez v1, :cond_5

    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    goto :goto_2

    .line 784
    :cond_0
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 785
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    .line 786
    aget-object v4, p1, v3

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_4

    .line 788
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_4

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 791
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_6

    if-ge p1, v0, :cond_6

    return p1

    .line 782
    :cond_5
    :goto_2
    move-object p1, p0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz p1, :cond_6

    if-ge p1, v0, :cond_6

    return p1

    .line 796
    :catchall_0
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onSelect unknown arg="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraAudioViz"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method private static savePrefInt(Ljava/lang/String;I)V
    .locals 3

    .line 115
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->ctx()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "aura_audio_viz"

    const/4 v2, 0x0

    .line 116
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static tickCoverColor()V
    .locals 6

    .line 371
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 372
    sget-wide v2, Laurabuyfix/AudioViz;->sLastUrlCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 373
    :cond_0
    sput-wide v0, Laurabuyfix/AudioViz;->sLastUrlCheckMs:J

    .line 375
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->currentCoverUrl()Ljava/lang/String;

    move-result-object v0

    .line 376
    sget-object v1, Laurabuyfix/AudioViz;->sCurCoverUrl:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 377
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 378
    :cond_1
    sput-object v0, Laurabuyfix/AudioViz;->sCurCoverUrl:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 379
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 384
    :cond_2
    sget-object v1, Laurabuyfix/AudioViz;->sColorCache:Ljava/util/Map;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 385
    :try_start_1
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    if-eqz v2, :cond_3

    .line 386
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    const/4 v0, 0x0

    .line 387
    aget v0, v2, v0

    sput v0, Laurabuyfix/AudioViz;->sTargetColA:I

    const/4 v0, 0x1

    .line 388
    aget v0, v2, v0

    sput v0, Laurabuyfix/AudioViz;->sTargetColB:I

    .line 389
    monitor-exit v1

    return-void

    .line 391
    :cond_3
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 393
    :try_start_2
    invoke-static {v0}, Laurabuyfix/CoverOverlay;->peekReal(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 394
    :try_start_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_4

    .line 395
    invoke-static {v1}, Laurabuyfix/AudioViz;->extractWaveColors(Landroid/graphics/Bitmap;)[I

    move-result-object v1

    if-eqz v1, :cond_4

    .line 397
    invoke-static {v0, v1}, Laurabuyfix/AudioViz;->rememberCoverColor(Ljava/lang/String;[I)V

    return-void

    .line 401
    :cond_4
    sget-object v1, Laurabuyfix/AudioViz;->sLoadingCoverUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    return-void

    .line 402
    :cond_5
    sput-object v0, Laurabuyfix/AudioViz;->sLoadingCoverUrl:Ljava/lang/String;

    .line 403
    new-instance v1, Laurabuyfix/AudioViz$5;

    invoke-direct {v1, v0}, Laurabuyfix/AudioViz$5;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xa0

    invoke-static {v0, v2, v1}, Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 391
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0

    :cond_6
    :goto_1
    const v0, -0x85b3

    .line 380
    sput v0, Laurabuyfix/AudioViz;->sTargetColA:I

    const v0, -0x9cb8

    .line 381
    sput v0, Laurabuyfix/AudioViz;->sTargetColB:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    const-string v1, "AuraAudioViz"

    .line 417
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tickCoverColor err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private static tuneVivid(IFFFF)I
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 564
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p0, 0x1

    aget v1, v0, p0

    cmpg-float v1, v1, p1

    if-gez v1, :cond_0

    aput p1, v0, p0

    :cond_0
    aget p1, v0, p0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    aput p2, v0, p0

    :cond_1
    const/4 p0, 0x2

    aget p1, v0, p0

    cmpg-float p1, p1, p3

    if-gez p1, :cond_2

    aput p3, v0, p0

    :cond_2
    aget p1, v0, p0

    cmpl-float p1, p1, p4

    if-lez p1, :cond_3

    aput p4, v0, p0

    .line 569
    :cond_3
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    const/high16 p1, -0x1000000

    or-int/2addr p0, p1

    return p0
.end method

.method private static withAlpha(II)I
    .locals 2

    .line 588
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
