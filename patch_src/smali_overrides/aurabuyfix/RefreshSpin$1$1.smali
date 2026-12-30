.class Laurabuyfix/RefreshSpin$1$1;
.super Ljava/lang/Object;
.source "RefreshSpin.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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


# direct methods
.method constructor <init>(Laurabuyfix/RefreshSpin$1;)V
    .locals 0

    .line 107
    iput-object p1, p0, Laurabuyfix/RefreshSpin$1$1;->this$0:Laurabuyfix/RefreshSpin$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 109
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 110
    iget-object v0, p0, Laurabuyfix/RefreshSpin$1$1;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object v0, v0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iput p1, v0, Laurabuyfix/RefreshSpin$SpinObj;->deg:F

    .line 111
    :try_start_0
    iget-object p0, p0, Laurabuyfix/RefreshSpin$1$1;->this$0:Laurabuyfix/RefreshSpin$1;

    iget-object p0, p0, Laurabuyfix/RefreshSpin$1;->val$so:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object p0, p0, Laurabuyfix/RefreshSpin$SpinObj;->state:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
