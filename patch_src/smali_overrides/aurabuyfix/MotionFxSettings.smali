.class public final Laurabuyfix/MotionFxSettings;
.super Ljava/lang/Object;
.source "MotionFxSettings.java"


# static fields
.field private static final LABELS:[I

.field private static sLastDialog:Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 21
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Laurabuyfix/MotionFxSettings;->LABELS:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 20
    invoke-static {}, Laurabuyfix/MotionFxSettings;->showOptions()V

    return-void
.end method

.method static synthetic access$100()[I
    .registers 1

    .line 20
    sget-object v0, Laurabuyfix/MotionFxSettings;->LABELS:[I

    return-object v0
.end method

.method static synthetic access$200(Landroid/view/View;)V
    .registers 1

    .line 20
    invoke-static {p0}, Laurabuyfix/MotionFxSettings;->dismissDialogLater(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300()Landroid/app/Dialog;
    .registers 1

    .line 20
    sget-object v0, Laurabuyfix/MotionFxSettings;->sLastDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method private static dismissDialogLater(Landroid/view/View;)V
    .registers 4

    .line 137
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Laurabuyfix/MotionFxSettings$3;

    invoke-direct {v0}, Laurabuyfix/MotionFxSettings$3;-><init>()V

    const-wide/16 v1, 0xdc

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static renderRow(Ljava/lang/Object;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 29
    :cond_3
    invoke-static {}, Laurabuyfix/MotionFxSettings;->summary()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/MotionFxSettings$1;

    invoke-direct {v1}, Laurabuyfix/MotionFxSettings$1;-><init>()V

    const v2, 0x5b7a2101

    const-string v3, "\u52a8\u6548\u5f3a\u5ea6"

    invoke-static {p0, v2, v3, v0, v1}, Laurabuyfix/NativeRow;->row(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showOptions()V
    .registers 17

    .line 47
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_173

    .line 48
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_173

    .line 50
    :cond_e
    invoke-static {}, Laurabuyfix/MotionFx;->level()I

    move-result v1

    .line 52
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 53
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 54
    invoke-static {v0, v4}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    .line 55
    invoke-static {v0, v5}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v6}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    const-string v4, "\u7cbe\u7b80"

    const-string v5, "\u5173\u95ed"

    const-string v7, "\u5b8c\u6574"

    filled-new-array {v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 58
    const-string v5, "\u53bb\u6389\u56de\u5f39\u3001\u89c6\u5dee\u3001\u7f29\u653e\u4e0e\u8ddf\u624b\u9884\u89c8\uff0c\u4fdd\u7559\u77ed\u6de1\u5316"

    const-string v7, "\u8f6c\u573a\u4e0e\u5165\u573a\u77ac\u65f6\u5b8c\u6210\uff0c\u5e38\u9a7b\u52a8\u6001\u7167\u5e38\u8fd0\u884c"

    const-string v8, "\u5168\u90e8\u52a8\u6548\u6309\u7edf\u4e00\u53c2\u6570\u6267\u884c"

    filled-new-array {v8, v5, v7}, [Ljava/lang/String;

    move-result-object v5

    .line 63
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 64
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    move v10, v9

    :goto_50
    const/4 v11, 0x3

    if-ge v10, v11, :cond_160

    .line 68
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 70
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 71
    invoke-static {v0, v12}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v6}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v6}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v13, v14, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 72
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 73
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 75
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v13, v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 78
    invoke-virtual {v11, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 81
    aget-object v14, v4, v10

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    invoke-static {v0}, Laurabuyfix/UiScale;->isDark(Landroid/content/Context;)Z

    move-result v14

    const v16, -0xa0a09

    if-eqz v14, :cond_a4

    move/from16 v14, v16

    goto :goto_a7

    :cond_a4
    const v14, -0xe2e2e1    # -2.0884E38f

    :goto_a7
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41800000    # 16.0f

    .line 83
    invoke-static {v13, v14}, Laurabuyfix/UiScale;->setText(Landroid/widget/TextView;F)V

    .line 84
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 87
    aget-object v14, v5, v10

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    invoke-static {v0}, Laurabuyfix/UiScale;->isDark(Landroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_c6

    const v14, -0x676763

    goto :goto_c9

    :cond_c6
    const v14, -0x91918d

    :goto_c9
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x40400000    # 3.0f

    .line 89
    invoke-static {v0, v14}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v13, v9, v14, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v14, 0x41480000    # 12.5f

    .line 90
    invoke-static {v13, v14}, Laurabuyfix/UiScale;->setText(Landroid/widget/TextView;F)V

    .line 91
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    const-string v13, "\u2713"

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v13, -0xff8e1d

    .line 95
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v13, 0x41900000    # 18.0f

    .line 97
    invoke-static {v12, v13}, Laurabuyfix/UiScale;->setText(Landroid/widget/TextView;F)V

    if-ne v10, v1, :cond_fb

    move v13, v9

    goto :goto_fc

    :cond_fb
    const/4 v13, 0x4

    .line 98
    :goto_fc
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 100
    invoke-static {v0, v6}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 101
    invoke-virtual {v11, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v13, 0x41600000    # 14.0f

    .line 105
    invoke-static {v0, v13}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 106
    invoke-static {v0}, Laurabuyfix/UiScale;->isDark(Landroid/content/Context;)Z

    move-result v13

    if-ne v10, v1, :cond_12f

    if-eqz v13, :cond_12b

    const v16, 0x242b7de9

    goto :goto_134

    :cond_12b
    const v16, 0x1a0071e3

    goto :goto_134

    :cond_12f
    if-eqz v13, :cond_134

    const v16, -0xe3e3e2

    :cond_134
    :goto_134
    move/from16 v13, v16

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 107
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v10, :cond_149

    move v13, v9

    goto :goto_14f

    :cond_149
    const/high16 v13, 0x41000000    # 8.0f

    .line 111
    invoke-static {v0, v13}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v13

    :goto_14f
    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 112
    invoke-virtual {v2, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v12, Laurabuyfix/MotionFxSettings$2;

    invoke-direct {v12, v10, v7}, Laurabuyfix/MotionFxSettings$2;-><init>(ILjava/util/List;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_50

    :cond_160
    const/4 v1, 0x0

    .line 130
    :try_start_161
    const-string v4, "\u52a8\u6548\u5f3a\u5ea6"

    invoke-static {v0, v4, v2, v3, v1}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v0

    .line 131
    instance-of v2, v0, Landroid/app/Dialog;

    if-eqz v2, :cond_16f

    move-object v2, v0

    check-cast v2, Landroid/app/Dialog;
    :try_end_16e
    .catchall {:try_start_161 .. :try_end_16e} :catchall_16f

    move-object v1, v0

    :catchall_16f
    :cond_16f
    if-eqz v1, :cond_173

    .line 133
    sput-object v1, Laurabuyfix/MotionFxSettings;->sLastDialog:Landroid/app/Dialog;

    :cond_173
    :goto_173
    return-void
.end method

.method public static summary()Ljava/lang/String;
    .registers 3

    .line 37
    invoke-static {}, Laurabuyfix/MotionFx;->level()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 38
    const-string v1, "\u7cbe\u7b80"

    goto :goto_12

    :cond_a
    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    const-string v1, "\u5173\u95ed"

    goto :goto_12

    :cond_10
    const-string v1, "\u5b8c\u6574"

    .line 39
    :goto_12
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_24

    .line 40
    invoke-static {}, Laurabuyfix/MotionFx;->effectiveLevel()I

    move-result v2

    if-eq v2, v0, :cond_24

    .line 41
    const-string v0, " \u00b7 \u7701\u7535\u4e2d\u6309\u7cbe\u7b80\u8fd0\u884c"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_24
    return-object v1
.end method
