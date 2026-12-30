.class Laurabuyfix/HubDialogs$9;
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

.field final synthetic val$apiEt:Landroid/widget/EditText;

.field final synthetic val$st:Landroid/widget/TextView;

.field final synthetic val$tokEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 575
    iput-object p1, p0, Laurabuyfix/HubDialogs$9;->val$apiEt:Landroid/widget/EditText;

    iput-object p2, p0, Laurabuyfix/HubDialogs$9;->val$tokEt:Landroid/widget/EditText;

    iput-object p3, p0, Laurabuyfix/HubDialogs$9;->val$st:Landroid/widget/TextView;

    iput-object p4, p0, Laurabuyfix/HubDialogs$9;->val$afterSave:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 577
    iget-object p1, p0, Laurabuyfix/HubDialogs$9;->val$apiEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 578
    iget-object v0, p0, Laurabuyfix/HubDialogs$9;->val$tokEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 579
    iget-object v1, p0, Laurabuyfix/HubDialogs$9;->val$st:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u9a8c\u8bc1\u4ee4\u724c\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 580
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    new-instance v1, Laurabuyfix/HubDialogs$9$1;

    invoke-direct {v1, p0}, Laurabuyfix/HubDialogs$9$1;-><init>(Laurabuyfix/HubDialogs$9;)V

    invoke-static {p1, v0, v1}, Laurabuyfix/ListenBrainzHub;->validateTokenAsync(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/ListenBrainzHub$ValidateCallback;)V

    return-void
.end method
