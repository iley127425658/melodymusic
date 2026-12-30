.class Laurabuyfix/AmbientSheet$13;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$afterChange:Ljava/lang/Runnable;

.field final synthetic val$hdl:Landroid/os/Handler;

.field final synthetic val$tick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 601
    iput-object p1, p0, Laurabuyfix/AmbientSheet$13;->val$hdl:Landroid/os/Handler;

    iput-object p2, p0, Laurabuyfix/AmbientSheet$13;->val$tick:Ljava/lang/Runnable;

    iput-object p3, p0, Laurabuyfix/AmbientSheet$13;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 603
    :try_start_0
    iget-object p1, p0, Laurabuyfix/AmbientSheet$13;->val$hdl:Landroid/os/Handler;

    iget-object v0, p0, Laurabuyfix/AmbientSheet$13;->val$tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    :catchall_0
    iget-object p1, p0, Laurabuyfix/AmbientSheet$13;->val$afterChange:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 605
    :try_start_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_0
    return-void
.end method
