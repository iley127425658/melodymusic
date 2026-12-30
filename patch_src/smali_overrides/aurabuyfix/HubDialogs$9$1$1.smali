.class Laurabuyfix/HubDialogs$9$1$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$9$1;->onResult(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$9$1;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$9$1;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 582
    iput-object p1, p0, Laurabuyfix/HubDialogs$9$1$1;->this$1:Laurabuyfix/HubDialogs$9$1;

    iput-object p2, p0, Laurabuyfix/HubDialogs$9$1$1;->val$message:Ljava/lang/String;

    iput-boolean p3, p0, Laurabuyfix/HubDialogs$9$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 584
    iget-object v0, p0, Laurabuyfix/HubDialogs$9$1$1;->this$1:Laurabuyfix/HubDialogs$9$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9$1;->this$0:Laurabuyfix/HubDialogs$9;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9;->val$st:Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/HubDialogs$9$1$1;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    iget-boolean v0, p0, Laurabuyfix/HubDialogs$9$1$1;->val$ok:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 586
    invoke-static {v0}, Laurabuyfix/ListenBrainzHub;->setEnabled(Z)V

    .line 587
    iget-object v0, p0, Laurabuyfix/HubDialogs$9$1$1;->this$1:Laurabuyfix/HubDialogs$9$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9$1;->this$0:Laurabuyfix/HubDialogs$9;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9;->val$afterSave:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/HubDialogs$9$1$1;->this$1:Laurabuyfix/HubDialogs$9$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9$1;->this$0:Laurabuyfix/HubDialogs$9;

    iget-object v0, v0, Laurabuyfix/HubDialogs$9;->val$afterSave:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
