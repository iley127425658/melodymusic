.class Laurabuyfix/SwipeNext$7;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->startSpringBack(Laurabuyfix/SwipeNext$Holder;FJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$durationMs:J

.field final synthetic val$fromOff:F

.field final synthetic val$h:Laurabuyfix/SwipeNext$Holder;

.field final synthetic val$myGen:I


# direct methods
.method constructor <init>(ILaurabuyfix/SwipeNext$Holder;FJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput p1, p0, Laurabuyfix/SwipeNext$7;->val$myGen:I

    iput-object p2, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    iput p3, p0, Laurabuyfix/SwipeNext$7;->val$fromOff:F

    iput-wide p4, p0, Laurabuyfix/SwipeNext$7;->val$durationMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 8

    .line 449
    iget v0, p0, Laurabuyfix/SwipeNext$7;->val$myGen:I

    iget-object v1, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    iget v1, v1, Laurabuyfix/SwipeNext$Holder;->gen:I

    if-eq v0, v1, :cond_9

    return-void

    .line 450
    :cond_9
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    .line 451
    instance-of v0, p1, Ljava/lang/Float;

    if-nez v0, :cond_12

    return-void

    .line 452
    :cond_12
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const v0, 0x3f8f5c29    # 1.12f

    .line 454
    # invokes: Laurabuyfix/SwipeNext;->easeOutBack(FF)F
    invoke-static {p1, v0}, Laurabuyfix/SwipeNext;->access$1200(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    .line 455
    iget v2, p0, Laurabuyfix/SwipeNext$7;->val$fromOff:F

    mul-float/2addr v2, v0

    .line 456
    iget-object v0, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {v0, v3}, Laurabuyfix/SwipeNext$Holder;->dp(F)F

    move-result v0

    neg-float v0, v0

    iget v3, p0, Laurabuyfix/SwipeNext$7;->val$fromOff:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    neg-float v3, v3

    const v4, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    cmpg-float v3, v2, v0

    if-gez v3, :cond_43

    move v2, v0

    .line 458
    :cond_43
    iget-object v0, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    invoke-virtual {v0, v2}, Laurabuyfix/SwipeNext$Holder;->setOff(F)V

    .line 460
    iget-wide v2, p0, Laurabuyfix/SwipeNext$7;->val$durationMs:J

    const-wide/16 v4, 0xe6

    cmp-long v0, v2, v4

    if-ltz v0, :cond_5f

    .line 461
    iget-object v0, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    const v2, 0x3f866666    # 1.05f

    mul-float/2addr p1, v2

    sub-float/2addr v1, p1

    const/4 p1, 0x0

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    goto :goto_63

    .line 463
    :cond_5f
    iget-object p1, p0, Laurabuyfix/SwipeNext$7;->val$h:Laurabuyfix/SwipeNext$Holder;

    iput v1, p1, Laurabuyfix/SwipeNext$Holder;->revealAlpha:F

    :goto_63
    return-void
.end method
