.class final Laurabuyfix/BuyAnim$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BuyAnim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field private finishedOnce:Z

.field final synthetic val$endRun:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 341
    iput-object p1, p0, Laurabuyfix/BuyAnim$3;->val$endRun:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 342
    iput-boolean p1, p0, Laurabuyfix/BuyAnim$3;->finishedOnce:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    .line 343
    iput-boolean p1, p0, Laurabuyfix/BuyAnim$3;->finishedOnce:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 345
    iget-boolean v0, p0, Laurabuyfix/BuyAnim$3;->finishedOnce:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 346
    iput-boolean v0, p0, Laurabuyfix/BuyAnim$3;->finishedOnce:Z

    .line 347
    invoke-static {}, Laurabuyfix/BuyAnim;->access$200()Landroid/animation/ValueAnimator;

    move-result-object v0

    if-ne v0, p1, :cond_1

    const/4 p1, 0x0

    invoke-static {p1}, Laurabuyfix/BuyAnim;->access$202(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 348
    :cond_1
    iget-object p0, p0, Laurabuyfix/BuyAnim$3;->val$endRun:Ljava/lang/Runnable;

    if-eqz p0, :cond_2

    .line 349
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method
