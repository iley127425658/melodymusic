.class Laurabuyfix/FavLibView$Adapter$4;
.super Ljava/lang/Object;
.source "FavLibView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLibView$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/FavLibView$Adapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Laurabuyfix/FavLibView$Adapter;I)V
    .locals 0

    .line 464
    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter$4;->this$1:Laurabuyfix/FavLibView$Adapter;

    iput p2, p0, Laurabuyfix/FavLibView$Adapter$4;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 466
    :try_start_0
    iget-object p1, p0, Laurabuyfix/FavLibView$Adapter$4;->this$1:Laurabuyfix/FavLibView$Adapter;

    iget-object p1, p1, Laurabuyfix/FavLibView$Adapter;->this$0:Laurabuyfix/FavLibView;

    invoke-static {p1}, Laurabuyfix/FavLibView;->access$1400(Laurabuyfix/FavLibView;)Laurabuyfix/FavLibView$Adapter;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/FavLibView$Adapter;->access$1500(Laurabuyfix/FavLibView$Adapter;)Ljava/util/List;

    move-result-object p1

    iget p0, p0, Laurabuyfix/FavLibView$Adapter$4;->val$position:I

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Laurabuyfix/RandomMode;->playListNative(Ljava/util/List;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
