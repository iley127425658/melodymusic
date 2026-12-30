.class Laurabuyfix/OobeFeaturesPage$3;
.super Ljava/lang/Object;
.source "OobeFeaturesPage.java"

# interfaces
.implements Ljava/lang/Runnable;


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


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeaturesPage;)V
    .registers 2

    .line 103
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$3;->this$0:Laurabuyfix/OobeFeaturesPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 104
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$3;->this$0:Laurabuyfix/OobeFeaturesPage;

    # getter for: Laurabuyfix/OobeFeaturesPage;->mDeck:Laurabuyfix/OobeFeaturesPage$DeckLayout;
    invoke-static {v0}, Laurabuyfix/OobeFeaturesPage;->access$000(Laurabuyfix/OobeFeaturesPage;)Laurabuyfix/OobeFeaturesPage$DeckLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->animateToSlots(Z)V

    return-void
.end method
