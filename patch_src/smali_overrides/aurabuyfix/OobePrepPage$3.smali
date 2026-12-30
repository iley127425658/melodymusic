.class Laurabuyfix/OobePrepPage$3;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage;-><init>(Laurabuyfix/OobeFlowView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobePrepPage;

.field final synthetic val$flow:Laurabuyfix/OobeFlowView;


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;Laurabuyfix/OobeFlowView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Laurabuyfix/OobePrepPage$3;->this$0:Laurabuyfix/OobePrepPage;

    iput-object p2, p0, Laurabuyfix/OobePrepPage$3;->val$flow:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 112
    iget-object p1, p0, Laurabuyfix/OobePrepPage$3;->val$flow:Laurabuyfix/OobeFlowView;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->go(I)V

    return-void
.end method
