.class Laurabuyfix/FavLibView$1;
.super Ljava/lang/Object;
.source "FavLibView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavLibView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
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

    .line 123
    iput-object p1, p0, Laurabuyfix/FavLibView$1;->this$0:Laurabuyfix/FavLibView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 125
    :try_start_0
    iget-object p0, p0, Laurabuyfix/FavLibView$1;->this$0:Laurabuyfix/FavLibView;

    invoke-static {p0}, Laurabuyfix/FavLibView;->access$100(Laurabuyfix/FavLibView;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
