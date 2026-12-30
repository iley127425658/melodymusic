.class Laurabuyfix/LikePlView$Adapter$1;
.super Landroid/view/ViewOutlineProvider;
.source "LikePlView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePlView$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/LikePlView$Adapter;


# direct methods
.method constructor <init>(Laurabuyfix/LikePlView$Adapter;)V
    .locals 0

    .line 332
    iput-object p1, p0, Laurabuyfix/LikePlView$Adapter$1;->this$1:Laurabuyfix/LikePlView$Adapter;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 8

    const/high16 v0, 0x41100000    # 9.0f

    .line 335
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Laurabuyfix/LikePlView$Adapter$1;->this$1:Laurabuyfix/LikePlView$Adapter;

    iget-object v3, v3, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {v3}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-static {v4, v4, v1, v2, v3}, Laurabuyfix/LikePlView;->access$000(FFFFF)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/graphics/Outline;->setConvexPath(Landroid/graphics/Path;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 337
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter$1;->this$1:Laurabuyfix/LikePlView$Adapter;

    iget-object p0, p0, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {p0}, Laurabuyfix/LikePlView;->access$600(Laurabuyfix/LikePlView;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Laurabuyfix/LikePlView;->access$700(Landroid/content/Context;F)I

    move-result p0

    int-to-float v7, p0

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    :goto_0
    return-void
.end method
