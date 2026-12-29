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

.field private static sDlListener:Laurabuyfix/UpdateDownloader$Listener;

.field private static sHandler:Landroid/os/Handler;

.field private static sInstallAutoFired:Z

.field private static sLastInfo:Laurabuyfix/GhUpdater$Info;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/CheckUpdateUi;->sHandler:Landroid/os/Handler;

    const-wide/16 v0, -0x1

    .line 48
    sput-wide v0, Laurabuyfix/CheckUpdateUi;->sActiveDownloadId:J

    const/4 v0, 0x0

    .line 49
    sput-object v0, Laurabuyfix/CheckUpdateUi;->sDlListener:Laurabuyfix/UpdateDownloader$Listener;

    .line 50
    sput-object v0, Laurabuyfix/CheckUpdateUi;->sLastInfo:Laurabuyfix/GhUpdater$Info;

    .line 51
    const-string v0, "iley127425658"

    sput-object v0, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    const/4 v0, 0x0

    .line 52
    sput-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 0

    .line 31
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->buildPillButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/app/Dialog;
    .locals 1

    .line 31
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->beginDownload(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$102(Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 31
    sput-object p0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1100(J)Ljava/lang/String;
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->mb(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200()Z
    .locals 1

    .line 31
    sget-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return v0
.end method

.method static synthetic access$1202(Z)Z
    .locals 0

    .line 31
    sput-boolean p0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    return p0
.end method

.method static synthetic access$1300(Landroid/content/Context;Ljava/lang/Exception;)V
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->handleInstallError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/CheckUpdateUi;->showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$1500(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/CheckUpdateUi;->showDownloadFailed(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->openReleasePage(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$1700(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 31
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300()Laurabuyfix/UpdateDownloader$Listener;
    .locals 1

    .line 31
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDlListener:Laurabuyfix/UpdateDownloader$Listener;

    return-object v0
.end method

.method static synthetic access$302(Laurabuyfix/UpdateDownloader$Listener;)Laurabuyfix/UpdateDownloader$Listener;
    .locals 0

    .line 31
    sput-object p0, Laurabuyfix/CheckUpdateUi;->sDlListener:Laurabuyfix/UpdateDownloader$Listener;

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Dialog;)Z
    .locals 0

    .line 31
    invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->alive(Landroid/app/Dialog;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$502(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    sput-object p0, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showUpdateAvailable(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showLatest(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    return-void
.end method

.method static synthetic access$800(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-static {p0, p1, p2}, Laurabuyfix/CheckUpdateUi;->showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;I)I
    .locals 0

    .line 31
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method private static alive(Landroid/app/Dialog;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 229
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

.method private static attachDownloadUi(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Z)V
    .locals 16

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    .line 393
    invoke-static/range {p1 .. p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6b63\u5728\u51c6\u5907\u4e0b\u8f7d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v11, Laurabuyfix/GhUpdater$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    const v2, -0xd9ddc8

    invoke-static {v9, v0, v1, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 395
    invoke-virtual {v6, v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 396
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    new-instance v3, Landroid/widget/ProgressBar;

    const v0, 0x1010078

    invoke-direct {v3, v9, v1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v0, 0x64

    .line 399
    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    const/4 v0, 0x0

    .line 400
    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 402
    :try_start_0
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const v1, -0xf110a

    .line 403
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    :catchall_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x8

    .line 406
    invoke-static {v9, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v7, -0x1

    invoke-direct {v1, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x12

    .line 407
    invoke-static {v9, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v5, 0xc

    .line 408
    invoke-static {v9, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 409
    invoke-virtual {v10, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "0%   \u00b7   0.0 / "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v12, v11, Laurabuyfix/GhUpdater$Info;->apkSize:J

    invoke-static {v12, v13}, Laurabuyfix/CheckUpdateUi;->mb(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " MB"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v9, v1, v5, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 412
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 414
    const-string v1, ""

    const/high16 v2, 0x41380000    # 11.5f

    const v8, -0x82876e

    invoke-static {v9, v1, v2, v8}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    .line 415
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v1, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x6

    .line 417
    invoke-static {v9, v14}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 418
    invoke-virtual {v10, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 420
    const-string v1, "\u5185\u7f6e\u591a\u6e90\u4e0b\u8f7d\u5668\u81ea\u52a8\u6d4b\u901f\u4e0e\u65ad\u70b9\u7eed\u4f20\uff0c\u5b8c\u6210\u540e\u6821\u9a8c SHA-256\u3002\u5173\u95ed\u5f39\u7a97\u540e\u4ecd\u4f1a\u540e\u53f0\u4e0b\u8f7d\u3002"

    invoke-static {v9, v1, v2, v8}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 421
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0xa

    .line 423
    invoke-static {v9, v14}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 424
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x15

    .line 428
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 429
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xe

    .line 431
    invoke-static {v9, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v13

    iput v13, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 432
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    const-string v2, "\u540e\u53f0\u4e0b\u8f7d"

    invoke-static {v9, v2, v8, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 435
    invoke-static {v9, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v9, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v9, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v9, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v2, v13, v14, v15, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    new-instance v7, Laurabuyfix/CheckUpdateUi$10;

    invoke-direct {v7}, Laurabuyfix/CheckUpdateUi$10;-><init>()V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 441
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    const-string v2, "\u53d6\u6d88\u4e0b\u8f7d"

    invoke-static {v9, v2, v8, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0xe

    .line 444
    invoke-static {v9, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v9, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v9, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v9, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v7, v8, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 445
    new-instance v2, Laurabuyfix/CheckUpdateUi$11;

    invoke-direct {v2, v6, v0}, Laurabuyfix/CheckUpdateUi$11;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    new-instance v0, Laurabuyfix/CheckUpdateUi$12;

    move-object v1, v0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object v7, v12

    move-object/from16 v8, p0

    invoke-direct/range {v1 .. v8}, Laurabuyfix/CheckUpdateUi$12;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Laurabuyfix/GhUpdater$Info;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/Context;)V

    .line 498
    sget-object v1, Laurabuyfix/CheckUpdateUi;->sDlListener:Laurabuyfix/UpdateDownloader$Listener;

    if-eqz v1, :cond_0

    invoke-static {v1}, Laurabuyfix/UpdateDownloader;->detachListener(Laurabuyfix/UpdateDownloader$Listener;)V

    .line 499
    :cond_0
    sput-object v0, Laurabuyfix/CheckUpdateUi;->sDlListener:Laurabuyfix/UpdateDownloader$Listener;

    if-eqz p3, :cond_1

    .line 502
    :try_start_1
    invoke-static {v9, v11, v0}, Laurabuyfix/UpdateDownloader;->start(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;Laurabuyfix/UpdateDownloader$Listener;)Laurabuyfix/UpdateDownloader;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u542f\u52a8\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v10, v11, v0}, Laurabuyfix/CheckUpdateUi;->showDownloadFailed(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V

    goto :goto_0

    .line 507
    :cond_1
    invoke-static {}, Laurabuyfix/UpdateDownloader;->current()Laurabuyfix/UpdateDownloader;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 508
    invoke-virtual {v1, v0}, Laurabuyfix/UpdateDownloader;->attach(Laurabuyfix/UpdateDownloader$Listener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static beginDownload(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 1

    .line 387
    sput-object p2, Laurabuyfix/CheckUpdateUi;->sLastInfo:Laurabuyfix/GhUpdater$Info;

    const/4 v0, 0x0

    .line 388
    sput-boolean v0, Laurabuyfix/CheckUpdateUi;->sInstallAutoFired:Z

    const/4 v0, 0x1

    .line 389
    invoke-static {p0, p1, p2, v0}, Laurabuyfix/CheckUpdateUi;->attachDownloadUi(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Z)V

    return-void
.end method

.method private static btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 732
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 734
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private static buildPillButton(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 4

    .line 87
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 88
    const-string v1, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41480000    # 12.5f

    .line 89
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0xd9ddc8

    .line 90
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    .line 91
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0xd

    .line 93
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x7

    .line 94
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 95
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 97
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xf110a

    .line 98
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x12

    .line 99
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, -0x191d10

    .line 100
    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 101
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x20

    .line 103
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 104
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 105
    new-instance p0, Laurabuyfix/CheckUpdateUi$2;

    invoke-direct {p0}, Laurabuyfix/CheckUpdateUi$2;-><init>()V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static clearBody(Landroid/widget/LinearLayout;)V
    .locals 0

    .line 225
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    return-void
.end method

.method private static doInstall(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;)V
    .locals 0

    .line 585
    :try_start_0
    invoke-static {p0, p2}, Laurabuyfix/UpdateDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->handleInstallError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 684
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

.method private static handleInstallError(Landroid/content/Context;Ljava/lang/Exception;)V
    .locals 3

    .line 513
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 514
    const-string v0, "NEED_INSTALL_PERM"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 515
    invoke-static {p0}, Laurabuyfix/UpdateDownloader;->openInstallPermSettings(Landroid/content/Context;)V

    .line 516
    const-string p1, "\u8bf7\u5148\u5f00\u542f\u300c\u5141\u8bb8\u5b89\u88c5\u672a\u77e5\u5e94\u7528\u300d\uff0c\u6388\u6743\u540e\u56de\u6765\u70b9\u300c\u7acb\u5373\u5b89\u88c5\u300d"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 518
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u6253\u5f00\u5b89\u88c5\u5668\u5931\u8d25\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 693
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 694
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 695
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 696
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 688
    const-string p0, "0.0"

    return-object p0

    .line 689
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

    .line 119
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

    .line 130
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

    .line 132
    :cond_0
    :try_start_1
    invoke-static {p0}, Laurabuyfix/GhUpdater;->initContext(Landroid/content/Context;)V

    .line 133
    sget-object v1, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 134
    monitor-exit v0

    return-void

    .line 137
    :cond_1
    :try_start_2
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 138
    sput-object v1, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    const/4 v2, 0x1

    .line 139
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 140
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 141
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 143
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x16

    .line 145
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

    .line 146
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0x40601

    .line 147
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v5, 0x1a

    .line 148
    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 149
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    invoke-static {v3}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 152
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 154
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 158
    :cond_2
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 160
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 161
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 162
    const-string v7, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41900000    # 18.0f

    const/4 v8, 0x2

    .line 163
    invoke-virtual {v6, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    const v7, -0xd9ddc8

    .line 164
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x0

    .line 165
    invoke-virtual {v6, v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 166
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v7, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 167
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    const-string v6, "\u2715"

    const v7, -0x82876e

    invoke-static {p0, v6, v7, v5}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v7, 0x41800000    # 16.0f

    .line 170
    invoke-virtual {v6, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 171
    new-instance v7, Laurabuyfix/CheckUpdateUi$3;

    invoke-direct {v7, v1}, Laurabuyfix/CheckUpdateUi$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 181
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 182
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v2, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xe

    .line 184
    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v2, Laurabuyfix/CheckUpdateUi$4;

    invoke-direct {v2, v1}, Laurabuyfix/CheckUpdateUi$4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 204
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 205
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 207
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 208
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v6, 0x40

    .line 209
    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    sub-int/2addr v3, v6

    const/16 v6, 0x1e0

    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 210
    iput v10, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 211
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 214
    :cond_3
    invoke-static {}, Laurabuyfix/UpdateDownloader;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Laurabuyfix/CheckUpdateUi;->sLastInfo:Laurabuyfix/GhUpdater$Info;

    if-eqz v1, :cond_4

    .line 215
    invoke-static {p0, v4, v1, v5}, Laurabuyfix/CheckUpdateUi;->attachDownloadUi(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Z)V

    goto :goto_0

    .line 217
    :cond_4
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->startCheckUi(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 220
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 222
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static openReleasePage(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)V
    .locals 3

    const-string v0, "https://github.com/"

    if-eqz p1, :cond_0

    .line 524
    :try_start_0
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->htmlUrl:Ljava/lang/String;

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 525
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    :cond_1
    if-eqz p1, :cond_2

    .line 526
    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 527
    iget-object p1, p1, Laurabuyfix/GhUpdater$Info;->repoFullName:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string p1, "iley127425658/MelodyMusic"

    .line 528
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/releases"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 530
    :cond_3
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    .line 531
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 532
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 534
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u6d4f\u89c8\u5668\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_3
    return-void
.end method

.method private static primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

    .line 713
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 714
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    .line 715
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p1, -0xd9ddc8

    .line 716
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 717
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x11

    .line 718
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 719
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 p1, 0x18

    .line 720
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

    .line 721
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xf110a

    .line 722
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0x16

    .line 723
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, -0x191d10

    .line 724
    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 725
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x28

    .line 726
    invoke-static {p0, p1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    if-eqz p2, :cond_0

    .line 727
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object v0
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 63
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

.method private static showDownloadFailed(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;Ljava/lang/String;)V
    .locals 8

    .line 539
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0xb4b9a2

    .line 540
    const-string v2, "\u4e0b\u8f7d\u672a\u5b8c\u6210"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 541
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 542
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_0

    .line 544
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "\u7f51\u7edc\u4e2d\u65ad\u6216\u670d\u52a1\u5668\u54cd\u5e94\u5f02\u5e38\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    :goto_0
    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x82876e

    invoke-static {p0, p3, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p3

    const/4 v0, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    .line 545
    invoke-virtual {p3, v0, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 546
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    .line 548
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 549
    invoke-virtual {p1, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p3, 0x10

    .line 551
    invoke-static {p0, p3}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    new-instance p3, Laurabuyfix/CheckUpdateUi$13;

    invoke-direct {p3, p0, p2}, Laurabuyfix/CheckUpdateUi$13;-><init>(Landroid/content/Context;Laurabuyfix/GhUpdater$Info;)V

    const-string v0, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00\u53d1\u5e03\u9875"

    invoke-static {p0, v0, p3}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p3

    const/4 v0, 0x0

    .line 556
    invoke-static {p0, v0}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 552
    invoke-virtual {p1, p3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 558
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x15

    .line 560
    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 561
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 563
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 564
    const-string v5, "\u5173\u95ed"

    invoke-static {p0, v5, v1, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xe

    .line 565
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x8

    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v5, v7, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 566
    new-instance v1, Laurabuyfix/CheckUpdateUi$14;

    invoke-direct {v1}, Laurabuyfix/CheckUpdateUi$14;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 571
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 574
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 575
    new-instance v1, Laurabuyfix/CheckUpdateUi$15;

    invoke-direct {v1, p0, p1, p2}, Laurabuyfix/CheckUpdateUi$15;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    const-string p2, "\u91cd\u8bd5\u4e0b\u8f7d"

    invoke-static {p0, p2, v1}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p3, p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 580
    invoke-virtual {p1, p3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static showDownloadedActions(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/io/File;Laurabuyfix/GhUpdater$Info;)V
    .locals 4

    .line 589
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 p3, 0x41800000    # 16.0f

    const v0, -0xb4b9a2

    .line 590
    const-string v1, "\u5b89\u88c5\u5305\u5df2\u4e0b\u8f7d\u5b8c\u6210"

    invoke-static {p0, v1, p3, v0}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 591
    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 592
    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 593
    const-string p3, "SHA-256 \u4e0e\u5927\u5c0f\u6821\u9a8c\u5df2\u901a\u8fc7\u3002\u5982\u672a\u81ea\u52a8\u5f39\u51fa\u5b89\u88c5\u754c\u9762\u6216\u7cfb\u7edf\u62e6\u622a\u4e86\u5b89\u88c5\uff0c\u8bf7\u70b9\u51fb\u4e0b\u65b9\u300c\u7acb\u5373\u5b89\u88c5\u300d\u3002"

    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x82876e

    invoke-static {p0, p3, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p3

    .line 594
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x8

    .line 596
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 597
    invoke-virtual {p1, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p3, 0x10

    .line 599
    invoke-static {p0, p3}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    new-instance p3, Laurabuyfix/CheckUpdateUi$16;

    invoke-direct {p3, p0, p2}, Laurabuyfix/CheckUpdateUi$16;-><init>(Landroid/content/Context;Ljava/io/File;)V

    const-string p2, "\u7acb\u5373\u5b89\u88c5"

    invoke-static {p0, p2, p3}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x0

    .line 609
    invoke-static {p0, p3}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 600
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    .line 612
    const-string v0, "\u5b8c\u6210"

    invoke-static {p0, v0, v1, p3}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    const/16 p3, 0x11

    .line 613
    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 614
    new-instance p3, Laurabuyfix/CheckUpdateUi$17;

    invoke-direct {p3}, Laurabuyfix/CheckUpdateUi$17;-><init>()V

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 620
    invoke-virtual {p1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static showError(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 10

    .line 624
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0xb4b9a2

    .line 625
    const-string v2, "\u6682\u65f6\u65e0\u6cd5\u83b7\u53d6\u66f4\u65b0"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 626
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 627
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    goto :goto_0

    .line 629
    :cond_0
    const-string p2, "\u7f51\u7edc\u8bf7\u6c42\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5\u3002"

    :goto_0
    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x82876e

    invoke-static {p0, p2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    .line 630
    invoke-virtual {p2, v0, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 631
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 633
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 634
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0x12

    .line 636
    invoke-static {p0, p2}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 638
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x15

    .line 639
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 641
    const-string v4, "\u5173\u95ed"

    invoke-static {p0, v4, v1, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0xe

    .line 642
    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0x8

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v4, v6, v8, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 643
    new-instance v5, Laurabuyfix/CheckUpdateUi$18;

    invoke-direct {v5}, Laurabuyfix/CheckUpdateUi$18;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 649
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 651
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 653
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 654
    new-instance v3, Laurabuyfix/CheckUpdateUi$19;

    invoke-direct {v3, p0, p1}, Laurabuyfix/CheckUpdateUi$19;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    const-string v5, "\u91cd\u65b0\u68c0\u67e5"

    invoke-static {p0, v5, v3}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "https://github.com/"

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Laurabuyfix/CheckUpdateUi;->sActiveRepo:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/releases"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 663
    invoke-static {p0, v2}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    const-string v2, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00\u53d1\u5e03\u9875"

    invoke-static {p0, v2, v1, v0}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    .line 665
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 666
    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v0, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 667
    new-instance v0, Laurabuyfix/CheckUpdateUi$20;

    invoke-direct {v0, p2, p0}, Laurabuyfix/CheckUpdateUi$20;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 676
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static showLatest(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 3

    .line 281
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    const/high16 v0, 0x41880000    # 17.0f

    const v1, -0xb4b9a2

    .line 283
    const-string v2, "\u2713  \u5f53\u524d\u5df2\u662f\u6700\u65b0\u7248\u672c"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 284
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 285
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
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

    .line 289
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 291
    invoke-static {p0, v1}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 292
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p2, 0x12

    .line 294
    invoke-static {p0, p2}, Laurabuyfix/CheckUpdateUi;->spacer(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 295
    new-instance p2, Laurabuyfix/CheckUpdateUi$6;

    invoke-direct {p2}, Laurabuyfix/CheckUpdateUi$6;-><init>()V

    const-string v0, "\u5b8c\u6210"

    invoke-static {p0, v0, p2}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x0

    .line 300
    invoke-static {p0, v0}, Laurabuyfix/CheckUpdateUi;->btnLp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    .line 295
    invoke-virtual {p1, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static showUpdateAvailable(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V
    .locals 13

    .line 304
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 306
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

    .line 307
    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 308
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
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

    .line 311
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

    .line 312
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x6

    .line 314
    invoke-static {p0, v8}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 315
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 319
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0xe

    .line 320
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

    .line 321
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 322
    invoke-virtual {v9, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v10, 0x10

    .line 323
    invoke-static {p0, v10}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 324
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 326
    const-string v9, "\u66f4\u65b0\u5185\u5bb9"

    const/high16 v10, 0x41480000    # 12.5f

    invoke-static {p0, v9, v10, v2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 327
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 328
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 330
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

    .line 331
    invoke-virtual {v2, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 332
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 334
    new-instance v3, Laurabuyfix/CheckUpdateUi$7;

    invoke-direct {v3, p0, p0}, Laurabuyfix/CheckUpdateUi$7;-><init>(Landroid/content/Context;Landroid/content/Context;)V

    .line 342
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 343
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 345
    invoke-static {p0, v8}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 346
    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 350
    invoke-static {p0, v4}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 351
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 355
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x15

    .line 356
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 357
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x12

    .line 359
    invoke-static {p0, v6}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 360
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    const-string v3, "\u7a0d\u540e"

    invoke-static {p0, v3, v5, v2}, Laurabuyfix/CheckUpdateUi;->textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 363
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

    .line 364
    new-instance v3, Laurabuyfix/CheckUpdateUi$8;

    invoke-direct {v3}, Laurabuyfix/CheckUpdateUi$8;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    const-string v2, "\u7acb\u5373\u4e0b\u8f7d"

    invoke-static {p0, v2, v1}, Laurabuyfix/CheckUpdateUi;->primaryButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 373
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 375
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 376
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    new-instance v0, Laurabuyfix/CheckUpdateUi$9;

    invoke-direct {v0, p0, p1, p2}, Laurabuyfix/CheckUpdateUi$9;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Laurabuyfix/GhUpdater$Info;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static spacer(Landroid/content/Context;I)Landroid/view/View;
    .locals 3

    .line 701
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 702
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

    .line 233
    sget-object v0, Laurabuyfix/CheckUpdateUi;->sDialog:Landroid/app/Dialog;

    .line 234
    invoke-static {v0}, Laurabuyfix/CheckUpdateUi;->alive(Landroid/app/Dialog;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 236
    :cond_0
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->clearBody(Landroid/widget/LinearLayout;)V

    .line 237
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

    .line 238
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 242
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 243
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 245
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v3, 0x8

    .line 246
    invoke-static {p0, v3}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 248
    new-instance v3, Landroid/widget/ProgressBar;

    invoke-direct {v3, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 249
    invoke-virtual {v3, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 250
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1a

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xc

    .line 251
    invoke-static {p0, v7}, Laurabuyfix/CheckUpdateUi;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 252
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41600000    # 14.0f

    const v5, -0xd9ddc8

    .line 254
    const-string v7, "\u6b63\u5728\u4ece GitHub \u68c0\u67e5\u7248\u672c\u66f4\u65b0\u2026"

    invoke-static {p0, v7, v3, v5}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 255
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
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

    .line 259
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    new-instance v0, Laurabuyfix/CheckUpdateUi$5;

    invoke-direct {v0, p1, p0}, Laurabuyfix/CheckUpdateUi$5;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-static {p0, v0}, Laurabuyfix/GhUpdater;->checkAsync(Landroid/content/Context;Laurabuyfix/GhUpdater$CheckCallback;)V

    return-void
.end method

.method private static textAction(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 1

    const/high16 v0, 0x41600000    # 14.0f

    .line 707
    invoke-static {p0, p1, v0, p2}, Laurabuyfix/CheckUpdateUi;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 708
    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object p0
.end method
