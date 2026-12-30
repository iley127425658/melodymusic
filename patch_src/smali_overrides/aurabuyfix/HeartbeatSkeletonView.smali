.class public final Laurabuyfix/HeartbeatSkeletonView;
.super Landroid/view/View;
.source "HeartbeatSkeletonView.java"


# static fields
.field private static final COVER_DP:F = 44.0f

.field private static final PITCH_DP:F = 61.26f

.field private static final ROW_COUNT:I = 0x1e

.field private static final TARGET_COVER_LEFT_DP:F = 19.8f

.field private static final TARGET_COVER_TOP0_DP:F = 210.55f

.field private static final TEXT_LEFT_FROM_COVER_LEFT_DP:F = 55.7f


# instance fields
.field private attached:Z

.field private final cardLoc:[I

.field private cardRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final d:F

.field private final loc:[I

.field private final pBar:Landroid/graphics/Paint;

.field private final pSweep:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final t0:J

.field private final tint:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 7

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    .line 34
    new-array v1, v0, [I

    iput-object v1, p0, Laurabuyfix/HeartbeatSkeletonView;->loc:[I

    .line 35
    new-array v1, v0, [I

    iput-object v1, p0, Laurabuyfix/HeartbeatSkeletonView;->cardLoc:[I

    .line 36
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    .line 37
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/HeartbeatSkeletonView;->pSweep:Landroid/graphics/Paint;

    .line 38
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, p0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    .line 39
    iput-boolean v2, p0, Laurabuyfix/HeartbeatSkeletonView;->attached:Z

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Laurabuyfix/HeartbeatSkeletonView;->d:F

    .line 45
    iput p2, p0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Laurabuyfix/HeartbeatSkeletonView;->t0:J

    .line 47
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x0

    .line 48
    invoke-virtual {p0, p1}, Laurabuyfix/HeartbeatSkeletonView;->setBackgroundColor(I)V

    .line 49
    invoke-virtual {p0, p1}, Laurabuyfix/HeartbeatSkeletonView;->setClickable(Z)V

    .line 50
    invoke-virtual {p0, p1}, Laurabuyfix/HeartbeatSkeletonView;->setFocusable(Z)V

    .line 51
    invoke-virtual {p0, v0}, Laurabuyfix/HeartbeatSkeletonView;->setImportantForAccessibility(I)V

    return-void
.end method

.method private dp(F)F
    .registers 3

    .line 55
    iget v0, p0, Laurabuyfix/HeartbeatSkeletonView;->d:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private findRadioCard()Landroid/view/View;
    .registers 4

    const/4 v0, 0x0

    .line 99
    :try_start_1
    iget-object v1, p0, Laurabuyfix/HeartbeatSkeletonView;->cardRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_d

    :cond_c
    move-object v1, v0

    :goto_d
    if-eqz v1, :cond_22

    .line 100
    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_22

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_22

    return-object v1

    .line 101
    :cond_22
    invoke-virtual {p0}, Laurabuyfix/HeartbeatSkeletonView;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 102
    invoke-static {v1}, Laurabuyfix/HeartbeatSkeletonView;->findRadioCardInTree(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_32

    .line 103
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_33

    :cond_32
    move-object v2, v0

    :goto_33
    iput-object v2, p0, Laurabuyfix/HeartbeatSkeletonView;->cardRef:Ljava/lang/ref/WeakReference;
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_36

    return-object v1

    :catchall_36
    return-object v0
.end method

.method private static findRadioCardInTree(Landroid/view/View;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_36

    .line 111
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_36

    .line 112
    :cond_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "aurabuyfix.PrivateRadioCardView"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object p0

    .line 113
    :cond_1b
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_36

    .line 114
    check-cast p0, Landroid/view/ViewGroup;

    .line 115
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_26
    if-ge v2, v1, :cond_36

    .line 117
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/HeartbeatSkeletonView;->findRadioCardInTree(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_33

    return-object v3

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_36
    :goto_36
    return-object v0
.end method

.method private static frac(F)F
    .registers 3

    float-to-double v0, p0

    .line 214
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float/2addr p0, v0

    return p0
.end method

.method private isLightTint()Z
    .registers 7

    .line 218
    iget v0, p0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v0, v2

    iget v2, p0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget v2, p0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x4061800000000000L    # 140.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_34

    const/4 v0, 0x1

    goto :goto_35

    :cond_34
    const/4 v0, 0x0

    :goto_35
    return v0
.end method

.method private static withA(II)I
    .registers 4

    if-gez p1, :cond_3

    const/4 p1, 0x0

    :cond_3
    const/16 v0, 0xff

    if-le p1, v0, :cond_8

    move p1, v0

    .line 224
    :cond_8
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


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 70
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Laurabuyfix/HeartbeatSkeletonView;->attached:Z

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, v0}, Laurabuyfix/HeartbeatSkeletonView;->setClipBounds(Landroid/graphics/Rect;)V

    .line 73
    invoke-virtual {p0}, Laurabuyfix/HeartbeatSkeletonView;->postInvalidateOnAnimation()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Laurabuyfix/HeartbeatSkeletonView;->attached:Z

    .line 79
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 34

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 126
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 127
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 128
    iget-object v2, v0, Laurabuyfix/HeartbeatSkeletonView;->loc:[I

    invoke-virtual {v0, v2}, Laurabuyfix/HeartbeatSkeletonView;->getLocationOnScreen([I)V

    .line 130
    invoke-direct/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->findRadioCard()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_26

    .line 131
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_26

    move v9, v3

    goto :goto_27

    :cond_26
    move v9, v8

    :goto_27
    const/4 v10, 0x0

    if-eqz v9, :cond_46

    .line 134
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->cardLoc:[I

    invoke-virtual {v2, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 135
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->cardLoc:[I

    aget v4, v4, v8

    int-to-float v4, v4

    .line 136
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v4

    .line 137
    iget-object v6, v0, Laurabuyfix/HeartbeatSkeletonView;->cardLoc:[I

    aget v6, v6, v3

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v6, v2

    int-to-float v2, v6

    move v11, v2

    goto :goto_49

    :cond_46
    move v4, v10

    move v5, v4

    move v11, v5

    :goto_49
    const v2, 0x419e6666    # 19.8f

    .line 141
    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v2

    if-eqz v9, :cond_56

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_56
    const/high16 v12, 0x41200000    # 10.0f

    const v4, 0x43528ccd    # 210.55f

    .line 142
    invoke-direct {v0, v4}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v4

    if-eqz v9, :cond_6a

    invoke-direct {v0, v12}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v6

    add-float/2addr v6, v11

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :cond_6a
    move v13, v4

    int-to-float v4, v1

    if-eqz v9, :cond_7a

    const/high16 v6, 0x41400000    # 12.0f

    .line 143
    invoke-direct {v0, v6}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v6

    sub-float/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_81

    :cond_7a
    const/high16 v5, 0x42900000    # 72.0f

    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    :goto_81
    const/high16 v5, 0x42a00000    # 80.0f

    .line 144
    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v5

    sub-float/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 145
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->loc:[I

    aget v5, v4, v8

    int-to-float v5, v5

    sub-float/2addr v2, v5

    .line 146
    aget v3, v4, v3

    int-to-float v3, v3

    sub-float v3, v13, v3

    .line 148
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 149
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->getMeasuredWidth()I

    move-result v4

    if-lez v4, :cond_a4

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->getMeasuredWidth()I

    move-result v1

    :cond_a4
    int-to-float v1, v1

    .line 150
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->getMeasuredHeight()I

    move-result v4

    if-lez v4, :cond_b0

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->getMeasuredHeight()I

    move-result v4

    goto :goto_bb

    :cond_b0
    const v4, 0x44e5b999    # 1837.7999f

    invoke-direct {v0, v4}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    :goto_bb
    int-to-float v4, v4

    .line 149
    invoke-virtual {v7, v10, v10, v1, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 151
    invoke-virtual {v7, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v1, 0x42300000    # 44.0f

    .line 153
    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v15

    const v1, 0x42750a3d    # 61.26f

    .line 154
    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v16

    const v1, 0x425ecccd    # 55.7f

    .line 155
    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v6

    const/high16 v1, 0x41c00000    # 24.0f

    .line 156
    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v1

    sub-float v2, v14, v6

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 157
    invoke-direct/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->isLightTint()Z

    move-result v18

    .line 159
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 160
    iget-wide v3, v0, Laurabuyfix/HeartbeatSkeletonView;->t0:J

    move/from16 v19, v11

    sub-long v10, v1, v3

    long-to-float v5, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float v10, v5, v10

    sub-long/2addr v1, v3

    long-to-double v1, v1

    const-wide/high16 v3, 0x406e000000000000L    # 240.0

    div-double/2addr v1, v3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 161
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    sub-double/2addr v3, v1

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v11, v2, v1

    move v5, v8

    :goto_114
    const/16 v1, 0x1e

    if-ge v5, v1, :cond_293

    int-to-float v1, v5

    mul-float v3, v1, v16

    add-float v2, v13, v3

    add-float v4, v2, v15

    if-eqz v9, :cond_12e

    const/high16 v8, 0x41000000    # 8.0f

    .line 167
    invoke-direct {v0, v8}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v8

    add-float v8, v19, v8

    cmpg-float v2, v2, v8

    if-gez v2, :cond_12e

    goto :goto_133

    :cond_12e
    const/4 v2, 0x0

    cmpg-float v4, v4, v2

    if-gtz v4, :cond_13f

    :goto_133
    move v12, v6

    move/from16 v22, v9

    move/from16 v23, v11

    move/from16 v20, v13

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v11, v5

    goto/16 :goto_285

    :cond_13f
    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v10

    const v4, 0x3e6b851f    # 0.23f

    mul-float/2addr v4, v1

    sub-float/2addr v2, v4

    move/from16 v20, v13

    float-to-double v12, v2

    .line 170
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v2, v12

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    add-float/2addr v2, v4

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v4, v11

    if-eqz v18, :cond_160

    const v12, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, v12

    const v12, 0x3dcccccd    # 0.1f

    goto :goto_167

    :cond_160
    const v12, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v12

    const v12, 0x3d99999a    # 0.075f

    :goto_167
    add-float/2addr v2, v12

    mul-float/2addr v4, v2

    float-to-int v2, v4

    const/16 v4, 0x8

    if-ge v2, v4, :cond_16f

    move v2, v4

    :cond_16f
    const/16 v4, 0x5a

    if-le v2, v4, :cond_174

    move v2, v4

    .line 175
    :cond_174
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    iget v12, v0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    invoke-static {v12, v2}, Laurabuyfix/HeartbeatSkeletonView;->withA(II)I

    move-result v12

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 176
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    add-float v12, v3, v15

    const/4 v13, 0x0

    invoke-virtual {v4, v13, v3, v15, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 177
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v8

    move/from16 v21, v5

    invoke-direct {v0, v13}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v5

    iget-object v13, v0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v8, v5, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v4, 0x3f1e3778

    mul-float/2addr v4, v1

    .line 179
    invoke-static {v4}, Laurabuyfix/HeartbeatSkeletonView;->frac(F)F

    move-result v4

    const v5, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v5

    const v5, 0x3ed70a3d    # 0.42f

    add-float/2addr v4, v5

    const v5, 0x3ec3910c

    mul-float/2addr v1, v5

    const v5, 0x3e99999a    # 0.3f

    add-float/2addr v1, v5

    .line 180
    invoke-static {v1}, Laurabuyfix/HeartbeatSkeletonView;->frac(F)F

    move-result v1

    const v8, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v8

    add-float/2addr v1, v5

    const/high16 v5, 0x41380000    # 11.5f

    .line 181
    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v5

    const/high16 v8, 0x41200000    # 10.0f

    .line 182
    invoke-direct {v0, v8}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v13

    const v8, 0x40c66666    # 6.2f

    .line 183
    invoke-direct {v0, v8}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v8

    add-float/2addr v8, v3

    move/from16 v22, v9

    const/high16 v9, 0x41e40000    # 28.5f

    .line 184
    invoke-direct {v0, v9}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v9

    add-float/2addr v9, v3

    move/from16 v23, v11

    .line 186
    iget-object v11, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    mul-float v4, v4, v17

    add-float/2addr v4, v6

    add-float/2addr v5, v8

    invoke-virtual {v11, v6, v8, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 187
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v8

    invoke-direct {v0, v5}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v11

    iget-object v5, v0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v8, v11, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 189
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    iget v5, v0, Laurabuyfix/HeartbeatSkeletonView;->tint:I

    int-to-float v2, v2

    const v8, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v8

    float-to-int v2, v2

    const/4 v8, 0x6

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v5, v2}, Laurabuyfix/HeartbeatSkeletonView;->withA(II)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 190
    iget-object v2, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    mul-float v1, v1, v17

    add-float/2addr v1, v6

    add-float/2addr v13, v9

    invoke-virtual {v2, v6, v9, v1, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 191
    iget-object v1, v0, Laurabuyfix/HeartbeatSkeletonView;->rect:Landroid/graphics/RectF;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v4

    invoke-direct {v0, v2}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v2

    iget-object v5, v0, Laurabuyfix/HeartbeatSkeletonView;->pBar:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x430c0000    # 140.0f

    .line 193
    invoke-direct {v0, v1}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result v1

    const v2, 0x3ff33333    # 1.9f

    rem-float v4, v10, v2

    div-float/2addr v4, v2

    neg-float v2, v1

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v1

    add-float/2addr v5, v14

    mul-float/2addr v5, v4

    add-float/2addr v2, v5

    .line 196
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/4 v8, 0x0

    .line 197
    invoke-virtual {v7, v8, v3, v14, v12}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    if-eqz v18, :cond_243

    const/16 v4, 0xe

    goto :goto_245

    :cond_243
    const/16 v4, 0x18

    :goto_245
    const/4 v5, -0x1

    .line 198
    invoke-static {v5, v4}, Laurabuyfix/HeartbeatSkeletonView;->withA(II)I

    move-result v4

    const/4 v9, 0x0

    filled-new-array {v9, v4, v9}, [I

    move-result-object v29

    .line 199
    iget-object v4, v0, Laurabuyfix/HeartbeatSkeletonView;->pSweep:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    add-float v11, v2, v1

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_2a4

    sget-object v31, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v26, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v5

    move/from16 v25, v2

    move/from16 v27, v11

    move-object/from16 v30, v1

    invoke-direct/range {v24 .. v31}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 201
    iget-object v13, v0, Laurabuyfix/HeartbeatSkeletonView;->pSweep:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v11

    move/from16 v11, v21

    move v5, v12

    move v12, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 202
    iget-object v1, v0, Laurabuyfix/HeartbeatSkeletonView;->pSweep:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 203
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_285
    add-int/lit8 v5, v11, 0x1

    move v8, v9

    move v6, v12

    move/from16 v13, v20

    move/from16 v9, v22

    move/from16 v11, v23

    const/high16 v12, 0x41200000    # 10.0f

    goto/16 :goto_114

    .line 206
    :cond_293
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 208
    iget-boolean v1, v0, Laurabuyfix/HeartbeatSkeletonView;->attached:Z

    if-eqz v1, :cond_2a3

    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_2a3

    .line 209
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/HeartbeatSkeletonView;->postInvalidateOnAnimation()V

    :cond_2a3
    return-void

    :array_2a4
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 92
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_10

    .line 93
    invoke-virtual {p0}, Laurabuyfix/HeartbeatSkeletonView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_10
    const p2, 0x44e5b999    # 1837.7999f

    .line 94
    invoke-direct {p0, p2}, Laurabuyfix/HeartbeatSkeletonView;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Laurabuyfix/HeartbeatSkeletonView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    .line 84
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_c

    .line 85
    iget-boolean p1, p0, Laurabuyfix/HeartbeatSkeletonView;->attached:Z

    if-eqz p1, :cond_c

    .line 86
    invoke-virtual {p0}, Laurabuyfix/HeartbeatSkeletonView;->postInvalidateOnAnimation()V

    :cond_c
    return-void
.end method
