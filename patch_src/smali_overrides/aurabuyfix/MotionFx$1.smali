.class Laurabuyfix/MotionFx$1;
.super Ljava/lang/Object;
.source "MotionFx.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MotionFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final endVal:D

.field private final wd:D

.field private final wn:D

.field private final zeta:D


# direct methods
.method constructor <init>()V
    .registers 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x3fec28f5c28f5c29L    # 0.88

    .line 34
    iput-wide v0, p0, Laurabuyfix/MotionFx$1;->zeta:D

    const-wide v0, 0x4033800000000000L    # 19.5

    .line 35
    iput-wide v0, p0, Laurabuyfix/MotionFx$1;->wn:D

    const-wide v2, 0x3fcce075f6fd2200L    # 0.22560000000000002

    .line 36
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v2, v0

    iput-wide v2, p0, Laurabuyfix/MotionFx$1;->wd:D

    const-wide v0, 0x3fceb851eb851eb8L    # 0.24

    .line 37
    invoke-direct {p0, v0, v1}, Laurabuyfix/MotionFx$1;->resp(D)D

    move-result-wide v0

    iput-wide v0, p0, Laurabuyfix/MotionFx$1;->endVal:D

    return-void
.end method

.method private resp(D)D
    .registers 11

    const-wide v0, -0x3fced70a3d70a3d7L    # -17.16

    mul-double/2addr v0, p1

    .line 39
    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    iget-wide v2, p0, Laurabuyfix/MotionFx$1;->wd:D

    mul-double/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    iget-wide v4, p0, Laurabuyfix/MotionFx$1;->wd:D

    const-wide v6, 0x403128f5c28f5c29L    # 17.16

    div-double/2addr v6, v4

    mul-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    mul-double/2addr v6, p1

    add-double/2addr v2, v6

    mul-double/2addr v0, v2

    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p1, v0

    return-wide p1
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 6

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    return v0

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_d

    return v0

    :cond_d
    float-to-double v0, p1

    const-wide v2, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v0, v2

    .line 44
    invoke-direct {p0, v0, v1}, Laurabuyfix/MotionFx$1;->resp(D)D

    move-result-wide v0

    iget-wide v2, p0, Laurabuyfix/MotionFx$1;->endVal:D

    div-double/2addr v0, v2

    double-to-float p1, v0

    return p1
.end method
