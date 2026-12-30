.class Laurabuyfix/NumberFlip$4;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->installOverlay(Ljava/lang/Object;Landroid/view/ViewGroup;Landroid/view/View;Z[IIIZJJ)Laurabuyfix/NumberFlip$ChartOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$target:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 139
    iput-object p1, p0, Laurabuyfix/NumberFlip$4;->val$target:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 142
    :try_start_0
    iget-object v0, p0, Laurabuyfix/NumberFlip$4;->val$target:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 143
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 144
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 145
    iget-object v1, p0, Laurabuyfix/NumberFlip$4;->val$target:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_10

    :catchall_10
    return-void
.end method
