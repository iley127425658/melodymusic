.class Laurabuyfix/SwipeNext$11;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeNext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V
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

    .line 522
    iput p1, p0, Laurabuyfix/SwipeNext$11;->val$myGen:I

    iput-object p2, p0, Laurabuyfix/SwipeNext$11;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 6

    .line 525
    iget p1, p0, Laurabuyfix/SwipeNext$11;->val$myGen:I

    iget-object v0, p0, Laurabuyfix/SwipeNext$11;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget v0, v0, Laurabuyfix/SwipeNext$Holder;->gen:I

    if-eq p1, v0, :cond_9

    return-void

    .line 526
    :cond_9
    iget-object p1, p0, Laurabuyfix/SwipeNext$11;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/4 v0, 0x0

    iput-object v0, p1, Laurabuyfix/SwipeNext$Holder;->holdAnim:Landroid/animation/ValueAnimator;

    .line 527
    iget-object p1, p0, Laurabuyfix/SwipeNext$11;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {p1}, Laurabuyfix/SwipeNext$Holder;->getOff()F

    move-result v0

    const-wide/16 v1, 0xe6

    iget v3, p0, Laurabuyfix/SwipeNext$11;->val$myGen:I

    # invokes: Laurabuyfix/SwipeNext;->startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V
    invoke-static {p1, v0, v1, v2, v3}, Laurabuyfix/SwipeNext;->access$1400(Laurabuyfix/SwipeNext$Holder;FJI)V

    return-void
.end method
