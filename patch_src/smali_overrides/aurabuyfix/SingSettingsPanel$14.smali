.class Laurabuyfix/SingSettingsPanel$14;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

.field final synthetic val$lp:Landroid/widget/LinearLayout$LayoutParams;

.field final synthetic val$targetH:I


# direct methods
.method constructor <init>(Laurabuyfix/SingSettingsPanel;Landroid/widget/LinearLayout$LayoutParams;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 469
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$14;->this$0:Laurabuyfix/SingSettingsPanel;

    iput-object p2, p0, Laurabuyfix/SingSettingsPanel$14;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    iput p3, p0, Laurabuyfix/SingSettingsPanel$14;->val$targetH:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 471
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 472
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$14;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 473
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$14;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SingSettingsPanel$14;->val$lp:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$14;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->access$1500(Laurabuyfix/SingSettingsPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    int-to-float p1, p1

    iget v1, p0, Laurabuyfix/SingSettingsPanel$14;->val$targetH:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 475
    return-void
.end method
