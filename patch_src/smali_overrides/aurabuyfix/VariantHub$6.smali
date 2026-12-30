.class Laurabuyfix/VariantHub$6;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->renderGroupedList(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Laurabuyfix/VariantHub$VerCand;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 475
    iput-object p1, p0, Laurabuyfix/VariantHub$6;->val$c:Laurabuyfix/VariantHub$VerCand;

    iput-object p2, p0, Laurabuyfix/VariantHub$6;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 477
    iget-object p1, p0, Laurabuyfix/VariantHub$6;->val$c:Laurabuyfix/VariantHub$VerCand;

    iget-object v0, p0, Laurabuyfix/VariantHub$6;->val$dlg:Landroid/app/Dialog;

    # invokes: Laurabuyfix/VariantHub;->playCandidate(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
    invoke-static {p1, v0}, Laurabuyfix/VariantHub;->access$500(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V

    return-void
.end method
