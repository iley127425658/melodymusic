.class Laurabuyfix/OobePrepPage$7;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Laurabuyfix/OobeFlowView$OnPick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage;->showSourceSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobePrepPage;

.field final synthetic val$codes:[Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;[Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Laurabuyfix/OobePrepPage$7;->this$0:Laurabuyfix/OobePrepPage;

    iput-object p2, p0, Laurabuyfix/OobePrepPage$7;->val$codes:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .registers 3

    .line 258
    iget-object v0, p0, Laurabuyfix/OobePrepPage$7;->val$codes:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-static {p1}, Laurabuyfix/OobeKit;->setCloudSource(Ljava/lang/String;)V

    .line 259
    iget-object p1, p0, Laurabuyfix/OobePrepPage$7;->this$0:Laurabuyfix/OobePrepPage;

    # getter for: Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {p1}, Laurabuyfix/OobePrepPage;->access$500(Laurabuyfix/OobePrepPage;)Laurabuyfix/OobeFlowView;

    move-result-object p1

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->refreshCurrentPage()V

    return-void
.end method
