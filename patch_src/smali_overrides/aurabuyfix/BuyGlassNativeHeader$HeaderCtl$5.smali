.class Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$5;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->stopSpin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;


# direct methods
.method constructor <init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;)V
    .locals 0

    .line 173
    iput-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$5;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 175
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 176
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$5;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->rf:Laurabuyfix/NativeGlassView;

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    invoke-virtual {p0, p1}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V

    return-void
.end method
