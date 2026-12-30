.class Laurabuyfix/NativeGlassView$2;
.super Ljava/lang/Object;
.source "NativeGlassView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeGlassView;->animatePress(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/NativeGlassView;


# direct methods
.method constructor <init>(Laurabuyfix/NativeGlassView;)V
    .locals 0

    .line 516
    iput-object p1, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 518
    iget-object v0, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Laurabuyfix/NativeGlassView;->access$302(Laurabuyfix/NativeGlassView;F)F

    .line 519
    iget-object p1, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-static {p1}, Laurabuyfix/NativeGlassView;->access$400(Laurabuyfix/NativeGlassView;)Z

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    iget-object p1, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-static {p1}, Laurabuyfix/NativeGlassView;->access$300(Laurabuyfix/NativeGlassView;)F

    move-result p1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    .line 520
    :cond_0
    iget-object p1, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1, v0}, Laurabuyfix/NativeGlassView;->setScaleX(F)V

    .line 521
    iget-object p1, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1, v0}, Laurabuyfix/NativeGlassView;->setScaleY(F)V

    .line 522
    iget-object p0, p0, Laurabuyfix/NativeGlassView$2;->this$0:Laurabuyfix/NativeGlassView;

    invoke-virtual {p0}, Laurabuyfix/NativeGlassView;->invalidate()V

    return-void
.end method
