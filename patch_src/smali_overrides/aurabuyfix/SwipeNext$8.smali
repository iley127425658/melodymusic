.class Laurabuyfix/SwipeNext$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeNext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/SwipeNext$Holder;

.field final synthetic val$myGen:I


# direct methods
.method constructor <init>(ILaurabuyfix/SwipeNext$Holder;)V
    .registers 3

    .line 467
    iput p1, p0, Laurabuyfix/SwipeNext$8;->val$myGen:I

    iput-object p2, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .line 479
    iget-object v0, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget-object v0, v0, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    if-ne v0, p1, :cond_b

    iget-object p1, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/4 v0, 0x0

    iput-object v0, p1, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    :cond_b
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 470
    iget p1, p0, Laurabuyfix/SwipeNext$8;->val$myGen:I

    iget-object v0, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget v0, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    if-ne p1, v0, :cond_19

    .line 471
    iget-object p1, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Laurabuyfix/SwipeNext$Holder;->setOff(F)V

    .line 472
    iget-object p1, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    .line 473
    iget-object p1, p0, Laurabuyfix/SwipeNext$8;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/4 v0, 0x0

    iput-object v0, p1, Laurabuyfix/SwipeNext$Holder;->anim:Landroid/animation/ValueAnimator;

    :cond_19
    return-void
.end method
