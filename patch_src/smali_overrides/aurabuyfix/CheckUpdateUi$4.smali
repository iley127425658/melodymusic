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

    .line 187
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    .line 190
    const-class p1, Laurabuyfix/CheckUpdateUi;

    monitor-enter p1

    .line 191
    :try_start_0
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$100()Landroid/app/Dialog;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 192
    invoke-static {v2}, Laurabuyfix/CheckUpdateUi;->access$102(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 194
    :cond_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$200()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Laurabuyfix/CheckUpdateUi$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 197
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$300()Laurabuyfix/UpdateDownloader$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 198
    invoke-static {}, Laurabuyfix/CheckUpdateUi;->access$300()Laurabuyfix/UpdateDownloader$Listener;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/UpdateDownloader;->detachListener(Laurabuyfix/UpdateDownloader$Listener;)V

    .line 199
    invoke-static {v2}, Laurabuyfix/CheckUpdateUi;->access$302(Laurabuyfix/UpdateDownloader$Listener;)Laurabuyfix/UpdateDownloader$Listener;

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 194
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
