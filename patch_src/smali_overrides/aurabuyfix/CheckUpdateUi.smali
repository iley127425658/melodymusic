.class public final Laurabuyfix/CheckUpdateUi;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"


# static fields
.field private static final C_ACCENT:I = -0xb4b9a2

.field private static final C_ACCENT_DARK:I = -0xd9ddc8

.field private static final C_ACCENT_SOFT:I = -0xf110a

.field private static final C_BG:I = -0x40601

.field private static final C_BORDER:I = -0x191d10

.field private static final C_BTN_BG:I = -0xf110a

.field private static final C_CARD:I = -0x1

.field private static final C_GREEN:I = -0xb4b9a2

.field private static final C_RED:I = -0xb4b9a2

.field private static final C_SUB:I = -0x82876e

.field private static final C_TEXT:I = -0xd9ddc8

.field private static final GROUP_KEY:I = 0x4d4d5551

.field private static sActiveDownloadId:J

.field private static sActiveRepo:Ljava/lang/String;

.field private static sDialog:Landroid/app/Dialog;

.field private static sHandler:Landroid/os/Handler;

.field private static sInstallAutoFired:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/CheckUpdateUi;->sHandler:Landroid/os/Handler;

    const-wide/16 v0, -0x1

    .line 47
    sput-wide v0, Laurabuyfix/CheckUpdateUi;->sActiveDownloadId:J

    .line 48
    const-string v0, "iley127425658"

    sput-object v0, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    const/4 v0, 0x0

    .line 49
    sput-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->buildPillButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/app/Dialog;
    .locals 1

    .line 30
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$1000(J)Ljava/lang/String;
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->mb(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 30
    sput-object p0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1100()Z
    .locals 1

    .line 30
    sget-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return v0
.end method

.method static synthetic access$1102(Z)Z
    .locals 0

    .line 30
    sput-boolean p0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return p0
.end method

.method static synthetic access$1200(Landroid/content/Context;Landroid/widget/LinearLayout;J)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/CheckUpdateUi;->doInstall(Landroid/content/Context;Landroid/widget/LinearLayout;J)V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/CheckUpdateUi;->showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/widget/LinearLayout;)V
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$1500(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 30
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Landroid/content/Context;I)Landroid/view/View;
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 30
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Landroid/app/Dialog;)Z
    .locals 0

    .line 30
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->alive(Landroid/app/Dialog;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$402(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    sput-object p0, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showUpdateAvailable(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showLatest(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/content/Context;I)I
    .locals 0

    .line 30
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$900(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 30
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->beginDownload(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method private static alive(Landroid/app/Dialog;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 219
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static beginDownload(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 10

    .line 379
    :try_start_0
    invoke-static {p0, p2}, Laurabuyfix/GhUpdater;->startDownload(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 384
    sput-wide v3, Laurabuyfix/CheckUpdateUi;->sActiveDownloadId:J

    const/4 v0, 0x0

    .line 385
    sput-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    .line 388
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 389
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u4e0b\u8f7d "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p2, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    const v5, -0xd9ddc8

    invoke-static {p0, v1, v2, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 390
    invoke-virtual {v7, v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 391
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    new-instance v6, Landroid/widget/ProgressBar;

    const v1, 0x1010078

    invoke-direct {v6, p0, v2, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v1, 0x64

    .line 394
    invoke-virtual {v6, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 395
    invoke-virtual {v6, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 396
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x8

    .line 397
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x12

    .line 398
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v1, 0xc

    .line 399
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 400
    invoke-virtual {p1, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "0%   \u00b7   0.0 / "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v8, p2, Laurabuyfix/GhUpdater$Info;->apkSize:J

    invoke-static {v8, v9}, Laurabuyfix/CheckUpdateUi;->mb(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " MB"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v8, 0x41500000    # 13.0f

    invoke-static {p0, v0, v8, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 403
    invoke-virtual {p1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v0, 0x41380000    # 11.5f

    const v5, -0x82876e

    .line 405
    const-string v9, "\u6b63\u5728\u540e\u53f0\u4e0b\u8f7d\u6700\u65b0\u5b89\u88c5\u5305\uff0c\u4e0b\u8f7d\u5b8c\u6210\u540e\u5c06\u81ea\u52a8\u5f39\u51fa\u5b89\u88c5\u754c\u9762\u3002"

    invoke-static {p0, v9, v0, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 406
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v5, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 408
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 409
    invoke-virtual {p1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-instance v9, Laurabuyfix/CheckUpdateUi$10;

    move-object v0, v9

    move-object v1, p1

    move-object v2, p0

    move-object v5, v6

    move-object v6, p2

    invoke-direct/range {v0 .. v8}, Laurabuyfix/CheckUpdateUi$10;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;JLandroid/widget/ProgressBar;Laurabuyfix/GhUpdater$Info;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 452
    sget-object p0, Laurabuyfix/CheckUpdateUi;->sHandler:Landroid/os/Handler;

    const-wide/16 p1, 0x1c2

    invoke-virtual {p0, v9, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catch_0
    move-exception p2

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u542f\u52a8\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method private static btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 593
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 595
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private static buildPillButton(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 4

    .line 84
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    const-string v1, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41480000    # 12.5f

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0xd9ddc8

    .line 87
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    .line 88
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    .line 89
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0xd

    .line 90
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x7

    .line 91
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 92
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 94
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xf110a

    .line 95
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x12

    .line 96
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, -0x191d10

    .line 97
    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 98
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x20

    .line 100
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 101
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 102
    new-instance p0, Laurabuyfix/CheckUpdateUi$2;

    invoke-direct {p0}, Laurabuyfix/CheckUpdateUi$2;-><init>()V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static clearBody(Landroid/widget/LinearLayout;)V
    .locals 0

    .line 215
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    return-void
.end method

.method private static doInstall(Landroid/content/Context;Landroid/widget/LinearLayout;J)V
    .locals 1

    const/4 v0, 0x0

    .line 457
    :try_start_0
    invoke-static {p0, p2, p3}, Laurabuyfix/GhUpdater;->launchInstall(Landroid/content/Context;J)V

    .line 458
    invoke-static {p0, p1, p2, p3, v0}, Laurabuyfix/CheckUpdateUi;->showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 460
    :catch_0
    invoke-static {p0, p1, p2, p3, v0}, Laurabuyfix/CheckUpdateUi;->showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V

    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 545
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

.method private static label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 554
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 555
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 556
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 557
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 549
    const-string p0, "0.0"

    return-object p0

    .line 550
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onEntryClick(Landroid/content/Context;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 116
    :cond_0
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->openDialog(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static declared-synchronized openDialog(Landroid/content/Context;)V
    .locals 11

    const-class v0, Laurabuyfix/CheckUpdateUi;

    monitor-enter v0

    .line 127
    :try_start_0
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 129
    :cond_0
    :try_start_1
    invoke-static {p0}, Laurabuyfix/GhUpdater;->initContext(Landroid/content/Context;)V

    .line 130
    sget-object v1, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 131
    monitor-exit v0

    return-void

    .line 134
    :cond_1
    :try_start_2
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 135
    sput-object v1, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    const/4 v2, 0x1

    .line 136
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 137
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 138
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 140
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x16

    .line 142
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x14

    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 143
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0x40601

    .line 144
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v5, 0x1a

    .line 145
    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 146
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 149
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 151
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 155
    :cond_2
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 157
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 158
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 159
    const-string v7, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41900000    # 18.0f

    const/4 v8, 0x2

    .line 160
    invoke-virtual {v6, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const v7, -0xd9ddc8

    .line 161
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x0

    .line 162
    invoke-virtual {v6, v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 163
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v7, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 164
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    const-string v6, "\u2715"

    const v7, -0x82876e

    invoke-static {p0, v6, v7, v5}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x41800000    # 16.0f

    .line 167
    invoke-virtual {v5, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 168
    new-instance v6, Laurabuyfix/CheckUpdateUi$3;

    invoke-direct {v6, v1}, Laurabuyfix/CheckUpdateUi$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v2, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xe

    .line 181
    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 182
    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v2, Laurabuyfix/CheckUpdateUi$4;

    invoke-direct {v2, v1}, Laurabuyfix/CheckUpdateUi$4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 198
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 199
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 201
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 202
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v5, 0x40

    .line 203
    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    sub-int/2addr v3, v5

    const/16 v5, 0x1e0

    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 204
    iput v10, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 205
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 208
    :cond_3
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 210
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 212
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

    .line 574
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 575
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    .line 576
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p1, -0xd9ddc8

    .line 577
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 578
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x11

    .line 579
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 580
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 p1, 0x18

    .line 581
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xa

    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v4, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 582
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xf110a

    .line 583
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0x16

    .line 584
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, -0x191d10

    .line 585
    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 586
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x28

    .line 587
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    if-eqz p2, :cond_0

    .line 588
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object v0
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 60
    :cond_0
    :try_start_0
    new-instance v0, Laurabuyfix/CheckUpdateUi$1;

    invoke-direct {v0, p0}, Laurabuyfix/CheckUpdateUi$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x4d4d5551    # 2.15307536E8f

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;JLaurabuyfix/GhUpdater$Info;)V
    .locals 4

    .line 465
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 p4, 0x41800000    # 16.0f

    const v0, -0xb4b9a2

    .line 466
    const-string v1, "\u5b89\u88c5\u5305\u5df2\u4e0b\u8f7d\u5b8c\u6210"

    invoke-static {p0, v1, p4, v0}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 467
    invoke-virtual {p4, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 468
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    const-string p4, "\u5982\u672a\u81ea\u52a8\u5f39\u51fa\u5b89\u88c5\u754c\u9762\u6216\u7cfb\u7edf\u62e6\u622a\u4e86\u5b89\u88c5\uff0c\u8bf7\u70b9\u51fb\u4e0b\u65b9\u300c\u7acb\u5373\u5b89\u88c5\u300d\u3002"

    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x82876e

    invoke-static {p0, p4, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p4

    .line 470
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x8

    .line 472
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 473
    invoke-virtual {p1, p4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p4, 0x10

    .line 475
    invoke-static {p0, p4}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p4

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    new-instance p4, Laurabuyfix/CheckUpdateUi$11;

    invoke-direct {p4, p0, p2, p3}, Laurabuyfix/CheckUpdateUi$11;-><init>(Landroid/content/Context;J)V

    const-string p2, "\u7acb\u5373\u5b89\u88c5"

    invoke-static {p0, p2, p4}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x0

    .line 485
    invoke-static {p0, p3}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    .line 476
    invoke-virtual {p1, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    .line 488
    const-string p4, "\u5173\u95ed"

    invoke-static {p0, p4, v1, p3}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    const/16 p3, 0x11

    .line 489
    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 490
    new-instance p3, Laurabuyfix/CheckUpdateUi$12;

    invoke-direct {p3}, Laurabuyfix/CheckUpdateUi$12;-><init>()V

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    invoke-virtual {p1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 6

    .line 500
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0xb4b9a2

    .line 501
    const-string v2, "\u6682\u65f6\u65e0\u6cd5\u83b7\u53d6\u66f4\u65b0"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 502
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 503
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    goto :goto_0

    .line 505
    :cond_0
    const-string p2, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5\u3002"

    :goto_0
    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x82876e

    invoke-static {p0, p2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    .line 506
    invoke-virtual {p2, v0, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 507
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 509
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 510
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0x12

    .line 512
    invoke-static {p0, p2}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 513
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 514
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x15

    .line 515
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 517
    const-string v2, "\u5173\u95ed"

    invoke-static {p0, v2, v1, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xe

    .line 518
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0x8

    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v2, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 519
    new-instance v1, Laurabuyfix/CheckUpdateUi$13;

    invoke-direct {v1}, Laurabuyfix/CheckUpdateUi$13;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 525
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 527
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 529
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 530
    new-instance v1, Laurabuyfix/CheckUpdateUi$14;

    invoke-direct {v1, p0, p1}, Laurabuyfix/CheckUpdateUi$14;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    const-string v2, "\u91cd\u65b0\u68c0\u67e5"

    invoke-static {p0, v2, v1}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p2, p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static showLatest(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 3

    .line 271
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 v0, 0x41880000    # 17.0f

    const v1, -0xb4b9a2

    .line 273
    const-string v2, "\u2713  \u5f53\u524d\u5df2\u662f\u6700\u65b0\u7248\u672c"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 274
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 275
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f53\u524d\u7248\u672c\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p2, Laurabuyfix/GhUpdater$Info;->currentVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u6700\u65b0\u7248\u672c\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u6765\u6e90\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\uff08GitHub Releases\uff09"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0x82876e

    invoke-static {p0, p2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 279
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 281
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 282
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0x12

    .line 284
    invoke-static {p0, p2}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    new-instance p2, Laurabuyfix/CheckUpdateUi$6;

    invoke-direct {p2}, Laurabuyfix/CheckUpdateUi$6;-><init>()V

    const-string v0, "\u5b8c\u6210"

    invoke-static {p0, v0, p2}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x0

    .line 290
    invoke-static {p0, v0}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    .line 285
    invoke-virtual {p1, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static showUpdateAvailable(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 13

    .line 294
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u53d1\u73b0\u65b0\u7248\u672c  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p2, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41880000    # 17.0f

    const v2, -0xd9ddc8

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 297
    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 298
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    iget-wide v4, p2, Laurabuyfix/GhUpdater$Info;->apkSize:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "   \u5927\u5c0f\uff1a"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p2, Laurabuyfix/GhUpdater$Info;->apkSize:J

    invoke-static {v4, v5}, Laurabuyfix/CheckUpdateUi;->mb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " MB"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 301
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5f53\u524d\u7248\u672c\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p2, Laurabuyfix/GhUpdater$Info;->currentVersion:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u7248\u672c\u6e20\u9053\uff1a"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "com.melodymusic"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u5171\u5b58\u7248"

    goto :goto_1

    :cond_1
    const-string v0, "\u4e3b\u7248"

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x82876e

    invoke-static {p0, v0, v4, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 302
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x6

    .line 304
    invoke-static {p0, v8}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 305
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0xe

    .line 310
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v10, 0xa

    invoke-static {p0, v10}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {p0, v10}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v9, v11, v12, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 311
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 312
    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v10, 0x10

    .line 313
    invoke-static {p0, v10}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 314
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    const-string v9, "\u66f4\u65b0\u5185\u5bb9"

    const/high16 v10, 0x41480000    # 12.5f

    invoke-static {p0, v9, v10, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 317
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 318
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    iget-object v2, p2, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p2, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p2, Laurabuyfix/GhUpdater$Info;->notes:Ljava/lang/String;

    goto :goto_2

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v9, "\u65b0\u7248\u672c "

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p2, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {p0, v2, v9, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v9, 0x0

    const v10, 0x3f99999a    # 1.2f

    .line 321
    invoke-virtual {v2, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 322
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 324
    new-instance v3, Laurabuyfix/CheckUpdateUi$7;

    invoke-direct {v3, p0, p0}, Laurabuyfix/CheckUpdateUi$7;-><init>(Landroid/content/Context;Landroid/content/Context;)V

    .line 332
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 333
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 335
    invoke-static {p0, v8}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 336
    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 340
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 341
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 345
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x15

    .line 346
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 347
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x12

    .line 349
    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 350
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    const-string v3, "\u7a0d\u540e"

    invoke-static {p0, v3, v5, v2}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 353
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v5, 0x8

    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    new-instance v3, Laurabuyfix/CheckUpdateUi$8;

    invoke-direct {v3}, Laurabuyfix/CheckUpdateUi$8;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 360
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 362
    const-string v2, "\u7acb\u5373\u4e0b\u8f7d"

    invoke-static {p0, v2, v1}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 363
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 365
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 366
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    new-instance v0, Laurabuyfix/CheckUpdateUi$9;

    invoke-direct {v0, p0, p1, p2}, Laurabuyfix/CheckUpdateUi$9;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static spacer(Landroid/content/Context;I)Landroid/view/View;
    .locals 3

    .line 562
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 563
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 9

    .line 223
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    .line 224
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->alive(Landroid/app/Dialog;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 226
    :cond_0
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f53\u524d\u7248\u672c\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Laurabuyfix/AppVer;->currentVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x82876e

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 228
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 231
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 232
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 233
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 235
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v3, 0x8

    .line 236
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 238
    new-instance v3, Landroid/widget/ProgressBar;

    invoke-direct {v3, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 239
    invoke-virtual {v3, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 240
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1a

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xc

    .line 241
    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 242
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41600000    # 14.0f

    const v5, -0xd9ddc8

    .line 244
    const-string v7, "\u6b63\u5728\u4ece GitHub \u68c0\u67e5\u7248\u672c\u66f4\u65b0\u2026"

    invoke-static {p0, v7, v3, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 245
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u66f4\u65b0\u6e90\uff1agithub.com/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41380000    # 11.5f

    invoke-static {p0, v0, v1, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 249
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    new-instance v0, Laurabuyfix/CheckUpdateUi$5;

    invoke-direct {v0, p1, p0}, Laurabuyfix/CheckUpdateUi$5;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {p0, v0}, Laurabuyfix/GhUpdater;->checkAsync(Landroid/content/Context;Laurabuyfix/GhUpdater$CheckCallback;)V

    return-void
.end method

.method private static textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 1

    const/high16 v0, 0x41600000    # 14.0f

    .line 568
    invoke-static {p0, p1, v0, p2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 569
    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object p0
.end method
