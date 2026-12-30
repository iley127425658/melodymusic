.class Laurabuyfix/HubDialogs$5$1$3;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$5$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/HubDialogs$5$1;

.field final synthetic val$deniedUris:Ljava/util/List;

.field final synthetic val$finalFilled:I


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$5$1;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 315
    iput-object p1, p0, Laurabuyfix/HubDialogs$5$1$3;->this$1:Laurabuyfix/HubDialogs$5$1;

    iput p2, p0, Laurabuyfix/HubDialogs$5$1$3;->val$finalFilled:I

    iput-object p3, p0, Laurabuyfix/HubDialogs$5$1$3;->val$deniedUris:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 317
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$3;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u672c\u8f6e\u5b8c\u6210\uff1a\u8865\u5168 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Laurabuyfix/HubDialogs$5$1$3;->val$finalFilled:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Laurabuyfix/HubDialogs$5$1$3;->val$deniedUris:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "\uff1b\u5df2\u5f39\u51fa\u7cfb\u7edf\u5199\u6743\u9650\u7533\u8bf7\uff0c\u6388\u6743\u540e\u518d\u70b9\u4e00\u6b21\u53ef\u8865\u9f50\u6587\u4ef6\u5185\u5d4c\u6807\u7b7e"

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$3;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$btnGo:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 319
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$3;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
