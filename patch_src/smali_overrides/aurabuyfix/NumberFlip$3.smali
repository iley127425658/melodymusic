.class Laurabuyfix/NumberFlip$3;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->installOverlay(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/View;Z[IIIZJJ)Laurabuyfix/NumberFlip$ChartOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fOv:Laurabuyfix/NumberFlip$ChartOverlay;

.field final synthetic val$fWrap:Landroid/widget/FrameLayout;

.field final synthetic val$target:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Laurabuyfix/NumberFlip$ChartOverlay;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Laurabuyfix/NumberFlip$3;->val$fWrap:Landroid/widget/FrameLayout;

    iput-object p2, p0, Laurabuyfix/NumberFlip$3;->val$target:Landroid/view/View;

    iput-object p3, p0, Laurabuyfix/NumberFlip$3;->val$fOv:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .line 118
    :try_start_0
    iget-object p1, p0, Laurabuyfix/NumberFlip$3;->val$fWrap:Landroid/widget/FrameLayout;

    new-instance v0, Laurabuyfix/NumberFlip$3$1;

    invoke-direct {v0, p0}, Laurabuyfix/NumberFlip$3$1;-><init>(Laurabuyfix/NumberFlip$3;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_a

    :catchall_a
    return-void
.end method
