.class public Laurabuyfix/BuyRouteClient;
.super Landroid/webkit/WebViewClient;
.source "BuyRouteClient.java"


# instance fields
.field private final delegate:Ljava/lang/Object;

.field headerBar:Landroid/widget/FrameLayout;

.field private final mIntercept:Ljava/lang/reflect/Method;

.field private final mPageFinished:Ljava/lang/reflect/Method;

.field private final mUrlLoading:Ljava/lang/reflect/Method;

.field private final main:Landroid/os/Handler;

.field private final onBack:Ljava/lang/Runnable;

.field wv:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;Ljava/lang/Runnable;)V
    .locals 8

    .line 22
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Laurabuyfix/BuyRouteClient;->main:Landroid/os/Handler;

    .line 23
    iput-object p1, p0, Laurabuyfix/BuyRouteClient;->wv:Landroid/webkit/WebView;

    .line 24
    iput-object p2, p0, Laurabuyfix/BuyRouteClient;->onBack:Ljava/lang/Runnable;

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "btm.m.auraplayer.qqbuy.QQBuyClient"

    .line 28
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v0, 0x0

    :try_start_1
    new-array v1, v0, [Ljava/lang/Class;

    .line 29
    invoke-virtual {p2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_2
    new-array v1, v0, [Ljava/lang/Class;

    .line 30
    invoke-virtual {p2, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :goto_0
    :try_start_3
    const-string v2, "onPageFinished"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    .line 31
    const-class v5, Landroid/webkit/WebView;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {p2, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    const-string v4, "shouldOverrideUrlLoading"

    new-array v5, v3, [Ljava/lang/Class;

    .line 32
    const-class v7, Landroid/webkit/WebView;

    aput-object v7, v5, v0

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    invoke-virtual {p2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    const-string v5, "shouldInterceptRequest"

    new-array v3, v3, [Ljava/lang/Class;

    .line 33
    const-class v7, Landroid/webkit/WebView;

    aput-object v7, v3, v0

    const-class v0, Landroid/webkit/WebResourceRequest;

    aput-object v0, v3, v6

    invoke-virtual {p2, v5, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_2

    :catchall_1
    move-object v4, p1

    goto :goto_2

    :catchall_2
    move-object v2, p1

    goto :goto_1

    :catchall_3
    move-object v1, p1

    move-object v2, v1

    :goto_1
    move-object v4, v2

    .line 35
    :catchall_4
    :goto_2
    iput-object v1, p0, Laurabuyfix/BuyRouteClient;->delegate:Ljava/lang/Object;

    .line 36
    iput-object v2, p0, Laurabuyfix/BuyRouteClient;->mPageFinished:Ljava/lang/reflect/Method;

    .line 37
    iput-object v4, p0, Laurabuyfix/BuyRouteClient;->mUrlLoading:Ljava/lang/reflect/Method;

    .line 38
    iput-object p1, p0, Laurabuyfix/BuyRouteClient;->mIntercept:Ljava/lang/reflect/Method;

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/BuyRouteClient;)Ljava/lang/Runnable;
    .locals 0

    .line 14
    iget-object p0, p0, Laurabuyfix/BuyRouteClient;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 42
    iget-object v0, p0, Laurabuyfix/BuyRouteClient;->delegate:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v1, p0, Laurabuyfix/BuyRouteClient;->mPageFinished:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    .line 43
    :try_start_0
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    :catchall_0
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 46
    new-instance p1, Laurabuyfix/BuyRouteClient$1;

    invoke-direct {p1, p0}, Laurabuyfix/BuyRouteClient$1;-><init>(Laurabuyfix/BuyRouteClient;)V

    .line 52
    iget-object p0, p0, Laurabuyfix/BuyRouteClient;->main:Landroid/os/Handler;

    const-wide/16 v0, 0x64

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 3

    .line 72
    iget-object v0, p0, Laurabuyfix/BuyRouteClient;->delegate:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v1, p0, Laurabuyfix/BuyRouteClient;->mIntercept:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    .line 74
    :try_start_0
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 75
    instance-of v1, v0, Landroid/webkit/WebResourceResponse;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/webkit/WebResourceResponse;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 78
    :catchall_0
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    if-eqz p2, :cond_0

    const-string v0, "aurabuy://finish"

    .line 56
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    new-instance p2, Laurabuyfix/BuyRouteClient$2;

    invoke-direct {p2, p0}, Laurabuyfix/BuyRouteClient$2;-><init>(Laurabuyfix/BuyRouteClient;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0

    .line 62
    :cond_0
    iget-object v0, p0, Laurabuyfix/BuyRouteClient;->delegate:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v1, p0, Laurabuyfix/BuyRouteClient;->mUrlLoading:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1

    .line 64
    :try_start_0
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 68
    :catchall_0
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
