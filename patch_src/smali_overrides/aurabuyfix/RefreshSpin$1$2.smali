.class Laurabuyfix/RefreshSpin$1$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RefreshSpin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/RefreshSpin$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/RefreshSpin$1;

.field final synthetic val$a:Landroid/animation/ValueAnimator;

.field final synthetic val$cancelled:[Z

.field final synthetic val$startDeg:F


# direct methods
.method constructor <init>(Laurabuyfix/RefreshSpin$1;[ZLandroid/animation/ValueAnimator;F)V
    .locals 0

    .line 114
    iput-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->this$0:Laurabuyfix/RefreshSpin$1;

    iput-object p2, p0, Laurabuyfix/RefreshSpin$1$2;->val$cancelled:[Z

    iput-object p3, p0, Laurabuyfix/RefreshSpin$1$2;->val$a:Landroid/animation/ValueAnimator;

    iput p4, p0, Laurabuyfix/RefreshSpin$1$2;->val$startDeg:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 115
    iget-object p0, p0, Laurabuyfix/RefreshSpin$1$2;->val$cancelled:[Z

    const/4 p1, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p0, p1

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 117
    iget-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Laurabuyfix/RefreshSpin$1$2;->val$a:Landroid/animation/ValueAnimator;

    if-eq p1, v0, :cond_0

    return-void

    .line 118
    :cond_0
    iget-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    const/4 v0, 0x0

    iput-object v0, p1, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    .line 119
    iget-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->val$cancelled:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_1

    return-void

    .line 120
    :cond_1
    iget-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget v0, p0, Laurabuyfix/RefreshSpin$1$2;->val$startDeg:F

    iput v0, p1, Laurabuyfix/RefreshSpin$SpinObj;->deg:F

    .line 121
    :try_start_0
    iget-object p1, p0, Laurabuyfix/RefreshSpin$1$2;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object p1, p1, Laurabuyfix/RefreshSpin$SpinObj;->state:Ljava/lang/Object;

    iget p0, p0, Laurabuyfix/RefreshSpin$1$2;->val$startDeg:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p1, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
