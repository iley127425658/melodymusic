.class Laurabuyfix/AmbientDialogUi$5;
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

    .line 144
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$5;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 2

    .line 146
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setFollowPlayback(Z)V

    .line 147
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$5;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {p1}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
