.class final Laurabuyfix/BuyAnim$2;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->animateP(Landroid/view/View;FFJLandroid/view/animation/Interpolator;ZLjava/lang/Runnable;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$forEnter:Z

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Z)V
    .locals 0

    .line 333
    iput-object p1, p0, Laurabuyfix/BuyAnim$2;->val$root:Landroid/view/View;

    iput-boolean p2, p0, Laurabuyfix/BuyAnim$2;->val$forEnter:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 336
    :try_start_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    .line 337
    iget-object v0, p0, Laurabuyfix/BuyAnim$2;->val$root:Landroid/view/View;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-boolean p0, p0, Laurabuyfix/BuyAnim$2;->val$forEnter:Z

    invoke-static {v0, p1, p0}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
