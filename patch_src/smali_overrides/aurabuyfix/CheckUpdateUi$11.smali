.class Laurabuyfix/CheckUpdateUi$11;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi;->attachDownloadUi(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cancelBtn:Landroid/widget/TextView;

.field final synthetic val$head:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 445
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$11;->val$head:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/CheckUpdateUi$11;->val$cancelBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 447
    invoke-static {}, Laurabuyfix/UpdateDownloader;->current()Laurabuyfix/UpdateDownloader;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 448
    invoke-virtual {p1}, Laurabuyfix/UpdateDownloader;->cancel()V

    .line 449
    :cond_0
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$11;->val$head:Landroid/widget/TextView;

    const-string v0, "\u6b63\u5728\u53d6\u6d88\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object p1, p0, Laurabuyfix/CheckUpdateUi$11;->val$cancelBtn:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method
