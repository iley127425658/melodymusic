.class Laurabuyfix/NativeBackFx$2;
.super Ljava/lang/Object;
.source "NativeBackFx.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeBackFx;->attachDialogBack(Landroid/app/Dialog;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$closeAction:Ljava/lang/Runnable;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$panel:Landroid/view/View;

.field final synthetic val$startProgress:[F


# direct methods
.method constructor <init>([FLandroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$startProgress:[F

    iput-object p2, p0, Laurabuyfix/NativeBackFx$2;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    iput-object p4, p0, Laurabuyfix/NativeBackFx$2;->val$closeAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 71
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 73
    :try_start_5
    const-string v1, "equals"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    if-eqz p3, :cond_1e

    array-length v1, p3

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1e

    aget-object p2, p3, v2

    if-ne p1, p2, :cond_19

    move v2, v3

    :cond_19
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 74
    :cond_1e
    const-string v1, "hashCode"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 75
    :cond_2f
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    const-string p1, "MotionBackCallback"

    return-object p1

    .line 76
    :cond_3a
    const-string p1, "onBackProgressed"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_ad

    .line 77
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result p1

    if-eqz p1, :cond_ac

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x22

    if-lt p1, p2, :cond_ac

    if-eqz p3, :cond_ac

    array-length p1, p3

    if-lez p1, :cond_ac

    aget-object p1, p3, v2

    if-eqz p1, :cond_ac

    .line 79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string p3, "getProgress"

    invoke-virtual {p2, p3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 80
    iget-object p2, p0, Laurabuyfix/NativeBackFx$2;->val$startProgress:[F

    aput p1, p2, v2

    .line 81
    iget-object p2, p0, Laurabuyfix/NativeBackFx$2;->val$ctx:Landroid/content/Context;

    invoke-static {p2}, Laurabuyfix/NativeBackFx;->maxProgressRatio(Landroid/content/Context;)F

    move-result p2

    .line 82
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 83
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    # invokes: Laurabuyfix/NativeBackFx;->progressScaleFactor(F)F
    invoke-static {p1}, Laurabuyfix/NativeBackFx;->access$100(F)F

    move-result v2

    mul-float/2addr v2, p2

    sub-float v2, v1, v2

    invoke-virtual {p3, v2}, Landroid/view/View;->setScaleX(F)V

    .line 84
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    # invokes: Laurabuyfix/NativeBackFx;->progressScaleFactor(F)F
    invoke-static {p1}, Laurabuyfix/NativeBackFx;->access$100(F)F

    move-result v2

    mul-float/2addr v2, p2

    sub-float v2, v1, v2

    invoke-virtual {p3, v2}, Landroid/view/View;->setScaleY(F)V

    .line 85
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v2, p1

    sub-float/2addr v1, v2

    invoke-virtual {p3, v1}, Landroid/view/View;->setAlpha(F)V

    .line 86
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    neg-float p2, p2

    mul-float/2addr p2, p1

    const/high16 p1, 0x43200000    # 160.0f

    mul-float/2addr p2, p1

    invoke-virtual {p3, p2}, Landroid/view/View;->setTranslationX(F)V

    :cond_ac
    return-object v0

    .line 90
    :cond_ad
    const-string p1, "onBackCancelled"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_104

    const/16 p1, 0xb4

    .line 91
    invoke-static {p1}, Laurabuyfix/MotionFx;->dur(I)I

    move-result p1

    int-to-float p1, p1

    const/4 p2, 0x0

    cmpg-float p3, p1, p2

    if-gtz p3, :cond_d6

    .line 93
    iget-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_103

    .line 95
    :cond_d6
    iget-object p3, p0, Laurabuyfix/NativeBackFx$2;->val$panel:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    float-to-long v1, p1

    .line 96
    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result p2

    if-eqz p2, :cond_fa

    sget-object p2, Laurabuyfix/MotionFx;->SPRING_SOFT:Landroid/view/animation/Interpolator;

    goto :goto_fc

    :cond_fa
    sget-object p2, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    :goto_fc
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_103
    return-object v0

    .line 100
    :cond_104
    const-string p1, "onBackInvoked"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_111

    .line 101
    iget-object p1, p0, Laurabuyfix/NativeBackFx$2;->val$closeAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_111
    .catchall {:try_start_5 .. :try_end_111} :catchall_111

    :catchall_111
    :cond_111
    return-object v0
.end method
