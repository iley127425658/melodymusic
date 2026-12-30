.class public final Laurabuyfix/AmbientSheet$CleanSlider;
.super Landroid/view/View;
.source "AmbientSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AmbientSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CleanSlider"
.end annotation


# instance fields
.field private listener:Laurabuyfix/AmbientSheet$OnVal;

.field private final pActive:Landroid/graphics/Paint;

.field private final pInactive:Landroid/graphics/Paint;

.field private final pRing:Landroid/graphics/Paint;

.field private final pThumb:Landroid/graphics/Paint;

.field private progress:F


# direct methods
.method public constructor <init>(Landroid/content/Context;F)V
    .locals 5

    .line 89
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 81
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/AmbientSheet$CleanSlider;->pInactive:Landroid/graphics/Paint;

    .line 82
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/AmbientSheet$CleanSlider;->pActive:Landroid/graphics/Paint;

    .line 83
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Laurabuyfix/AmbientSheet$CleanSlider;->pThumb:Landroid/graphics/Paint;

    .line 84
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Laurabuyfix/AmbientSheet$CleanSlider;->pRing:Landroid/graphics/Paint;

    .line 90
    invoke-virtual {p0, p2}, Laurabuyfix/AmbientSheet$CleanSlider;->setProgress(F)V

    .line 91
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 93
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 94
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    invoke-static {p1}, Laurabuyfix/AmbientSheet;->access$000(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p2, -0xc1c4c4

    goto :goto_0

    :cond_0
    const p2, -0x212b35

    .line 96
    :goto_0
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p1, :cond_1

    const p2, -0x303942

    goto :goto_1

    :cond_1
    const p2, -0xb5bdc4

    .line 97
    :goto_1
    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p1, :cond_2

    const p2, -0x171f28

    goto :goto_2

    :cond_2
    const p2, -0xc4cbd0

    .line 98
    :goto_2
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p1, :cond_3

    const p1, -0xdbdddc

    goto :goto_3

    :cond_3
    const p1, -0xc1721

    .line 99
    :goto_3
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private updateFromX(F)V
    .locals 4

    .line 131
    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v0

    .line 132
    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    return-void

    :cond_0
    sub-float/2addr p1, v0

    sub-float/2addr v1, v2

    div-float/2addr p1, v1

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    move p1, v0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_2

    move p1, v0

    .line 137
    :cond_2
    invoke-virtual {p0, p1}, Laurabuyfix/AmbientSheet$CleanSlider;->setProgress(F)V

    .line 138
    iget-object v0, p0, Laurabuyfix/AmbientSheet$CleanSlider;->listener:Laurabuyfix/AmbientSheet$OnVal;

    if-eqz v0, :cond_3

    invoke-interface {v0, p1}, Laurabuyfix/AmbientSheet$OnVal;->onVal(F)V

    :cond_3
    return-void
.end method


# virtual methods
.method public getProgressVal()F
    .locals 1

    .line 109
    iget v0, p0, Laurabuyfix/AmbientSheet$CleanSlider;->progress:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 114
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 115
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 116
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 117
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {v3, v4}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v3

    cmpg-float v3, v1, v3

    if-gtz v3, :cond_0

    return-void

    .line 118
    :cond_0
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v10

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v12, v2, v11

    .line 120
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v13

    mul-float/2addr v3, v10

    sub-float v2, v1, v3

    .line 121
    iget v3, v0, Laurabuyfix/AmbientSheet$CleanSlider;->progress:F

    mul-float/2addr v2, v3

    add-float v14, v10, v2

    sub-float v15, v12, v13

    sub-float v4, v1, v10

    add-float v16, v12, v13

    .line 122
    iget-object v8, v0, Laurabuyfix/AmbientSheet$CleanSlider;->pInactive:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v15

    move/from16 v5, v16

    move v6, v13

    move v7, v13

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-float/2addr v11, v10

    cmpl-float v1, v14, v11

    if-lez v1, :cond_1

    .line 124
    iget-object v8, v0, Laurabuyfix/AmbientSheet$CleanSlider;->pActive:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v10

    move v3, v15

    move v4, v14

    move/from16 v5, v16

    move v6, v13

    move v7, v13

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 126
    :cond_1
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v1

    iget-object v2, v0, Laurabuyfix/AmbientSheet$CleanSlider;->pRing:Landroid/graphics/Paint;

    invoke-virtual {v9, v14, v12, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 127
    invoke-virtual/range {p0 .. p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41180000    # 9.5f

    invoke-static {v1, v2}, Laurabuyfix/AmbientSheet;->access$100(Landroid/content/Context;F)F

    move-result v1

    iget-object v2, v0, Laurabuyfix/AmbientSheet$CleanSlider;->pThumb:Landroid/graphics/Paint;

    invoke-virtual {v9, v14, v12, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 142
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 144
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    :catchall_0
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/AmbientSheet$CleanSlider;->updateFromX(F)V

    return v1

    :cond_1
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 148
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Laurabuyfix/AmbientSheet$CleanSlider;->updateFromX(F)V

    return v1

    :cond_2
    if-eq v0, v1, :cond_4

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    goto :goto_0

    .line 154
    :cond_3
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 151
    :cond_4
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_5
    return v1
.end method

.method public setListener(Laurabuyfix/AmbientSheet$OnVal;)V
    .locals 0

    .line 111
    iput-object p1, p0, Laurabuyfix/AmbientSheet$CleanSlider;->listener:Laurabuyfix/AmbientSheet$OnVal;

    return-void
.end method

.method public setProgress(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    move p1, v0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    move p1, v0

    .line 105
    :cond_1
    iput p1, p0, Laurabuyfix/AmbientSheet$CleanSlider;->progress:F

    .line 106
    invoke-virtual {p0}, Laurabuyfix/AmbientSheet$CleanSlider;->invalidate()V

    return-void
.end method
