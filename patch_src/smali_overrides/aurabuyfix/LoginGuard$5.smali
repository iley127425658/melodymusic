.class Laurabuyfix/LoginGuard$5;
.super Ljava/lang/Object;
.source "LoginGuard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LoginGuard;->addPlatRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$provider:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Laurabuyfix/LoginGuard$5;->val$provider:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/LoginGuard$5;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Laurabuyfix/LoginGuard$5;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 252
    :try_start_0
    const-string p1, "qq"

    iget-object v0, p0, Laurabuyfix/LoginGuard$5;->val$provider:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "netease"

    iget-object v0, p0, Laurabuyfix/LoginGuard$5;->val$provider:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    iget-object p1, p0, Laurabuyfix/LoginGuard$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 260
    iget-object p1, p0, Laurabuyfix/LoginGuard$5;->val$ctx:Landroid/content/Context;

    invoke-static {}, Laurabuyfix/LoginGuard;->access$000()Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {p1, v0}, Laurabuyfix/LoginGuard;->showKugouDialog(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 253
    :cond_1
    :goto_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Laurabuyfix/LoginGuard$5;->val$ctx:Landroid/content/Context;

    const-class v1, Laurabuyfix/LoginRelayActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 254
    const-string v0, "provider"

    iget-object v1, p0, Laurabuyfix/LoginGuard$5;->val$provider:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 255
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 256
    iget-object v0, p0, Laurabuyfix/LoginGuard$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 257
    iget-object p1, p0, Laurabuyfix/LoginGuard$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 263
    :catchall_0
    :try_start_1
    const-string p1, "\u65e0\u6cd5\u542f\u52a8\u767b\u5f55\u9875"

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method
