.class Laurabuyfix/AmbientDialogUi$14;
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
.method constructor <init>([ZLjava/lang/Runnable;Landroid/os/Handler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$14;->val$alive:[Z

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$14;->val$refresh:Ljava/lang/Runnable;

    iput-object p3, p0, Laurabuyfix/AmbientDialogUi$14;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 313
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$14;->val$alive:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_8

    return-void

    .line 314
    :cond_8
    :try_start_8
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$14;->val$refresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_d

    .line 315
    :catchall_d
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$14;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
