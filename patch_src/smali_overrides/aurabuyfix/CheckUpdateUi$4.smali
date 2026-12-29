.class Laurabuyfix/CheckUpdateUi$4;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->openDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 187
    const-class p1, Laurabuyfix/CheckUpdateUi;

    monitor-enter p1

    .line 188
    :try_start_0
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 189
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->access$102(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 191
    :cond_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$200()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v0

    .line 191
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
