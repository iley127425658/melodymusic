.class public final Laurabuyfix/ProgressPolish;
.super Ljava/lang/Object;
.source "ProgressPolish.java"


# static fields
.field private static mIq6Get:Ljava/lang/reflect/Method; = null

.field private static sDisplay:F = 0.0f

.field private static sHoldPos:F = 0.0f

.field private static sInit:Z = false

.field private static sPrevTarget:F = 0.0f

.field private static sReleaseFrom:F = 0.0f

.field private static sReleaseStartMs:J = -0x1L

.field private static sReleaseTarget:F = 0.0f

.field private static final sTimes:[J

.field private static sTrackDisplay:F = 0.0f

.field private static sTrackFrom:F = 0.0f

.field private static sTrackTransStart:J = -0x1L

.field private static sVIdx:I = 0x0

.field private static final sVals:[F

.field private static sWasDragging:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x20

    .line 15
    new-array v1, v0, [J

    sput-object v1, Laurabuyfix/ProgressPolish;->sTimes:[J

    .line 16
    new-array v0, v0, [F

    sput-object v0, Laurabuyfix/ProgressPolish;->sVals:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp01(F)F
    .registers 3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private static easeOut(F)F
    .registers 3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 67
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sub-float p0, v0, p0

    mul-float/2addr p0, p0

    sub-float/2addr v0, p0

    return v0
.end method

.method private static init()V
    .registers 3

    .line 36
    :try_start_0
    const-string v0, "iq6"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getValue"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ProgressPolish;->mIq6Get:Ljava/lang/reflect/Method;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_f

    :catchall_f
    const/4 v0, 0x1

    .line 39
    sput-boolean v0, Laurabuyfix/ProgressPolish;->sInit:Z

    return-void
.end method

.method private static isDragging(Ljava/lang/Object;)Z
    .registers 3

    .line 44
    :try_start_0
    sget-object v0, Laurabuyfix/ProgressPolish;->mIq6Get:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_10

    const/4 v1, 0x0

    .line 45
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 46
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return p0

    :catchall_10
    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static resolveProgress(FLjava/lang/Object;)F
    .registers 21

    .line 72
    sget-boolean v0, Laurabuyfix/ProgressPolish;->sInit:Z

    if-nez v0, :cond_7

    invoke-static {}, Laurabuyfix/ProgressPolish;->init()V

    .line 73
    :cond_7
    invoke-static/range {p0 .. p0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    .line 74
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 75
    invoke-static/range {p1 .. p1}, Laurabuyfix/ProgressPolish;->isDragging(Ljava/lang/Object;)Z

    move-result v3

    .line 78
    sget-object v4, Laurabuyfix/ProgressPolish;->sTimes:[J

    sget v5, Laurabuyfix/ProgressPolish;->sVIdx:I

    aput-wide v1, v4, v5

    .line 79
    sget-object v6, Laurabuyfix/ProgressPolish;->sVals:[F

    aput v0, v6, v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 80
    array-length v4, v4

    rem-int/2addr v5, v4

    sput v5, Laurabuyfix/ProgressPolish;->sVIdx:I

    const v4, 0x3ca3d70a    # 0.02f

    const-wide/16 v7, 0x0

    if-nez v3, :cond_48

    .line 83
    sget-wide v9, Laurabuyfix/ProgressPolish;->sTrackTransStart:J

    cmp-long v5, v9, v7

    if-gez v5, :cond_48

    cmpg-float v5, v0, v4

    if-gez v5, :cond_48

    sget v5, Laurabuyfix/ProgressPolish;->sPrevTarget:F

    const/high16 v9, 0x3f000000    # 0.5f

    cmpl-float v5, v5, v9

    if-lez v5, :cond_48

    sget-wide v9, Laurabuyfix/ProgressPolish;->sReleaseStartMs:J

    cmp-long v5, v9, v7

    if-gez v5, :cond_48

    .line 84
    sput-wide v1, Laurabuyfix/ProgressPolish;->sTrackTransStart:J

    .line 85
    sget v5, Laurabuyfix/ProgressPolish;->sDisplay:F

    sput v5, Laurabuyfix/ProgressPolish;->sTrackFrom:F

    .line 87
    :cond_48
    sput v0, Laurabuyfix/ProgressPolish;->sPrevTarget:F

    .line 90
    sget-wide v9, Laurabuyfix/ProgressPolish;->sTrackTransStart:J

    cmp-long v5, v9, v7

    const-wide/16 v11, -0x1

    if-ltz v5, :cond_95

    if-eqz v3, :cond_5b

    .line 92
    sput-wide v11, Laurabuyfix/ProgressPolish;->sTrackTransStart:J

    .line 93
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 94
    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    goto :goto_95

    :cond_5b
    sub-long/2addr v1, v9

    const-wide/16 v3, 0x78

    cmp-long v5, v1, v3

    if-gtz v5, :cond_77

    .line 98
    sget v0, Laurabuyfix/ProgressPolish;->sTrackFrom:F

    long-to-float v1, v1

    const/high16 v2, 0x42f00000    # 120.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Laurabuyfix/ProgressPolish;->easeOut(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    sput v0, Laurabuyfix/ProgressPolish;->sTrackDisplay:F

    .line 99
    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0

    :cond_77
    const-wide/16 v5, 0x168

    cmp-long v5, v1, v5

    if-gtz v5, :cond_8e

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x43700000    # 240.0f

    div-float/2addr v1, v2

    .line 101
    invoke-static {v1}, Laurabuyfix/ProgressPolish;->easeOut(F)F

    move-result v1

    mul-float/2addr v0, v1

    sput v0, Laurabuyfix/ProgressPolish;->sTrackDisplay:F

    .line 102
    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0

    .line 104
    :cond_8e
    sput-wide v11, Laurabuyfix/ProgressPolish;->sTrackTransStart:J

    .line 105
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 106
    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    return v0

    :cond_95
    :goto_95
    const/4 v5, 0x0

    const/4 v9, -0x1

    const-wide v13, 0x7fffffffffffffffL

    move v10, v5

    .line 116
    :goto_9d
    sget-object v15, Laurabuyfix/ProgressPolish;->sTimes:[J

    array-length v4, v15

    if-ge v10, v4, :cond_c6

    .line 117
    sget v4, Laurabuyfix/ProgressPolish;->sVIdx:I

    sub-int/2addr v4, v6

    sub-int/2addr v4, v10

    add-int/lit8 v4, v4, 0x20

    rem-int/lit8 v4, v4, 0x20

    .line 118
    aget-wide v16, v15, v4

    sub-long v15, v1, v16

    cmp-long v17, v15, v7

    if-ltz v17, :cond_c0

    const-wide/16 v17, 0x64

    sub-long v15, v15, v17

    .line 120
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->abs(J)J

    move-result-wide v15

    cmp-long v17, v15, v13

    if-gez v17, :cond_c0

    move v9, v4

    move-wide v13, v15

    :cond_c0
    add-int/lit8 v10, v10, 0x1

    const v4, 0x3ca3d70a    # 0.02f

    goto :goto_9d

    :cond_c6
    const/4 v4, 0x0

    if-ltz v9, :cond_df

    .line 128
    aget-wide v13, v15, v9

    sub-long v13, v1, v13

    const-wide/16 v15, 0x28

    cmp-long v10, v13, v15

    if-ltz v10, :cond_df

    .line 129
    sget-object v10, Laurabuyfix/ProgressPolish;->sVals:[F

    aget v9, v10, v9

    sub-float v9, v0, v9

    const/high16 v10, 0x447a0000    # 1000.0f

    long-to-float v13, v13

    div-float/2addr v10, v13

    mul-float/2addr v9, v10

    goto :goto_e0

    :cond_df
    move v9, v4

    :goto_e0
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    if-eqz v3, :cond_133

    .line 133
    sput-wide v11, Laurabuyfix/ProgressPolish;->sReleaseStartMs:J

    .line 134
    sget-boolean v1, Laurabuyfix/ProgressPolish;->sWasDragging:Z

    if-eqz v1, :cond_eb

    goto :goto_ef

    .line 137
    :cond_eb
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 138
    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    .line 140
    :goto_ef
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3ecccccd    # 0.4f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_ff

    .line 142
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 143
    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    goto :goto_12a

    :cond_ff
    const v1, 0x3d75c28f    # 0.06f

    mul-float/2addr v9, v1

    const v1, 0x3d23d70a    # 0.04f

    .line 146
    invoke-static {v1, v9}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, -0x42dc28f6    # -0.04f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float/2addr v0, v1

    .line 147
    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    const-wide v1, -0x402b851eb851eb85L    # -0.32

    .line 148
    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    sub-double/2addr v13, v1

    double-to-float v1, v13

    .line 150
    sget v2, Laurabuyfix/ProgressPolish;->sDisplay:F

    sub-float/2addr v0, v2

    mul-float/2addr v0, v1

    add-float/2addr v2, v0

    sput v2, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 151
    sput v2, Laurabuyfix/ProgressPolish;->sHoldPos:F

    .line 153
    :goto_12a
    sput-boolean v6, Laurabuyfix/ProgressPolish;->sWasDragging:Z

    .line 154
    sget v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0

    .line 158
    :cond_133
    sget-boolean v3, Laurabuyfix/ProgressPolish;->sWasDragging:Z

    if-eqz v3, :cond_143

    .line 159
    sput-boolean v5, Laurabuyfix/ProgressPolish;->sWasDragging:Z

    .line 160
    sput-wide v1, Laurabuyfix/ProgressPolish;->sReleaseStartMs:J

    .line 161
    sget v3, Laurabuyfix/ProgressPolish;->sDisplay:F

    sput v3, Laurabuyfix/ProgressPolish;->sReleaseFrom:F

    .line 162
    sput v0, Laurabuyfix/ProgressPolish;->sReleaseTarget:F

    .line 163
    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    .line 167
    :cond_143
    sget-wide v5, Laurabuyfix/ProgressPolish;->sReleaseStartMs:J

    cmp-long v3, v5, v7

    if-ltz v3, :cond_193

    sub-long/2addr v1, v5

    const-wide/16 v5, 0xb4

    cmp-long v3, v1, v5

    if-gtz v3, :cond_16a

    long-to-float v0, v1

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    .line 171
    sget v1, Laurabuyfix/ProgressPolish;->sReleaseFrom:F

    sget v2, Laurabuyfix/ProgressPolish;->sReleaseTarget:F

    sub-float/2addr v2, v1

    invoke-static {v0}, Laurabuyfix/ProgressPolish;->springCurve(F)F

    move-result v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 172
    sput v1, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 173
    sget v0, Laurabuyfix/ProgressPolish;->sReleaseTarget:F

    sput v0, Laurabuyfix/ProgressPolish;->sHoldPos:F

    .line 174
    invoke-static {v1}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0

    .line 175
    :cond_16a
    sget v3, Laurabuyfix/ProgressPolish;->sReleaseTarget:F

    sub-float v3, v0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v7, 0x3ca3d70a    # 0.02f

    cmpg-float v3, v3, v7

    if-gtz v3, :cond_18f

    const-wide/16 v7, 0x1a4

    cmp-long v3, v1, v7

    if-gez v3, :cond_18f

    sub-long/2addr v1, v5

    const-wide/16 v5, 0xdc

    cmp-long v1, v1, v5

    if-gtz v1, :cond_18f

    .line 179
    sget v0, Laurabuyfix/ProgressPolish;->sReleaseTarget:F

    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 180
    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0

    .line 183
    :cond_18f
    sput-wide v11, Laurabuyfix/ProgressPolish;->sReleaseStartMs:J

    .line 184
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 188
    :cond_193
    sget v1, Laurabuyfix/ProgressPolish;->sDisplay:F

    sub-float v1, v0, v1

    .line 189
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1a5

    .line 190
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    goto :goto_1d1

    :cond_1a5
    cmpg-float v2, v1, v4

    if-gez v2, :cond_1b2

    neg-float v2, v1

    const v3, 0x3b449ba6    # 0.003f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1b2

    goto :goto_1d1

    .line 193
    :cond_1b2
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3983126f    # 2.5E-4f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1c0

    .line 194
    sput v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    goto :goto_1d1

    :cond_1c0
    const-wide v2, -0x403b851eb851eb85L    # -0.16

    .line 196
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    sub-double/2addr v13, v2

    double-to-float v0, v13

    .line 197
    sget v2, Laurabuyfix/ProgressPolish;->sDisplay:F

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    sput v2, Laurabuyfix/ProgressPolish;->sDisplay:F

    .line 199
    :goto_1d1
    sget v0, Laurabuyfix/ProgressPolish;->sDisplay:F

    invoke-static {v0}, Laurabuyfix/ProgressPolish;->clamp01(F)F

    move-result v0

    return v0
.end method

.method private static springCurve(F)F
    .registers 9

    const/high16 v0, 0x3f800000    # 1.0f

    .line 59
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    float-to-double v0, p0

    const-wide v2, -0x3fcfe147ae147ae1L    # -16.12

    mul-double/2addr v2, v0

    .line 62
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x4032000000000000L    # 18.0

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide v6, 0x3feca8641fdb9754L    # 0.8955555555555557

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v0, v6

    add-double/2addr v4, v0

    mul-double/2addr v2, v4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method
