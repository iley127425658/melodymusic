.class Laurabuyfix/NumberFlip$3$1;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip$3;->onViewDetachedFromWindow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/NumberFlip$3;


# direct methods
.method constructor <init>(Laurabuyfix/NumberFlip$3;)V
    .registers 2

    .line 118
    iput-object p1, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 121
    :try_start_0
    iget-object v0, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    iget-object v0, v0, Laurabuyfix/NumberFlip$3;->val$target:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_23

    iget-object v0, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    iget-object v0, v0, Laurabuyfix/NumberFlip$3;->val$fOv:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {v0}, Laurabuyfix/NumberFlip$ChartOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    iget-object v1, v1, Laurabuyfix/NumberFlip$3;->val$fWrap:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_23

    iget-object v0, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    iget-object v0, v0, Laurabuyfix/NumberFlip$3;->val$fWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Laurabuyfix/NumberFlip$3$1;->this$0:Laurabuyfix/NumberFlip$3;

    iget-object v1, v1, Laurabuyfix/NumberFlip$3;->val$fOv:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_23

    :catchall_23
    :cond_23
    return-void
.end method
