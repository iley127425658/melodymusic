.class final Laurabuyfix/MssSingBridge$HermiteResampler;
.super Ljava/lang/Object;
.source "MssSingBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MssSingBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HermiteResampler"
.end annotation


# instance fields
.field private buf:[F

.field private frac:D

.field private final prev:[[F

.field private final step:D


# direct methods
.method constructor <init>(II)V
    .locals 2

    .line 714
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [F

    .line 709
    iput-object v0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->buf:[F

    const-wide/16 v0, 0x0

    .line 710
    iput-wide v0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->frac:D

    const/4 v0, 0x3

    const/4 v1, 0x2

    .line 711
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->prev:[[F

    int-to-double v0, p1

    int-to-double p1, p2

    div-double/2addr v0, p1

    .line 715
    iput-wide v0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->step:D

    return-void
.end method

.method private at([FIII)F
    .locals 0

    if-gez p4, :cond_1

    add-int/lit8 p4, p4, 0x3

    if-gez p4, :cond_0

    const/4 p0, 0x0

    return p0

    .line 727
    :cond_0
    iget-object p0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->prev:[[F

    aget-object p0, p0, p4

    aget p0, p0, p3

    return p0

    :cond_1
    if-lt p4, p2, :cond_2

    add-int/lit8 p4, p2, -0x1

    :cond_2
    mul-int/lit8 p4, p4, 0x2

    add-int/2addr p4, p3

    .line 730
    aget p0, p1, p4

    return p0
.end method

.method private static cubic(FFFFF)F
    .locals 4

    const/high16 v0, 0x40000000    # 2.0f

    mul-float v1, p1, v0

    neg-float v2, p0

    add-float v3, v2, p2

    mul-float/2addr v3, p4

    add-float/2addr v1, v3

    mul-float/2addr p0, v0

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, p1

    sub-float/2addr p0, v0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, p2

    add-float/2addr p0, v0

    sub-float/2addr p0, p3

    mul-float/2addr p0, p4

    mul-float/2addr p0, p4

    add-float/2addr v1, p0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    add-float/2addr v2, p1

    mul-float/2addr p2, p0

    sub-float/2addr v2, p2

    add-float/2addr v2, p3

    mul-float/2addr v2, p4

    mul-float/2addr v2, p4

    mul-float/2addr v2, p4

    add-float/2addr v1, v2

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v1, p0

    return v1
.end method


# virtual methods
.method push([FI)[F
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    new-array v0, v3, [F

    return-object v0

    :cond_0
    int-to-double v4, v2

    .line 742
    iget-wide v6, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->step:D

    div-double v6, v4, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    const/4 v7, 0x2

    add-int/2addr v6, v7

    mul-int/2addr v6, v7

    .line 743
    iget-object v8, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->buf:[F

    array-length v8, v8

    if-ge v8, v6, :cond_1

    new-array v6, v6, [F

    iput-object v6, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->buf:[F

    .line 744
    :cond_1
    iget-wide v8, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->frac:D

    move v6, v3

    :goto_0
    cmpg-double v10, v8, v4

    if-gez v10, :cond_3

    double-to-int v10, v8

    int-to-double v11, v10

    sub-double v11, v8, v11

    double-to-float v11, v11

    move v12, v3

    :goto_1
    if-ge v12, v7, :cond_2

    add-int/lit8 v13, v10, -0x1

    .line 750
    invoke-direct {v0, v1, v2, v12, v13}, Laurabuyfix/MssSingBridge$HermiteResampler;->at([FIII)F

    move-result v13

    invoke-direct {v0, v1, v2, v12, v10}, Laurabuyfix/MssSingBridge$HermiteResampler;->at([FIII)F

    move-result v14

    add-int/lit8 v15, v10, 0x1

    .line 751
    invoke-direct {v0, v1, v2, v12, v15}, Laurabuyfix/MssSingBridge$HermiteResampler;->at([FIII)F

    move-result v15

    add-int/lit8 v7, v10, 0x2

    invoke-direct {v0, v1, v2, v12, v7}, Laurabuyfix/MssSingBridge$HermiteResampler;->at([FIII)F

    move-result v7

    .line 750
    invoke-static {v13, v14, v15, v7, v11}, Laurabuyfix/MssSingBridge$HermiteResampler;->cubic(FFFFF)F

    move-result v7

    .line 752
    iget-object v13, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->buf:[F

    add-int/lit8 v14, v6, 0x1

    aput v7, v13, v6

    add-int/lit8 v12, v12, 0x1

    move v6, v14

    const/4 v7, 0x2

    goto :goto_1

    .line 754
    :cond_2
    iget-wide v10, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->step:D

    add-double/2addr v8, v10

    const/4 v7, 0x2

    goto :goto_0

    :cond_3
    sub-double/2addr v8, v4

    .line 756
    iput-wide v8, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->frac:D

    move v4, v3

    :goto_2
    const/4 v5, 0x3

    if-ge v4, v5, :cond_5

    add-int/lit8 v5, v2, -0x3

    add-int/2addr v5, v4

    if-ltz v5, :cond_4

    .line 760
    iget-object v7, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->prev:[[F

    aget-object v7, v7, v4

    mul-int/lit8 v5, v5, 0x2

    aget v8, v1, v5

    aput v8, v7, v3

    const/4 v8, 0x1

    add-int/2addr v5, v8

    .line 761
    aget v5, v1, v5

    aput v5, v7, v8

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 764
    :cond_5
    iget-object v0, v0, Laurabuyfix/MssSingBridge$HermiteResampler;->buf:[F

    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    return-object v0
.end method

.method reset()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    .line 719
    iget-object v2, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->prev:[[F

    aget-object v2, v2, v1

    const/4 v3, 0x0

    aput v3, v2, v0

    const/4 v4, 0x1

    aput v3, v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 720
    iput-wide v0, p0, Laurabuyfix/MssSingBridge$HermiteResampler;->frac:D

    return-void
.end method
