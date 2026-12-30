.class public final Laurabuyfix/AmbientDialogUi;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AmbientDialogUi$BlueSwitch;,
        Laurabuyfix/AmbientDialogUi$BlueSlider;
    }
.end annotation


# static fields
.field private static final BLUE:I = -0xcb7d01

.field private static final CARD:I = -0x1

.field private static final GROUP:I = -0x75715b

.field private static final LAYER_NAMES:[Ljava/lang/String;

.field private static final LIGHT_BLUE:I = -0x170e01

.field private static final SUB:I = -0x9d9d9e

.field private static final TRACK_OFF:I = -0x161510

.field private static final TXT:I = -0xeeeeef


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 37
    const-string v0, "\u7bdd\u706b"

    const-string v1, "\u6d77\u6d0b\u6f6e\u6c50"

    const-string v2, "\u9ed1\u80f6"

    const-string v3, "\u96e8\u58f0"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/AmbientDialogUi;->LAYER_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Runnable;)V
    .registers 1

    .line 28
    invoke-static {p0}, Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Runnable;)V
    .registers 1

    .line 28
    invoke-static {p0}, Laurabuyfix/AmbientDialogUi;->notifyChanged(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200(F)Ljava/lang/String;
    .registers 1

    .line 28
    invoke-static {p0}, Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(I)F
    .registers 1

    .line 28
    invoke-static {p0}, Laurabuyfix/AmbientDialogUi;->layerLevel(I)F

    move-result p0

    return p0
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;Z)V
    .registers 4

    .line 28
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/AmbientDialogUi;->stylePreset(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static addToCard(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 391
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static card(Landroid/content/Context;Landroid/widget/LinearLayout;F)Landroid/widget/LinearLayout;
    .registers 8

    .line 375
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 376
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 377
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, -0x1

    .line 378
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 379
    invoke-static {p0, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 380
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 383
    invoke-static {p0, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 384
    invoke-static {p0, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 385
    invoke-static {p0, p2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 386
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 371
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static getCtx()Landroid/content/Context;
    .registers 4

    .line 56
    const-string v0, "aurabuyfix.HubEnv"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "topActivity"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 57
    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_21

    move-object v3, v2

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_21

    check-cast v2, Landroid/content/Context;
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_21

    return-object v2

    .line 60
    :catchall_21
    :cond_21
    :try_start_21
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "dialogContext"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    instance-of v2, v0, Landroid/content/Context;

    if-eqz v2, :cond_36

    check-cast v0, Landroid/content/Context;
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_36

    return-object v0

    .line 64
    :catchall_36
    :cond_36
    :try_start_36
    const-string v0, "aurabuyfix.Bridge"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getAppContext"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    instance-of v2, v0, Landroid/content/Context;

    if-eqz v2, :cond_4d

    check-cast v0, Landroid/content/Context;
    :try_end_4c
    .catchall {:try_start_36 .. :try_end_4c} :catchall_4d

    return-object v0

    :catchall_4d
    :cond_4d
    return-object v1
.end method

.method private static groupTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)V
    .registers 7

    const v0, -0x75715b

    const/4 v1, 0x1

    const/high16 v2, 0x41480000    # 12.5f

    .line 426
    invoke-static {p0, p2, v2, v0, v1}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 427
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41b00000    # 22.0f

    .line 429
    invoke-static {p0, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 430
    invoke-static {p0, p3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 p3, 0x40e00000    # 7.0f

    .line 431
    invoke-static {p0, p3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 432
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 416
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 417
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 418
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 419
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_14

    .line 420
    const-string p0, "sans-serif-medium"

    goto :goto_16

    :cond_14
    const-string p0, "sans-serif"

    :goto_16
    const/4 p1, 0x0

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 421
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private static layerLevel(I)F
    .registers 2

    if-eqz p0, :cond_17

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    if-eq p0, v0, :cond_d

    .line 348
    invoke-static {}, Laurabuyfix/AmbientSynth;->oceanLevel()F

    move-result p0

    return p0

    .line 347
    :cond_d
    invoke-static {}, Laurabuyfix/AmbientSynth;->fireLevel()F

    move-result p0

    return p0

    .line 346
    :cond_12
    invoke-static {}, Laurabuyfix/AmbientSynth;->rainLevel()F

    move-result p0

    return p0

    .line 345
    :cond_17
    invoke-static {}, Laurabuyfix/AmbientSynth;->vinylLevel()F

    move-result p0

    return p0
.end method

.method private static lpSwitch(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 436
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {p0, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 437
    invoke-static {p0, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object v0
.end method

.method private static notifyChanged(Ljava/lang/Runnable;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 72
    :try_start_2
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_5
    return-void
.end method

.method private static pct(F)Ljava/lang/String;
    .registers 2

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p0, v0

    .line 364
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    if-gez p0, :cond_a

    const/4 p0, 0x0

    :cond_a
    const/16 v0, 0x64

    if-le p0, v0, :cond_f

    move p0, v0

    .line 367
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static row(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 6

    .line 396
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 397
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 398
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 399
    invoke-static {p0, v0}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {p0, v2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object p1
.end method

.method public static show(Ljava/lang/Runnable;Z)V
    .registers 3

    .line 42
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    .line 43
    :catchall_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p1, v0, :cond_1f

    .line 45
    :try_start_d
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Laurabuyfix/AmbientDialogUi$1;

    invoke-direct {v0, p0}, Laurabuyfix/AmbientDialogUi$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_1f

    return-void

    .line 51
    :catchall_1f
    :cond_1f
    invoke-static {p0}, Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showInternal(Ljava/lang/Runnable;)V
    .registers 27

    move-object/from16 v0, p0

    .line 77
    const-string v1, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    invoke-static {}, Laurabuyfix/AmbientDialogUi;->getCtx()Landroid/content/Context;

    move-result-object v13

    if-nez v13, :cond_b

    return-void

    .line 79
    :cond_b
    :try_start_b
    invoke-static {}, Laurabuyfix/AmbientSynth;->init()V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_e

    .line 81
    :catchall_e
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    .line 82
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    .line 87
    invoke-static {v13, v14, v2}, Laurabuyfix/AmbientDialogUi;->card(Landroid/content/Context;Landroid/widget/LinearLayout;F)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 90
    new-array v6, v15, [Laurabuyfix/AmbientDialogUi$BlueSwitch;

    .line 91
    new-array v7, v15, [Laurabuyfix/AmbientDialogUi$BlueSwitch;

    .line 93
    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->row(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 94
    const-string v9, "\u5f00\u542f\u4f34\u542c\u6c1b\u56f4\u58f0"

    const-string v10, ""

    invoke-static {v13, v9, v10}, Laurabuyfix/AmbientDialogUi;->texts(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 95
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    filled-new-array {v11}, [Landroid/widget/TextView;

    move-result-object v11

    .line 96
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v12, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance v9, Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-direct {v9, v13}, Laurabuyfix/AmbientDialogUi$BlueSwitch;-><init>(Landroid/content/Context;)V

    aput-object v9, v6, v2

    .line 98
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v12

    invoke-virtual {v9, v12, v2}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V

    .line 99
    aget-object v9, v6, v2

    new-instance v12, Laurabuyfix/AmbientDialogUi$2;

    invoke-direct {v12, v0}, Laurabuyfix/AmbientDialogUi$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v9, v12}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setOnChange(Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;)V

    .line 108
    aget-object v9, v6, v2

    invoke-static {v13}, Laurabuyfix/AmbientDialogUi;->lpSwitch(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v8, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v9, Laurabuyfix/AmbientDialogUi$3;

    invoke-direct {v9, v6}, Laurabuyfix/AmbientDialogUi$3;-><init>([Laurabuyfix/AmbientDialogUi$BlueSwitch;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-static {v5, v8}, Laurabuyfix/AmbientDialogUi;->addToCard(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 115
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41800000    # 16.0f

    .line 117
    invoke-static {v13, v9}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v13, v9}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v13, v9}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v12, v4, v3, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 118
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 120
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    const-string v12, "\u4e3b\u97f3\u91cf"

    const/high16 v15, 0x41700000    # 15.0f

    const v4, -0xeeeeef

    const/4 v9, 0x1

    invoke-static {v13, v12, v15, v4, v9}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 122
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v9, v2, v15, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v4

    invoke-static {v4}, Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;

    move-result-object v4

    const/high16 v9, 0x41500000    # 13.0f

    const v12, -0x9d9d9e

    invoke-static {v13, v4, v9, v12, v2}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    .line 124
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    new-instance v4, Laurabuyfix/AmbientDialogUi$BlueSlider;

    invoke-direct {v4, v13}, Laurabuyfix/AmbientDialogUi$BlueSlider;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v3

    invoke-virtual {v4, v3, v2}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setValue(FZ)V

    .line 128
    new-instance v3, Laurabuyfix/AmbientDialogUi$4;

    invoke-direct {v3, v15, v0}, Laurabuyfix/AmbientDialogUi$4;-><init>(Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v3}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setListener(Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;)V

    .line 135
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42000000    # 32.0f

    .line 136
    invoke-static {v13, v12}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v9, -0x1

    invoke-direct {v3, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 135
    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-static {v5, v8}, Laurabuyfix/AmbientDialogUi;->addToCard(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 140
    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->row(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 141
    const-string v8, "\u8ddf\u968f\u97f3\u4e50\u64ad\u653e"

    const-string v9, "\u6682\u505c\u97f3\u4e50\u65f6\u81ea\u52a8\u6536\u8d77\u73af\u5883\u58f0"

    invoke-static {v13, v8, v9}, Laurabuyfix/AmbientDialogUi;->texts(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v4

    const/4 v4, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v2, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v4, Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-direct {v4, v13}, Laurabuyfix/AmbientDialogUi$BlueSwitch;-><init>(Landroid/content/Context;)V

    aput-object v4, v7, v2

    .line 143
    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v8

    invoke-virtual {v4, v8, v2}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setChecked(ZZ)V

    .line 144
    aget-object v4, v7, v2

    new-instance v8, Laurabuyfix/AmbientDialogUi$5;

    invoke-direct {v8, v0}, Laurabuyfix/AmbientDialogUi$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4, v8}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->setOnChange(Laurabuyfix/AmbientDialogUi$BlueSwitch$OnChange;)V

    .line 150
    aget-object v4, v7, v2

    invoke-static {v13}, Laurabuyfix/AmbientDialogUi;->lpSwitch(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v4, Laurabuyfix/AmbientDialogUi$6;

    invoke-direct {v4, v7}, Laurabuyfix/AmbientDialogUi$6;-><init>([Laurabuyfix/AmbientDialogUi$BlueSwitch;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    invoke-static {v5, v3}, Laurabuyfix/AmbientDialogUi;->addToCard(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 157
    const-string v3, "\u573a\u666f\u9884\u8bbe"

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v13, v14, v3, v4}, Laurabuyfix/AmbientDialogUi;->groupTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)V

    const/4 v3, 0x4

    .line 158
    new-array v12, v3, [Landroid/view/View;

    .line 159
    new-array v9, v3, [Landroid/widget/TextView;

    move v4, v2

    :goto_14b
    const/4 v5, 0x2

    if-ge v4, v5, :cond_22a

    .line 161
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 165
    invoke-static {v13, v2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 166
    invoke-static {v13, v2}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-nez v4, :cond_16f

    const/4 v5, 0x0

    goto :goto_177

    :cond_16f
    const/high16 v5, 0x41200000    # 10.0f

    .line 167
    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v21

    move/from16 v5, v21

    :goto_177
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 168
    invoke-virtual {v14, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x0

    :goto_17d
    const/4 v5, 0x2

    if-ge v3, v5, :cond_21a

    mul-int/lit8 v20, v4, 0x2

    add-int v5, v20, v3

    .line 171
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v22, v1

    const/4 v1, 0x1

    .line 172
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v20, v15

    const/high16 v1, 0x41600000    # 14.0f

    .line 173
    invoke-static {v13, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v24, v7

    move-object/from16 v23, v11

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {v13, v11}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v7

    move-object/from16 v25, v6

    invoke-static {v13, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v13, v11}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v15, v7, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 174
    sget-object v1, Laurabuyfix/AmbientSynth;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v1, v1, v5

    const v6, -0xeeeeef

    const/high16 v7, 0x41700000    # 15.0f

    const/4 v11, 0x1

    invoke-static {v13, v1, v7, v6, v11}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 175
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41380000    # 11.5f

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    .line 176
    invoke-static {v13, v10, v1, v6, v7}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 177
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v6, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40800000    # 4.0f

    .line 179
    invoke-static {v13, v15}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 180
    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    aput-object v2, v12, v5

    .line 182
    aput-object v1, v9, v5

    .line 183
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v1, v7, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40a00000    # 5.0f

    .line 185
    invoke-static {v13, v6}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v6

    if-nez v3, :cond_1f1

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_1f3

    :cond_1f1
    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 186
    :goto_1f3
    invoke-virtual {v8, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    .line 187
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 188
    new-instance v1, Laurabuyfix/AmbientDialogUi$7;

    invoke-direct {v1}, Laurabuyfix/AmbientDialogUi$7;-><init>()V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 199
    new-instance v1, Laurabuyfix/AmbientDialogUi$8;

    invoke-direct {v1, v5, v0}, Laurabuyfix/AmbientDialogUi$8;-><init>(ILjava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v15, v20

    move-object/from16 v1, v22

    move-object/from16 v11, v23

    move-object/from16 v7, v24

    move-object/from16 v6, v25

    const/high16 v2, 0x41600000    # 14.0f

    goto/16 :goto_17d

    :cond_21a
    move-object/from16 v22, v1

    move-object/from16 v25, v6

    move-object/from16 v24, v7

    move-object/from16 v23, v11

    move-object/from16 v20, v15

    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x4

    goto/16 :goto_14b

    :cond_22a
    move-object/from16 v22, v1

    move-object/from16 v25, v6

    move-object/from16 v24, v7

    move-object/from16 v23, v11

    move-object/from16 v20, v15

    .line 212
    const-string v1, "\u58f0\u97f3\u5206\u5c42"

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v13, v14, v1, v2}, Laurabuyfix/AmbientDialogUi;->groupTitle(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;F)V

    const/4 v1, 0x0

    .line 213
    invoke-static {v13, v14, v1}, Laurabuyfix/AmbientDialogUi;->card(Landroid/content/Context;Landroid/widget/LinearLayout;F)Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v3, 0x4

    .line 214
    new-array v8, v3, [Landroid/widget/TextView;

    .line 215
    new-array v10, v3, [Laurabuyfix/AmbientDialogUi$BlueSlider;

    const/4 v7, 0x0

    :goto_246
    if-ge v7, v3, :cond_2e8

    .line 218
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 219
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 220
    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v13, v11}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v5, 0x3

    if-ne v7, v5, :cond_26b

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v13, v5}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v16

    goto :goto_273

    :cond_26b
    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v16

    :goto_273
    move/from16 v3, v16

    invoke-virtual {v4, v6, v11, v15, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 221
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 222
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 223
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 224
    sget-object v15, Laurabuyfix/AmbientDialogUi;->LAYER_NAMES:[Ljava/lang/String;

    aget-object v15, v15, v7

    const v5, -0xeeeeef

    const/high16 v11, 0x41700000    # 15.0f

    invoke-static {v13, v15, v11, v5, v6}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    invoke-static {v7}, Laurabuyfix/AmbientDialogUi;->layerLevel(I)F

    move-result v5

    .line 226
    invoke-static {v5}, Laurabuyfix/AmbientDialogUi;->pct(F)Ljava/lang/String;

    move-result-object v15

    const v2, -0x9d9d9e

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {v13, v15, v11, v2, v6}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    aput-object v15, v8, v7

    .line 227
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-instance v3, Laurabuyfix/AmbientDialogUi$BlueSlider;

    invoke-direct {v3, v13}, Laurabuyfix/AmbientDialogUi$BlueSlider;-><init>(Landroid/content/Context;)V

    aput-object v3, v10, v7

    .line 230
    invoke-virtual {v3, v5, v6}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setValue(FZ)V

    .line 231
    aget-object v3, v8, v7

    .line 232
    aget-object v5, v10, v7

    new-instance v15, Laurabuyfix/AmbientDialogUi$9;

    invoke-direct {v15, v3, v7, v0}, Laurabuyfix/AmbientDialogUi$9;-><init>(Landroid/widget/TextView;ILjava/lang/Runnable;)V

    invoke-virtual {v5, v15}, Laurabuyfix/AmbientDialogUi$BlueSlider;->setListener(Laurabuyfix/AmbientDialogUi$BlueSlider$Listener;)V

    .line 239
    aget-object v3, v10, v7

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41f00000    # 30.0f

    .line 240
    invoke-static {v13, v15}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v2, -0x1

    invoke-direct {v5, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 239
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    invoke-static {v1, v4}, Laurabuyfix/AmbientDialogUi;->addToCard(Landroid/widget/LinearLayout;Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    const/high16 v2, 0x41900000    # 18.0f

    const/4 v3, 0x4

    goto/16 :goto_246

    :cond_2e8
    const/4 v6, 0x0

    .line 245
    const-string v1, "\u5b8c\u6210"

    const v2, -0xcb7d01

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, 0x1

    invoke-static {v13, v1, v3, v2, v4}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    .line 246
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 247
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0x170e01

    .line 248
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 249
    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 250
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    .line 251
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 252
    new-array v15, v2, [Landroid/app/Dialog;

    .line 253
    new-instance v2, Laurabuyfix/AmbientDialogUi$10;

    invoke-direct {v2}, Laurabuyfix/AmbientDialogUi$10;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 261
    new-instance v2, Laurabuyfix/AmbientDialogUi$11;

    invoke-direct {v2, v15, v14}, Laurabuyfix/AmbientDialogUi$11;-><init>([Landroid/app/Dialog;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    .line 269
    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 270
    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 271
    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/high16 v3, 0x41900000    # 18.0f

    .line 272
    invoke-static {v13, v3}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 273
    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 277
    new-instance v11, Laurabuyfix/AmbientDialogUi$12;

    move/from16 v16, v6

    move-object v2, v11

    move-object/from16 v3, v25

    move-object/from16 v7, v19

    move-object/from16 v4, v24

    move-object/from16 v5, v23

    move-object/from16 v6, v20

    move-object/from16 v17, v9

    move-object v9, v10

    move-object v10, v13

    move-object/from16 v18, v15

    move-object v15, v11

    move-object v11, v12

    move-object/from16 v12, v17

    invoke-direct/range {v2 .. v12}, Laurabuyfix/AmbientDialogUi$12;-><init>([Laurabuyfix/AmbientDialogUi$BlueSwitch;[Laurabuyfix/AmbientDialogUi$BlueSwitch;[Landroid/widget/TextView;Landroid/widget/TextView;Laurabuyfix/AmbientDialogUi$BlueSlider;[Landroid/widget/TextView;[Laurabuyfix/AmbientDialogUi$BlueSlider;Landroid/content/Context;[Landroid/view/View;[Landroid/widget/TextView;)V

    const/4 v2, 0x1

    .line 303
    new-array v3, v2, [Z

    aput-boolean v2, v3, v16

    .line 304
    new-instance v4, Laurabuyfix/AmbientDialogUi$13;

    invoke-direct {v4, v3, v1, v15}, Laurabuyfix/AmbientDialogUi$13;-><init>([ZLandroid/os/Handler;Ljava/lang/Runnable;)V

    .line 311
    new-instance v5, Laurabuyfix/AmbientDialogUi$14;

    invoke-direct {v5, v3, v15, v1}, Laurabuyfix/AmbientDialogUi$14;-><init>([ZLjava/lang/Runnable;Landroid/os/Handler;)V

    .line 319
    new-instance v3, Laurabuyfix/AmbientDialogUi$15;

    invoke-direct {v3, v4, v0}, Laurabuyfix/AmbientDialogUi$15;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    move-object/from16 v0, v22

    .line 328
    :try_start_388
    invoke-static {v13, v0, v14, v2, v3}, Laurabuyfix/MotionDialogShell;->show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v3
    :try_end_38c
    .catchall {:try_start_388 .. :try_end_38c} :catchall_38d

    goto :goto_38e

    :catchall_38d
    const/4 v3, 0x0

    :goto_38e
    if-nez v3, :cond_394

    .line 334
    :try_start_390
    invoke-static {v13, v0, v14, v2}, Laurabuyfix/MotionDialogShell;->show4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v3
    :try_end_394
    .catchall {:try_start_390 .. :try_end_394} :catchall_394

    :catchall_394
    :cond_394
    if-nez v3, :cond_397

    return-void

    .line 338
    :cond_397
    aput-object v3, v18, v16

    .line 339
    invoke-interface {v15}, Ljava/lang/Runnable;->run()V

    const-wide/16 v2, 0x3e8

    .line 340
    invoke-virtual {v1, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static stylePreset(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;Z)V
    .registers 6

    .line 353
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz p3, :cond_b

    const v1, -0x170e01

    goto :goto_c

    :cond_b
    const/4 v1, -0x1

    .line 354
    :goto_c
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 355
    invoke-static {p0, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 356
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 357
    check-cast p1, Landroid/widget/LinearLayout;

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    const p1, -0xcb7d01

    if-eqz p3, :cond_2c

    move v0, p1

    goto :goto_2f

    :cond_2c
    const v0, -0xeeeeef

    .line 358
    :goto_2f
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_37

    .line 359
    const-string p0, "\u5f53\u524d\u4f7f\u7528 \u00b7 \u70b9\u51fb\u91cd\u65b0\u5e94\u7528"

    goto :goto_39

    :cond_37
    const-string p0, "\u70b9\u51fb\u5e94\u7528\u6b64\u7ec4\u5408"

    :goto_39
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_3f

    goto :goto_42

    :cond_3f
    const p1, -0x9d9d9e

    .line 360
    :goto_42
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private static texts(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 7

    .line 404
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 405
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41800000    # 16.0f

    const v2, -0xeeeeef

    const/4 v3, 0x0

    .line 406
    invoke-static {p0, p1, v1, v2, v3}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41480000    # 12.5f

    const v1, -0x9d9d9e

    .line 407
    invoke-static {p0, p2, p1, v1, v3}, Laurabuyfix/AmbientDialogUi;->label(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 408
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 410
    invoke-static {p0, v1}, Laurabuyfix/AmbientDialogUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 411
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method
