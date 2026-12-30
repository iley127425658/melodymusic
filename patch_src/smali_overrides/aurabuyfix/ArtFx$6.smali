.class Laurabuyfix/ArtFx$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ArtFx.java"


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

    .line 397
    iput-object p1, p0, Laurabuyfix/ArtFx$6;->val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 401
    :try_start_0
    iget-object p1, p0, Laurabuyfix/ArtFx$6;->val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;

    iget-object p1, p1, Laurabuyfix/ArtFx$FadeEnt;->st:Ljava/lang/Object;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Laurabuyfix/ArtFx;->writeT(Ljava/lang/Object;F)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_9

    .line 404
    :catchall_9
    iget-object p1, p0, Laurabuyfix/ArtFx$6;->val$fadeEnt:Laurabuyfix/ArtFx$FadeEnt;

    const/4 v0, 0x1

    iput-boolean v0, p1, Laurabuyfix/ArtFx$FadeEnt;->done:Z

    return-void
.end method
