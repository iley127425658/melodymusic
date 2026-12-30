.class public final Laurabuyfix/AudioViz$WaveView;
.super Landroid/view/View;
.source "AudioViz.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AudioViz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WaveView"
.end annotation


# instance fields
.field private bandsInit:Z

.field private final density:F

.field private lastFrameMs:J

.field private final mBands:[F

.field private mColA:I

.field private mColB:I

.field private final out2A:[F

.field private final out2B:[F

.field private final paintA:Landroid/graphics/Paint;

.field private final paintB:Landroid/graphics/Paint;

.field private final paintCore:Landroid/graphics/Paint;

.field private final paintGlow:Landroid/graphics/Paint;

.field private final paintGlow2:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private smoothAmp:F

.field private final xs:[F

.field private final xsB:[F

.field private final xsC:[F

.field private final ys:[F

.field private final ysB:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 824
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 802
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    .line 803
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/AudioViz$WaveView;->paintGlow2:Landroid/graphics/Paint;

    .line 804
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/AudioViz$WaveView;->paintCore:Landroid/graphics/Paint;

    .line 805
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    .line 806
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Laurabuyfix/AudioViz$WaveView;->paintB:Landroid/graphics/Paint;

    .line 807
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    const/16 v0, 0x24

    new-array v5, v0, [F

    .line 809
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    new-array v5, v0, [F

    .line 810
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    new-array v5, v0, [F

    .line 811
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->xsB:[F

    new-array v5, v0, [F

    .line 812
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    new-array v5, v0, [F

    .line 813
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->out2A:[F

    new-array v5, v0, [F

    .line 814
    iput-object v5, p0, Laurabuyfix/AudioViz$WaveView;->out2B:[F

    new-array v0, v0, [F

    .line 815
    iput-object v0, p0, Laurabuyfix/AudioViz$WaveView;->xsC:[F

    const/16 v0, 0xa

    new-array v0, v0, [F

    .line 816
    iput-object v0, p0, Laurabuyfix/AudioViz$WaveView;->mBands:[F

    const/4 v0, 0x0

    .line 817
    iput-boolean v0, p0, Laurabuyfix/AudioViz$WaveView;->bandsInit:Z

    const-wide/16 v5, 0x0

    .line 818
    iput-wide v5, p0, Laurabuyfix/AudioViz$WaveView;->lastFrameMs:J

    const v5, 0x3f59999a    # 0.85f

    .line 819
    iput v5, p0, Laurabuyfix/AudioViz$WaveView;->smoothAmp:F

    .line 820
    invoke-static {}, Laurabuyfix/AudioViz;->access$2400()I

    move-result v5

    iput v5, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    .line 821
    invoke-static {}, Laurabuyfix/AudioViz;->access$2500()I

    move-result v5

    iput v5, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    .line 825
    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    iput v5, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    .line 826
    invoke-virtual {p0, v0}, Laurabuyfix/AudioViz$WaveView;->setClickable(Z)V

    .line 827
    invoke-virtual {p0, v0}, Laurabuyfix/AudioViz$WaveView;->setFocusable(Z)V

    .line 828
    invoke-virtual {p0, v0}, Laurabuyfix/AudioViz$WaveView;->setFocusableInTouchMode(Z)V

    .line 829
    invoke-virtual {p0, v0}, Laurabuyfix/AudioViz$WaveView;->setBackgroundColor(I)V

    const/4 v5, 0x2

    .line 830
    invoke-virtual {p0, v5}, Laurabuyfix/AudioViz$WaveView;->setImportantForAccessibility(I)V

    .line 832
    filled-new-array {p1, v1, v2, v3, v4}, [Landroid/graphics/Paint;

    move-result-object p0

    :goto_0
    const/4 p1, 0x5

    if-ge v0, p1, :cond_0

    aget-object p1, p0, v0

    .line 833
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 834
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 835
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private buildPath([F[FI)V
    .locals 7

    .line 991
    iget-object v0, p0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 992
    iget-object v0, p0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    const/4 v1, 0x0

    aget v2, p1, v1

    aget v3, p2, v1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    :goto_0
    add-int/lit8 v0, p3, -0x1

    if-ge v1, v0, :cond_0

    .line 994
    aget v0, p1, v1

    .line 995
    aget v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    .line 996
    aget v3, p1, v1

    .line 997
    aget v4, p2, v1

    .line 998
    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    add-float/2addr v3, v0

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v3, v6

    add-float/2addr v4, v2

    mul-float/2addr v4, v6

    invoke-virtual {v5, v0, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto :goto_0

    .line 1000
    :cond_0
    iget-object p0, p0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    aget p1, p1, v0

    aget p2, p2, v0

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private static clampF(FFF)F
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

.method private drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V
    .locals 14

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v10, p5

    move/from16 v11, p6

    .line 1004
    array-length v4, v2

    .line 1005
    invoke-direct {p0, v2, v3, v4}, Laurabuyfix/AudioViz$WaveView;->buildPath([F[FI)V

    const/4 v2, 0x0

    .line 1006
    aget v2, v3, v2

    const/4 v12, 0x1

    move v5, v2

    move v6, v12

    :goto_0
    if-ge v6, v4, :cond_2

    .line 1008
    aget v7, v3, v6

    cmpg-float v8, v7, v5

    if-gez v8, :cond_0

    move v5, v7

    :cond_0
    cmpl-float v8, v7, v2

    if-lez v8, :cond_1

    move v2, v7

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    sub-float v3, v2, v5

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_3

    add-float/2addr v4, v5

    move v6, v4

    goto :goto_1

    :cond_3
    move v6, v2

    :goto_1
    const v2, 0x3f0ccccd    # 0.55f

    .line 1012
    invoke-static {v10, v11, v2}, Laurabuyfix/AudioViz;->access$3100(IIF)I

    move-result v8

    .line 1013
    new-instance v13, Landroid/graphics/LinearGradient;

    iget v2, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float v4, v2, v3

    move/from16 v7, p2

    int-to-float v7, v7

    mul-float/2addr v2, v3

    sub-float/2addr v7, v2

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v13

    move v3, v4

    move v4, v5

    move v5, v7

    move/from16 v7, p5

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 1014
    invoke-static {}, Laurabuyfix/AudioViz;->access$1500()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4

    .line 1017
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1018
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1019
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const/16 v3, 0xee

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1020
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const v3, 0x4059999a    # 3.4f

    iget v4, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1021
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v0, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_4
    const/4 v3, 0x0

    if-ne v2, v12, :cond_5

    .line 1023
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1024
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    const/high16 v4, 0x41900000    # 18.0f

    iget v5, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1025
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    const/16 v4, 0x1a

    invoke-static {v10, v4}, Laurabuyfix/AudioViz;->access$3200(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1026
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1028
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow2:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1029
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow2:Landroid/graphics/Paint;

    const/high16 v4, 0x41100000    # 9.0f

    iget v5, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1030
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow2:Landroid/graphics/Paint;

    const/16 v4, 0x42

    invoke-static {v11, v4}, Laurabuyfix/AudioViz;->access$3200(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1031
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow2:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1033
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1034
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1035
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const/16 v4, 0xfa

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1036
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const/high16 v4, 0x40800000    # 4.0f

    iget v5, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1037
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v4, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1039
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintCore:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1040
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintCore:Landroid/graphics/Paint;

    const v3, 0x3fa66666    # 1.3f

    iget v4, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1041
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintCore:Landroid/graphics/Paint;

    const/4 v3, -0x1

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v10, v3, v4}, Laurabuyfix/AudioViz;->access$3100(IIF)I

    move-result v3

    const/16 v4, 0xd2

    invoke-static {v3, v4}, Laurabuyfix/AudioViz;->access$3200(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1042
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v0, v0, Laurabuyfix/AudioViz$WaveView;->paintCore:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2

    .line 1044
    :cond_5
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1045
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    const/high16 v3, 0x41300000    # 11.0f

    iget v4, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1046
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    const/16 v3, 0x2a

    invoke-static {v10, v3}, Laurabuyfix/AudioViz;->access$3200(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1047
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Laurabuyfix/AudioViz$WaveView;->paintGlow:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1049
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1050
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1051
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const/16 v3, 0xe6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1052
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    const v3, 0x408ccccd    # 4.4f

    iget v4, v0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1053
    iget-object v2, v0, Laurabuyfix/AudioViz$WaveView;->path:Landroid/graphics/Path;

    iget-object v0, v0, Laurabuyfix/AudioViz$WaveView;->paintA:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_2
    return-void
.end method

.method private fillBand(FFFF[F[F)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    .line 952
    invoke-static {}, Laurabuyfix/AudioViz;->access$1900()I

    move-result v2

    .line 953
    array-length v3, v1

    .line 954
    invoke-static {}, Laurabuyfix/AudioViz;->access$2200()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v5

    const v6, 0x3f47ae14    # 0.78f

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v4, v4, p2

    iget v6, v0, Laurabuyfix/AudioViz$WaveView;->smoothAmp:F

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v6, v7

    const v8, 0x3ee66666    # 0.45f

    add-float/2addr v6, v8

    mul-float/2addr v4, v6

    sub-float v6, p1, p2

    add-float v8, p1, p2

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v3, :cond_2

    int-to-float v10, v9

    add-int/lit8 v11, v3, -0x1

    int-to-float v11, v11

    div-float/2addr v10, v11

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v11, v10

    const/high16 v12, 0x41100000    # 9.0f

    mul-float/2addr v11, v12

    add-float v12, v11, v7

    .line 960
    invoke-direct {v0, v11}, Laurabuyfix/AudioViz$WaveView;->sampleBand(F)F

    move-result v11

    .line 961
    invoke-direct {v0, v12}, Laurabuyfix/AudioViz$WaveView;->sampleBand(F)F

    move-result v12

    const v13, 0x40966666    # 4.7f

    mul-float/2addr v13, v10

    const v14, 0x3faccccd    # 1.35f

    mul-float v14, v14, p3

    sub-float/2addr v13, v14

    add-float v13, v13, p4

    float-to-double v13, v13

    .line 962
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    const v14, 0x408ccccd    # 4.4f

    mul-float/2addr v10, v14

    const v14, 0x3f933333    # 1.15f

    mul-float v14, v14, p3

    sub-float/2addr v10, v14

    const v14, 0x3fd33333    # 1.65f

    add-float/2addr v10, v14

    add-float v10, v10, p4

    float-to-double v14, v10

    .line 963
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v10, v14

    const v14, 0x3e4ccccd    # 0.2f

    const/4 v15, 0x1

    const/high16 v16, 0x40000000    # 2.0f

    const v17, 0x3ea8f5c3    # 0.33f

    const/high16 v18, 0x3f000000    # 0.5f

    if-ne v2, v15, :cond_0

    add-float/2addr v11, v12

    mul-float v11, v11, v18

    sub-float v11, v11, v17

    mul-float v11, v11, v16

    mul-float/2addr v11, v7

    add-float/2addr v13, v10

    const/high16 v10, 0x3e800000    # 0.25f

    mul-float/2addr v13, v10

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v13, v10

    add-float/2addr v11, v13

    mul-float/2addr v11, v4

    mul-float v10, p2, v14

    add-float/2addr v11, v10

    const v10, 0x3dcccccd    # 0.1f

    mul-float v10, v10, p2

    const v12, 0x3f6b851f    # 0.92f

    mul-float v12, v12, p2

    .line 969
    invoke-static {v11, v10, v12}, Laurabuyfix/AudioViz$WaveView;->clampF(FFF)F

    move-result v10

    sub-float v11, p1, v10

    .line 970
    aput v11, v1, v9

    add-float v10, p1, v10

    .line 971
    aput v10, p6, v9

    move v15, v6

    move v6, v5

    goto :goto_1

    :cond_0
    const/4 v15, 0x2

    if-ne v2, v15, :cond_1

    const v14, 0x3f59999a    # 0.85f

    mul-float v15, p3, v14

    add-float v15, v15, p4

    move/from16 v19, v6

    float-to-double v5, v15

    .line 974
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, p2

    const v6, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v6

    sub-float v11, v11, v17

    mul-float v11, v11, v16

    mul-float v11, v11, v18

    mul-float/2addr v11, v4

    mul-float/2addr v13, v4

    mul-float/2addr v13, v7

    add-float/2addr v11, v13

    sub-float v12, v12, v17

    mul-float v12, v12, v16

    mul-float v12, v12, v18

    mul-float/2addr v12, v4

    mul-float/2addr v10, v4

    mul-float/2addr v10, v7

    add-float/2addr v12, v10

    sub-float v6, p1, v5

    mul-float/2addr v11, v14

    add-float/2addr v6, v11

    move/from16 v15, v19

    .line 977
    invoke-static {v6, v15, v8}, Laurabuyfix/AudioViz$WaveView;->clampF(FFF)F

    move-result v6

    aput v6, v1, v9

    add-float v5, p1, v5

    mul-float/2addr v12, v14

    add-float/2addr v5, v12

    .line 978
    invoke-static {v5, v15, v8}, Laurabuyfix/AudioViz$WaveView;->clampF(FFF)F

    move-result v5

    aput v5, p6, v9

    const v6, 0x3f1eb852    # 0.62f

    goto :goto_1

    :cond_1
    move v15, v6

    mul-float v5, p2, v14

    sub-float v11, v11, v17

    mul-float v11, v11, v16

    mul-float v11, v11, v18

    mul-float/2addr v11, v4

    mul-float/2addr v13, v4

    const v6, 0x3f1eb852    # 0.62f

    mul-float/2addr v13, v6

    add-float/2addr v11, v13

    sub-float v12, v12, v17

    mul-float v12, v12, v16

    mul-float v12, v12, v18

    mul-float/2addr v12, v4

    mul-float/2addr v10, v4

    mul-float/2addr v10, v6

    add-float/2addr v12, v10

    sub-float v10, p1, v5

    add-float/2addr v10, v11

    .line 984
    invoke-static {v10, v15, v8}, Laurabuyfix/AudioViz$WaveView;->clampF(FFF)F

    move-result v10

    aput v10, v1, v9

    add-float v5, p1, v5

    add-float/2addr v5, v12

    .line 985
    invoke-static {v5, v15, v8}, Laurabuyfix/AudioViz$WaveView;->clampF(FFF)F

    move-result v5

    aput v5, p6, v9

    :goto_1
    add-int/lit8 v9, v9, 0x1

    move v5, v6

    move v6, v15

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private sampleBand(F)F
    .locals 6

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    move p1, v0

    :cond_0
    const/high16 v0, 0x41100000    # 9.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    move p1, v0

    :cond_1
    float-to-int v0, p1

    const/16 v1, 0x9

    if-ge v0, v1, :cond_2

    add-int/lit8 v1, v0, 0x1

    :cond_2
    int-to-float v2, v0

    sub-float/2addr p1, v2

    float-to-double v2, p1

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    .line 857
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p1, v2, p1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr p1, v3

    .line 858
    iget-object p0, p0, Laurabuyfix/AudioViz$WaveView;->mBands:[F

    aget v0, p0, v0

    sub-float/2addr v2, p1

    mul-float/2addr v0, v2

    aget p0, p0, v1

    mul-float/2addr p0, p1

    add-float/2addr v0, p0

    return v0
.end method

.method private updateBands(IFZ)V
    .locals 9

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 862
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 863
    invoke-static {}, Laurabuyfix/AudioViz;->access$2600()[F

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_4

    mul-int/lit8 v3, v2, 0xb

    add-int/lit8 v3, v3, 0xc

    add-int/lit8 v4, v3, -0xb

    const/4 v5, 0x0

    move v6, v1

    :goto_1
    add-int/lit8 v7, v3, 0xb

    if-gt v4, v7, :cond_0

    .line 870
    :try_start_0
    invoke-static {}, Laurabuyfix/AudioViz;->access$2600()[F

    move-result-object v7

    sub-int v8, p1, v4

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    add-float/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v4, v4, 0x2

    goto :goto_1

    :cond_0
    if-lez v6, :cond_1

    int-to-float v3, v6

    div-float/2addr v5, v3

    goto :goto_2

    :cond_1
    const v5, 0x3e99999a    # 0.3f

    :goto_2
    if-eqz p3, :cond_2

    goto :goto_3

    :cond_2
    const v3, 0x3e8f5c29    # 0.28f

    .line 874
    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 875
    :goto_3
    iget-boolean v3, p0, Laurabuyfix/AudioViz$WaveView;->bandsInit:Z

    if-nez v3, :cond_3

    iget-object v3, p0, Laurabuyfix/AudioViz$WaveView;->mBands:[F

    aput v5, v3, v2

    goto :goto_4

    .line 876
    :cond_3
    iget-object v3, p0, Laurabuyfix/AudioViz$WaveView;->mBands:[F

    aget v4, v3, v2

    sub-float/2addr v5, v4

    mul-float/2addr v5, p2

    add-float/2addr v4, v5

    aput v4, v3, v2

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 878
    :cond_4
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    .line 879
    iput-boolean p1, p0, Laurabuyfix/AudioViz$WaveView;->bandsInit:Z

    return-void

    :catchall_0
    move-exception p0

    .line 878
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 884
    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 885
    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->getWidth()I

    move-result v8

    .line 886
    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->getHeight()I

    move-result v1

    if-lez v8, :cond_7

    if-lez v1, :cond_7

    .line 887
    invoke-static {}, Laurabuyfix/AudioViz;->isOnFast()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 889
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 890
    iget-wide v4, p0, Laurabuyfix/AudioViz$WaveView;->lastFrameMs:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :cond_1

    const v4, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_1
    sub-long v4, v2, v4

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    const v5, 0x3d4ccccd    # 0.05f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 891
    :goto_0
    iput-wide v2, p0, Laurabuyfix/AudioViz$WaveView;->lastFrameMs:J

    .line 893
    invoke-static {}, Laurabuyfix/AudioViz;->access$2700()V

    const/high16 v5, 0x40600000    # 3.5f

    mul-float/2addr v5, v4

    const/high16 v6, 0x3f800000    # 1.0f

    .line 894
    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 895
    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    invoke-static {}, Laurabuyfix/AudioViz;->access$2400()I

    move-result v9

    invoke-static {v7, v9, v5}, Laurabuyfix/AudioViz;->access$2800(IIF)I

    move-result v7

    iput v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    .line 896
    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    invoke-static {}, Laurabuyfix/AudioViz;->access$2500()I

    move-result v9

    invoke-static {v7, v9, v5}, Laurabuyfix/AudioViz;->access$2800(IIF)I

    move-result v5

    iput v5, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    .line 899
    invoke-static {}, Laurabuyfix/AudioViz;->access$2600()[F

    move-result-object v5

    monitor-enter v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Laurabuyfix/AudioViz;->access$2900()I

    move-result v7

    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 900
    :try_start_2
    invoke-static {}, Laurabuyfix/AudioViz;->access$3000()J

    move-result-wide v9

    sub-long v9, v2, v9

    const-wide/16 v11, 0x140

    cmp-long v5, v9, v11

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-gez v5, :cond_2

    move v5, v10

    goto :goto_1

    :cond_2
    move v5, v9

    :goto_1
    if-eqz v5, :cond_3

    move v11, v6

    goto :goto_2

    :cond_3
    const v11, 0x3e3851ec    # 0.18f

    .line 902
    :goto_2
    iget v12, p0, Laurabuyfix/AudioViz$WaveView;->smoothAmp:F

    sub-float/2addr v11, v12

    const/high16 v13, 0x40400000    # 3.0f

    mul-float/2addr v13, v4

    invoke-static {v6, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    mul-float/2addr v11, v13

    add-float/2addr v12, v11

    iput v12, p0, Laurabuyfix/AudioViz$WaveView;->smoothAmp:F

    .line 903
    invoke-direct {p0, v7, v4, v5}, Laurabuyfix/AudioViz$WaveView;->updateBands(IFZ)V

    .line 905
    iget v4, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float/2addr v4, v5

    int-to-float v5, v8

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v4

    sub-float/2addr v5, v7

    .line 906
    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 907
    :goto_3
    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    array-length v7, v6

    if-ge v9, v7, :cond_4

    int-to-float v7, v9

    .line 908
    array-length v11, v6

    sub-int/2addr v11, v10

    int-to-float v11, v11

    div-float/2addr v7, v11

    mul-float/2addr v7, v5

    add-float/2addr v7, v4

    .line 909
    aput v7, v6, v9

    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->xsB:[F

    aput v7, v6, v9

    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->xsC:[F

    aput v7, v6, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_4
    long-to-float v2, v2

    const v3, 0x3a83126f    # 0.001f

    mul-float v9, v2, v3

    .line 913
    invoke-static {}, Laurabuyfix/AudioViz;->access$1000()I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x41f80000    # 31.0f

    const/high16 v5, 0x42f00000    # 120.0f

    if-ne v2, v10, :cond_5

    int-to-float v1, v1

    .line 916
    iget v2, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v5, v2

    sub-float v5, v1, v5

    mul-float/2addr v4, v2

    sub-float v10, v1, v4

    mul-float/2addr v3, v2

    const/4 v6, 0x0

    .line 918
    iget-object v7, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget-object v11, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    move-object v1, p0

    move v2, v5

    move v4, v9

    move v5, v6

    move-object v6, v7

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->fillBand(FFFF[F[F)V

    .line 919
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 920
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 921
    iget v1, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    const/high16 v2, 0x41480000    # 12.5f

    mul-float v3, v1, v2

    const v5, 0x3fd9999a    # 1.7f

    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->out2A:[F

    iget-object v7, p0, Laurabuyfix/AudioViz$WaveView;->out2B:[F

    move-object v1, p0

    move v2, v10

    move v4, v9

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->fillBand(FFFF[F[F)V

    .line 922
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xsC:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->out2A:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 923
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xsC:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->out2B:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    goto/16 :goto_4

    :cond_5
    const/4 v6, 0x2

    if-ne v2, v6, :cond_6

    int-to-float v1, v1

    .line 926
    iget v2, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v4, v2

    sub-float v3, v1, v4

    const/high16 v1, 0x41500000    # 13.0f

    mul-float v4, v2, v1

    const/4 v5, 0x0

    .line 927
    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget-object v7, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    move-object v1, p0

    move v2, v3

    move v3, v4

    move v4, v9

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->fillBand(FFFF[F[F)V

    .line 928
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 929
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    goto :goto_4

    :cond_6
    int-to-float v1, v1

    .line 932
    iget v2, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v5, v2

    sub-float v4, v1, v5

    mul-float/2addr v3, v2

    const/4 v5, 0x0

    .line 933
    iget-object v6, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget-object v7, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    move-object v1, p0

    move v2, v4

    move v4, v9

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->fillBand(FFFF[F[F)V

    .line 934
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ys:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 935
    iget-object v4, p0, Laurabuyfix/AudioViz$WaveView;->xs:[F

    iget-object v5, p0, Laurabuyfix/AudioViz$WaveView;->ysB:[F

    iget v6, p0, Laurabuyfix/AudioViz$WaveView;->mColB:I

    iget v7, p0, Laurabuyfix/AudioViz$WaveView;->mColA:I

    move-object v1, p0

    move-object v2, p1

    move v3, v8

    invoke-direct/range {v1 .. v7}, Laurabuyfix/AudioViz$WaveView;->drawStyledCurve(Landroid/graphics/Canvas;I[F[FII)V

    .line 938
    :goto_4
    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->postInvalidateOnAnimation()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_0
    move-exception v0

    .line 899
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_7
    :goto_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 844
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_0

    .line 845
    invoke-virtual {p0}, Laurabuyfix/AudioViz$WaveView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_0
    const/high16 p2, 0x43e60000    # 460.0f

    .line 846
    iget v0, p0, Laurabuyfix/AudioViz$WaveView;->density:F

    mul-float/2addr v0, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr v0, p2

    float-to-int p2, v0

    .line 847
    invoke-virtual {p0, p1, p2}, Laurabuyfix/AudioViz$WaveView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
