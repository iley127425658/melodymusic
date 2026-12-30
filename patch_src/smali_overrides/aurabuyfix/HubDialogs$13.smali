.class Laurabuyfix/HubDialogs$13;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showTextInputDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$prefKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 675
    iput-object p1, p0, Laurabuyfix/HubDialogs$13;->val$prefKey:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/HubDialogs$13;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Laurabuyfix/HubDialogs$13;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 676
    iget-object p1, p0, Laurabuyfix/HubDialogs$13;->val$prefKey:Ljava/lang/String;

    iget-object v0, p0, Laurabuyfix/HubDialogs$13;->val$et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Laurabuyfix/HubEnv;->putStr(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Laurabuyfix/HubDialogs$13;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
