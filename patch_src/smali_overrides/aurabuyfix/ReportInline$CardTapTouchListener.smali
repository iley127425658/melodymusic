.class final Laurabuyfix/ReportInline$CardTapTouchListener;
.super Ljava/lang/Object;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportInline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CardTapTouchListener"
.end annotation


# instance fields
.field private downAt:J

.field private downX:F

.field private downY:F

.field private moved:Z

.field private final ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/ReportInline$CardInlineBox;",
            ">;"
        }
    .end annotation
.end field

.field private final touchSlop:I

.field private tracking:Z


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$CardInlineBox;)V
    .locals 1

    .line 319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 320
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->ref:Ljava/lang/ref/WeakReference;

    .line 322
    :try_start_0
    invoke-virtual {p1}, Laurabuyfix/ReportInline$CardInlineBox;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/16 p1, 0x20

    :goto_0
    const/16 v0, 0x18

    .line 324
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->touchSlop:I

    return-void
.end method


# virtual methods
.method feed(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method feedLegacy(Landroid/view/MotionEvent;)V
    .locals 7

    .line 333
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/ReportInline$CardInlineBox;

    if-eqz v0, :cond_5

    .line 334
    invoke-virtual {v0}, Laurabuyfix/ReportInline$CardInlineBox;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 335
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 337
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downX:F

    .line 338
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downY:F

    .line 339
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downAt:J

    .line 340
    iput-boolean v2, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->moved:Z

    .line 341
    iget p1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downX:F

    iget v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downY:F

    invoke-virtual {v0, p1, v1}, Laurabuyfix/ReportInline$CardInlineBox;->inCardTapZone(FF)Z

    move-result p1

    iput-boolean p1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->tracking:Z

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v1, v3, :cond_2

    .line 343
    iget-boolean v0, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->tracking:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->moved:Z

    if-nez v0, :cond_5

    .line 344
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downY:F

    sub-float/2addr p1, v1

    mul-float/2addr v0, v0

    mul-float/2addr p1, p1

    add-float/2addr v0, p1

    .line 345
    iget p1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->touchSlop:I

    mul-int/2addr p1, p1

    int-to-float p1, p1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_5

    iput-boolean v4, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->moved:Z

    goto :goto_0

    :cond_2
    if-ne v1, v4, :cond_4

    .line 348
    iget-boolean v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->tracking:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->moved:Z

    if-nez v1, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->downAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x226

    cmp-long v1, v3, v5

    if-gez v1, :cond_3

    .line 349
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Laurabuyfix/ReportInline$CardInlineBox;->inCardTapZone(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 350
    invoke-static {}, Laurabuyfix/ReportNav;->open()V

    .line 353
    :cond_3
    iput-boolean v2, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->tracking:Z

    goto :goto_0

    :cond_4
    const/4 p1, 0x3

    if-ne v1, p1, :cond_5

    .line 355
    iput-boolean v2, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->tracking:Z

    .line 356
    iput-boolean v4, p0, Laurabuyfix/ReportInline$CardTapTouchListener;->moved:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_5
    :goto_0
    return-void
.end method
