.class final Laurabuyfix/MotionDialogShell$DragContainer;
.super Landroid/widget/FrameLayout;
.source "MotionDialogShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MotionDialogShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DragContainer"
.end annotation


# instance fields
.field private animTarget:Landroid/view/View;

.field private final dialog:Landroid/app/Dialog;

.field private downX:F

.field private downY:F

.field private intercepted:Z

.field private scrollable:Z

.field private final slop:I

.field private tracking:Z

.field private vt:Landroid/view/VelocityTracker;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Dialog;)V
    .registers 3

    .line 187
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 188
    iput-object p2, p0, Laurabuyfix/MotionDialogShell$DragContainer;->dialog:Landroid/app/Dialog;

    .line 189
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->slop:I

    const/4 p1, 0x0

    .line 190
    invoke-virtual {p0, p1}, Laurabuyfix/MotionDialogShell$DragContainer;->setBackgroundColor(I)V

    return-void
.end method

.method private recycleVt()V
    .registers 2

    .line 267
    iget-object v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    :cond_a
    return-void
.end method

.method private target()Landroid/view/View;
    .registers 2

    .line 196
    iget-object v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->animTarget:Landroid/view/View;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    move-object v0, p0

    :goto_6
    return-object v0
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 199
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_25

    .line 201
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    .line 202
    iput-boolean v1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->tracking:Z

    .line 203
    iput-boolean v2, p0, Laurabuyfix/MotionDialogShell$DragContainer;->intercepted:Z

    .line 204
    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->recycleVt()V

    .line 205
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    .line 206
    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return v2

    .line 209
    :cond_25
    iget-boolean v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->tracking:Z

    if-nez v3, :cond_2a

    return v2

    .line 210
    :cond_2a
    iget-object v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    if-eqz v3, :cond_31

    invoke-virtual {v3, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_31
    const/4 v3, 0x2

    if-ne v0, v3, :cond_96

    .line 212
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    sub-float/2addr v0, v3

    .line 213
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downX:F

    sub-float/2addr p1, v3

    .line 214
    invoke-virtual {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v3, v4}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    .line 215
    iget v4, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    cmpg-float v4, v4, v3

    if-lez v4, :cond_60

    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object v4

    # invokes: Laurabuyfix/MotionDialogShell;->atScrollTop(Landroid/view/View;)Z
    invoke-static {v4}, Laurabuyfix/MotionDialogShell;->access$000(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_5e

    goto :goto_60

    :cond_5e
    move v4, v2

    goto :goto_61

    :cond_60
    :goto_60
    move v4, v1

    .line 216
    :goto_61
    iget-boolean v5, p0, Laurabuyfix/MotionDialogShell$DragContainer;->scrollable:Z

    if-eqz v5, :cond_76

    iget v5, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    cmpl-float v3, v5, v3

    if-lez v3, :cond_76

    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object v3

    # invokes: Laurabuyfix/MotionDialogShell;->atScrollTop(Landroid/view/View;)Z
    invoke-static {v3}, Laurabuyfix/MotionDialogShell;->access$000(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_76

    move v4, v2

    .line 217
    :cond_76
    iget-boolean v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->intercepted:Z

    if-nez v3, :cond_9d

    iget v3, p0, Laurabuyfix/MotionDialogShell$DragContainer;->slop:I

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_9d

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr p1, v3

    cmpl-float p1, v0, p1

    if-lez p1, :cond_9d

    if-eqz v4, :cond_9d

    .line 218
    iput-boolean v1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->intercepted:Z

    return v1

    :cond_96
    if-eq v0, v1, :cond_9b

    const/4 p1, 0x3

    if-ne v0, p1, :cond_9d

    .line 222
    :cond_9b
    iput-boolean v2, p0, Laurabuyfix/MotionDialogShell$DragContainer;->tracking:Z

    :cond_9d
    return v2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 228
    iget-boolean v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->intercepted:Z

    if-nez v0, :cond_9

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 229
    :cond_9
    iget-object v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_10

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 230
    :cond_10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_49

    .line 232
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    sub-float/2addr p1, v0

    cmpl-float v0, p1, v2

    if-ltz v0, :cond_25

    goto :goto_29

    :cond_25
    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v0

    .line 234
    :goto_29
    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result v0

    if-eqz v0, :cond_3b

    cmpl-float v0, p1, v2

    if-lez v0, :cond_37

    const v0, 0x3eb33333    # 0.35f

    goto :goto_3a

    :cond_37
    const v0, 0x3dcccccd    # 0.1f

    :goto_3a
    mul-float/2addr p1, v0

    .line 235
    :cond_3b
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v0

    if-nez v0, :cond_48

    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_48
    return v3

    :cond_49
    if-eq v0, v3, :cond_50

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4f

    goto :goto_50

    :cond_4f
    return v3

    .line 239
    :cond_50
    :goto_50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->downY:F

    sub-float/2addr p1, v1

    .line 241
    iget-object v1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_6a

    const/16 v4, 0x3e8

    .line 242
    invoke-virtual {v1, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 243
    iget-object v1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v1, v4

    goto :goto_6b

    :cond_6a
    move v1, v2

    .line 245
    :goto_6b
    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v5, v4, v2

    if-gtz v5, :cond_7d

    .line 246
    invoke-virtual {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->getHeight()I

    move-result v4

    int-to-float v4, v4

    :cond_7d
    const/4 v5, 0x0

    if-ne v0, v3, :cond_97

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v4, v0

    cmpl-float v0, p1, v4

    if-gez v0, :cond_8e

    const v0, 0x3f99999a    # 1.2f

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_97

    .line 247
    :cond_8e
    iget v0, p0, Laurabuyfix/MotionDialogShell$DragContainer;->slop:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_97

    move p1, v3

    goto :goto_98

    :cond_97
    move p1, v5

    .line 248
    :goto_98
    iput-boolean v5, p0, Laurabuyfix/MotionDialogShell$DragContainer;->tracking:Z

    .line 249
    iput-boolean v5, p0, Laurabuyfix/MotionDialogShell$DragContainer;->intercepted:Z

    .line 250
    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->recycleVt()V

    if-eqz p1, :cond_ab

    .line 252
    iget-object p1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Laurabuyfix/MotionDialogShell;->closeDialogAnimated(Landroid/app/Dialog;Landroid/view/View;)V

    goto :goto_d0

    .line 254
    :cond_ab
    invoke-direct {p0}, Laurabuyfix/MotionDialogShell$DragContainer;->target()Landroid/view/View;

    move-result-object p1

    .line 255
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 256
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Laurabuyfix/MotionFx;->SPRING_SOFT:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_d0

    .line 258
    :cond_cd
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationY(F)V

    :goto_d0
    return v3
.end method

.method setAnimTarget(Landroid/view/View;)V
    .registers 2

    .line 194
    iput-object p1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->animTarget:Landroid/view/View;

    return-void
.end method

.method setScrollable(Z)V
    .registers 2

    .line 193
    iput-boolean p1, p0, Laurabuyfix/MotionDialogShell$DragContainer;->scrollable:Z

    return-void
.end method
