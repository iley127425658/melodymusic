.class Laurabuyfix/HubDialogs$5;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showTagScanDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$btnGo:Landroid/widget/Button;

.field final synthetic val$listTv:Landroid/widget/TextView;

.field final synthetic val$maxEt:Landroid/widget/EditText;

.field final synthetic val$rg:Landroid/widget/RadioGroup;

.field final synthetic val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Laurabuyfix/HubDialogs$5;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Laurabuyfix/HubDialogs$5;->val$rg:Landroid/widget/RadioGroup;

    iput-object p3, p0, Laurabuyfix/HubDialogs$5;->val$maxEt:Landroid/widget/EditText;

    iput-object p4, p0, Laurabuyfix/HubDialogs$5;->val$btnGo:Landroid/widget/Button;

    iput-object p5, p0, Laurabuyfix/HubDialogs$5;->val$status:Landroid/widget/TextView;

    iput-object p6, p0, Laurabuyfix/HubDialogs$5;->val$listTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 258
    iget-object p1, p0, Laurabuyfix/HubDialogs$5;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 259
    :cond_0
    iget-object p1, p0, Laurabuyfix/HubDialogs$5;->val$rg:Landroid/widget/RadioGroup;

    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_1

    move p1, v1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 261
    :goto_0
    :try_start_0
    iget-object v2, p0, Laurabuyfix/HubDialogs$5;->val$maxEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x1f4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const/16 v1, 0x50

    .line 263
    :goto_1
    iget-object v2, p0, Laurabuyfix/HubDialogs$5;->val$btnGo:Landroid/widget/Button;

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 264
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v2, Laurabuyfix/HubDialogs$5$1;

    invoke-direct {v2, p0, p1, v1}, Laurabuyfix/HubDialogs$5$1;-><init>(Laurabuyfix/HubDialogs$5;ZI)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
