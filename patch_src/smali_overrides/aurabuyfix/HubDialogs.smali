.class public final Laurabuyfix/HubDialogs;
.super Ljava/lang/Object;
.source "HubDialogs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/HubDialogs$PillButton;,
        Laurabuyfix/HubDialogs$CleanDialog;,
        Laurabuyfix/HubDialogs$MaxHScrollView;,
        Laurabuyfix/HubDialogs$OnFloatChange;,
        Laurabuyfix/HubDialogs$MapStringBundle;
    }
.end annotation


# static fields
.field private static final C_BG:I = -0x40601

.field private static final C_BORDER:I = -0x191d10

.field private static final C_BTN_BG:I = -0xf110a

.field private static final C_CARD:I = -0x1

.field private static final C_CTRL:I = -0xb5baa0

.field private static final C_CTRL_OFF:I = -0x636950

.field private static final C_HINT:I = -0x5b6148

.field private static final C_LOG:I = -0xa1a691

.field private static final C_STATUS:I = -0xb4b9a2

.field private static final C_SUB:I = -0x82876e

.field private static final C_TEXT:I = -0xd9ddc8

.field private static final C_TRACK_OFF:I = -0x171b0e


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(F)I
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 26
    invoke-static {p0, p1}, Laurabuyfix/HubDialogs;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 26
    invoke-static {}, Laurabuyfix/HubDialogs;->ambientSummary()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 0

    .line 26
    invoke-static {p0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method private static addSlider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FLandroid/widget/TextView;Laurabuyfix/HubDialogs$OnFloatChange;)V
    .locals 5

    .line 603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v2, p3, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd9ddc8

    invoke-static {p0, v0, v2, v3}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 604
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 605
    invoke-static {v3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 606
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    invoke-static {p0}, Laurabuyfix/HubDialogs;->newSeek(Landroid/content/Context;)Landroid/widget/SeekBar;

    move-result-object p0

    const/16 v2, 0x64

    .line 608
    invoke-virtual {p0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 609
    invoke-static {p3, v2, v3}, Laurabuyfix/HubEnv;->clamp(FFF)F

    move-result p3

    mul-float/2addr p3, v1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p0, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 610
    new-instance p3, Laurabuyfix/HubDialogs$10;

    invoke-direct {p3, v0, p2, p5, p4}, Laurabuyfix/HubDialogs$10;-><init>(Landroid/widget/TextView;Ljava/lang/String;Laurabuyfix/HubDialogs$OnFloatChange;Landroid/widget/TextView;)V

    invoke-virtual {p0, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 619
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static ambientSummary()Ljava/lang/String;
    .locals 3

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_0
    const-string v1, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u4e3b\u97f3\u91cf "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 624
    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 362
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 363
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 364
    invoke-static {p1}, Laurabuyfix/HubEnv;->dp(F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static btnLp(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 432
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42280000    # 42.0f

    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p0, 0x40800000    # 4.0f

    .line 433
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    invoke-virtual {v0, v1, v2, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private static cardBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    const/4 v0, -0x1

    const/high16 v1, 0x41600000    # 14.0f

    .line 369
    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 370
    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const v2, -0x191d10

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private static container(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 2

    .line 381
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 382
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 p0, 0x40c00000    # 6.0f

    .line 383
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private static ctrlTint()Landroid/content/res/ColorStateList;
    .locals 4

    .line 388
    new-instance v0, Landroid/content/res/ColorStateList;

    const v1, 0x10100a0

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [I

    filled-new-array {v1, v2}, [[I

    move-result-object v1

    const v2, -0xb5baa0

    const v3, -0x636950

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v0
.end method

.method private static dp(F)I
    .locals 0

    .line 350
    invoke-static {p0}, Laurabuyfix/HubEnv;->dp(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static fieldBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    const/4 v0, -0x1

    const/high16 v1, 0x41400000    # 12.0f

    .line 375
    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 376
    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const v2, -0x191d10

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private static makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;
    .locals 10

    .line 490
    new-instance v0, Laurabuyfix/HubDialogs$CleanDialog;

    invoke-direct {v0, p0}, Laurabuyfix/HubDialogs$CleanDialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 491
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 492
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 494
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 495
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 496
    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v4}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v5

    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v6}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0x40601

    const/high16 v3, 0x41d00000    # 26.0f

    .line 497
    invoke-static {v1, v3}, Laurabuyfix/HubDialogs;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 499
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 500
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 501
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p1, :cond_0

    goto :goto_0

    .line 502
    :cond_0
    const-string p1, ""

    :goto_0
    const v5, -0xd9ddc8

    invoke-static {p0, p1, v4, v5}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 503
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 504
    invoke-virtual {p1, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 505
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41880000    # 17.0f

    const v4, -0x82876e

    .line 506
    const-string v5, "\u2715"

    invoke-static {p0, v5, p1, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v4, 0x41200000    # 10.0f

    .line 507
    invoke-static {v4}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v5

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v7}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v8

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v9}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v9

    invoke-static {v7}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v7

    invoke-virtual {p1, v5, v8, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 508
    new-instance v5, Laurabuyfix/HubDialogs$6;

    invoke-direct {v5, v0}, Laurabuyfix/HubDialogs$6;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 511
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 512
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {p1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 513
    invoke-static {v4}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v4

    invoke-virtual {p1, v3, v3, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 514
    invoke-virtual {v2, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_1

    .line 517
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 p3, 0x44020000    # 520.0f

    .line 518
    invoke-static {p3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p3

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 519
    new-instance p3, Laurabuyfix/HubDialogs$MaxHScrollView;

    invoke-direct {p3, p0, p1}, Laurabuyfix/HubDialogs$MaxHScrollView;-><init>(Landroid/content/Context;I)V

    .line 520
    invoke-virtual {p3, p2}, Laurabuyfix/HubDialogs$MaxHScrollView;->addView(Landroid/view/View;)V

    .line 521
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 523
    :cond_1
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    :goto_1
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-object v0
.end method

.method private static newCheck(Landroid/content/Context;)Landroid/widget/CheckBox;
    .locals 1

    .line 404
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const p0, -0xd9ddc8

    .line 405
    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    .line 406
    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 407
    invoke-static {}, Laurabuyfix/HubDialogs;->ctrlTint()Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    const/high16 p0, 0x42180000    # 38.0f

    .line 408
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setMinHeight(I)V

    return-object v0
.end method

.method private static newField(Landroid/content/Context;)Landroid/widget/EditText;
    .locals 4

    .line 422
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const p0, -0xd9ddc8

    .line 423
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setTextColor(I)V

    const p0, -0x5b6148

    .line 424
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    .line 425
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 426
    invoke-static {}, Laurabuyfix/HubDialogs;->fieldBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p0, 0x41300000    # 11.0f

    .line 427
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v2}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    invoke-static {v2}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p0, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    return-object v0
.end method

.method private static newRadio(Landroid/content/Context;)Landroid/widget/RadioButton;
    .locals 2

    .line 394
    new-instance v0, Landroid/widget/RadioButton;

    invoke-direct {v0, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    const p0, -0xd9ddc8

    .line 395
    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setTextColor(I)V

    const/high16 p0, 0x41600000    # 14.0f

    .line 396
    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 397
    invoke-static {}, Laurabuyfix/HubDialogs;->ctrlTint()Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    const/high16 p0, 0x42180000    # 38.0f

    .line 398
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setMinHeight(I)V

    const/high16 p0, 0x41000000    # 8.0f

    .line 399
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p0, v1}, Landroid/widget/RadioButton;->setPadding(IIII)V

    return-object v0
.end method

.method private static newSeek(Landroid/content/Context;)Landroid/widget/SeekBar;
    .locals 3

    .line 413
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const p0, -0xb5baa0

    .line 414
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const v1, -0x171b0e

    .line 415
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 416
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    const/high16 p0, 0x40000000    # 2.0f

    .line 417
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p0, v2, v1}, Landroid/widget/SeekBar;->setPadding(IIII)V

    return-object v0
.end method

.method public static showAmbientDialog(Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 628
    invoke-static {p0, v0}, Laurabuyfix/AmbientSheet;->showDialog(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static showFloatSliderDialog(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;F)V
    .locals 10

    .line 634
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v6

    if-nez v6, :cond_0

    return-void

    .line 636
    :cond_0
    invoke-static {v6}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v4, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v2, p2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd9ddc8

    invoke-static {v6, v0, v2, v3}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 638
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 639
    invoke-static {v6}, Laurabuyfix/HubDialogs;->newSeek(Landroid/content/Context;)Landroid/widget/SeekBar;

    move-result-object v8

    const/16 v0, 0x64

    .line 640
    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setMax(I)V

    sub-float v0, p2, p3

    sub-float v2, p4, p3

    div-float/2addr v0, v2

    mul-float/2addr v0, v1

    .line 641
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 642
    new-instance v9, Laurabuyfix/HubDialogs$11;

    move-object v0, v9

    move v1, p3

    move v2, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Laurabuyfix/HubDialogs$11;-><init>(FFLandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 651
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    move-object v1, p0

    .line 652
    invoke-static {v6, p0, v7, v0}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 682
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 685
    :cond_0
    :try_start_0
    invoke-static {v0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 686
    :cond_1
    const-string p1, ""

    :goto_0
    const v2, -0xd9ddc8

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, p1, v3, v2}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v2, 0x40800000    # 4.0f

    .line 687
    invoke-static {v2}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 688
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 689
    invoke-static {v0, p0, v1, p1}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object p1

    .line 690
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 691
    invoke-static {v3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 692
    new-instance v3, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v3, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {v3, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 693
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42280000    # 42.0f

    invoke-static {v4}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v0, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 694
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 695
    new-instance v0, Laurabuyfix/HubDialogs$14;

    invoke-direct {v0, p1}, Laurabuyfix/HubDialogs$14;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 699
    :catchall_0
    invoke-static {p0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public static showListenBrainzDialog(Ljava/lang/Runnable;)V
    .locals 10

    .line 533
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 535
    :cond_0
    invoke-static {v0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 536
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->statusText()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0xb4b9a2

    invoke-static {v0, v2, v3, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 537
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 539
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newField(Landroid/content/Context;)Landroid/widget/EditText;

    move-result-object v3

    .line 540
    const-string v4, "API \u6839\u5730\u5740\uff08\u9ed8\u8ba4 https://api.listenbrainz.org\uff09"

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 541
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->apiRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 542
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 543
    invoke-static {v7}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v4, v9, v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 544
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newField(Landroid/content/Context;)Landroid/widget/EditText;

    move-result-object v4

    .line 547
    const-string v8, "\u7c98\u8d34 ListenBrainz User Token\uff08\u4e0d\u4f1a\u660e\u6587\u663e\u793a\uff09"

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v8, 0x81

    .line 548
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setInputType(I)V

    .line 549
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 550
    invoke-static {v7}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v5

    invoke-virtual {v8, v9, v5, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 551
    invoke-virtual {v1, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    const-string v5, "ListenBrainz \u542c\u6b4c\u4e0a\u62a5"

    const/4 v6, 0x1

    invoke-static {v0, v5, v1, v6}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v5

    .line 554
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41600000    # 14.0f

    .line 555
    invoke-static {v7}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v7

    invoke-virtual {v6, v9, v7, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 556
    new-instance v7, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v7, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v8, "\u9a8c\u8bc1\u5e76\u4fdd\u5b58"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 557
    new-instance v8, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v8, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v9, "\u6e05\u9664\u4ee4\u724c"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 558
    new-instance v9, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v9, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v0, "\u5173\u95ed"

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x3fa66666    # 1.3f

    .line 559
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 560
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x3f4ccccd    # 0.8f

    .line 561
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 564
    new-instance v0, Laurabuyfix/HubDialogs$7;

    invoke-direct {v0, v5, p0}, Laurabuyfix/HubDialogs$7;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    new-instance v0, Laurabuyfix/HubDialogs$8;

    invoke-direct {v0, v2, p0}, Laurabuyfix/HubDialogs$8;-><init>(Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 575
    new-instance v0, Laurabuyfix/HubDialogs$9;

    invoke-direct {v0, v3, v4, v2, p0}, Laurabuyfix/HubDialogs$9;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 595
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showQqDownloadDialog()V
    .locals 18

    .line 32
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 33
    const-string v0, "\u8bf7\u5148\u56de\u5230 App \u754c\u9762\u518d\u64cd\u4f5c"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    .line 34
    :cond_0
    invoke-static {v0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 36
    const-string v2, "\u53ef\u591a\u9009\u4e0b\u65b9\u961f\u5217\u66f2\u76ee\u6216\u7c98\u8d34\u6b4c\u66f2\u94fe\u63a5\u6279\u91cf\u4e0b\u8f7d"

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x82876e

    invoke-static {v0, v2, v3, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 37
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    new-instance v8, Landroid/widget/RadioGroup;

    invoke-direct {v8, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 41
    invoke-virtual {v8, v2}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 42
    const-string v5, "320K MP3"

    const-string v6, "\u6807\u51c6 MP3"

    const-string v7, "\u65e0\u635f FLAC"

    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 43
    const-string v6, "320"

    const-string v7, "128"

    const-string v9, "lossless"

    filled-new-array {v9, v6, v7}, [Ljava/lang/String;

    move-result-object v7

    .line 44
    invoke-static {}, Laurabuyfix/QqDownloadHub;->qualityPref()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x1

    move v10, v2

    move v11, v9

    :goto_0
    const/4 v12, 0x3

    const/high16 v13, 0x41500000    # 13.0f

    const v14, -0xd9ddc8

    if-ge v10, v12, :cond_2

    .line 47
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newRadio(Landroid/content/Context;)Landroid/widget/RadioButton;

    move-result-object v12

    .line 48
    aget-object v15, v5, v10

    invoke-virtual {v12, v15}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 49
    invoke-virtual {v12, v13}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 50
    invoke-virtual {v12, v14}, Landroid/widget/RadioButton;->setTextColor(I)V

    add-int/lit8 v13, v10, 0xa

    .line 51
    invoke-virtual {v12, v13}, Landroid/widget/RadioButton;->setId(I)V

    .line 52
    invoke-virtual {v8, v12}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 53
    aget-object v12, v7, v10

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    move v11, v13

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 55
    :cond_2
    invoke-virtual {v8, v11}, Landroid/widget/RadioGroup;->check(I)V

    .line 56
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    const-string v5, "\u6279\u91cf\u7c98\u8d34 songmid / QQ \u6b4c\u66f2\u94fe\u63a5\uff08\u6bcf\u884c\u4e00\u4e2a\uff0c\u53ef\u7559\u7a7a\u53ea\u9009\u4e0b\u65b9\u961f\u5217\uff09\uff1a"

    invoke-static {v0, v5, v3, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 59
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newField(Landroid/content/Context;)Landroid/widget/EditText;

    move-result-object v11

    .line 61
    invoke-virtual {v11, v14}, Landroid/widget/EditText;->setTextColor(I)V

    const v5, -0x5b6148

    .line 62
    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 63
    const-string v5, "\u4f8b\u5982 0039MnYb0qxYhV \u6216 https://y.qq.com/n/ryqq/songDetail/..."

    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v11, v13}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v5, 0x2

    .line 65
    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v5, 0x4

    .line 66
    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setMaxLines(I)V

    const/16 v5, 0x30

    .line 67
    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setGravity(I)V

    .line 68
    invoke-static {}, Laurabuyfix/HubDialogs;->fieldBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 69
    invoke-static {v5}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v6

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v10}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v12

    invoke-static {v5}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v13

    invoke-static {v10}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v15

    invoke-virtual {v11, v6, v12, v13, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 70
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    invoke-static {}, Laurabuyfix/PlaybackProbe;->queue()Ljava/util/List;

    move-result-object v6

    .line 74
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 75
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 76
    invoke-static {}, Laurabuyfix/PlaybackProbe;->current()Laurabuyfix/PlaybackProbe$Track;

    move-result-object v15

    .line 77
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u64ad\u653e\u961f\u5217\u591a\u9009\uff08\u5171 "

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996\uff0c\u52fe\u9009\u8981\u4e0b\u8f7d\u7684\u66f2\u76ee\uff09\uff1a"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 78
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-static {}, Laurabuyfix/HubDialogs;->cardBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    const/16 v10, 0x78

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_6

    .line 86
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v4, v16

    check-cast v4, Laurabuyfix/PlaybackProbe$Track;

    if-eqz v4, :cond_5

    .line 87
    iget-object v14, v4, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_3

    iget-object v14, v4, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_3

    goto :goto_3

    .line 88
    :cond_3
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newCheck(Landroid/content/Context;)Landroid/widget/CheckBox;

    move-result-object v14

    .line 89
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v6

    iget-object v6, v4, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 90
    invoke-virtual {v14, v3}, Landroid/widget/CheckBox;->setTextSize(F)V

    const v3, -0xd9ddc8

    .line 91
    invoke-virtual {v14, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    if-eqz v15, :cond_4

    .line 92
    iget-object v6, v15, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iget-object v3, v4, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, v15, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iget-object v6, v4, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    .line 93
    :goto_2
    invoke-virtual {v14, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 94
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    invoke-interface {v12, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    :goto_3
    move-object/from16 v17, v6

    :goto_4
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, v17

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x82876e

    const v14, -0xd9ddc8

    goto :goto_1

    .line 98
    :cond_6
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "\u5f53\u524d\u961f\u5217\u6682\u65e0\u53ef\u8bc6\u522b\u66f2\u76ee\uff08\u53ef\u7c98\u8d34\u4e0a\u65b9 songmid \u94fe\u63a5\u4e0b\u8f7d\uff09"

    const v4, -0x82876e

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v3, v6, v4}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    :cond_7
    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 100
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43200000    # 160.0f

    invoke-static {v3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 101
    invoke-static {v3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v4}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 102
    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const-string v2, "\u51c6\u5907\u5c31\u7eea\u3002\u4e0b\u8f7d\u6587\u4ef6\u4fdd\u5b58\u81f3\u7cfb\u7edf Music/MelodyMusic \u76ee\u5f55\u3002"

    const v3, -0xb4b9a2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v2, v4, v3}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 105
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    const-string v3, "QQ \u97f3\u4e50\u6d41\u4e0b\u8f7d"

    const/4 v4, 0x1

    invoke-static {v0, v3, v1, v4}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v3

    .line 108
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 109
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 112
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41200000    # 10.0f

    .line 113
    invoke-static {v9}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v9

    invoke-virtual {v5, v6, v9, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 114
    new-instance v15, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v15, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    .line 115
    const-string v6, "\u5f00\u59cb\u4e0b\u8f7d\u9009\u4e2d\u9879"

    invoke-virtual {v15, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 116
    new-instance v6, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v6, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    .line 117
    const-string v0, "\u5173\u95ed"

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 118
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v0, Laurabuyfix/HubDialogs$1;

    invoke-direct {v0, v3}, Laurabuyfix/HubDialogs$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    new-instance v0, Laurabuyfix/HubDialogs$2;

    move-object v5, v0

    move-object v6, v4

    move-object v9, v12

    move-object v10, v13

    move-object v12, v2

    move-object v13, v15

    invoke-direct/range {v5 .. v14}, Laurabuyfix/HubDialogs$2;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;[Ljava/lang/String;Landroid/widget/RadioGroup;Ljava/util/List;Ljava/util/List;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Ljava/lang/StringBuilder;)V

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showSnapshotDialog()V
    .locals 4

    .line 703
    const-string v0, "\u66f2\u5e93\u5feb\u7167"

    invoke-static {}, Laurabuyfix/SnapshotCache;->statsText()Ljava/lang/String;

    move-result-object v1

    .line 705
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_0

    .line 706
    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 707
    :cond_0
    new-instance v3, Laurabuyfix/HubDialogs$15;

    invoke-direct {v3}, Laurabuyfix/HubDialogs$15;-><init>()V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 739
    :catchall_0
    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static showTagScanDialog()V
    .locals 13

    .line 206
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 207
    const-string v0, "\u8bf7\u5148\u56de\u5230 App \u754c\u9762\u518d\u64cd\u4f5c"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    .line 208
    :cond_0
    invoke-static {v0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 210
    const-string v2, "\u53ea\u8865\u7a7a\u767d\u5b57\u6bb5\uff08\u6b4c\u540d/\u6b4c\u624b/\u4e13\u8f91/\u4f5c\u66f2/\u4f5c\u8bcd/\u5e74\u4efd/\u66f2\u5e8f/\u53d1\u884c\u65e5\u671f/\u7f3a\u5931\u5c01\u9762\uff09\uff0c\u4e0d\u8986\u76d6\u5df2\u6709\u6807\u7b7e\u3002"

    const v3, -0x82876e

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v2, v4, v3}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v7, Landroid/widget/RadioGroup;

    invoke-direct {v7, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 212
    invoke-virtual {v7, v2}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 213
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newRadio(Landroid/content/Context;)Landroid/widget/RadioButton;

    move-result-object v3

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/RadioButton;->setId(I)V

    const-string v6, "\u5feb\u901f\u8865\u6838\u5fc3"

    invoke-virtual {v3, v6}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const v6, -0xd9ddc8

    invoke-virtual {v3, v6}, Landroid/widget/RadioButton;->setTextColor(I)V

    const/high16 v8, 0x41600000    # 14.0f

    invoke-virtual {v3, v8}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 214
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newRadio(Landroid/content/Context;)Landroid/widget/RadioButton;

    move-result-object v9

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setId(I)V

    const-string v11, "\u6df1\u5ea6\u8865\u5168\u542b\u4f5c\u66f2\u5c01\u9762"

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v6}, Landroid/widget/RadioButton;->setTextColor(I)V

    invoke-virtual {v9, v8}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 215
    invoke-virtual {v7, v3}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v9}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v5}, Landroid/widget/RadioGroup;->check(I)V

    .line 216
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 220
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 221
    const-string v8, "\u5355\u6b21\u6700\u591a\u626b\u63cf\uff1a"

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v0, v8, v9, v6}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newField(Landroid/content/Context;)Landroid/widget/EditText;

    move-result-object v8

    .line 223
    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setInputType(I)V

    .line 224
    const-string v9, "80"

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 225
    invoke-virtual {v8, v6}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v6, 0x42900000    # 72.0f

    .line 226
    invoke-static {v6}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v6

    invoke-virtual {v8, v6}, Landroid/widget/EditText;->setWidth(I)V

    .line 227
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    const-string v3, "\u70b9\u51fb\u4e0b\u65b9\u201c\u5f00\u59cb\u626b\u63cf\u8865\u5168\u201d\u3002"

    const v6, -0xb4b9a2

    invoke-static {v0, v3, v4, v6}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 231
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    const-string v3, ""

    const v6, -0xa1a691

    invoke-static {v0, v3, v4, v6}, Laurabuyfix/HubDialogs;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v11

    const/high16 v3, 0x40400000    # 3.0f

    .line 233
    invoke-static {v3}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v11, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 234
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    const-string v3, "\u6279\u91cf\u8865\u5168\u6b4c\u66f2\u6807\u7b7e"

    invoke-static {v0, v3, v1, v5}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v3

    .line 237
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 239
    invoke-static {v6}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result v6

    invoke-virtual {v5, v2, v6, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 240
    new-instance v6, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v6, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v9, "\u5199\u6743\u9650"

    invoke-virtual {v6, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 241
    new-instance v12, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v12, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v9, "\u5f00\u59cb\u626b\u63cf\u8865\u5168"

    invoke-virtual {v12, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 242
    new-instance v9, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {v9, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v0, "\u5173\u95ed"

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 243
    invoke-static {v4}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-static {v4}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    invoke-static {v4}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v5, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    new-instance v0, Laurabuyfix/HubDialogs$3;

    invoke-direct {v0, v3}, Laurabuyfix/HubDialogs$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v9, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    new-instance v0, Laurabuyfix/HubDialogs$4;

    invoke-direct {v0, v10}, Laurabuyfix/HubDialogs$4;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v6, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 256
    new-instance v0, Laurabuyfix/HubDialogs$5;

    move-object v5, v0

    move-object v9, v12

    invoke-direct/range {v5 .. v11}, Laurabuyfix/HubDialogs$5;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v12, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 326
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showTextInputDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 656
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 658
    :cond_0
    invoke-static {v0}, Laurabuyfix/HubDialogs;->container(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 659
    invoke-static {v0}, Laurabuyfix/HubDialogs;->newField(Landroid/content/Context;)Landroid/widget/EditText;

    move-result-object v2

    .line 660
    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 661
    invoke-virtual {v2, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 662
    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 663
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 p2, 0x0

    .line 664
    invoke-static {v0, p0, v1, p2}, Laurabuyfix/HubDialogs;->makeDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object p0

    .line 665
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 666
    invoke-static {p1}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p1

    invoke-virtual {v3, p2, p1, p2, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 667
    new-instance p1, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {p1, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string p2, "\u53d6\u6d88"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 668
    new-instance p2, Laurabuyfix/HubDialogs$PillButton;

    invoke-direct {p2, v0}, Laurabuyfix/HubDialogs$PillButton;-><init>(Landroid/content/Context;)V

    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 669
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 670
    invoke-static {v0}, Laurabuyfix/HubDialogs;->btnLp(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 672
    new-instance v0, Laurabuyfix/HubDialogs$12;

    invoke-direct {v0, p0}, Laurabuyfix/HubDialogs$12;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 675
    new-instance p1, Laurabuyfix/HubDialogs$13;

    invoke-direct {p1, p3, v2, p0}, Laurabuyfix/HubDialogs$13;-><init>(Ljava/lang/String;Landroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 678
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 353
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 354
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x40800000    # 4.0f

    .line 357
    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p1

    invoke-static {p0}, Laurabuyfix/HubDialogs;->dp(F)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method
