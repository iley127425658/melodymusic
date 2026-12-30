.class Laurabuyfix/LikePlView$Adapter$4;
.super Ljava/lang/Object;
.source "LikePlView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Laurabuyfix/LikePlView$Adapter;I)V
    .locals 0

    .line 428
    iput-object p1, p0, Laurabuyfix/LikePlView$Adapter$4;->this$1:Laurabuyfix/LikePlView$Adapter;

    iput p2, p0, Laurabuyfix/LikePlView$Adapter$4;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 430
    :try_start_0
    iget-object p1, p0, Laurabuyfix/LikePlView$Adapter$4;->this$1:Laurabuyfix/LikePlView$Adapter;

    iget-object p1, p1, Laurabuyfix/LikePlView$Adapter;->this$0:Laurabuyfix/LikePlView;

    invoke-static {p1}, Laurabuyfix/LikePlView;->access$1400(Laurabuyfix/LikePlView;)Laurabuyfix/LikePlView$Adapter;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/LikePlView$Adapter;->access$1500(Laurabuyfix/LikePlView$Adapter;)Ljava/util/List;

    move-result-object p1

    iget p0, p0, Laurabuyfix/LikePlView$Adapter$4;->val$position:I

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Laurabuyfix/RandomMode;->playListNative(Ljava/util/List;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
