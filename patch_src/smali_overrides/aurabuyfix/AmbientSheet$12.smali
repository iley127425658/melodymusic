.class Laurabuyfix/AmbientSheet$12;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$hdl:Landroid/os/Handler;

.field final synthetic val$refreshFn:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Dialog;[Ljava/lang/Runnable;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 594
    iput-object p1, p0, Laurabuyfix/AmbientSheet$12;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/AmbientSheet$12;->val$refreshFn:[Ljava/lang/Runnable;

    iput-object p3, p0, Laurabuyfix/AmbientSheet$12;->val$hdl:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 596
    iget-object v0, p0, Laurabuyfix/AmbientSheet$12;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 597
    :cond_0
    iget-object v0, p0, Laurabuyfix/AmbientSheet$12;->val$refreshFn:[Ljava/lang/Runnable;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 598
    :cond_1
    iget-object v0, p0, Laurabuyfix/AmbientSheet$12;->val$hdl:Landroid/os/Handler;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
