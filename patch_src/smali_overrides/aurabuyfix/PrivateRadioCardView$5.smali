.class Laurabuyfix/PrivateRadioCardView$5;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioCardView;->animateSwipeRelease(ZIFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioCardView;

.field final synthetic val$sEx:F

.field final synthetic val$sOff:F


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView;FF)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 589
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$5;->this$0:Laurabuyfix/PrivateRadioCardView;

    iput p2, p0, Laurabuyfix/PrivateRadioCardView$5;->val$sOff:F

    iput p3, p0, Laurabuyfix/PrivateRadioCardView$5;->val$sEx:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 591
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 592
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$5;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$5;->val$sOff:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    # setter for: Laurabuyfix/PrivateRadioCardView;->discOffsetX:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$402(Laurabuyfix/PrivateRadioCardView;F)F

    .line 593
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$5;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v0, p0, Laurabuyfix/PrivateRadioCardView$5;->val$sEx:F

    mul-float/2addr v0, v2

    # setter for: Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F
    invoke-static {p1, v0}, Laurabuyfix/PrivateRadioCardView;->access$502(Laurabuyfix/PrivateRadioCardView;F)F

    .line 594
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$5;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-virtual {p1}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method
