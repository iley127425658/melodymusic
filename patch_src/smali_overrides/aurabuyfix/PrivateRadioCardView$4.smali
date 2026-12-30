.class Laurabuyfix/PrivateRadioCardView$4;
.super Ljava/lang/Object;
.source "PrivateRadioCardView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioCardView;->syncSpin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioCardView;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioCardView;)V
    .registers 2

    .line 471
    iput-object p1, p0, Laurabuyfix/PrivateRadioCardView$4;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 473
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    .line 474
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_13

    .line 475
    iget-object v0, p0, Laurabuyfix/PrivateRadioCardView$4;->this$0:Laurabuyfix/PrivateRadioCardView;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Laurabuyfix/PrivateRadioCardView;->rotDeg:F
    invoke-static {v0, p1}, Laurabuyfix/PrivateRadioCardView;->access$302(Laurabuyfix/PrivateRadioCardView;F)F

    .line 477
    :cond_13
    iget-object p1, p0, Laurabuyfix/PrivateRadioCardView$4;->this$0:Laurabuyfix/PrivateRadioCardView;

    invoke-virtual {p1}, Laurabuyfix/PrivateRadioCardView;->invalidate()V

    return-void
.end method
