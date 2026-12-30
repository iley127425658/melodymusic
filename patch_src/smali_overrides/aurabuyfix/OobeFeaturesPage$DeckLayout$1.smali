.class Laurabuyfix/OobeFeaturesPage$DeckLayout$1;
.super Landroid/view/ViewOutlineProvider;
.source "OobeFeaturesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFeaturesPage$DeckLayout;->buildCard(I)Landroid/view/View;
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

    .line 153
    iput-object p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$1;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 155
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout$1;->this$0:Laurabuyfix/OobeFeaturesPage$DeckLayout;

    # getter for: Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;
    invoke-static {p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->access$200(Laurabuyfix/OobeFeaturesPage$DeckLayout;)Laurabuyfix/OobeFlowView;

    move-result-object p1

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p1

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
