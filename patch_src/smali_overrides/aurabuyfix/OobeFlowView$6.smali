.class Laurabuyfix/OobeFlowView$6;
.super Landroid/view/ViewOutlineProvider;
.source "OobeFlowView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->groupCard()Landroid/widget/LinearLayout;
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

    .line 407
    iput-object p1, p0, Laurabuyfix/OobeFlowView$6;->this$0:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 409
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Laurabuyfix/OobeFlowView$6;->this$0:Laurabuyfix/OobeFlowView;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v0}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p1

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
