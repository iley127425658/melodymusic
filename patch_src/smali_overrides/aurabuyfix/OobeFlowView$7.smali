.class Laurabuyfix/OobeFlowView$7;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->actionSheet(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILaurabuyfix/OobeFlowView$OnPick;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$idx:I

.field final synthetic val$onPick:Laurabuyfix/OobeFlowView$OnPick;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Laurabuyfix/OobeFlowView$OnPick;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 528
    iput-object p1, p0, Laurabuyfix/OobeFlowView$7;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/OobeFlowView$7;->val$onPick:Laurabuyfix/OobeFlowView$OnPick;

    iput p3, p0, Laurabuyfix/OobeFlowView$7;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 530
    :try_start_0
    iget-object p1, p0, Laurabuyfix/OobeFlowView$7;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    .line 531
    :catchall_5
    iget-object p1, p0, Laurabuyfix/OobeFlowView$7;->val$onPick:Laurabuyfix/OobeFlowView$OnPick;

    if-eqz p1, :cond_e

    iget v0, p0, Laurabuyfix/OobeFlowView$7;->val$idx:I

    invoke-interface {p1, v0}, Laurabuyfix/OobeFlowView$OnPick;->onPick(I)V

    :cond_e
    return-void
.end method
