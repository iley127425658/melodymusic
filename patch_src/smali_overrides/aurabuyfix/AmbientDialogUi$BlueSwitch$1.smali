.class Laurabuyfix/AmbientDialogUi$BlueSwitch$1;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AmbientDialogUi$BlueSwitch;


# direct methods
.method constructor <init>(Laurabuyfix/AmbientDialogUi$BlueSwitch;)V
    .registers 2

    .line 470
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 472
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Laurabuyfix/AmbientDialogUi$BlueSwitch;->t:F
    invoke-static {v0, p1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->access$502(Laurabuyfix/AmbientDialogUi$BlueSwitch;F)F

    .line 473
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$BlueSwitch$1;->this$0:Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-virtual {p1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->invalidate()V

    return-void
.end method
