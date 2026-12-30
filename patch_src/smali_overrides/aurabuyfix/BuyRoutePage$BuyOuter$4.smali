.class Laurabuyfix/BuyRoutePage$BuyOuter$4;
.super Ljava/lang/Object;
.source "BuyRoutePage.java"

# interfaces
.implements Laurabuyfix/BuyGlassNativeHeader$TabCb;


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


# direct methods
.method constructor <init>(Laurabuyfix/BuyRoutePage$BuyOuter;)V
    .locals 0

    .line 130
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$4;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTab(I)V
    .locals 3

    const-string v0, "window.__auraSwitchTab && window.__auraSwitchTab(\'"

    .line 132
    iget-object v1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$4;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    const-string p1, "albums"

    goto :goto_0

    :cond_0
    const-string p1, "songs"

    :goto_0
    invoke-static {v1, p1}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$502(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)Ljava/lang/String;

    .line 134
    :try_start_0
    iget-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$4;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    invoke-static {p1}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$600(Laurabuyfix/BuyRoutePage$BuyOuter;)Landroid/webkit/WebView;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$4;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    invoke-static {p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$500(Laurabuyfix/BuyRoutePage$BuyOuter;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
