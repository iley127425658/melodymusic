.class Laurabuyfix/AmbientDialogUi$15;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$stopper:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 319
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$15;->val$stopper:Ljava/lang/Runnable;

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$15;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 321
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$15;->val$stopper:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    .line 322
    :catchall_5
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$15;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
