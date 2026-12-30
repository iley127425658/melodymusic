.class public Laurabuyfix/BuyUi;
.super Ljava/lang/Object;
.source "BuyUi.java"


# static fields
.field private static final URL:Ljava/lang/String; = "https://y.qq.com/n/ryqq/profile"

.field private static sWeb:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .locals 0

    .line 22
    sput-object p0, Laurabuyfix/BuyUi;->sWeb:Landroid/webkit/WebView;

    return-object p0
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 6

    .line 28
    :try_start_0
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-static {v0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 31
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    const/high16 v2, -0x1000000

    goto :goto_1

    :cond_1
    const v2, -0x80809

    .line 33
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_2

    .line 36
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    :catchall_0
    :cond_2
    :try_start_2
    invoke-static {p0, v2, v1}, Laurabuyfix/BuySnapshot;->makeMask(Landroid/app/Activity;IZ)Landroid/view/View;

    move-result-object v1

    .line 42
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Laurabuyfix/BuyUi$1;

    invoke-direct {v3, p0, v2, v0}, Laurabuyfix/BuyUi$1;-><init>(Landroid/app/Activity;ILandroid/widget/FrameLayout;)V

    const-wide/16 v4, 0x20

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method public static teardown()V
    .locals 2

    .line 83
    :try_start_0
    sget-object v0, Laurabuyfix/BuyUi;->sWeb:Landroid/webkit/WebView;

    const/4 v1, 0x0

    .line 84
    sput-object v1, Laurabuyfix/BuyUi;->sWeb:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
