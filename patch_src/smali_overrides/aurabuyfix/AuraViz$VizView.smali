.class public final Laurabuyfix/AuraViz$VizView;
.super Landroid/view/View;
.source "AuraViz.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraViz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VizView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraViz$VizView$Band;
    }
.end annotation


# instance fields
.field private activity:F

.field private final aurF1:Landroid/graphics/Path;

.field private final aurF2:Landroid/graphics/Path;

.field private final aurF3:Landroid/graphics/Path;

.field private aurG1:Landroid/graphics/LinearGradient;

.field private aurG1C:I

.field private aurG1Y0:F

.field private aurG1Y1:F

.field private aurG2:Landroid/graphics/LinearGradient;

.field private aurG2C:I

.field private aurG2Y0:F

.field private aurG2Y1:F

.field private aurG3:Landroid/graphics/LinearGradient;

.field private aurG3C:I

.field private aurG3Y0:F

.field private aurG3Y1:F

.field private final aurP1:Landroid/graphics/Path;

.field private final aurP2:Landroid/graphics/Path;

.field private final aurP3:Landroid/graphics/Path;

.field private aurPh1:F

.field private aurPh2:F

.field private aurPh3:F

.field private final aurX:[F

.field private final aurY1:[F

.field private final aurY2:[F

.field private final aurY3:[F

.field private final auxX:[F

.field private final auxYA:[F

.field private final auxYB:[F

.field private final bandA:Laurabuyfix/AuraViz$VizView$Band;

.field private final bandB:Laurabuyfix/AuraViz$VizView$Band;

.field private final bands:[F

.field private c0:I

.field private c1:I

.field private chainSpin:F

.field private colA:I

.field private colB:I

.field private colB0:I

.field private colBM:I

.field private colBT:I

.field private coverLum:F

.field private darken:F

.field private final density:F

.field private final dispBands:[F

.field private final envA:[F

.field private glowBoost:F

.field private final hsBuf:[F

.field private lastDbgMs:J

.field private lastDt:F

.field private lastFrameMs:J

.field private final mapPts:[F

.field private nowSec:F

.field private final pBar:Landroid/graphics/Paint;

.field private final pFill:Landroid/graphics/Paint;

.field private final pGlow:Landroid/graphics/Paint;

.field private final pLine:Landroid/graphics/Paint;

.field private final pRnd:Ljava/util/Random;

.field private final pathEcho:Landroid/graphics/Path;

.field private final pathFill:Landroid/graphics/Path;

.field private final pathMain:Landroid/graphics/Path;

.field private phase:F

.field private final ptsU:[F

.field private final ptsU2:[F

.field private final ptsX:[F

.field private final rawTmp:[F

.field private ribB:I

.field private ribG1:Landroid/graphics/Shader;

.field private ribG2:Landroid/graphics/Shader;

.field private ribLB:I

.field private ribLM:I

.field private ribLT:I

.field private ribLX0:F

.field private ribLX1:F

.field private ribLineG:Landroid/graphics/Shader;

.field private ribM:I

.field private ribT:I

.field private ribY0:F

.field private ribY1:F

.field private ringSw:Landroid/graphics/Shader;

.field private rswB:I

.field private rswM:I

.field private rswRot:F

.field private rswT:I

.field private rswX:F

.field private rswY:F

.field private sCvView:Landroid/view/View;

.field private sTrioInit:Z

.field private final shaderMat:Landroid/graphics/Matrix;

.field private final smoothB:[F

.field private spinDeg:F

.field private targetDark:F

.field private targetGlow:F

.field private vdgA:I

.field private vdgB:I

.field private vdgR:F

.field private vdgX:F

.field private vdgY:F

.field private final viewMat:Landroid/graphics/Matrix;

.field private final vinCos:[F

.field private vinDiscG:Landroid/graphics/Shader;

.field private vinSheen:Landroid/graphics/Shader;

.field private final vinSin:[F

.field private vshX:F

.field private vshY:F

.field private waveFillG:Landroid/graphics/Shader;

.field private waveLineG:Landroid/graphics/Shader;

.field private wfgC:I

.field private wfgY0:F

.field private wfgY1:F

.field private wlgA:I

.field private wlgB:I

.field private wlgT:I

.field private wlgX0:F

.field private wlgX1:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 13

    .line 1037
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 955
    iput-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastFrameMs:J

    .line 957
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    .line 958
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    .line 959
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    .line 960
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    .line 962
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Laurabuyfix/AuraViz$VizView;->pathMain:Landroid/graphics/Path;

    .line 963
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Laurabuyfix/AuraViz$VizView;->pathEcho:Landroid/graphics/Path;

    .line 964
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    .line 965
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, p0, Laurabuyfix/AuraViz$VizView;->viewMat:Landroid/graphics/Matrix;

    const/16 v3, 0x30

    .line 967
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->bands:[F

    .line 968
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    .line 969
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->smoothB:[F

    .line 970
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->envA:[F

    .line 971
    new-array v3, v3, [F

    iput-object v3, p0, Laurabuyfix/AuraViz$VizView;->rawTmp:[F

    const/16 v3, 0x50

    .line 973
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    .line 974
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->ptsU:[F

    .line 975
    new-array v7, v3, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->ptsU2:[F

    const/16 v7, 0x28

    .line 976
    new-array v8, v7, [F

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->auxX:[F

    .line 977
    new-array v8, v7, [F

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->auxYA:[F

    .line 978
    new-array v7, v7, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->auxYB:[F

    const/4 v7, 0x4

    .line 979
    new-array v7, v7, [F

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->mapPts:[F

    const v7, -0x85b3

    .line 981
    iput v7, p0, Laurabuyfix/AuraViz$VizView;->colA:I

    const v8, -0x9cb8

    .line 982
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->colB:I

    .line 983
    iput v7, p0, Laurabuyfix/AuraViz$VizView;->c0:I

    .line 984
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->c1:I

    const v7, -0xc47d0a

    .line 985
    iput v7, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    const v7, -0x9d490a

    iput v7, p0, Laurabuyfix/AuraViz$VizView;->colBM:I

    const v7, -0x631f01

    iput v7, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    const v7, 0x3ee66666    # 0.45f

    .line 987
    iput v7, p0, Laurabuyfix/AuraViz$VizView;->coverLum:F

    const v7, 0x3c83126f    # 0.016f

    .line 988
    iput v7, p0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    .line 989
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->shaderMat:Landroid/graphics/Matrix;

    .line 990
    new-instance v7, Ljava/util/Random;

    invoke-direct {v7}, Ljava/util/Random;-><init>()V

    iput-object v7, p0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    const/16 v7, 0x20

    .line 991
    new-array v8, v7, [F

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->vinSin:[F

    new-array v8, v7, [F

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->vinCos:[F

    const/4 v8, 0x0

    .line 999
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->phase:F

    .line 1000
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->chainSpin:F

    .line 1001
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->aurPh1:F

    iput v8, p0, Laurabuyfix/AuraViz$VizView;->aurPh2:F

    iput v8, p0, Laurabuyfix/AuraViz$VizView;->aurPh3:F

    const/16 v9, 0x21

    .line 1002
    new-array v10, v9, [F

    iput-object v10, p0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    .line 1003
    new-array v10, v9, [F

    iput-object v10, p0, Laurabuyfix/AuraViz$VizView;->aurY1:[F

    .line 1004
    new-array v10, v9, [F

    iput-object v10, p0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    .line 1005
    new-array v9, v9, [F

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurY3:[F

    .line 1006
    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurP1:Landroid/graphics/Path;

    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurP2:Landroid/graphics/Path;

    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurP3:Landroid/graphics/Path;

    .line 1007
    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurF1:Landroid/graphics/Path;

    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurF2:Landroid/graphics/Path;

    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    iput-object v9, p0, Laurabuyfix/AuraViz$VizView;->aurF3:Landroid/graphics/Path;

    const/4 v9, -0x1

    .line 1009
    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG1C:I

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG2C:I

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG3C:I

    const v9, -0x3b864000    # -999.0f

    .line 1010
    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG1Y0:F

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG1Y1:F

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG2Y0:F

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG2Y1:F

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG3Y0:F

    iput v9, p0, Laurabuyfix/AuraViz$VizView;->aurG3Y1:F

    .line 1012
    iput v8, p0, Laurabuyfix/AuraViz$VizView;->activity:F

    .line 1033
    new-instance v8, Laurabuyfix/AuraViz$VizView$Band;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Laurabuyfix/AuraViz$VizView$Band;-><init>(Laurabuyfix/AuraViz$1;)V

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    .line 1034
    new-instance v8, Laurabuyfix/AuraViz$VizView$Band;

    invoke-direct {v8, v9}, Laurabuyfix/AuraViz$VizView$Band;-><init>(Laurabuyfix/AuraViz$1;)V

    iput-object v8, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    .line 1259
    iput-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastDbgMs:J

    .line 1464
    new-array v0, v3, [F

    iput-object v0, p0, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    if-eqz p1, :cond_137

    .line 1038
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_139

    :cond_137
    const/high16 p1, 0x40300000    # 2.75f

    :goto_139
    iput p1, p0, Laurabuyfix/AuraViz$VizView;->density:F

    .line 1039
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1040
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1041
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1042
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1043
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1044
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/4 p1, 0x0

    .line 1045
    invoke-virtual {p0, p1}, Laurabuyfix/AuraViz$VizView;->setClickable(Z)V

    .line 1046
    invoke-virtual {p0, p1}, Laurabuyfix/AuraViz$VizView;->setFocusable(Z)V

    .line 1047
    invoke-virtual {p0, p1}, Laurabuyfix/AuraViz$VizView;->setFocusableInTouchMode(Z)V

    .line 1048
    invoke-virtual {p0, p1}, Laurabuyfix/AuraViz$VizView;->setBackgroundColor(I)V

    const/4 v0, 0x2

    .line 1049
    invoke-virtual {p0, v0}, Laurabuyfix/AuraViz$VizView;->setImportantForAccessibility(I)V

    :goto_16a
    if-ge p1, v7, :cond_191

    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v2, p1

    mul-double/2addr v2, v0

    const-wide/high16 v0, 0x4040000000000000L    # 32.0

    div-double/2addr v2, v0

    const-wide v0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v2, v0

    .line 1052
    iget-object v0, p0, Laurabuyfix/AuraViz$VizView;->vinCos:[F

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v1, v4

    aput v1, v0, p1

    .line 1053
    iget-object v0, p0, Laurabuyfix/AuraViz$VizView;->vinSin:[F

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_16a

    :cond_191
    return-void
.end method

.method private adaptC(II)I
    .registers 9

    .line 1135
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_13

    iget v0, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_13

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    return p1

    .line 1136
    :cond_13
    # invokes: Laurabuyfix/AuraViz;->rgbToHsl(I)[F
    invoke-static {p1}, Laurabuyfix/AuraViz;->access$3500(I)[F

    move-result-object p1

    const/4 v0, 0x2

    .line 1137
    aget v1, p1, v0

    .line 1138
    iget v2, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    const/4 v5, 0x1

    if-lez v4, :cond_45

    if-nez p2, :cond_30

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v4

    const v4, 0x3f051eb8    # 0.52f

    .line 1139
    # invokes: Laurabuyfix/AuraViz;->lerpF(FFF)F
    invoke-static {v1, v4, v2}, Laurabuyfix/AuraViz;->access$3600(FFF)F

    move-result v1

    goto :goto_45

    :cond_30
    if-ne p2, v5, :cond_3e

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v4

    const v4, 0x3f28f5c3    # 0.66f

    .line 1140
    # invokes: Laurabuyfix/AuraViz;->lerpF(FFF)F
    invoke-static {v1, v4, v2}, Laurabuyfix/AuraViz;->access$3600(FFF)F

    move-result v1

    goto :goto_45

    :cond_3e
    const v4, 0x3f5c28f6    # 0.86f

    .line 1141
    # invokes: Laurabuyfix/AuraViz;->lerpF(FFF)F
    invoke-static {v1, v4, v2}, Laurabuyfix/AuraViz;->access$3600(FFF)F

    move-result v1

    .line 1143
    :cond_45
    :goto_45
    iget v2, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_60

    if-ne p2, v0, :cond_58

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr v2, p2

    const p2, 0x3f3851ec    # 0.72f

    .line 1144
    # invokes: Laurabuyfix/AuraViz;->lerpF(FFF)F
    invoke-static {v1, p2, v2}, Laurabuyfix/AuraViz;->access$3600(FFF)F

    move-result v1

    goto :goto_60

    :cond_58
    const p2, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, v2

    mul-float/2addr v1, p2

    :cond_60
    :goto_60
    const p2, 0x3dcccccd    # 0.1f

    const v2, 0x3f70a3d7    # 0.94f

    .line 1147
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v1, p2, v2}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result p2

    aput p2, p1, v0

    const/4 v0, 0x0

    .line 1148
    aget v0, p1, v0

    aget p1, p1, v5

    # invokes: Laurabuyfix/AuraViz;->hslToRgb(FFF)I
    invoke-static {v0, p1, p2}, Laurabuyfix/AuraViz;->access$3700(FFF)I

    move-result p1

    return p1
.end method

.method private alphaBar()I
    .registers 5

    .line 1156
    # getter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1300()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    const/16 v0, 0x78

    goto :goto_c

    :cond_a
    const/16 v0, 0x98

    .line 1157
    :goto_c
    iget v1, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/high16 v2, 0x42380000    # 46.0f

    mul-float/2addr v1, v2

    iget v2, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    const/16 v1, 0x6e

    const/16 v2, 0xcd

    .line 1158
    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v0, v1, v2}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v0

    return v0
.end method

.method private alphaSolid()I
    .registers 4

    .line 1152
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x43610000    # 225.0f

    add-float/2addr v0, v1

    iget v1, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0xaa

    const/16 v2, 0xfa

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v0, v1, v2}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v0

    return v0
.end method

.method private anchorInViz(I[F)Z
    .registers 10

    .line 1340
    # getter for: Laurabuyfix/AuraViz;->sAnchorMs:[J
    invoke-static {}, Laurabuyfix/AuraViz;->access$5300()[J

    move-result-object v0

    aget-wide v1, v0, p1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    const/4 v1, 0x0

    if-gtz v0, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x2

    .line 1341
    new-array v2, v0, [I

    .line 1342
    invoke-virtual {p0, v2}, Laurabuyfix/AuraViz$VizView;->getLocationInWindow([I)V

    .line 1343
    const-class v3, Laurabuyfix/AuraViz;

    monitor-enter v3

    .line 1344
    :try_start_17
    # getter for: Laurabuyfix/AuraViz;->sAnchor:[[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$5400()[[F

    move-result-object v4

    aget-object v4, v4, p1

    aget v4, v4, v1

    aget v5, v2, v1

    int-to-float v5, v5

    sub-float/2addr v4, v5

    aput v4, p2, v1

    .line 1345
    # getter for: Laurabuyfix/AuraViz;->sAnchor:[[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$5400()[[F

    move-result-object v4

    aget-object v4, v4, p1

    const/4 v5, 0x1

    aget v4, v4, v5

    aget v6, v2, v5

    int-to-float v6, v6

    sub-float/2addr v4, v6

    aput v4, p2, v5

    .line 1346
    # getter for: Laurabuyfix/AuraViz;->sAnchor:[[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$5400()[[F

    move-result-object v4

    aget-object v4, v4, p1

    aget v4, v4, v0

    aget v6, v2, v1

    int-to-float v6, v6

    sub-float/2addr v4, v6

    aput v4, p2, v0

    .line 1347
    # getter for: Laurabuyfix/AuraViz;->sAnchor:[[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$5400()[[F

    move-result-object v4

    aget-object p1, v4, p1

    const/4 v4, 0x3

    aget p1, p1, v4

    aget v2, v2, v5

    int-to-float v2, v2

    sub-float/2addr p1, v2

    aput p1, p2, v4

    .line 1348
    monitor-exit v3
    :try_end_52
    .catchall {:try_start_17 .. :try_end_52} :catchall_68

    .line 1349
    aget v0, p2, v0

    aget v2, p2, v1

    const/high16 v3, 0x40800000    # 4.0f

    add-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_67

    aget p2, p2, v5

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_67

    move v1, v5

    :cond_67
    return v1

    :catchall_68
    move-exception p1

    .line 1348
    :try_start_69
    monitor-exit v3
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw p1
.end method

.method private buildCurtainFill(Landroid/graphics/Path;[FLaurabuyfix/AuraViz$VizView$Band;)V
    .registers 8

    .line 1766
    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 1767
    iget-object v0, p0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    aget v2, p2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v0, 0x1

    :goto_e
    const/16 v2, 0x21

    if-ge v0, v2, :cond_1e

    .line 1768
    iget-object v2, p0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    aget v2, v2, v0

    aget v3, p2, v0

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 1769
    :cond_1e
    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    const/16 v0, 0x20

    aget p2, p2, v0

    iget v0, p3, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1770
    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    aget p2, p2, v1

    iget p3, p3, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1771
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private buildOpenCurve(Landroid/graphics/Path;[F[FI)V
    .registers 12

    .line 2010
    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    .line 2011
    aget v1, p2, v0

    aget v0, p3, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v0, 0x1

    move v1, v0

    :goto_d
    add-int/lit8 v2, p4, -0x1

    if-ge v1, v2, :cond_26

    .line 2013
    aget v2, p2, v1

    add-int/lit8 v3, v1, 0x1

    aget v4, p2, v3

    add-float/2addr v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    .line 2014
    aget v1, p3, v1

    aget v6, p3, v3

    add-float/2addr v6, v1

    mul-float/2addr v6, v5

    .line 2015
    invoke-virtual {p1, v2, v1, v4, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    move v1, v3

    goto :goto_d

    .line 2017
    :cond_26
    aget p2, p2, v2

    aget p3, p3, v2

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private colBase()I
    .registers 3

    .line 1130
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Laurabuyfix/AuraViz$VizView;->adaptC(II)I

    move-result v0

    return v0
.end method

.method private colMid()I
    .registers 3

    .line 1131
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->colBM:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Laurabuyfix/AuraViz$VizView;->adaptC(II)I

    move-result v0

    return v0
.end method

.method private colTip()I
    .registers 3

    .line 1132
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Laurabuyfix/AuraViz$VizView;->adaptC(II)I

    move-result v0

    return v0
.end method

.method private computeAllBands()V
    .registers 15

    .line 1376
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getWidth()I

    move-result v0

    int-to-float v7, v0

    .line 1377
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getHeight()I

    move-result v0

    int-to-float v8, v0

    .line 1378
    iget-object v1, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    const/4 v5, 0x0

    const/high16 v6, -0x40800000    # -1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Laurabuyfix/AuraViz$VizView;->putBand(Laurabuyfix/AuraViz$VizView$Band;FFFFF)V

    .line 1379
    iget-object v1, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v6}, Laurabuyfix/AuraViz$VizView;->putBand(Laurabuyfix/AuraViz$VizView$Band;FFFFF)V

    const/4 v9, 0x4

    .line 1381
    new-array v0, v9, [F

    const/4 v1, 0x0

    .line 1382
    invoke-direct {p0, v1, v0}, Laurabuyfix/AuraViz$VizView;->anchorInViz(I[F)Z

    move-result v2

    if-nez v2, :cond_28

    return-void

    .line 1383
    :cond_28
    aget v1, v0, v1

    const/4 v10, 0x1

    aget v2, v0, v10

    const/4 v3, 0x2

    aget v3, v0, v3

    const/4 v4, 0x3

    aget v0, v0, v4

    sub-float v4, v3, v1

    sub-float v5, v0, v2

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v7

    cmpg-float v6, v4, v6

    if-ltz v6, :cond_112

    const/high16 v6, 0x40400000    # 3.0f

    .line 1385
    invoke-direct {p0, v6}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v6

    cmpg-float v6, v5, v6

    if-ltz v6, :cond_112

    const/high16 v6, 0x43a00000    # 320.0f

    invoke-direct {p0, v6}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v6

    cmpl-float v6, v5, v6

    if-gtz v6, :cond_112

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v8

    cmpg-float v6, v2, v6

    if-lez v6, :cond_112

    const v6, 0x3f7ae148    # 0.98f

    mul-float/2addr v8, v6

    cmpl-float v0, v0, v8

    if-ltz v0, :cond_65

    goto/16 :goto_112

    :cond_65
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v5, v0

    add-float v8, v2, v5

    const/high16 v0, 0x40800000    # 4.0f

    .line 1389
    invoke-direct {p0, v0}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v0

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const v0, 0x3d19999a    # 0.0375f

    mul-float/2addr v4, v0

    add-float/2addr v1, v4

    const/4 v12, 0x0

    .line 1394
    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v13

    sub-float/2addr v3, v4

    .line 1395
    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v7

    sub-float v4, v8, v11

    .line 1400
    # getter for: Laurabuyfix/AuraViz;->sPosMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$800()I

    move-result v0

    if-ne v0, v10, :cond_8e

    const/high16 v0, 0x42500000    # 52.0f

    goto :goto_90

    :cond_8e
    const/high16 v0, 0x42880000    # 68.0f

    :goto_90
    invoke-direct {p0, v0}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v0

    sub-float v1, v4, v0

    cmpg-float v1, v1, v12

    if-gez v1, :cond_a0

    sub-float v0, v4, v12

    .line 1402
    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :cond_a0
    move v5, v0

    .line 1403
    iget-object v1, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    const/high16 v6, -0x40800000    # -1.0f

    move-object v0, p0

    move v2, v13

    move v3, v7

    invoke-direct/range {v0 .. v6}, Laurabuyfix/AuraViz$VizView;->putBand(Laurabuyfix/AuraViz$VizView$Band;FFFFF)V

    .line 1405
    # getter for: Laurabuyfix/AuraViz;->sPosMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$800()I

    move-result v0

    if-eq v0, v10, :cond_b2

    return-void

    :cond_b2
    add-float v4, v8, v11

    .line 1411
    new-array v0, v9, [F

    .line 1412
    invoke-direct {p0, v9, v0}, Laurabuyfix/AuraViz$VizView;->anchorInViz(I[F)Z

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz v1, :cond_ca

    aget v0, v0, v10

    cmpl-float v1, v0, v8

    if-lez v1, :cond_ca

    .line 1413
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_cb

    :cond_ca
    move v0, v2

    .line 1415
    :goto_cb
    new-array v1, v9, [F

    .line 1416
    invoke-direct {p0, v10, v1}, Laurabuyfix/AuraViz$VizView;->anchorInViz(I[F)Z

    move-result v3

    if-eqz v3, :cond_dd

    aget v1, v1, v10

    cmpl-float v3, v1, v8

    if-lez v3, :cond_dd

    .line 1417
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :cond_dd
    cmpl-float v1, v0, v2

    if-nez v1, :cond_e8

    const/high16 v0, 0x41d00000    # 26.0f

    .line 1420
    invoke-direct {p0, v0}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v0

    add-float/2addr v0, v4

    :cond_e8
    sub-float/2addr v0, v4

    const v1, 0x3f99999a    # 1.2f

    .line 1422
    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x42280000    # 42.0f

    .line 1423
    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40200000    # 2.5f

    .line 1424
    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    cmpg-float v1, v0, v1

    if-gez v1, :cond_107

    move v5, v12

    goto :goto_108

    :cond_107
    move v5, v0

    .line 1425
    :goto_108
    iget-object v1, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move v2, v13

    move v3, v7

    invoke-direct/range {v0 .. v6}, Laurabuyfix/AuraViz$VizView;->putBand(Laurabuyfix/AuraViz$VizView$Band;FFFFF)V

    :cond_112
    :goto_112
    return-void
.end method

.method private dp(F)F
    .registers 3

    .line 1078
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawAuroraDust(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V
    .registers 49

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v1, p3

    .line 1584
    iget v2, v8, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float v9, v2, v3

    const/high16 v2, 0x40800000    # 4.0f

    cmpg-float v2, v9, v2

    if-lez v2, :cond_78b

    .line 1585
    iget v2, v8, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    const/high16 v10, 0x40000000    # 2.0f

    cmpg-float v2, v2, v10

    if-gtz v2, :cond_1e

    goto/16 :goto_78b

    .line 1586
    :cond_1e
    iget v2, v8, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v6, v8, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    .line 1587
    iget v5, v0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    .line 1588
    iget v4, v0, Laurabuyfix/AuraViz$VizView;->activity:F

    const v11, 0x3d4ccccd    # 0.05f

    cmpl-float v4, v4, v11

    if-lez v4, :cond_38

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->isAudioFresh()Z

    move-result v4

    if-eqz v4, :cond_38

    const/16 v19, 0x1

    goto :goto_3a

    :cond_38
    const/16 v19, 0x0

    .line 1591
    :goto_3a
    iget v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh1:F

    const v11, 0x3e99999a    # 0.3f

    mul-float/2addr v11, v5

    const v12, 0x40c90fdb

    mul-float/2addr v11, v12

    add-float/2addr v4, v11

    iput v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh1:F

    .line 1592
    iget v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh2:F

    const v11, 0x3e6147ae    # 0.22f

    mul-float/2addr v11, v5

    mul-float/2addr v11, v12

    sub-float/2addr v4, v11

    iput v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh2:F

    .line 1593
    iget v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh3:F

    const v20, 0x3e19999a    # 0.15f

    mul-float v11, v5, v20

    mul-float/2addr v11, v12

    add-float/2addr v4, v11

    iput v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh3:F

    .line 1595
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colBase()I

    move-result v4

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result v13

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result v12

    const/4 v11, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    :goto_6f
    const v24, 0x423bfefa    # 46.999f

    const v25, 0x3ee66666    # 0.45f

    const/16 v10, 0x21

    const v27, 0x3f0ccccd    # 0.55f

    const/high16 v14, 0x3f800000    # 1.0f

    if-ge v11, v10, :cond_194

    int-to-float v10, v11

    const/high16 v29, 0x42000000    # 32.0f

    div-float v10, v10, v29

    const v29, 0x3dcccccd    # 0.1f

    div-float v30, v10, v29

    .line 1599
    invoke-static/range {v30 .. v30}, Laurabuyfix/AuraViz$VizView;->smooth01(F)F

    move-result v30

    sub-float/2addr v14, v10

    div-float v14, v14, v29

    invoke-static {v14}, Laurabuyfix/AuraViz$VizView;->smooth01(F)F

    move-result v14

    mul-float v30, v30, v14

    .line 1600
    iget-object v14, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    mul-float v27, v27, v10

    mul-float v15, v27, v24

    invoke-direct {v0, v14, v15}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v14

    .line 1601
    iget-object v15, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const v31, 0x3f333333    # 0.7f

    mul-float v31, v31, v10

    add-float v31, v31, v20

    move/from16 v32, v5

    mul-float v5, v31, v24

    invoke-direct {v0, v15, v5}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v5

    .line 1602
    iget-object v15, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    add-float v27, v27, v25

    mul-float v7, v27, v24

    invoke-direct {v0, v15, v7}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v7

    add-float v17, v17, v14

    add-float v18, v18, v5

    add-float v21, v21, v7

    const v15, 0x40a66666    # 5.2f

    mul-float/2addr v15, v10

    move/from16 v31, v12

    .line 1604
    iget v12, v0, Laurabuyfix/AuraViz$VizView;->aurPh1:F

    sub-float/2addr v15, v12

    move/from16 v33, v13

    float-to-double v12, v15

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x3d75c28f    # 0.06f

    mul-float/2addr v12, v13

    const/high16 v13, 0x41300000    # 11.0f

    mul-float/2addr v13, v10

    iget v15, v0, Laurabuyfix/AuraViz$VizView;->aurPh1:F

    const v24, 0x3fa66666    # 1.3f

    mul-float v15, v15, v24

    sub-float/2addr v13, v15

    move/from16 v34, v3

    move/from16 v35, v4

    float-to-double v3, v13

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3ccccccd    # 0.025f

    mul-float/2addr v3, v4

    add-float/2addr v12, v3

    const v3, 0x40cccccd    # 6.4f

    mul-float/2addr v3, v10

    .line 1605
    iget v4, v0, Laurabuyfix/AuraViz$VizView;->aurPh2:F

    sub-float/2addr v3, v4

    const v4, 0x3fa66666    # 1.3f

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v4

    const v4, 0x41033333    # 8.2f

    mul-float/2addr v4, v10

    .line 1606
    iget v13, v0, Laurabuyfix/AuraViz$VizView;->aurPh3:F

    sub-float/2addr v4, v13

    const/high16 v13, 0x40200000    # 2.5f

    add-float/2addr v4, v13

    move/from16 v36, v9

    move v13, v10

    float-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v4, v9

    const v9, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v9

    const v10, 0x3f3d70a4    # 0.74f

    mul-float/2addr v14, v10

    mul-float v14, v14, p4

    const v10, 0x3f59999a    # 0.85f

    mul-float/2addr v14, v10

    const v15, 0x3e23d70a    # 0.16f

    add-float/2addr v14, v15

    add-float/2addr v14, v12

    const v12, 0x3f6147ae    # 0.88f

    .line 1607
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v14, v9, v12}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v9

    mul-float/2addr v9, v2

    mul-float v9, v9, v30

    const v12, 0x3f0f5c29    # 0.56f

    mul-float/2addr v5, v12

    mul-float v5, v5, p4

    mul-float/2addr v5, v10

    const v12, 0x3e051eb8    # 0.13f

    add-float/2addr v5, v12

    add-float/2addr v5, v3

    const v3, 0x3cf5c28f    # 0.03f

    const v12, 0x3f3851ec    # 0.72f

    .line 1608
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v5, v3, v12}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v3

    mul-float/2addr v3, v2

    mul-float v3, v3, v30

    const v5, 0x3ee147ae    # 0.44f

    mul-float/2addr v7, v5

    mul-float v7, v7, p4

    mul-float/2addr v7, v10

    add-float v7, v7, v29

    add-float/2addr v7, v4

    const v4, 0x3f0f5c29    # 0.56f

    const v5, 0x3ca3d70a    # 0.02f

    .line 1609
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v7, v5, v4}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v4

    mul-float/2addr v4, v2

    mul-float v4, v4, v30

    .line 1610
    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    iget v7, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    mul-float v10, v13, v36

    add-float/2addr v7, v10

    aput v7, v5, v11

    .line 1611
    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->aurY1:[F

    mul-float/2addr v9, v6

    add-float v7, v34, v9

    aput v7, v5, v11

    .line 1612
    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    mul-float/2addr v3, v6

    add-float v3, v34, v3

    aput v3, v5, v11

    .line 1613
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurY3:[F

    mul-float/2addr v4, v6

    add-float v4, v34, v4

    aput v4, v3, v11

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, p1

    move/from16 v12, v31

    move/from16 v5, v32

    move/from16 v13, v33

    move/from16 v3, v34

    move/from16 v4, v35

    move/from16 v9, v36

    goto/16 :goto_6f

    :cond_194
    move/from16 v34, v3

    move/from16 v35, v4

    move/from16 v32, v5

    move/from16 v36, v9

    move/from16 v31, v12

    move/from16 v33, v13

    const v9, 0x3d23d70a    # 0.04f

    const/high16 v3, 0x42040000    # 33.0f

    div-float v4, v17, v3

    div-float v5, v18, v3

    div-float v21, v21, v3

    mul-float v3, v6, v2

    const v7, 0x3f733333    # 0.95f

    mul-float/2addr v3, v7

    add-float v3, v34, v3

    mul-float v7, v4, v25

    add-float v7, v7, v27

    const/high16 v11, 0x42e60000    # 115.0f

    mul-float/2addr v7, v11

    .line 1619
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v11, 0x2

    if-ne v1, v11, :cond_1c4

    const/16 v12, 0x14

    goto :goto_1c5

    :cond_1c4
    const/4 v12, 0x0

    :goto_1c5
    add-int/2addr v7, v12

    mul-float v12, v5, v25

    add-float v12, v12, v27

    const/high16 v13, 0x43140000    # 148.0f

    mul-float/2addr v12, v13

    .line 1620
    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    if-ne v1, v11, :cond_1d6

    const/16 v13, 0x14

    goto :goto_1d7

    :cond_1d6
    const/4 v13, 0x0

    :goto_1d7
    add-int/2addr v12, v13

    mul-float v25, v25, v21

    add-float v25, v25, v27

    const/high16 v13, 0x43380000    # 184.0f

    mul-float v25, v25, v13

    .line 1621
    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v13

    if-ne v1, v11, :cond_1e9

    const/16 v1, 0xf

    goto :goto_1ea

    :cond_1e9
    const/4 v1, 0x0

    :goto_1ea
    add-int/2addr v13, v1

    const/16 v1, 0x1e

    const/16 v11, 0xbe

    .line 1622
    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v7, v1, v11}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v1

    const/16 v7, 0x28

    const/16 v11, 0xdc

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v12, v7, v11}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v7

    const/16 v11, 0x32

    const/16 v12, 0xf0

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v13, v11, v12}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v15

    move/from16 v13, v35

    .line 1623
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v12

    move/from16 v11, v33

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v11, v7}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v9

    move/from16 v14, v31

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v14, v15}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v10

    .line 1624
    iget-object v11, v0, Laurabuyfix/AuraViz$VizView;->aurG1:Landroid/graphics/LinearGradient;

    const/4 v14, 0x3

    if-eqz v11, :cond_239

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG1C:I

    if-ne v11, v12, :cond_239

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG1Y0:F

    cmpl-float v11, v11, v3

    if-nez v11, :cond_239

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG1Y1:F

    cmpl-float v11, v11, v34

    if-eqz v11, :cond_22b

    goto :goto_239

    :cond_22b
    move/from16 v39, v13

    move/from16 v27, v15

    move/from16 v37, v31

    move/from16 v40, v33

    move/from16 v1, v34

    const v23, 0x3d23d70a    # 0.04f

    goto :goto_286

    .line 1625
    :cond_239
    :goto_239
    new-instance v11, Landroid/graphics/LinearGradient;

    div-int/2addr v1, v14

    .line 1626
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    move-object/from16 p4, v11

    const/4 v14, 0x0

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v14}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v11

    filled-new-array {v12, v1, v11}, [I

    move-result-object v1

    const/4 v11, 0x3

    new-array v14, v11, [F

    fill-array-data v14, :array_78c

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v27, 0x0

    const/16 v29, 0x0

    move/from16 v30, v11

    move/from16 v16, v33

    move-object/from16 v11, p4

    move/from16 v38, v12

    move/from16 v37, v31

    move/from16 v12, v27

    move/from16 v39, v13

    move/from16 v40, v16

    move v13, v3

    move-object/from16 v17, v14

    const v23, 0x3d23d70a    # 0.04f

    move/from16 v14, v29

    move/from16 v27, v15

    move/from16 v15, v34

    move-object/from16 v16, v1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, p4

    iput-object v1, v0, Laurabuyfix/AuraViz$VizView;->aurG1:Landroid/graphics/LinearGradient;

    move/from16 v1, v38

    .line 1628
    iput v1, v0, Laurabuyfix/AuraViz$VizView;->aurG1C:I

    iput v3, v0, Laurabuyfix/AuraViz$VizView;->aurG1Y0:F

    move/from16 v1, v34

    iput v1, v0, Laurabuyfix/AuraViz$VizView;->aurG1Y1:F

    .line 1630
    :goto_286
    iget-object v11, v0, Laurabuyfix/AuraViz$VizView;->aurG2:Landroid/graphics/LinearGradient;

    if-eqz v11, :cond_29e

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG2C:I

    if-ne v11, v9, :cond_29e

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG2Y0:F

    cmpl-float v11, v11, v3

    if-nez v11, :cond_29e

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->aurG2Y1:F

    cmpl-float v11, v11, v1

    if-eqz v11, :cond_29b

    goto :goto_29e

    :cond_29b
    move/from16 v41, v40

    goto :goto_2d6

    .line 1631
    :cond_29e
    :goto_29e
    new-instance v15, Landroid/graphics/LinearGradient;

    const/4 v14, 0x3

    div-int/2addr v7, v14

    move/from16 v13, v40

    .line 1632
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v7}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v7

    const/4 v12, 0x0

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v12}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v11

    filled-new-array {v9, v7, v11}, [I

    move-result-object v16

    new-array v7, v14, [F

    fill-array-data v7, :array_796

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v28, 0x0

    move-object v11, v15

    move/from16 v12, v17

    move/from16 v41, v13

    move v13, v3

    move/from16 v14, v28

    move-object/from16 v42, v15

    move v15, v1

    move-object/from16 v17, v7

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v42

    iput-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG2:Landroid/graphics/LinearGradient;

    .line 1634
    iput v9, v0, Laurabuyfix/AuraViz$VizView;->aurG2C:I

    iput v3, v0, Laurabuyfix/AuraViz$VizView;->aurG2Y0:F

    iput v1, v0, Laurabuyfix/AuraViz$VizView;->aurG2Y1:F

    .line 1636
    :goto_2d6
    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3:Landroid/graphics/LinearGradient;

    if-eqz v7, :cond_2ee

    iget v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3C:I

    if-ne v7, v10, :cond_2ee

    iget v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3Y0:F

    cmpl-float v7, v7, v3

    if-nez v7, :cond_2ee

    iget v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3Y1:F

    cmpl-float v7, v7, v1

    if-eqz v7, :cond_2eb

    goto :goto_2ee

    :cond_2eb
    move/from16 v9, v37

    goto :goto_321

    .line 1637
    :cond_2ee
    :goto_2ee
    new-instance v7, Landroid/graphics/LinearGradient;

    const/4 v9, 0x3

    div-int/lit8 v15, v27, 0x3

    move/from16 v14, v37

    .line 1638
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v14, v15}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v11

    const/4 v15, 0x0

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v14, v15}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v12

    filled-new-array {v10, v11, v12}, [I

    move-result-object v16

    new-array v13, v9, [F

    fill-array-data v13, :array_7a0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/16 v17, 0x0

    move-object v11, v7

    move-object/from16 v27, v13

    move v13, v3

    move v9, v14

    move/from16 v14, v17

    move v15, v1

    move-object/from16 v17, v27

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3:Landroid/graphics/LinearGradient;

    .line 1640
    iput v10, v0, Laurabuyfix/AuraViz$VizView;->aurG3C:I

    iput v3, v0, Laurabuyfix/AuraViz$VizView;->aurG3Y0:F

    iput v1, v0, Laurabuyfix/AuraViz$VizView;->aurG3Y1:F

    .line 1643
    :goto_321
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP1:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->aurY1:[F

    const/16 v11, 0x21

    invoke-direct {v0, v3, v7, v10, v11}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1644
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP2:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    invoke-direct {v0, v3, v7, v10, v11}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1645
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP3:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurX:[F

    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->aurY3:[F

    invoke-direct {v0, v3, v7, v10, v11}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1647
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF1:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurY1:[F

    invoke-direct {v0, v3, v7, v8}, Laurabuyfix/AuraViz$VizView;->buildCurtainFill(Landroid/graphics/Path;[FLaurabuyfix/AuraViz$VizView$Band;)V

    .line 1648
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF2:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    invoke-direct {v0, v3, v7, v8}, Laurabuyfix/AuraViz$VizView;->buildCurtainFill(Landroid/graphics/Path;[FLaurabuyfix/AuraViz$VizView$Band;)V

    .line 1649
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF3:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurY3:[F

    invoke-direct {v0, v3, v7, v8}, Laurabuyfix/AuraViz$VizView;->buildCurtainFill(Landroid/graphics/Path;[FLaurabuyfix/AuraViz$VizView$Band;)V

    .line 1650
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1651
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG1:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1652
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF1:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual {v10, v3, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1653
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG2:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1654
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF2:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1655
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->aurG3:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1656
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurF3:Landroid/graphics/Path;

    iget-object v7, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1657
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1660
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1661
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1662
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1663
    iget v3, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v11, 0x3ca3d70a    # 0.02f

    cmpl-float v3, v3, v11

    if-lez v3, :cond_3cc

    .line 1664
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1665
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    iget v11, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/high16 v12, 0x42380000    # 46.0f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v9, v11}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1666
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP3:Landroid/graphics/Path;

    iget-object v11, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1670
    :cond_3cc
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v11, 0x3f99999a    # 1.2f

    invoke-direct {v0, v11}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1671
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v11, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v11

    const v12, 0x3f19999a    # 0.6f

    add-float/2addr v4, v12

    const/high16 v13, 0x42800000    # 64.0f

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v13, v39

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1672
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP1:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1673
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    mul-float/2addr v5, v11

    add-float/2addr v5, v12

    const/high16 v4, 0x42900000    # 72.0f

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v13, v41

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v13, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1674
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP2:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1675
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    mul-float v21, v21, v11

    add-float v21, v21, v12

    const/high16 v4, 0x42a80000    # 84.0f

    mul-float v21, v21, v4

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v4

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v9, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1676
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurP3:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1679
    iget-boolean v3, v8, Laurabuyfix/AuraViz$VizView$Band;->pinited:Z

    const v14, 0x3fb33333    # 1.4f

    if-nez v3, :cond_496

    const/4 v3, 0x0

    :goto_438
    const/16 v4, 0x50

    if-ge v3, v4, :cond_490

    .line 1681
    iget-object v4, v8, Laurabuyfix/AuraViz$VizView$Band;->pseed:[F

    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    aput v5, v4, v3

    .line 1682
    iget-object v4, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    mul-float/2addr v5, v14

    add-float/2addr v5, v14

    aput v5, v4, v3

    .line 1683
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v4

    .line 1684
    iget-object v5, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    iget v15, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    mul-float v16, v4, v36

    add-float v15, v15, v16

    aput v15, v5, v3

    .line 1685
    iget-object v5, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    iget-object v15, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    invoke-static {v15, v4}, Laurabuyfix/AuraViz$VizView;->interp33([FF)F

    move-result v4

    aput v4, v5, v3

    .line 1686
    iget-object v4, v8, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    const/16 v5, 0x38

    if-ge v3, v5, :cond_484

    iget-object v5, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    iget-object v15, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    aget v15, v15, v3

    mul-float/2addr v5, v15

    const v15, 0x3f666666    # 0.9f

    mul-float/2addr v5, v15

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_48b

    :cond_484
    iget-object v5, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    aget v5, v5, v3

    const/high16 v15, 0x3f800000    # 1.0f

    add-float/2addr v5, v15

    :goto_48b
    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_438

    :cond_490
    const/4 v3, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    .line 1688
    iput-boolean v3, v8, Laurabuyfix/AuraViz$VizView$Band;->pinited:Z

    goto :goto_498

    :cond_496
    const/high16 v15, 0x3f800000    # 1.0f

    .line 1691
    :goto_498
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1692
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz v19, :cond_4a8

    move/from16 v20, v15

    :cond_4a8
    const/4 v7, 0x0

    cmpg-float v3, v6, v7

    if-gez v3, :cond_4b2

    sub-float v4, v1, v2

    move/from16 v16, v4

    goto :goto_4b4

    :cond_4b2
    move/from16 v16, v1

    :goto_4b4
    if-gez v3, :cond_4b9

    move/from16 v17, v1

    goto :goto_4bd

    :cond_4b9
    add-float v3, v1, v2

    move/from16 v17, v3

    :goto_4bd
    const/4 v5, 0x0

    :goto_4be
    const/16 v1, 0x50

    if-ge v5, v1, :cond_78b

    .line 1698
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    aget v2, v1, v5

    add-float v2, v2, v32

    aput v2, v1, v5

    .line 1699
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    aget v1, v1, v5

    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    aget v2, v2, v5

    div-float/2addr v1, v2

    .line 1700
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v2, v2, v5

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float/2addr v2, v3

    div-float v2, v2, v36

    const v3, 0x3c23d70a    # 0.01f

    const v4, 0x3f7d70a4    # 0.99f

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v2, v3, v4}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v2

    .line 1701
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    sub-float v4, v2, v23

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Laurabuyfix/AuraViz$VizView;->interp33([FF)F

    move-result v3

    .line 1702
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    add-float v12, v2, v23

    invoke-static {v15, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-static {v4, v12}, Laurabuyfix/AuraViz$VizView;->interp33([FF)F

    move-result v4

    sub-float/2addr v4, v3

    const v3, 0x3da3d70a    # 0.08f

    mul-float v3, v3, v36

    .line 1703
    invoke-static {v15, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v4, v3

    mul-float v3, v4, v4

    add-float/2addr v3, v15

    float-to-double v11, v3

    .line 1704
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v3, v11

    .line 1705
    iget-object v11, v0, Laurabuyfix/AuraViz$VizView;->smoothB:[F

    mul-float v2, v2, v24

    invoke-direct {v0, v11, v2}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v2

    const/high16 v11, 0x41d00000    # 26.0f

    mul-float/2addr v2, v11

    const/high16 v11, 0x41600000    # 14.0f

    add-float/2addr v2, v11

    .line 1706
    invoke-direct {v0, v2}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v2

    mul-float v2, v2, v20

    div-float v11, v15, v3

    mul-float/2addr v11, v2

    .line 1707
    iget-object v12, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v12}, Ljava/util/Random;->nextFloat()F

    move-result v12

    const/high16 v18, 0x3f000000    # 0.5f

    sub-float v12, v12, v18

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v7

    mul-float/2addr v12, v7

    add-float/2addr v11, v12

    div-float/2addr v4, v3

    mul-float/2addr v4, v2

    .line 1708
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v4, v2

    .line 1709
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v3, v2, v5

    mul-float v7, v11, v32

    add-float/2addr v3, v7

    aput v3, v2, v5

    .line 1710
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v3, v2, v5

    mul-float v7, v4, v32

    add-float/2addr v3, v7

    aput v3, v2, v5

    cmpl-float v2, v1, v15

    if-gez v2, :cond_587

    .line 1712
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v2, v2, v5

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v12

    sub-float/2addr v3, v12

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_587

    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v2, v2, v5

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->right:F

    invoke-direct {v0, v7}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v12

    add-float/2addr v3, v12

    cmpl-float v2, v2, v3

    if-lez v2, :cond_585

    goto :goto_587

    :cond_585
    :goto_585
    const/4 v7, 0x0

    goto :goto_5d2

    :cond_587
    :goto_587
    if-eqz v19, :cond_75f

    const/16 v1, 0x38

    if-ge v5, v1, :cond_75f

    .line 1715
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->pseed:[F

    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    aput v2, v1, v5

    .line 1716
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    mul-float/2addr v2, v14

    add-float/2addr v2, v14

    aput v2, v1, v5

    .line 1717
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    const/4 v2, 0x0

    aput v2, v1, v5

    .line 1719
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    .line 1720
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    iget v3, v8, Laurabuyfix/AuraViz$VizView$Band;->left:F

    mul-float v7, v1, v36

    add-float/2addr v3, v7

    aput v3, v2, v5

    .line 1721
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->aurY2:[F

    invoke-static {v3, v1}, Laurabuyfix/AuraViz$VizView;->interp33([FF)F

    move-result v1

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pRnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    mul-float/2addr v3, v6

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {v0, v7}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v7

    mul-float/2addr v3, v7

    sub-float/2addr v1, v3

    aput v1, v2, v5

    const/4 v1, 0x0

    goto :goto_585

    .line 1727
    :goto_5d2
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v1, v7, v15}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v1

    .line 1728
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->pseed:[F

    aget v2, v2, v5

    .line 1729
    iget v3, v0, Laurabuyfix/AuraViz$VizView;->nowSec:F

    const/high16 v12, 0x40400000    # 3.0f

    mul-float/2addr v12, v2

    const/high16 v18, 0x40000000    # 2.0f

    add-float v12, v12, v18

    mul-float/2addr v3, v12

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float/2addr v12, v2

    add-float/2addr v3, v12

    float-to-double v14, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v3, v14

    const v14, 0x3ec28f5c    # 0.38f

    mul-float/2addr v3, v14

    const v14, 0x3f1eb852    # 0.62f

    add-float/2addr v3, v14

    const/high16 v14, 0x42c80000    # 100.0f

    mul-float/2addr v14, v2

    const/high16 v15, 0x42e60000    # 115.0f

    add-float/2addr v14, v15

    .line 1730
    iget v15, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v21, 0x3ca3d70a    # 0.02f

    cmpl-float v15, v15, v21

    if-lez v15, :cond_608

    const/high16 v15, 0x41c80000    # 25.0f

    goto :goto_609

    :cond_608
    move v15, v7

    :goto_609
    add-float/2addr v14, v15

    const-wide v25, 0x400921fb54442d18L    # Math.PI

    move/from16 v40, v13

    float-to-double v12, v1

    mul-double v12, v12, v25

    .line 1731
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v1, v12

    mul-float/2addr v14, v1

    mul-float/2addr v14, v3

    .line 1733
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v1, v1, v5

    sub-float v1, v1, v16

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget-object v3, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v3, v3, v5

    sub-float v3, v3, v17

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 1734
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v3, 0x40a00000    # 5.0f

    .line 1735
    invoke-direct {v0, v3}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v3

    cmpg-float v3, v1, v3

    if-gez v3, :cond_655

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v3

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v1, v3

    const v13, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v13

    const v22, 0x3f19999a    # 0.6f

    add-float v1, v1, v22

    mul-float/2addr v14, v1

    goto :goto_65d

    :cond_655
    const/high16 v12, 0x3f800000    # 1.0f

    const v13, 0x3ecccccd    # 0.4f

    const v22, 0x3f19999a    # 0.6f

    :goto_65d
    float-to-int v1, v14

    const/16 v3, 0xeb

    const/4 v14, 0x0

    .line 1736
    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v1, v14, v3}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v1

    const/4 v3, 0x3

    if-gt v1, v3, :cond_673

    move/from16 v25, v3

    move/from16 v43, v5

    move v12, v6

    move/from16 v26, v32

    move/from16 v7, v40

    goto/16 :goto_778

    :cond_673
    move/from16 v7, v40

    .line 1739
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v7, v9, v2}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v3

    const v25, 0x3f8ccccd    # 1.1f

    mul-float v2, v2, v25

    const v25, 0x3f666666    # 0.9f

    add-float v2, v2, v25

    .line 1740
    invoke-direct {v0, v2}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v2

    .line 1743
    iget-object v12, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v12, v12, v5

    const v25, 0x3d3851ec    # 0.045f

    mul-float v11, v11, v25

    sub-float/2addr v12, v11

    iget-object v11, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v11, v11, v5

    mul-float v4, v4, v25

    sub-float/2addr v11, v4

    .line 1744
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    int-to-float v13, v1

    const v25, 0x3eb33333    # 0.35f

    mul-float v13, v13, v25

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v3, v13}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v13

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3f99999a    # 1.2f

    .line 1745
    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    iget-object v13, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v12, v11, v4, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1747
    rem-int/lit8 v4, v5, 0x8

    if-nez v4, :cond_741

    .line 1749
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v3, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1750
    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v2, v2, v5

    iget-object v4, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v4, v4, v5

    const v11, 0x400ccccd    # 2.2f

    invoke-direct {v0, v11}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    iget-object v12, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v4, v11, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1751
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1752
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v4, 0x3f666666    # 0.9f

    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1753
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v3, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40200000    # 2.5f

    .line 1754
    invoke-direct {v0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    .line 1755
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v1, v1, v5

    sub-float v2, v1, v11

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v3, v1, v5

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v1, v1, v5

    add-float v4, v1, v11

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v12, v1, v5

    iget-object v13, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    const/16 v25, 0x3

    move/from16 v43, v5

    move/from16 v26, v32

    move v5, v12

    move v12, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1756
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v2, v1, v43

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v1, v1, v43

    sub-float v3, v1, v11

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v4, v1, v43

    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v1, v1, v43

    add-float v5, v1, v11

    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1757
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_778

    :cond_741
    move/from16 v43, v5

    move v12, v6

    move/from16 v26, v32

    const/16 v25, 0x3

    .line 1759
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v3, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1760
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    aget v1, v1, v43

    iget-object v3, v8, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    aget v3, v3, v43

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_778

    :cond_75f
    move/from16 v43, v5

    move v12, v6

    move v7, v13

    move/from16 v26, v32

    const/4 v14, 0x0

    const/high16 v18, 0x40000000    # 2.0f

    const v21, 0x3ca3d70a    # 0.02f

    const v22, 0x3f19999a    # 0.6f

    const/16 v25, 0x3

    .line 1723
    iget-object v1, v8, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    iget-object v2, v8, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    aget v2, v2, v43

    aput v2, v1, v43

    :goto_778
    add-int/lit8 v5, v43, 0x1

    move v13, v7

    move v6, v12

    move/from16 v12, v22

    move/from16 v32, v26

    const/4 v7, 0x0

    const v11, 0x3ecccccd    # 0.4f

    const v14, 0x3fb33333    # 1.4f

    const/high16 v15, 0x3f800000    # 1.0f

    goto/16 :goto_4be

    :cond_78b
    :goto_78b
    return-void

    :array_78c
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_796
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_7a0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawBand(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;)V
    .registers 10

    .line 1467
    iget v0, p2, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v1, p2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1468
    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_74

    iget v0, p2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    goto :goto_74

    .line 1469
    :cond_1c
    # getter for: Laurabuyfix/AuraViz;->sStyleMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1700()I

    move-result v0

    .line 1470
    # getter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1300()I

    move-result v1

    .line 1474
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1477
    iget v2, p2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_34

    iget v2, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v4, p2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    sub-float/2addr v2, v4

    goto :goto_36

    :cond_34
    iget v2, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    .line 1478
    :goto_36
    iget v4, p2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v3, v4, v3

    if-gez v3, :cond_3f

    iget v3, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    goto :goto_44

    :cond_3f
    iget v3, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v4, p2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    add-float/2addr v3, v4

    .line 1479
    :goto_44
    iget v4, p2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v4, v5

    iget v6, p2, Laurabuyfix/AuraViz$VizView$Band;->right:F

    add-float/2addr v6, v5

    invoke-virtual {p1, v4, v2, v6, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    const/4 v2, 0x1

    const v3, 0x3fa8f5c3    # 1.32f

    if-eq v0, v2, :cond_6e

    const/4 v2, 0x2

    if-eq v0, v2, :cond_6a

    const/4 v2, 0x3

    if-eq v0, v2, :cond_66

    const/4 v2, 0x4

    if-eq v0, v2, :cond_62

    .line 1495
    invoke-direct {p0, p1, p2, v1, v3}, Laurabuyfix/AuraViz$VizView;->drawClassicQQ(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V

    goto :goto_71

    .line 1492
    :cond_62
    invoke-direct {p0, p1, p2, v1, v3}, Laurabuyfix/AuraViz$VizView;->drawCurveWave(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V

    goto :goto_71

    .line 1489
    :cond_66
    invoke-direct {p0, p1, p2, v1, v3}, Laurabuyfix/AuraViz$VizView;->drawAuroraDust(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V

    goto :goto_71

    .line 1486
    :cond_6a
    invoke-direct {p0, p1, p2, v1, v3}, Laurabuyfix/AuraViz$VizView;->drawRingChain(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V

    goto :goto_71

    .line 1483
    :cond_6e
    invoke-direct {p0, p1, p2, v1, v3}, Laurabuyfix/AuraViz$VizView;->drawLedMatrix(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V

    .line 1498
    :goto_71
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_74
    :goto_74
    return-void
.end method

.method private drawClassicQQ(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V
    .registers 31

    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    .line 1504
    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v1, v14, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float v8, v0, v1

    const/high16 v0, 0x41e00000    # 28.0f

    div-float v0, v8, v0

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40400000    # 3.0f

    .line 1506
    invoke-direct {v7, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    const/high16 v2, 0x40d00000    # 6.5f

    invoke-direct {v7, v2}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v2

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v0, v1, v2}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v16

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v13, v16, v0

    const/high16 v0, 0x40600000    # 3.5f

    .line 1507
    invoke-direct {v7, v0}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 1508
    iget v12, v14, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    const/high16 v11, 0x40000000    # 2.0f

    .line 1509
    invoke-direct {v7, v11}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v0

    const v1, 0x3d75c28f    # 0.06f

    mul-float/2addr v1, v12

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 1510
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->alphaSolid()I

    move-result v0

    .line 1511
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colBase()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result v2

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result v10

    int-to-float v3, v0

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v4

    .line 1512
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v1, v3}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    .line 1513
    iget v3, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const/4 v6, 0x0

    cmpg-float v3, v3, v6

    if-gez v3, :cond_6c

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v10, v0}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v3

    move v4, v3

    goto :goto_6d

    :cond_6c
    move v4, v1

    .line 1514
    :goto_6d
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v2, v0}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v5

    .line 1515
    iget v2, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v2, v2, v6

    if-gez v2, :cond_7a

    move/from16 v18, v1

    goto :goto_80

    :cond_7a
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v10, v0}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v0

    move/from16 v18, v0

    .line 1516
    :goto_80
    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v0, v0, v6

    if-gez v0, :cond_8a

    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    sub-float/2addr v0, v12

    goto :goto_8c

    :cond_8a
    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    :goto_8c
    move v2, v0

    .line 1517
    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v0, v0, v6

    if-gez v0, :cond_96

    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    goto :goto_99

    :cond_96
    iget v0, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    add-float/2addr v0, v12

    :goto_99
    move v3, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move v15, v6

    move/from16 v6, v18

    .line 1518
    invoke-direct/range {v0 .. v6}, Laurabuyfix/AuraViz$VizView;->ensureBarGrad(Laurabuyfix/AuraViz$VizView$Band;FFIII)V

    .line 1519
    iget-object v0, v7, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1520
    iget-object v0, v7, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    iget-object v1, v14, Laurabuyfix/AuraViz$VizView$Band;->grad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v0, 0x0

    move v1, v0

    :goto_b4
    const/high16 v2, 0x41d80000    # 27.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x1c

    if-ge v1, v4, :cond_e6

    int-to-float v4, v1

    div-float/2addr v4, v2

    .line 1524
    iget-object v2, v7, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const v5, 0x423bfefa    # 46.999f

    mul-float/2addr v5, v4

    invoke-direct {v7, v2, v5}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v2

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    const v5, 0x3f8f5c29    # 1.12f

    sub-float/2addr v5, v4

    mul-float/2addr v2, v5

    mul-float v2, v2, p4

    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v4

    .line 1525
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v2, v15, v3}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v2

    .line 1526
    iget-object v3, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    sub-float v4, v12, v9

    mul-float/2addr v2, v4

    add-float/2addr v2, v9

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b4

    :cond_e6
    move v1, v0

    :goto_e7
    const v5, 0x3f4ccccd    # 0.8f

    if-ge v1, v4, :cond_117

    .line 1529
    iget-object v6, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    add-int/lit8 v9, v1, -0x1

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    aget v9, v6, v9

    const v18, 0x3dcccccd    # 0.1f

    mul-float v9, v9, v18

    iget-object v0, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    aget v19, v0, v1

    mul-float v19, v19, v5

    add-float v9, v9, v19

    add-int/lit8 v5, v1, 0x1

    const/16 v11, 0x1b

    invoke-static {v11, v5}, Ljava/lang/Math;->min(II)I

    move-result v11

    aget v0, v0, v11

    mul-float v0, v0, v18

    add-float/2addr v9, v0

    aput v9, v6, v1

    move v1, v5

    const/4 v0, 0x0

    const/high16 v11, 0x40000000    # 2.0f

    goto :goto_e7

    :cond_117
    sub-float v0, v8, v16

    .line 1533
    iget-object v1, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1534
    iget-object v1, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1535
    iget v1, v7, Laurabuyfix/AuraViz$VizView;->lastDt:F

    mul-float/2addr v1, v12

    const v18, 0x3f666666    # 0.9f

    mul-float v1, v1, v18

    const/4 v11, 0x0

    :goto_12f
    if-ge v11, v4, :cond_187

    .line 1537
    iget v8, v14, Laurabuyfix/AuraViz$VizView$Band;->left:F

    add-float/2addr v8, v13

    int-to-float v9, v11

    mul-float/2addr v9, v0

    div-float/2addr v9, v2

    add-float/2addr v8, v9

    .line 1538
    iget-object v9, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    aget v9, v9, v11

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 1539
    iget v3, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v3, v3, v15

    if-gez v3, :cond_14a

    iget v3, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    sub-float/2addr v3, v9

    goto :goto_14c

    :cond_14a
    iget v3, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    .line 1540
    :goto_14c
    iget v5, v14, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v5, v5, v15

    if-gez v5, :cond_155

    iget v5, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    goto :goto_158

    :cond_155
    iget v5, v14, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    add-float/2addr v5, v9

    :goto_158
    sub-float v9, v8, v13

    add-float v21, v8, v13

    .line 1541
    iget-object v8, v7, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move-object/from16 v22, v8

    move-object/from16 v8, p1

    move/from16 v23, v10

    move v10, v3

    move v3, v11

    move/from16 v11, v21

    move/from16 v24, v12

    move v12, v5

    move v5, v13

    move/from16 v13, v17

    move-object v2, v14

    move/from16 v14, v17

    move-object/from16 v15, v22

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v3, 0x1

    move-object v14, v2

    move v13, v5

    move/from16 v10, v23

    move/from16 v12, v24

    const/high16 v2, 0x41d80000    # 27.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const v5, 0x3f4ccccd    # 0.8f

    const/4 v15, 0x0

    goto :goto_12f

    :cond_187
    move/from16 v23, v10

    move/from16 v24, v12

    move v5, v13

    move-object v2, v14

    .line 1543
    iget-object v3, v7, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    :goto_193
    if-ge v3, v4, :cond_28e

    .line 1547
    iget v6, v2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    add-float/2addr v6, v5

    int-to-float v8, v3

    mul-float/2addr v8, v0

    const/high16 v9, 0x41d80000    # 27.0f

    div-float/2addr v8, v9

    add-float/2addr v6, v8

    .line 1548
    iget-object v8, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    aget v8, v8, v3

    move/from16 v15, v24

    invoke-static {v8, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/high16 v8, 0x40a00000    # 5.0f

    .line 1549
    invoke-direct {v7, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v8

    cmpl-float v8, v14, v8

    if-lez v8, :cond_23d

    .line 1550
    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const/4 v13, 0x0

    cmpg-float v8, v8, v13

    const v9, 0x400ccccd    # 2.2f

    if-gez v8, :cond_1c8

    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    sub-float/2addr v8, v14

    const v10, 0x3f4ccccd    # 0.8f

    invoke-direct {v7, v10}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    add-float/2addr v8, v11

    goto :goto_1d0

    :cond_1c8
    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    add-float/2addr v8, v14

    invoke-direct {v7, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v10

    sub-float/2addr v8, v10

    :goto_1d0
    move v10, v8

    .line 1551
    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    cmpg-float v8, v8, v13

    if-gez v8, :cond_1e5

    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    sub-float/2addr v8, v14

    invoke-direct {v7, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v9

    add-float/2addr v8, v9

    move/from16 v17, v8

    const v12, 0x3f4ccccd    # 0.8f

    goto :goto_1f2

    :cond_1e5
    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    add-float/2addr v8, v14

    const v12, 0x3f4ccccd    # 0.8f

    invoke-direct {v7, v12}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v9

    sub-float/2addr v8, v9

    move/from16 v17, v8

    :goto_1f2
    sub-float v8, v6, v5

    const/high16 v9, 0x3f800000    # 1.0f

    .line 1552
    invoke-direct {v7, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    add-float/2addr v11, v8

    add-float v8, v6, v5

    invoke-direct {v7, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v20

    sub-float v21, v8, v20

    add-float v8, v11, v9

    cmpl-float v8, v21, v8

    if-lez v8, :cond_237

    .line 1554
    iget-object v8, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const v9, 0x2effffff

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v8, 0x3f333333    # 0.7f

    .line 1555
    invoke-direct {v7, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v22

    invoke-direct {v7, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v24

    iget-object v9, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move-object/from16 v25, v9

    move v9, v11

    move/from16 v11, v21

    move/from16 v21, v12

    move/from16 v12, v17

    move v4, v13

    move/from16 v13, v22

    move v4, v14

    move/from16 v14, v24

    move/from16 v24, v15

    move-object/from16 v15, v25

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_243

    :cond_237
    move/from16 v21, v12

    move v4, v14

    move/from16 v24, v15

    goto :goto_243

    :cond_23d
    move v4, v14

    move/from16 v24, v15

    const v21, 0x3f4ccccd    # 0.8f

    .line 1558
    :goto_243
    iget-object v8, v2, Laurabuyfix/AuraViz$VizView$Band;->peak:[F

    aget v8, v8, v3

    sub-float/2addr v8, v1

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v12

    cmpl-float v4, v12, v24

    if-lez v4, :cond_252

    move/from16 v12, v24

    .line 1560
    :cond_252
    iget-object v4, v2, Laurabuyfix/AuraViz$VizView$Band;->peak:[F

    aput v12, v4, v3

    .line 1561
    iget v4, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const v9, 0x3f99999a    # 1.2f

    invoke-direct {v7, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v9

    sub-float v9, v24, v9

    const/4 v10, 0x0

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float/2addr v8, v9

    add-float/2addr v4, v8

    .line 1562
    iget-object v8, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const/16 v9, 0x59

    move/from16 v10, v23

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v10, v9}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 1563
    invoke-direct {v7, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v9

    iget-object v11, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    invoke-virtual {v12, v6, v4, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x1c

    goto/16 :goto_193

    :cond_28e
    move-object/from16 v12, p1

    move/from16 v10, v23

    .line 1565
    iget v1, v7, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v3, 0x3da3d70a    # 0.08f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2d9

    .line 1566
    iget-object v3, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const/high16 v4, 0x42000000    # 32.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v10, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v1, 0x0

    const/16 v3, 0x1c

    :goto_2ae
    if-ge v1, v3, :cond_2d9

    .line 1568
    iget v4, v2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    add-float/2addr v4, v5

    int-to-float v6, v1

    mul-float/2addr v6, v0

    const/high16 v8, 0x41d80000    # 27.0f

    div-float/2addr v6, v8

    add-float/2addr v4, v6

    .line 1569
    iget v6, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v9, v2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    iget-object v10, v7, Laurabuyfix/AuraViz$VizView;->hsBuf:[F

    aget v10, v10, v1

    const/high16 v11, 0x40000000    # 2.0f

    invoke-direct {v7, v11}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v13

    sub-float/2addr v10, v13

    const/4 v13, 0x0

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float/2addr v9, v10

    add-float/2addr v6, v9

    mul-float v9, v16, v18

    .line 1570
    iget-object v10, v7, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v12, v4, v6, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_2ae

    :cond_2d9
    return-void
.end method

.method private drawCurveWave(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1872
    iget v3, v2, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v4, v2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x40800000    # 4.0f

    cmpg-float v5, v3, v4

    if-gtz v5, :cond_12

    return-void

    .line 1874
    :cond_12
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colBase()I

    move-result v5

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result v6

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result v7

    .line 1875
    iget v15, v2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v8, v2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    iget v9, v2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    const/4 v11, 0x0

    :goto_25
    const/16 v14, 0x21

    const/high16 v13, 0x3f800000    # 1.0f

    if-ge v11, v14, :cond_eb

    int-to-float v12, v11

    const/high16 v14, 0x42000000    # 32.0f

    div-float/2addr v12, v14

    const v14, 0x3d75c28f    # 0.06f

    div-float v16, v12, v14

    .line 1878
    invoke-static/range {v16 .. v16}, Laurabuyfix/AuraViz$VizView;->smooth01(F)F

    move-result v16

    sub-float v17, v13, v12

    div-float v14, v17, v14

    invoke-static {v14}, Laurabuyfix/AuraViz$VizView;->smooth01(F)F

    move-result v14

    mul-float v16, v16, v14

    .line 1879
    iget-object v14, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const v18, 0x423bfefa    # 46.999f

    mul-float v10, v12, v18

    invoke-direct {v0, v14, v10}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v14

    mul-float v14, v14, p4

    const v19, 0x3f3851ec    # 0.72f

    mul-float v14, v14, v19

    const/4 v4, 0x0

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v14, v4, v13}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v14

    .line 1880
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const/high16 v22, 0x3fc00000    # 1.5f

    add-float v10, v10, v22

    invoke-direct {v0, v4, v10}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v4

    mul-float v4, v4, p4

    mul-float v4, v4, v19

    const v10, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v10

    const/4 v10, 0x0

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v4, v10, v13}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v4

    .line 1881
    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    move/from16 v19, v7

    mul-float v7, v17, v18

    invoke-direct {v0, v10, v7}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v7

    sub-float v7, v13, v7

    const v10, 0x3ec28f5c    # 0.38f

    mul-float/2addr v7, v10

    const/4 v10, 0x0

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v7, v10, v13}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v7

    .line 1882
    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    iget v13, v2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    mul-float v17, v12, v3

    add-float v13, v13, v17

    aput v13, v10, v11

    .line 1883
    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->ptsU:[F

    mul-float/2addr v14, v9

    const v13, 0x3f5c28f6    # 0.86f

    mul-float/2addr v14, v13

    mul-float v14, v14, v16

    mul-float/2addr v14, v8

    add-float/2addr v14, v15

    aput v14, v10, v11

    .line 1884
    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->auxX:[F

    iget-object v14, v0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    aget v14, v14, v11

    iget v13, v0, Laurabuyfix/AuraViz$VizView;->nowSec:F

    const v18, 0x3fcccccd    # 1.6f

    mul-float v13, v13, v18

    move/from16 v18, v3

    float-to-double v2, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v13

    mul-float/2addr v2, v13

    const-wide v20, 0x400921fb54442d18L    # Math.PI

    float-to-double v12, v12

    mul-double v12, v12, v20

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v2, v12

    add-float/2addr v14, v2

    aput v14, v10, v11

    .line 1885
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->auxYA:[F

    mul-float/2addr v4, v9

    const v10, 0x3f5c28f6    # 0.86f

    mul-float/2addr v4, v10

    mul-float v4, v4, v16

    mul-float/2addr v4, v8

    add-float/2addr v4, v15

    aput v4, v2, v11

    .line 1886
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->auxYB:[F

    mul-float/2addr v7, v9

    mul-float/2addr v7, v10

    mul-float v7, v7, v16

    mul-float/2addr v7, v8

    add-float/2addr v7, v15

    aput v7, v2, v11

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p2

    move v4, v3

    move/from16 v3, v18

    move/from16 v7, v19

    goto/16 :goto_25

    :cond_eb
    move/from16 v19, v7

    .line 1888
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathMain:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->ptsU:[F

    invoke-direct {v0, v2, v3, v4, v14}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1889
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1890
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pathMain:Landroid/graphics/Path;

    invoke-virtual {v2, v3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 1891
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    const/16 v4, 0x20

    aget v3, v3, v4

    invoke-virtual {v2, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1892
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->ptsX:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v2, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1893
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    mul-float/2addr v8, v9

    sub-float v2, v15, v8

    .line 1896
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->waveFillG:Landroid/graphics/Shader;

    if-eqz v3, :cond_136

    iget v3, v0, Laurabuyfix/AuraViz$VizView;->wfgC:I

    if-ne v3, v6, :cond_136

    iget v3, v0, Laurabuyfix/AuraViz$VizView;->wfgY0:F

    cmpl-float v3, v3, v2

    if-nez v3, :cond_136

    iget v3, v0, Laurabuyfix/AuraViz$VizView;->wfgY1:F

    cmpl-float v3, v3, v15

    if-eqz v3, :cond_134

    goto :goto_136

    :cond_134
    move v4, v14

    goto :goto_166

    .line 1897
    :cond_136
    :goto_136
    new-instance v3, Landroid/graphics/LinearGradient;

    const/16 v4, 0x38

    .line 1898
    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v6, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    const/16 v7, 0x1f

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v6, v7}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v7

    filled-new-array {v4, v7}, [I

    move-result-object v4

    const/4 v7, 0x2

    new-array v7, v7, [F

    fill-array-data v7, :array_2b0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v8, v3

    move v10, v2

    move v12, v15

    move-object v13, v4

    move v4, v14

    move-object v14, v7

    move v7, v15

    move-object/from16 v15, v16

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Laurabuyfix/AuraViz$VizView;->waveFillG:Landroid/graphics/Shader;

    .line 1900
    iput v6, v0, Laurabuyfix/AuraViz$VizView;->wfgC:I

    iput v2, v0, Laurabuyfix/AuraViz$VizView;->wfgY0:F

    iput v7, v0, Laurabuyfix/AuraViz$VizView;->wfgY1:F

    .line 1902
    :goto_166
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1903
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->waveFillG:Landroid/graphics/Shader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1904
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathFill:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1905
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pFill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1907
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1908
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1909
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1910
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1911
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/16 v7, 0xff

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1913
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathEcho:Landroid/graphics/Path;

    iget-object v8, v0, Laurabuyfix/AuraViz$VizView;->auxX:[F

    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->auxYB:[F

    invoke-direct {v0, v2, v8, v9, v4}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1914
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1915
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/16 v8, 0x61

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v5, v8}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1916
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathEcho:Landroid/graphics/Path;

    iget-object v8, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1918
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathEcho:Landroid/graphics/Path;

    iget-object v8, v0, Laurabuyfix/AuraViz$VizView;->auxX:[F

    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->auxYA:[F

    invoke-direct {v0, v2, v8, v9, v4}, Laurabuyfix/AuraViz$VizView;->buildOpenCurve(Landroid/graphics/Path;[F[FI)V

    .line 1919
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v4, 0x3fb33333    # 1.4f

    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1920
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/16 v4, 0x99

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v6, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1921
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathEcho:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1923
    iget v2, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v4, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_239

    .line 1924
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1925
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1926
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1927
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1928
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const/high16 v4, 0x40d00000    # 6.5f

    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1929
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    iget v4, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v6, v19

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v6, v4}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1930
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathMain:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_23b

    :cond_239
    move/from16 v6, v19

    .line 1933
    :goto_23b
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->waveLineG:Landroid/graphics/Shader;

    if-eqz v2, :cond_25a

    iget v2, v0, Laurabuyfix/AuraViz$VizView;->wlgB:I

    if-ne v2, v5, :cond_25a

    iget v2, v0, Laurabuyfix/AuraViz$VizView;->wlgT:I

    if-ne v2, v6, :cond_25a

    iget v2, v0, Laurabuyfix/AuraViz$VizView;->wlgX0:F

    move-object/from16 v4, p2

    iget v8, v4, Laurabuyfix/AuraViz$VizView$Band;->left:F

    cmpl-float v2, v2, v8

    if-nez v2, :cond_25c

    iget v2, v0, Laurabuyfix/AuraViz$VizView;->wlgX1:F

    iget v8, v4, Laurabuyfix/AuraViz$VizView$Band;->right:F

    cmpl-float v2, v2, v8

    if-eqz v2, :cond_282

    goto :goto_25c

    :cond_25a
    move-object/from16 v4, p2

    .line 1934
    :cond_25c
    :goto_25c
    new-instance v2, Landroid/graphics/LinearGradient;

    iget v9, v4, Laurabuyfix/AuraViz$VizView$Band;->left:F

    iget v11, v4, Laurabuyfix/AuraViz$VizView$Band;->right:F

    filled-new-array {v5, v6, v5}, [I

    move-result-object v13

    const/4 v8, 0x3

    new-array v14, v8, [F

    fill-array-data v14, :array_2b8

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v8, v2

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Laurabuyfix/AuraViz$VizView;->waveLineG:Landroid/graphics/Shader;

    .line 1936
    iput v5, v0, Laurabuyfix/AuraViz$VizView;->wlgB:I

    iput v6, v0, Laurabuyfix/AuraViz$VizView;->wlgT:I

    iget v2, v4, Laurabuyfix/AuraViz$VizView$Band;->left:F

    iput v2, v0, Laurabuyfix/AuraViz$VizView;->wlgX0:F

    iget v2, v4, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iput v2, v0, Laurabuyfix/AuraViz$VizView;->wlgX1:F

    .line 1938
    :cond_282
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v4, 0x4019999a    # 2.4f

    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1939
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->waveLineG:Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1940
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->alphaSolid()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1941
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pathMain:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1942
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1943
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void

    :array_2b0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2b8
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawLedMatrix(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 1950
    iget v2, v1, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v3, v1, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    .line 1951
    invoke-direct {v0, v3}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v3

    div-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x2c

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v3, v4, v5}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    .line 1953
    invoke-direct {v0, v4}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v4

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {v0, v5}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    mul-float v7, v4, v6

    const/high16 v8, 0x41500000    # 13.0f

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    .line 1955
    iget v8, v1, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    cmpl-float v8, v7, v8

    const/high16 v9, 0x3f000000    # 0.5f

    const/high16 v10, 0x3e800000    # 0.25f

    if-lez v8, :cond_4a

    .line 1956
    iget v8, v1, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    invoke-direct {v0, v9}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    sub-float/2addr v8, v11

    div-float/2addr v8, v7

    cmpg-float v7, v8, v10

    if-gez v7, :cond_48

    move v8, v10

    :cond_48
    mul-float/2addr v4, v8

    mul-float/2addr v5, v8

    :cond_4a
    int-to-float v7, v3

    div-float/2addr v2, v7

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, v2

    const v8, 0x3f933333    # 1.15f

    mul-float/2addr v8, v4

    .line 1961
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v8, 0x3fe66666    # 1.8f

    .line 1962
    invoke-direct {v0, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    cmpg-float v11, v7, v11

    if-gez v11, :cond_67

    invoke-direct {v0, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v7

    :cond_67
    const/high16 v8, 0x3f800000    # 1.0f

    .line 1963
    invoke-direct {v0, v8}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v11

    const v12, 0x3e99999a    # 0.3f

    mul-float/2addr v12, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 1964
    iget v12, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const/high16 v13, 0x41b80000    # 23.0f

    mul-float/2addr v12, v13

    const/high16 v13, 0x43540000    # 212.0f

    add-float/2addr v12, v13

    iget v13, v0, Laurabuyfix/AuraViz$VizView;->darken:F

    const/high16 v14, 0x41b00000    # 22.0f

    mul-float/2addr v13, v14

    sub-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/16 v13, 0xbe

    const/16 v14, 0xeb

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v12, v13, v14}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v12

    .line 1965
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colBase()I

    move-result v15

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result v14

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result v13

    .line 1966
    # getter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1300()I

    move-result v10

    const/4 v9, 0x2

    if-ne v10, v9, :cond_a5

    const/16 v9, 0x1e

    goto :goto_a7

    :cond_a5
    const/16 v9, 0x1c

    .line 1967
    :goto_a7
    iget-object v10, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1968
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1969
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    const/16 v10, 0xff

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v10, 0x0

    :goto_bc
    if-ge v10, v3, :cond_27a

    int-to-float v6, v10

    add-int/lit8 v8, v3, -0x1

    move/from16 v24, v3

    const/4 v3, 0x1

    .line 1972
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float v3, v6, v3

    .line 1973
    iget-object v8, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const v16, 0x423bfefa    # 46.999f

    mul-float v3, v3, v16

    invoke-direct {v0, v8, v3}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v3

    mul-float v3, v3, p4

    const v8, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v8

    const/4 v8, 0x0

    move/from16 v25, v9

    const/high16 v9, 0x3f800000    # 1.0f

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v3, v8, v9}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v3

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v3, v9

    float-to-int v8, v3

    int-to-float v9, v8

    sub-float v9, v3, v9

    move/from16 v27, v11

    .line 1977
    iget-object v11, v1, Laurabuyfix/AuraViz$VizView$Band;->hold:[F

    aget v11, v11, v10

    move/from16 v28, v12

    iget v12, v0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    const/high16 v16, 0x41700000    # 15.0f

    mul-float v12, v12, v16

    sub-float/2addr v11, v12

    invoke-static {v3, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const/high16 v12, 0x41600000    # 14.0f

    cmpl-float v16, v11, v12

    if-lez v16, :cond_107

    const/high16 v11, 0x41600000    # 14.0f

    .line 1979
    :cond_107
    iget-object v12, v1, Laurabuyfix/AuraViz$VizView$Band;->hold:[F

    aput v11, v12, v10

    .line 1981
    iget v12, v1, Laurabuyfix/AuraViz$VizView$Band;->left:F

    mul-float/2addr v6, v2

    add-float/2addr v12, v6

    sub-float v6, v2, v7

    const/high16 v21, 0x3f000000    # 0.5f

    mul-float v6, v6, v21

    add-float/2addr v12, v6

    move/from16 v29, v2

    const/4 v6, 0x0

    :goto_119
    const/16 v2, 0xe

    if-ge v6, v2, :cond_254

    int-to-float v2, v6

    add-float v16, v4, v5

    mul-float v16, v16, v2

    move/from16 v30, v5

    .line 1984
    iget v5, v1, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const/16 v26, 0x0

    cmpg-float v5, v5, v26

    if-gez v5, :cond_132

    iget v5, v1, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    sub-float v5, v5, v16

    sub-float/2addr v5, v4

    goto :goto_136

    :cond_132
    iget v5, v1, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    add-float v5, v5, v16

    :goto_136
    add-float v17, v5, v4

    add-float v16, v12, v7

    const v18, 0x3e4ccccd    # 0.2f

    const/high16 v19, 0x40c00000    # 6.0f

    const/4 v1, 0x7

    if-lt v6, v8, :cond_1db

    if-ne v6, v8, :cond_14a

    cmpl-float v20, v9, v18

    if-lez v20, :cond_14a

    goto/16 :goto_1db

    :cond_14a
    cmpg-float v18, v2, v11

    if-gez v18, :cond_1ac

    if-ge v6, v1, :cond_157

    div-float v1, v2, v19

    .line 1995
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v15, v14, v1}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v1

    goto :goto_160

    :cond_157
    add-int/lit8 v1, v6, -0x7

    int-to-float v1, v1

    div-float v1, v1, v19

    .line 1996
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v14, v13, v1}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v1

    :goto_160
    sub-float v2, v11, v2

    sub-float v18, v11, v3

    const v19, 0x3a83126f    # 0.001f

    move/from16 v31, v3

    add-float v3, v18, v19

    move/from16 v32, v4

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1997
    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    .line 1998
    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move/from16 v4, v28

    move/from16 v28, v7

    int-to-float v7, v4

    const v18, 0x3f0ccccd    # 0.55f

    mul-float v7, v7, v18

    move/from16 v33, v11

    move/from16 p3, v13

    const/high16 v11, 0x3e800000    # 0.25f

    const/high16 v13, 0x3f800000    # 1.0f

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v2, v11, v13}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v2

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v1, v2}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1999
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move/from16 v3, p3

    move-object/from16 v13, p1

    move v7, v14

    move v14, v12

    move v2, v15

    move v15, v5

    move/from16 v18, v27

    move/from16 v19, v27

    move-object/from16 v20, v1

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_1d5

    :cond_1ac
    move/from16 v31, v3

    move/from16 v32, v4

    move/from16 v33, v11

    move v3, v13

    move v2, v15

    move/from16 v4, v28

    const/high16 v11, 0x3e800000    # 0.25f

    move/from16 v28, v7

    move v7, v14

    .line 2001
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move/from16 v15, v25

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v7, v15}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 2002
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move-object/from16 v13, p1

    move v14, v12

    move v15, v5

    move/from16 v18, v27

    move/from16 v19, v27

    move-object/from16 v20, v1

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :goto_1d5
    const/high16 v22, 0x41600000    # 14.0f

    const/high16 v23, 0x3f800000    # 1.0f

    goto/16 :goto_23f

    :cond_1db
    :goto_1db
    move/from16 v31, v3

    move/from16 v32, v4

    move/from16 v33, v11

    move v3, v13

    move/from16 v4, v28

    const/high16 v11, 0x3e800000    # 0.25f

    move/from16 v28, v7

    move v7, v14

    if-ge v6, v8, :cond_1f8

    const v13, 0x3e19999a    # 0.15f

    const/high16 v22, 0x41600000    # 14.0f

    div-float v14, v2, v22

    mul-float/2addr v14, v13

    const/high16 v23, 0x3f800000    # 1.0f

    sub-float v13, v23, v14

    goto :goto_202

    :cond_1f8
    const/high16 v22, 0x41600000    # 14.0f

    const/high16 v23, 0x3f800000    # 1.0f

    sub-float v13, v9, v18

    const v14, 0x3f4ccccd    # 0.8f

    div-float/2addr v13, v14

    :goto_202
    if-ge v6, v1, :cond_20b

    div-float v2, v2, v19

    .line 1989
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v15, v7, v2}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v1

    goto :goto_214

    :cond_20b
    add-int/lit8 v1, v6, -0x7

    int-to-float v1, v1

    div-float v1, v1, v19

    .line 1990
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v7, v3, v1}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v1

    :goto_214
    add-int/lit8 v2, v8, -0x1

    if-ne v6, v2, :cond_220

    const/4 v2, -0x1

    const v14, 0x3e6147ae    # 0.22f

    .line 1991
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v1, v2, v14}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v1

    .line 1992
    :cond_220
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    int-to-float v14, v4

    mul-float/2addr v14, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v1, v13}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1993
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pBar:Landroid/graphics/Paint;

    move-object/from16 v13, p1

    move v14, v12

    move v2, v15

    move v15, v5

    move/from16 v18, v27

    move/from16 v19, v27

    move-object/from16 v20, v1

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :goto_23f
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p2

    move v15, v2

    move v13, v3

    move v14, v7

    move/from16 v7, v28

    move/from16 v5, v30

    move/from16 v3, v31

    move/from16 v11, v33

    move/from16 v28, v4

    move/from16 v4, v32

    goto/16 :goto_119

    :cond_254
    move/from16 v32, v4

    move/from16 v30, v5

    move v3, v13

    move v2, v15

    move/from16 v4, v28

    const/high16 v11, 0x3e800000    # 0.25f

    const/high16 v22, 0x41600000    # 14.0f

    const/high16 v23, 0x3f800000    # 1.0f

    move/from16 v28, v7

    move v7, v14

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p2

    move v12, v4

    move/from16 v8, v23

    move/from16 v3, v24

    move/from16 v9, v25

    move/from16 v11, v27

    move/from16 v7, v28

    move/from16 v2, v29

    move/from16 v4, v32

    goto/16 :goto_bc

    :cond_27a
    return-void
.end method

.method private drawRingChain(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;IF)V
    .registers 42

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    .line 1794
    iget v1, v11, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iget v2, v11, Laurabuyfix/AuraViz$VizView$Band;->left:F

    sub-float v12, v1, v2

    const/high16 v13, 0x40800000    # 4.0f

    cmpg-float v1, v12, v13

    if-lez v1, :cond_26e

    .line 1795
    iget v1, v11, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1c

    goto/16 :goto_26e

    .line 1796
    :cond_1c
    iget v14, v11, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    iget v1, v11, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iget v15, v11, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v14

    div-float v2, v12, v2

    float-to-double v2, v2

    .line 1797
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x5

    const/16 v4, 0xc

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v2, v3, v4}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v9

    const v16, 0x3e99999a    # 0.3f

    mul-float v17, v14, v16

    mul-float v2, v15, v14

    const/high16 v18, 0x3f000000    # 0.5f

    mul-float v2, v2, v18

    add-float v19, v1, v2

    const v1, 0x3ea3d70a    # 0.32f

    mul-float v20, v14, v1

    .line 1801
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colBase()I

    move-result v8

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result v7

    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result v6

    .line 1802
    invoke-direct/range {p0 .. p0}, Laurabuyfix/AuraViz$VizView;->isAudioFresh()Z

    move-result v1

    .line 1803
    iget v1, v0, Laurabuyfix/AuraViz$VizView;->chainSpin:F

    move/from16 v21, v1

    .line 1805
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1806
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1807
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1808
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1809
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v22, 0x0

    move/from16 v5, v22

    :goto_7f
    const v1, 0x3e0f5c29    # 0.14f

    if-ge v5, v9, :cond_21c

    int-to-float v3, v5

    add-int/lit8 v2, v9, -0x1

    const/4 v13, 0x1

    .line 1812
    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float v2, v3, v2

    .line 1813
    iget v13, v11, Laurabuyfix/AuraViz$VizView$Band;->left:F

    add-float v23, v3, v18

    mul-float v23, v23, v12

    int-to-float v4, v9

    div-float v23, v23, v4

    add-float v13, v13, v23

    .line 1814
    rem-int/lit8 v4, v5, 0x2

    if-nez v4, :cond_a1

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_a3

    :cond_a1
    const/high16 v4, -0x40800000    # -1.0f

    :goto_a3
    mul-float/2addr v4, v15

    mul-float/2addr v4, v14

    mul-float/2addr v4, v1

    add-float v4, v19, v4

    .line 1815
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    const v23, 0x423bfefa    # 46.999f

    move/from16 v25, v5

    mul-float v5, v2, v23

    invoke-direct {v0, v1, v5}, Laurabuyfix/AuraViz$VizView;->sample([FF)F

    move-result v1

    mul-float v1, v1, p4

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v5

    const/4 v5, 0x0

    move/from16 v23, v9

    const/high16 v9, 0x3f800000    # 1.0f

    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v1, v5, v9}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v24

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v5, v24, v1

    add-float/2addr v5, v1

    mul-float v5, v5, v17

    cmpl-float v1, v5, v20

    if-lez v1, :cond_d2

    move/from16 v5, v20

    :cond_d2
    const v1, 0x40c90fdb

    mul-float/2addr v1, v2

    const/high16 v26, 0x3fc00000    # 1.5f

    mul-float v1, v1, v26

    .line 1818
    iget v9, v0, Laurabuyfix/AuraViz$VizView;->nowSec:F

    move/from16 v27, v14

    const v14, 0x4019999a    # 2.4f

    mul-float/2addr v9, v14

    sub-float/2addr v1, v9

    move/from16 v28, v15

    float-to-double v14, v1

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v1, v14

    const v9, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v9

    const v14, 0x3f3851ec    # 0.72f

    add-float/2addr v1, v14

    .line 1819
    invoke-static {v8, v7, v6, v2}, Laurabuyfix/AuraViz$VizView;->trioLerp(IIIF)I

    move-result v15

    const/4 v2, -0x1

    const v9, 0x3e4ccccd    # 0.2f

    .line 1820
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {v6, v2, v9}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result v2

    .line 1823
    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-direct {v0, v14}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v14

    invoke-virtual {v9, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1824
    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v14, 0x6b0b0b0d

    invoke-virtual {v9, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 1825
    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v13, v4, v5, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v9, 0x43590000    # 217.0f

    mul-float/2addr v1, v9

    .line 1828
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v9, 0x46

    const/16 v14, 0xeb

    # invokes: Laurabuyfix/AuraViz;->clamp(III)I
    invoke-static {v1, v9, v14}, Laurabuyfix/AuraViz;->access$3800(III)I

    move-result v1

    .line 1829
    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    move/from16 v29, v6

    const v14, 0x4019999a    # 2.4f

    invoke-direct {v0, v14}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v6

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1830
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v15, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1831
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-virtual {v10, v13, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1834
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    invoke-direct {v0, v14}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v9

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1835
    iget-object v6, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    int-to-float v14, v1

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v9, 0xff

    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v2, v1}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42540000    # 53.0f

    mul-float/2addr v3, v1

    add-float v3, v21, v3

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float v6, v3, v1

    sub-float v2, v13, v5

    sub-float v3, v4, v5

    add-float v30, v13, v5

    add-float v31, v4, v5

    const/16 v32, 0x0

    .line 1837
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/high16 v33, 0x42f00000    # 120.0f

    move-object/from16 v34, v1

    move-object/from16 v1, p1

    move/from16 v35, v4

    move/from16 v4, v30

    move/from16 v26, v5

    move/from16 v5, v31

    move/from16 v36, v29

    move/from16 v29, v7

    move/from16 v7, v33

    move/from16 v30, v8

    move/from16 v8, v32

    move v11, v9

    move/from16 v31, v12

    move/from16 v12, v23

    move-object/from16 v9, v34

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 1840
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1841
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, v14

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v15, v2}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f3851ec    # 0.72f

    mul-float v5, v26, v1

    .line 1842
    iget-object v1, v0, Laurabuyfix/AuraViz$VizView;->pLine:Landroid/graphics/Paint;

    move/from16 v4, v35

    invoke-virtual {v10, v13, v4, v5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3fcccccd    # 1.6f

    mul-float v24, v24, v1

    const v1, 0x3fb33333    # 1.4f

    add-float v1, v24, v1

    .line 1845
    invoke-direct {v0, v1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v1

    .line 1846
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    mul-float v3, v14, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move/from16 v5, v36

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v5, v3}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40400000    # 3.0f

    .line 1847
    invoke-direct {v0, v2}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v2

    add-float/2addr v2, v1

    iget-object v3, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v13, v4, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1848
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v14, v3

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v5, v3}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1849
    iget-object v2, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v13, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v25, 0x1

    move-object/from16 v11, p2

    move v6, v5

    move v9, v12

    move/from16 v14, v27

    move/from16 v15, v28

    move/from16 v7, v29

    move/from16 v8, v30

    move/from16 v12, v31

    const/high16 v13, 0x40800000    # 4.0f

    move v5, v1

    goto/16 :goto_7f

    :cond_21c
    move v5, v6

    move/from16 v31, v12

    move/from16 v27, v14

    move/from16 v28, v15

    const/high16 v2, 0x3f800000    # 1.0f

    move v12, v9

    .line 1852
    iget v3, v0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    const v4, 0x3da3d70a    # 0.08f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_26e

    .line 1853
    iget-object v4, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {v5, v3}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v3, v22

    :goto_241
    if-ge v3, v12, :cond_26e

    move-object/from16 v4, p2

    .line 1855
    iget v5, v4, Laurabuyfix/AuraViz$VizView$Band;->left:F

    int-to-float v6, v3

    add-float v6, v6, v18

    mul-float v6, v6, v31

    int-to-float v7, v12

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    .line 1856
    rem-int/lit8 v6, v3, 0x2

    if-nez v6, :cond_255

    move v6, v2

    goto :goto_257

    :cond_255
    const/high16 v6, -0x40800000    # -1.0f

    :goto_257
    mul-float v6, v6, v28

    mul-float v6, v6, v27

    mul-float/2addr v6, v1

    add-float v6, v19, v6

    const/high16 v7, 0x40800000    # 4.0f

    .line 1857
    invoke-direct {v0, v7}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result v8

    add-float v8, v20, v8

    iget-object v9, v0, Laurabuyfix/AuraViz$VizView;->pGlow:Landroid/graphics/Paint;

    invoke-virtual {v10, v5, v6, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_241

    :cond_26e
    :goto_26e
    return-void
.end method

.method private dumpDebugThrottled(J)V
    .registers 10

    .line 1262
    iget-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastDbgMs:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    return-void

    .line 1263
    :cond_b
    iput-wide p1, p0, Laurabuyfix/AuraViz$VizView;->lastDbgMs:J

    const/4 v0, 0x0

    .line 1266
    :try_start_e
    # invokes: Laurabuyfix/AuraViz;->ctx()Landroid/content/Context;
    invoke-static {}, Laurabuyfix/AuraViz;->access$100()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_15

    return-void

    .line 1268
    :cond_15
    invoke-virtual {v1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_1c

    return-void

    :cond_1c
    const/4 v2, 0x2

    .line 1270
    new-array v2, v2, [I

    .line 1271
    invoke-virtual {p0, v2}, Laurabuyfix/AuraViz$VizView;->getLocationInWindow([I)V

    .line 1272
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1273
    const-string v4, "ts="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " viewLoc=["

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    aget p2, v2, p1

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x1

    aget p2, v2, p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "] viewSize=["

    .line 1274
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getWidth()I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getHeight()I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "]\n"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1275
    const-string p2, "acceptedLabel="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Laurabuyfix/AuraViz;->sLastAcceptedLabel:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/AuraViz;->access$5000()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " posMode="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Laurabuyfix/AuraViz;->sPosMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$800()I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1276
    const-string p2, "ignoredLabel="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Laurabuyfix/AuraViz;->sLastIgnoredLabel:Ljava/lang/String;
    invoke-static {}, Laurabuyfix/AuraViz;->access$5200()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ignoredCount="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Laurabuyfix/AuraViz;->sIgnoredLabelCount:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$5100()I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1277
    const-class p2, Laurabuyfix/AuraViz;

    monitor-enter p2
    :try_end_9f
    .catchall {:try_start_e .. :try_end_9f} :catchall_1af

    move v2, p1

    :goto_a0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_e7

    .line 1279
    :try_start_a3
    const-string v4, "tag"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Laurabuyfix/AuraViz;->sAnchorMs:[J
    invoke-static {}, Laurabuyfix/AuraViz;->access$5300()[J

    move-result-object v4

    aget-wide v5, v4, v2

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " win=["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, p1

    :goto_bf
    const/4 v5, 0x4

    if-ge v4, v5, :cond_df

    .line 1280
    # getter for: Laurabuyfix/AuraViz;->sAnchor:[[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$5400()[[F

    move-result-object v5

    aget-object v5, v5, v2

    aget v5, v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    if-ge v4, v5, :cond_d7

    const-string v5, ","

    goto :goto_d9

    :cond_d7
    const-string v5, ""

    :goto_d9
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_bf

    .line 1281
    :cond_df
    const-string v4, "]\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a0

    .line 1283
    :cond_e7
    monitor-exit p2
    :try_end_e8
    .catchall {:try_start_a3 .. :try_end_e8} :catchall_1ac

    .line 1284
    :try_start_e8
    const-string p2, "bandA l="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " r="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->right:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " baseY="

    .line 1285
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " maxH="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " dir="

    .line 1286
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1287
    const-string p2, "bandB l="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->left:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " r="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->right:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " baseY="

    .line 1288
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " maxH="

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " dir="

    .line 1289
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    iget p2, p2, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1290
    new-instance p2, Ljava/io/File;

    const-string v2, "aura_viz_debug.txt"

    invoke-direct {p2, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1291
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_196
    .catchall {:try_start_e8 .. :try_end_196} :catchall_1af

    .line 1292
    :try_start_196
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1293
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1a6
    .catchall {:try_start_196 .. :try_end_1a6} :catchall_1aa

    .line 1296
    :try_start_1a6
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a9
    .catchall {:try_start_1a6 .. :try_end_1a9} :catchall_1b4

    goto :goto_1b4

    :catchall_1aa
    move-object v0, v1

    goto :goto_1af

    :catchall_1ac
    move-exception p1

    .line 1283
    :try_start_1ad
    monitor-exit p2
    :try_end_1ae
    .catchall {:try_start_1ad .. :try_end_1ae} :catchall_1ac

    :try_start_1ae
    throw p1
    :try_end_1af
    .catchall {:try_start_1ae .. :try_end_1af} :catchall_1af

    :catchall_1af
    :goto_1af
    if-eqz v0, :cond_1b4

    .line 1296
    :try_start_1b1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b4
    .catchall {:try_start_1b1 .. :try_end_1b4} :catchall_1b4

    :catchall_1b4
    :cond_1b4
    :goto_1b4
    return-void
.end method

.method private ensureBarGrad(Laurabuyfix/AuraViz$VizView$Band;FFIII)V
    .registers 16

    .line 1452
    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v1, v0, v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_13

    add-float/2addr v3, v2

    move v4, v3

    goto :goto_14

    :cond_13
    move v4, v0

    .line 1454
    :goto_14
    iget-object v0, p1, Laurabuyfix/AuraViz$VizView$Band;->grad:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gL:F

    iget v1, p1, Laurabuyfix/AuraViz$VizView$Band;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gR:F

    iget v1, p1, Laurabuyfix/AuraViz$VizView$Band;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gT:F

    sub-float/2addr v0, p2

    .line 1455
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gB:F

    sub-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gC0:I

    if-ne v0, p4, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gCM:I

    if-ne v0, p5, :cond_4d

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gC1:I

    if-ne v0, p6, :cond_4d

    return-void

    .line 1457
    :cond_4d
    new-instance v8, Landroid/graphics/LinearGradient;

    filled-new-array {p4, p5, p6}, [I

    move-result-object v5

    const/4 v0, 0x3

    new-array v6, v0, [F

    fill-array-data v6, :array_76

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v8, p1, Laurabuyfix/AuraViz$VizView$Band;->grad:Landroid/graphics/LinearGradient;

    .line 1459
    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->left:F

    iput v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gL:F

    iget v0, p1, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iput v0, p1, Laurabuyfix/AuraViz$VizView$Band;->gR:F

    iput p2, p1, Laurabuyfix/AuraViz$VizView$Band;->gT:F

    iput p3, p1, Laurabuyfix/AuraViz$VizView$Band;->gB:F

    .line 1460
    iput p4, p1, Laurabuyfix/AuraViz$VizView$Band;->gC0:I

    iput p5, p1, Laurabuyfix/AuraViz$VizView$Band;->gCM:I

    iput p6, p1, Laurabuyfix/AuraViz$VizView$Band;->gC1:I

    return-void

    :array_76
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private findCvView()Landroid/view/View;
    .registers 4

    .line 1433
    iget-object v0, p0, Laurabuyfix/AuraViz$VizView;->sCvView:Landroid/view/View;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Laurabuyfix/AuraViz$VizView;->sCvView:Landroid/view/View;

    return-object v0

    .line 1435
    :cond_d
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    .line 1436
    :goto_12
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_40

    .line 1437
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    .line 1439
    # getter for: Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/AuraViz;->access$5600()Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_28

    .line 1440
    :try_start_1f
    const-string v0, "u8"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    # setter for: Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$5602(Ljava/lang/Class;)Ljava/lang/Class;
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_28

    .line 1442
    :catchall_28
    :cond_28
    # getter for: Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/AuraViz;->access$5600()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_3b

    # getter for: Laurabuyfix/AuraViz;->sCvCls:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/AuraViz;->access$5600()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 1443
    iput-object v1, p0, Laurabuyfix/AuraViz$VizView;->sCvView:Landroid/view/View;

    return-object v1

    .line 1446
    :cond_3b
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_12

    :cond_40
    return-object v1
.end method

.method private static interp33([FF)F
    .registers 4

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_9

    const/4 p1, 0x0

    .line 1775
    aget p0, p0, p1

    return p0

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_14

    const/16 p1, 0x20

    .line 1776
    aget p0, p0, p1

    return p0

    :cond_14
    const/high16 v0, 0x42000000    # 32.0f

    mul-float/2addr p1, v0

    float-to-int v0, p1

    int-to-float v1, v0

    sub-float/2addr p1, v1

    .line 1780
    aget v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    aget p0, p0, v0

    sub-float/2addr p0, v1

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    return v1
.end method

.method private isAudioFresh()Z
    .registers 5

    .line 1256
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # getter for: Laurabuyfix/AuraViz;->sLastPcmMs:J
    invoke-static {}, Laurabuyfix/AuraViz;->access$3900()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0
.end method

.method private putBand(Laurabuyfix/AuraViz$VizView$Band;FFFFF)V
    .registers 7

    .line 1429
    iput p2, p1, Laurabuyfix/AuraViz$VizView$Band;->left:F

    iput p3, p1, Laurabuyfix/AuraViz$VizView$Band;->right:F

    iput p4, p1, Laurabuyfix/AuraViz$VizView$Band;->baseY:F

    iput p5, p1, Laurabuyfix/AuraViz$VizView$Band;->maxH:F

    iput p6, p1, Laurabuyfix/AuraViz$VizView$Band;->dir:F

    return-void
.end method

.method private sample([FF)F
    .registers 7

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-gez v1, :cond_6

    move p2, v0

    :cond_6
    const v0, 0x423bfefa    # 46.999f

    cmpl-float v1, p2, v0

    if-lez v1, :cond_e

    move p2, v0

    :cond_e
    float-to-int v0, p2

    int-to-float v1, v0

    sub-float/2addr p2, v1

    .line 1244
    aget v1, p1, v0

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x2f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v2, p1, v2

    aget p1, p1, v0

    sub-float/2addr v2, p1

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 1245
    invoke-direct {p0, v1}, Laurabuyfix/AuraViz$VizView;->smoothStepClamp(F)F

    move-result p1

    return p1
.end method

.method private static smooth01(F)F
    .registers 3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    return v0

    :cond_d
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private smoothStepClamp(F)F
    .registers 4

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_6

    move p1, v0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_d

    move p1, v0

    :cond_d
    return p1
.end method

.method private songTrackInViz([F)Z
    .registers 6

    const/4 v0, 0x0

    .line 1360
    invoke-direct {p0, v0, p1}, Laurabuyfix/AuraViz$VizView;->anchorInViz(I[F)Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    const/4 v1, 0x2

    .line 1361
    aget v1, p1, v1

    aget v2, p1, v0

    sub-float/2addr v1, v2

    const/4 v2, 0x3

    .line 1362
    aget v2, p1, v2

    const/4 v3, 0x1

    aget p1, p1, v3

    sub-float/2addr v2, p1

    const/high16 p1, 0x42a00000    # 80.0f

    .line 1363
    invoke-direct {p0, p1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result p1

    cmpl-float p1, v1, p1

    if-ltz p1, :cond_30

    const/high16 p1, 0x40000000    # 2.0f

    cmpl-float p1, v2, p1

    if-ltz p1, :cond_30

    const/high16 p1, 0x43480000    # 200.0f

    invoke-direct {p0, p1}, Laurabuyfix/AuraViz$VizView;->dp(F)F

    move-result p1

    cmpg-float p1, v2, p1

    if-gtz p1, :cond_30

    move v0, v3

    :cond_30
    return v0
.end method

.method private stepAudio(FF)V
    .registers 23

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 1163
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1164
    # getter for: Laurabuyfix/AuraViz;->sLastPcmMs:J
    invoke-static {}, Laurabuyfix/AuraViz;->access$3900()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_18

    # getter for: Laurabuyfix/AuraViz;->sLastPcmMs:J
    invoke-static {}, Laurabuyfix/AuraViz;->access$3900()J

    move-result-wide v4

    sub-long/2addr v2, v4

    goto :goto_1d

    :cond_18
    const-wide v2, 0x7fffffffffffffffL

    :goto_1d
    const-wide/16 v4, 0xbe

    cmp-long v2, v2, v4

    if-gez v2, :cond_25

    const/4 v2, 0x1

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    .line 1168
    :goto_26
    # getter for: Laurabuyfix/AuraViz;->sPcmLock:Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/AuraViz;->access$4000()Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 1169
    :try_start_2b
    # getter for: Laurabuyfix/AuraViz;->sPcmWrite:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$4100()I

    move-result v5

    const/4 v6, 0x0

    :goto_30
    const/16 v7, 0x800

    if-ge v6, v7, :cond_48

    .line 1171
    # getter for: Laurabuyfix/AuraViz;->FFT_SCRATCH:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4200()[F

    move-result-object v7

    # getter for: Laurabuyfix/AuraViz;->sPcmRing:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4300()[F

    move-result-object v8

    add-int/lit16 v9, v5, -0x7ff

    add-int/2addr v9, v6

    and-int/lit16 v9, v9, 0xfff

    aget v8, v8, v9

    aput v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 1173
    :cond_48
    monitor-exit v4
    :try_end_49
    .catchall {:try_start_2b .. :try_end_49} :catchall_231

    .line 1175
    # getter for: Laurabuyfix/AuraViz;->sRawBands:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4400()[F

    move-result-object v4

    const/high16 v5, 0x3f000000    # 0.5f

    const/16 v6, 0x30

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v2, :cond_128

    move v11, v9

    const/4 v10, 0x0

    :goto_58
    if-ge v10, v7, :cond_64

    .line 1178
    # getter for: Laurabuyfix/AuraViz;->FFT_SCRATCH:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4200()[F

    move-result-object v12

    aget v12, v12, v10

    add-float/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_58

    :cond_64
    const/high16 v10, 0x45000000    # 2048.0f

    div-float/2addr v11, v10

    const/4 v10, 0x0

    :goto_68
    if-ge v10, v7, :cond_87

    .line 1181
    # getter for: Laurabuyfix/AuraViz;->FFT_SCRATCH:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4200()[F

    move-result-object v12

    aget v12, v12, v10

    sub-float/2addr v12, v11

    .line 1182
    # getter for: Laurabuyfix/AuraViz;->sRe:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4500()[F

    move-result-object v13

    # getter for: Laurabuyfix/AuraViz;->HANN:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4600()[F

    move-result-object v14

    aget v14, v14, v10

    mul-float/2addr v12, v14

    aput v12, v13, v10

    .line 1183
    # getter for: Laurabuyfix/AuraViz;->sIm:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4700()[F

    move-result-object v12

    aput v9, v12, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_68

    .line 1185
    :cond_87
    # getter for: Laurabuyfix/AuraViz;->sRe:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4500()[F

    move-result-object v7

    # getter for: Laurabuyfix/AuraViz;->sIm:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4700()[F

    move-result-object v10

    invoke-static {v7, v10}, Laurabuyfix/AuraViz;->fft2048([F[F)V

    const/4 v7, 0x0

    :goto_93
    if-ge v7, v6, :cond_125

    .line 1188
    # getter for: Laurabuyfix/AuraViz;->BAND_LO:[I
    invoke-static {}, Laurabuyfix/AuraViz;->access$4800()[I

    move-result-object v10

    aget v10, v10, v7

    # getter for: Laurabuyfix/AuraViz;->BAND_HI:[I
    invoke-static {}, Laurabuyfix/AuraViz;->access$4900()[I

    move-result-object v11

    aget v11, v11, v7

    move v13, v9

    move v14, v13

    move v12, v10

    :goto_a4
    if-ge v12, v11, :cond_da

    .line 1191
    # getter for: Laurabuyfix/AuraViz;->sRe:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4500()[F

    move-result-object v15

    aget v15, v15, v12

    # getter for: Laurabuyfix/AuraViz;->sRe:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4500()[F

    move-result-object v16

    aget v16, v16, v12

    mul-float v15, v15, v16

    # getter for: Laurabuyfix/AuraViz;->sIm:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4700()[F

    move-result-object v16

    aget v16, v16, v12

    # getter for: Laurabuyfix/AuraViz;->sIm:[F
    invoke-static {}, Laurabuyfix/AuraViz;->access$4700()[F

    move-result-object v17

    aget v17, v17, v12

    mul-float v16, v16, v17

    add-float v15, v15, v16

    move-object/from16 v17, v4

    float-to-double v3, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x3b000000    # 0.001953125f

    mul-float/2addr v3, v4

    add-float/2addr v13, v3

    cmpl-float v4, v3, v14

    if-lez v4, :cond_d5

    move v14, v3

    :cond_d5
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v17

    goto :goto_a4

    :cond_da
    move-object/from16 v17, v4

    sub-int/2addr v11, v10

    int-to-float v3, v11

    cmpl-float v4, v3, v9

    if-lez v4, :cond_e4

    div-float/2addr v13, v3

    goto :goto_e5

    :cond_e4
    move v13, v9

    :goto_e5
    mul-float/2addr v13, v5

    mul-float/2addr v14, v5

    add-float/2addr v13, v14

    float-to-double v3, v13

    const-wide v10, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    add-double/2addr v3, v10

    .line 1198
    invoke-static {v3, v4}, Ljava/lang/Math;->log10(D)D

    move-result-wide v3

    const-wide/high16 v10, 0x4034000000000000L    # 20.0

    mul-double/2addr v3, v10

    int-to-double v10, v7

    const-wide v12, 0x3fe147ae147ae148L    # 0.54

    mul-double/2addr v10, v12

    add-double/2addr v3, v10

    const-wide v10, 0x3fe3333333333333L    # 0.6

    sub-double/2addr v3, v10

    const-wide v10, 0x4047800000000000L    # 47.0

    add-double/2addr v3, v10

    const-wide/high16 v10, 0x4043000000000000L    # 38.0

    div-double/2addr v3, v10

    double-to-float v3, v3

    .line 1201
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v3, v9, v8}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v3

    float-to-double v3, v3

    const-wide v10, 0x3ff199999999999aL    # 1.1

    .line 1202
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v17, v7

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, v17

    goto/16 :goto_93

    :cond_125
    move-object/from16 v17, v4

    goto :goto_169

    :cond_128
    move-object/from16 v17, v4

    const/4 v3, 0x0

    :goto_12b
    if-ge v3, v6, :cond_169

    int-to-float v4, v3

    const/high16 v7, 0x423c0000    # 47.0f

    div-float/2addr v4, v7

    move/from16 v7, p2

    float-to-double v10, v7

    const-wide v12, 0x400199999999999aL    # 2.2

    mul-double/2addr v12, v10

    float-to-double v14, v4

    const-wide/high16 v18, 0x401a000000000000L    # 6.5

    mul-double v18, v18, v14

    sub-double v12, v12, v18

    .line 1209
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v4, v12

    const v12, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v12

    add-float/2addr v4, v5

    const-wide/high16 v12, 0x400c000000000000L    # 3.5

    mul-double/2addr v10, v12

    const-wide/high16 v12, 0x4026000000000000L    # 11.0

    mul-double/2addr v14, v12

    add-double/2addr v10, v14

    .line 1210
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3e6147ae    # 0.22f

    mul-float/2addr v10, v11

    add-float/2addr v4, v10

    const v10, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v10

    const v10, 0x3e0f5c29    # 0.14f

    add-float/2addr v4, v10

    .line 1211
    aput v4, v17, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12b

    :cond_169
    :goto_169
    neg-float v3, v0

    float-to-double v3, v3

    const-wide v10, 0x3f96872b020c49baL    # 0.022

    div-double v10, v3, v10

    .line 1215
    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v5, v10

    sub-float v5, v8, v5

    const-wide v10, 0x3fc47ae147ae147bL    # 0.16

    div-double v10, v3, v10

    .line 1216
    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v7, v10

    sub-float v7, v8, v7

    const/4 v10, 0x0

    :goto_188
    if-ge v10, v6, :cond_1a0

    .line 1218
    aget v11, v17, v10

    .line 1219
    iget-object v12, v1, Laurabuyfix/AuraViz$VizView;->bands:[F

    aget v13, v12, v10

    sub-float v14, v11, v13

    cmpl-float v11, v11, v13

    if-lez v11, :cond_198

    move v11, v5

    goto :goto_199

    :cond_198
    move v11, v7

    :goto_199
    mul-float/2addr v14, v11

    add-float/2addr v13, v14

    aput v13, v12, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_188

    :cond_1a0
    const/4 v5, 0x0

    :goto_1a1
    if-ge v5, v6, :cond_1ef

    .line 1224
    iget-object v7, v1, Laurabuyfix/AuraViz$VizView;->bands:[F

    add-int/lit8 v10, v5, -0x2

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    aget v7, v7, v10

    .line 1225
    iget-object v10, v1, Laurabuyfix/AuraViz$VizView;->bands:[F

    add-int/lit8 v12, v5, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    aget v10, v10, v12

    .line 1226
    iget-object v12, v1, Laurabuyfix/AuraViz$VizView;->bands:[F

    aget v13, v12, v5

    add-int/lit8 v14, v5, 0x1

    const/16 v15, 0x2f

    .line 1227
    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v16

    aget v12, v12, v16

    .line 1228
    iget-object v9, v1, Laurabuyfix/AuraViz$VizView;->bands:[F

    add-int/lit8 v11, v5, 0x2

    invoke-static {v15, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    aget v9, v9, v11

    .line 1229
    iget-object v11, v1, Laurabuyfix/AuraViz$VizView;->smoothB:[F

    const v15, 0x3d4ccccd    # 0.05f

    mul-float/2addr v7, v15

    const v18, 0x3e23d70a    # 0.16f

    mul-float v10, v10, v18

    add-float/2addr v7, v10

    const v10, 0x3f147ae1    # 0.58f

    mul-float/2addr v13, v10

    add-float/2addr v7, v13

    mul-float v12, v12, v18

    add-float/2addr v7, v12

    mul-float/2addr v9, v15

    add-float/2addr v7, v9

    aput v7, v11, v5

    .line 1230
    iget-object v9, v1, Laurabuyfix/AuraViz$VizView;->dispBands:[F

    aput v7, v9, v5

    move v5, v14

    const/4 v9, 0x0

    goto :goto_1a1

    :cond_1ef
    const-wide v9, 0x3fc0a3d70a3d70a4L    # 0.13

    div-double/2addr v3, v9

    .line 1232
    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    double-to-float v3, v3

    sub-float v3, v8, v3

    const/4 v4, 0x0

    :goto_1fd
    if-ge v4, v6, :cond_20f

    .line 1233
    iget-object v5, v1, Laurabuyfix/AuraViz$VizView;->envA:[F

    aget v7, v5, v4

    iget-object v9, v1, Laurabuyfix/AuraViz$VizView;->smoothB:[F

    aget v9, v9, v4

    sub-float/2addr v9, v7

    mul-float/2addr v9, v3

    add-float/2addr v7, v9

    aput v7, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1fd

    .line 1235
    :cond_20f
    iget v3, v1, Laurabuyfix/AuraViz$VizView;->phase:F

    const v4, 0x4019999a    # 2.4f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    iput v3, v1, Laurabuyfix/AuraViz$VizView;->phase:F

    .line 1236
    iget v3, v1, Laurabuyfix/AuraViz$VizView;->activity:F

    if-eqz v2, :cond_21e

    move v9, v8

    goto :goto_21f

    :cond_21e
    const/4 v9, 0x0

    :goto_21f
    sub-float/2addr v9, v3

    if-eqz v2, :cond_225

    const/high16 v2, 0x41200000    # 10.0f

    goto :goto_227

    :cond_225
    const/high16 v2, 0x40400000    # 3.0f

    :goto_227
    mul-float/2addr v0, v2

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v9, v0

    add-float/2addr v3, v9

    iput v3, v1, Laurabuyfix/AuraViz$VizView;->activity:F

    return-void

    :catchall_231
    move-exception v0

    .line 1173
    :try_start_232
    monitor-exit v4
    :try_end_233
    .catchall {:try_start_232 .. :try_end_233} :catchall_231

    throw v0
.end method

.method private tickColors(F)V
    .registers 9

    .line 1082
    :try_start_0
    # invokes: Laurabuyfix/AuraViz;->ensureAudioRefl()V
    invoke-static {}, Laurabuyfix/AuraViz;->access$2100()V

    .line 1083
    # getter for: Laurabuyfix/AuraViz;->mAudioTickCover:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2200()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    # getter for: Laurabuyfix/AuraViz;->mAudioTickCover:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2200()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1084
    :cond_11
    # getter for: Laurabuyfix/AuraViz;->fAudioColA:Ljava/lang/reflect/Field;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2300()Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_22

    # getter for: Laurabuyfix/AuraViz;->fAudioColA:Ljava/lang/reflect/Field;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2300()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    # setter for: Laurabuyfix/AuraViz;->sTargetColA:I
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$2402(I)I

    .line 1085
    :cond_22
    # getter for: Laurabuyfix/AuraViz;->fAudioColB:Ljava/lang/reflect/Field;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2500()Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_33

    # getter for: Laurabuyfix/AuraViz;->fAudioColB:Ljava/lang/reflect/Field;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2500()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    # setter for: Laurabuyfix/AuraViz;->sTargetColB:I
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$2602(I)I
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_33

    .line 1088
    :catchall_33
    :cond_33
    # getter for: Laurabuyfix/AuraViz;->sTargetColA:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2400()I

    move-result v0

    const v1, -0x85b3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_6d

    # getter for: Laurabuyfix/AuraViz;->sTargetColB:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2600()I

    move-result v0

    const v1, -0x9cb8

    if-eq v0, v1, :cond_6d

    .line 1090
    # getter for: Laurabuyfix/AuraViz;->sTargetColA:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2400()I

    move-result v0

    # getter for: Laurabuyfix/AuraViz;->sTargetColB:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2600()I

    move-result v1

    # invokes: Laurabuyfix/AuraViz;->makeCoverTrio(II)[I
    invoke-static {v0, v1}, Laurabuyfix/AuraViz;->access$2700(II)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 1091
    aget v1, v0, v1

    # setter for: Laurabuyfix/AuraViz;->sTargetBase:I
    invoke-static {v1}, Laurabuyfix/AuraViz;->access$2802(I)I

    .line 1092
    aget v1, v0, v3

    # setter for: Laurabuyfix/AuraViz;->sTargetMid:I
    invoke-static {v1}, Laurabuyfix/AuraViz;->access$2902(I)I

    .line 1093
    aget v0, v0, v2

    # setter for: Laurabuyfix/AuraViz;->sTargetTip:I
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$3002(I)I

    .line 1094
    # getter for: Laurabuyfix/AuraViz;->sTargetColA:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2400()I

    move-result v0

    # invokes: Laurabuyfix/AuraViz;->lumOf(I)F
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$3100(I)F

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->coverLum:F

    .line 1096
    :cond_6d
    # getter for: Laurabuyfix/AuraViz;->sTargetBase:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2800()I

    move-result v0

    # getter for: Laurabuyfix/AuraViz;->sTargetMid:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$2900()I

    move-result v1

    # getter for: Laurabuyfix/AuraViz;->sTargetTip:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$3000()I

    move-result v4

    .line 1097
    # getter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1300()I

    move-result v5

    if-ne v5, v3, :cond_89

    const v0, -0xf170a5

    const v1, -0xce3d84

    const v4, -0x830830

    goto :goto_96

    .line 1099
    :cond_89
    # getter for: Laurabuyfix/AuraViz;->sRenderMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$1300()I

    move-result v5

    if-ne v5, v2, :cond_96

    const v0, -0x231401

    const v1, -0xb0601

    const/4 v4, -0x1

    :cond_96
    :goto_96
    neg-float v2, p1

    const v5, 0x3e3851ec    # 0.18f

    div-float/2addr v2, v5

    float-to-double v5, v2

    .line 1102
    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v2, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v2, v5, v2

    .line 1103
    iget-boolean v6, p0, Laurabuyfix/AuraViz$VizView;->sTrioInit:Z

    if-nez v6, :cond_b2

    .line 1104
    iput v0, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    iput v1, p0, Laurabuyfix/AuraViz$VizView;->colBM:I

    iput v4, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    .line 1105
    iput-boolean v3, p0, Laurabuyfix/AuraViz$VizView;->sTrioInit:Z

    goto :goto_ca

    .line 1107
    :cond_b2
    iget v3, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    # invokes: Laurabuyfix/AuraViz;->lerpHsl(IIF)I
    invoke-static {v3, v0, v2}, Laurabuyfix/AuraViz;->access$3200(IIF)I

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    .line 1108
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->colBM:I

    # invokes: Laurabuyfix/AuraViz;->lerpHsl(IIF)I
    invoke-static {v0, v1, v2}, Laurabuyfix/AuraViz;->access$3200(IIF)I

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->colBM:I

    .line 1109
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    # invokes: Laurabuyfix/AuraViz;->lerpHsl(IIF)I
    invoke-static {v0, v4, v2}, Laurabuyfix/AuraViz;->access$3200(IIF)I

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    .line 1111
    :goto_ca
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->coverLum:F

    const v1, 0x3ed70a3d    # 0.42f

    cmpg-float v2, v0, v1

    const/4 v3, 0x0

    if-gez v2, :cond_e2

    sub-float/2addr v1, v0

    const v0, 0x3e75c28f    # 0.24f

    div-float/2addr v1, v0

    .line 1112
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v1, v3, v5}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->targetGlow:F

    .line 1113
    iput v3, p0, Laurabuyfix/AuraViz$VizView;->targetDark:F

    goto :goto_fb

    :cond_e2
    const v1, 0x3f3851ec    # 0.72f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_f7

    sub-float/2addr v0, v1

    const v1, 0x3e6b851f    # 0.23f

    div-float/2addr v0, v1

    .line 1115
    # invokes: Laurabuyfix/AuraViz;->clampF(FFF)F
    invoke-static {v0, v3, v5}, Laurabuyfix/AuraViz;->access$3300(FFF)F

    move-result v0

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->targetDark:F

    .line 1116
    iput v3, p0, Laurabuyfix/AuraViz$VizView;->targetGlow:F

    goto :goto_fb

    .line 1118
    :cond_f7
    iput v3, p0, Laurabuyfix/AuraViz$VizView;->targetGlow:F

    .line 1119
    iput v3, p0, Laurabuyfix/AuraViz$VizView;->targetDark:F

    :goto_fb
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr p1, v0

    .line 1121
    invoke-static {v5, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 1122
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    iget v1, p0, Laurabuyfix/AuraViz$VizView;->targetGlow:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->glowBoost:F

    .line 1123
    iget v0, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    iget v1, p0, Laurabuyfix/AuraViz$VizView;->targetDark:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    iput v0, p0, Laurabuyfix/AuraViz$VizView;->darken:F

    .line 1124
    iget p1, p0, Laurabuyfix/AuraViz$VizView;->colB0:I

    iput p1, p0, Laurabuyfix/AuraViz$VizView;->colA:I

    .line 1125
    iget p1, p0, Laurabuyfix/AuraViz$VizView;->colBT:I

    iput p1, p0, Laurabuyfix/AuraViz$VizView;->colB:I

    .line 1126
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView;->colMid()I

    move-result p1

    const/16 v0, 0x8c

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {p1, v0}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result p1

    iput p1, p0, Laurabuyfix/AuraViz$VizView;->c0:I

    .line 1127
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView;->colTip()I

    move-result p1

    const/16 v0, 0x96

    # invokes: Laurabuyfix/AuraViz;->withAlpha(II)I
    invoke-static {p1, v0}, Laurabuyfix/AuraViz;->access$3400(II)I

    move-result p1

    iput p1, p0, Laurabuyfix/AuraViz$VizView;->c1:I

    return-void
.end method

.method private static trioLerp(IIIF)I
    .registers 7

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_6

    return p0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p3, v0

    if-ltz v0, :cond_d

    return p2

    :cond_d
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, p3, v0

    const/high16 v2, 0x40000000    # 2.0f

    if-gez v1, :cond_1b

    mul-float/2addr p3, v2

    .line 1865
    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {p0, p1, p3}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result p0

    goto :goto_21

    :cond_1b
    sub-float/2addr p3, v0

    mul-float/2addr p3, v2

    # invokes: Laurabuyfix/AuraViz;->lerpColor(IIF)I
    invoke-static {p1, p2, p3}, Laurabuyfix/AuraViz;->access$5700(IIF)I

    move-result p0

    :goto_21
    return p0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 1059
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1060
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    # setter for: Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$2002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    const-wide/16 v0, 0x0

    .line 1061
    iput-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastFrameMs:J

    .line 1062
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->postInvalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 1067
    # getter for: Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Laurabuyfix/AuraViz;->access$2000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 1068
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_15

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    # setter for: Laurabuyfix/AuraViz;->sViewRef:Ljava/lang/ref/WeakReference;
    invoke-static {v0}, Laurabuyfix/AuraViz;->access$2002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 1069
    :cond_15
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 1303
    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {p0}, Laurabuyfix/VizCoverOnlyGate;->shouldDraw(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :cond_b9_viz_gate_draw
    return-void
    :cond_b9_viz_gate_draw

    .line 1304
    # invokes: Laurabuyfix/AuraViz;->isOnFast()Z
    invoke-static {}, Laurabuyfix/AuraViz;->access$5500()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 1305
    :cond_a
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getWidth()I

    move-result v0

    .line 1306
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->getHeight()I

    move-result v1

    if-lez v0, :cond_b5

    if-gtz v1, :cond_18

    goto/16 :goto_b5

    .line 1309
    :cond_18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1310
    invoke-static {p0}, Laurabuyfix/VisibilityGate;->allowForAmbientView(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_36

    .line 1311
    iput-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastFrameMs:J

    .line 1312
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_35

    # invokes: Laurabuyfix/AuraViz;->isOnFast()Z
    invoke-static {}, Laurabuyfix/AuraViz;->access$5500()Z

    move-result p1

    if-eqz p1, :cond_35

    const-wide/16 v0, 0x1c2

    invoke-virtual {p0, v0, v1}, Laurabuyfix/AuraViz$VizView;->postInvalidateDelayed(J)V

    :cond_35
    return-void

    .line 1315
    :cond_36
    iget-wide v2, p0, Laurabuyfix/AuraViz$VizView;->lastFrameMs:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    const v6, 0x3d4ccccd    # 0.05f

    if-nez v4, :cond_47

    const v2, 0x3c83126f    # 0.016f

    goto :goto_56

    :cond_47
    sub-long v2, v0, v2

    long-to-float v2, v2

    div-float/2addr v2, v5

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1316
    :goto_56
    iput-wide v0, p0, Laurabuyfix/AuraViz$VizView;->lastFrameMs:J

    .line 1318
    invoke-direct {p0, v2}, Laurabuyfix/AuraViz$VizView;->tickColors(F)V

    .line 1319
    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    long-to-float v3, v0

    div-float/2addr v3, v5

    .line 1320
    iput v3, p0, Laurabuyfix/AuraViz$VizView;->nowSec:F

    .line 1321
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView;->isAudioFresh()Z

    move-result v3

    const/high16 v4, 0x43b40000    # 360.0f

    if-eqz v3, :cond_78

    iget v3, p0, Laurabuyfix/AuraViz$VizView;->spinDeg:F

    iget v5, p0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    const/high16 v6, 0x42a00000    # 80.0f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    rem-float/2addr v3, v4

    iput v3, p0, Laurabuyfix/AuraViz$VizView;->spinDeg:F

    .line 1322
    :cond_78
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView;->isAudioFresh()Z

    move-result v3

    if-eqz v3, :cond_89

    iget v3, p0, Laurabuyfix/AuraViz$VizView;->chainSpin:F

    iget v5, p0, Laurabuyfix/AuraViz$VizView;->lastDt:F

    const/high16 v6, 0x42180000    # 38.0f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    rem-float/2addr v3, v4

    iput v3, p0, Laurabuyfix/AuraViz$VizView;->chainSpin:F

    .line 1323
    :cond_89
    iget v3, p0, Laurabuyfix/AuraViz$VizView;->nowSec:F

    invoke-direct {p0, v2, v3}, Laurabuyfix/AuraViz$VizView;->stepAudio(FF)V

    .line 1325
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView;->computeAllBands()V

    .line 1326
    iget-object v2, p0, Laurabuyfix/AuraViz$VizView;->bandA:Laurabuyfix/AuraViz$VizView$Band;

    invoke-direct {p0, p1, v2}, Laurabuyfix/AuraViz$VizView;->drawBand(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;)V

    .line 1327
    # getter for: Laurabuyfix/AuraViz;->sPosMode:I
    invoke-static {}, Laurabuyfix/AuraViz;->access$800()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_a2

    .line 1328
    iget-object v2, p0, Laurabuyfix/AuraViz$VizView;->bandB:Laurabuyfix/AuraViz$VizView$Band;

    invoke-direct {p0, p1, v2}, Laurabuyfix/AuraViz$VizView;->drawBand(Landroid/graphics/Canvas;Laurabuyfix/AuraViz$VizView$Band;)V

    .line 1330
    :cond_a2
    invoke-direct {p0, v0, v1}, Laurabuyfix/AuraViz$VizView;->dumpDebugThrottled(J)V

    .line 1333
    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_b5

    # invokes: Laurabuyfix/AuraViz;->isOnFast()Z
    invoke-static {}, Laurabuyfix/AuraViz;->access$5500()Z

    move-result p1

    if-eqz p1, :cond_b5

    invoke-virtual {p0}, Laurabuyfix/AuraViz$VizView;->postInvalidateOnAnimation()V
    :try_end_b4
    .catchall {:try_start_0 .. :try_end_b4} :catchall_b5

    nop

    :catchall_b5
    :cond_b5
    :goto_b5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method
