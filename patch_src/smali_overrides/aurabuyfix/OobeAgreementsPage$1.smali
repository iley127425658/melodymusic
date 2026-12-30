.class Laurabuyfix/OobeAgreementsPage$1;
.super Ljava/lang/Object;
.source "OobeAgreementsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Laurabuyfix/OobeAgreementsPage;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$1;->this$0:Laurabuyfix/OobeAgreementsPage;

    iput p2, p0, Laurabuyfix/OobeAgreementsPage$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 65
    iget p1, p0, Laurabuyfix/OobeAgreementsPage$1;->val$idx:I

    sput p1, Laurabuyfix/OobeKit;->legalDoc:I

    .line 66
    iget-object p1, p0, Laurabuyfix/OobeAgreementsPage$1;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {p1}, Laurabuyfix/OobeAgreementsPage;->access$000(Laurabuyfix/OobeAgreementsPage;)Laurabuyfix/OobeFlowView;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->go(I)V

    return-void
.end method
