.class final Laurabuyfix/AuraUiKit$3;
.super Ljava/lang/Object;
.source "AuraUiKit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraUiKit;->showHomeLoading(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$holdMs:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 171
    iput-wide p1, p0, Laurabuyfix/AuraUiKit$3;->val$holdMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 174
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraUiKit;->access$000()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 176
    :cond_0
    invoke-static {}, Laurabuyfix/AuraUiKit;->dismissHomeLoading()V

    .line 178
    invoke-static {v0}, Laurabuyfix/AuraUiKit;->isDark(Landroid/content/Context;)Z

    move-result v1

    .line 179
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 181
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 182
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 183
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    const/4 v5, 0x2

    .line 184
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 187
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v1, :cond_1

    const v7, -0x3bf4f3f0

    goto :goto_0

    :cond_1
    const v7, -0x3b0a0908

    .line 188
    :goto_0
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 189
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 192
    invoke-static {v0, v6}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 193
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 194
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 196
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 197
    invoke-static {v1}, Laurabuyfix/AuraUiKit;->cardBg(Z)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 198
    invoke-static {v0}, Laurabuyfix/AuraUiKit;->cardRadiusPx(Landroid/content/Context;)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 199
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41a00000    # 20.0f

    .line 200
    invoke-static {v0, v9}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v9}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v9}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v7, v10, v11, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v9, 0x42f00000    # 120.0f

    .line 202
    invoke-static {v0, v9}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v11, v6, 0x2

    sub-int/2addr v10, v11

    const/high16 v11, 0x42200000    # 40.0f

    invoke-static {v0, v11}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v11

    sub-int/2addr v10, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    mul-int/lit8 v10, v9, 0x34

    .line 203
    div-int/lit8 v10, v10, 0x64

    const/16 v11, 0x12

    invoke-static {v0, v1, v10, v11}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v10

    const/16 v11, 0xe

    invoke-static {v0, v4, v11}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v10, 0xd

    .line 204
    invoke-static {v0, v1, v9, v10}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v12

    const/16 v13, 0xa

    invoke-static {v0, v4, v13}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    mul-int/lit8 v12, v9, 0x4e

    .line 205
    div-int/lit8 v12, v12, 0x64

    invoke-static {v0, v1, v12, v10}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v10

    const/16 v12, 0x14

    invoke-static {v0, v4, v12}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v10, 0x7c

    .line 206
    invoke-static {v0, v1, v9, v10}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v10

    invoke-static {v0, v4, v12}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    mul-int/lit8 v10, v9, 0x2e

    .line 207
    div-int/lit8 v10, v10, 0x64

    invoke-static {v0, v1, v10, v11}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v10

    const/16 v11, 0xc

    invoke-static {v0, v4, v11}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-static {v0, v1, v9, v11}, Laurabuyfix/AuraUiKit;->access$100(Landroid/content/Context;ZII)Laurabuyfix/AuraUiKit$ShimmerView;

    move-result-object v1

    invoke-static {v0, v4, v4}, Laurabuyfix/AuraUiKit;->access$200(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v9, 0x30

    invoke-direct {v1, v8, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 213
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 214
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v4, 0x42980000    # 76.0f

    .line 215
    invoke-static {v0, v4}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 216
    invoke-virtual {v3, v7, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x43820000    # 260.0f

    .line 219
    invoke-static {v0, v4}, Laurabuyfix/AuraUiKit;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v1, v8, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 218
    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v1}, Laurabuyfix/AuraUiKit;->access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 222
    invoke-static {v0}, Laurabuyfix/AuraUiKit;->animationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 223
    invoke-static {}, Laurabuyfix/AuraUiKit;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/AuraUiKit$3$1;

    invoke-direct {v1, p0}, Laurabuyfix/AuraUiKit$3$1;-><init>(Laurabuyfix/AuraUiKit$3;)V

    iget-wide v2, p0, Laurabuyfix/AuraUiKit$3;->val$holdMs:J

    const-wide/16 v4, 0x2bc

    .line 225
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 223
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    new-array v0, v5, [F

    .line 228
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 229
    invoke-static {v0}, Laurabuyfix/AuraUiKit;->access$502(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 230
    iget-wide v1, p0, Laurabuyfix/AuraUiKit$3;->val$holdMs:J

    const-wide/16 v3, 0x96

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 v1, 0x118

    .line 231
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 232
    sget-object v1, Laurabuyfix/AuraUiKit;->FAST_OUT_SLOW_IN:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 233
    new-instance v1, Laurabuyfix/AuraUiKit$3$2;

    invoke-direct {v1, p0}, Laurabuyfix/AuraUiKit$3$2;-><init>(Laurabuyfix/AuraUiKit$3;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 239
    new-instance v1, Laurabuyfix/AuraUiKit$3$3;

    invoke-direct {v1, p0}, Laurabuyfix/AuraUiKit$3$3;-><init>(Laurabuyfix/AuraUiKit$3;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 243
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
