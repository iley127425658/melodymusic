.class public final Laurabuyfix/AuraUiKit$ShimmerView;
.super Landroid/view/View;
.source "AuraUiKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraUiKit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ShimmerView"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private attached:Z

.field private final baseColor:I

.field private final basePaint:Landroid/graphics/Paint;

.field private gradient:Landroid/graphics/LinearGradient;

.field private final hlColor:I

.field private final hlPaint:Landroid/graphics/Paint;

.field private phase:F

.field private final radiusPx:F

.field private final rect:Landroid/graphics/RectF;

.field private final shaderMatrix:Landroid/graphics/Matrix;


# direct methods
.method constructor <init>(Landroid/content/Context;ZF)V
    .locals 3

    .line 298
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 285
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->basePaint:Landroid/graphics/Paint;

    .line 286
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlPaint:Landroid/graphics/Paint;

    .line 287
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->rect:Landroid/graphics/RectF;

    .line 291
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->shaderMatrix:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    .line 294
    iput v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->phase:F

    const/4 v1, 0x0

    .line 295
    iput-boolean v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->attached:Z

    .line 299
    invoke-static {p1, p3}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->radiusPx:F

    if-eqz p2, :cond_0

    const p1, -0xdcd9cf

    goto :goto_0

    :cond_0
    const p1, -0x17140f

    .line 300
    :goto_0
    iput p1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->baseColor:I

    if-eqz p2, :cond_1

    const p2, -0xc9c3b6

    goto :goto_1

    :cond_1
    const p2, -0x70502

    .line 301
    :goto_1
    iput p2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    .line 302
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 303
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 304
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x0

    const/4 p2, 0x2

    .line 305
    invoke-virtual {p0, p2, p1}, Laurabuyfix/AuraUiKit$ShimmerView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 306
    invoke-virtual {p0, p2}, Laurabuyfix/AuraUiKit$ShimmerView;->setImportantForAccessibility(I)V

    return-void
.end method

.method static synthetic access$602(Laurabuyfix/AuraUiKit$ShimmerView;F)F
    .locals 0

    .line 284
    iput p1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->phase:F

    return p1
.end method

.method private ensureGradient(I)V
    .locals 11

    if-gtz p1, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->gradient:Landroid/graphics/LinearGradient;

    if-nez v0, :cond_1

    .line 312
    iget v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iget v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    iget v2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 313
    iget v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget v3, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlColor:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    const/16 v4, 0xaa

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    .line 314
    new-instance v10, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const v2, 0x3f1eb852    # 0.62f

    mul-float v5, p1, v2

    const/4 v6, 0x0

    filled-new-array {v0, v1, v0}, [I

    move-result-object v7

    const/4 p1, 0x3

    new-array v8, p1, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v10, p0, Laurabuyfix/AuraUiKit$ShimmerView;->gradient:Landroid/graphics/LinearGradient;

    .line 316
    iget-object p0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private start()V
    .locals 3

    .line 321
    invoke-virtual {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/AuraUiKit;->animationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->phase:F

    invoke-virtual {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->invalidate()V

    return-void

    .line 322
    :cond_0
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 323
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x47e

    .line 324
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 325
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 326
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 327
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 328
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Laurabuyfix/AuraUiKit$ShimmerView$1;

    invoke-direct {v1, p0}, Laurabuyfix/AuraUiKit$ShimmerView$1;-><init>(Laurabuyfix/AuraUiKit$ShimmerView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 334
    iget-object p0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stop()V
    .locals 1

    .line 338
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->anim:Landroid/animation/ValueAnimator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 342
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 343
    iput-boolean v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->attached:Z

    .line 344
    invoke-direct {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->start()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 348
    iput-boolean v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->attached:Z

    .line 349
    invoke-direct {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->stop()V

    .line 350
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 360
    invoke-virtual {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/AuraUiKit$ShimmerView;->getHeight()I

    move-result v1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 362
    :cond_0
    iget-object v2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->rect:Landroid/graphics/RectF;

    int-to-float v3, v0

    int-to-float v1, v1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 363
    iget-object v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->rect:Landroid/graphics/RectF;

    iget v2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->radiusPx:F

    iget-object v5, p0, Laurabuyfix/AuraUiKit$ShimmerView;->basePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 364
    invoke-direct {p0, v0}, Laurabuyfix/AuraUiKit$ShimmerView;->ensureGradient(I)V

    .line 365
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->gradient:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_1

    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v3

    const/high16 v1, 0x41c00000    # 24.0f

    .line 366
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    neg-float v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    add-float/2addr v3, v0

    .line 367
    iget v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->phase:F

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    .line 368
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 369
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->gradient:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 370
    iget-object v0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->rect:Landroid/graphics/RectF;

    iget v1, p0, Laurabuyfix/AuraUiKit$ShimmerView;->radiusPx:F

    iget-object p0, p0, Laurabuyfix/AuraUiKit$ShimmerView;->hlPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 354
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p2, 0x0

    .line 355
    iput-object p2, p0, Laurabuyfix/AuraUiKit$ShimmerView;->gradient:Landroid/graphics/LinearGradient;

    .line 356
    invoke-direct {p0, p1}, Laurabuyfix/AuraUiKit$ShimmerView;->ensureGradient(I)V

    return-void
.end method
