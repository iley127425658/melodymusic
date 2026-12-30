.class final Laurabuyfix/BuyGlassNativeHeader$1;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyGlassNativeHeader;->create(Landroid/app/Activity;Landroid/webkit/WebView;ZLandroid/view/View;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/webkit/WebView;)V
    .locals 0

    .line 46
    iput-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$1;->val$wv:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 48
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$1;->val$wv:Landroid/webkit/WebView;

    if-eqz p0, :cond_0

    const-string v0, "window.__auraDoManualRefresh && window.__auraDoManualRefresh();"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method
