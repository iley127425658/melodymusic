.class final Laurabuyfix/SpeedCapsule$CapsuleView;
.super Landroid/view/View;
.source "SpeedCapsule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SpeedCapsule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CapsuleView"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/Paint;

.field private dark:Z

.field private final handler:Landroid/os/Handler;

.field private label:Ljava/lang/String;

.field private final rect:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;

.field private final ticker:Ljava/lang/Runnable;

.field private final txt:Landroid/graphics/Paint;

.field private v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 5

    .line 252
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 237
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->bg:Landroid/graphics/Paint;

    .line 238
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->stroke:Landroid/graphics/Paint;

    .line 239
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    .line 240
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->rect:Landroid/graphics/RectF;

    .line 241
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->handler:Landroid/os/Handler;

    const-string v3, "1\u00d7"

    .line 243
    iput-object v3, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->label:Ljava/lang/String;

    .line 244
    new-instance v3, Laurabuyfix/SpeedCapsule$CapsuleView$1;

    invoke-direct {v3, p0}, Laurabuyfix/SpeedCapsule$CapsuleView$1;-><init>(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    iput-object v3, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->ticker:Ljava/lang/Runnable;

    .line 253
    iput-object p2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    .line 254
    invoke-static {p1}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->dark:Z

    .line 255
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 256
    invoke-static {p1, p2}, Laurabuyfix/SpeedCapsule$CapsuleView;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 257
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 258
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    const/4 p1, 0x2

    const/4 p2, 0x0

    .line 259
    invoke-virtual {p0, p1, p2}, Laurabuyfix/SpeedCapsule$CapsuleView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 260
    new-instance p1, Laurabuyfix/SpeedCapsule$CapsuleView$2;

    invoke-direct {p1, p0}, Laurabuyfix/SpeedCapsule$CapsuleView$2;-><init>(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    invoke-virtual {p0, p1}, Laurabuyfix/SpeedCapsule$CapsuleView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    new-instance p1, Laurabuyfix/SpeedCapsule$CapsuleView$3;

    invoke-direct {p1, p0}, Laurabuyfix/SpeedCapsule$CapsuleView$3;-><init>(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    invoke-virtual {p0, p1}, Laurabuyfix/SpeedCapsule$CapsuleView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 271
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->refreshLabel()V

    return-void
.end method

.method static synthetic access$500(Laurabuyfix/SpeedCapsule$CapsuleView;)V
    .locals 0

    .line 235
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->refreshLabel()V

    return-void
.end method

.method static synthetic access$600(Laurabuyfix/SpeedCapsule$CapsuleView;)Landroid/os/Handler;
    .locals 0

    .line 235
    iget-object p0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Laurabuyfix/SpeedCapsule$CapsuleView;)V
    .locals 0

    .line 235
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->onClickSpeed()V

    return-void
.end method

.method static synthetic access$800(Laurabuyfix/SpeedCapsule$CapsuleView;)Ljava/lang/Object;
    .locals 0

    .line 235
    iget-object p0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$900(Laurabuyfix/SpeedCapsule$CapsuleView;)V
    .locals 0

    .line 235
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->bounce()V

    return-void
.end method

.method private bounce()V
    .locals 3

    invoke-static/range {p0 .. p0}, Laurabuyfix/HapticFx;->tickView(Ljava/lang/Object;)V

    .line 315
    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 316
    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f6147ae    # 0.88f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Laurabuyfix/SpeedCapsule$CapsuleView$4;

    invoke-direct {v1, p0}, Laurabuyfix/SpeedCapsule$CapsuleView$4;-><init>(Laurabuyfix/SpeedCapsule$CapsuleView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 321
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)F
    .locals 0

    .line 335
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    return p1
.end method

.method private onClickSpeed()V
    .locals 8

    .line 291
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/SpeedCapsule;->readSpeed(Ljava/lang/Object;)F

    move-result v0

    .line 292
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    const v3, 0x4479c000    # 999.0f

    move v4, v2

    .line 294
    :goto_0
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v5

    array-length v5, v5

    const v6, 0x3c23d70a    # 0.01f

    if-ge v4, v5, :cond_2

    .line 295
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v5

    aget v5, v5, v4

    sub-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v7, v5, v6

    if-gez v7, :cond_0

    .line 297
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v5

    array-length v5, v5

    rem-int/2addr v4, v5

    aget v1, v1, v4

    goto :goto_1

    :cond_0
    cmpg-float v6, v5, v3

    if-gez v6, :cond_1

    move v3, v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    cmpl-float v3, v3, v6

    if-ltz v3, :cond_4

    .line 304
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v1

    aget v1, v1, v2

    .line 305
    :goto_2
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_4

    .line 306
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v3

    aget v3, v3, v2

    add-float v4, v0, v6

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3

    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$1100()[F

    move-result-object v0

    aget v1, v0, v2

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 309
    :cond_4
    :goto_3
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v0, v1}, Laurabuyfix/SpeedCapsule;->setSpeed(Ljava/lang/Object;F)V

    .line 310
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->refreshLabel()V

    .line 311
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->bounce()V

    return-void
.end method

.method private refreshLabel()V
    .locals 4

    .line 280
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/SpeedCapsule;->readTimerRemainingMs(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    const-wide/32 v2, 0xea5f

    add-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    .line 282
    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 283
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "m"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->label:Ljava/lang/String;

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/SpeedCapsule;->readSpeed(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v0}, Laurabuyfix/SpeedCapsule;->access$1000(F)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->label:Ljava/lang/String;

    .line 287
    :goto_0
    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->postInvalidate()V

    return-void
.end method


# virtual methods
.method attach(Ljava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 275
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    .line 276
    :cond_0
    invoke-direct {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->refreshLabel()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 325
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 326
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->handler:Landroid/os/Handler;

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 330
    iget-object v0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 331
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 339
    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 340
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->rect:Landroid/graphics/RectF;

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v4, v0, v3

    sub-float v5, v1, v3

    invoke-virtual {v2, v3, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 341
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v2}, Laurabuyfix/SpeedCapsule;->readTimerRemainingMs(Ljava/lang/Object;)J

    move-result-wide v4

    .line 342
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->v50:Ljava/lang/Object;

    invoke-static {v2}, Laurabuyfix/SpeedCapsule;->readSpeed(Ljava/lang/Object;)F

    move-result v2

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gtz v4, :cond_1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    .line 343
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 345
    :goto_1
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->bg:Landroid/graphics/Paint;

    iget-boolean v5, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->dark:Z

    if-eqz v5, :cond_3

    if-eqz v2, :cond_2

    const v5, -0x33e2d4bc    # -4.1200912E7f

    goto :goto_2

    :cond_2
    const v5, -0x4cdddbd5

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    const v5, -0x17170d01

    goto :goto_2

    :cond_4
    const v5, -0x23100d09

    :goto_2
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->rect:Landroid/graphics/RectF;

    mul-float/2addr v1, v3

    iget-object v5, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->bg:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 347
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->stroke:Landroid/graphics/Paint;

    if-eqz v2, :cond_5

    const v5, 0x552e7cf6

    goto :goto_3

    :cond_5
    iget-boolean v5, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->dark:Z

    if-eqz v5, :cond_6

    const v5, 0x33ffffff

    goto :goto_3

    :cond_6
    const/high16 v5, 0x22000000

    :goto_3
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v2, :cond_7

    .line 348
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->stroke:Landroid/graphics/Paint;

    const v5, 0x662e7cf6    # 2.0599922E23f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 349
    :cond_7
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 350
    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    if-eqz v2, :cond_8

    const v2, -0xd1830a

    goto :goto_4

    :cond_8
    iget-boolean v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->dark:Z

    if-eqz v2, :cond_9

    const v2, -0xd0b08

    goto :goto_4

    :cond_9
    const v2, -0xdfdbd5

    :goto_4
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    invoke-virtual {p0}, Laurabuyfix/SpeedCapsule$CapsuleView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->label:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x4

    if-le v5, v6, :cond_a

    const/high16 v5, 0x41200000    # 10.0f

    goto :goto_5

    :cond_a
    const/high16 v5, 0x41380000    # 11.5f

    :goto_5
    invoke-static {v4, v5}, Laurabuyfix/SpeedCapsule$CapsuleView;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 352
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    iget-object v4, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v2, v4

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 353
    iget-object v2, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->label:Ljava/lang/String;

    mul-float/2addr v0, v3

    iget-object p0, p0, Laurabuyfix/SpeedCapsule$CapsuleView;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
