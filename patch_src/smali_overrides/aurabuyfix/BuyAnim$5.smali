.class final Laurabuyfix/BuyAnim$5;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->pollWebReady(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$elapsed:J

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$startAt:J

.field final synthetic val$token:I

.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(ILandroid/webkit/WebView;Landroid/app/Activity;Landroid/view/View;JJ)V
    .locals 0

    .line 418
    iput p1, p0, Laurabuyfix/BuyAnim$5;->val$token:I

    iput-object p2, p0, Laurabuyfix/BuyAnim$5;->val$wv:Landroid/webkit/WebView;

    iput-object p3, p0, Laurabuyfix/BuyAnim$5;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Laurabuyfix/BuyAnim$5;->val$root:Landroid/view/View;

    iput-wide p5, p0, Laurabuyfix/BuyAnim$5;->val$elapsed:J

    iput-wide p7, p0, Laurabuyfix/BuyAnim$5;->val$startAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 418
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Laurabuyfix/BuyAnim$5;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 5

    .line 421
    :try_start_0
    iget v0, p0, Laurabuyfix/BuyAnim$5;->val$token:I

    invoke-static {}, Laurabuyfix/BuyAnim;->access$400()I

    move-result v1

    if-ne v0, v1, :cond_5

    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const-string v1, "1"

    .line 422
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 424
    iget-object p1, p0, Laurabuyfix/BuyAnim$5;->val$wv:Landroid/webkit/WebView;

    iget v1, p0, Laurabuyfix/BuyAnim$5;->val$token:I

    invoke-static {p1, v1}, Laurabuyfix/BuyAnim;->access$600(Landroid/webkit/WebView;I)V

    .line 425
    invoke-static {}, Laurabuyfix/BuyAnim;->access$700()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$702(Z)Z

    iget p1, p0, Laurabuyfix/BuyAnim$5;->val$token:I

    iget-object v0, p0, Laurabuyfix/BuyAnim$5;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Laurabuyfix/BuyAnim$5;->val$root:Landroid/view/View;

    invoke-static {p1, v0, p0}, Laurabuyfix/BuyAnim;->access$800(ILandroid/app/Activity;Landroid/view/View;)V

    :cond_2
    return-void

    .line 428
    :cond_3
    iget-wide v1, p0, Laurabuyfix/BuyAnim$5;->val$elapsed:J

    const-wide/16 v3, 0x640

    cmp-long p1, v1, v3

    if-ltz p1, :cond_4

    invoke-static {}, Laurabuyfix/BuyAnim;->access$700()Z

    move-result p1

    if-nez p1, :cond_4

    .line 429
    invoke-static {v0}, Laurabuyfix/BuyAnim;->access$702(Z)Z

    .line 430
    iget p1, p0, Laurabuyfix/BuyAnim$5;->val$token:I

    iget-object v0, p0, Laurabuyfix/BuyAnim$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Laurabuyfix/BuyAnim$5;->val$root:Landroid/view/View;

    invoke-static {p1, v0, v1}, Laurabuyfix/BuyAnim;->access$800(ILandroid/app/Activity;Landroid/view/View;)V

    .line 432
    :cond_4
    iget-object p1, p0, Laurabuyfix/BuyAnim$5;->val$root:Landroid/view/View;

    new-instance v0, Laurabuyfix/BuyAnim$5$1;

    invoke-direct {v0, p0}, Laurabuyfix/BuyAnim$5$1;-><init>(Laurabuyfix/BuyAnim$5;)V

    const-wide/16 v1, 0x46

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method
