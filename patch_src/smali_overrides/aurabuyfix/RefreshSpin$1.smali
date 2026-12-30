.class final Laurabuyfix/RefreshSpin$1;
.super Ljava/lang/Object;
.source "RefreshSpin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/RefreshSpin;->startSpin(Laurabuyfix/RefreshSpin$SpinObj;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$so:Laurabuyfix/RefreshSpin$SpinObj;


# direct methods
.method constructor <init>(Laurabuyfix/RefreshSpin$SpinObj;)V
    .locals 0

    .line 93
    iput-object p1, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 96
    :try_start_0
    iget-object v0, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object v0, v0, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object v0, v0, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 98
    :cond_0
    iget-object v0, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget v0, v0, Laurabuyfix/RefreshSpin$SpinObj;->deg:F

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    add-float/2addr v0, v1

    rem-float/2addr v0, v1

    .line 99
    iget-object v2, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iput v0, v2, Laurabuyfix/RefreshSpin$SpinObj;->deg:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 100
    :try_start_1
    iget-object v2, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object v2, v2, Laurabuyfix/RefreshSpin$SpinObj;->state:Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v2, v3}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    :catchall_0
    :try_start_2
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    add-float/2addr v1, v0

    const/4 v4, 0x1

    aput v1, v2, v4

    .line 102
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 103
    iget-object v2, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iput-object v1, v2, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v5, 0x1a4

    .line 104
    invoke-virtual {v1, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 105
    new-instance v2, Landroid/view/animation/PathInterpolator;

    const v5, 0x3e4ccccd    # 0.2f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3ecccccd    # 0.4f

    const/4 v8, 0x0

    invoke-direct {v2, v7, v8, v5, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-array v2, v4, [Z

    aput-boolean v3, v2, v3

    .line 107
    new-instance v3, Laurabuyfix/RefreshSpin$1$1;

    invoke-direct {v3, p0}, Laurabuyfix/RefreshSpin$1$1;-><init>(Laurabuyfix/RefreshSpin$1;)V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 114
    new-instance v3, Laurabuyfix/RefreshSpin$1$2;

    invoke-direct {v3, p0, v2, v1, v0}, Laurabuyfix/RefreshSpin$1$2;-><init>(Laurabuyfix/RefreshSpin$1;[ZLandroid/animation/ValueAnimator;F)V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 124
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method
