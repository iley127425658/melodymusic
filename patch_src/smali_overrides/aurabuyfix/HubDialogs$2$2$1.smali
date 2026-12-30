.class Laurabuyfix/HubDialogs$2$2$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$2$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$2$2;


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$2$2;)V
    .locals 0

    .line 187
    iput-object p1, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 189
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2$2;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2;->val$btnGo:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 190
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2$2;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2;->val$btnGo:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4e0b\u8f7d\u5b8c\u6210\uff08\u6210\u529f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    iget-object v2, v2, Laurabuyfix/HubDialogs$2$2;->val$okCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    iget v2, v2, Laurabuyfix/HubDialogs$2$2;->val$total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 191
    iget-object v0, p0, Laurabuyfix/HubDialogs$2$2$1;->this$1:Laurabuyfix/HubDialogs$2$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2$2;->this$0:Laurabuyfix/HubDialogs$2;

    iget-object v0, v0, Laurabuyfix/HubDialogs$2;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
