.class Laurabuyfix/PrivateRadioCardView$1;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioCardView;->animatePlayMorph(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioCardView;

.field final synthetic val$start:F

.field final synthetic val$target:F


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView;FF)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$1;->this$0:Laurabuyfix/PrivateRadioCardView;

    iput p2, p0, Laurabuyfix/PrivateRadioCardView$1;->val$start:F

    iput p3, p0, Laurabuyfix/PrivateRadioCardView$1;->val$target:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 217
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 218
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$1;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$1;->val$start:F

    iget v2, p0, Laurabuyfix/PrivateRadioCardView$1;->val$target:F

    sub-float/2addr v2, v1

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Laurabuyfix/PrivateRadioCardView;->morphT:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$002(Laurabuyfix/PrivateRadioCardView;F)F

    .line 219
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$1;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-virtual {p1}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method
