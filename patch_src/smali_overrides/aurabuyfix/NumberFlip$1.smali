.class Laurabuyfix/NumberFlip$1;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->flip(Landroid/view/View;JJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$token:Ljava/lang/Object;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Laurabuyfix/NumberFlip$1;->val$token:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/NumberFlip$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 44
    iget-object v0, p0, Laurabuyfix/NumberFlip$1;->val$token:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/NumberFlip$1;->val$v:Landroid/view/View;

    const v2, 0x51f10002

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 45
    :cond_12
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, p1, v0

    const v2, 0x3e0f5c29    # 0.14f

    const/high16 v3, 0x42b40000    # 90.0f

    if-gez v1, :cond_2e

    div-float/2addr p1, v0

    mul-float/2addr v3, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p1, v2

    sub-float/2addr v0, p1

    goto :goto_39

    :cond_2e
    sub-float/2addr p1, v0

    div-float/2addr p1, v0

    const/high16 v0, -0x3d4c0000    # -90.0f

    mul-float/2addr v3, p1

    add-float/2addr v3, v0

    const v0, 0x3f5c28f6    # 0.86f

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    .line 56
    :goto_39
    iget-object p1, p0, Laurabuyfix/NumberFlip$1;->val$v:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setRotationX(F)V

    .line 57
    iget-object p1, p0, Laurabuyfix/NumberFlip$1;->val$v:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method
