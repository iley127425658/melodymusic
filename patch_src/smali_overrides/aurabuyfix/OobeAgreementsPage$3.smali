.class Laurabuyfix/OobeAgreementsPage$3;
.super Ljava/lang/Object;
.source "OobeAgreementsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeAgreementsPage;->buildAgreements()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeAgreementsPage;

.field final synthetic val$btnH:Laurabuyfix/OobeFlowView$ButtonViewHolder;

.field final synthetic val$circle:Laurabuyfix/OobeAgreementsPage$CheckCircle;


# direct methods
.method constructor <init>(Laurabuyfix/OobeAgreementsPage;Laurabuyfix/OobeAgreementsPage$CheckCircle;Laurabuyfix/OobeFlowView$ButtonViewHolder;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$3;->this$0:Laurabuyfix/OobeAgreementsPage;

    iput-object p2, p0, Laurabuyfix/OobeAgreementsPage$3;->val$circle:Laurabuyfix/OobeAgreementsPage$CheckCircle;

    iput-object p3, p0, Laurabuyfix/OobeAgreementsPage$3;->val$btnH:Laurabuyfix/OobeFlowView$ButtonViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 113
    iget-object v0, p0, Laurabuyfix/OobeAgreementsPage$3;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mChecked:Z
    invoke-static {v0}, Laurabuyfix/OobeAgreementsPage;->access$100(Laurabuyfix/OobeAgreementsPage;)Z

    move-result v0

    sput-boolean v0, Laurabuyfix/OobeKit;->agreed:Z

    .line 114
    iget-object v0, p0, Laurabuyfix/OobeAgreementsPage$3;->val$circle:Laurabuyfix/OobeAgreementsPage$CheckCircle;

    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$3;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mChecked:Z
    invoke-static {v1}, Laurabuyfix/OobeAgreementsPage;->access$100(Laurabuyfix/OobeAgreementsPage;)Z

    move-result v1

    invoke-virtual {v0, v1}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->setChecked(Z)V

    .line 115
    iget-object v0, p0, Laurabuyfix/OobeAgreementsPage$3;->val$btnH:Laurabuyfix/OobeFlowView$ButtonViewHolder;

    iget-object v0, v0, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$3;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mChecked:Z
    invoke-static {v1}, Laurabuyfix/OobeAgreementsPage;->access$100(Laurabuyfix/OobeAgreementsPage;)Z

    move-result v1

    iget-object v2, p0, Laurabuyfix/OobeAgreementsPage$3;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {v2}, Laurabuyfix/OobeAgreementsPage;->access$000(Laurabuyfix/OobeAgreementsPage;)Laurabuyfix/OobeFlowView;

    move-result-object v2

    invoke-virtual {v2}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v2

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeFlowView;->stylePill(Landroid/widget/TextView;ZZ)V

    return-void
.end method
