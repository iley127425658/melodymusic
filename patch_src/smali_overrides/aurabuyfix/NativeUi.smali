.class public final Laurabuyfix/NativeUi;
.super Ljava/lang/Object;
.source "NativeUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/NativeUi$MaxHScrollView;
    }
.end annotation


# static fields
.field public static final C_BG:I = -0x40601

.field public static final C_BORDER:I = -0x191d10

.field public static final C_BTN_BG:I = -0xf110a

.field public static final C_CARD:I = -0x1

.field public static final C_HINT:I = -0x5b6148

.field public static final C_STATUS:I = -0xb4b9a2

.field public static final C_SUB:I = -0x82876e

.field public static final C_TEXT:I = -0xd9ddc8


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 40
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 41
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 42
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static boxBg(IFII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 47
    invoke-static {p0, p1}, Laurabuyfix/NativeUi;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    if-lez p2, :cond_0

    .line 48
    invoke-virtual {p0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object p0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 1

    if-nez p0, :cond_0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    .line 36
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method public static pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;
    .locals 6

    .line 62
    new-instance v0, Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 63
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    .line 64
    invoke-virtual {v0, p1, v3}, Landroid/widget/Button;->setTextSize(IF)V

    const p1, -0xd9ddc8

    .line 65
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 66
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 p1, 0x1

    .line 67
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setSingleLine(Z)V

    const/16 v3, 0x11

    .line 68
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setGravity(I)V

    .line 69
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 70
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinWidth(I)V

    .line 71
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 72
    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/Button;->setPadding(IIII)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 73
    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const v2, -0xf110a

    invoke-static {v2, p0}, Laurabuyfix/NativeUi;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 74
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 75
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setClickable(Z)V

    return-object v0
.end method

.method public static showLightDialog4Raw(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .locals 1

    const/4 v0, 0x0

    .line 80
    invoke-static {p0, p1, p2, p3, v0}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static showLightDialog5Raw(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;
    .locals 9

    if-nez p0, :cond_0

    if-eqz p2, :cond_0

    .line 84
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return-object v0

    .line 86
    :cond_1
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 87
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 88
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 89
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 91
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 93
    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v5, 0x41d00000    # 26.0f

    .line 94
    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    const v6, -0x40601

    invoke-static {v6, v5}, Laurabuyfix/NativeUi;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 96
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 97
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 98
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x418c0000    # 17.5f

    const v8, -0xd9ddc8

    .line 99
    invoke-static {p0, p1, v7, v8}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 100
    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 101
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v0, v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 102
    invoke-virtual {v5, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const-string p1, "\u2715"

    const v0, -0x82876e

    invoke-static {p0, p1, v4, v0}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 105
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 106
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 107
    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v4, -0xf110a

    invoke-static {v4, v2}, Laurabuyfix/NativeUi;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 109
    new-instance v4, Laurabuyfix/NativeUi$1;

    invoke-direct {v4, v1}, Laurabuyfix/NativeUi$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-virtual {v5, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 117
    invoke-static {p0, v4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 118
    invoke-virtual {v5, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_3

    if-eqz p3, :cond_2

    .line 122
    new-instance p1, Laurabuyfix/NativeUi$MaxHScrollView;

    const/high16 p3, 0x43f00000    # 480.0f

    invoke-static {p0, p3}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-direct {p1, p0, p3}, Laurabuyfix/NativeUi$MaxHScrollView;-><init>(Landroid/content/Context;I)V

    .line 123
    invoke-virtual {p1, v6}, Laurabuyfix/NativeUi$MaxHScrollView;->setFillViewport(Z)V

    .line 124
    invoke-virtual {p1, p2}, Laurabuyfix/NativeUi$MaxHScrollView;->addView(Landroid/view/View;)V

    .line 125
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 128
    :cond_2
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    :cond_3
    :goto_0
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 134
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 136
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    if-eqz p4, :cond_5

    .line 139
    new-instance p2, Laurabuyfix/NativeUi$2;

    invoke-direct {p2, p4}, Laurabuyfix/NativeUi$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 145
    :cond_5
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    if-eqz p1, :cond_7

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 p3, 0x43b20000    # 356.0f

    .line 148
    invoke-static {p0, p3}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 p4, 0x42100000    # 36.0f

    invoke-static {p0, p4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p4

    sub-int p4, p2, p4

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/high16 p4, 0x43820000    # 260.0f

    .line 149
    invoke-static {p0, p4}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p4

    if-ge p3, p4, :cond_6

    const/high16 p3, 0x41c00000    # 24.0f

    invoke-static {p0, p3}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p0

    sub-int p3, p2, p0

    .line 150
    :cond_6
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 151
    iput p3, p0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 152
    iput v8, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 153
    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 154
    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const p0, 0x3ea3d70a    # 0.32f

    .line 156
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/view/Window;->setDimAmount(F)V

    const/4 p0, 0x2

    .line 157
    invoke-virtual {p1, p0}, Landroid/view/Window;->addFlags(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    return-object v1
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 53
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 55
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 56
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    const p1, 0x3f9c28f6    # 1.22f

    .line 57
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method public static showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .locals 1
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/MotionDialogShell;->show4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    move-result-object v0
    check-cast v0, Landroid/app/Dialog;
    return-object v0
.end method

.method public static showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;
    .locals 1
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/MotionDialogShell;->show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;
    move-result-object v0
    check-cast v0, Landroid/app/Dialog;
    return-object v0
.end method


