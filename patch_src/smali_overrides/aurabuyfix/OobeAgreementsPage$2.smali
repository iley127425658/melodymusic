.class Laurabuyfix/OobeAgreementsPage$2;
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


# direct methods
.method constructor <init>(Laurabuyfix/OobeAgreementsPage;)V
    .registers 2

    .line 100
    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$2;->this$0:Laurabuyfix/OobeAgreementsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 102
    sget-boolean p1, Laurabuyfix/OobeKit;->agreed:Z

    if-nez p1, :cond_5

    return-void

    .line 103
    :cond_5
    iget-object p1, p0, Laurabuyfix/OobeAgreementsPage$2;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {p1}, Laurabuyfix/OobeAgreementsPage;->access$000(Laurabuyfix/OobeAgreementsPage;)Laurabuyfix/OobeFlowView;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->go(I)V

    return-void
.end method
