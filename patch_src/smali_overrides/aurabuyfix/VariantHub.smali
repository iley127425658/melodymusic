.class public final Laurabuyfix/VariantHub;
.super Ljava/lang/Object;
.source "VariantHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/VariantHub$VerCand;,
        Laurabuyfix/VariantHub$MaxHScrollView;
    }
.end annotation


# static fields
.field private static final C_BG:I = -0x1

.field private static final C_LINE:I = -0x191d10

.field private static final C_PILL:I = -0xf110a

.field private static final C_SOFT:I = -0x80906

.field private static final C_SUB:I = -0x82876e

.field private static final C_TEXT:I = -0xd9ddc8

.field private static final KIND_COVER:I = 0x2

.field private static final KIND_DJ:I = 0x4

.field private static final KIND_INST:I = 0x3

.field private static final KIND_LIVE:I = 0x1

.field private static final KIND_NAMES:[Ljava/lang/String;

.field private static final KIND_REMASTER:I = 0x5

.field private static final KIND_STUDIO:I

.field private static final P_BRACKET:Ljava/util/regex/Pattern;

.field private static final P_COVER:Ljava/util/regex/Pattern;

.field private static final P_DJ:Ljava/util/regex/Pattern;

.field private static final P_INST:Ljava/util/regex/Pattern;

.field private static final P_LIVE:Ljava/util/regex/Pattern;

.field private static final P_REMASTER:Ljava/util/regex/Pattern;

.field private static sRowMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 64
    const-string v4, "DJ / Remix"

    const-string v5, "\u91cd\u5236 / \u7279\u522b\u7248"

    const-string v0, "\u5f55\u97f3\u5ba4\u7248"

    const-string v1, "Live \u73b0\u573a"

    const-string v2, "\u7ffb\u5531"

    const-string v3, "\u4f34\u594f / \u7eaf\u97f3\u4e50"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    .line 68
    const-string v0, "(\\blive\\b|\u73b0\u573a|\u6f14\u5531\u4f1a|\u5de1\u6f14|music\\s*festival|\u97f3\u4e50\u8282|live\\s*ver|live\\s*version|\u6f14\u5531\u4f1a\u7248|\u73b0\u573a\u7248|live\\s*at)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_LIVE:Ljava/util/regex/Pattern;

    .line 71
    const-string v0, "(\u4f34\u594f|\u7eaf\u97f3\u4e50|\u65e0\u4eba\u58f0|instrumental|off\\s*vocal|karaoke|backing\\s*track|inst\\.?)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_INST:Ljava/util/regex/Pattern;

    .line 74
    const-string v0, "(\\bdj\\b|remix|edm|dj\u7248|dj\u5f39\u9f13\u7248|\u821e\u66f2\u7248)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_DJ:Ljava/util/regex/Pattern;

    .line 76
    const-string v0, "(\u7ffb\u5531|\u7ffb\u81ea|cover|cover\\s*ver|\u5973\u58f0\u7248|\u7537\u58f0\u7248|\u70df\u55d3\u7248|\u78c1\u6027\u7248)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_COVER:Ljava/util/regex/Pattern;

    .line 78
    const-string v0, "(\u91cd\u5236|\u590d\u523b|remaster|remastered|acoustic|\u4e0d\u63d2\u7535|\u5f26\u4e50\u7248|\u94a2\u7434\u7248|\u6e05\u5531|\u5f39\u5531)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_REMASTER:Ljava/util/regex/Pattern;

    .line 80
    const-string v0, "[\uff08(\\[\u3010][^\uff09)\\]\u3011]{1,40}[\uff09)\\]\u3011]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Laurabuyfix/VariantHub;->P_BRACKET:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 46
    invoke-static/range {p0 .. p14}, Laurabuyfix/VariantHub;->invokeRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic access$100()V
    .registers 0

    .line 46
    invoke-static {}, Laurabuyfix/VariantHub;->showDialogInner()V

    return-void
.end method

.method static synthetic access$1000(Ljava/lang/String;Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {p0, p1}, Laurabuyfix/VariantHub;->searchNcm(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/String;Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {p0, p1}, Laurabuyfix/VariantHub;->searchKugou(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    .registers 4

    .line 46
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/VariantHub;->searchAll(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    .registers 5

    .line 46
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/VariantHub;->rankAndFilter(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 46
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/VariantHub;->renderGroupedList(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
    .registers 2

    .line 46
    invoke-static {p0, p1}, Laurabuyfix/VariantHub;->playCandidate(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$600(Laurabuyfix/VariantHub$VerCand;)Z
    .registers 1

    .line 46
    invoke-static {p0}, Laurabuyfix/VariantHub;->doPlay(Laurabuyfix/VariantHub$VerCand;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .registers 1

    .line 46
    sget-object v0, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 46
    invoke-static {p0}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {p0, p1}, Laurabuyfix/VariantHub;->searchQq(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private static artistOverlap(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 791
    invoke-static {p0}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 792
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_16

    goto :goto_4b

    .line 794
    :cond_16
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[,/\u3001;\uff1b&\u00b7\\s]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    move v1, v2

    .line 795
    :goto_23
    array-length v3, p0

    const/4 v4, 0x1

    if-ge v1, v3, :cond_3e

    .line 796
    aget-object v3, p0, v1

    invoke-static {v3}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 797
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-lt v5, v6, :cond_3b

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3b

    return v4

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    .line 799
    :cond_3e
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4a

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4b

    :cond_4a
    move v2, v4

    :cond_4b
    :goto_4b
    return v2
.end method

.method private static buildPlainDialog(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/app/Dialog;
    .registers 12

    .line 358
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 359
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 360
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 361
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 362
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 363
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 364
    invoke-static {p0, v3}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    .line 365
    invoke-static {p0, v4}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v3, v3, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 366
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, -0x1

    .line 367
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41c00000    # 24.0f

    .line 368
    invoke-static {p0, v6}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 369
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 371
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 372
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 373
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 374
    const-string v7, "\u627e\u8fd9\u9996\u6b4c\u7684\u5176\u4ed6\u7248\u672c"

    const/high16 v8, 0x418c0000    # 17.5f

    const v9, -0xd9ddc8

    invoke-static {p0, v7, v8, v9, v1}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 375
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v7, v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    const-string v1, "\u2715"

    const v7, -0x82876e

    invoke-static {p0, v1, v4, v7, v6}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v7, 0x11

    .line 377
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 378
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v8, -0xf110a

    .line 379
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 380
    invoke-static {p0, v4}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 381
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 382
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42000000    # 32.0f

    invoke-static {p0, v7}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v7}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 383
    invoke-static {p0, v7}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 384
    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 387
    invoke-static {p0, v7}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 388
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    new-instance v3, Laurabuyfix/VariantHub$5;

    invoke-direct {v3, v0}, Laurabuyfix/VariantHub$5;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 396
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_cf

    .line 398
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 400
    :cond_cf
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    if-eqz p1, :cond_fb

    .line 402
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/high16 v2, 0x43b20000    # 356.0f

    .line 403
    invoke-static {p0, v2}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 404
    invoke-virtual {p1, p0, v9}, Landroid/view/Window;->setLayout(II)V
    :try_end_f1
    .catchall {:try_start_0 .. :try_end_f1} :catchall_fc

    const p0, 0x3ea3d70a    # 0.32f

    .line 405
    :try_start_f4
    invoke-virtual {p1, p0}, Landroid/view/Window;->setDimAmount(F)V

    const/4 p0, 0x2

    invoke-virtual {p1, p0}, Landroid/view/Window;->addFlags(I)V
    :try_end_fb
    .catchall {:try_start_f4 .. :try_end_fb} :catchall_fb

    :catchall_fb
    :cond_fb
    return-object v0

    :catchall_fc
    move-exception p0

    .line 409
    const-string p1, "VariantHub"

    const-string v0, "buildPlainDialog failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static classify(Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 4

    .line 756
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    if-nez p0, :cond_a

    move-object p0, v0

    :cond_a
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_15

    move-object p1, v0

    :cond_15
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 758
    sget-object p1, Laurabuyfix/VariantHub;->P_LIVE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_30

    const/4 p0, 0x1

    return p0

    .line 759
    :cond_30
    sget-object p1, Laurabuyfix/VariantHub;->P_INST:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_3e

    const/4 p0, 0x3

    return p0

    .line 760
    :cond_3e
    sget-object p1, Laurabuyfix/VariantHub;->P_COVER:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_4c

    const/4 p0, 0x2

    return p0

    .line 761
    :cond_4c
    sget-object p1, Laurabuyfix/VariantHub;->P_DJ:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_5a

    const/4 p0, 0x4

    return p0

    .line 762
    :cond_5a
    sget-object p1, Laurabuyfix/VariantHub;->P_REMASTER:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_68

    const/4 p0, 0x5

    return p0

    :cond_68
    const/4 p0, 0x0

    return p0
.end method

.method private static cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 486
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 487
    :cond_5
    const-string v1, "<em>"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "</em>"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&nbsp;"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&quot;"

    const-string v1, "\""

    .line 488
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static currentSongInfo()[Ljava/lang/String;
    .registers 11

    .line 859
    const-string v0, ""

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 862
    :try_start_5
    const-string v4, "aurabuyfix.PlaybackProbe"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "current"

    invoke-virtual {v4, v5, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_38

    .line 864
    const-string v5, "title"

    invoke-static {v4, v5}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_38

    .line 865
    :try_start_1d
    const-string v6, "artist"

    invoke-static {v4, v6}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_34

    .line 866
    :try_start_23
    const-string v7, "album"

    invoke-static {v4, v7}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 867
    const-string v7, "durationMs"

    invoke-static {v4, v7}, Laurabuyfix/VariantHub;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7
    :try_end_2f
    .catchall {:try_start_23 .. :try_end_2f} :catchall_32

    move-object v4, v0

    move-object v0, v5

    goto :goto_3b

    :catchall_32
    move-object v4, v0

    goto :goto_36

    :catchall_34
    move-object v4, v0

    move-object v6, v4

    :goto_36
    move-object v0, v5

    goto :goto_3a

    :catchall_38
    :cond_38
    move-object v4, v0

    move-object v6, v4

    :goto_3a
    move-wide v7, v2

    .line 870
    :goto_3b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_92

    .line 872
    :try_start_41
    const-string v5, "aurabuyfix.RandomMode"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v9, "getV50"

    invoke-virtual {v5, v9, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_92

    .line 874
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "g1"

    invoke-virtual {v9, v10, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    invoke-virtual {v9, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_92

    .line 876
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6f

    const-string v5, "b"

    invoke-static {v1, v5}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 877
    :cond_6f
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_7b

    const-string v5, "c"

    invoke-static {v1, v5}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 878
    :cond_7b
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_87

    const-string v5, "d"

    invoke-static {v1, v5}, Laurabuyfix/VariantHub;->strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_87
    cmp-long v2, v7, v2

    if-gtz v2, :cond_92

    .line 879
    const-string v2, "g"

    invoke-static {v1, v2}, Laurabuyfix/VariantHub;->longField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1
    :try_end_91
    .catchall {:try_start_41 .. :try_end_91} :catchall_92

    move-wide v7, v1

    .line 884
    :catchall_92
    :cond_92
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v6, v4, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static doPlay(Laurabuyfix/VariantHub$VerCand;)Z
    .registers 5

    const-string v0, "aura://"

    .line 517
    :try_start_2
    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    .line 518
    const-string v2, "kugou"

    iget-object v3, p0, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 519
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "aura://kugou/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 520
    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->albumAudioId:Ljava/lang/String;

    if-eqz v1, :cond_40

    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->albumAudioId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_40

    const-string v1, "0"

    iget-object v2, p0, Laurabuyfix/VariantHub$VerCand;->albumAudioId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 521
    const-string v1, "?albumAudioId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Laurabuyfix/VariantHub$VerCand;->albumAudioId:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0, p0}, Laurabuyfix/VariantHub;->playUri(Landroid/net/Uri;Laurabuyfix/VariantHub$VerCand;)Z

    move-result p0

    return p0

    .line 525
    :cond_4d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 526
    invoke-static {v0, p0}, Laurabuyfix/VariantHub;->playUri(Landroid/net/Uri;Laurabuyfix/VariantHub$VerCand;)Z

    move-result p0
    :try_end_6f
    .catchall {:try_start_2 .. :try_end_6f} :catchall_70

    return p0

    :catchall_70
    const/4 p0, 0x0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 908
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static declared-synchronized ensureRowMethod()V
    .registers 8

    const-class v0, Laurabuyfix/VariantHub;

    monitor-enter v0

    .line 137
    :try_start_3
    sget-object v1, Laurabuyfix/VariantHub;->sRowMethod:Ljava/lang/reflect/Method;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_4d

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 139
    :cond_9
    :try_start_9
    const-string v1, "yl2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 140
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    .line 141
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_16
    if-ge v4, v2, :cond_4b

    aget-object v5, v1, v4

    .line 142
    const-string v6, "h"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_48

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/16 v7, 0xe

    if-ne v6, v7, :cond_48

    const-string v6, "nd5"

    .line 143
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v3

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_48

    .line 144
    sput-object v5, Laurabuyfix/VariantHub;->sRowMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    .line 145
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_47
    .catchall {:try_start_9 .. :try_end_47} :catchall_4b

    goto :goto_4b

    :cond_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 150
    :catchall_4b
    :cond_4b
    :goto_4b
    monitor-exit v0

    return-void

    :catchall_4d
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static findUsableActivity()Landroid/app/Activity;
    .registers 8

    const/4 v0, 0x0

    .line 304
    :try_start_1
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-object v1, v0

    .line 305
    :goto_7
    invoke-static {v1}, Laurabuyfix/VariantHub;->isValidTokenActivity(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    return-object v1

    .line 307
    :cond_e
    :try_start_e
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v2

    .line 308
    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_1f

    invoke-static {v2}, Laurabuyfix/VariantHub;->isValidTokenActivity(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    check-cast v2, Landroid/app/Activity;
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_1f

    return-object v2

    .line 312
    :catchall_1f
    :cond_1f
    :try_start_1f
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 313
    const-string v3, "currentActivityThread"

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 314
    const-string v4, "mActivities"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x1

    .line 315
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 316
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-eqz v2, :cond_9e

    .line 319
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catchall_49
    :cond_49
    :goto_49
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3
    :try_end_53
    .catchall {:try_start_1f .. :try_end_53} :catchall_8a

    .line 321
    :try_start_53
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "activity"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 322
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 323
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Activity;

    .line 324
    invoke-static {v5}, Laurabuyfix/VariantHub;->isValidTokenActivity(Ljava/lang/Object;)Z

    move-result v6
    :try_end_6a
    .catchall {:try_start_53 .. :try_end_6a} :catchall_49

    if-nez v6, :cond_6d

    goto :goto_49

    .line 327
    :cond_6d
    :try_start_6d
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "paused"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 328
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 329
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3
    :try_end_7e
    .catchall {:try_start_6d .. :try_end_7e} :catchall_7f

    goto :goto_80

    :catchall_7f
    const/4 v3, 0x0

    :goto_80
    if-nez v3, :cond_83

    return-object v5

    :cond_83
    if-nez v0, :cond_49

    move-object v0, v5

    goto :goto_49

    :cond_87
    if-eqz v0, :cond_9e

    return-object v0

    :catchall_8a
    move-exception v0

    .line 338
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "findUsableActivity scan err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "VariantHub"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9e
    return-object v1
.end method

.method private static formatDur(J)Ljava/lang/String;
    .registers 6

    const-wide/16 v0, 0x3e8

    .line 492
    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v0, 0x3c

    .line 493
    div-long v2, p0, v0

    rem-long/2addr p0, v0

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v1, 0xa

    cmp-long v1, p0, v1

    if-gez v1, :cond_24

    const-string v1, "0"

    goto :goto_26

    :cond_24
    const-string v1, ""

    :goto_26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static invokeRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 155
    sget-object v0, Laurabuyfix/VariantHub;->sRowMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_36

    if-nez p11, :cond_7

    goto :goto_36

    :cond_7
    and-int/lit8 v1, p14, -0x5

    .line 157
    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 158
    invoke-static/range {p9 .. p9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static/range {p13 .. p13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    filled-new-array/range {v1 .. v14}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 157
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_36
    :goto_36
    return-void
.end method

.method private static isValidTokenActivity(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    .line 345
    :try_start_1
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_6

    return v0

    .line 346
    :cond_6
    check-cast p0, Landroid/app/Activity;

    .line 347
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_33

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_33

    .line 348
    :cond_15
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_1c

    return v0

    .line 349
    :cond_1c
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_33

    .line 350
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

.method private static letters(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_4

    .line 773
    const-string p0, ""

    :cond_4
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 775
    :goto_16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 776
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 777
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 779
    :cond_2c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static longField(Ljava/lang/Object;Ljava/lang/String;)J
    .registers 3

    .line 897
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 898
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 899
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_17

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0

    .line 900
    :cond_17
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_22

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    return-wide p0

    :catchall_22
    :cond_22
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 912
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 913
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 914
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 915
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_15

    .line 916
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_15
    const/16 p0, 0x10

    .line 917
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private static playCandidate(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
    .registers 5

    const-string v0, "\u51c6\u5907\u64ad\u653e\uff1a"

    .line 500
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Laurabuyfix/VariantHub$VerCand;->sourceLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    iget v2, p0, Laurabuyfix/VariantHub$VerCand;->kind:I

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_23

    .line 501
    :catchall_23
    new-instance v0, Laurabuyfix/VariantHub$7;

    invoke-direct {v0, p0, p1}, Laurabuyfix/VariantHub$7;-><init>(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V

    .line 511
    :try_start_28
    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_2f

    :catchall_2c
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_2f
    return-void
.end method

.method private static playUri(Landroid/net/Uri;Laurabuyfix/VariantHub$VerCand;)Z
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 534
    const-string v1, "z94"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 535
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 536
    iget-object v4, v0, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v4}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "a"

    invoke-static {v3, v5, v4}, Laurabuyfix/VariantHub;->setFieldSafe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 537
    const-string v4, "b"

    iget-object v6, v0, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    invoke-static {v3, v4, v6}, Laurabuyfix/VariantHub;->setFieldSafe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 538
    iget-object v4, v0, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    if-eqz v4, :cond_2a

    iget-object v4, v0, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    goto :goto_2c

    :cond_2a
    const-string v4, ""

    :goto_2c
    const-string v6, "d"

    invoke-static {v3, v6, v4}, Laurabuyfix/VariantHub;->setFieldSafe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 539
    invoke-virtual {v1, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 540
    const-string v4, "I"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    .line 544
    const-string v1, "o94"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v7, v5

    :goto_50
    const-wide/16 v20, 0x0

    if-ge v7, v4, :cond_7f

    aget-object v8, v3, v7

    .line 545
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 546
    array-length v10, v9

    const/16 v12, 0x8

    if-ne v10, v12, :cond_7c

    aget-object v9, v9, v5

    const-class v10, Landroid/net/Uri;

    if-ne v9, v10, :cond_7c

    .line 547
    sget-object v16, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/16 v17, 0x0

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, p0

    filled-new-array/range {v12 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    goto :goto_80

    :cond_7c
    add-int/lit8 v7, v7, 0x1

    goto :goto_50

    :cond_7f
    move-object v9, v2

    :goto_80
    if-nez v9, :cond_83

    return v5

    .line 554
    :cond_83
    const-string v3, "t94"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 555
    const-string v4, "g"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 556
    const-string v7, "e"

    invoke-virtual {v3, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 557
    const-string v7, "c"

    invoke-virtual {v3, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    .line 558
    const-string v7, "f"

    invoke-virtual {v3, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 560
    invoke-virtual {v3}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    array-length v4, v3

    move v7, v5

    :goto_b7
    const/4 v13, 0x2

    if-ge v7, v4, :cond_fc

    aget-object v15, v3, v7

    .line 561
    invoke-virtual {v15}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    .line 562
    array-length v5, v2

    const/4 v14, 0x6

    if-ne v5, v14, :cond_f7

    aget-object v2, v2, v13

    if-eqz v2, :cond_f7

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f7

    const/4 v2, 0x1

    .line 563
    invoke-virtual {v15, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 564
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v7 .. v12}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_fd

    :cond_f7
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x0

    goto :goto_b7

    :cond_fc
    const/4 v0, 0x0

    :goto_fd
    if-nez v0, :cond_101

    const/4 v1, 0x0

    return v1

    :cond_101
    const/4 v1, 0x0

    .line 570
    const-string v2, "btm.m.auraplayer.playback.PlaybackService"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 571
    const-string v3, "H0"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    .line 572
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 573
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_11a

    return v1

    .line 576
    :cond_11a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 577
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 578
    const-string v0, "su"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 581
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    const/4 v5, 0x0

    :goto_136
    if-ge v5, v4, :cond_188

    aget-object v7, v2, v5

    .line 582
    const-string v8, "v"

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_147

    goto :goto_185

    .line 583
    :cond_147
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 584
    array-length v9, v8

    const/4 v10, 0x5

    if-ne v9, v10, :cond_185

    const-class v9, Ljava/util/ArrayList;

    const/4 v10, 0x0

    aget-object v11, v8, v10

    invoke-virtual {v9, v11}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_185

    const/4 v9, 0x1

    aget-object v10, v8, v9

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_185

    aget-object v10, v8, v13

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_185

    const/4 v10, 0x4

    aget-object v8, v8, v10

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v8, v10, :cond_185

    .line 586
    invoke-virtual {v7, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v8, 0x0

    .line 588
    :try_start_172
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1, v9, v8, v0, v10}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_183
    .catchall {:try_start_172 .. :try_end_183} :catchall_185

    const/4 v0, 0x1

    return v0

    :catchall_185
    :cond_185
    :goto_185
    add-int/lit8 v5, v5, 0x1

    goto :goto_136

    .line 595
    :cond_188
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "u"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x1

    .line 596
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 597
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19e

    const/4 v2, 0x0

    return v2

    .line 600
    :cond_19e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1a8
    if-ge v4, v3, :cond_242

    aget-object v5, v2, v4

    .line 601
    const-string v7, "E0"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1ba

    goto/16 :goto_23b

    .line 602
    :cond_1ba
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 603
    array-length v8, v7

    const/4 v9, 0x3

    if-ne v8, v9, :cond_23b

    const/4 v8, 0x0

    aget-object v9, v7, v8

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_238

    const/4 v9, 0x1

    aget-object v7, v7, v9

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v7, v10, :cond_235

    .line 604
    invoke-virtual {v5, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 605
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v2, v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    :try_start_1e2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1ee
    .catchall {:try_start_1e2 .. :try_end_1ee} :catchall_1ee

    .line 612
    :catchall_1ee
    const-string v1, "V"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 613
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_201
    if-ge v4, v3, :cond_233

    aget-object v5, v2, v4

    .line 614
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22f

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_230

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x0

    aget-object v6, v6, v8

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v6, v8, :cond_230

    .line 615
    invoke-virtual {v5, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 616
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return v7

    :cond_22f
    const/4 v7, 0x1

    :cond_230
    add-int/lit8 v4, v4, 0x1

    goto :goto_201

    :cond_233
    const/4 v8, 0x0

    return v8

    :cond_235
    move v7, v9

    const/4 v5, 0x0

    goto :goto_23e

    :cond_238
    const/4 v5, 0x0

    const/4 v7, 0x1

    goto :goto_23e

    :cond_23b
    :goto_23b
    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    :goto_23e
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1a8

    :cond_242
    const/4 v8, 0x0

    return v8
.end method

.method private static rankAndFilter(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;"
        }
    .end annotation

    .line 803
    invoke-static {p1}, Laurabuyfix/VariantHub;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 804
    invoke-static {p1}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 805
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 806
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 808
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1a
    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Laurabuyfix/VariantHub$VerCand;

    .line 809
    iget-object v4, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v4}, Laurabuyfix/VariantHub;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 810
    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 811
    invoke-static {v0, v4}, Laurabuyfix/VariantHub;->titleRelated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_43

    invoke-static {p1, v5}, Laurabuyfix/VariantHub;->titleRelated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_43

    goto :goto_1a

    .line 813
    :cond_43
    iget-object v4, v3, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    invoke-static {p2, v4}, Laurabuyfix/VariantHub;->artistOverlap(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 814
    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    iget-object v6, v3, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    xor-int/lit8 v7, v4, 0x1

    invoke-static {v5, v6, v7}, Laurabuyfix/VariantHub;->classify(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v5

    const/4 v6, 0x2

    if-nez v5, :cond_75

    if-nez v4, :cond_75

    if-eqz p2, :cond_75

    .line 816
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_75

    iget-object v7, v3, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    if-eqz v7, :cond_75

    iget-object v7, v3, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    .line 817
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_75

    move v5, v6

    :cond_75
    if-ne v5, v6, :cond_aa

    if-eqz v4, :cond_aa

    .line 822
    sget-object v6, Laurabuyfix/VariantHub;->P_COVER:Ljava/util/regex/Pattern;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_aa

    .line 823
    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/VariantHub;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Laurabuyfix/VariantHub;->classify(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v5

    .line 826
    :cond_aa
    iput v5, v3, Laurabuyfix/VariantHub$VerCand;->kind:I

    .line 829
    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v5}, Laurabuyfix/VariantHub;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/VariantHub;->letters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_bf

    const-wide/high16 v5, 0x403e000000000000L    # 30.0

    goto :goto_c1

    :cond_bf
    const-wide/16 v5, 0x0

    :goto_c1
    if-eqz v4, :cond_c6

    const-wide/high16 v7, 0x4049000000000000L    # 50.0

    add-double/2addr v5, v7

    :cond_c6
    const-wide/16 v7, 0x7530

    cmp-long v4, p3, v7

    if-lez v4, :cond_fd

    .line 831
    iget-wide v7, v3, Laurabuyfix/VariantHub$VerCand;->durMs:J

    const-wide/16 v9, 0x0

    cmp-long v4, v7, v9

    if-lez v4, :cond_fd

    .line 832
    iget-wide v7, v3, Laurabuyfix/VariantHub$VerCand;->durMs:J

    sub-long/2addr v7, p3

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    const-wide/16 v9, 0x1770

    cmp-long v4, v7, v9

    if-gtz v4, :cond_e5

    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    :goto_e3
    add-double/2addr v5, v7

    goto :goto_fd

    :cond_e5
    const-wide/16 v9, 0x3a98

    cmp-long v4, v7, v9

    if-gtz v4, :cond_ee

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    goto :goto_e3

    :cond_ee
    const-wide/32 v9, 0x1d4c0

    cmp-long v4, v7, v9

    if-lez v4, :cond_fd

    .line 835
    iget v4, v3, Laurabuyfix/VariantHub$VerCand;->kind:I

    const/4 v7, 0x3

    if-eq v4, v7, :cond_fd

    const-wide/high16 v7, 0x4039000000000000L    # 25.0

    sub-double/2addr v5, v7

    .line 837
    :cond_fd
    :goto_fd
    iput-wide v5, v3, Laurabuyfix/VariantHub$VerCand;->score:D

    .line 839
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 840
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/VariantHub$VerCand;

    if-eqz v5, :cond_127

    .line 841
    iget-wide v6, v3, Laurabuyfix/VariantHub$VerCand;->score:D

    iget-wide v8, v5, Laurabuyfix/VariantHub$VerCand;->score:D

    cmpl-double v5, v6, v8

    if-lez v5, :cond_1a

    :cond_127
    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1a

    .line 843
    :cond_12c
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 844
    new-instance p0, Laurabuyfix/VariantHub$11;

    invoke-direct {p0}, Laurabuyfix/VariantHub$11;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method private static renderGroupedList(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/util/List;Ljava/lang/String;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/LinearLayout;",
            "Landroid/app/Dialog;",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x6

    .line 416
    new-array v3, v2, [I

    const/4 v4, 0x0

    const/4 v5, 0x1

    aput v5, v3, v4

    aput v4, v3, v5

    const/4 v6, 0x2

    aput v6, v3, v6

    const/4 v7, 0x3

    aput v7, v3, v7

    const/4 v8, 0x4

    aput v8, v3, v8

    const/4 v9, 0x5

    aput v9, v3, v9

    .line 418
    const-string v10, ""

    .line 419
    :try_start_1b
    invoke-static {}, Laurabuyfix/VariantHub;->currentSongInfo()[Ljava/lang/String;

    move-result-object v11

    aget-object v11, v11, v4
    :try_end_21
    .catchall {:try_start_1b .. :try_end_21} :catchall_22

    goto :goto_23

    :catchall_22
    move-object v11, v10

    .line 420
    :goto_23
    invoke-static {v11, v10, v4}, Laurabuyfix/VariantHub;->classify(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v10

    if-eq v10, v5, :cond_37

    new-array v3, v2, [I

    aput v4, v3, v4

    aput v5, v3, v5

    aput v6, v3, v6

    aput v7, v3, v7

    aput v8, v3, v8

    aput v9, v3, v9

    .line 422
    :cond_37
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 423
    array-length v6, v3

    move v7, v4

    :goto_3e
    if-ge v7, v6, :cond_21a

    aget v8, v3, v7

    .line 424
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 425
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_4b
    :goto_4b
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Laurabuyfix/VariantHub$VerCand;

    iget v13, v12, Laurabuyfix/VariantHub$VerCand;->kind:I

    if-ne v13, v8, :cond_4b

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 426
    :cond_5f
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_6a

    :cond_65
    move-object/from16 v12, p2

    move v11, v4

    goto/16 :goto_213

    :cond_6a
    if-eqz v8, :cond_71

    if-ne v8, v5, :cond_6f

    goto :goto_71

    :cond_6f
    move v11, v9

    goto :goto_73

    :cond_71
    :goto_71
    const/16 v11, 0x8

    .line 428
    :goto_73
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    if-le v12, v11, :cond_83

    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v10, v4, v11}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v10

    invoke-direct {v12, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v10, v12

    .line 430
    :cond_83
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v12, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    aget-object v8, v12, v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\uff08"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "\uff09"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v11, 0x41400000    # 12.0f

    const v12, -0x82876e

    invoke-static {v0, v8, v11, v12, v5}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 431
    invoke-static {v0, v11}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v8, v4, v13, v4, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 432
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_c1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_65

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Laurabuyfix/VariantHub$VerCand;

    .line 435
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v10, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v10, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 436
    invoke-interface {v2, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ec

    goto :goto_c1

    .line 437
    :cond_ec
    invoke-interface {v2, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 438
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 439
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v14, 0x41600000    # 14.0f

    .line 440
    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v9}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v13, v15, v11, v12, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 441
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0x80906

    .line 442
    invoke-virtual {v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 443
    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v11, 0x3f800000    # 1.0f

    .line 444
    invoke-static {v0, v11}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v12

    const v15, -0x191d10

    invoke-virtual {v5, v12, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 445
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 446
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v15, -0x2

    invoke-direct {v5, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41000000    # 8.0f

    .line 448
    invoke-static {v0, v12}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 449
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 451
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 452
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 453
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 454
    iget-object v9, v10, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-static {v9}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const v12, -0xd9ddc8

    const/4 v4, 0x1

    invoke-static {v0, v9, v14, v12, v4}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 455
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, 0x0

    invoke-direct {v12, v14, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 456
    invoke-virtual {v5, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    invoke-virtual {v10}, Laurabuyfix/VariantHub$VerCand;->sourceLabel()Ljava/lang/String;

    move-result-object v9

    const/high16 v11, 0x41300000    # 11.0f

    const v12, -0x82876e

    invoke-static {v0, v9, v11, v12, v14}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v11, 0x41000000    # 8.0f

    .line 459
    invoke-static {v0, v11}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v11}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v14}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v9, v12, v4, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 460
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0xf110a

    .line 461
    invoke-virtual {v4, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 462
    invoke-static {v0, v11}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v4, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 463
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 467
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 468
    iget-object v5, v10, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    const-string v9, "  \u00b7  "

    if-eqz v5, :cond_1c8

    iget-object v5, v10, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1c8

    iget-object v5, v10, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    :cond_1c8
    sget-object v5, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    iget v11, v10, Laurabuyfix/VariantHub$VerCand;->kind:I

    aget-object v5, v5, v11

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    iget-wide v11, v10, Laurabuyfix/VariantHub$VerCand;->durMs:J

    const-wide/16 v14, 0x0

    cmp-long v5, v11, v14

    if-lez v5, :cond_1e5

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v10, Laurabuyfix/VariantHub$VerCand;->durMs:J

    invoke-static {v11, v12}, Laurabuyfix/VariantHub;->formatDur(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    :cond_1e5
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v5, -0x82876e

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v11, 0x0

    invoke-static {v0, v4, v9, v5, v11}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v12, 0x40800000    # 4.0f

    .line 472
    invoke-static {v0, v12}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v11, v12, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 473
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    new-instance v4, Laurabuyfix/VariantHub$6;

    move-object/from16 v12, p2

    invoke-direct {v4, v10, v12}, Laurabuyfix/VariantHub$6;-><init>(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 480
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v12, v5

    move v4, v11

    const/4 v5, 0x1

    move v11, v9

    const/4 v9, 0x5

    goto/16 :goto_c1

    :goto_213
    add-int/lit8 v7, v7, 0x1

    move v4, v11

    const/4 v5, 0x1

    const/4 v9, 0x5

    goto/16 :goto_3e

    :cond_21a
    return-void
.end method

.method public static renderVariantRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    .registers 30

    move-object/from16 v0, p12

    if-nez v0, :cond_5

    return-void

    .line 108
    :cond_5
    :try_start_5
    invoke-static {}, Laurabuyfix/VariantHub;->ensureRowMethod()V

    .line 109
    sget-object v1, Laurabuyfix/VariantHub;->sRowMethod:Ljava/lang/reflect/Method;

    if-nez v1, :cond_d

    return-void

    .line 117
    :cond_d
    new-instance v14, Laurabuyfix/VariantHub$1;

    move-object v1, v14

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move-object/from16 v8, p6

    move/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p12

    move/from16 v12, p13

    move/from16 v13, p14

    invoke-direct/range {v1 .. v13}, Laurabuyfix/VariantHub$1;-><init>(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;II)V

    const v1, 0x6b41a01

    invoke-static {v0, v1, v14}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_2f

    goto :goto_4a

    :catchall_2f
    move-exception v0

    .line 131
    :try_start_30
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
    :try_end_4a
    .catchall {:try_start_30 .. :try_end_4a} :catchall_4a

    :catchall_4a
    :goto_4a
    return-void
.end method

.method private static searchAll(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;"
        }
    .end annotation

    .line 634
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p2}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 635
    new-instance p3, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x3

    invoke-direct {p3, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 637
    invoke-static {p0}, Laurabuyfix/VariantHub;->stripTags(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 638
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 640
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Laurabuyfix/VariantHub$8;

    invoke-direct {v0, p0, p2, p3}, Laurabuyfix/VariantHub$8;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V

    const-string v1, "var-qq"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 643
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/VariantHub$9;

    invoke-direct {v1, p0, p2, p3}, Laurabuyfix/VariantHub$9;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V

    const-string v2, "var-ncm"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 646
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Laurabuyfix/VariantHub$10;

    invoke-direct {v2, p0, p2, p3}, Laurabuyfix/VariantHub$10;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V

    const-string p0, "var-kg"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 650
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 651
    :try_start_58
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v0, 0x7

    invoke-virtual {p3, v0, v1, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_5f
    .catchall {:try_start_58 .. :try_end_5f} :catchall_5f

    .line 652
    :catchall_5f
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static searchKugou(Ljava/lang/String;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://mobilecdn.kugou.com/api/v3/search/song?format=json&keyword="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "UTF-8"

    .line 731
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&page=1&pagesize=15"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x1194

    .line 732
    const-string v1, "http://www.kugou.com/"

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 733
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_36

    .line 734
    const-string v0, "info"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_37

    :cond_36
    move-object p0, v2

    :goto_37
    if-nez p0, :cond_3a

    return-void

    :cond_3a
    const/4 v0, 0x0

    .line 736
    :goto_3b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_ad

    .line 737
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_48

    goto :goto_aa

    .line 739
    :cond_48
    const-string v3, "hash"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 740
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_5b

    goto :goto_aa

    .line 741
    :cond_5b
    new-instance v5, Laurabuyfix/VariantHub$VerCand;

    invoke-direct {v5, v2}, Laurabuyfix/VariantHub$VerCand;-><init>(Laurabuyfix/VariantHub$1;)V

    .line 742
    const-string v6, "kugou"

    iput-object v6, v5, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    .line 743
    iput-object v3, v5, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    .line 744
    const-string v3, "album_audio_id"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/VariantHub$VerCand;->albumAudioId:Ljava/lang/String;

    .line 745
    const-string v3, "songname"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    .line 746
    const-string v3, "singername"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    .line 747
    const-string v3, "album_name"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    .line 748
    const-string v3, "duration"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v3, v6

    iput-wide v3, v5, Laurabuyfix/VariantHub$VerCand;->durMs:J

    .line 749
    iget-object v1, v5, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_aa

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_aa
    :goto_aa
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_ad
    return-void
.end method

.method private static searchNcm(Ljava/lang/String;Ljava/util/List;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://music.163.com/api/cloudsearch/pc?s="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "UTF-8"

    .line 697
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&type=1&limit=15"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x1194

    .line 698
    const-string v1, "https://music.163.com/"

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 699
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_36

    .line 700
    const-string v0, "songs"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_37

    :cond_36
    move-object p0, v2

    :goto_37
    if-nez p0, :cond_3a

    return-void

    :cond_3a
    const/4 v0, 0x0

    move v1, v0

    .line 702
    :goto_3c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_d4

    .line 703
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_4a

    goto/16 :goto_d0

    .line 705
    :cond_4a
    const-string v4, "id"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-gtz v4, :cond_58

    goto/16 :goto_d0

    .line 707
    :cond_58
    new-instance v4, Laurabuyfix/VariantHub$VerCand;

    invoke-direct {v4, v2}, Laurabuyfix/VariantHub$VerCand;-><init>(Laurabuyfix/VariantHub$1;)V

    .line 708
    const-string v9, "netease"

    iput-object v9, v4, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    .line 709
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    .line 710
    const-string v7, "name"

    const-string v8, ""

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    .line 711
    const-string v9, "ar"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 712
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v9, :cond_a5

    move v11, v0

    .line 714
    :goto_83
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_a5

    .line 715
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_90

    goto :goto_a2

    .line 717
    :cond_90
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-lez v13, :cond_9b

    const-string v13, "/"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 718
    :cond_9b
    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_a2
    add-int/lit8 v11, v11, 0x1

    goto :goto_83

    .line 721
    :cond_a5
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    .line 722
    const-string v9, "al"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_bb

    .line 723
    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_bb
    iput-object v8, v4, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    .line 724
    const-string v7, "dt"

    invoke-virtual {v3, v7, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v4, Laurabuyfix/VariantHub$VerCand;->durMs:J

    .line 725
    iget-object v3, v4, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d0

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d0
    :goto_d0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3c

    :cond_d4
    return-void
.end method

.method private static searchQq(Ljava/lang/String;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Laurabuyfix/VariantHub$VerCand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&w="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "UTF-8"

    .line 657
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&p=1&n=15&cr=1"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 660
    :try_start_1a
    const-string v1, "aurabuyfix.Bridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCookie"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 661
    const-string v2, "https://y.qq.com"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 662
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_3d

    check-cast v1, Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_1a .. :try_end_3c} :catchall_3d

    goto :goto_3e

    :catchall_3d
    :cond_3d
    move-object v1, v0

    :goto_3e
    const/16 v2, 0x1194

    .line 664
    const-string v3, "https://y.qq.com/"

    invoke-static {p0, v2, v3, v1}, Laurabuyfix/HubEnv;->httpGetString(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 665
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_5a

    .line 666
    const-string v1, "song"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_5b

    :cond_5a
    move-object p0, v0

    :goto_5b
    if-eqz p0, :cond_64

    .line 667
    const-string v1, "list"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_65

    :cond_64
    move-object p0, v0

    :goto_65
    if-nez p0, :cond_68

    return-void

    :cond_68
    const/4 v1, 0x0

    move v2, v1

    .line 669
    :goto_6a
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_103

    .line 670
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_78

    goto/16 :goto_ff

    .line 672
    :cond_78
    const-string v4, "songmid"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 673
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_8c

    goto/16 :goto_ff

    .line 674
    :cond_8c
    new-instance v6, Laurabuyfix/VariantHub$VerCand;

    invoke-direct {v6, v0}, Laurabuyfix/VariantHub$VerCand;-><init>(Laurabuyfix/VariantHub$1;)V

    .line 675
    const-string v7, "qqmusic"

    iput-object v7, v6, Laurabuyfix/VariantHub$VerCand;->source:Ljava/lang/String;

    .line 676
    iput-object v4, v6, Laurabuyfix/VariantHub$VerCand;->id:Ljava/lang/String;

    .line 677
    const-string v4, "songname"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    .line 678
    const-string v4, "singer"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 679
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v4, :cond_d5

    move v8, v1

    .line 681
    :goto_b1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_d5

    .line 682
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_be

    goto :goto_d2

    .line 684
    :cond_be
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_c9

    const-string v10, "/"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    :cond_c9
    const-string v10, "name"

    invoke-virtual {v9, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_d2
    add-int/lit8 v8, v8, 0x1

    goto :goto_b1

    .line 688
    :cond_d5
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/VariantHub$VerCand;->artist:Ljava/lang/String;

    .line 689
    const-string v4, "albumname"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Laurabuyfix/VariantHub$VerCand;->album:Ljava/lang/String;

    .line 690
    const-string v4, "interval"

    const-wide/16 v7, 0x0

    invoke-virtual {v3, v4, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v7, 0x3e8

    mul-long/2addr v3, v7

    iput-wide v3, v6, Laurabuyfix/VariantHub$VerCand;->durMs:J

    .line 691
    iget-object v3, v6, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_ff

    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ff
    :goto_ff
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6a

    :cond_103
    return-void
.end method

.method private static setFieldSafe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 626
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 627
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method public static showDialog()V
    .registers 3

    .line 164
    new-instance v0, Laurabuyfix/VariantHub$2;

    invoke-direct {v0}, Laurabuyfix/VariantHub$2;-><init>()V

    .line 168
    :try_start_5
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_13

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1a

    .line 169
    :cond_13
    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_17

    goto :goto_1a

    .line 171
    :catchall_17
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_1a
    return-void
.end method

.method private static showDialogInner()V
    .registers 17

    .line 177
    const-string v1, "\u627e\u8fd9\u9996\u6b4c\u7684\u5176\u4ed6\u7248\u672c"

    const-string v2, "\u6253\u5f00\u7248\u672c\u5217\u8868\u5931\u8d25"

    const-string v3, "VariantHub"

    const-string v0, " \u00b7 "

    :try_start_8
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    if-eq v4, v5, :cond_24

    .line 178
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Laurabuyfix/VariantHub$3;

    invoke-direct {v1}, Laurabuyfix/VariantHub$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_173

    return-void

    .line 185
    :cond_24
    :try_start_24
    invoke-static {}, Laurabuyfix/VariantHub;->findUsableActivity()Landroid/app/Activity;

    move-result-object v5
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_2b

    if-eqz v5, :cond_2b

    goto :goto_2c

    :catchall_2b
    :cond_2b
    const/4 v5, 0x0

    :goto_2c
    if-nez v5, :cond_38

    .line 189
    :try_start_2e
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v6

    if-eqz v6, :cond_38

    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v5
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_38

    :catchall_38
    :cond_38
    move-object v14, v5

    if-nez v14, :cond_46

    .line 192
    :try_start_3b
    const-string v0, "showDialogInner: ctx is null"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    const-string v0, "\u8bf7\u5148\u6253\u5f00\u64ad\u653e\u754c\u9762\u518d\u67e5\u770b\u5176\u4ed6\u7248\u672c"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    .line 197
    :cond_46
    invoke-static {}, Laurabuyfix/VariantHub;->currentSongInfo()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_168

    .line 198
    array-length v6, v5

    const/4 v7, 0x4

    if-ge v6, v7, :cond_52

    goto/16 :goto_168

    :cond_52
    const/4 v6, 0x0

    .line 203
    aget-object v7, v5, v6

    const/4 v8, 0x1

    aget-object v9, v5, v8

    const/4 v10, 0x2

    aget-object v10, v5, v10
    :try_end_5b
    .catchall {:try_start_3b .. :try_end_5b} :catchall_173

    const/4 v11, 0x3

    .line 205
    :try_start_5c
    aget-object v5, v5, v11

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_62
    .catchall {:try_start_5c .. :try_end_62} :catchall_63

    goto :goto_65

    :catchall_63
    const-wide/16 v11, 0x0

    .line 207
    :goto_65
    :try_start_65
    sget-object v5, Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;

    invoke-static {v7, v10, v6}, Laurabuyfix/VariantHub;->classify(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v10

    aget-object v5, v5, v10

    .line 209
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 211
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/4 v4, -0x1

    invoke-direct {v13, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v16

    if-lez v16, :cond_9a

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9c

    :cond_9a
    const-string v0, ""

    :goto_9c
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u5f53\u524d\u5224\u5b9a\u4e3a\uff1a"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v5, 0x41480000    # 12.5f

    const v8, -0x82876e

    invoke-static {v14, v0, v5, v8, v6}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v5, 0x41400000    # 12.0f

    .line 216
    invoke-static {v14, v5}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v14, v6}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v14, v5}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v14, v6}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v13, v8, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 217
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v6, -0x80906

    .line 218
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 219
    invoke-static {v14, v6}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 220
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    const-string v0, "\u6b63\u5728\u4ece QQ\u97f3\u4e50\u3001\u7f51\u6613\u4e91\u3001\u9177\u72d7 \u641c\u7d22\u540c\u540d\u7248\u672c\u2026"

    const/high16 v4, 0x41500000    # 13.0f

    const v8, -0x82876e

    const/4 v13, 0x0

    invoke-static {v14, v0, v4, v8, v13}, Laurabuyfix/VariantHub;->makeText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 225
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 227
    invoke-static {v14, v5}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v4, 0x40800000    # 4.0f

    .line 228
    invoke-static {v14, v4}, Laurabuyfix/VariantHub;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 229
    invoke-virtual {v10, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 232
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v0, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_120
    .catchall {:try_start_65 .. :try_end_120} :catchall_173

    const/4 v6, 0x0

    .line 238
    :try_start_121
    invoke-static {v14, v1, v10, v5, v6}, Laurabuyfix/MotionDialogShell;->show5(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v0
    :try_end_125
    .catchall {:try_start_121 .. :try_end_125} :catchall_126

    goto :goto_12e

    :catchall_126
    move-exception v0

    move-object v8, v0

    .line 240
    :try_start_128
    const-string v0, "MotionDialogShell.show5 err"

    invoke-static {v3, v0, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_12d
    .catchall {:try_start_128 .. :try_end_12d} :catchall_173

    move-object v0, v6

    :goto_12e
    if-nez v0, :cond_13d

    .line 245
    :try_start_130
    invoke-static {v14, v1, v10, v5}, Laurabuyfix/MotionDialogShell;->show4(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v0
    :try_end_134
    .catchall {:try_start_130 .. :try_end_134} :catchall_135

    goto :goto_13d

    :catchall_135
    move-exception v0

    move-object v1, v0

    .line 247
    :try_start_137
    const-string v0, "MotionDialogShell.show4 err"

    invoke-static {v3, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v6

    :cond_13d
    :goto_13d
    if-nez v0, :cond_143

    .line 252
    invoke-static {v14, v10}, Laurabuyfix/VariantHub;->buildPlainDialog(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/app/Dialog;

    move-result-object v0

    :cond_143
    if-nez v0, :cond_14e

    .line 255
    const-string v0, "all dialog creation paths failed"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    invoke-static {v2}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_14d
    .catchall {:try_start_137 .. :try_end_14d} :catchall_173

    return-void

    .line 266
    :cond_14e
    :try_start_14e
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v1
    :try_end_152
    .catchall {:try_start_14e .. :try_end_152} :catchall_153

    goto :goto_154

    :catchall_153
    move-object v1, v6

    :goto_154
    if-nez v1, :cond_15a

    .line 267
    :try_start_156
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 269
    :cond_15a
    new-instance v5, Laurabuyfix/VariantHub$4;

    move-object v6, v5

    move-object v8, v9

    move-wide v9, v11

    move-object v11, v0

    move-object v12, v4

    invoke-direct/range {v6 .. v14}, Laurabuyfix/VariantHub$4;-><init>(Ljava/lang/String;Ljava/lang/String;JLandroid/app/Dialog;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-interface {v1, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_17c

    .line 199
    :cond_168
    :goto_168
    const-string v0, "currentSongInfo invalid"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const-string v0, "\u672a\u83b7\u53d6\u5230\u5f53\u524d\u6b4c\u66f2\u4fe1\u606f"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_172
    .catchall {:try_start_156 .. :try_end_172} :catchall_173

    return-void

    :catchall_173
    move-exception v0

    .line 297
    const-string v1, "showDialogInner failed"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 298
    :try_start_179
    invoke-static {v2}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_17c
    .catchall {:try_start_179 .. :try_end_17c} :catchall_17c

    :catchall_17c
    :goto_17c
    return-void
.end method

.method private static strField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 889
    const-string v0, ""

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 890
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 891
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_15

    check-cast p0, Ljava/lang/String;
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_15

    move-object v0, p0

    :catchall_15
    :cond_15
    return-object v0
.end method

.method private static stripTags(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 767
    const-string p0, ""

    return-object p0

    .line 768
    :cond_5
    sget-object v0, Laurabuyfix/VariantHub;->P_BRACKET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 769
    const-string v1, "\\s+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static titleRelated(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 783
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_47

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_47

    .line 784
    :cond_e
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_16

    return v2

    .line 785
    :cond_16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v0, v3, :cond_22

    move-object v0, p0

    goto :goto_23

    :cond_22
    move-object v0, p1

    .line 786
    :goto_23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v3, v4, :cond_2e

    move-object p0, p1

    .line 787
    :cond_2e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v3, 0x2

    if-lt p1, v3, :cond_47

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    mul-int/2addr p1, v3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt p1, v3, :cond_47

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_47

    move v1, v2

    :cond_47
    :goto_47
    return v1
.end method
