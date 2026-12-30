.class Laurabuyfix/AmbientDialogUi$8;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(ILjava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput p1, p0, Laurabuyfix/AmbientDialogUi$8;->val$idx:I

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$8;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 202
    :try_start_0
    iget p1, p0, Laurabuyfix/AmbientDialogUi$8;->val$idx:I

    invoke-static {p1}, Laurabuyfix/AmbientSynth;->applyPreset(I)V

    .line 203
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_f

    const/4 p1, 0x1

    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setEnabled(Z)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_f

    .line 205
    :catchall_f
    :cond_f
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$8;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {p1}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
