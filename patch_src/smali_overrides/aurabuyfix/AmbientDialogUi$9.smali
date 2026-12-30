.class Laurabuyfix/AmbientDialogUi$9;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$afterChange:Ljava/lang/Runnable;

.field final synthetic val$li:I

.field final synthetic val$valRef:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;ILjava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 232
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$9;->val$valRef:Landroid/widget/TextView;

    iput p2, p0, Laurabuyfix/AmbientDialogUi$9;->val$li:I

    iput-object p3, p0, Laurabuyfix/AmbientDialogUi$9;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanging(F)V
    .registers 4

    .line 234
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$9;->val$valRef:Landroid/widget/TextView;

    # invokes: Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;
    invoke-static {p1}, Laurabuyfix/AmbientDialogUi;->access$200(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    iget v0, p0, Laurabuyfix/AmbientDialogUi$9;->val$li:I

    invoke-static {v0, p1}, Laurabuyfix/AmbientSynth;->setLayer(IF)V

    return-void
.end method

.method public onFinished()V
    .registers 2

    .line 237
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$9;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
