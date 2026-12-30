.class public final Laurabuyfix/MixEnergy;
.super Ljava/lang/Object;
.source "MixEnergy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static factor(DDDDDD)D
    .locals 0

    mul-double/2addr p0, p0

    mul-double/2addr p2, p2

    add-double/2addr p0, p2

    mul-double/2addr p4, p4

    add-double/2addr p0, p4

    mul-double/2addr p6, p6

    add-double/2addr p0, p6

    mul-double/2addr p8, p8

    add-double/2addr p0, p8

    mul-double/2addr p10, p10

    add-double/2addr p0, p10

    const-wide/high16 p2, 0x4008000000000000L    # 3.0

    div-double/2addr p0, p2

    const-wide p2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double p2, p0, p2

    const-wide/high16 p3, 0x3ff0000000000000L    # 1.0

    if-gtz p2, :cond_0

    return-wide p3

    .line 15
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    div-double/2addr p3, p0

    const-wide p0, 0x3feb333333333333L    # 0.85

    cmpg-double p2, p3, p0

    if-gez p2, :cond_1

    return-wide p0

    :cond_1
    const-wide p0, 0x3ff6666666666666L    # 1.4

    cmpl-double p2, p3, p0

    if-lez p2, :cond_2

    return-wide p0

    :catchall_0
    :cond_2
    return-wide p3
.end method
