.class Laurabuyfix/OobeFlowView$11;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->registerBackCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFlowView;

.field final synthetic val$wPx:F


# direct methods
.method constructor <init>(Laurabuyfix/OobeFlowView;F)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 649
    iput-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    iput p2, p0, Laurabuyfix/OobeFlowView$11;->val$wPx:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 651

    if-eqz p2, :ng_skip_ov11
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "equals"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_eq_ov11
    const/4 v1, 0x0
    if-eqz p3, :ng_ea_ov11
    array-length v2, p3
    if-lez v2, :ng_ea_ov11
    aget-object v1, p3, v1
    :ng_ea_ov11
    if-ne p1, v1, :ng_ef_ov11
    const/4 v1, 0x1
    goto :ng_er_ov11
    :ng_ef_ov11
    const/4 v1, 0x0
    :ng_er_ov11
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
    :ng_not_eq_ov11
    const-string v1, "hashCode"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_hc_ov11
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    return-object v0
    :ng_not_hc_ov11
    const-string v1, "toString"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :ng_skip_ov11
    const-string v0, "AuraProxy"
    return-object v0
    :ng_skip_ov11
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 653
    :try_start_5
    const-string v0, "onBackInvoked"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 654
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->back()V

    goto/16 :goto_ae

    .line 655
    :cond_14
    const-string v0, "onBackStarted"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 656
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    # setter for: Laurabuyfix/OobeFlowView;->mBackBaseTx:F
    invoke-static {p1, v1}, Laurabuyfix/OobeFlowView;->access$202(Laurabuyfix/OobeFlowView;F)F

    .line 657
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    goto/16 :goto_ae

    .line 658
    :cond_2d
    const-string v0, "onBackProgressed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_81

    if-eqz p3, :cond_81

    array-length v0, p3

    if-lez v0, :cond_81

    const/4 p1, 0x0

    .line 660
    aget-object p1, p3, p1
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_ae

    const/high16 p3, 0x3f000000    # 0.5f

    .line 662
    :try_start_41
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getProgress"

    invoke-virtual {v0, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 663
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_5a

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1
    :try_end_59
    .catchall {:try_start_41 .. :try_end_59} :catchall_5a

    move p3, p1

    .line 665
    :catchall_5a
    :cond_5a
    :try_start_5a
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    iget v0, p0, Laurabuyfix/OobeFlowView$11;->val$wPx:F

    mul-float/2addr v0, p3

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->setTranslationX(F)V

    .line 666
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    const v0, 0x3d0f5c29    # 0.035f

    mul-float/2addr v0, p3

    sub-float v0, v2, v0

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->setScaleX(F)V

    .line 667
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->setScaleY(F)V

    .line 668
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr p3, v0

    sub-float/2addr v2, p3

    invoke-virtual {p1, v2}, Laurabuyfix/OobeFlowView;->setAlpha(F)V

    goto :goto_ae

    .line 669
    :cond_81
    const-string p3, "onBackCancelled"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 670
    iget-object p1, p0, Laurabuyfix/OobeFlowView$11;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    .line 671
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p3, Laurabuyfix/OobeFlowView;->EASE_EMPH:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_ae
    .catchall {:try_start_5a .. :try_end_ae} :catchall_ae

    :catchall_ae
    :cond_ae
    :goto_ae
    return-object p2
.end method
