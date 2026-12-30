.class Laurabuyfix/ArtFx$5;
.super Ljava/lang/Object;
.source "ArtFx.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ArtFx;->startRowAnim(Laurabuyfix/ArtFx$FadeEnt;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;


# direct methods
.method constructor <init>(Laurabuyfix/ArtFx$FadeEnt;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 388
    iput-object p1, p0, Laurabuyfix/ArtFx$5;->val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 392
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ArtFx$5;->val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;

    iget-object v0, v0, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Laurabuyfix/ArtFx;->writeT(Ljava/lang/Object;F)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    return-void
.end method
