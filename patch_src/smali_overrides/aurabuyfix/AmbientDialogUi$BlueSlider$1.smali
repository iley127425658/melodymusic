.class Laurabuyfix/AmbientDialogUi$BlueSlider$1;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi$BlueSlider;->setValue(FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AmbientDialogUi$BlueSlider;

.field final synthetic val$diff:F

.field final synthetic val$start:F


# direct methods
.method constructor <init>(Laurabuyfix/AmbientDialogUi$BlueSlider;FF)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSlider;

    iput p2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->val$start:F

    iput p3, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->val$diff:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 556
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSlider;

    # getter for: Laurabuyfix/AmbientDialogUi$BlueSlider;->dragging:Z
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi$BlueSlider;->access$600(Laurabuyfix/AmbientDialogUi$BlueSlider;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 557
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 558
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSlider;

    iget v1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->val$start:F

    iget v2, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->val$diff:F

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Laurabuyfix/AmbientDialogUi$BlueSlider;->value:F
    invoke-static {v0, v1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->access$702(Laurabuyfix/AmbientDialogUi$BlueSlider;F)F

    .line 559
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSlider$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSlider;

    invoke-virtual {p1}, Laurabuyfix/AmbientDialogUi$BlueSlider;->invalidate()V

    :cond_22
    return-void
.end method
