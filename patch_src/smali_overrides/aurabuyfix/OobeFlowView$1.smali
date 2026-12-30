.class Laurabuyfix/OobeFlowView$1;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->buildComplete()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFlowView;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFlowView;)V
    .registers 2

    .line 175
    iput-object p1, p0, Laurabuyfix/OobeFlowView$1;->this$0:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 177
    iget-object p1, p0, Laurabuyfix/OobeFlowView$1;->this$0:Laurabuyfix/OobeFlowView;

    # invokes: Laurabuyfix/OobeFlowView;->complete(Ljava/lang/Object;)V
    invoke-static {p1, p1}, Laurabuyfix/OobeFlowView;->access$000(Laurabuyfix/OobeFlowView;Ljava/lang/Object;)V

    return-void
.end method
