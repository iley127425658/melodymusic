.class public final Laurabuyfix/DspOptim;
.super Ljava/lang/Object;
.source "DspOptim.java"


# instance fields
.field public final crossPole:D

.field public final crossfeed:D

.field public final halfWidth:D

.field public final hasCrossfeed:Z

.field public final hasSaturation:Z

.field public final hasWidth:Z

.field public final invOnePlusCrossfeed:D

.field public final oneMinusCrossPole:D

.field public final satDriveOverSafety:D

.field public final satDry:D

.field public final satWetScale:D


# direct methods
.method public constructor <init>(DDDDI)V
    .locals 16

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    .line 11
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v3, 0x0

    cmpl-double v5, p1, v3

    if-lez v5, :cond_0

    move-wide/from16 v5, p1

    goto :goto_0

    :cond_0
    move-wide v5, v3

    :goto_0
    cmpl-double v7, v5, v3

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-lez v7, :cond_1

    move v7, v8

    goto :goto_1

    :cond_1
    move v7, v9

    .line 13
    :goto_1
    iput-boolean v7, v0, Laurabuyfix/DspOptim;->hasSaturation:Z

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    mul-double/2addr v10, v5

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    add-double/2addr v10, v12

    sub-double v14, v12, v5

    .line 15
    iput-wide v14, v0, Laurabuyfix/DspOptim;->satDry:D

    mul-double v5, v5, p7

    div-double/2addr v5, v10

    .line 16
    iput-wide v5, v0, Laurabuyfix/DspOptim;->satWetScale:D

    div-double v10, v10, p7

    .line 17
    iput-wide v10, v0, Laurabuyfix/DspOptim;->satDriveOverSafety:D

    const-wide v5, -0x3f4ed1c53165652dL    # -4398.22971502571

    move/from16 v7, p9

    int-to-double v10, v7

    div-double/2addr v5, v10

    .line 18
    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    iput-wide v5, v0, Laurabuyfix/DspOptim;->crossPole:D

    sub-double v5, v12, v5

    .line 19
    iput-wide v5, v0, Laurabuyfix/DspOptim;->oneMinusCrossPole:D

    .line 20
    iput-wide v1, v0, Laurabuyfix/DspOptim;->crossfeed:D

    cmpl-double v3, v1, v3

    if-lez v3, :cond_2

    move v3, v8

    goto :goto_2

    :cond_2
    move v3, v9

    .line 21
    :goto_2
    iput-boolean v3, v0, Laurabuyfix/DspOptim;->hasCrossfeed:Z

    add-double/2addr v1, v12

    div-double v1, v12, v1

    .line 22
    iput-wide v1, v0, Laurabuyfix/DspOptim;->invOnePlusCrossfeed:D

    sub-double v1, p5, v12

    .line 23
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    const-wide v3, 0x3e112e0be826d695L    # 1.0E-9

    cmpl-double v1, v1, v3

    if-lez v1, :cond_3

    goto :goto_3

    :cond_3
    move v8, v9

    :goto_3
    iput-boolean v8, v0, Laurabuyfix/DspOptim;->hasWidth:Z

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    mul-double v1, v1, p5

    .line 24
    iput-wide v1, v0, Laurabuyfix/DspOptim;->halfWidth:D

    return-void
.end method


# virtual methods
.method public saturate(D)D
    .locals 6

    .line 28
    iget-boolean v0, p0, Laurabuyfix/DspOptim;->hasSaturation:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Laurabuyfix/DspOptim;->satDry:D

    mul-double/2addr v0, p1

    iget-wide v2, p0, Laurabuyfix/DspOptim;->satWetScale:D

    iget-wide v4, p0, Laurabuyfix/DspOptim;->satDriveOverSafety:D

    mul-double/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Math;->tanh(D)D

    move-result-wide p1

    mul-double/2addr v2, p1

    add-double p1, v0, v2

    :cond_0
    return-wide p1
.end method
