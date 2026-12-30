.class final Laurabuyfix/BootMask$MaskView;
.super Landroid/view/View;
.source "BootMask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BootMask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MaskView"
.end annotation


# instance fields
.field private angleDeg:[F

.field private final bgPaint:Landroid/graphics/Paint;

.field private final exitRunnable:Ljava/lang/Runnable;

.field private exitStartMs:J

.field private final finishRunnable:Ljava/lang/Runnable;

.field private finished:Z

.field private firstDrawMs:J

.field private final handler:Landroid/os/Handler;

.field private final lite:Z

.field private final textPaint:Landroid/graphics/Paint;

.field private widths:[F

.field private final word:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ZI)V
    .registers 9

    .line 99
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Laurabuyfix/BootMask$MaskView;->bgPaint:Landroid/graphics/Paint;

    .line 79
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Laurabuyfix/BootMask$MaskView;->textPaint:Landroid/graphics/Paint;

    .line 81
    const-string v3, "MelodyMusic"

    iput-object v3, p0, Laurabuyfix/BootMask$MaskView;->word:Ljava/lang/String;

    .line 82
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    const-wide/16 v3, 0x0

    .line 84
    iput-wide v3, p0, Laurabuyfix/BootMask$MaskView;->firstDrawMs:J

    .line 85
    iput-wide v3, p0, Laurabuyfix/BootMask$MaskView;->exitStartMs:J

    const/4 v3, 0x0

    .line 86
    iput-boolean v3, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    .line 90
    new-instance v4, Laurabuyfix/BootMask$MaskView$1;

    invoke-direct {v4, p0}, Laurabuyfix/BootMask$MaskView$1;-><init>(Laurabuyfix/BootMask$MaskView;)V

    iput-object v4, p0, Laurabuyfix/BootMask$MaskView;->exitRunnable:Ljava/lang/Runnable;

    .line 94
    new-instance v4, Laurabuyfix/BootMask$MaskView$2;

    invoke-direct {v4, p0}, Laurabuyfix/BootMask$MaskView$2;-><init>(Laurabuyfix/BootMask$MaskView;)V

    iput-object v4, p0, Laurabuyfix/BootMask$MaskView;->finishRunnable:Ljava/lang/Runnable;

    .line 100
    iput-boolean p2, p0, Laurabuyfix/BootMask$MaskView;->lite:Z

    .line 101
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result p2

    mul-int/lit16 p2, p2, 0x12b

    invoke-static {p3}, Landroid/graphics/Color;->green(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x24b

    add-int/2addr p2, v0

    invoke-static {p3}, Landroid/graphics/Color;->blue(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x72

    add-int/2addr p2, p3

    const p3, 0x1f400

    if-le p2, p3, :cond_57

    move v3, v2

    :cond_57
    if-eqz v3, :cond_5d

    const p2, -0xe2e2e1    # -2.0884E38f

    goto :goto_60

    :cond_5d
    const p2, -0xa0a09

    .line 103
    :goto_60
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p2, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 105
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 p2, 0x41a00000    # 20.0f

    .line 106
    invoke-static {p1, p2}, Laurabuyfix/UiScale;->textPx(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/BootMask$MaskView;)V
    .registers 1

    .line 77
    invoke-direct {p0}, Laurabuyfix/BootMask$MaskView;->beginExit()V

    return-void
.end method

.method static synthetic access$100(Laurabuyfix/BootMask$MaskView;)V
    .registers 1

    .line 77
    invoke-direct {p0}, Laurabuyfix/BootMask$MaskView;->finish()V

    return-void
.end method

.method private beginExit()V
    .registers 5

    .line 127
    iget-boolean v0, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    if-nez v0, :cond_26

    iget-wide v0, p0, Laurabuyfix/BootMask$MaskView;->exitStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    goto :goto_26

    .line 128
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Laurabuyfix/BootMask$MaskView;->exitStartMs:J

    .line 129
    iget-object v0, p0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/BootMask$MaskView;->finishRunnable:Ljava/lang/Runnable;

    iget-boolean v2, p0, Laurabuyfix/BootMask$MaskView;->lite:Z

    if-eqz v2, :cond_1e

    const-wide/16 v2, 0x78

    goto :goto_20

    :cond_1e
    const-wide/16 v2, 0xf0

    :goto_20
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 130
    invoke-virtual {p0}, Laurabuyfix/BootMask$MaskView;->invalidate()V

    :cond_26
    :goto_26
    return-void
.end method

.method private buildLayout(F)V
    .registers 11

    const/16 v0, 0xb

    .line 152
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/BootMask$MaskView;->widths:[F

    .line 153
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/BootMask$MaskView;->angleDeg:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    :goto_e
    if-ge v3, v0, :cond_25

    .line 156
    iget-object v5, p0, Laurabuyfix/BootMask$MaskView;->widths:[F

    iget-object v6, p0, Laurabuyfix/BootMask$MaskView;->textPaint:Landroid/graphics/Paint;

    add-int/lit8 v7, v3, 0x1

    const-string v8, "MelodyMusic"

    invoke-virtual {v6, v8, v3, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v6

    aput v6, v5, v3

    .line 157
    iget-object v5, p0, Laurabuyfix/BootMask$MaskView;->widths:[F

    aget v3, v5, v3

    add-float/2addr v4, v3

    move v3, v7

    goto :goto_e

    :cond_25
    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v7, p1

    mul-double/2addr v7, v5

    double-to-float v3, v7

    sub-float/2addr v3, v4

    int-to-float v4, v0

    div-float/2addr v3, v4

    cmpg-float v4, v3, v1

    if-gez v4, :cond_35

    move v3, v1

    :cond_35
    :goto_35
    if-ge v2, v0, :cond_5a

    if-lez v2, :cond_48

    .line 164
    iget-object v4, p0, Laurabuyfix/BootMask$MaskView;->widths:[F

    add-int/lit8 v5, v2, -0x1

    aget v5, v4, v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    add-float/2addr v5, v3

    aget v4, v4, v2

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    add-float/2addr v1, v5

    .line 165
    :cond_48
    iget-object v4, p0, Laurabuyfix/BootMask$MaskView;->angleDeg:[F

    div-float v5, v1, p1

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    const/high16 v6, -0x3d4c0000    # -90.0f

    add-float/2addr v5, v6

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_5a
    return-void
.end method

.method private finish()V
    .registers 3

    .line 134
    iget-boolean v0, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 135
    iput-boolean v0, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    .line 136
    iget-object v0, p0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 138
    :try_start_e
    invoke-virtual {p0}, Laurabuyfix/BootMask$MaskView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_19

    .line 139
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_19

    :catchall_19
    :cond_19
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 3

    const/4 v0, 0x1

    .line 144
    iput-boolean v0, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    .line 145
    iget-object v0, p0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 146
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 170
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 171
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/BootMask$MaskView;->getWidth()I

    move-result v7

    .line 172
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/BootMask$MaskView;->getHeight()I

    move-result v9

    if-lez v7, :cond_158

    if-gtz v9, :cond_15

    goto/16 :goto_158

    .line 174
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 175
    iget-wide v1, v0, Laurabuyfix/BootMask$MaskView;->firstDrawMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_32

    .line 176
    iput-wide v10, v0, Laurabuyfix/BootMask$MaskView;->firstDrawMs:J

    .line 177
    iget-wide v1, v0, Laurabuyfix/BootMask$MaskView;->exitStartMs:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_32

    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    iget-object v2, v0, Laurabuyfix/BootMask$MaskView;->exitRunnable:Ljava/lang/Runnable;

    const-wide/16 v5, 0x190

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 179
    :cond_32
    iget-boolean v1, v0, Laurabuyfix/BootMask$MaskView;->lite:Z

    if-eqz v1, :cond_39

    const-wide/16 v5, 0x78

    goto :goto_3b

    :cond_39
    const-wide/16 v5, 0xf0

    .line 182
    :goto_3b
    iget-wide v12, v0, Laurabuyfix/BootMask$MaskView;->exitStartMs:J

    cmp-long v2, v12, v3

    const/high16 v14, 0x40000000    # 2.0f

    const/high16 v15, 0x40400000    # 3.0f

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    if-eqz v2, :cond_70

    sub-long v2, v10, v12

    long-to-float v2, v2

    long-to-float v3, v5

    div-float/2addr v2, v3

    cmpg-float v3, v2, v16

    if-gez v3, :cond_54

    move/from16 v2, v16

    :cond_54
    cmpl-float v3, v2, v17

    if-lez v3, :cond_5a

    move/from16 v2, v17

    :cond_5a
    mul-float v3, v2, v2

    mul-float/2addr v2, v14

    sub-float v2, v15, v2

    mul-float/2addr v3, v2

    sub-float v2, v17, v3

    if-nez v1, :cond_6c

    const v1, 0x3cf5c280    # 0.029999971f

    mul-float/2addr v3, v1

    add-float v3, v3, v17

    move v12, v2

    goto :goto_73

    :cond_6c
    move v12, v2

    move/from16 v3, v17

    goto :goto_73

    :cond_70
    move/from16 v3, v17

    move v12, v3

    :goto_73
    const v13, 0x3b83126f    # 0.004f

    cmpg-float v1, v12, v13

    if-gtz v1, :cond_7b

    return-void

    .line 192
    :cond_7b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    cmpl-float v1, v3, v17

    const/high16 v18, 0x3f000000    # 0.5f

    if-eqz v1, :cond_8e

    int-to-float v1, v7

    mul-float v1, v1, v18

    int-to-float v2, v9

    mul-float v2, v2, v18

    .line 193
    invoke-virtual {v8, v3, v3, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 195
    :cond_8e
    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->bgPaint:Landroid/graphics/Paint;

    const/high16 v19, 0x437f0000    # 255.0f

    mul-float v2, v12, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    int-to-float v5, v7

    int-to-float v4, v9

    .line 196
    iget-object v3, v0, Laurabuyfix/BootMask$MaskView;->bgPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/16 v20, 0x0

    move-object/from16 v1, p1

    move-object/from16 v21, v3

    move/from16 v3, v20

    move/from16 v20, v4

    move v4, v5

    move/from16 v22, v5

    move/from16 v5, v20

    move/from16 v23, v6

    move-object/from16 v6, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float v18, v18, v22

    const v1, 0x3eeb851f    # 0.46f

    mul-float v20, v20, v1

    .line 200
    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3dd70a3d    # 0.105f

    mul-float v9, v1, v2

    .line 201
    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->widths:[F

    if-nez v1, :cond_ce

    invoke-direct {v0, v9}, Laurabuyfix/BootMask$MaskView;->buildLayout(F)V

    .line 202
    :cond_ce
    iget-wide v1, v0, Laurabuyfix/BootMask$MaskView;->firstDrawMs:J

    sub-long/2addr v10, v1

    const/4 v1, 0x0

    move v7, v1

    :goto_d3
    const/16 v1, 0xb

    if-ge v7, v1, :cond_153

    .line 205
    iget-boolean v1, v0, Laurabuyfix/BootMask$MaskView;->lite:Z

    if-eqz v1, :cond_de

    move/from16 v2, v17

    goto :goto_fa

    :cond_de
    int-to-long v1, v7

    const-wide/16 v3, 0x18

    mul-long/2addr v1, v3

    sub-long v1, v10, v1

    long-to-float v1, v1

    const/high16 v2, 0x42f00000    # 120.0f

    div-float/2addr v1, v2

    cmpg-float v2, v1, v16

    if-gez v2, :cond_ee

    move/from16 v1, v16

    :cond_ee
    cmpl-float v2, v1, v17

    if-lez v2, :cond_f4

    move/from16 v1, v17

    :cond_f4
    mul-float v2, v1, v1

    mul-float/2addr v1, v14

    sub-float v1, v15, v1

    mul-float/2addr v2, v1

    :goto_fa
    mul-float/2addr v2, v12

    cmpg-float v1, v2, v13

    if-gtz v1, :cond_102

    move/from16 v21, v7

    goto :goto_150

    .line 215
    :cond_102
    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->angleDeg:[F

    aget v1, v1, v7

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v3

    .line 216
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v1, v5

    mul-float/2addr v1, v9

    add-float v1, v18, v1

    .line 217
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v9

    add-float v3, v20, v3

    .line 218
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 219
    invoke-virtual {v8, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 220
    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->angleDeg:[F

    aget v1, v1, v7

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v1, v3

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->rotate(F)V

    .line 221
    iget-object v1, v0, Laurabuyfix/BootMask$MaskView;->textPaint:Landroid/graphics/Paint;

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    add-int/lit8 v4, v7, 0x1

    const/4 v6, 0x0

    .line 222
    iget-object v5, v0, Laurabuyfix/BootMask$MaskView;->textPaint:Landroid/graphics/Paint;

    const-string v2, "MelodyMusic"

    const/16 v21, 0x0

    move-object/from16 v1, p1

    move v3, v7

    move-object/from16 v22, v5

    move/from16 v5, v21

    move/from16 v21, v7

    move-object/from16 v7, v22

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 223
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_150
    add-int/lit8 v7, v21, 0x1

    goto :goto_d3

    :cond_153
    move/from16 v1, v23

    .line 225
    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_158
    :goto_158
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public run()V
    .registers 2

    .line 121
    iget-boolean v0, p0, Laurabuyfix/BootMask$MaskView;->finished:Z

    if-eqz v0, :cond_5

    return-void

    .line 122
    :cond_5
    invoke-virtual {p0}, Laurabuyfix/BootMask$MaskView;->invalidate()V

    .line 123
    invoke-virtual {p0, p0}, Laurabuyfix/BootMask$MaskView;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method

.method start(J)V
    .registers 5

    .line 114
    invoke-virtual {p0, p0}, Laurabuyfix/BootMask$MaskView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 115
    iget-object p1, p0, Laurabuyfix/BootMask$MaskView;->handler:Landroid/os/Handler;

    new-instance p2, Laurabuyfix/BootMask$MaskView$3;

    invoke-direct {p2, p0}, Laurabuyfix/BootMask$MaskView$3;-><init>(Laurabuyfix/BootMask$MaskView;)V

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
