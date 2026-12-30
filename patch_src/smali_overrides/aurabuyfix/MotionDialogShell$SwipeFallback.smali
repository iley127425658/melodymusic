.class final Laurabuyfix/MotionDialogShell$SwipeFallback;
.super Ljava/lang/Object;
.source "MotionDialogShell.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/MotionDialogShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwipeFallback"
.end annotation


# instance fields
.field private active:Z

.field private final d:Landroid/app/Dialog;

.field private downY:F

.field private final root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 3

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->d:Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 278
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_28

    .line 279
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->downY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v2, 0x42700000    # 60.0f

    invoke-static {p2, v2}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_24

    goto :goto_25

    :cond_24
    move v0, v1

    :goto_25
    iput-boolean v0, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->active:Z

    return v1

    .line 281
    :cond_28
    iget-boolean p1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->active:Z

    if-nez p1, :cond_2d

    return v1

    .line 282
    :cond_2d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_4d

    .line 283
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->downY:F

    sub-float/2addr p1, p2

    const/high16 p2, 0x41200000    # 10.0f

    cmpl-float p2, p1, p2

    if-lez p2, :cond_4c

    .line 284
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result p2

    if-eqz p2, :cond_4c

    iget-object p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_4c
    return v0

    .line 287
    :cond_4d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v0, :cond_8b

    .line 288
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->downY:F

    sub-float/2addr p1, p2

    .line 289
    iput-boolean v1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->active:Z

    .line 290
    iget-object p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr p2, v2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_72

    iget-object p1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->d:Landroid/app/Dialog;

    iget-object p2, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    invoke-static {p1, p2}, Laurabuyfix/MotionDialogShell;->closeDialogAnimated(Landroid/app/Dialog;Landroid/view/View;)V

    return v0

    .line 291
    :cond_72
    iget-object p1, p0, Laurabuyfix/MotionDialogShell$SwipeFallback;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/16 p2, 0xc8

    invoke-static {p2}, Laurabuyfix/MotionFx;->dur(I)I

    move-result p2

    int-to-long v2, p2

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_8b
    return v1
.end method
