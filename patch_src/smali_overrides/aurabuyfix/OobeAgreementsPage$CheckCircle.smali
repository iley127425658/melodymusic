.class Laurabuyfix/OobeAgreementsPage$CheckCircle;
.super Landroid/view/View;
.source "OobeAgreementsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/OobeAgreementsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CheckCircle"
.end annotation


# instance fields
.field private mChecked:Z

.field private final mPaint:Landroid/graphics/Paint;

.field private final mPath:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    .line 169
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 167
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    .line 168
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    .line 169
    iput-boolean p2, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mChecked:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 172
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 173
    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v4

    .line 174
    iget-boolean v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mChecked:Z

    if-eqz v4, :cond_94

    .line 175
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 176
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    const v5, -0xff8e1d

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 178
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 179
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 180
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3dae147b    # 0.085f

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 181
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 182
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 183
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 184
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v3

    sub-float v5, v0, v5

    const v6, 0x3ca3d70a    # 0.02f

    mul-float/2addr v6, v3

    add-float/2addr v6, v2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 185
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v5, v3

    sub-float v5, v0, v5

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v3

    add-float/2addr v6, v2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 186
    iget-object v4, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    invoke-virtual {v4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 187
    iget-object v0, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_b6

    .line 189
    :cond_94
    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 190
    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3d75c28f    # 0.06f

    mul-float/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 191
    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    const v4, -0x383834

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 192
    iget-object v1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_b6
    return-void
.end method

.method setChecked(Z)V
    .registers 2

    .line 170
    iput-boolean p1, p0, Laurabuyfix/OobeAgreementsPage$CheckCircle;->mChecked:Z

    invoke-virtual {p0}, Laurabuyfix/OobeAgreementsPage$CheckCircle;->invalidate()V

    return-void
.end method
