.class Laurabuyfix/SingSettingsPanel$15;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SingSettingsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingSettingsPanel;->animateExpand(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SingSettingsPanel;

.field final synthetic val$expanding:Z

.field final synthetic val$lp:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Laurabuyfix/SingSettingsPanel;Landroid/widget/LinearLayout$LayoutParams;Z)V
    .locals 0

    .line 477
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    iput-object p2, p0, Laurabuyfix/SingSettingsPanel$15;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    iput-boolean p3, p0, Laurabuyfix/SingSettingsPanel$15;->val$expanding:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 487
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->access$1600(Laurabuyfix/SingSettingsPanel;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Laurabuyfix/SingSettingsPanel;->access$1602(Laurabuyfix/SingSettingsPanel;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 488
    :cond_0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 479
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->access$1600(Laurabuyfix/SingSettingsPanel;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 480
    :cond_0
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Laurabuyfix/SingSettingsPanel;->access$1602(Laurabuyfix/SingSettingsPanel;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 481
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 482
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$15;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 483
    iget-boolean p1, p0, Laurabuyfix/SingSettingsPanel$15;->val$expanding:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 484
    :cond_1
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$15;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 485
    return-void
.end method
