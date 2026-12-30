.class Laurabuyfix/OobePrepPage$2;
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


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;)V
    .registers 2

    .line 100
    iput-object p1, p0, Laurabuyfix/OobePrepPage$2;->this$0:Laurabuyfix/OobePrepPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 101
    iget-object p1, p0, Laurabuyfix/OobePrepPage$2;->this$0:Laurabuyfix/OobePrepPage;

    # invokes: Laurabuyfix/OobePrepPage;->showSourceSheet()V
    invoke-static {p1}, Laurabuyfix/OobePrepPage;->access$100(Laurabuyfix/OobePrepPage;)V

    return-void
.end method
