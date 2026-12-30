.class Laurabuyfix/BuyRouteClient$1;
.super Ljava/lang/Object;
.source "BuyRouteClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyRouteClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyRouteClient;


# direct methods
.method constructor <init>(Laurabuyfix/BuyRouteClient;)V
    .locals 0

    .line 46
    iput-object p1, p0, Laurabuyfix/BuyRouteClient$1;->this$0:Laurabuyfix/BuyRouteClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 48
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyRouteClient$1;->this$0:Laurabuyfix/BuyRouteClient;

    iget-object v0, v0, Laurabuyfix/BuyRouteClient;->headerBar:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/BuyRouteClient$1;->this$0:Laurabuyfix/BuyRouteClient;

    iget-object v0, v0, Laurabuyfix/BuyRouteClient;->wv:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Laurabuyfix/BuyRouteClient$1;->this$0:Laurabuyfix/BuyRouteClient;

    iget-object v0, v0, Laurabuyfix/BuyRouteClient;->headerBar:Landroid/widget/FrameLayout;

    iget-object p0, p0, Laurabuyfix/BuyRouteClient$1;->this$0:Laurabuyfix/BuyRouteClient;

    iget-object p0, p0, Laurabuyfix/BuyRouteClient;->wv:Landroid/webkit/WebView;

    invoke-static {v0, p0}, Laurabuyfix/BuyGlassNativeHeader;->syncPage(Landroid/widget/FrameLayout;Landroid/webkit/WebView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
