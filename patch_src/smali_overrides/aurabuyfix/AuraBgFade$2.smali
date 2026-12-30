.class Laurabuyfix/AuraBgFade$2;
.super Ljava/lang/Object;
.source "AuraBgFade.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraBgFade;->crossfadeWindowBg(Landroid/app/Activity;IJZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$from:I

.field final synthetic val$toColor:I


# direct methods
.method constructor <init>(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput p1, p0, Laurabuyfix/AuraBgFade$2;->val$from:I

    iput p2, p0, Laurabuyfix/AuraBgFade$2;->val$toColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 62
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 63
    # getter for: Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;
    invoke-static {}, Laurabuyfix/AuraBgFade;->access$200()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_1f

    # getter for: Laurabuyfix/AuraBgFade;->sDrawable:Landroid/graphics/drawable/ColorDrawable;
    invoke-static {}, Laurabuyfix/AuraBgFade;->access$200()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    iget v1, p0, Laurabuyfix/AuraBgFade$2;->val$from:I

    iget v2, p0, Laurabuyfix/AuraBgFade$2;->val$toColor:I

    invoke-static {v1, v2, p1}, Laurabuyfix/UiScale;->lerpColor(IIF)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    :cond_1f
    return-void
.end method
