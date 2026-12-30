.class final Laurabuyfix/BuyAnim$6;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->playIn(Landroid/app/Activity;Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$root:Landroid/view/View;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(ILandroid/view/View;Landroid/app/Activity;)V
    .locals 0

    .line 466
    iput p1, p0, Laurabuyfix/BuyAnim$6;->val$token:I

    iput-object p2, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    iput-object p3, p0, Laurabuyfix/BuyAnim$6;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 469
    :try_start_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 470
    :try_start_1
    iget v1, p0, Laurabuyfix/BuyAnim$6;->val$token:I

    invoke-static {}, Laurabuyfix/BuyAnim;->access$400()I

    move-result v2

    if-ne v1, v2, :cond_3

    invoke-static {}, Laurabuyfix/BuyAnim;->access$500()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 471
    :cond_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1100()V

    .line 472
    iget-object v1, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-static {v1}, Laurabuyfix/BuyAnim;->access$1200(Landroid/view/View;)V

    .line 473
    iget-object v1, p0, Laurabuyfix/BuyAnim$6;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-static {v1, v2}, Laurabuyfix/BuyAnim;->access$1300(Landroid/app/Activity;Landroid/view/View;)V

    .line 474
    iget-object v1, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-static {v1}, Laurabuyfix/BuyAnim;->access$1400(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object v5

    const/4 v1, 0x0

    if-eqz v5, :cond_1

    .line 475
    invoke-virtual {v5, v1}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 476
    :cond_1
    iget-object v2, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V

    .line 477
    iget-object v2, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 478
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1500()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {}, Laurabuyfix/BuyAnim;->access$1500()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 479
    :cond_2
    iget v2, p0, Laurabuyfix/BuyAnim$6;->val$token:I

    iget-object v3, p0, Laurabuyfix/BuyAnim$6;->val$act:Landroid/app/Activity;

    iget-object v4, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-static/range {v2 .. v7}, Laurabuyfix/BuyAnim;->access$900(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V

    .line 480
    monitor-exit v0

    goto :goto_1

    .line 470
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 480
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 482
    :catchall_1
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_3
    iget v1, p0, Laurabuyfix/BuyAnim$6;->val$token:I

    invoke-static {}, Laurabuyfix/BuyAnim;->access$400()I

    move-result v2

    if-ne v1, v2, :cond_4

    iget-object p0, p0, Laurabuyfix/BuyAnim$6;->val$root:Landroid/view/View;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$300(Landroid/view/View;)V

    :cond_4
    monitor-exit v0

    :goto_1
    return-void

    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method
