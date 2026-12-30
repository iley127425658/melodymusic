.class Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->startSpin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

.field final synthetic val$base:F


# direct methods
.method constructor <init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;F)V
    .locals 0

    .line 150
    iput-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iput p2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->val$base:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 152
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 153
    iget-object v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iget v1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->val$base:F

    add-float/2addr v1, p1

    const/high16 p1, 0x43b40000    # 360.0f

    rem-float/2addr v1, p1

    invoke-static {v0, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->access$202(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;F)F

    .line 154
    iget-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iget-object p1, p1, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->rf:Laurabuyfix/NativeGlassView;

    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    invoke-static {p0}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->access$200(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;)F

    move-result p0

    invoke-virtual {p1, p0}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V

    return-void
.end method
