.class final Laurabuyfix/OobeFeaturesPage$DeckLayout;
.super Landroid/widget/FrameLayout;
.source "OobeFeaturesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/OobeFeaturesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DeckLayout"
.end annotation


# static fields
.field private static final EASE_DECK:Landroid/view/animation/Interpolator;


# instance fields
.field private final mArts:[Laurabuyfix/OobeFeatureArt;

.field private final mCards:[Landroid/view/View;

.field private mDownTime:J

.field private mDownX:F

.field private mDownY:F

.field private mDragging:Z

.field private mExiting:Z

.field private final mFlow:Laurabuyfix/OobeFlowView;

.field private mStartX:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 242
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->EASE_DECK:Landroid/view/animation/Interpolator;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Laurabuyfix/OobeFlowView;)V
    .registers 7

    .line 136
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x4

    .line 128
    new-array v0, p1, [Landroid/view/View;

    iput-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    .line 129
    new-array v0, p1, [Laurabuyfix/OobeFeatureArt;

    iput-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mArts:[Laurabuyfix/OobeFeatureArt;

    const/4 v0, 0x0

    .line 131
    iput-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    .line 132
    iput-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    const-wide/16 v1, 0x0

    .line 133
    iput-wide v1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownTime:J

    .line 137
    iput-object p2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    .line 138
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->setClipChildren(Z)V

    move p2, v0

    :goto_1b
    if-ge p2, p1, :cond_31

    .line 140
    invoke-direct {p0, p2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->buildCard(I)Landroid/view/View;

    move-result-object v1

    .line 141
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aput-object v1, v2, p2

    .line 142
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    :cond_31
    move p2, v0

    :goto_32
    if-ge p2, p1, :cond_3a

    .line 144
    invoke-direct {p0, p2, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZ)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_32

    .line 145
    :cond_3a
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->reorderBySlot()V

    .line 146
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->onLayoutChanged()V

    return-void
.end method

.method static synthetic access$200(Laurabuyfix/OobeFeaturesPage$DeckLayout;)Laurabuyfix/OobeFlowView;
    .registers 1

    .line 126
    iget-object p0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    return-object p0
.end method

.method static synthetic access$400(Laurabuyfix/OobeFeaturesPage$DeckLayout;IZJ)V
    .registers 5

    .line 126
    invoke-direct {p0, p1, p2, p3, p4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    return-void
.end method

.method static synthetic access$502(Laurabuyfix/OobeFeaturesPage$DeckLayout;Z)Z
    .registers 2

    .line 126
    iput-boolean p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    return p1
.end method

.method static synthetic access$600(Laurabuyfix/OobeFeaturesPage$DeckLayout;)Laurabuyfix/OobeFeaturesPage;
    .registers 1

    .line 126
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getParentRef()Laurabuyfix/OobeFeaturesPage;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Laurabuyfix/OobeFeaturesPage$DeckLayout;)V
    .registers 1

    .line 126
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->reorderBySlot()V

    return-void
.end method

.method private applyDragPose(F)V
    .registers 16

    .line 398
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_c

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    goto :goto_e

    :cond_c
    const/high16 v0, 0x43b40000    # 360.0f

    .line 399
    :goto_e
    sget v1, Laurabuyfix/OobeKit;->cardIndex:I

    .line 400
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aget-object v2, v2, v1

    .line 401
    invoke-virtual {p0, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->bringChildToFront(Landroid/view/View;)V

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, v0, v3

    .line 402
    invoke-virtual {v2, v4}, Landroid/view/View;->setPivotX(F)V

    .line 403
    invoke-virtual {v2, p1}, Landroid/view/View;->setTranslationX(F)V

    div-float v5, p1, v0

    const/high16 v6, 0x40b00000    # 5.5f

    mul-float/2addr v6, v5

    .line 404
    invoke-virtual {v2, v6}, Landroid/view/View;->setRotation(F)V

    .line 405
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x42700000    # 60.0f

    invoke-static {v7, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const v8, 0x3c449ba6    # 0.012f

    mul-float/2addr v6, v8

    add-float/2addr v6, v7

    .line 406
    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleY(F)V

    .line 408
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v6

    div-float/2addr v2, v0

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    :goto_58
    const/4 v6, 0x4

    if-ge v2, v6, :cond_101

    if-ne v2, v1, :cond_5f

    goto/16 :goto_fd

    .line 411
    :cond_5f
    invoke-direct {p0, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->slotOf(I)I

    move-result v6

    const/4 v8, 0x2

    if-le v6, v8, :cond_68

    goto/16 :goto_fd

    .line 413
    :cond_68
    iget-object v9, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aget-object v9, v9, v2

    .line 414
    invoke-virtual {v9, v4}, Landroid/view/View;->setPivotX(F)V

    const/high16 v10, -0x40800000    # -1.0f

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ne v6, v12, :cond_c5

    .line 416
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v6, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const v13, 0x3d75c28f    # 0.06f

    mul-float/2addr v12, v13

    cmpl-float v11, p1, v11

    if-ltz v11, :cond_8d

    move v10, v7

    :cond_8d
    mul-float/2addr v12, v10

    add-float/2addr v6, v12

    const/high16 v10, 0x41600000    # 14.0f

    mul-float/2addr v10, v5

    const v11, 0x40266666    # 2.6f

    add-float/2addr v10, v11

    const v11, 0x3f19999a    # 0.6f

    mul-float/2addr v11, v0

    sub-float v11, v7, v11

    mul-float/2addr v6, v11

    .line 419
    invoke-virtual {v9, v6}, Landroid/view/View;->setTranslationX(F)V

    .line 420
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v11

    invoke-virtual {v9, v6}, Landroid/view/View;->setTranslationY(F)V

    mul-float v6, v0, v3

    sub-float v6, v7, v6

    mul-float/2addr v10, v6

    .line 421
    invoke-virtual {v9, v10}, Landroid/view/View;->setRotation(F)V

    const v6, 0x3d3851f0    # 0.045000017f

    mul-float/2addr v6, v0

    mul-float/2addr v6, v3

    const v8, 0x3f747ae1    # 0.955f

    add-float/2addr v6, v8

    .line 423
    invoke-virtual {v9, v6}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v9, v6}, Landroid/view/View;->setScaleY(F)V

    goto :goto_fd

    :cond_c5
    if-ne v6, v8, :cond_fd

    .line 425
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v6, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v6

    neg-int v6, v6

    int-to-float v6, v6

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v12, 0x3d4ccccd    # 0.05f

    mul-float/2addr v8, v12

    cmpl-float v11, p1, v11

    if-ltz v11, :cond_e0

    move v10, v7

    :cond_e0
    mul-float/2addr v8, v10

    sub-float/2addr v6, v8

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v5

    const v10, -0x3fb33333    # -3.2f

    add-float/2addr v8, v10

    .line 427
    invoke-virtual {v9, v6}, Landroid/view/View;->setTranslationX(F)V

    .line 428
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v6, v10}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v9, v6}, Landroid/view/View;->setTranslationY(F)V

    .line 429
    invoke-virtual {v9, v8}, Landroid/view/View;->setRotation(F)V

    :cond_fd
    :goto_fd
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_58

    :cond_101
    return-void
.end method

.method private applySlotPose(IZ)V
    .registers 5

    const-wide/16 v0, 0xe6

    .line 219
    invoke-direct {p0, p1, p2, v0, v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    return-void
.end method

.method private applySlotPose(IZJ)V
    .registers 13

    .line 221
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aget-object v0, v0, p1

    .line 222
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v1

    if-lez v1, :cond_f

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v1

    goto :goto_19

    :cond_f
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x43b40000    # 360.0f

    invoke-static {v1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v1

    :goto_19
    int-to-float v1, v1

    .line 223
    invoke-direct {p0, p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->slotOf(I)I

    move-result p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v2, :cond_40

    .line 225
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v4, 0x40266666    # 2.6f

    const v5, 0x3f747ae1    # 0.955f

    const v6, 0x3f666666    # 0.9f

    goto :goto_89

    :cond_40
    const/4 v2, 0x2

    if-ne p1, v2, :cond_64

    .line 226
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {p1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v2, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v4, -0x3fb33333    # -3.2f

    const v5, 0x3f68f5c3    # 0.91f

    const v6, 0x3f428f5c    # 0.76f

    goto :goto_89

    :cond_64
    const/4 v2, 0x3

    if-ne p1, v2, :cond_83

    .line 227
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v2, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v5, 0x3f600000    # 0.875f

    move v6, v3

    goto :goto_89

    :cond_83
    const/high16 v5, 0x3f800000    # 1.0f

    move p1, v3

    move v2, p1

    move v4, v2

    move v6, v5

    :goto_89
    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v1, v7

    .line 228
    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 229
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v7

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 230
    invoke-virtual {v0, v3}, Landroid/view/View;->setElevation(F)V

    .line 231
    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationZ(F)V

    if-nez p2, :cond_ba

    .line 233
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 234
    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setRotation(F)V

    .line 235
    invoke-virtual {v0, v5}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setAlpha(F)V

    goto :goto_e8

    .line 237
    :cond_ba
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 238
    invoke-virtual {p1, p3, p4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Laurabuyfix/OobeFeaturesPage$DeckLayout;->EASE_DECK:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_e8
    return-void
.end method

.method private buildCard(I)Landroid/view/View;
    .registers 15

    .line 150
    # getter for: Laurabuyfix/OobeFeaturesPage;->ACCENTS:[I
    invoke-static {}, Laurabuyfix/OobeFeaturesPage;->access$100()[I

    move-result-object v0

    aget v0, v0, p1

    .line 151
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 152
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 153
    new-instance v3, Laurabuyfix/OobeFeaturesPage$DeckLayout$1;

    invoke-direct {v3, p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout$1;-><init>(Laurabuyfix/OobeFeaturesPage$DeckLayout;)V

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 158
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 159
    iget-object v4, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v4}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_2d

    const v4, -0xe3e3e2

    goto :goto_2e

    :cond_2d
    move v4, v5

    :goto_2e
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 160
    iget-object v4, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-virtual {v4, v6}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 161
    iget-object v4, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v4}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v4

    if-eqz v4, :cond_49

    const v4, -0xd3d3d2

    goto :goto_4c

    :cond_49
    const v4, -0x1a1a16

    :goto_4c
    invoke-virtual {v3, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 162
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "feat"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v6, p1, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "_badge"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 166
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 167
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 168
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x11

    .line 169
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 170
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 171
    iget-object v8, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v8, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0xffffff

    and-int/2addr v3, v0

    const/high16 v8, 0x1e000000

    or-int/2addr v3, v8

    .line 172
    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 173
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 174
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v3, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iget-object v8, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-virtual {v8, v9}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v8

    iget-object v10, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v10, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iget-object v10, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v10, v9}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    invoke-virtual {v2, v3, v8, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 175
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    const v8, 0x800033

    invoke-direct {v3, v7, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 176
    iget-object v9, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-virtual {v9, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iput v9, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 177
    iget-object v9, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v9, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iput v9, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 178
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 181
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "_title"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 182
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 183
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 184
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 185
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 186
    iget-object v11, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v11, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v11

    iput v11, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 187
    iget-object v11, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v11, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v11

    iput v11, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 188
    iget-object v11, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v12, 0x42680000    # 58.0f

    invoke-virtual {v11, v12}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v11

    iput v11, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 189
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "_desc"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41680000    # 14.5f

    .line 193
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 194
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v3}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 195
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-virtual {v3, v11}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const v11, 0x3f8ccccd    # 1.1f

    invoke-virtual {v2, v3, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 196
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 197
    iget-object v7, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v7, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 198
    iget-object v7, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    invoke-virtual {v7, v10}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 199
    iget-object v7, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v8, 0x42bc0000    # 94.0f

    invoke-virtual {v7, v8}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 200
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v2, Laurabuyfix/OobeFeatureArt;

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, p1, v0}, Laurabuyfix/OobeFeatureArt;-><init>(Landroid/content/Context;II)V

    .line 203
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mArts:[Laurabuyfix/OobeFeatureArt;

    aput-object v2, v0, p1

    .line 204
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-virtual {v0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v0

    const/16 v3, 0x50

    invoke-direct {p1, v5, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 205
    iget-object v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mFlow:Laurabuyfix/OobeFlowView;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {v0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 206
    invoke-virtual {v1, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v1
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 218
    invoke-static {p0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private getParentRef()Laurabuyfix/OobeFeaturesPage;
    .registers 2

    .line 279
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Laurabuyfix/OobeFeaturesPage;

    return-object v0
.end method

.method private next()V
    .registers 2

    const/4 v0, 0x1

    .line 282
    invoke-direct {p0, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->turn(I)V

    return-void
.end method

.method private prev()V
    .registers 2

    const/4 v0, -0x1

    .line 283
    invoke-direct {p0, v0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->turn(I)V

    return-void
.end method

.method private rebound()V
    .registers 5

    const/4 v0, 0x0

    .line 339
    iput-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    :goto_3
    const/4 v1, 0x4

    if-ge v0, v1, :cond_f

    const-wide/16 v1, 0xdc

    const/4 v3, 0x1

    .line 340
    invoke-direct {p0, v0, v3, v1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 341
    :cond_f
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->reorderBySlot()V

    .line 342
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method

.method private reorderBySlot()V
    .registers 4

    const/4 v0, 0x3

    :goto_1
    if-ltz v0, :cond_1d

    const/4 v1, 0x0

    .line 265
    :goto_4
    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    array-length v2, v2

    if-ge v1, v2, :cond_1a

    .line 266
    invoke-direct {p0, v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->slotOf(I)I

    move-result v2

    if-ne v2, v0, :cond_17

    iget-object v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aget-object v1, v2, v1

    invoke-virtual {p0, v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->bringChildToFront(Landroid/view/View;)V

    goto :goto_1a

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1a
    :goto_1a
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1d
    return-void
.end method

.method private slotOf(I)I
    .registers 3

    .line 213
    sget v0, Laurabuyfix/OobeKit;->cardIndex:I

    sub-int/2addr p1, v0

    rem-int/lit8 p1, p1, 0x4

    if-gez p1, :cond_9

    add-int/lit8 p1, p1, 0x4

    :cond_9
    return p1
.end method

.method private turn(I)V
    .registers 12

    .line 286
    iget-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 287
    iput-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    .line 288
    sget v1, Laurabuyfix/OobeKit;->cardIndex:I

    .line 289
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v2

    if-lez v2, :cond_15

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result v2

    goto :goto_1f

    :cond_15
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-static {v2, v3}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 290
    :goto_1f
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mCards:[Landroid/view/View;

    aget-object v4, v3, v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0xe6

    const/4 v9, 0x4

    if-lez p1, :cond_73

    .line 294
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 295
    invoke-virtual {p0, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->bringChildToFront(Landroid/view/View;)V

    .line 296
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    neg-int v2, v2

    int-to-float v2, v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v2, -0x3ee00000    # -10.0f

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0xc8

    .line 297
    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v2, Laurabuyfix/OobeFeaturesPage$DeckLayout;->EASE_DECK:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 p1, v1, 0x1

    .line 298
    rem-int/2addr p1, v9

    sput p1, Laurabuyfix/OobeKit;->cardIndex:I

    :goto_60
    if-ge v5, v9, :cond_6a

    if-eq v5, v1, :cond_67

    .line 300
    invoke-direct {p0, v5, v0, v7, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    :cond_67
    add-int/lit8 v5, v5, 0x1

    goto :goto_60

    .line 302
    :cond_6a
    new-instance p1, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;

    invoke-direct {p1, p0, v1}, Laurabuyfix/OobeFeaturesPage$DeckLayout$2;-><init>(Laurabuyfix/OobeFeaturesPage$DeckLayout;I)V

    invoke-virtual {p0, p1, v7, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_cf

    :cond_73
    sub-int/2addr v1, v0

    .line 312
    rem-int/2addr v1, v9

    add-int/2addr v1, v9

    rem-int/2addr v1, v9

    .line 313
    aget-object p1, v3, v1

    int-to-float v3, v2

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    .line 314
    invoke-virtual {p1, v3}, Landroid/view/View;->setPivotX(F)V

    .line 315
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->bringChildToFront(Landroid/view/View;)V

    neg-int v2, v2

    int-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    .line 316
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v2, -0x3ef00000    # -9.0f

    .line 317
    invoke-virtual {p1, v2}, Landroid/view/View;->setRotation(F)V

    .line 318
    invoke-virtual {p1, v6}, Landroid/view/View;->setAlpha(F)V

    .line 319
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 320
    invoke-virtual {p1, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v2, Laurabuyfix/OobeFeaturesPage$DeckLayout;->EASE_DECK:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 321
    sput v1, Laurabuyfix/OobeKit;->cardIndex:I

    :goto_bd
    if-ge v5, v9, :cond_c7

    if-eq v5, v1, :cond_c4

    .line 323
    invoke-direct {p0, v5, v0, v7, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    :cond_c4
    add-int/lit8 v5, v5, 0x1

    goto :goto_bd

    .line 325
    :cond_c7
    new-instance p1, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;

    invoke-direct {p1, p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout$3;-><init>(Laurabuyfix/OobeFeaturesPage$DeckLayout;)V

    invoke-virtual {p0, p1, v7, v8}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 335
    :goto_cf
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method


# virtual methods
.method animateToSlots(Z)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x4

    if-ge v0, v1, :cond_c

    const-wide/16 v1, 0xe6

    .line 272
    invoke-direct {p0, v0, p1, v1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applySlotPose(IZJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 273
    :cond_c
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->reorderBySlot()V

    .line 274
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getParentRef()Laurabuyfix/OobeFeaturesPage;

    move-result-object p1

    # invokes: Laurabuyfix/OobeFeaturesPage;->refreshDots()V
    invoke-static {p1}, Laurabuyfix/OobeFeaturesPage;->access$300(Laurabuyfix/OobeFeaturesPage;)V

    .line 275
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    .line 352
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 353
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_29

    .line 355
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mStartX:F

    .line 356
    iput v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownX:F

    .line 357
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownY:F

    .line 358
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownTime:J

    .line 359
    iput-boolean v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    return v3

    .line 362
    :cond_29
    iget-boolean v4, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    if-eqz v4, :cond_2e

    return v3

    :cond_2e
    const/4 v4, 0x2

    if-ne v0, v4, :cond_52

    .line 364
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mStartX:F

    sub-float/2addr p1, v0

    .line 365
    iget-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    if-nez v0, :cond_4a

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4a

    .line 366
    iput-boolean v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    .line 367
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    .line 369
    :cond_4a
    iget-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    if-eqz v0, :cond_51

    .line 370
    invoke-direct {p0, p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->applyDragPose(F)V

    :cond_51
    return v3

    :cond_52
    if-ne v0, v3, :cond_b6

    .line 375
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mStartX:F

    sub-float/2addr p1, v0

    .line 376
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {v0, v4}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    .line 377
    iget-boolean v4, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    if-nez v4, :cond_9f

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    int-to-float v1, v1

    cmpg-float v1, v4, v1

    if-gez v1, :cond_9f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownTime:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x190

    cmp-long v1, v4, v6

    if-gez v1, :cond_9f

    .line 378
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result p1

    if-lez p1, :cond_8c

    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->getWidth()I

    move-result p1

    int-to-float p1, p1

    goto :goto_8e

    :cond_8c
    const/high16 p1, 0x43b40000    # 360.0f

    .line 379
    :goto_8e
    iget v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDownX:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p1, v1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_9b

    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->prev()V

    goto :goto_b3

    :cond_9b
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->next()V

    goto :goto_b3

    :cond_9f
    neg-float v1, v0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_a8

    .line 381
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->next()V

    goto :goto_b3

    :cond_a8
    cmpl-float p1, p1, v0

    if-lez p1, :cond_b0

    .line 383
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->prev()V

    goto :goto_b3

    .line 385
    :cond_b0
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->rebound()V

    .line 387
    :goto_b3
    iput-boolean v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    return v3

    :cond_b6
    const/4 p1, 0x3

    if-ne v0, p1, :cond_bc

    .line 391
    invoke-direct {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->rebound()V

    :cond_bc
    return v3
.end method

.method jumpTo(I)V
    .registers 3

    .line 256
    rem-int/lit8 p1, p1, 0x4

    add-int/lit8 p1, p1, 0x4

    rem-int/lit8 p1, p1, 0x4

    .line 257
    iget-boolean v0, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    if-eqz v0, :cond_b

    return-void

    .line 258
    :cond_b
    sput p1, Laurabuyfix/OobeKit;->cardIndex:I

    const/4 p1, 0x1

    .line 259
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->animateToSlots(Z)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method onLayoutChanged()V
    .registers 1

    .line 245
    invoke-virtual {p0}, Laurabuyfix/OobeFeaturesPage$DeckLayout;->updateArtActive()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method updateArtActive()V
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1e

    .line 250
    sget v2, Laurabuyfix/OobeKit;->cardIndex:I

    if-ne v1, v2, :cond_13

    iget-boolean v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mDragging:Z

    if-nez v2, :cond_13

    iget-boolean v2, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mExiting:Z

    if-nez v2, :cond_13

    const/4 v2, 0x1

    goto :goto_14

    :cond_13
    move v2, v0

    .line 251
    :goto_14
    iget-object v3, p0, Laurabuyfix/OobeFeaturesPage$DeckLayout;->mArts:[Laurabuyfix/OobeFeatureArt;

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Laurabuyfix/OobeFeatureArt;->setActive(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1e
    return-void
.end method
