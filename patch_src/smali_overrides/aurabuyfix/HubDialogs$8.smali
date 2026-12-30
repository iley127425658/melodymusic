.class Laurabuyfix/HubDialogs$8;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showListenBrainzDialog(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$afterSave:Ljava/lang/Runnable;

.field final synthetic val$st:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 567
    iput-object p1, p0, Laurabuyfix/HubDialogs$8;->val$st:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/HubDialogs$8;->val$afterSave:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 569
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->clearToken()V

    const/4 p1, 0x0

    .line 570
    invoke-static {p1}, Laurabuyfix/ListenBrainzHub;->setEnabled(Z)V

    .line 571
    iget-object p1, p0, Laurabuyfix/HubDialogs$8;->val$st:Landroid/widget/TextView;

    const-string v0, "\u4ee4\u724c\u5df2\u6e05\u9664\uff0cListenBrainz \u4e0a\u62a5\u5df2\u5173\u95ed"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 572
    iget-object p1, p0, Laurabuyfix/HubDialogs$8;->val$afterSave:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
