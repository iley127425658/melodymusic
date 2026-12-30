.class public final Laurabuyfix/AmbientSheet;
.super Ljava/lang/Object;
.source "AmbientSheet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AmbientSheet$MaxHScrollView;,
        Laurabuyfix/AmbientSheet$OnVal;,
        Laurabuyfix/AmbientSheet$SliderHolder;,
        Laurabuyfix/AmbientSheet$CleanSlider;
    }
.end annotation


# static fields
.field private static sAltIcons:[Ljava/lang/Object; = null

.field private static sAmbientIcon:Ljava/lang/Object; = null

.field private static sAmbientIconTried:Z = false

.field private static sIconConvMethod:Ljava/lang/reflect/Method;

.field private static volatile sMf0:Ljava/lang/reflect/Method;

.field private static sRowMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Z
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/AmbientSheet;->isNight(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;F)F
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AmbientSheet;->dpF(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 30
    invoke-static {}, Laurabuyfix/AmbientSheet;->ambientRowSummary()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/AmbientSheet;->makeClickCallback(Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 30
    invoke-static/range {p0 .. p14}, Laurabuyfix/AmbientSheet;->invokeRowSafe(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/Runnable;)V
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;F)I
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/AmbientSheet;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static addSliderRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;FLaurabuyfix/AmbientSheet$OnVal;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Laurabuyfix/AmbientSheet$SliderHolder;",
            ">;",
            "Ljava/lang/String;",
            "F",
            "Laurabuyfix/AmbientSheet$OnVal;",
            ")V"
        }
    .end annotation

    .line 636
    new-instance v0, Laurabuyfix/AmbientSheet$SliderHolder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Laurabuyfix/AmbientSheet$SliderHolder;-><init>(Laurabuyfix/AmbientSheet$1;)V

    .line 637
    iput-object p3, v0, Laurabuyfix/AmbientSheet$SliderHolder;->label:Ljava/lang/String;

    .line 638
    iput-object p5, v0, Laurabuyfix/AmbientSheet$SliderHolder;->setter:Laurabuyfix/AmbientSheet$OnVal;

    .line 639
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 640
    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 641
    invoke-static {p0, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p5, v4, v1, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 643
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 644
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 645
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 646
    invoke-static {p0}, Laurabuyfix/AmbientSheet;->isNight(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, -0xd131a

    goto :goto_0

    :cond_0
    const v3, -0xd5dadd

    :goto_0
    const/high16 v5, 0x41680000    # 14.5f

    invoke-static {p0, p3, v5, v3, v4}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 647
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, p4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "%"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Laurabuyfix/AmbientSheet;->isNight(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_1

    const v5, -0x505a60

    goto :goto_1

    :cond_1
    const v5, -0x858e95

    :goto_1
    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {p0, v3, v6, v5, v4}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 648
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 650
    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 652
    new-instance p3, Laurabuyfix/AmbientSheet$CleanSlider;

    invoke-direct {p3, p0, p4}, Laurabuyfix/AmbientSheet$CleanSlider;-><init>(Landroid/content/Context;F)V

    .line 653
    new-instance p4, Laurabuyfix/AmbientSheet$14;

    invoke-direct {p4, v0}, Laurabuyfix/AmbientSheet$14;-><init>(Laurabuyfix/AmbientSheet$SliderHolder;)V

    invoke-virtual {p3, p4}, Laurabuyfix/AmbientSheet$CleanSlider;->setListener(Laurabuyfix/AmbientSheet$OnVal;)V

    .line 659
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42080000    # 34.0f

    invoke-static {p0, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v5, -0x1

    invoke-direct {p4, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 660
    invoke-static {p0, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p4, v4, p0, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 661
    invoke-virtual {p5, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    iput-object v3, v0, Laurabuyfix/AmbientSheet$SliderHolder;->valTv:Landroid/widget/TextView;

    .line 665
    iput-object p3, v0, Laurabuyfix/AmbientSheet$SliderHolder;->bar:Laurabuyfix/AmbientSheet$CleanSlider;

    .line 666
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static ambientRowSummary()Ljava/lang/String;
    .locals 3

    .line 203
    const-string v0, "\u5df2\u5f00\u542f \u00b7 \u4e3b\u97f3\u91cf "

    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v0

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 207
    :catchall_0
    :cond_0
    const-string v0, "\u73af\u5883\u58f0\u4e0e\u80cc\u666f\u97f3"

    return-object v0
.end method

.method private static buildAndShow(Ljava/lang/Runnable;)V
    .locals 37

    move-object/from16 v0, p0

    .line 352
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v12

    if-nez v12, :cond_0

    return-void

    .line 354
    :cond_0
    invoke-static {v12}, Laurabuyfix/AmbientSheet;->isNight(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v2, -0xdadcdc

    goto :goto_0

    :cond_1
    const v2, -0xc1721

    :goto_0
    if-eqz v1, :cond_2

    const v3, -0xd0d3d3

    goto :goto_1

    :cond_2
    const v3, -0x131e29

    :goto_1
    move v7, v3

    if-eqz v1, :cond_3

    const v3, -0xd131a

    goto :goto_2

    :cond_3
    const v3, -0xdbe0e2

    :goto_2
    move v8, v3

    if-eqz v1, :cond_4

    const v3, -0x505a60

    goto :goto_3

    :cond_4
    const v3, -0x858e95

    :goto_3
    move v9, v3

    if-eqz v1, :cond_5

    const v3, -0xc7caca

    goto :goto_4

    :cond_5
    const v3, -0x1b252f

    :goto_4
    const v4, -0x171f28

    if-eqz v1, :cond_6

    move v10, v4

    goto :goto_5

    :cond_6
    const v5, -0xc4cbd0

    move v10, v5

    :goto_5
    if-eqz v1, :cond_7

    const v5, -0xd9dcdc

    move v13, v5

    goto :goto_6

    :cond_7
    const/4 v13, -0x1

    :goto_6
    if-eqz v1, :cond_8

    const v5, -0xccd0cf

    goto :goto_7

    :cond_8
    const v5, -0x17212b

    :goto_7
    move v11, v5

    if-eqz v1, :cond_9

    const v5, -0x1d252e

    goto :goto_8

    :cond_9
    const v5, -0xccd2d6

    :goto_8
    move v14, v5

    if-eqz v1, :cond_a

    move/from16 v16, v4

    goto :goto_9

    :cond_a
    const/16 v16, -0x1

    :goto_9
    if-eqz v1, :cond_b

    const v4, -0x616d77

    goto :goto_a

    :cond_b
    const v4, -0xa4adb4

    :goto_a
    move v6, v4

    if-eqz v1, :cond_c

    const v4, -0xbabfbd

    goto :goto_b

    :cond_c
    const v4, -0x2c3741

    :goto_b
    move v5, v4

    if-eqz v1, :cond_d

    const v4, -0x1f5788

    goto :goto_c

    :cond_d
    const v4, -0x65a5d4

    .line 369
    :goto_c
    new-instance v15, Landroid/app/Dialog;

    const v0, 0x103000b

    invoke-direct {v15, v12, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x1

    .line 370
    invoke-virtual {v15, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 371
    invoke-virtual {v15, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 372
    invoke-virtual {v15, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 374
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move/from16 v18, v13

    const/4 v13, 0x1

    .line 375
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 377
    invoke-virtual {v13, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41e00000    # 28.0f

    .line 378
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    move/from16 v19, v10

    const/16 v10, 0x8

    move/from16 v20, v7

    .line 379
    new-array v7, v10, [F

    const/4 v10, 0x0

    aput v2, v7, v10

    const/16 v17, 0x1

    aput v2, v7, v17

    const/4 v10, 0x2

    aput v2, v7, v10

    const/16 v22, 0x3

    aput v2, v7, v22

    const/4 v2, 0x0

    const/4 v10, 0x4

    aput v2, v7, v10

    const/16 v24, 0x5

    aput v2, v7, v24

    const/16 v24, 0x6

    aput v2, v7, v24

    const/16 v24, 0x7

    aput v2, v7, v24

    invoke-virtual {v13, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 380
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 381
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v12, v13}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v13, 0x41800000    # 16.0f

    move/from16 v25, v11

    invoke-static {v12, v13}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v0, v7, v10, v2, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 384
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 385
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 386
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v1, :cond_e

    const v1, -0xb5bab9

    goto :goto_d

    :cond_e
    const v1, -0x2d3842

    :goto_d
    const/high16 v10, 0x40000000    # 2.0f

    .line 387
    invoke-static {v12, v10}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v1, v11}, Laurabuyfix/AmbientSheet;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 388
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-static {v12, v11}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v13, 0x40800000    # 4.0f

    invoke-static {v12, v13}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v1, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v7, -0x1

    invoke-direct {v1, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x40000000    # 2.0f

    .line 390
    invoke-static {v12, v7}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v12, v7}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v13

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v10, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 391
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 395
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 396
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 397
    const-string v2, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v10, 0x1

    invoke-static {v12, v2, v7, v8, v10}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 398
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v7, v13, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    const-string v2, "\u2715"

    const/high16 v7, 0x41980000    # 19.0f

    invoke-static {v12, v2, v7, v9, v13}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v7, 0x11

    .line 400
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 401
    invoke-static {v12, v7}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v12, v7}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v11

    move/from16 v28, v14

    invoke-static {v12, v7}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v2, v10, v11, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 402
    new-instance v7, Laurabuyfix/AmbientSheet$3;

    invoke-direct {v7, v15}, Laurabuyfix/AmbientSheet$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 405
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-static {v12, v10}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v12, v10}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v7, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 408
    const-string v1, ""

    const/high16 v2, 0x41500000    # 13.0f

    const/4 v7, 0x0

    invoke-static {v12, v1, v2, v9, v7}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/high16 v1, 0x40800000    # 4.0f

    .line 409
    invoke-static {v12, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v12, v11}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v10, v7, v1, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 410
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    const-string v1, "\u97f3\u9891\u901a\u9053\u88ab\u5176\u4ed6\u8f93\u51fa\u5360\u7528\uff08\u5982 USB DAC \u72ec\u5360\u8f93\u51fa\uff09\uff0c\u73af\u5883\u58f0\u6682\u65f6\u65e0\u6cd5\u64ad\u653e"

    const/high16 v2, 0x41480000    # 12.5f

    invoke-static {v12, v1, v2, v4, v7}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    const/high16 v1, 0x41000000    # 8.0f

    .line 413
    invoke-static {v12, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v13, v7, v7, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v1, 0x8

    .line 414
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 415
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 419
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 420
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42480000    # 50.0f

    .line 421
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 422
    const-string v2, "\u5f00\u542f\u4f34\u542c\u6c1b\u56f4\u58f0"

    const/high16 v7, 0x41700000    # 15.0f

    const/4 v4, 0x0

    invoke-static {v12, v2, v7, v8, v4}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 423
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v14, v4, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    new-instance v7, Landroid/widget/Switch;

    invoke-direct {v7, v12}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-static {}, Laurabuyfix/AmbientSynth;->isEnabled()Z

    move-result v2

    invoke-virtual {v7, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 426
    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 427
    new-instance v2, Landroid/content/res/ColorStateList;

    const v4, 0x10100a0

    filled-new-array {v4}, [I

    move-result-object v4

    const/4 v11, 0x0

    new-array v14, v11, [I

    filled-new-array {v4, v14}, [[I

    move-result-object v4

    filled-new-array {v6, v5}, [I

    move-result-object v11

    invoke-direct {v2, v4, v11}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v7, v2}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 430
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 434
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 435
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v3, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 439
    new-instance v11, Laurabuyfix/AmbientSheet$MaxHScrollView;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const v2, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-direct {v11, v12, v1}, Laurabuyfix/AmbientSheet$MaxHScrollView;-><init>(Landroid/content/Context;I)V

    .line 440
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 441
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 442
    invoke-static {v12, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v1, 0x0

    invoke-virtual {v14, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 443
    invoke-virtual {v11, v14}, Laurabuyfix/AmbientSheet$MaxHScrollView;->addView(Landroid/view/View;)V

    .line 445
    new-instance v29, Ljava/util/ArrayList;

    invoke-direct/range {v29 .. v29}, Ljava/util/ArrayList;-><init>()V

    .line 446
    const-string v4, "\u4e3b\u97f3\u91cf"

    invoke-static {}, Laurabuyfix/AmbientSynth;->masterVolume()F

    move-result v30

    new-instance v31, Laurabuyfix/AmbientSheet$4;

    invoke-direct/range {v31 .. v31}, Laurabuyfix/AmbientSheet$4;-><init>()V

    move-object v1, v12

    move-object v2, v14

    move-object/from16 v3, v29

    move-object/from16 v32, v13

    move v13, v5

    move/from16 v5, v30

    move-object/from16 v30, v10

    move v10, v6

    move-object/from16 v6, v31

    invoke-static/range {v1 .. v6}, Laurabuyfix/AmbientSheet;->addSliderRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;FLaurabuyfix/AmbientSheet$OnVal;)V

    .line 449
    const-string v1, "\u9ed1\u80f6\u5e95\u566a"

    const-string v2, "\u7ec6\u96e8\u58f0"

    const-string v3, "\u58c1\u7089\u706b\u7130"

    const-string v4, "\u6d77\u6d6a\u58f0"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v31

    .line 450
    invoke-static {}, Laurabuyfix/AmbientSynth;->vinylLevel()F

    move-result v1

    invoke-static {}, Laurabuyfix/AmbientSynth;->rainLevel()F

    move-result v2

    invoke-static {}, Laurabuyfix/AmbientSynth;->fireLevel()F

    move-result v3

    invoke-static {}, Laurabuyfix/AmbientSynth;->oceanLevel()F

    move-result v4

    const/4 v5, 0x4

    new-array v6, v5, [F

    const/16 v21, 0x0

    aput v1, v6, v21

    const/4 v1, 0x1

    aput v2, v6, v1

    const/16 v23, 0x2

    aput v3, v6, v23

    aput v4, v6, v22

    const/4 v4, 0x0

    :goto_e
    if-ge v4, v5, :cond_f

    .line 453
    aget-object v5, v31, v4

    aget v22, v6, v4

    new-instance v3, Laurabuyfix/AmbientSheet$5;

    invoke-direct {v3, v4}, Laurabuyfix/AmbientSheet$5;-><init>(I)V

    move-object v1, v12

    move-object v2, v14

    move-object/from16 v33, v3

    move-object/from16 v3, v29

    move/from16 v34, v4

    move-object v4, v5

    move/from16 v5, v22

    move-object/from16 v22, v6

    move-object/from16 v6, v33

    invoke-static/range {v1 .. v6}, Laurabuyfix/AmbientSheet;->addSliderRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;FLaurabuyfix/AmbientSheet$OnVal;)V

    add-int/lit8 v4, v34, 0x1

    move-object/from16 v6, v22

    const/4 v5, 0x4

    goto :goto_e

    .line 459
    :cond_f
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 460
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 461
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42600000    # 56.0f

    .line 462
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 463
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 464
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 465
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    const-string v4, "\u8ddf\u968f\u97f3\u4e50\u64ad\u653e"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {v12, v4, v5, v8, v3}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 467
    const-string v5, "\u97f3\u4e50\u6682\u505c\u65f6\u73af\u5883\u58f0\u5e73\u6ed1\u6de1\u51fa\uff0c\u64ad\u653e\u65f6\u6de1\u5165"

    const/high16 v6, 0x41480000    # 12.5f

    invoke-static {v12, v5, v6, v9, v3}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x40400000    # 3.0f

    .line 468
    invoke-static {v12, v6}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v3, v6, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 469
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 471
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, v12}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-static {}, Laurabuyfix/AmbientSynth;->isFollowPlayback()Z

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 474
    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 475
    new-instance v2, Landroid/content/res/ColorStateList;

    const v3, 0x10100a0

    filled-new-array {v3}, [I

    move-result-object v3

    const/4 v5, 0x0

    new-array v6, v5, [I

    filled-new-array {v3, v6}, [[I

    move-result-object v3

    filled-new-array {v10, v13}, [I

    move-result-object v5

    invoke-direct {v2, v3, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v4, v2}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 478
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 479
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 482
    const-string v1, "\u573a\u666f\u9884\u8bbe"

    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, 0x1

    invoke-static {v12, v1, v2, v8, v3}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 483
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 484
    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v12, v5}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 485
    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    const-string v1, "\u9ed1\u80f6"

    const-string v2, "\u96e8\u591c"

    const-string v3, "\u51ac\u65e5"

    const-string v5, "\u6df1\u6d77"

    filled-new-array {v1, v2, v3, v5}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    .line 488
    new-array v9, v2, [I

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_12

    .line 490
    aput v3, v9, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 492
    :try_start_1
    sget-object v2, Laurabuyfix/AmbientSynth;->PRESET_NAMES:[Ljava/lang/String;

    const/4 v5, 0x0

    .line 493
    :goto_10
    array-length v6, v2

    if-ge v5, v6, :cond_11

    .line 494
    aget-object v6, v2, v5

    if-eqz v6, :cond_10

    aget-object v10, v1, v3

    invoke-virtual {v6, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_10

    aput v5, v9, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_11

    :cond_10
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :catchall_0
    :cond_11
    :goto_11
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x4

    goto :goto_f

    .line 499
    :cond_12
    :try_start_2
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 500
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x4

    .line 501
    new-array v10, v3, [Landroid/widget/TextView;

    const/4 v5, 0x1

    .line 502
    new-array v6, v5, [Z

    .line 503
    new-array v13, v5, [Ljava/lang/Runnable;

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v3, :cond_14

    .line 507
    aget-object v3, v1, v5

    move-object/from16 v16, v1

    const/high16 v1, 0x41580000    # 13.5f

    move/from16 v26, v8

    move-object/from16 v22, v15

    move/from16 v15, v28

    const/4 v8, 0x1

    invoke-static {v12, v3, v1, v15, v8}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v3, 0x11

    .line 508
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x42280000    # 42.0f

    .line 509
    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v3, 0x41a80000    # 21.0f

    .line 510
    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    move/from16 v8, v25

    invoke-static {v8, v3}, Laurabuyfix/AmbientSheet;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 511
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v25, v8

    const/high16 v8, 0x42280000    # 42.0f

    invoke-static {v12, v8}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v8

    move-object/from16 v27, v0

    move/from16 v28, v15

    const/4 v0, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v3, v0, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v5, :cond_13

    const/high16 v8, 0x41000000    # 8.0f

    .line 512
    invoke-static {v12, v8}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v3, v15, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_13

    :cond_13
    const/high16 v8, 0x41000000    # 8.0f

    .line 513
    :goto_13
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    aput-object v1, v10, v5

    .line 515
    new-instance v0, Laurabuyfix/AmbientSheet$6;

    invoke-direct {v0, v9, v5, v13}, Laurabuyfix/AmbientSheet$6;-><init>([II[Ljava/lang/Runnable;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v16

    move-object/from16 v15, v22

    move/from16 v8, v26

    move-object/from16 v0, v27

    const/4 v3, 0x4

    goto :goto_12

    :cond_14
    move-object/from16 v27, v0

    move/from16 v26, v8

    move-object/from16 v22, v15

    .line 525
    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 527
    new-instance v0, Laurabuyfix/AmbientSheet$7;

    invoke-direct {v0, v6, v13}, Laurabuyfix/AmbientSheet$7;-><init>([Z[Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 534
    new-instance v0, Laurabuyfix/AmbientSheet$8;

    invoke-direct {v0, v6, v13}, Laurabuyfix/AmbientSheet$8;-><init>([Z[Ljava/lang/Runnable;)V

    invoke-virtual {v4, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 542
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v14, -0x2

    invoke-direct {v0, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v15, v27

    invoke-virtual {v15, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    const-string v0, "\u5b8c\u6210"

    move/from16 v3, v26

    const/high16 v1, 0x41700000    # 15.0f

    const/4 v2, 0x1

    invoke-static {v12, v0, v1, v3, v2}, Laurabuyfix/AmbientSheet;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 546
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41b80000    # 23.0f

    .line 547
    invoke-static {v12, v1}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    move/from16 v3, v20

    invoke-static {v3, v1}, Laurabuyfix/AmbientSheet;->roundBg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 548
    new-instance v1, Laurabuyfix/AmbientSheet$9;

    move-object/from16 v11, v22

    invoke-direct {v1, v11}, Laurabuyfix/AmbientSheet$9;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 551
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42380000    # 46.0f

    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 552
    invoke-static {v12, v2}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v12, v3}, Laurabuyfix/AmbientSheet;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 553
    invoke-virtual {v15, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    new-instance v0, Laurabuyfix/AmbientSheet$10;

    move-object v1, v0

    move-object v2, v6

    move-object v3, v7

    move-object/from16 v5, v30

    const/16 v16, 0x10

    move-object/from16 v6, v32

    move-object/from16 v7, v29

    move/from16 v20, v8

    move/from16 v17, v25

    move-object v8, v9

    move-object v9, v10

    move-object/from16 v27, v15

    move/from16 v15, v20

    move/from16 v10, v19

    move-object v14, v11

    move/from16 v11, v17

    move-object/from16 v35, v13

    move/from16 v13, v18

    move-object/from16 v36, v14

    move/from16 v14, v28

    invoke-direct/range {v1 .. v14}, Laurabuyfix/AmbientSheet$10;-><init>([ZLandroid/widget/Switch;Landroid/widget/Switch;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/List;[I[Landroid/widget/TextView;IILandroid/content/Context;II)V

    move-object/from16 v1, v35

    aput-object v0, v1, v15

    move-object/from16 v2, v27

    move-object/from16 v0, v36

    .line 584
    invoke-static {v2}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 585
    new-instance v2, Laurabuyfix/AmbientSheet$11;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Laurabuyfix/AmbientSheet$11;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 593
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 594
    new-instance v4, Laurabuyfix/AmbientSheet$12;

    invoke-direct {v4, v0, v1, v2}, Laurabuyfix/AmbientSheet$12;-><init>(Landroid/app/Dialog;[Ljava/lang/Runnable;Landroid/os/Handler;)V

    .line 601
    new-instance v5, Laurabuyfix/AmbientSheet$13;

    invoke-direct {v5, v2, v4, v3}, Laurabuyfix/AmbientSheet$13;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 610
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 612
    :try_start_3
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 614
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0x400

    .line 615
    invoke-virtual {v0, v3}, Landroid/view/Window;->clearFlags(I)V

    const/4 v3, 0x2

    .line 616
    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    .line 617
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/16 v5, 0x50

    .line 618
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v5, -0x1

    .line 619
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v6, -0x2

    .line 620
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    const v7, 0x3ec28f5c    # 0.38f

    .line 621
    iput v7, v3, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 622
    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/16 v3, 0x10

    .line 623
    invoke-virtual {v0, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 624
    invoke-virtual {v0, v5, v6}, Landroid/view/Window;->setLayout(II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 627
    :catchall_1
    :cond_15
    :try_start_4
    aget-object v0, v1, v15

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const-wide/16 v0, 0x5dc

    .line 628
    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_14

    .line 630
    :catchall_2
    :try_start_5
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u4f34\u542c\u9762\u677f"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :goto_14
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 54
    invoke-static {p0, p1}, Laurabuyfix/AmbientSheet;->dpF(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static dpF(Landroid/content/Context;F)F
    .locals 0

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static ensureRefl()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 211
    sget-object v0, Laurabuyfix/AmbientSheet;->sRowMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 212
    const-string v0, "yl2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    move v3, v1

    .line 214
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_1

    .line 215
    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "h"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    const/16 v5, 0xe

    if-ne v4, v5, :cond_0

    aget-object v4, v0, v3

    .line 216
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v1

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "nd5"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 217
    aget-object v0, v0, v3

    sput-object v0, Laurabuyfix/AmbientSheet;->sRowMethod:Ljava/lang/reflect/Method;

    .line 218
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 223
    :cond_1
    :goto_1
    sget-object v0, Laurabuyfix/AmbientSheet;->sMf0:Ljava/lang/reflect/Method;

    if-nez v0, :cond_3

    .line 224
    const-string v0, "aurabuyfix.CRef"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 225
    :goto_2
    array-length v3, v0

    if-ge v1, v3, :cond_3

    .line 226
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "f0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    if-ne v3, v2, :cond_2

    .line 227
    aget-object v0, v0, v1

    sput-object v0, Laurabuyfix/AmbientSheet;->sMf0:Ljava/lang/reflect/Method;

    .line 228
    sget-object v0, Laurabuyfix/AmbientSheet;->sMf0:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    return-void
.end method

.method private static getAltIcon(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 282
    :try_start_0
    sget-object v0, Laurabuyfix/AmbientSheet;->sAltIcons:[Ljava/lang/Object;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    .line 283
    const-string v0, "ql2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 284
    const-string v2, "ge7"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 285
    const-string v3, "xy2"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 286
    const-string v4, "jv6"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 288
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    .line 289
    :goto_0
    array-length v7, v4

    const/4 v8, 0x0

    if-ge v6, v7, :cond_1

    .line 290
    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, v1, :cond_0

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v5

    if-ne v7, v2, :cond_0

    aget-object v7, v4, v6

    .line 291
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    if-ne v7, v3, :cond_0

    .line 292
    aget-object v3, v4, v6

    .line 293
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move-object v3, v8

    :goto_1
    if-nez v3, :cond_2

    return-object p1

    .line 298
    :cond_2
    sput-object v3, Laurabuyfix/AmbientSheet;->sIconConvMethod:Ljava/lang/reflect/Method;

    .line 299
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 300
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    move v6, v5

    .line 301
    :goto_2
    array-length v7, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v6, v7, :cond_5

    .line 303
    :try_start_1
    aget-object v7, v0, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_4

    aget-object v7, v0, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    if-ne v7, v2, :cond_4

    aget-object v7, v0, v6

    .line 304
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 305
    aget-object v7, v0, v6

    invoke-virtual {v7, v8, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 306
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 307
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    :cond_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v9, 0x8

    if-lt v7, v9, :cond_4

    goto :goto_3

    :catchall_0
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 312
    :cond_5
    :goto_3
    :try_start_2
    new-array v0, v5, [Ljava/lang/Object;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AmbientSheet;->sAltIcons:[Ljava/lang/Object;

    .line 314
    :cond_6
    sget-object v0, Laurabuyfix/AmbientSheet;->sAltIcons:[Ljava/lang/Object;

    array-length v2, v0

    mul-int/lit8 v3, p0, 0x2

    add-int/2addr v3, v1

    if-le v2, v3, :cond_7

    aget-object p0, v0, v3

    return-object p0

    .line 315
    :cond_7
    array-length v1, v0

    if-le v1, p0, :cond_8

    aget-object p0, v0, p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    :cond_8
    return-object p1
.end method

.method private static getAmbientIcon(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 247
    sget-object v0, Laurabuyfix/AmbientSheet;->sAmbientIcon:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    .line 248
    :cond_0
    sget-boolean v0, Laurabuyfix/AmbientSheet;->sAmbientIconTried:Z

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    const/4 v0, 0x1

    .line 249
    sput-boolean v0, Laurabuyfix/AmbientSheet;->sAmbientIconTried:Z

    .line 251
    :try_start_0
    const-string v1, "ge7"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 252
    const-string v2, "iv6"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 253
    const-string v3, "xy2"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 254
    const-string v4, "j"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 255
    const-class v6, Ljava/lang/String;

    const-class v7, Ljava/lang/String;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v2, v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 256
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 257
    const-string v6, "SoundWave"

    const-string v7, "\'!e!o%|3#Y#l!G!5|#YJ{-J!m#RF(!Z*e]F!^!Y)?Og#91`/N!T0<;;&U-5MA!m8r!Z&^U(!62H<k!<#E=6{{)|[Gx|!1Y**)05MRg1&Gxs)a]#P[!>cKQS/lKiD.~K8;./~{\';[?:%@&P*!m0#P%Z:.(!_\';[O.9-<[(~H!ky(PK!2H#P8&*=,!2!1hH-)wNFq1,Yein/35F-0wGG-88sK&5*+hE&_<v^/8&KdlYLnbFS.wUEi)Is4(v*X]XZZxz9/8}rY#V76cQR3Z,<m7Tj5UTL?b|TexPPq1C7>U?555V-Px=Qo7-p{jc@35IT^<CGj7;pml7MKhu)G11Qi)>V<(@H,@h*ua#Pl*%bnPN)n)SYN?j%196{5iDHA?]QQ\'A%I*;!(#K+y6:>(IGEC,%>_E/~L!d5cY*LY^a5N_0?)P!!%!o*9bvP3*AnQYD?u#.2zA5i?HC?mQ(sBRP*x!c&T@Q[jT(IIE+#_C_s\'~.!F4fPOMqia5"

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0xff8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v6, v4, v7, v9, v10}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 258
    const-string v4, "jv6"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 260
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    move v6, v8

    .line 261
    :goto_0
    array-length v7, v4

    if-ge v6, v7, :cond_3

    .line 262
    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, v0, :cond_2

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v8

    if-ne v7, v1, :cond_2

    aget-object v7, v4, v6

    .line 263
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    if-ne v7, v3, :cond_2

    .line 264
    aget-object v1, v4, v6

    .line 265
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    move-object v1, v5

    :goto_1
    if-eqz v1, :cond_4

    .line 270
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 272
    sput-object v0, Laurabuyfix/AmbientSheet;->sAmbientIcon:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_4
    return-object p0
.end method

.method private static invokeRowSafe(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 16

    const/4 v1, 0x0

    .line 324
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSheet;->ensureRefl()V

    .line 325
    sget-object v0, Laurabuyfix/AmbientSheet;->sRowMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    if-nez p11, :cond_0

    goto :goto_0

    :cond_0
    and-int/lit8 v2, p14, -0x5

    .line 327
    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 328
    invoke-static/range {p9 .. p9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-static/range {p13 .. p13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v2, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    filled-new-array/range {v2 .. v15}, [Ljava/lang/Object;

    move-result-object v2

    .line 327
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 331
    :try_start_1
    const-string v2, "aurabuyfix.StartupGuard"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "logHookError"

    const-class v4, Ljava/lang/Throwable;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method private static isNight(Landroid/content/Context;)Z
    .locals 1

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static makeClickCallback(Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    .line 237
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSheet;->ensureRefl()V

    .line 238
    const-string v1, "aurabuyfix.UpstreamHub$18"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/Runnable;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x1

    .line 239
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 240
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 241
    sget-object v1, Laurabuyfix/AmbientSheet;->sMf0:Ljava/lang/reflect/Method;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 70
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 74
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    const/4 p0, 0x1

    .line 75
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method public static renderAmbientRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 15

    move-object/from16 v0, p12

    if-nez v0, :cond_0

    return-void

    .line 177
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/AmbientSheet;->ensureRefl()V

    .line 178
    sget-object v1, Laurabuyfix/AmbientSheet;->sRowMethod:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    sget-object v1, Laurabuyfix/AmbientSheet;->sMf0:Ljava/lang/reflect/Method;

    if-nez v1, :cond_1

    goto :goto_0

    .line 183
    :cond_1
    invoke-static/range {p6 .. p6}, Laurabuyfix/AmbientSheet;->getAmbientIcon(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 186
    new-instance v14, Laurabuyfix/AmbientSheet$1;

    move-object v1, v14

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p12

    move/from16 v12, p13

    move/from16 v13, p14

    invoke-direct/range {v1 .. v13}, Laurabuyfix/AmbientSheet$1;-><init>(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;II)V

    const v1, 0x5a10c01

    invoke-static {v0, v1, v14}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 196
    :try_start_1
    const-string v1, "aurabuyfix.StartupGuard"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "logHookError"

    const-class v3, Ljava/lang/Throwable;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method private static roundBg(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 63
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 64
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static showDialog(Ljava/lang/Runnable;Z)V
    .locals 0

    invoke-static {p0, p1}, Laurabuyfix/AmbientDialogUi;->show(Ljava/lang/Runnable;Z)V

    return-void
.end method
