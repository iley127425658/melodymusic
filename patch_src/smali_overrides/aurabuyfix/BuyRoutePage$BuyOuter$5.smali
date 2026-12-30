.class Laurabuyfix/BuyRoutePage$BuyOuter$5;
.super Ljava/lang/Object;
.source "BuyRoutePage.java"

# interfaces
.implements Laurabuyfix/BuyLocalData$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyRoutePage$BuyOuter;->startManualRefresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    iput-object p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->val$kind:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 163
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    invoke-static {v0}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$700(Laurabuyfix/BuyRoutePage$BuyOuter;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 164
    :cond_0
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$802(Laurabuyfix/BuyRoutePage$BuyOuter;Z)Z

    .line 165
    iget-object v0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    invoke-static {v0}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$900(Laurabuyfix/BuyRoutePage$BuyOuter;)Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    move-result-object v0

    invoke-virtual {v0}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->stopSpin()V

    const-string v0, ");"

    const-string v1, "window.__auraSetLoading && window.__auraSetLoading(\'"

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 167
    iget-object p1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->val$kind:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', false, null);"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$1000(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V

    .line 168
    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "<"

    const-string p3, "\\u003c"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 169
    iget-object p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "window.__auraApplyData && window.__auraApplyData(\'"

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->val$kind:Ljava/lang/String;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\', "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$1000(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    goto :goto_0

    :cond_2
    const-string p3, "\u5237\u65b0\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    .line 171
    :goto_0
    invoke-static {p3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 172
    iget-object p2, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->this$0:Laurabuyfix/BuyRoutePage$BuyOuter;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Laurabuyfix/BuyRoutePage$BuyOuter$5;->val$kind:Ljava/lang/String;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\', false, "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Laurabuyfix/BuyRoutePage$BuyOuter;->access$1000(Laurabuyfix/BuyRoutePage$BuyOuter;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
