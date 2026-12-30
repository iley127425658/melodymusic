.class Laurabuyfix/BuyRoutePage$BuyOuter$1;
.super Landroid/webkit/WebViewClient;
.source "BuyRoutePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyRoutePage$BuyOuter;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

.field final synthetic val$topCss:I


# direct methods
.method constructor <init>(Laurabuyfix/BuyRoutePage$BuyOuter;I)V
    .locals 0

    .line 102
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$1;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    iput p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter$1;->val$topCss:I

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    const-string p2, "window.__auraSetTopPad && window.__auraSetTopPad("

    .line 110
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$1;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$202(Laurabuyfix/BuyRoutePage$BuyOuter;Z)Z

    .line 112
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$1;->val$topCss:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ");"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
