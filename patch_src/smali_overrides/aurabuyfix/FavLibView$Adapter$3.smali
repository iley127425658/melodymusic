.class Laurabuyfix/FavLibView$Adapter$3;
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

.field final synthetic val$song:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/FavLibView$Adapter;Ljava/lang/Object;)V
    .locals 0

    .line 459
    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter$3;->this$1:Laurabuyfix/FavLibView$Adapter;

    iput-object p2, p0, Laurabuyfix/FavLibView$Adapter$3;->val$song:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 461
    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter$3;->val$song:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/FavLib;->removeOne(Ljava/lang/Object;)V

    return-void
.end method
