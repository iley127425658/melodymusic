.class final Laurabuyfix/BuyAnim$7;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->playOutAndFinish(Landroid/app/Activity;Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/app/Activity;)V
    .locals 0

    .line 508
    iput-object p1, p0, Laurabuyfix/BuyAnim$7;->val$root:Landroid/view/View;

    iput-object p2, p0, Laurabuyfix/BuyAnim$7;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 510
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyAnim$7;->val$root:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/BuyAnim;->access$100(Landroid/view/View;FZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    :catchall_0
    invoke-static {}, Laurabuyfix/BuyAnim;->access$1000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_1
    iget-object p0, p0, Laurabuyfix/BuyAnim$7;->val$act:Landroid/app/Activity;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$1600(Landroid/app/Activity;)V

    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method
