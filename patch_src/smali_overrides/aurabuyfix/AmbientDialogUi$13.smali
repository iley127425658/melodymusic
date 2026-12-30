.class Laurabuyfix/AmbientDialogUi$13;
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
.field final synthetic val$alive:[Z

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>([ZLandroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 304
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$13;->val$alive:[Z

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$13;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Laurabuyfix/AmbientDialogUi$13;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 306
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$13;->val$alive:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 307
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$13;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Laurabuyfix/AmbientDialogUi$13;->val$refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
