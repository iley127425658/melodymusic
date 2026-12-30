.class Laurabuyfix/FavLibView$Adapter$2;
.super Ljava/lang/Object;
.source "FavLibView.java"

# interfaces
.implements Laurabuyfix/CoverOverlay$BitmapCallback;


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

.field final synthetic val$fh:Laurabuyfix/FavLibView$Holder;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/FavLibView$Adapter;Laurabuyfix/FavLibView$Holder;Ljava/lang/String;)V
    .locals 0

    .line 451
    iput-object p1, p0, Laurabuyfix/FavLibView$Adapter$2;->this$1:Laurabuyfix/FavLibView$Adapter;

    iput-object p2, p0, Laurabuyfix/FavLibView$Adapter$2;->val$fh:Laurabuyfix/FavLibView$Holder;

    iput-object p3, p0, Laurabuyfix/FavLibView$Adapter$2;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmap(Landroid/graphics/Bitmap;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 454
    :cond_0
    iget-object v0, p0, Laurabuyfix/FavLibView$Adapter$2;->val$fh:Laurabuyfix/FavLibView$Holder;

    iget-object v0, v0, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 455
    iget-object v1, p0, Laurabuyfix/FavLibView$Adapter$2;->val$url:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Laurabuyfix/FavLibView$Adapter$2;->val$fh:Laurabuyfix/FavLibView$Holder;

    iget-object p0, p0, Laurabuyfix/FavLibView$Holder;->cover:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1
    return-void
.end method
