.class Laurabuyfix/ThemeFade$1;
.super Ljava/lang/Object;
.source "ThemeFade.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ThemeFade;->runCrossfade(Landroid/app/Activity;IIJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cd:Landroid/graphics/drawable/ColorDrawable;

.field final synthetic val$from:I

.field final synthetic val$to:I


# direct methods
.method constructor <init>(Landroid/graphics/drawable/ColorDrawable;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Laurabuyfix/ThemeFade$1;->val$cd:Landroid/graphics/drawable/ColorDrawable;

    iput p2, p0, Laurabuyfix/ThemeFade$1;->val$from:I

    iput p3, p0, Laurabuyfix/ThemeFade$1;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 64
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 65
    iget-object v0, p0, Laurabuyfix/ThemeFade$1;->val$cd:Landroid/graphics/drawable/ColorDrawable;

    iget v1, p0, Laurabuyfix/ThemeFade$1;->val$from:I

    iget v2, p0, Laurabuyfix/ThemeFade$1;->val$to:I

    invoke-static {v1, v2, p1}, Laurabuyfix/UiScale;->lerpColor(IIF)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    return-void
.end method
