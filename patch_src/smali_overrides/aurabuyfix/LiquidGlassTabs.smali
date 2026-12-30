.class public Laurabuyfix/LiquidGlassTabs;
.super Landroid/widget/FrameLayout;
.source "LiquidGlassTabs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;
    }
.end annotation


# instance fields
.field private accent:I

.field private final bgGlass:Laurabuyfix/NativeGlassView;

.field private final dark:Z

.field private final density:F

.field private final indGlass:Laurabuyfix/NativeGlassView;

.field private final labels:[Ljava/lang/String;

.field private final listener:Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;

.field private normalColor:I

.field private final padPx:F

.field private final row:Landroid/widget/LinearLayout;

.field private selected:I

.field private slideAnim:Landroid/animation/ValueAnimator;

.field private final tabViews:[Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroid/view/View;[Ljava/lang/String;Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;)V
    .locals 6

    .line 33
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    const/4 v1, 0x0

    .line 29
    iput-object v1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    .line 34
    iput-boolean p2, p0, Laurabuyfix/LiquidGlassTabs;->dark:Z

    .line 35
    iput-object p4, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    .line 36
    iput-object p5, p0, Laurabuyfix/LiquidGlassTabs;->listener:Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p5

    iget p5, p5, Landroid/util/DisplayMetrics;->density:F

    iput p5, p0, Laurabuyfix/LiquidGlassTabs;->density:F

    const/high16 p5, 0x40600000    # 3.5f

    .line 38
    invoke-direct {p0, p5}, Laurabuyfix/LiquidGlassTabs;->dp(F)F

    move-result p5

    iput p5, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    if-eqz p2, :cond_0

    const v1, -0x9d5f01

    goto :goto_0

    :cond_0
    const v1, -0xcb7d01

    .line 39
    :goto_0
    iput v1, p0, Laurabuyfix/LiquidGlassTabs;->accent:I

    if-eqz p2, :cond_1

    const v1, -0x65655e

    goto :goto_1

    :cond_1
    const v1, -0x85857c

    .line 40
    :goto_1
    iput v1, p0, Laurabuyfix/LiquidGlassTabs;->normalColor:I

    .line 41
    array-length v1, p4

    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Laurabuyfix/LiquidGlassTabs;->tabViews:[Landroid/widget/TextView;

    .line 43
    new-instance v1, Laurabuyfix/NativeGlassView;

    invoke-direct {v1, p1, p2}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Laurabuyfix/LiquidGlassTabs;->bgGlass:Laurabuyfix/NativeGlassView;

    .line 44
    invoke-virtual {v1, p3}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    const/4 v2, 0x0

    .line 45
    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setBlurDp(F)V

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41200000    # 10.0f

    .line 46
    invoke-virtual {v1, v4, v3}, Laurabuyfix/NativeGlassView;->setRefractionDp(FF)V

    if-eqz p2, :cond_2

    const v3, 0x1fffffff

    goto :goto_2

    :cond_2
    const/high16 v3, 0x14000000

    .line 48
    :goto_2
    invoke-virtual {v1, v3}, Laurabuyfix/NativeGlassView;->setTintColor(I)V

    .line 49
    invoke-virtual {v1, v0}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    .line 50
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, v1, v3}, Laurabuyfix/LiquidGlassTabs;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    new-instance v1, Laurabuyfix/NativeGlassView;

    invoke-direct {v1, p1, p2}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    .line 54
    invoke-virtual {v1, p3}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    .line 55
    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setBlurDp(F)V

    const/high16 p3, 0x41000000    # 8.0f

    .line 56
    invoke-virtual {v1, p3, v4}, Laurabuyfix/NativeGlassView;->setRefractionDp(FF)V

    if-eqz p2, :cond_3

    const p2, 0x45ffffff    # 8191.9995f

    goto :goto_3

    :cond_3
    const p2, -0x8000001

    .line 58
    :goto_3
    invoke-virtual {v1, p2}, Laurabuyfix/NativeGlassView;->setTintColor(I)V

    .line 59
    invoke-virtual {v1, v0}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    const/4 p2, 0x4

    .line 60
    invoke-virtual {v1, p2}, Laurabuyfix/NativeGlassView;->setVisibility(I)V

    .line 61
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 62
    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 63
    invoke-virtual {p0, v1, p2}, Laurabuyfix/LiquidGlassTabs;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    iput-object p2, p0, Laurabuyfix/LiquidGlassTabs;->row:Landroid/widget/LinearLayout;

    .line 66
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p3, 0x11

    .line 67
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    move p2, v0

    .line 68
    :goto_4
    array-length p5, p4

    if-ge p2, p5, :cond_4

    .line 70
    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static/range {p5 .. p5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 71
    aget-object v1, p4, p2

    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41580000    # 13.5f

    .line 72
    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    invoke-virtual {p5, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    .line 74
    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 75
    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 76
    new-instance v1, Laurabuyfix/LiquidGlassTabs$1;

    invoke-direct {v1, p0, p2}, Laurabuyfix/LiquidGlassTabs$1;-><init>(Laurabuyfix/LiquidGlassTabs;I)V

    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object v1, p0, Laurabuyfix/LiquidGlassTabs;->row:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {v1, p5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    iget-object v1, p0, Laurabuyfix/LiquidGlassTabs;->tabViews:[Landroid/widget/TextView;

    aput-object p5, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    .line 84
    :cond_4
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->row:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p2 .. p2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Laurabuyfix/LiquidGlassTabs;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-direct {p0}, Laurabuyfix/LiquidGlassTabs;->applyTabColors()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/LiquidGlassTabs;)Laurabuyfix/NativeGlassView;
    .locals 0

    .line 14
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    return-object p0
.end method

.method private applyTabColors()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 103
    :goto_0
    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->tabViews:[Landroid/widget/TextView;

    array-length v3, v2

    if-ge v1, v3, :cond_3

    .line 104
    iget v3, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    if-ne v1, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v0

    .line 105
    :goto_1
    aget-object v2, v2, v1

    if-eqz v3, :cond_1

    iget v4, p0, Laurabuyfix/LiquidGlassTabs;->accent:I

    goto :goto_2

    :cond_1
    iget v4, p0, Laurabuyfix/LiquidGlassTabs;->normalColor:I

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->tabViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_2

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_2
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private dp(F)F
    .locals 0

    .line 89
    iget p0, p0, Laurabuyfix/LiquidGlassTabs;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private ensureIndicatorPlaced()V
    .locals 6

    .line 145
    invoke-virtual {p0}, Laurabuyfix/LiquidGlassTabs;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/LiquidGlassTabs;->getHeight()I

    move-result v1

    if-lez v0, :cond_2

    if-lez v1, :cond_2

    .line 146
    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    array-length v2, v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    int-to-float v1, v1

    .line 147
    iget v2, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v0, v0

    .line 148
    iget v2, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    array-length v2, v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 149
    invoke-direct {p0, v2}, Laurabuyfix/LiquidGlassTabs;->dp(F)F

    move-result v2

    mul-float/2addr v3, v2

    sub-float v3, v0, v3

    .line 150
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 151
    iget v4, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    iget v5, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    int-to-float v5, v5

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    add-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 152
    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v2}, Laurabuyfix/NativeGlassView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 153
    iget v4, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v4, v3, :cond_1

    iget v4, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v4, v1, :cond_1

    iget v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v4, v0, :cond_1

    iget v4, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    .line 154
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v4, v2, :cond_1

    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    .line 155
    invoke-virtual {v2}, Laurabuyfix/NativeGlassView;->getWidth()I

    move-result v2

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v2}, Laurabuyfix/NativeGlassView;->getHeight()I

    move-result v2

    if-ne v2, v1, :cond_1

    iget-object v1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    .line 156
    invoke-virtual {v1}, Laurabuyfix/NativeGlassView;->getLeft()I

    move-result v1

    if-ne v1, v0, :cond_1

    iget-object v0, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v0}, Laurabuyfix/NativeGlassView;->getTop()I

    move-result v0

    iget v1, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    .line 157
    invoke-virtual {v0}, Laurabuyfix/NativeGlassView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    .line 158
    invoke-direct {p0, v0}, Laurabuyfix/LiquidGlassTabs;->positionIndicator(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private positionIndicator(Z)V
    .locals 11

    .line 163
    invoke-virtual {p0}, Laurabuyfix/LiquidGlassTabs;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Laurabuyfix/LiquidGlassTabs;->getHeight()I

    move-result v1

    if-lez v0, :cond_b

    if-lez v1, :cond_b

    .line 164
    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    array-length v2, v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    int-to-float v1, v1

    .line 165
    iget v2, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v0, v0

    .line 166
    iget v2, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget-object v2, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    array-length v2, v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 167
    invoke-direct {p0, v2}, Laurabuyfix/LiquidGlassTabs;->dp(F)F

    move-result v4

    mul-float/2addr v3, v4

    sub-float v3, v0, v3

    .line 168
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 169
    iget v3, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    iget v5, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    int-to-float v5, v5

    mul-float/2addr v5, v0

    add-float/2addr v3, v5

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 170
    iget v0, p0, Laurabuyfix/LiquidGlassTabs;->padPx:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 172
    iget-object v3, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v3}, Laurabuyfix/NativeGlassView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x0

    if-nez p1, :cond_6

    .line 174
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 175
    :cond_1
    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne p1, v10, :cond_3

    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne p1, v8, :cond_3

    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne p1, v0, :cond_3

    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    move p1, v4

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    .line 176
    :goto_1
    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 177
    iput v8, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 178
    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 179
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 180
    iget-object v5, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v5}, Laurabuyfix/NativeGlassView;->getVisibility()I

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {v5, v4}, Laurabuyfix/NativeGlassView;->setVisibility(I)V

    :cond_4
    if-eqz p1, :cond_5

    .line 181
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1, v3}, Laurabuyfix/NativeGlassView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    :cond_5
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v10, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 185
    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 184
    invoke-virtual {p1, v4, v3}, Laurabuyfix/NativeGlassView;->measure(II)V

    .line 186
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    add-int/2addr v10, v8

    add-int/2addr v1, v0

    invoke-virtual {p1, v8, v0, v10, v1}, Laurabuyfix/NativeGlassView;->layout(IIII)V

    .line 187
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {p0, v2}, Laurabuyfix/NativeGlassView;->setScaleX(F)V

    return-void

    .line 191
    :cond_6
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1}, Laurabuyfix/NativeGlassView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1, v4}, Laurabuyfix/NativeGlassView;->setVisibility(I)V

    .line 193
    :cond_7
    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-lez p1, :cond_8

    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    move v7, p1

    goto :goto_2

    :cond_8
    move v7, v8

    .line 194
    :goto_2
    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-lez p1, :cond_9

    iget p1, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    move v9, p1

    goto :goto_3

    :cond_9
    move v9, v10

    .line 195
    :goto_3
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 196
    :cond_a
    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 197
    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x168

    .line 198
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 199
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    sget-object v0, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 200
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    invoke-virtual {p1, v2}, Laurabuyfix/NativeGlassView;->setScaleX(F)V

    .line 201
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Laurabuyfix/LiquidGlassTabs$2;

    move-object v5, v0

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Laurabuyfix/LiquidGlassTabs$2;-><init>(Laurabuyfix/LiquidGlassTabs;IIII)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 212
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_b
    :goto_4
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private setSelectedInternal(IZZ)V
    .locals 2

    if-ltz p1, :cond_3

    .line 120
    iget-object v0, p0, Laurabuyfix/LiquidGlassTabs;->labels:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_2

    .line 121
    :cond_0
    iget v0, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 122
    :goto_0
    iput p1, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    if-nez v0, :cond_2

    if-nez p3, :cond_2

    .line 124
    invoke-direct {p0, v1}, Laurabuyfix/LiquidGlassTabs;->positionIndicator(Z)V

    goto :goto_1

    .line 126
    :cond_2
    invoke-direct {p0}, Laurabuyfix/LiquidGlassTabs;->applyTabColors()V

    .line 127
    invoke-direct {p0, p2}, Laurabuyfix/LiquidGlassTabs;->positionIndicator(Z)V

    :goto_1
    if-eqz p3, :cond_3

    .line 129
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->listener:Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;->onTabSelected(I)V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public getBackgroundGlass()Laurabuyfix/NativeGlassView;
    .locals 0

    .line 93
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->bgGlass:Laurabuyfix/NativeGlassView;

    return-object p0
.end method

.method public getIndicatorGlass()Laurabuyfix/NativeGlassView;
    .locals 0

    .line 94
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->indGlass:Laurabuyfix/NativeGlassView;

    return-object p0
.end method

.method public getSelectedIndex()I
    .locals 0

    .line 92
    iget p0, p0, Laurabuyfix/LiquidGlassTabs;->selected:I

    return p0
.end method

.method public getTabViews()[Landroid/widget/TextView;
    .locals 0

    .line 91
    iget-object p0, p0, Laurabuyfix/LiquidGlassTabs;->tabViews:[Landroid/widget/TextView;

    return-object p0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 138
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 141
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs;->slideAnim:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_0

    invoke-direct {p0}, Laurabuyfix/LiquidGlassTabs;->ensureIndicatorPlaced()V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 133
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    const/4 p1, 0x0

    .line 134
    invoke-direct {p0, p1}, Laurabuyfix/LiquidGlassTabs;->positionIndicator(Z)V

    return-void
.end method

.method public selectTab(IZZ)V
    .locals 0

    .line 116
    invoke-direct {p0, p1, p2, p3}, Laurabuyfix/LiquidGlassTabs;->setSelectedInternal(IZZ)V

    return-void
.end method

.method public setColors(II)V
    .locals 0

    .line 97
    iput p1, p0, Laurabuyfix/LiquidGlassTabs;->accent:I

    .line 98
    iput p2, p0, Laurabuyfix/LiquidGlassTabs;->normalColor:I

    .line 99
    invoke-direct {p0}, Laurabuyfix/LiquidGlassTabs;->applyTabColors()V

    return-void
.end method

.method public setSelectedIndex(I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 112
    invoke-direct {p0, p1, v0, v1}, Laurabuyfix/LiquidGlassTabs;->setSelectedInternal(IZZ)V

    return-void
.end method
