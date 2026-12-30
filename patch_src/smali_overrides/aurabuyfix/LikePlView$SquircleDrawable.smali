.class final Laurabuyfix/LikePlView$SquircleDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "LikePlView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/LikePlView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SquircleDrawable"
.end annotation


# instance fields
.field private final color:I

.field private final paint:Landroid/graphics/Paint;

.field private final rad:F


# direct methods
.method constructor <init>(IF)V
    .locals 2

    .line 77
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 76
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/LikePlView$SquircleDrawable;->paint:Landroid/graphics/Paint;

    .line 77
    iput p1, p0, Laurabuyfix/LikePlView$SquircleDrawable;->color:I

    iput p2, p0, Laurabuyfix/LikePlView$SquircleDrawable;->rad:F

    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 79
    iget-object v0, p0, Laurabuyfix/LikePlView$SquircleDrawable;->paint:Landroid/graphics/Paint;

    iget v1, p0, Laurabuyfix/LikePlView$SquircleDrawable;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    invoke-virtual {p0}, Laurabuyfix/LikePlView$SquircleDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 81
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v4, p0, Laurabuyfix/LikePlView$SquircleDrawable;->rad:F

    invoke-static {v1, v2, v3, v0, v4}, Laurabuyfix/LikePlView;->access$000(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object p0, p0, Laurabuyfix/LikePlView$SquircleDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 83
    iget-object p0, p0, Laurabuyfix/LikePlView$SquircleDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 84
    iget-object p0, p0, Laurabuyfix/LikePlView$SquircleDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
