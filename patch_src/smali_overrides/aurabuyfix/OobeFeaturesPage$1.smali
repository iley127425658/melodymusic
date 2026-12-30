.class Laurabuyfix/OobeFeaturesPage$1;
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

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeaturesPage;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$1;->this$0:Laurabuyfix/OobeFeaturesPage;

    iput p2, p0, Laurabuyfix/OobeFeaturesPage$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 71
    iget-object p1, p0, Laurabuyfix/OobeFeaturesPage$1;->this$0:Laurabuyfix/OobeFeaturesPage;

    # getter for: Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;
    invoke-static {p1}, Laurabuyfix/OobeFeaturesPage;->access$000(Laurabuyfix/OobeFeaturesPage;)Laurabuyfix/OobeFeaturesPage$DeckLayout;

    move-result-object p1

    iget v0, p0, Laurabuyfix/OobeFeaturesPage$1;->val$idx:I

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->jumpTo(I)V

    return-void
.end method
