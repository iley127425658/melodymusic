.class final Laurabuyfix/BuyRoutePage$BuyOuter;
.super Landroid/widget/FrameLayout;
.source "BuyRoutePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyRoutePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BuyOuter"
.end annotation


# instance fields
.field private final act:Landroid/app/Activity;

.field private cleaned:Z

.field private currentKind:Ljava/lang/String;

.field private final header:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

.field private final onBackLc2:Ljava/lang/Object;

.field private pageLoaded:Z

.field private refreshing:Z

.field private final ui:Landroid/os/Handler;

.field private final wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 11

    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    .line 79
    :cond_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    .line 73
    iput-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->refreshing:Z

    const-string v1, "songs"

    .line 74
    iput-object v1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->currentKind:Ljava/lang/String;

    .line 75
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->ui:Landroid/os/Handler;

    .line 76
    iput-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->pageLoaded:Z

    .line 80
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->act:Landroid/app/Activity;

    .line 81
    iput-object p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->onBackLc2:Ljava/lang/Object;

    .line 82
    invoke-virtual {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/high16 p2, -0x1000000

    goto :goto_1

    :cond_1
    const p2, -0x80809

    .line 84
    :goto_1
    invoke-virtual {p0, p2}, Laurabuyfix/BuyRoutePage$BuyOuter;->setBackgroundColor(I)V

    .line 86
    new-instance v2, Landroid/webkit/WebView;

    if-eqz p1, :cond_2

    move-object v3, p1

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->getContext()Landroid/content/Context;

    move-result-object v3

    :goto_2
    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    .line 87
    invoke-virtual {v2, p2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 p2, 0x0

    const/4 v3, 0x1

    .line 88
    invoke-virtual {v2, v3, p2}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 89
    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 90
    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 91
    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 92
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p2

    .line 93
    invoke-virtual {p2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 94
    invoke-virtual {p2, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 95
    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 96
    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 97
    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 98
    :try_start_0
    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    invoke-virtual {p2, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    :catchall_0
    invoke-virtual {p2, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 101
    invoke-virtual {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Laurabuyfix/BuyGlassNativeHeader;->topPadCssDp(Landroid/content/Context;)I

    move-result p2

    .line 102
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    new-instance v2, Laurabuyfix/BuyRoutePage$BuyOuter$1;

    invoke-direct {v2, p0, p2}, Laurabuyfix/BuyRoutePage$BuyOuter$1;-><init>(Laurabuyfix/BuyRoutePage$BuyOuter;I)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 118
    invoke-static {}, Laurabuyfix/BuyLocalData;->resolveUin()Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-static {v1}, Laurabuyfix/BuyLocalData;->readFileCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "albums"

    invoke-static {v2}, Laurabuyfix/BuyLocalData;->readFileCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-static {v4, v0, v1, v2, p2}, Laurabuyfix/BuyLocalData;->buildHtml(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 120
    iget-object v5, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    const-string v6, "https://y.qq.com/"

    const-string v8, "text/html"

    const-string v9, "utf-8"

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, v0}, Laurabuyfix/BuyRoutePage$BuyOuter;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v5, Laurabuyfix/BuyRoutePage$BuyOuter$2;

    invoke-direct {v5, p0}, Laurabuyfix/BuyRoutePage$BuyOuter$2;-><init>(Laurabuyfix/BuyRoutePage$BuyOuter;)V

    .line 126
    new-instance v6, Laurabuyfix/BuyRoutePage$BuyOuter$3;

    invoke-direct {v6, p0}, Laurabuyfix/BuyRoutePage$BuyOuter$3;-><init>(Laurabuyfix/BuyRoutePage$BuyOuter;)V

    if-eqz p1, :cond_3

    goto :goto_3

    .line 129
    :cond_3
    invoke-virtual {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    :goto_3
    move-object v2, p1

    iget-object v3, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    new-instance v7, Laurabuyfix/BuyRoutePage$BuyOuter$4;

    invoke-direct {v7, p0}, Laurabuyfix/BuyRoutePage$BuyOuter$4;-><init>(Laurabuyfix/BuyRoutePage$BuyOuter;)V

    invoke-static/range {v2 .. v7}, Laurabuyfix/BuyGlassNativeHeader;->createCtl(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->header:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    .line 138
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Laurabuyfix/BuyRoutePage$BuyOuter;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$1000(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Laurabuyfix/BuyRoutePage$BuyOuter;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$202(Laurabuyfix/BuyRoutePage$BuyOuter;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->pageLoaded:Z

    return p1
.end method

.method static synthetic access$300(Laurabuyfix/BuyRoutePage$BuyOuter;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->performBack()V

    return-void
.end method

.method static synthetic access$400(Laurabuyfix/BuyRoutePage$BuyOuter;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->startManualRefresh()V

    return-void
.end method

.method static synthetic access$500(Laurabuyfix/BuyRoutePage$BuyOuter;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->currentKind:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 67
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->currentKind:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Laurabuyfix/BuyRoutePage$BuyOuter;)Landroid/webkit/WebView;
    .locals 0

    .line 67
    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$700(Laurabuyfix/BuyRoutePage$BuyOuter;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    return p0
.end method

.method static synthetic access$802(Laurabuyfix/BuyRoutePage$BuyOuter;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->refreshing:Z

    return p1
.end method

.method static synthetic access$900(Laurabuyfix/BuyRoutePage$BuyOuter;)Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;
    .locals 0

    .line 67
    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->header:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    return-object p0
.end method

.method private cleanupNow()V
    .locals 2

    .line 190
    iget-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 191
    iput-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    .line 192
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->header:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    invoke-virtual {v0}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->cleanup()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    :catchall_0
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 195
    :try_start_1
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 196
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 197
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Laurabuyfix/BuyRoutePage$BuyOuter;->removeView(Landroid/view/View;)V

    .line 198
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 199
    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private js(Ljava/lang/String;)V
    .locals 1

    .line 180
    :try_start_0
    iget-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->wv:Landroid/webkit/WebView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private performBack()V
    .locals 3

    .line 142
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->onBackLc2:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 144
    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->invokeLc2(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AuraBuyRoute"

    const-string v2, "onBackLc2 invoke failed, fallback onBackPressed"

    .line 147
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    :cond_0
    :try_start_1
    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->act:Landroid/app/Activity;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method

.method private startManualRefresh()V
    .locals 3

    .line 156
    iget-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->cleaned:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->refreshing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 157
    iput-boolean v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->refreshing:Z

    .line 158
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->currentKind:Ljava/lang/String;

    .line 159
    iget-object v1, p0, Laurabuyfix/BuyRoutePage$BuyOuter;->header:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    invoke-virtual {v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->startSpin()V

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.__auraSetLoading && window.__auraSetLoading(\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\', true, null);"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Laurabuyfix/BuyRoutePage$BuyOuter;->js(Ljava/lang/String;)V

    .line 161
    new-instance v1, Laurabuyfix/BuyRoutePage$BuyOuter$5;

    invoke-direct {v1, p0, v0}, Laurabuyfix/BuyRoutePage$BuyOuter$5;-><init>(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V

    invoke-static {v0, v1}, Laurabuyfix/BuyLocalData;->refresh(Ljava/lang/String;Laurabuyfix/BuyLocalData$Callback;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 0

    .line 185
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 186
    invoke-direct {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->cleanupNow()V

    return-void
.end method
