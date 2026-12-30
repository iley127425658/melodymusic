.class Laurabuyfix/ScrollFeel$1;
.super Ljava/lang/Object;
.source "ScrollFeel.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ScrollFeel;->attachScroll(Landroid/widget/ScrollView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downY:F

.field private edge:Z

.field private sign:F

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Landroid/widget/ScrollView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    const/4 p1, 0x0

    .line 48
    :try_start_1
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 49
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 50
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result p2

    cmpl-float p2, p2, v1

    if-eqz p2, :cond_1c

    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->setTranslationY(F)V

    :cond_1c
    return p1

    .line 53
    :cond_1d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    if-nez v0, :cond_33

    .line 55
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Laurabuyfix/ScrollFeel$1;->downY:F

    iput-boolean p1, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    .line 56
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    goto/16 :goto_ec

    :cond_33
    const/4 v3, 0x1

    if-ne v0, v2, :cond_a7

    .line 58
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v0, p0, Laurabuyfix/ScrollFeel$1;->downY:F

    sub-float/2addr p2, v0

    .line 59
    iget-object v0, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    .line 60
    iget-boolean v1, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    if-nez v1, :cond_8c

    .line 61
    iget-object v1, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_6e

    iget-object v1, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    if-gtz v1, :cond_6e

    iput-boolean v3, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Laurabuyfix/ScrollFeel$1;->sign:F

    goto :goto_8c

    .line 62
    :cond_6e
    iget-object v1, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_8c

    iget-object v1, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v1

    if-nez v1, :cond_8c

    iput-boolean v3, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Laurabuyfix/ScrollFeel$1;->sign:F

    .line 64
    :cond_8c
    :goto_8c
    iget-boolean v1, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    if-eqz v1, :cond_ec

    .line 65
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr p2, v1

    cmpl-float v1, p2, v0

    if-lez v1, :cond_9d

    goto :goto_9e

    :cond_9d
    move v0, p2

    .line 67
    :goto_9e
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    iget v1, p0, Laurabuyfix/ScrollFeel$1;->sign:F

    mul-float/2addr v1, v0

    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->setTranslationY(F)V

    goto :goto_ec

    :cond_a7
    if-eq v0, v3, :cond_ac

    const/4 p2, 0x3

    if-ne v0, p2, :cond_ec

    .line 70
    :cond_ac
    iget-boolean p2, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    if-nez p2, :cond_ba

    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result p2

    cmpl-float p2, p2, v1

    if-eqz p2, :cond_e5

    .line 71
    :cond_ba
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result p2

    if-eqz p2, :cond_c3

    const-wide/16 v3, 0x104

    goto :goto_c5

    :cond_c3
    const-wide/16 v3, 0x78

    .line 72
    :goto_c5
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 73
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result v0

    if-eqz v0, :cond_dc

    sget-object v0, Laurabuyfix/MotionFx;->SPRING_SOFT:Landroid/view/animation/Interpolator;

    goto :goto_de

    :cond_dc
    sget-object v0, Laurabuyfix/MotionFx;->EASE_STANDARD:Landroid/view/animation/Interpolator;

    :goto_de
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 75
    :cond_e5
    iput-boolean p1, p0, Laurabuyfix/ScrollFeel$1;->edge:Z

    .line 76
    iget-object p2, p0, Laurabuyfix/ScrollFeel$1;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V
    :try_end_ec
    .catchall {:try_start_1 .. :try_end_ec} :catchall_ec

    :catchall_ec
    :cond_ec
    :goto_ec
    return p1
.end method
