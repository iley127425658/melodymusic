.class Laurabuyfix/LiquidGlassTabs$2;
.super Ljava/lang/Object;
.source "LiquidGlassTabs.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LiquidGlassTabs;->positionIndicator(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LiquidGlassTabs;

.field final synthetic val$startLeft:I

.field final synthetic val$startW:I

.field final synthetic val$targetLeft:I

.field final synthetic val$targetW:I


# direct methods
.method constructor <init>(Laurabuyfix/LiquidGlassTabs;IIII)V
    .locals 0

    .line 201
    iput-object p1, p0, Laurabuyfix/LiquidGlassTabs$2;->this$0:Laurabuyfix/LiquidGlassTabs;

    iput p2, p0, Laurabuyfix/LiquidGlassTabs$2;->val$startLeft:I

    iput p3, p0, Laurabuyfix/LiquidGlassTabs$2;->val$targetLeft:I

    iput p4, p0, Laurabuyfix/LiquidGlassTabs$2;->val$startW:I

    iput p5, p0, Laurabuyfix/LiquidGlassTabs$2;->val$targetW:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 203
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 204
    iget-object v0, p0, Laurabuyfix/LiquidGlassTabs$2;->this$0:Laurabuyfix/LiquidGlassTabs;

    invoke-static {v0}, Laurabuyfix/LiquidGlassTabs;->access$000(Laurabuyfix/LiquidGlassTabs;)Laurabuyfix/NativeGlassView;

    move-result-object v0

    invoke-virtual {v0}, Laurabuyfix/NativeGlassView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 205
    iget v1, p0, Laurabuyfix/LiquidGlassTabs$2;->val$startLeft:I

    int-to-float v2, v1

    iget v3, p0, Laurabuyfix/LiquidGlassTabs$2;->val$targetLeft:I

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 206
    iget v1, p0, Laurabuyfix/LiquidGlassTabs$2;->val$startW:I

    int-to-float v2, v1

    iget v3, p0, Laurabuyfix/LiquidGlassTabs$2;->val$targetW:I

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 207
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs$2;->this$0:Laurabuyfix/LiquidGlassTabs;

    invoke-static {p1}, Laurabuyfix/LiquidGlassTabs;->access$000(Laurabuyfix/LiquidGlassTabs;)Laurabuyfix/NativeGlassView;

    move-result-object p1

    invoke-virtual {p1, v0}, Laurabuyfix/NativeGlassView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs$2;->this$0:Laurabuyfix/LiquidGlassTabs;

    invoke-static {p0}, Laurabuyfix/LiquidGlassTabs;->access$000(Laurabuyfix/LiquidGlassTabs;)Laurabuyfix/NativeGlassView;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Laurabuyfix/NativeGlassView;->setScaleX(F)V

    return-void
.end method
