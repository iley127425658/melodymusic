.class Laurabuyfix/LikePlView$1;
.super Ljava/lang/Object;
.source "LikePlView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LikePlView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LikePlView;


# direct methods
.method constructor <init>(Laurabuyfix/LikePlView;)V
    .locals 0

    .line 124
    iput-object p1, p0, Laurabuyfix/LikePlView$1;->this$0:Laurabuyfix/LikePlView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 126
    :try_start_0
    iget-object p0, p0, Laurabuyfix/LikePlView$1;->this$0:Laurabuyfix/LikePlView;

    invoke-static {p0}, Laurabuyfix/LikePlView;->access$100(Laurabuyfix/LikePlView;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
