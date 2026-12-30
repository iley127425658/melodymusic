.class Laurabuyfix/OobeFeaturesPage$2;
.super Ljava/lang/Object;
.source "OobeFeaturesPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFeaturesPage;-><init>(Laurabuyfix/OobeFlowView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFeaturesPage;

.field final synthetic val$flow:Laurabuyfix/OobeFlowView;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeaturesPage;Laurabuyfix/OobeFlowView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$2;->this$0:Laurabuyfix/OobeFeaturesPage;

    iput-object p2, p0, Laurabuyfix/OobeFeaturesPage$2;->val$flow:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 94
    iget-object p1, p0, Laurabuyfix/OobeFeaturesPage$2;->val$flow:Laurabuyfix/OobeFlowView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->go(I)V

    return-void
.end method
