.class Laurabuyfix/OobeFeaturesPage$DeckLayout$2;
.super Ljava/lang/Object;
.source "OobeFeaturesPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFeaturesPage$DeckLayout;->turn(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

.field final synthetic val$oldIdx:I


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeaturesPage$DeckLayout;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 302
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    iput p2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->val$oldIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 304
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    iget v1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->val$oldIdx:I

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    # invokes: Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V
    invoke-static {v0, v1, v4, v2, v3}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$400(Laurabuyfix/OobeFeaturesPage$DeckLayout;IZJ)V

    .line 305
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # setter for: Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z
    invoke-static {v0, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$502(Laurabuyfix/OobeFeaturesPage$DeckLayout;Z)Z

    .line 306
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # invokes: Laurabuyfix/OobeFeaturesPage$DeckLayout;->getParentRef()Laurabuyfix/OobeFeaturesPage;
    invoke-static {v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$600(Laurabuyfix/OobeFeaturesPage$DeckLayout;)Laurabuyfix/OobeFeaturesPage;

    move-result-object v0

    # invokes: Laurabuyfix/OobeFeaturesPage;->refreshDots()V
    invoke-static {v0}, Laurabuyfix/OobeFeaturesPage;->access$300(Laurabuyfix/OobeFeaturesPage;)V

    .line 307
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-virtual {v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method
