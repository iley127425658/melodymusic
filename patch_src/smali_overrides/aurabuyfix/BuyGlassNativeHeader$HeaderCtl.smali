.class public final Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;
.super Landroid/widget/FrameLayout;
.source "BuyGlassNativeHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyGlassNativeHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HeaderCtl"
.end annotation


# instance fields
.field public final rf:Laurabuyfix/NativeGlassView;

.field private spinAngle:F

.field private spinAnim:Landroid/animation/ValueAnimator;

.field private spinning:Z

.field public final tabs:Laurabuyfix/LiquidGlassTabs;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v4, p2

    move/from16 v3, p3

    .line 65
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 61
    iput v1, v0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAngle:F

    const/4 v1, 0x0

    .line 62
    iput-boolean v1, v0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    .line 66
    invoke-virtual {v0, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->setClickable(Z)V

    .line 67
    invoke-virtual {v0, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->setBackgroundColor(I)V

    if-eqz v3, :cond_0

    const v1, -0xd0d0b

    goto :goto_0

    :cond_0
    const v1, -0xe6e6e3

    :goto_0
    move v8, v1

    if-eqz v3, :cond_1

    const v1, -0x9d5f01

    goto :goto_1

    :cond_1
    const v1, -0xcb7d01

    :goto_1
    move v9, v1

    .line 70
    invoke-static/range {p1 .. p1}, Laurabuyfix/BuyGlassNativeHeader;->access$000(Landroid/content/Context;)I

    move-result v1

    add-int/lit8 v10, v1, 0x8

    .line 72
    new-instance v1, Laurabuyfix/NativeGlassView;

    invoke-direct {v1, v7, v3}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    .line 73
    invoke-virtual {v1, v4}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    const/4 v2, 0x1

    .line 74
    invoke-virtual {v1, v2, v8}, Laurabuyfix/NativeGlassView;->setIcon(II)V

    .line 75
    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    const-string v5, "\u8fd4\u56de"

    .line 76
    invoke-virtual {v1, v5}, Laurabuyfix/NativeGlassView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 77
    new-instance v5, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$1;

    move-object/from16 v6, p4

    invoke-direct {v5, v0, v6}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$1;-><init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v5}, Laurabuyfix/NativeGlassView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v12

    const/16 v13, 0x33

    invoke-direct {v5, v6, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 83
    invoke-static {v7, v6}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v12

    iput v12, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v12, v10

    .line 84
    invoke-static {v7, v12}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v13

    iput v13, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 85
    invoke-virtual {v0, v1, v5}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {v1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const-string v5, "\u5df2\u8d2d"

    .line 88
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41a00000    # 20.0f

    .line 89
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 91
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x11

    .line 92
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x0

    .line 93
    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 94
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 95
    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x1

    const/16 v13, 0x30

    invoke-direct {v5, v15, v14, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v5}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/high16 v14, 0x42a00000    # 80.0f

    .line 96
    invoke-static {v7, v14}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v13

    iput v13, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 97
    invoke-static {v7, v14}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v13

    iput v13, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 98
    invoke-static {v7, v12}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v13

    iput v13, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 99
    invoke-virtual {v0, v1, v5}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v1, Laurabuyfix/NativeGlassView;

    invoke-direct {v1, v7, v3}, Laurabuyfix/NativeGlassView;-><init>(Landroid/content/Context;Z)V

    iput-object v1, v0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->rf:Laurabuyfix/NativeGlassView;

    .line 102
    invoke-virtual {v1, v4}, Laurabuyfix/NativeGlassView;->setBackdropSource(Landroid/view/View;)V

    const/4 v5, 0x2

    .line 103
    invoke-virtual {v1, v5, v9}, Laurabuyfix/NativeGlassView;->setIcon(II)V

    .line 104
    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setClickable(Z)V

    const-string v2, "\u5237\u65b0"

    .line 105
    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 106
    new-instance v2, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;

    move-object/from16 v5, p5

    invoke-direct {v2, v0, v5}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;-><init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Laurabuyfix/NativeGlassView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v13

    const/16 v14, 0x35

    invoke-direct {v2, v5, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 112
    invoke-static {v7, v6}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 113
    invoke-static {v7, v12}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 114
    invoke-virtual {v0, v1, v2}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v12, Laurabuyfix/LiquidGlassTabs;

    const-string v1, "\u5df2\u8d2d\u5355\u66f2"

    const-string v2, "\u5df2\u8d2d\u4e13\u8f91"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;

    move-object/from16 v1, p6

    invoke-direct {v6, v0, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;-><init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;Laurabuyfix/BuyGlassNativeHeader$TabCb;)V

    move-object v1, v12

    move-object/from16 v2, p1

    move/from16 v3, p3

    move-object/from16 v4, p2

    invoke-direct/range {v1 .. v6}, Laurabuyfix/LiquidGlassTabs;-><init>(Landroid/content/Context;ZLandroid/view/View;[Ljava/lang/String;Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;)V

    iput-object v12, v0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->tabs:Laurabuyfix/LiquidGlassTabs;

    .line 122
    invoke-virtual {v12, v9, v8}, Laurabuyfix/LiquidGlassTabs;->setColors(II)V

    .line 123
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 124
    invoke-static {v7, v11}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v2

    const/16 v3, 0x30

    invoke-direct {v1, v15, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-static {v1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 125
    invoke-static {v7, v2}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 126
    invoke-static {v7, v2}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    add-int/lit8 v10, v10, 0x38

    int-to-float v2, v10

    .line 127
    invoke-static {v7, v2}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 128
    invoke-virtual {v0, v12, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x2c

    add-int/lit8 v10, v10, 0xa

    .line 131
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v2, v10

    .line 132
    invoke-static {v7, v2}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v15, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-static {v1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 134
    invoke-static {v7, v2}, Laurabuyfix/BuyGlassNativeHeader;->access$100(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->setMinimumHeight(I)V

    return-void
.end method

.method static synthetic access$200(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;)F
    .locals 0

    .line 57
    iget p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAngle:F

    return p0
.end method

.method static synthetic access$202(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;F)F
    .locals 0

    .line 57
    iput p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAngle:F

    return p1
.end method


# virtual methods
.method public cleanup()V
    .locals 1

    .line 187
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 189
    iput-boolean v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    return-void
.end method

.method public setTab(I)V
    .locals 0

    .line 138
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->tabs:Laurabuyfix/LiquidGlassTabs;

    invoke-virtual {p0, p1}, Laurabuyfix/LiquidGlassTabs;->setSelectedIndex(I)V

    return-void
.end method

.method public startSpin()V
    .locals 4

    .line 142
    iget-boolean v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    .line 144
    iget-object v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 145
    :cond_1
    iget v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAngle:F

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 146
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x352

    .line 147
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 148
    iget-object v1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 149
    iget-object v1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 150
    iget-object v1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;

    invoke-direct {v2, p0, v0}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$4;-><init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;F)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 157
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method public stopSpin()V
    .locals 6

    .line 161
    iget-boolean v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 162
    iput-boolean v0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinning:Z

    const/4 v1, 0x0

    .line 164
    :try_start_0
    iget-object v2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1

    .line 165
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v2, 0x0

    .line 166
    iput-object v2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAnim:Landroid/animation/ValueAnimator;

    .line 168
    :cond_1
    iget v2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->spinAngle:F

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float/2addr v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    cmpg-float v4, v2, v4

    const/4 v4, 0x2

    new-array v4, v4, [F

    aput v2, v4, v0

    const/4 v0, 0x1

    aput v3, v4, v0

    .line 170
    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v2, 0x104

    .line 171
    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 172
    new-instance v2, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f3851ec    # 0.72f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3ea3d70a    # 0.32f

    invoke-direct {v2, v5, v3, v1, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 173
    new-instance v2, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$5;

    invoke-direct {v2, p0}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$5;-><init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 179
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 181
    :catchall_0
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;->rf:Laurabuyfix/NativeGlassView;

    invoke-virtual {p0, v1}, Laurabuyfix/NativeGlassView;->setIconAngle(F)V

    :goto_0
    return-void
.end method
