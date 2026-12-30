.class public final Laurabuyfix/SourcePill;
.super Ljava/lang/Object;
.source "SourcePill.java"


# static fields
.field private static final GRADIENTS:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 11
    const/4 v0, 0x3

    new-array v0, v0, [[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    sput-object v0, Laurabuyfix/SourcePill;->GRADIENTS:[[I

    return-void

    :array_0
    .array-data 4
        -0x907e
        -0x4c43
    .end array-data

    :array_1
    .array-data 4
        -0xc02968
        -0x5c0f32
    .end array-data

    :array_2
    .array-data 4
        -0xaa4f01
        -0x4c2301
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blend(IIF)I
    .locals 5

    .line 18
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 19
    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    .line 20
    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 21
    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 22
    int-to-float v2, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 23
    shl-int/lit8 p1, v0, 0x10

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    shl-int/lit8 p2, v1, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method public static colorsJ(F)[J
    .locals 11

    .line 27
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    cmpg-float v0, p0, v1

    if-gez v0, :cond_1

    :cond_0
    move p0, v1

    .line 28
    :cond_1
    const/high16 v0, 0x40000000    # 2.0f

    cmpl-float v2, p0, v0

    if-lez v2, :cond_2

    move p0, v0

    .line 29
    :cond_2
    float-to-double v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 30
    const/4 v3, 0x0

    if-gez v2, :cond_3

    move v2, v3

    .line 31
    :cond_3
    sget-object v4, Laurabuyfix/SourcePill;->GRADIENTS:[[I

    array-length v5, v4

    const/4 v6, 0x2

    sub-int/2addr v5, v6

    if-le v2, v5, :cond_4

    array-length v2, v4

    sub-int/2addr v2, v6

    .line 32
    :cond_4
    int-to-float v5, v2

    sub-float/2addr p0, v5

    .line 33
    cmpg-float v5, p0, v1

    if-gez v5, :cond_5

    goto :goto_0

    :cond_5
    move v1, p0

    .line 34
    :goto_0
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v5, v1, p0

    if-lez v5, :cond_6

    move v1, p0

    .line 35
    :cond_6
    mul-float p0, v1, v1

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    sub-float/2addr v5, v1

    mul-float/2addr p0, v5

    .line 36
    aget-object v0, v4, v2

    aget v0, v0, v3

    add-int/lit8 v1, v2, 0x1

    aget-object v5, v4, v1

    aget v5, v5, v3

    invoke-static {v0, v5, p0}, Laurabuyfix/SourcePill;->blend(IIF)I

    move-result v0

    .line 37
    aget-object v2, v4, v2

    const/4 v5, 0x1

    aget v2, v2, v5

    aget-object v1, v4, v1

    aget v1, v1, v5

    invoke-static {v2, v1, p0}, Laurabuyfix/SourcePill;->blend(IIF)I

    move-result p0

    .line 38
    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    .line 39
    int-to-long v7, p0

    shl-long/2addr v7, v2

    .line 40
    const-wide v9, -0x100000000L

    and-long/2addr v9, v7

    .line 41
    const/4 p0, 0x3

    new-array p0, p0, [J

    aput-wide v0, p0, v3

    aput-wide v7, p0, v5

    aput-wide v9, p0, v6

    return-object p0
.end method
