.class Laurabuyfix/OobeFeaturesPage$DeckLayout$3;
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


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeaturesPage$DeckLayout;)V
    .registers 2

    .line 325
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_f

    .line 327
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    const-wide/16 v3, 0x0

    # invokes: Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V
    invoke-static {v2, v1, v0, v3, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$400(Laurabuyfix/OobeFeaturesPage$DeckLayout;IZJ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 328
    :cond_f
    iget-object v1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # invokes: Laurabuyfix/OobeFeaturesPage$DeckLayout;->reorderBySlot()V
    invoke-static {v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$700(Laurabuyfix/OobeFeaturesPage$DeckLayout;)V

    .line 329
    iget-object v1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # setter for: Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z
    invoke-static {v1, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$502(Laurabuyfix/OobeFeaturesPage$DeckLayout;Z)Z

    .line 330
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # invokes: Laurabuyfix/OobeFeaturesPage$DeckLayout;->getParentRef()Laurabuyfix/OobeFeaturesPage;
    invoke-static {v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$600(Laurabuyfix/OobeFeaturesPage$DeckLayout;)Laurabuyfix/OobeFeaturesPage;

    move-result-object v0

    # invokes: Laurabuyfix/OobeFeaturesPage;->refreshDots()V
    invoke-static {v0}, Laurabuyfix/OobeFeaturesPage;->access$300(Laurabuyfix/OobeFeaturesPage;)V

    .line 331
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-virtual {v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method
