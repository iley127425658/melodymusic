.class Laurabuyfix/NumberFlip$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NumberFlip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->flip(Landroid/view/View;JJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private canceled:Z

.field final synthetic val$token:Ljava/lang/Object;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .registers 3

    .line 60
    iput-object p1, p0, Laurabuyfix/NumberFlip$2;->val$token:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/NumberFlip$2;->val$v:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Laurabuyfix/NumberFlip$2;->canceled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Laurabuyfix/NumberFlip$2;->canceled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .line 66
    iget-object p1, p0, Laurabuyfix/NumberFlip$2;->val$token:Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/NumberFlip$2;->val$v:Landroid/view/View;

    const v1, 0x51f10002

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    iget-boolean p1, p0, Laurabuyfix/NumberFlip$2;->canceled:Z

    if-eqz p1, :cond_22

    .line 67
    :cond_15
    iget-object p1, p0, Laurabuyfix/NumberFlip$2;->val$v:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setRotationX(F)V

    .line 68
    iget-object p1, p0, Laurabuyfix/NumberFlip$2;->val$v:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    :cond_22
    return-void
.end method
