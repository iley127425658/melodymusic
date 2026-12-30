.class public Laurabuyfix/OobeFlowView;
.super Landroid/widget/FrameLayout;
.source "OobeFlowView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/OobeFlowView$ButtonViewHolder;,
        Laurabuyfix/OobeFlowView$MotionTouchScale;,
        Laurabuyfix/OobeFlowView$OnPick;
    }
.end annotation


# static fields
.field public static final ACCENT:I = -0xff8e1d

.field public static final ACCENT_DARK:I = -0xf57b01

.field public static final EASE_EMPH:Landroid/view/animation/PathInterpolator;

.field public static final SPRING:Landroid/view/animation/OvershootInterpolator;


# instance fields
.field private mBackBaseTx:F

.field private mBackCbCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mBackDisp:Ljava/lang/Object;

.field private mBackProxy:Ljava/lang/Object;

.field private mBuiltDark:Z

.field private mBuiltLang:Ljava/lang/String;

.field private mBuiltStep:I

.field private mCurrentPage:Landroid/view/View;

.field private final mHandler:Landroid/os/Handler;

.field private mModel:Ljava/lang/Object;

.field private mOnFinished:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 38
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ea3d70a    # 0.32f

    const v4, 0x3f3851ec    # 0.72f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Laurabuyfix/OobeFlowView;->EASE_EMPH:Landroid/view/animation/PathInterpolator;

    .line 39
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3f666666    # 0.9f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    sput-object v0, Laurabuyfix/OobeFlowView;->SPRING:Landroid/view/animation/OvershootInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 55
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 44
    iput p1, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    .line 45
    const-string p1, ""

    iput-object p1, p0, Laurabuyfix/OobeFlowView;->mBuiltLang:Ljava/lang/String;

    const/4 p1, 0x0

    .line 46
    iput-boolean p1, p0, Laurabuyfix/OobeFlowView;->mBuiltDark:Z

    .line 47
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Laurabuyfix/OobeFlowView;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 52
    iput p1, p0, Laurabuyfix/OobeFlowView;->mBackBaseTx:F

    const/4 p1, 0x1

    .line 56
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFlowView;->setClickable(Z)V

    .line 57
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFlowView;->setFocusable(Z)V

    .line 58
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applyBg()V

    .line 59
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/OobeFlowView;Ljava/lang/Object;)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Laurabuyfix/OobeFlowView;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$202(Laurabuyfix/OobeFlowView;F)F
    .registers 2

    .line 35
    iput p1, p0, Laurabuyfix/OobeFlowView;->mBackBaseTx:F

    return p1
.end method

.method public static actionSheet(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;ILaurabuyfix/OobeFlowView$OnPick;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 484
    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 485
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 486
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 487
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 488
    invoke-static {v0, v6}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v0, v8}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v6}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static {v0, v9}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v7, v8, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 489
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    const/16 v7, 0x20

    const/4 v8, 0x0

    if-ne v6, v7, :cond_43

    move v6, v4

    goto :goto_44

    :cond_43
    move v6, v8

    :goto_44
    const/high16 v7, 0x41200000    # 10.0f

    const/16 v9, 0x11

    if-eqz v1, :cond_76

    .line 492
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 493
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 494
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 495
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz v6, :cond_60

    const v1, -0x676763

    goto :goto_63

    :cond_60
    const v1, -0x91918d

    .line 496
    :goto_63
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 497
    invoke-static {v0, v1}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v7}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v8, v1, v8, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 498
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    :cond_76
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v11, 0x41a00000    # 20.0f

    .line 504
    invoke-static {v0, v11}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v13, -0x1

    if-eqz v6, :cond_94

    const v14, -0xe3e3e2

    goto :goto_95

    :cond_94
    move v14, v13

    .line 505
    :goto_95
    invoke-virtual {v10, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 506
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 507
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    move v10, v8

    .line 509
    :goto_9f
    array-length v14, v2

    const v16, -0xff8e1d

    const/4 v12, -0x2

    if-ge v10, v14, :cond_14e

    .line 511
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v15, 0x10

    .line 512
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 513
    invoke-static {v0, v11}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v11}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v14, v15, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 514
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 515
    aget-object v15, v2, v10

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41840000    # 16.5f

    .line 516
    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz v6, :cond_ce

    move v15, v13

    goto :goto_d1

    :cond_ce
    const v15, -0xe3e3e2

    .line 517
    :goto_d1
    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 518
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v15, v8, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v7, p3

    if-ne v10, v7, :cond_104

    .line 520
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 521
    const-string v12, "\u2713"

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41900000    # 18.0f

    .line 522
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 523
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v6, :cond_fc

    const v15, -0xf57b01

    goto :goto_fe

    :cond_fc
    move/from16 v15, v16

    .line 524
    :goto_fe
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 525
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_104
    const/high16 v9, 0x42500000    # 52.0f

    .line 527
    invoke-static {v0, v9}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 528
    new-instance v12, Laurabuyfix/OobeFlowView$7;

    move-object/from16 v15, p4

    invoke-direct {v12, v3, v15, v10}, Laurabuyfix/OobeFlowView$7;-><init>(Landroid/app/Dialog;Laurabuyfix/OobeFlowView$OnPick;I)V

    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v12, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    array-length v9, v2

    sub-int/2addr v9, v4

    if-ge v10, v9, :cond_146

    .line 536
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v6, :cond_132

    const v12, -0xc7c7c6

    goto :goto_135

    :cond_132
    const v12, -0x1a1a16

    .line 537
    :goto_135
    invoke-virtual {v9, v12}, Landroid/view/View;->setBackgroundColor(I)V

    .line 538
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 539
    invoke-static {v0, v11}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 540
    invoke-virtual {v1, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_146
    add-int/lit8 v10, v10, 0x1

    const/high16 v7, 0x41200000    # 10.0f

    const/16 v9, 0x11

    goto/16 :goto_9f

    .line 543
    :cond_14e
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 546
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 547
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 548
    invoke-static {v0, v11}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz v6, :cond_16c

    const v4, -0xe3e3e2

    goto :goto_16d

    :cond_16c
    move v4, v13

    .line 549
    :goto_16d
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 550
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 551
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 552
    const-string v4, "back"

    invoke-static {v4}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "\u8fd4\u56de"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_189

    const-string v4, "\u53d6\u6d88"

    goto :goto_19a

    :cond_189
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v4

    const-string v7, "en"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_198

    const-string v4, "Cancel"

    goto :goto_19a

    :cond_198
    const-string v4, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    :goto_19a
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41880000    # 17.0f

    .line 553
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 554
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v6, :cond_1ad

    const v15, -0xf57b01

    goto :goto_1af

    :cond_1ad
    move/from16 v15, v16

    .line 555
    :goto_1af
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x11

    .line 556
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 557
    new-instance v4, Laurabuyfix/OobeFlowView$8;

    invoke-direct {v4, v3}, Laurabuyfix/OobeFlowView$8;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 560
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42580000    # 54.0f

    invoke-static {v0, v7}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v4, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 562
    invoke-static {v0, v4}, Laurabuyfix/OobeFlowView;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 563
    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    invoke-virtual {v3, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 566
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1f6

    .line 568
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x50

    .line 569
    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 570
    invoke-virtual {v0, v13, v12}, Landroid/view/Window;->setLayout(II)V

    .line 573
    :cond_1f6
    :try_start_1f6
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v8, v8, v8, v8}, Landroid/view/View;->setPadding(IIII)V
    :try_end_1fd
    .catchall {:try_start_1f6 .. :try_end_1fd} :catchall_1fd

    .line 575
    :catchall_1fd
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    if-eqz v0, :cond_20b

    .line 577
    invoke-virtual {v0, v13, v12}, Landroid/view/Window;->setLayout(II)V

    const v1, 0x1030056

    .line 578
    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    :cond_20b
    const v0, -0xd0d09

    if-eqz v6, :cond_218

    if-eqz v6, :cond_214

    const/high16 v0, -0x1000000

    .line 581
    :cond_214
    :try_start_214
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    :try_end_217
    .catchall {:try_start_214 .. :try_end_217} :catchall_21b

    goto :goto_21b

    .line 583
    :cond_218
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :catchall_21b
    :goto_21b
    return-void
.end method

.method private addViewAtTop(Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/FrameLayout$LayoutParams;)V
    .registers 4

    .line 195
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static bigTitle(Landroid/content/Context;Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 5

    .line 390
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 391
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x42080000    # 34.0f

    .line 392
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 393
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_16

    const/4 p0, -0x1

    goto :goto_19

    :cond_16
    const p0, -0xe3e3e2

    .line 394
    :goto_19
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 395
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private buildComplete()Landroid/view/View;
    .registers 11

    .line 128
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->cleanBg()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 130
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 131
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 132
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41c00000    # 24.0f

    .line 133
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v6

    invoke-virtual {v1, v4, v5, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    const-string v5, "complete_title"

    invoke-static {v5}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x42080000    # 34.0f

    .line 136
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 137
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 138
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v6, 0x11

    .line 139
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 140
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 144
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 145
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v8, "complete_welcome"

    invoke-static {v8}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 148
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 149
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 151
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v5, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x41900000    # 18.0f

    .line 152
    invoke-virtual {p0, v9}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 153
    invoke-virtual {v4, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 156
    const-string v7, "brand"

    invoke-static {v7}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x42300000    # 44.0f

    .line 157
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 158
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 159
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->accent()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 161
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x40800000    # 4.0f

    .line 162
    invoke-virtual {p0, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 163
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v8, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 167
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v6

    float-to-int v2, v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 168
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 169
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 170
    invoke-direct {p0, v1, v0, v4}, Laurabuyfix/OobeFlowView;->addViewAtTop(Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/FrameLayout$LayoutParams;)V

    .line 172
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 173
    invoke-virtual {v0, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "start"

    invoke-static {v2}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Laurabuyfix/OobeFlowView$1;

    invoke-direct {v4, p0}, Laurabuyfix/OobeFlowView$1;-><init>(Laurabuyfix/OobeFlowView;)V

    invoke-static {v1, v2, v4}, Laurabuyfix/OobeFlowView;->pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;

    move-result-object v1

    .line 180
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x51

    invoke-direct {v2, v5, v8, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 181
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 182
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v3, 0x42500000    # 52.0f

    .line 183
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 184
    iget-object v1, v1, Laurabuyfix/OobeFlowView$ButtonViewHolder;->root:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v1, Laurabuyfix/OobeConfetti;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Laurabuyfix/OobeConfetti;-><init>(Landroid/content/Context;)V

    .line 187
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v2, Laurabuyfix/OobeFlowView$2;

    invoke-direct {v2, p0, v1}, Laurabuyfix/OobeFlowView$2;-><init>(Laurabuyfix/OobeFlowView;Laurabuyfix/OobeConfetti;)V

    invoke-virtual {v1, v2}, Laurabuyfix/OobeConfetti;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method

.method private buildPage(I)Landroid/view/View;
    .registers 4

    if-nez p1, :cond_8

    .line 118
    new-instance p1, Laurabuyfix/OobeWelcomePage;

    invoke-direct {p1, p0}, Laurabuyfix/OobeWelcomePage;-><init>(Laurabuyfix/OobeFlowView;)V

    return-object p1

    :cond_8
    const/4 v0, 0x1

    if-ne p1, v0, :cond_11

    .line 119
    new-instance p1, Laurabuyfix/OobePrepPage;

    invoke-direct {p1, p0}, Laurabuyfix/OobePrepPage;-><init>(Laurabuyfix/OobeFlowView;)V

    return-object p1

    :cond_11
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1b

    .line 120
    new-instance p1, Laurabuyfix/OobeAgreementsPage;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Laurabuyfix/OobeAgreementsPage;-><init>(Laurabuyfix/OobeFlowView;Z)V

    return-object p1

    :cond_1b
    const/4 v1, 0x5

    if-ne p1, v1, :cond_24

    .line 121
    new-instance p1, Laurabuyfix/OobeAgreementsPage;

    invoke-direct {p1, p0, v0}, Laurabuyfix/OobeAgreementsPage;-><init>(Laurabuyfix/OobeFlowView;Z)V

    return-object p1

    :cond_24
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2d

    .line 122
    new-instance p1, Laurabuyfix/OobeFeaturesPage;

    invoke-direct {p1, p0}, Laurabuyfix/OobeFeaturesPage;-><init>(Laurabuyfix/OobeFlowView;)V

    return-object p1

    :cond_2d
    const/4 v0, 0x4

    if-ne p1, v0, :cond_35

    .line 123
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->buildComplete()Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 124
    :cond_35
    new-instance p1, Laurabuyfix/OobeWelcomePage;

    invoke-direct {p1, p0}, Laurabuyfix/OobeWelcomePage;-><init>(Laurabuyfix/OobeFlowView;)V

    return-object p1
.end method

.method private complete(Ljava/lang/Object;)V
    .registers 2

    .line 590
    invoke-static {p1}, Laurabuyfix/OobeKit;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 721
    invoke-static {p0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    .line 290
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_12

    .line 291
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 292
    :cond_b
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isAnimScaleZero()Z
    .registers 4

    const/4 v0, 0x0

    .line 283
    :try_start_1
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v1

    .line 284
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "animator_duration_scale"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_17

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_17

    const/4 v0, 0x1

    :catchall_17
    :cond_17
    return v0
.end method

.method public static pillButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Laurabuyfix/OobeFlowView$ButtonViewHolder;
    .registers 7

    .line 307
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 308
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41880000    # 17.0f

    .line 309
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 310
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 311
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, -0x1

    .line 312
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41d80000    # 27.0f

    .line 314
    invoke-static {p0, v1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v1, -0xff8e1d

    .line 315
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 316
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x42580000    # 54.0f

    .line 317
    invoke-static {p0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x41c00000    # 24.0f

    .line 318
    invoke-static {p0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {p0, v2}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v3, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 319
    new-instance p0, Laurabuyfix/OobeFlowView$MotionTouchScale;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Laurabuyfix/OobeFlowView$MotionTouchScale;-><init>(Laurabuyfix/OobeFlowView$1;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    if-eqz p2, :cond_61

    .line 320
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    :cond_61
    new-instance p0, Laurabuyfix/OobeFlowView$ButtonViewHolder;

    invoke-direct {p0, v0}, Laurabuyfix/OobeFlowView$ButtonViewHolder;-><init>(Landroid/widget/TextView;)V

    return-object p0
.end method

.method private rebuildImmediate()V
    .registers 3

    .line 102
    :try_start_0
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->rebuildImmediateReal()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_c

    :catchall_4
    move-exception v0

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Laurabuyfix/OobeCrashShield;->recordOnly(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_c
    return-void
.end method

.method private rebuildImmediateReal()V
    .registers 4

    .line 105
    iget-object v0, p0, Laurabuyfix/OobeFlowView;->mCurrentPage:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 106
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->removeView(Landroid/view/View;)V

    .line 108
    :cond_7
    sget v0, Laurabuyfix/OobeKit;->step:I

    iput v0, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    .line 109
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/OobeFlowView;->mBuiltLang:Ljava/lang/String;

    .line 110
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    iput-boolean v0, p0, Laurabuyfix/OobeFlowView;->mBuiltDark:Z

    .line 111
    iget v0, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    invoke-direct {p0, v0}, Laurabuyfix/OobeFlowView;->buildPage(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Laurabuyfix/OobeFlowView;->mCurrentPage:Landroid/view/View;

    .line 112
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Laurabuyfix/OobeFlowView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applyBg()V

    .line 114
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    return-void
.end method

.method private registerBackCallback()V
    .registers 9

    .line 640
    const-string v0, "registerOnBackInvokedCallback"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_d3

    iget-object v1, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    if-eqz v1, :cond_e

    goto/16 :goto_d3

    :cond_e
    const/4 v1, 0x0

    .line 642
    :try_start_f
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/OobeFlowView;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_1d

    .line 643
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v2

    :cond_1d
    if-nez v2, :cond_20

    return-void

    .line 645
    :cond_20
    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 646
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getOnBackInvokedDispatcher"

    invoke-virtual {v3, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 647
    const-string v3, "android.window.OnBackInvokedCallback"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 648
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    .line 649
    new-instance v5, Laurabuyfix/OobeFlowView$11;

    invoke-direct {v5, p0, v4}, Laurabuyfix/OobeFlowView$11;-><init>(Laurabuyfix/OobeFlowView;F)V

    .line 677
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4a
    .catchall {:try_start_f .. :try_end_4a} :catchall_cf

    const/16 v6, 0x22

    if-lt v4, v6, :cond_76

    .line 679
    :try_start_4e
    const-string v4, "android.window.OnBackAnimationCallback"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 680
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v7

    invoke-static {v6, v7, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    .line 681
    iput-object v4, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;
    :try_end_64
    .catchall {:try_start_4e .. :try_end_64} :catchall_65

    goto :goto_86

    .line 683
    :catchall_65
    :try_start_65
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v4, v6, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    .line 684
    iput-object v3, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;

    goto :goto_86

    .line 687
    :cond_76
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v4, v6, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    .line 688
    iput-object v3, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;
    :try_end_86
    .catchall {:try_start_65 .. :try_end_86} :catchall_cf

    :goto_86
    const v4, 0x1e8480

    .line 692
    :try_start_89
    const-string v5, "android.window.OnBackInvokedDispatcher"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 693
    const-string v6, "PRIORITY_OVERLAY"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 694
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v3}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 695
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b0
    .catchall {:try_start_89 .. :try_end_b0} :catchall_b1

    goto :goto_cc

    .line 697
    :catchall_b1
    :try_start_b1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    :goto_cc
    iput-object v2, p0, Laurabuyfix/OobeFlowView;->mBackDisp:Ljava/lang/Object;
    :try_end_ce
    .catchall {:try_start_b1 .. :try_end_ce} :catchall_cf

    goto :goto_d3

    .line 701
    :catchall_cf
    iput-object v1, p0, Laurabuyfix/OobeFlowView;->mBackDisp:Ljava/lang/Object;

    .line 702
    iput-object v1, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    :cond_d3
    :goto_d3
    return-void
.end method

.method public static stylePill(Landroid/widget/TextView;ZZ)V
    .registers 6

    .line 325
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 326
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41d80000    # 27.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_28

    if-eqz p2, :cond_1d

    const p1, -0xf57b01

    goto :goto_20

    :cond_1d
    const p1, -0xff8e1d

    .line 328
    :goto_20
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, -0x1

    .line 329
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3a

    :cond_28
    if-eqz p2, :cond_2e

    const p1, -0xd3d3d2

    goto :goto_31

    :cond_2e
    const p1, -0x1a1a16

    .line 331
    :goto_31
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const p1, -0x71716d

    .line 332
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 334
    :goto_3a
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private unregisterBackCallback()V
    .registers 4

    .line 707
    iget-object v0, p0, Laurabuyfix/OobeFlowView;->mBackDisp:Ljava/lang/Object;

    if-eqz v0, :cond_27

    iget-object v1, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    if-eqz v1, :cond_27

    iget-object v1, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;

    if-eqz v1, :cond_27

    .line 709
    :try_start_c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "unregisterOnBackInvokedCallback"

    iget-object v2, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/OobeFlowView;->mBackDisp:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_27

    :catchall_27
    :cond_27
    const/4 v0, 0x0

    .line 712
    iput-object v0, p0, Laurabuyfix/OobeFlowView;->mBackDisp:Ljava/lang/Object;

    .line 713
    iput-object v0, p0, Laurabuyfix/OobeFlowView;->mBackProxy:Ljava/lang/Object;

    .line 714
    iput-object v0, p0, Laurabuyfix/OobeFlowView;->mBackCbCls:Ljava/lang/Class;

    const/4 v0, 0x0

    .line 715
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->setTranslationX(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 716
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->setScaleX(F)V

    .line 717
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->setScaleY(F)V

    .line 718
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->setAlpha(F)V

    return-void
.end method


# virtual methods
.method public accent()I
    .registers 2

    .line 78
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xf57b01

    goto :goto_d

    :cond_a
    const v0, -0xff8e1d

    :goto_d
    return v0
.end method

.method public animateIn(Landroid/view/View;JF)V
    .registers 8

    .line 472
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-nez v0, :cond_4f

    invoke-static {}, Laurabuyfix/OobeFlowView;->isAnimScaleZero()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_4f

    .line 475
    :cond_10
    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result v0

    if-eqz v0, :cond_18

    move p4, v2

    goto :goto_1d

    :cond_18
    invoke-virtual {p0, p4}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p4

    int-to-float p4, p4

    .line 476
    :goto_1d
    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 477
    invoke-virtual {p1, p4}, Landroid/view/View;->setTranslationY(F)V

    .line 478
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result p4

    if-eqz p4, :cond_38

    const-wide/16 v0, 0x78

    goto :goto_3a

    :cond_38
    const-wide/16 v0, 0x1a4

    :goto_3a
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 479
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 473
    :cond_4f
    :goto_4f
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public applyBg()V
    .registers 3

    .line 82
    iget v0, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_13

    if-eqz v0, :cond_13

    const/4 v1, 0x3

    if-eq v0, v1, :cond_13

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    goto :goto_13

    :cond_e
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->pageBg()I

    move-result v0

    goto :goto_17

    :cond_13
    :goto_13
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->cleanBg()I

    move-result v0

    :goto_17
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->setBackgroundColor(I)V

    .line 83
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    return-void
.end method

.method public applySystemBars()V
    .registers 6

    .line 595
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/OobeFlowView;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_e

    .line 596
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    :cond_e
    if-nez v0, :cond_11

    return-void

    .line 598
    :cond_11
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    .line 599
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 600
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_41

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v2

    if-eqz v2, :cond_41

    .line 602
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v2

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v3

    const/16 v4, 0x18

    if-eqz v3, :cond_32

    goto :goto_33

    :cond_32
    move v1, v4

    :goto_33
    invoke-interface {v2, v1, v4}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 603
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->show(I)V
    :try_end_41
    .catchall {:try_start_0 .. :try_end_41} :catchall_41

    :catchall_41
    :cond_41
    return-void
.end method

.method public back()V
    .registers 5

    .line 265
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OobeFlowView.back() step="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Laurabuyfix/OobeKit;->step:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 266
    sget v0, Laurabuyfix/OobeKit;->step:I

    const/4 v1, 0x5

    const/4 v3, 0x2

    if-ne v0, v1, :cond_22

    .line 267
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->go(I)V

    goto :goto_50

    :cond_22
    if-ne v0, v3, :cond_28

    .line 268
    invoke-virtual {p0, v2}, Laurabuyfix/OobeFlowView;->go(I)V

    goto :goto_50

    :cond_28
    if-ne v0, v2, :cond_2f

    const/4 v0, 0x0

    .line 269
    invoke-virtual {p0, v0}, Laurabuyfix/OobeFlowView;->go(I)V

    goto :goto_50

    :cond_2f
    const/4 v1, 0x3

    if-ne v0, v1, :cond_36

    .line 270
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->go(I)V

    goto :goto_50

    :cond_36
    const/4 v2, 0x4

    if-ne v0, v2, :cond_3d

    .line 271
    invoke-virtual {p0, v1}, Laurabuyfix/OobeFlowView;->go(I)V

    goto :goto_50

    .line 273
    :cond_3d
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/OobeFlowView;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_4b

    .line 274
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    :cond_4b
    if-eqz v0, :cond_50

    .line 276
    :try_start_4d
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_50

    :catchall_50
    :cond_50
    :goto_50
    return-void
.end method

.method public bind(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 63
    iput-object p1, p0, Laurabuyfix/OobeFlowView;->mModel:Ljava/lang/Object;

    .line 64
    iput-object p2, p0, Laurabuyfix/OobeFlowView;->mOnFinished:Ljava/lang/Object;

    .line 65
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->syncThemeAndStep()V

    return-void
.end method

.method public cardBg()I
    .registers 2

    .line 75
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xe3e3e2

    goto :goto_b

    :cond_a
    const/4 v0, -0x1

    :goto_b
    return v0
.end method

.method public cleanBg()I
    .registers 2

    .line 74
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_9

    const/high16 v0, -0x1000000

    goto :goto_a

    :cond_9
    const/4 v0, -0x1

    :goto_a
    return v0
.end method

.method public dark()Z
    .registers 3

    .line 69
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public dividerColor()I
    .registers 2

    .line 79
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xc7c7c6

    goto :goto_d

    :cond_a
    const v0, -0x2e2e2a

    :goto_d
    return v0
.end method

.method public dp(F)I
    .registers 3

    .line 297
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method public go(I)V
    .registers 13

    .line 199
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OobeFlowView.go step "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Laurabuyfix/OobeKit;->step:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 200
    sget v0, Laurabuyfix/OobeKit;->step:I

    if-ne v0, p1, :cond_25

    return-void

    .line 202
    :cond_25
    sput p1, Laurabuyfix/OobeKit;->step:I

    .line 203
    iget-object v1, p0, Laurabuyfix/OobeFlowView;->mCurrentPage:Landroid/view/View;

    .line 204
    iput p1, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    .line 205
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Laurabuyfix/OobeFlowView;->mBuiltLang:Ljava/lang/String;

    .line 206
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v3

    iput-boolean v3, p0, Laurabuyfix/OobeFlowView;->mBuiltDark:Z

    .line 207
    invoke-direct {p0, p1}, Laurabuyfix/OobeFlowView;->buildPage(I)Landroid/view/View;

    move-result-object v3

    .line 208
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Laurabuyfix/OobeFlowView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    iput-object v3, p0, Laurabuyfix/OobeFlowView;->mCurrentPage:Landroid/view/View;

    .line 210
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applyBg()V

    .line 212
    invoke-static {p1}, Laurabuyfix/OobeKit;->rankOf(I)I

    move-result p1

    invoke-static {v0}, Laurabuyfix/OobeKit;->rankOf(I)I

    move-result v0

    if-le p1, v0, :cond_54

    const/4 v2, 0x1

    .line 213
    :cond_54
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getWidth()I

    move-result p1

    if-lez p1, :cond_5f

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getWidth()I

    move-result p1

    goto :goto_69

    :cond_5f
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_69
    int-to-float p1, p1

    .line 215
    invoke-static {}, Laurabuyfix/MotionFx;->isOff()Z

    move-result v0

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v0, :cond_153

    invoke-static {}, Laurabuyfix/OobeFlowView;->isAnimScaleZero()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto/16 :goto_153

    .line 223
    :cond_7b
    invoke-static {}, Laurabuyfix/MotionFx;->isLite()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_b5

    .line 224
    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 225
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x78

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz v1, :cond_b4

    .line 227
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Laurabuyfix/OobeFlowView$3;

    invoke-direct {v0, p0, v1}, Laurabuyfix/OobeFlowView$3;-><init>(Laurabuyfix/OobeFlowView;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_b4
    return-void

    :cond_b5
    if-eqz v2, :cond_ba

    const-wide/16 v7, 0x1cc

    goto :goto_bc

    :cond_ba
    const-wide/16 v7, 0x17c

    :goto_bc
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v9, p1, v0

    .line 237
    invoke-virtual {v3, v9}, Landroid/view/View;->setPivotX(F)V

    .line 238
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v0

    invoke-virtual {v3, v10}, Landroid/view/View;->setPivotY(F)V

    if-eqz v1, :cond_e1

    .line 240
    invoke-virtual {v1, v9}, Landroid/view/View;->setPivotX(F)V

    .line 241
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v0

    invoke-virtual {v1, v9}, Landroid/view/View;->setPivotY(F)V

    .line 242
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 245
    :cond_e1
    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    const/high16 v0, 0x40e00000    # 7.0f

    if-eqz v2, :cond_eb

    div-float v0, p1, v0

    goto :goto_ee

    :cond_eb
    neg-float v9, p1

    div-float v0, v9, v0

    .line 246
    :goto_ee
    invoke-virtual {v3, v0}, Landroid/view/View;->setTranslationX(F)V

    const v0, 0x3f7c28f6    # 0.985f

    .line 247
    invoke-virtual {v3, v0}, Landroid/view/View;->setScaleX(F)V

    .line 248
    invoke-virtual {v3, v0}, Landroid/view/View;->setScaleY(F)V

    .line 249
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 250
    invoke-virtual {v0, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v3, Laurabuyfix/OobeFlowView;->EASE_EMPH:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz v1, :cond_152

    .line 252
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v4, 0x40400000    # 3.0f

    if-eqz v2, :cond_12e

    neg-float p1, p1

    :cond_12e
    div-float/2addr p1, v4

    .line 253
    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f79999a    # 0.975f

    .line 254
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 255
    invoke-virtual {p1, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Laurabuyfix/OobeFlowView$4;

    invoke-direct {v0, p0, v1}, Laurabuyfix/OobeFlowView$4;-><init>(Laurabuyfix/OobeFlowView;Landroid/view/View;)V

    .line 256
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 260
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_152
    return-void

    :cond_153
    :goto_153
    if-eqz v1, :cond_158

    .line 216
    invoke-virtual {p0, v1}, Laurabuyfix/OobeFlowView;->removeView(Landroid/view/View;)V

    .line 217
    :cond_158
    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    .line 218
    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 219
    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    .line 220
    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method public groupCard()Landroid/widget/LinearLayout;
    .registers 5

    .line 400
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 401
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 402
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 403
    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 404
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->cardBg()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 405
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 407
    new-instance v1, Laurabuyfix/OobeFlowView$6;

    invoke-direct {v1, p0}, Laurabuyfix/OobeFlowView$6;-><init>(Laurabuyfix/OobeFlowView;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 5

    .line 611
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 612
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "flow onAttachedToWindow"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    :try_start_d
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/OobeCrashShield;->onEnter(Landroid/content/Context;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_14

    .line 613
    :catchall_14
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    .line 615
    :try_start_17
    iget-object v0, p0, Laurabuyfix/OobeFlowView;->mHandler:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/OobeFlowView$9;

    invoke-direct {v1, p0}, Laurabuyfix/OobeFlowView$9;-><init>(Laurabuyfix/OobeFlowView;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 616
    iget-object v0, p0, Laurabuyfix/OobeFlowView;->mHandler:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/OobeFlowView$10;

    invoke-direct {v1, p0}, Laurabuyfix/OobeFlowView$10;-><init>(Laurabuyfix/OobeFlowView;)V

    const-wide/16 v2, 0x28a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_2f

    .line 618
    :catchall_2f
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->registerBackCallback()V

    .line 619
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->syncThemeAndStep()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .line 623
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "flow onDetachedFromWindow"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 624
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->unregisterBackCallback()V

    .line 625
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 5

    .line 629
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    .line 630
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "flow onWindowFocusChanged hasFocus="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    if-eqz p1, :cond_1e

    .line 631
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    :cond_1e
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 5

    .line 634
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 635
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "flow onWindowVisibilityChanged visibility="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public pageBg()I
    .registers 2

    .line 73
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_9

    const/high16 v0, -0x1000000

    goto :goto_c

    :cond_9
    const v0, -0xd0d09

    :goto_c
    return v0
.end method

.method public refreshCurrentPage()V
    .registers 1

    .line 99
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->rebuildImmediate()V

    return-void
.end method

.method public settingRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;Z)Landroid/view/View;
    .registers 15

    .line 416
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 417
    invoke-virtual {p0, v1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    .line 418
    invoke-virtual {p0, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    invoke-virtual {p0, v2}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 419
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 420
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 421
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 422
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41840000    # 16.5f

    .line 423
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 424
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 425
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 p1, -0x2

    if-eqz p2, :cond_75

    .line 426
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_75

    .line 427
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 428
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41500000    # 13.0f

    .line 429
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 430
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 431
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 432
    invoke-virtual {p0, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    iput v5, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 433
    invoke-virtual {v2, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    :cond_75
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/16 v5, 0x10

    invoke-direct {p2, v4, p1, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {p2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 438
    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 439
    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p3, :cond_bc

    .line 440
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_bc

    .line 441
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 442
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41680000    # 14.5f

    .line 443
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 444
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x43520000    # 210.0f

    .line 445
    invoke-virtual {p0, v7}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 446
    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_bc
    if-eqz p4, :cond_db

    .line 449
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 450
    const-string v7, " \u203a"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41a00000    # 20.0f

    .line 451
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 452
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textSecondary()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    :cond_db
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800015

    invoke-direct {v5, p1, p1, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 456
    invoke-virtual {v0, p2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_f1

    .line 457
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_f1

    const/high16 p1, 0x42a00000    # 80.0f

    goto :goto_f3

    :cond_f1
    const/high16 p1, 0x41f00000    # 30.0f

    :goto_f3
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p1

    invoke-virtual {v2, v6, v6, p1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz p4, :cond_101

    if-eqz p5, :cond_101

    .line 459
    invoke-virtual {v0, p5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_101
    if-eqz p6, :cond_11f

    .line 462
    new-instance p1, Landroid/view/View;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 463
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dividerColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 464
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x50

    invoke-direct {p2, v4, v3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 465
    iput v1, p2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 466
    invoke-virtual {v0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11f
    return-object v0
.end method

.method public syncThemeAndStep()V
    .registers 3

    .line 87
    :try_start_0
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->syncThemeAndStepReal()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_c

    :catchall_4
    move-exception v0

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Laurabuyfix/OobeCrashShield;->recordOnly(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_c
    return-void
.end method

.method public syncThemeAndStepReal()V
    .registers 5

    .line 90
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    .line 91
    invoke-static {}, Laurabuyfix/OobeStrings;->lang()Ljava/lang/String;

    move-result-object v1

    .line 92
    iget-object v2, p0, Laurabuyfix/OobeFlowView;->mCurrentPage:Landroid/view/View;

    if-eqz v2, :cond_1e

    iget v2, p0, Laurabuyfix/OobeFlowView;->mBuiltStep:I

    sget v3, Laurabuyfix/OobeKit;->step:I

    if-ne v2, v3, :cond_1e

    iget-boolean v2, p0, Laurabuyfix/OobeFlowView;->mBuiltDark:Z

    if-ne v2, v0, :cond_1e

    iget-object v0, p0, Laurabuyfix/OobeFlowView;->mBuiltLang:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 93
    :cond_1e
    invoke-direct {p0}, Laurabuyfix/OobeFlowView;->rebuildImmediate()V

    .line 95
    :cond_21
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    return-void
.end method

.method public textPrimary()I
    .registers 2

    .line 76
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, -0x1

    goto :goto_b

    :cond_8
    const v0, -0xe3e3e2

    :goto_b
    return v0
.end method

.method public textSecondary()I
    .registers 2

    .line 77
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->dark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0x676763

    goto :goto_d

    :cond_a
    const v0, -0x91918d

    :goto_d
    return v0
.end method

.method public topBar(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;
    .registers 10

    .line 353
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 354
    invoke-virtual {p0, v1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v2

    const/high16 v3, 0x42300000    # 44.0f

    invoke-virtual {p0, v3}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {p0, v4}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    const/high16 v1, 0x41880000    # 17.0f

    const/4 v2, -0x2

    if-eqz p2, :cond_9a

    .line 356
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 357
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 358
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 359
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 360
    const-string v5, "\u2039"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41f00000    # 30.0f

    .line 361
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 362
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->accent()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 363
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 365
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 367
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->accent()I

    move-result p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 368
    invoke-virtual {p0, p1}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result p1

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Laurabuyfix/OobeFlowView;->dp(F)I

    move-result v5

    invoke-virtual {v4, p1, v3, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 369
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 370
    const-string p1, "back"

    invoke-static {p1}, Laurabuyfix/OobeStrings;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 371
    new-instance p1, Laurabuyfix/OobeFlowView$5;

    invoke-direct {p1, p0}, Laurabuyfix/OobeFlowView$5;-><init>(Laurabuyfix/OobeFlowView;)V

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800013

    invoke-direct {p1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 375
    invoke-virtual {v0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9a
    if-eqz p3, :cond_c4

    .line 378
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 379
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 380
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 381
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 382
    invoke-virtual {p0}, Laurabuyfix/OobeFlowView;->textPrimary()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p2, 0x11

    .line 383
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 384
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p3, v2, v2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p1, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c4
    return-object v0
.end method
