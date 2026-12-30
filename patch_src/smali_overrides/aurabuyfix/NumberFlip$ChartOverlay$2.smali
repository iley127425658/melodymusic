.class Laurabuyfix/NumberFlip$ChartOverlay$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NumberFlip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip$ChartOverlay;->startSweep(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/NumberFlip$ChartOverlay;


# direct methods
.method constructor <init>(Laurabuyfix/NumberFlip$ChartOverlay;)V
    .registers 2

    .line 244
    iput-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay$2;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 246
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay$2;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    const/high16 v0, 0x3f800000    # 1.0f

    # setter for: Laurabuyfix/NumberFlip$ChartOverlay;->progress:F
    invoke-static {p1, v0}, Laurabuyfix/NumberFlip$ChartOverlay;->access$102(Laurabuyfix/NumberFlip$ChartOverlay;F)F

    .line 247
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay$2;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {p1}, Laurabuyfix/NumberFlip$ChartOverlay;->invalidate()V

    return-void
.end method
