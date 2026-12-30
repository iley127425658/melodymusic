.class final Laurabuyfix/BuyOverlay$SnapDrawView;
.super Landroid/view/View;
.source "BuyOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SnapDrawView"
.end annotation


# instance fields
.field alpha:F

.field b:F

.field bg:I

.field bmp:Landroid/graphics/Bitmap;

.field l:F

.field final paint:Landroid/graphics/Paint;

.field r:F

.field rad:F

.field shaderBoundTo:Landroid/graphics/Bitmap;

.field showContent:Z

.field t:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1140
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 1133
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1136
    iput p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->alpha:F

    const/high16 p1, -0x1000000

    .line 1138
    iput p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bg:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 1157
    iget v0, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->b:F

    iget v1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    const/high16 v2, 0x3f800000    # 1.0f

    add-float v3, v1, v2

    cmpg-float v3, v0, v3

    if-lez v3, :cond_5

    iget v3, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->r:F

    iget v4, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    add-float v5, v4, v2

    cmpg-float v5, v3, v5

    if-gtz v5, :cond_0

    goto/16 :goto_1

    :cond_0
    sub-float/2addr v3, v4

    sub-float/2addr v0, v1

    .line 1158
    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 1159
    iget v3, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->rad:F

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1160
    iget-object v4, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1161
    iget-object v4, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    iget v5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->alpha:F

    invoke-static {v5, v3, v2}, Laurabuyfix/BuyOverlay;->access$2800(FFF)F

    move-result v2

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1162
    iget-object v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    iget v3, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bg:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1163
    iget v5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    iget v6, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    iget v7, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->r:F

    iget v8, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->b:F

    iget-object v11, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    move v9, v0

    move v10, v0

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1164
    iget-boolean v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->showContent:Z

    if-eqz v2, :cond_1

    iget-object v12, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bmp:Landroid/graphics/Bitmap;

    :cond_1
    if-eqz v12, :cond_5

    .line 1165
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/16 v3, 0xa

    if-le v2, v3, :cond_5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v2, v3, :cond_5

    .line 1166
    iget-object v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->shaderBoundTo:Landroid/graphics/Bitmap;

    if-eq v2, v12, :cond_2

    .line 1167
    iget-object v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v12, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1168
    iput-object v12, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->shaderBoundTo:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 1169
    :cond_2
    iget-object v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v2

    if-nez v2, :cond_3

    .line 1170
    iget-object v2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v12, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1172
    :cond_3
    :goto_0
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 1173
    iget v4, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->r:F

    iget v5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    sub-float/2addr v4, v5

    iget v5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->b:F

    iget v6, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    sub-float/2addr v5, v6

    div-float v6, v4, v2

    div-float/2addr v5, v3

    .line 1174
    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v6, v3, v5

    if-gez v6, :cond_4

    move v3, v5

    .line 1176
    :cond_4
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 1177
    invoke-virtual {v5, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1179
    iget v6, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    mul-float/2addr v2, v3

    sub-float/2addr v2, v4

    mul-float/2addr v2, v1

    sub-float/2addr v6, v2

    iget v1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    invoke-virtual {v5, v6, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1180
    iget-object v1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1181
    iget-object v1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1182
    iget v5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    iget v6, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    iget v7, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->r:F

    iget v8, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->b:F

    iget-object v11, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    move v9, v0

    move v10, v0

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_5
    :goto_1
    return-void
.end method

.method setBgColor(I)V
    .locals 1

    .line 1153
    iget v0, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bg:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bg:I

    invoke-virtual {p0}, Laurabuyfix/BuyOverlay$SnapDrawView;->invalidate()V

    :cond_0
    return-void
.end method

.method setBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1149
    iget-object v0, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bmp:Landroid/graphics/Bitmap;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Laurabuyfix/BuyOverlay$SnapDrawView;->invalidate()V

    :cond_0
    return-void
.end method

.method setFrameValues(FFFFFFZ)V
    .locals 0

    .line 1143
    iput p1, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->l:F

    iput p2, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->t:F

    iput p3, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->r:F

    iput p4, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->b:F

    .line 1144
    iput p5, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->rad:F

    iput p6, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->alpha:F

    iput-boolean p7, p0, Laurabuyfix/BuyOverlay$SnapDrawView;->showContent:Z

    .line 1145
    invoke-virtual {p0}, Laurabuyfix/BuyOverlay$SnapDrawView;->invalidate()V

    return-void
.end method
