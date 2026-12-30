.class Laurabuyfix/NumberFlip$5;
.super Ljava/lang/Object;
.source "NumberFlip.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->flipSwapText(Landroid/widget/TextView;Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private swapped:Z

.field final synthetic val$finalText:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 461
    iput-object p1, p0, Laurabuyfix/NumberFlip$5;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/NumberFlip$5;->val$finalText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 462
    iput-boolean p1, p0, Laurabuyfix/NumberFlip$5;->swapped:Z

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 7

    .line 464
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, p1, v0

    const v2, 0x3e0f5c29    # 0.14f

    const/high16 v3, 0x42b40000    # 90.0f

    if-gez v1, :cond_1c

    div-float/2addr p1, v0

    mul-float/2addr v3, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p1, v2

    sub-float/2addr v0, p1

    goto :goto_35

    .line 471
    :cond_1c
    iget-boolean v1, p0, Laurabuyfix/NumberFlip$5;->swapped:Z

    if-nez v1, :cond_2a

    const/4 v1, 0x1

    iput-boolean v1, p0, Laurabuyfix/NumberFlip$5;->swapped:Z

    :try_start_23
    iget-object v1, p0, Laurabuyfix/NumberFlip$5;->val$tv:Landroid/widget/TextView;

    iget-object v4, p0, Laurabuyfix/NumberFlip$5;->val$finalText:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_2a

    :catchall_2a
    :cond_2a
    sub-float/2addr p1, v0

    div-float/2addr p1, v0

    const/high16 v0, -0x3d4c0000    # -90.0f

    mul-float/2addr v3, p1

    add-float/2addr v3, v0

    const v0, 0x3f5c28f6    # 0.86f

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    .line 476
    :goto_35
    iget-object p1, p0, Laurabuyfix/NumberFlip$5;->val$tv:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setRotationX(F)V

    .line 477
    iget-object p1, p0, Laurabuyfix/NumberFlip$5;->val$tv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    return-void
.end method
