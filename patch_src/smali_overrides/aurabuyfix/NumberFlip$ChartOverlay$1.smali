.class Laurabuyfix/NumberFlip$ChartOverlay$1;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

    .line 238
    iput-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay$1;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 240
    iget-object v0, p0, Laurabuyfix/NumberFlip$ChartOverlay$1;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Laurabuyfix/NumberFlip$ChartOverlay;->progress:F
    invoke-static {v0, p1}, Laurabuyfix/NumberFlip$ChartOverlay;->access$102(Laurabuyfix/NumberFlip$ChartOverlay;F)F

    .line 241
    iget-object p1, p0, Laurabuyfix/NumberFlip$ChartOverlay$1;->this$0:Laurabuyfix/NumberFlip$ChartOverlay;

    invoke-virtual {p1}, Laurabuyfix/NumberFlip$ChartOverlay;->invalidate()V

    return-void
.end method
