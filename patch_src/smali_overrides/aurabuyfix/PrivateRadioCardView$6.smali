.class Laurabuyfix/PrivateRadioCardView$6;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioCardView;->startSwipeTransition(IFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioCardView;

.field final synthetic val$dir:I

.field final synthetic val$eOut:F

.field final synthetic val$sEx:F

.field final synthetic val$sIn:F

.field final synthetic val$sOut:F


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView;FFFIF)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 624
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    iput p2, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sOut:F

    iput p3, p0, Laurabuyfix/PrivateRadioCardView$6;->val$eOut:F

    iput p4, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sEx:F

    iput p5, p0, Laurabuyfix/PrivateRadioCardView$6;->val$dir:I

    iput p6, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sIn:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 7

    .line 626
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 627
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sOut:F

    iget v2, p0, Laurabuyfix/PrivateRadioCardView$6;->val$eOut:F

    sub-float/2addr v2, v1

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$602(Laurabuyfix/PrivateRadioCardView;F)F

    .line 628
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sEx:F

    iget v2, p0, Laurabuyfix/PrivateRadioCardView$6;->val$dir:I

    int-to-float v2, v2

    const/high16 v3, 0x42480000    # 50.0f

    mul-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$702(Laurabuyfix/PrivateRadioCardView;F)F

    .line 629
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sIn:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, p1

    mul-float/2addr v1, v3

    # setter for: Laurabuyfix/PrivateRadioCardView;->discOffsetX:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$402(Laurabuyfix/PrivateRadioCardView;F)F

    .line 630
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    iget v1, p0, Laurabuyfix/PrivateRadioCardView$6;->val$sEx:F

    iget v3, p0, Laurabuyfix/PrivateRadioCardView$6;->val$dir:I

    int-to-float v3, v3

    const/high16 v4, 0x42340000    # 45.0f

    mul-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v1, v3

    # setter for: Laurabuyfix/PrivateRadioCardView;->swipeExtraDeg:F
    invoke-static {v0, v1}, Laurabuyfix/PrivateRadioCardView;->access$502(Laurabuyfix/PrivateRadioCardView;F)F

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_5f

    .line 632
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    const/4 v0, 0x0

    # setter for: Laurabuyfix/PrivateRadioCardView;->outDiscActive:Z
    invoke-static {p1, v0}, Laurabuyfix/PrivateRadioCardView;->access$802(Laurabuyfix/PrivateRadioCardView;Z)Z

    .line 633
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    const/4 v1, 0x0

    # setter for: Laurabuyfix/PrivateRadioCardView;->outDiscOffsetX:F
    invoke-static {p1, v1}, Laurabuyfix/PrivateRadioCardView;->access$602(Laurabuyfix/PrivateRadioCardView;F)F

    .line 634
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    # setter for: Laurabuyfix/PrivateRadioCardView;->outDiscExtraDeg:F
    invoke-static {p1, v1}, Laurabuyfix/PrivateRadioCardView;->access$702(Laurabuyfix/PrivateRadioCardView;F)F

    .line 635
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    # setter for: Laurabuyfix/PrivateRadioCardView;->discOffsetX:F
    invoke-static {p1, v1}, Laurabuyfix/PrivateRadioCardView;->access$402(Laurabuyfix/PrivateRadioCardView;F)F

    .line 636
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    # setter for: Laurabuyfix/PrivateRadioCardView;->hasInDiscColor:Z
    invoke-static {p1, v0}, Laurabuyfix/PrivateRadioCardView;->access$902(Laurabuyfix/PrivateRadioCardView;Z)Z

    .line 638
    :cond_5f
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$6;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-virtual {p1}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method
