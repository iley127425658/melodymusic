.class Laurabuyfix/OobePrepPage$4;
.super Ljava/lang/Object;
.source "OobePrepPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobePrepPage;->buildPermRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobePrepPage;

.field final synthetic val$perm:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/OobePrepPage;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Laurabuyfix/OobePrepPage$4;->this$0:Laurabuyfix/OobePrepPage;

    iput-object p2, p0, Laurabuyfix/OobePrepPage$4;->val$perm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 160
    iget-object p1, p0, Laurabuyfix/OobePrepPage$4;->this$0:Laurabuyfix/OobePrepPage;

    iget-object v0, p0, Laurabuyfix/OobePrepPage$4;->val$perm:Ljava/lang/String;

    # invokes: Laurabuyfix/OobePrepPage;->handlePermClick(Ljava/lang/String;)V
    invoke-static {p1, v0}, Laurabuyfix/OobePrepPage;->access$200(Laurabuyfix/OobePrepPage;Ljava/lang/String;)V

    return-void
.end method
