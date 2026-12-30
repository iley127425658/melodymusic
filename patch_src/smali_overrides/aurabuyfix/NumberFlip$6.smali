.class Laurabuyfix/NumberFlip$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NumberFlip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NumberFlip;->flipSwapText(Landroid/widget/TextView;Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$finalText:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    .line 480
    iput-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Laurabuyfix/NumberFlip$6;->val$finalText:Ljava/lang/String;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .line 482
    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setRotationX(F)V

    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    iget-object v0, p0, Laurabuyfix/NumberFlip$6;->val$finalText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 485
    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setRotationX(F)V

    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    iget-object p1, p0, Laurabuyfix/NumberFlip$6;->val$tv:Landroid/widget/TextView;

    iget-object v0, p0, Laurabuyfix/NumberFlip$6;->val$finalText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
