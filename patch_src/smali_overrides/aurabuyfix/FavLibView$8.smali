.class Laurabuyfix/FavLibView$8;
.super Ljava/lang/Object;
.source "FavLibView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLibView;->buildEmptyView(Landroid/content/Context;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/FavLibView;


# direct methods
.method constructor <init>(Laurabuyfix/FavLibView;)V
    .locals 0

    .line 298
    iput-object p1, p0, Laurabuyfix/FavLibView$8;->this$0:Laurabuyfix/FavLibView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 299
    invoke-static {}, Laurabuyfix/FavLib;->supplementFromLikes()V

    return-void
.end method
