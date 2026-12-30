.class Laurabuyfix/OobeAgreementsPage$4;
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

.field final synthetic val$refreshBtn:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Laurabuyfix/OobeAgreementsPage;[Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$4;->this$0:Laurabuyfix/OobeAgreementsPage;

    iput-object p2, p0, Laurabuyfix/OobeAgreementsPage$4;->val$refreshBtn:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 122
    iget-object p1, p0, Laurabuyfix/OobeAgreementsPage$4;->this$0:Laurabuyfix/OobeAgreementsPage;

    # getter for: Laurabuyfix/OobeAgreementsPage;->mChecked:Z
    invoke-static {p1}, Laurabuyfix/OobeAgreementsPage;->access$100(Laurabuyfix/OobeAgreementsPage;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    # setter for: Laurabuyfix/OobeAgreementsPage;->mChecked:Z
    invoke-static {p1, v0}, Laurabuyfix/OobeAgreementsPage;->access$102(Laurabuyfix/OobeAgreementsPage;Z)Z

    .line 123
    iget-object p1, p0, Laurabuyfix/OobeAgreementsPage$4;->val$refreshBtn:[Ljava/lang/Runnable;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
