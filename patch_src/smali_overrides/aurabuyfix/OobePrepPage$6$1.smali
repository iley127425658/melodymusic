.class Laurabuyfix/OobePrepPage$6$1;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage$6;->onPick(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/OobePrepPage$6;


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage$6;)V
    .registers 2

    .line 242
    iput-object p1, p0, Laurabuyfix/OobePrepPage$6$1;->this$1:Laurabuyfix/OobePrepPage$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 243
    iget-object v0, p0, Laurabuyfix/OobePrepPage$6$1;->this$1:Laurabuyfix/OobePrepPage$6;

    iget-object v0, v0, Laurabuyfix/OobePrepPage$6;->this$0:Laurabuyfix/OobePrepPage;

    # getter for: Laurabuyfix/OobePrepPage;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {v0}, Laurabuyfix/OobePrepPage;->access$500(Laurabuyfix/OobePrepPage;)Laurabuyfix/OobeFlowView;

    move-result-object v0

    invoke-virtual {v0}, Laurabuyfix/OobeFlowView;->refreshCurrentPage()V

    return-void
.end method
