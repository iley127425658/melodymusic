.class Laurabuyfix/HubDialogs$5$1$1;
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


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$5$1;)V
    .locals 0

    .line 268
    iput-object p1, p0, Laurabuyfix/HubDialogs$5$1$1;->this$1:Laurabuyfix/HubDialogs$5$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 270
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$1;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$status:Landroid/widget/TextView;

    const-string v1, "\u672a\u53d1\u73b0\u9700\u8981\u8865\u5168\u6807\u7b7e\u7684\u672c\u5730\u6b4c\u66f2\uff08\u6216\u672c\u5730\u6b4c\u66f2\u5c1a\u672a\u5165\u5e93/\u65e0\u8bfb\u53d6\u6743\u9650\uff09\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$1;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$btnGo:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Laurabuyfix/HubDialogs$5$1$1;->this$1:Laurabuyfix/HubDialogs$5$1;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iget-object v0, v0, Laurabuyfix/HubDialogs$5;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
