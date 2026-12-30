.class Laurabuyfix/AmbientDialogUi$2;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;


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


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$2;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 2

    .line 101
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setEnabled(Z)V

    if-eqz p1, :cond_f

    .line 102
    invoke-static {}, Laurabuyfix/AmbientSynth;->hasAnyLevel()Z

    move-result p1

    if-nez p1, :cond_f

    const/4 p1, 0x0

    .line 103
    :try_start_c
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->applyPreset(I)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    .line 105
    :catchall_f
    :cond_f
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$2;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {p1}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
