.class public final Laurabuyfix/AdvancedSettingsPage;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AdvancedSettingsPage$Palette;,
        Laurabuyfix/AdvancedSettingsPage$NativeSwitch;
    }
.end annotation


# static fields
.field private static final DUR_LABELS:[Ljava/lang/String;

.field private static final STR_LABELS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "AdvSettings"

.field private static volatile sNav:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 34
    const-string v0, "\u6807\u51c6"

    const-string v1, "\u957f"

    const-string v2, "\u77ed"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AdvancedSettingsPage;->DUR_LABELS:[Ljava/lang/String;

    .line 35
    const-string v0, "\u67d4\u548c"

    const-string v1, "\u9c9c\u660e"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->renderNativeView(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->buildPageView(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Z)V
    .registers 1

    .line 30
    invoke-static {p0}, Laurabuyfix/AdvancedSettingsPage;->applyHighRefresh(Z)V

    return-void
.end method

.method static synthetic access$400(Landroid/widget/LinearLayout;)V
    .registers 1

    .line 30
    invoke-static {p0}, Laurabuyfix/AdvancedSettingsPage;->refreshMixSummary(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/Object;
    .registers 1

    .line 30
    sget-object v0, Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$800([Landroid/widget/TextView;I)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->stylePills([Landroid/widget/TextView;I)V

    return-void
.end method

.method private static addCard(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;)Landroid/widget/LinearLayout;
    .registers 7

    .line 383
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 384
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 385
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 386
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 387
    iget p2, p2, Laurabuyfix/AdvancedSettingsPage$Palette;->card:I

    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x41800000    # 16.0f

    mul-float v3, v0, p2

    .line 388
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 389
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 390
    :try_start_27
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2a

    .line 391
    :catchall_2a
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 393
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 394
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 395
    invoke-virtual {p0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 13

    .line 461
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 462
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 463
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 464
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 465
    invoke-static {v0, v3}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v0, v6}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v6

    invoke-static {v0, v4}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v4

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 466
    invoke-static {v1, p1}, Laurabuyfix/AdvancedSettingsPage;->applyRowBg(Landroid/view/View;Landroid/content/Context;)V

    .line 467
    invoke-static {p1, p2, p3, p4}, Laurabuyfix/AdvancedSettingsPage;->makeTexts(Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p3

    .line 468
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p4, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 470
    const-string p1, "\u203a"

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 p4, 0x41c00000    # 24.0f

    .line 471
    invoke-virtual {p3, p1, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 472
    iget p1, p2, Laurabuyfix/AdvancedSettingsPage$Palette;->chev:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 473
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 474
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 476
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 477
    invoke-virtual {v1, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p5, :cond_75

    .line 479
    new-instance p1, Laurabuyfix/AdvancedSettingsPage$11;

    invoke-direct {p1, p5}, Laurabuyfix/AdvancedSettingsPage$11;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 485
    :cond_75
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static addGroupTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;F)V
    .registers 7

    .line 366
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 367
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 368
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 p3, 0x41500000    # 13.0f

    .line 369
    invoke-virtual {v1, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 370
    const-string p1, "sans-serif-medium"

    const/4 p3, 0x0

    invoke-static {p1, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 371
    iget p1, p2, Laurabuyfix/AdvancedSettingsPage$Palette;->group:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 372
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 373
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41b00000    # 22.0f

    .line 375
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 p2, 0x41800000    # 16.0f

    .line 376
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 377
    invoke-static {v0, p4}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 p2, 0x41000000    # 8.0f

    .line 378
    invoke-static {v0, p2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 379
    invoke-virtual {p0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addToggleRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V
    .registers 19

    move-object v1, p1

    move-object v0, p2

    .line 437
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v7, v2, Landroid/util/DisplayMetrics;->density:F

    .line 438
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 439
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 440
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 441
    invoke-static {v7, v3}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v4

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v7, v9}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v5

    invoke-static {v7, v3}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v3

    invoke-static {v7, v9}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v6

    invoke-virtual {v8, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 442
    invoke-static {v8, p1}, Laurabuyfix/AdvancedSettingsPage;->applyRowBg(Landroid/view/View;Landroid/content/Context;)V

    .line 443
    invoke-static/range {p1 .. p4}, Laurabuyfix/AdvancedSettingsPage;->makeTexts(Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 444
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v4, v2, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    new-instance v11, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    iget v3, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->blue:I

    iget v4, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->trackOff:I

    iget v5, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->knob:I

    move-object v0, v11

    move v2, v7

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;-><init>(Landroid/content/Context;FIIIZ)V

    move-object/from16 v0, p6

    .line 446
    invoke-virtual {v11, v0}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->setOnChange(Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V

    .line 447
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {v7, v1}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v7, v2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 448
    invoke-static {v7, v9}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 449
    invoke-virtual {v8, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$10;

    invoke-direct {v0, v11}, Laurabuyfix/AdvancedSettingsPage$10;-><init>(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v1, p0

    invoke-virtual {p0, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static applyContentPadding(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;)V
    .registers 12

    const-string v0, "pad bottom reflect fail: "

    const-string v1, "pad top reflect fail: "

    .line 270
    const-string v2, "AdvSettings"

    const/high16 v3, 0x431e0000    # 158.0f

    const/high16 v4, 0x42d80000    # 108.0f

    if-eqz p2, :cond_7e

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 272
    :try_start_e
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "d"

    invoke-virtual {v7, v8, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 273
    invoke-virtual {v7, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 274
    invoke-virtual {v7, p2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 275
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_45

    .line 276
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v1
    :try_end_29
    .catchall {:try_start_e .. :try_end_29} :catchall_35

    cmpl-float v7, v1, v3

    if-lez v7, :cond_45

    const/high16 v7, 0x43c80000    # 400.0f

    cmpg-float v7, v1, v7

    if-gtz v7, :cond_45

    move v3, v1

    goto :goto_45

    :catchall_35
    move-exception v7

    .line 280
    :try_start_36
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_36 .. :try_end_45} :catchall_7e

    .line 283
    :cond_45
    :goto_45
    :try_start_45
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v7, "a"

    invoke-virtual {v1, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 284
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 285
    invoke-virtual {v1, p2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 286
    instance-of v1, p2, Ljava/lang/Number;

    if-eqz v1, :cond_7e

    .line 287
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2
    :try_end_60
    .catchall {:try_start_45 .. :try_end_60} :catchall_6e

    const/high16 v0, 0x41c00000    # 24.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_7e

    const/high16 v0, 0x43b40000    # 360.0f

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_7e

    move v4, p2

    goto :goto_7e

    :catchall_6e
    move-exception p2

    .line 291
    :try_start_6f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7e
    .catchall {:try_start_6f .. :try_end_7e} :catchall_7e

    .line 295
    :catchall_7e
    :cond_7e
    :goto_7e
    invoke-static {p1, v3}, Laurabuyfix/AdvancedSettingsPage;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p1, v0}, Laurabuyfix/AdvancedSettingsPage;->dp(Landroid/content/Context;F)I

    move-result v0

    add-int/2addr p2, v0

    .line 296
    invoke-static {p1, v4}, Laurabuyfix/AdvancedSettingsPage;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x42b00000    # 88.0f

    invoke-static {p1, v1}, Laurabuyfix/AdvancedSettingsPage;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "applyContentPadding topDp="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " bottomDp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " topPx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 298
    invoke-virtual {p0, v0, p2, v0, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private static applyHighRefresh(Z)V
    .registers 6

    .line 312
    const-string v0, "aurabuyfix.HighRefreshRate"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setEnabled"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 313
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1f

    return-void

    :catchall_1f
    move-exception v2

    .line 316
    const-string v3, "HighRefreshRate.setEnabled failed, fallback"

    const-string v4, "AdvSettings"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 319
    :try_start_27
    const-string v2, "high_refresh_rate_enabled"

    invoke-static {v2, p0}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    .line 320
    const-string p0, "aurabuyfix.HubEnv"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v2, "topActivity"

    invoke-virtual {p0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 321
    instance-of v2, p0, Landroid/app/Activity;

    if-eqz v2, :cond_5e

    .line 322
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "applyTo"

    const-class v3, Landroid/app/Activity;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 323
    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_57
    .catchall {:try_start_27 .. :try_end_57} :catchall_58

    goto :goto_5e

    :catchall_58
    move-exception p0

    .line 326
    const-string v0, "applyHighRefresh fallback err"

    invoke-static {v4, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5e
    :goto_5e
    return-void
.end method

.method private static applyRowBg(Landroid/view/View;Landroid/content/Context;)V
    .registers 5

    .line 428
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 429
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v1, 0x101030e

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 430
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_18

    :catchall_18
    :cond_18
    return-void
.end method

.method private static buildOptionCard(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)Landroid/widget/LinearLayout;
    .registers 10

    .line 764
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 765
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 766
    invoke-static {p0, v2}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 767
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v3, -0x1

    .line 768
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 769
    invoke-static {p0, v4}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 770
    invoke-static {p0, v4}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v4, -0x191d10

    invoke-virtual {v2, v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 771
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 772
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 774
    invoke-static {p0, p3}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result p3

    iput p3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 775
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 778
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41480000    # 12.5f

    .line 779
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const p0, -0x82876e

    .line 780
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 781
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static buildOptionPill(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/widget/TextView;
    .registers 8

    .line 796
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 797
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41680000    # 14.5f

    .line 798
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 799
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 800
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 801
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p1, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p3, :cond_2e

    const/high16 p3, 0x41000000    # 8.0f

    .line 802
    invoke-static {p0, p3}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 803
    :cond_2e
    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static buildPageView(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .registers 16

    .line 171
    instance-of v0, p0, Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 172
    :cond_6
    check-cast p0, Landroid/content/Context;

    .line 173
    invoke-static {p0}, Laurabuyfix/AdvancedSettingsPage;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_21

    .line 175
    :try_start_e
    const-string v2, "aurabuyfix.HubEnv"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "topActivity"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;
    :try_end_20
    .catchall {:try_start_e .. :try_end_20} :catchall_21

    move-object v0, v1

    :catchall_21
    :cond_21
    if-eqz v0, :cond_24

    move-object p0, v0

    .line 178
    :cond_24
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 181
    :try_start_30
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_42

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_42

    move v1, v8

    goto :goto_43

    :catchall_42
    :cond_42
    move v1, v9

    .line 184
    :goto_43
    invoke-static {v1}, Laurabuyfix/AdvancedSettingsPage;->palette(Z)Laurabuyfix/AdvancedSettingsPage$Palette;

    move-result-object v10

    .line 186
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v11, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 188
    iget v1, v10, Laurabuyfix/AdvancedSettingsPage$Palette;->bg:I

    invoke-virtual {v11, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 189
    invoke-virtual {v11, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 190
    invoke-virtual {v11, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 191
    invoke-static {v0, v1}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v0, v2}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result v0

    invoke-virtual {v11, v9, v1, v9, v0}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 192
    invoke-static {v11, p0, p1}, Laurabuyfix/AdvancedSettingsPage;->applyContentPadding(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;)V

    .line 194
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {p1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 196
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v12, -0x1

    invoke-direct {v0, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    const-string v0, "\u6027\u80fd\u4e0e\u529f\u8017"

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p1, p0, v10, v0, v1}, Laurabuyfix/AdvancedSettingsPage;->addGroupTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;F)V

    .line 200
    invoke-static {p1, p0, v10}, Laurabuyfix/AdvancedSettingsPage;->addCard(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 201
    const-string v1, "high_refresh_rate_enabled"

    .line 203
    invoke-static {v1, v8}, Laurabuyfix/SettingsModPatch;->readBoolPref(Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Laurabuyfix/AdvancedSettingsPage$4;

    invoke-direct {v7}, Laurabuyfix/AdvancedSettingsPage$4;-><init>()V

    .line 201
    const-string v4, "\u5f3a\u5236\u9ad8\u5237\u65b0\u7387"

    const-string v5, "\u5f00\u542f\u540e\u4f18\u5148\u4f7f\u7528\u8bbe\u5907\u6700\u9ad8\u5237\u65b0\u7387\uff0c\u7acb\u5373\u5e94\u7528\u5230\u5f53\u524d\u7a97\u53e3"

    move-object v1, v0

    move-object v2, p0

    move-object v3, v10

    invoke-static/range {v1 .. v7}, Laurabuyfix/AdvancedSettingsPage;->addToggleRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V

    .line 210
    const-string v1, "bg_power_adapt_enabled"

    .line 212
    invoke-static {v1, v8}, Laurabuyfix/SettingsModPatch;->readBoolPref(Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Laurabuyfix/AdvancedSettingsPage$5;

    invoke-direct {v7}, Laurabuyfix/AdvancedSettingsPage$5;-><init>()V

    .line 210
    const-string v4, "\u540e\u53f0\u529f\u8017\u4e0e\u5185\u5b58\u81ea\u9002\u5e94"

    const-string v5, "\u5207\u5230\u540e\u53f0\u6216\u9501\u5c4f\u65f6\u6682\u505c\u52a8\u6001\u5c01\u9762\u4e0e\u9640\u87ba\u4eea\u91c7\u6837\uff0c\u667a\u80fd\u6536\u62e2\u5c01\u9762\u7f13\u5b58"

    move-object v1, v0

    invoke-static/range {v1 .. v7}, Laurabuyfix/AdvancedSettingsPage;->addToggleRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V

    .line 220
    const-string v0, "\u6df7\u97f3"

    const/high16 v13, 0x41900000    # 18.0f

    invoke-static {p1, p0, v10, v0, v13}, Laurabuyfix/AdvancedSettingsPage;->addGroupTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;F)V

    .line 221
    invoke-static {p1, p0, v10}, Laurabuyfix/AdvancedSettingsPage;->addCard(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 224
    invoke-static {}, Laurabuyfix/AdvancedSettingsPage;->mixMergedOn()Z

    move-result v6

    new-instance v7, Laurabuyfix/AdvancedSettingsPage$6;

    invoke-direct {v7}, Laurabuyfix/AdvancedSettingsPage$6;-><init>()V

    .line 222
    const-string v4, "\u667a\u80fd\u6df7\u97f3"

    const-string v5, "\u7edf\u4e00\u5f00\u5173\u667a\u80fd\u6df7\u97f3\u589e\u5f3a\u3001\u54cd\u5ea6\u4fdd\u62a4\u4e0e\u4ea4\u53c9\u6de1\u5316"

    move-object v1, v0

    invoke-static/range {v1 .. v7}, Laurabuyfix/AdvancedSettingsPage;->addToggleRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V

    .line 232
    new-array v7, v8, [Landroid/widget/LinearLayout;

    .line 233
    invoke-static {}, Laurabuyfix/AdvancedSettingsPage;->mixSummaryText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Laurabuyfix/AdvancedSettingsPage$7;

    invoke-direct {v6, v7}, Laurabuyfix/AdvancedSettingsPage$7;-><init>([Landroid/widget/LinearLayout;)V

    const-string v4, "\u6df7\u97f3\u53c2\u6570"

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    aput-object v0, v7, v9

    .line 245
    const-string v0, "\u8bca\u65ad\u4e0e\u8c03\u8bd5"

    invoke-static {p1, p0, v10, v0, v13}, Laurabuyfix/AdvancedSettingsPage;->addGroupTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;F)V

    .line 246
    invoke-static {p1, p0, v10}, Laurabuyfix/AdvancedSettingsPage;->addCard(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 247
    const-string v0, "advanced_shizuku_settings"

    .line 248
    invoke-static {v0}, Laurabuyfix/AdvancedSettingsPage;->navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v6

    .line 247
    const-string v4, "Shizuku \u9650\u5236\u7ed5\u8fc7\uff08\u53ef\u9009\uff09"

    const-string v5, "Shizuku \u6743\u9650\u4e0e\u7ed5\u8fc7\u6a21\u5f0f\u8bbe\u7f6e"

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    .line 249
    const-string v0, "performance_monitor"

    .line 250
    invoke-static {v0}, Laurabuyfix/AdvancedSettingsPage;->navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v6

    .line 249
    const-string v4, "\u6027\u80fd\u7edf\u8ba1"

    const-string v5, "\u67e5\u770b\u5e27\u7387\u3001\u5168\u5c40\u5361\u987f\u3001\u97f3\u9891\u3001\u5185\u5b58\u4e0e\u6e29\u63a7\u6570\u636e"

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    .line 251
    const-string v0, "crash_logs"

    .line 252
    invoke-static {v0}, Laurabuyfix/AdvancedSettingsPage;->navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v6

    .line 251
    const-string v4, "\u5d29\u6e83\u65e5\u5fd7"

    const-string v5, "\u67e5\u770b\u4e0e\u5bfc\u51fa\u5e94\u7528\u5d29\u6e83\u65e5\u5fd7"

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    .line 253
    const-string v0, "diagnostics"

    .line 254
    invoke-static {v0}, Laurabuyfix/AdvancedSettingsPage;->navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v6

    .line 253
    const-string v4, "\u8bca\u65ad\u4e0e\u5bfc\u51fa"

    const-string v5, "\u8bca\u65ad\u4fe1\u606f\u67e5\u770b\u4e0e\u8bbe\u7f6e\u5bfc\u5165\u5bfc\u51fa"

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    .line 255
    const-string v5, "\u590d\u5236 OOBE \u751f\u547d\u5468\u671f\u8ffd\u8e2a\u4e0e\u5d29\u6e83\u6808\u5230\u526a\u8d34\u677f"

    .line 256
    invoke-static {p0}, Laurabuyfix/AdvancedSettingsPage;->copyOobeDiagRunnable(Landroid/content/Context;)Ljava/lang/Runnable;

    move-result-object v6

    .line 255
    const-string v4, "\u590d\u5236 OOBE \u8bca\u65ad\u65e5\u5fd7"

    invoke-static/range {v1 .. v6}, Laurabuyfix/AdvancedSettingsPage;->addClickRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    .line 258
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 259
    iget p0, v10, Laurabuyfix/AdvancedSettingsPage$Palette;->bg:I

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 260
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v11, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private static buildPillRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 6

    .line 786
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 787
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 788
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 790
    invoke-static {p0, v2}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 791
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static clampIndex(III)I
    .registers 3

    if-ltz p0, :cond_5

    if-ge p0, p1, :cond_5

    goto :goto_6

    :cond_5
    move p0, p2

    :goto_6
    return p0
.end method

.method private static copyOobeDiagRunnable(Landroid/content/Context;)Ljava/lang/Runnable;
    .registers 2

    .line 303
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$8;

    invoke-direct {v0, p0}, Laurabuyfix/AdvancedSettingsPage$8;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static dp(FF)I
    .registers 2

    mul-float/2addr p0, p1

    .line 149
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 153
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p0

    return p0
.end method

.method private static dpCtx(Landroid/content/Context;F)I
    .registers 2

    .line 157
    invoke-static {p0, p1}, Laurabuyfix/AdvancedSettingsPage;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz p0, :cond_1e

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x10

    if-ge v0, v3, :cond_1e

    .line 163
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_11

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 164
    :cond_11
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-nez v0, :cond_16

    return-object v1

    .line 165
    :cond_16
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v2

    goto :goto_1

    :cond_1e
    return-object v1
.end method

.method private static isUsableActivity(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    .line 748
    :try_start_1
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_6

    return v0

    .line 749
    :cond_6
    check-cast p0, Landroid/app/Activity;

    .line 750
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_33

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_33

    .line 751
    :cond_15
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_1c

    return v0

    .line 752
    :cond_1c
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_33

    .line 753
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_33

    if-eqz p0, :cond_33

    const/4 v0, 0x1

    :catchall_33
    :cond_33
    :goto_33
    return v0
.end method

.method private static makeTexts(Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 11

    .line 400
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 401
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 402
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 403
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 404
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41800000    # 16.0f

    const/4 v3, 0x2

    .line 405
    invoke-virtual {v2, v3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 406
    const-string p2, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {p2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 407
    iget p2, p1, Laurabuyfix/AdvancedSettingsPage$Palette;->title:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 408
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 409
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {p2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_76

    .line 411
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_76

    .line 412
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 413
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41500000    # 13.0f

    .line 414
    invoke-virtual {p2, v3, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 415
    iget p0, p1, Laurabuyfix/AdvancedSettingsPage$Palette;->sub:I

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 416
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 p0, 0x40400000    # 3.0f

    .line 417
    invoke-static {v0, p0}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p2, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 418
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x40800000    # 4.0f

    .line 420
    invoke-static {v0, p1}, Laurabuyfix/AdvancedSettingsPage;->dp(FF)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 421
    invoke-virtual {v1, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_76
    return-object v1
.end method

.method private static mixMergedOn()Z
    .registers 2

    const/4 v0, 0x1

    .line 332
    :try_start_1
    const-string v1, "auramix_v3_enabled"

    invoke-static {v1, v0}, Laurabuyfix/SettingsModPatch;->readBoolPref(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "auramix_v3_gain"

    .line 333
    invoke-static {v1, v0}, Laurabuyfix/SettingsModPatch;->readBoolPref(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "mix_xfade_enabled"

    .line 334
    invoke-static {v1, v0}, Laurabuyfix/SettingsModPatch;->readBoolPref(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1b

    if-eqz v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :catchall_1b
    :goto_1b
    return v0
.end method

.method private static mixSummaryText()Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 344
    :try_start_2
    const-string v2, "mix_xfade_duration"

    invoke-static {v2, v0}, Laurabuyfix/SettingsModPatch;->readIntPref(Ljava/lang/String;I)I

    move-result v2
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_f

    .line 345
    :try_start_8
    const-string v3, "mix_xfade_strength"

    invoke-static {v3, v1}, Laurabuyfix/SettingsModPatch;->readIntPref(Ljava/lang/String;I)I

    move-result v3
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_10

    goto :goto_11

    :catchall_f
    move v2, v0

    :catchall_10
    move v3, v1

    :goto_11
    if-ltz v2, :cond_1a

    .line 347
    sget-object v4, Laurabuyfix/AdvancedSettingsPage;->DUR_LABELS:[Ljava/lang/String;

    array-length v4, v4

    if-lt v2, v4, :cond_19

    goto :goto_1a

    :cond_19
    move v0, v2

    :cond_1a
    :goto_1a
    if-ltz v3, :cond_23

    .line 348
    sget-object v2, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    array-length v2, v2

    if-lt v3, v2, :cond_22

    goto :goto_23

    :cond_22
    move v1, v3

    .line 349
    :cond_23
    :goto_23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Laurabuyfix/AdvancedSettingsPage;->DUR_LABELS:[Ljava/lang/String;

    aget-object v0, v3, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static navRunnable(Ljava/lang/String;)Ljava/lang/Runnable;
    .registers 2

    .line 353
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$9;

    invoke-direct {v0, p0}, Laurabuyfix/AdvancedSettingsPage$9;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static palette(Z)Laurabuyfix/AdvancedSettingsPage$Palette;
    .registers 4

    .line 123
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$Palette;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/AdvancedSettingsPage$Palette;-><init>(Laurabuyfix/AdvancedSettingsPage$1;)V

    const v1, -0xcb7d01

    const/4 v2, -0x1

    if-eqz p0, :cond_33

    const/high16 p0, -0x1000000

    .line 125
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->bg:I

    const p0, -0xe3e3e2

    .line 126
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->card:I

    const p0, -0xa0a09

    .line 127
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->title:I

    const p0, -0x676761

    .line 128
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->sub:I

    const p0, -0x72726a

    .line 129
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->group:I

    const p0, -0x91918d

    .line 130
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->chev:I

    .line 131
    iput v1, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->blue:I

    .line 132
    iput v2, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->knob:I

    const p0, -0xc5c5c4

    .line 133
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->trackOff:I

    goto :goto_57

    :cond_33
    const p0, -0xc0c09

    .line 135
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->bg:I

    .line 136
    iput v2, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->card:I

    const p0, -0xeeeeef

    .line 137
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->title:I

    const p0, -0x9d9d9e

    .line 138
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->sub:I

    const p0, -0x75715b

    .line 139
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->group:I

    const p0, -0x6a6a6b

    .line 140
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->chev:I

    .line 141
    iput v1, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->blue:I

    .line 142
    iput v2, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->knob:I

    const p0, -0x171718

    .line 143
    iput p0, v0, Laurabuyfix/AdvancedSettingsPage$Palette;->trackOff:I

    :goto_57
    return-object v0
.end method

.method private static refreshMixSummary(Landroid/widget/LinearLayout;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 493
    :try_start_4
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 494
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_29

    move-object v0, p0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_29

    .line 495
    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 496
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_29

    check-cast p0, Landroid/widget/TextView;

    invoke-static {}, Laurabuyfix/AdvancedSettingsPage;->mixSummaryText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_29

    :catchall_29
    :cond_29
    return-void
.end method

.method public static renderMain(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    const/4 v0, 0x0

    .line 41
    invoke-static {p0, p1, v0}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    const/4 v0, 0x0

    .line 50
    invoke-static {p0, p2, v0, p1}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 55
    :try_start_0
    invoke-static {}, Laurabuyfix/SettingsModPatch;->ensureHostRefl()V

    const/4 p2, 0x0

    .line 56
    invoke-static {p2}, Laurabuyfix/SettingsModPatch;->setShizukuOnly(Z)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    if-eqz p0, :cond_f

    .line 59
    sput-object p0, Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;

    .line 60
    :try_start_b
    invoke-static {p0}, Laurabuyfix/SettingsModPatch;->saveHomeNav(Ljava/lang/Object;)V

    goto :goto_17

    .line 63
    :cond_f
    invoke-static {}, Laurabuyfix/SettingsModPatch;->getSavedNav()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_17

    .line 64
    sput-object p0, Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_17

    :catchall_17
    :cond_17
    :goto_17
    if-nez p3, :cond_1a

    return-void

    .line 70
    :cond_1a
    :try_start_1a
    new-instance p0, Laurabuyfix/AdvancedSettingsPage$1;

    invoke-direct {p0, p3, p1}, Laurabuyfix/AdvancedSettingsPage$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x6b510099

    invoke-static {p3, p1, p0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_26

    goto :goto_2e

    :catchall_26
    move-exception p0

    .line 76
    const-string p1, "AdvSettings"

    const-string p2, "renderMain err"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2e
    return-void
.end method

.method private static renderNativeView(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 91
    :try_start_0
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$2;

    invoke-direct {v0, p1}, Laurabuyfix/AdvancedSettingsPage$2;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p1

    .line 105
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$3;

    invoke-direct {v0}, Laurabuyfix/AdvancedSettingsPage$3;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 110
    invoke-static {v1}, Laurabuyfix/CRef;->fillMaxS(F)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, p0, v2}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    goto :goto_31

    :catchall_1d
    move-exception p0

    .line 112
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "renderNativeView err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AdvSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_31
    return-void
.end method

.method public static renderShizukuRoute(Ljava/lang/Object;)V
    .registers 3

    .line 82
    sget-object v0, Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static renderShizukuRoute(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 86
    sget-object v0, Laurabuyfix/AdvancedSettingsPage;->sNav:Ljava/lang/Object;

    invoke-static {v0, p0, p1}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private static showFallbackLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)Landroid/app/Dialog;
    .registers 10

    .line 831
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 832
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 833
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 834
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 835
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 836
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 837
    invoke-static {p0, v1}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 838
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0x40601

    .line 839
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41d00000    # 26.0f

    .line 840
    invoke-static {p0, v3}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 841
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 842
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 843
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x418c0000    # 17.5f

    .line 844
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 845
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, -0xd9ddc8

    .line 846
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 847
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 849
    invoke-static {p0, v5}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v5

    iput v5, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 850
    invoke-virtual {v2, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 851
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 853
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    if-eqz p3, :cond_85

    .line 855
    new-instance p1, Laurabuyfix/AdvancedSettingsPage$17;

    invoke-direct {p1, p3}, Laurabuyfix/AdvancedSettingsPage$17;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 861
    :cond_85
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_94

    .line 863
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 865
    :cond_94
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    if-eqz p1, :cond_c1

    .line 867
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 p3, 0x43b20000    # 356.0f

    .line 868
    invoke-static {p0, p3}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result p3

    const/high16 v1, 0x42100000    # 36.0f

    invoke-static {p0, v1}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result p0

    sub-int/2addr p2, p0

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p1, p0, v4}, Landroid/view/Window;->setLayout(II)V
    :try_end_b7
    .catchall {:try_start_0 .. :try_end_b7} :catchall_c2

    const p0, 0x3ea3d70a    # 0.32f

    .line 869
    :try_start_ba
    invoke-virtual {p1, p0}, Landroid/view/Window;->setDimAmount(F)V

    const/4 p0, 0x2

    invoke-virtual {p1, p0}, Landroid/view/Window;->addFlags(I)V
    :try_end_c1
    .catchall {:try_start_ba .. :try_end_c1} :catchall_c1

    :catchall_c1
    :cond_c1
    return-object v0

    :catchall_c2
    move-exception p0

    .line 873
    const-string p1, "AdvSettings"

    const-string p2, "showFallbackLightDialog failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static showMixDialog(Ljava/lang/Object;)V
    .registers 2

    const/4 v0, 0x0

    .line 622
    invoke-static {p0, v0}, Laurabuyfix/AdvancedSettingsPage;->showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 18

    move-object/from16 v0, p0

    .line 626
    const-string v1, "\u6df7\u97f3\u53c2\u6570"

    const-string v2, "aurabuyfix.HubEnv"

    const/4 v3, 0x0

    .line 628
    :try_start_7
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "topActivity"

    invoke-virtual {v4, v5, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 629
    invoke-static {v4}, Laurabuyfix/AdvancedSettingsPage;->isUsableActivity(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1e

    check-cast v4, Landroid/content/Context;
    :try_end_1d
    .catchall {:try_start_7 .. :try_end_1d} :catchall_1e

    goto :goto_1f

    :catchall_1e
    :cond_1e
    move-object v4, v3

    :goto_1f
    if-nez v4, :cond_28

    .line 631
    instance-of v5, v0, Landroid/content/Context;

    if-eqz v5, :cond_28

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    :cond_28
    if-nez v4, :cond_3f

    .line 634
    :try_start_2a
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "dialogContext"

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 635
    instance-of v2, v0, Landroid/content/Context;

    if-eqz v2, :cond_3f

    check-cast v0, Landroid/content/Context;
    :try_end_3e
    .catchall {:try_start_2a .. :try_end_3e} :catchall_3f

    move-object v4, v0

    .line 638
    :catchall_3f
    :cond_3f
    const-string v2, "AdvSettings"

    if-nez v4, :cond_49

    .line 639
    const-string v0, "showMixDialog: no context"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 644
    :cond_49
    const-string v0, "mix_xfade_duration"

    const/4 v5, 0x1

    invoke-static {v0, v5}, Laurabuyfix/SettingsModPatch;->readIntPref(Ljava/lang/String;I)I

    move-result v0

    sget-object v6, Laurabuyfix/AdvancedSettingsPage;->DUR_LABELS:[Ljava/lang/String;

    array-length v7, v6

    invoke-static {v0, v7, v5}, Laurabuyfix/AdvancedSettingsPage;->clampIndex(III)I

    move-result v0

    .line 645
    const-string v7, "mix_xfade_strength"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Laurabuyfix/SettingsModPatch;->readIntPref(Ljava/lang/String;I)I

    move-result v7

    sget-object v9, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    array-length v9, v9

    invoke-static {v7, v9, v8}, Laurabuyfix/AdvancedSettingsPage;->clampIndex(III)I

    move-result v7

    .line 646
    filled-new-array {v0}, [I

    move-result-object v0

    .line 647
    filled-new-array {v7}, [I

    move-result-object v7

    .line 649
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 650
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 651
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    const-string v10, "\u6df7\u97f3\u8fc7\u6e21\u65f6\u957f"

    const/4 v13, 0x0

    invoke-static {v4, v9, v10, v13}, Laurabuyfix/AdvancedSettingsPage;->buildOptionCard(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 656
    invoke-static {v4, v10}, Laurabuyfix/AdvancedSettingsPage;->buildPillRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 657
    array-length v6, v6

    new-array v6, v6, [Landroid/widget/TextView;

    move v13, v8

    .line 658
    :goto_8e
    sget-object v14, Laurabuyfix/AdvancedSettingsPage;->DUR_LABELS:[Ljava/lang/String;

    array-length v15, v14

    if-ge v13, v15, :cond_ad

    .line 660
    aget-object v15, v14, v13

    array-length v14, v14

    sub-int/2addr v14, v5

    if-ge v13, v14, :cond_9b

    move v14, v5

    goto :goto_9c

    :cond_9b
    move v14, v8

    :goto_9c
    invoke-static {v4, v15, v10, v14}, Laurabuyfix/AdvancedSettingsPage;->buildOptionPill(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/widget/TextView;

    move-result-object v14

    .line 661
    new-instance v15, Laurabuyfix/AdvancedSettingsPage$12;

    invoke-direct {v15, v0, v13, v6}, Laurabuyfix/AdvancedSettingsPage$12;-><init>([II[Landroid/widget/TextView;)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 668
    aput-object v14, v6, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_8e

    .line 670
    :cond_ad
    aget v0, v0, v8

    invoke-static {v6, v0}, Laurabuyfix/AdvancedSettingsPage;->stylePills([Landroid/widget/TextView;I)V

    .line 673
    const-string v0, "\u6df7\u97f3\u6de1\u5316\u5f3a\u5ea6"

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v4, v9, v0, v6}, Laurabuyfix/AdvancedSettingsPage;->buildOptionCard(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 674
    invoke-static {v4, v0}, Laurabuyfix/AdvancedSettingsPage;->buildPillRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 675
    sget-object v6, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    array-length v6, v6

    new-array v6, v6, [Landroid/widget/TextView;

    move v10, v8

    .line 676
    :goto_c4
    sget-object v13, Laurabuyfix/AdvancedSettingsPage;->STR_LABELS:[Ljava/lang/String;

    array-length v14, v13

    if-ge v10, v14, :cond_e3

    .line 678
    aget-object v14, v13, v10

    array-length v13, v13

    sub-int/2addr v13, v5

    if-ge v10, v13, :cond_d1

    move v13, v5

    goto :goto_d2

    :cond_d1
    move v13, v8

    :goto_d2
    invoke-static {v4, v14, v0, v13}, Laurabuyfix/AdvancedSettingsPage;->buildOptionPill(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/widget/TextView;

    move-result-object v13

    .line 679
    new-instance v14, Laurabuyfix/AdvancedSettingsPage$13;

    invoke-direct {v14, v7, v10, v6}, Laurabuyfix/AdvancedSettingsPage$13;-><init>([II[Landroid/widget/TextView;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 686
    aput-object v13, v6, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_c4

    .line 688
    :cond_e3
    aget v0, v7, v8

    invoke-static {v6, v0}, Laurabuyfix/AdvancedSettingsPage;->stylePills([Landroid/widget/TextView;I)V

    .line 691
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 692
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x15

    .line 693
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 694
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 695
    const-string v7, "\u5b8c\u6210"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41680000    # 14.5f

    .line 696
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v7, 0x11

    .line 697
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 698
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v7, -0xd9ddc8

    .line 699
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 700
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, -0xf110a

    .line 701
    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v10, 0x41a00000    # 20.0f

    .line 702
    invoke-static {v4, v10}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 703
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 704
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 705
    new-array v5, v5, [Landroid/app/Dialog;

    .line 706
    new-instance v7, Laurabuyfix/AdvancedSettingsPage$14;

    invoke-direct {v7}, Laurabuyfix/AdvancedSettingsPage$14;-><init>()V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 714
    new-instance v7, Laurabuyfix/AdvancedSettingsPage$15;

    invoke-direct {v7, v5}, Laurabuyfix/AdvancedSettingsPage$15;-><init>([Landroid/app/Dialog;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 720
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42a80000    # 84.0f

    invoke-static {v4, v10}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v10

    const/high16 v13, 0x42180000    # 38.0f

    invoke-static {v4, v13}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v7, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41800000    # 16.0f

    .line 721
    invoke-static {v4, v10}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 722
    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 723
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 726
    new-instance v6, Laurabuyfix/AdvancedSettingsPage$16;

    move-object/from16 v0, p1

    invoke-direct {v6, v0}, Laurabuyfix/AdvancedSettingsPage$16;-><init>(Ljava/lang/Runnable;)V

    .line 735
    :try_start_16c
    invoke-static {v4, v1, v9, v8, v6}, Laurabuyfix/MotionDialogShell;->show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v3
    :try_end_170
    .catchall {:try_start_16c .. :try_end_170} :catchall_171

    goto :goto_184

    :catchall_171
    move-exception v0

    move-object v7, v0

    .line 737
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "MotionDialogShell.show5 failed, fallback: "

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_184
    if-nez v3, :cond_18a

    .line 741
    invoke-static {v4, v1, v9, v6}, Laurabuyfix/AdvancedSettingsPage;->showFallbackLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v3

    .line 743
    :cond_18a
    aput-object v3, v5, v8

    return-void
.end method

.method private static stylePills([Landroid/widget/TextView;I)V
    .registers 11

    if-nez p0, :cond_3

    return-void

    .line 809
    :cond_3
    array-length v0, p0

    const/4 v1, 0x0

    if-lez v0, :cond_10

    aget-object v0, p0, v1

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    move v2, v1

    .line 810
    :goto_12
    array-length v3, p0

    if-ge v2, v3, :cond_76

    .line 811
    aget-object v3, p0, v2

    if-nez v3, :cond_1a

    goto :goto_73

    :cond_1a
    const/4 v4, 0x1

    if-ne v2, p1, :cond_1f

    move v5, v4

    goto :goto_20

    :cond_1f
    move v5, v1

    :goto_20
    const v6, -0xd9ddc8

    if-eqz v5, :cond_27

    move v7, v6

    goto :goto_2a

    :cond_27
    const v7, -0x82876e

    .line 814
    :goto_2a
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v5, :cond_32

    .line 815
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_34

    :cond_32
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_34
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 816
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 817
    invoke-static {v0, v8}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz v5, :cond_5c

    const v5, -0xf110a

    .line 819
    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3fc00000    # 1.5f

    .line 820
    invoke-static {v0, v5}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v7, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_70

    :cond_5c
    const/4 v5, -0x1

    .line 822
    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    .line 823
    invoke-static {v0, v5}, Laurabuyfix/AdvancedSettingsPage;->dpCtx(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v5, -0x191d10

    invoke-virtual {v7, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 825
    :goto_70
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_73
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_76
    return-void
.end method
