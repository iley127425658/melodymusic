.class Laurabuyfix/OobeFlowView$5;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;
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

    .line 371
    iput-object p1, p0, Laurabuyfix/OobeFlowView$5;->this$0:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 372
    iget-object p1, p0, Laurabuyfix/OobeFlowView$5;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {p1}, Laurabuyfix/OobeFlowView;->back()V

    return-void
.end method
