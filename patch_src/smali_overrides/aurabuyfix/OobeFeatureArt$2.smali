.class Laurabuyfix/OobeFeatureArt$2;
.super Ljava/lang/Object;
.source "OobeFeatureArt.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFeatureArt;->syncAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFeatureArt;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeatureArt;)V
    .registers 2

    .line 71
    iput-object p1, p0, Laurabuyfix/OobeFeatureArt$2;->this$0:Laurabuyfix/OobeFeatureArt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 8

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 74
    iget-object p1, p0, Laurabuyfix/OobeFeatureArt$2;->this$0:Laurabuyfix/OobeFeatureArt;

    # getter for: Laurabuyfix/OobeFeatureArt;->mLastTick:J
    invoke-static {p1}, Laurabuyfix/OobeFeatureArt;->access$100(Laurabuyfix/OobeFeatureArt;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-ltz p1, :cond_1d

    const-wide/16 v4, 0xc8

    cmp-long p1, v2, v4

    if-gez p1, :cond_1d

    .line 75
    iget-object p1, p0, Laurabuyfix/OobeFeatureArt$2;->this$0:Laurabuyfix/OobeFeatureArt;

    # += operator for: Laurabuyfix/OobeFeatureArt;->mElapsed:J
    invoke-static {p1, v2, v3}, Laurabuyfix/OobeFeatureArt;->access$214(Laurabuyfix/OobeFeatureArt;J)J

    .line 76
    :cond_1d
    iget-object p1, p0, Laurabuyfix/OobeFeatureArt$2;->this$0:Laurabuyfix/OobeFeatureArt;

    # setter for: Laurabuyfix/OobeFeatureArt;->mLastTick:J
    invoke-static {p1, v0, v1}, Laurabuyfix/OobeFeatureArt;->access$102(Laurabuyfix/OobeFeatureArt;J)J

    .line 77
    iget-object p1, p0, Laurabuyfix/OobeFeatureArt$2;->this$0:Laurabuyfix/OobeFeatureArt;

    invoke-virtual {p1}, Laurabuyfix/OobeFeatureArt;->invalidate()V

    return-void
.end method
