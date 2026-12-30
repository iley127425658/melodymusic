.class Laurabuyfix/AmbientDialogUi$4;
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

.field final synthetic val$volVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$4;->val$volVal:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$4;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanging(F)V
    .registers 4

    .line 130
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$4;->val$volVal:Landroid/widget/TextView;

    # invokes: Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;
    invoke-static {p1}, Laurabuyfix/AmbientDialogUi;->access$200(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setMasterVolume(F)V

    return-void
.end method

.method public onFinished()V
    .registers 2

    .line 133
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$4;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
