.class public Laurabuyfix/BuySnapshot;
.super Ljava/lang/Object;
.source "BuySnapshot.java"


# static fields
.field private static sCapturing:Z

.field private static sShot:Landroid/graphics/Bitmap;

.field private static sShotDark:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 18
    sput-boolean p0, Laurabuyfix/BuySnapshot;->sCapturing:Z

    return p0
.end method

.method static synthetic access$102(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 18
    sput-object p0, Laurabuyfix/BuySnapshot;->sShot:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 18
    sput-boolean p0, Laurabuyfix/BuySnapshot;->sShotDark:Z

    return p0
.end method

.method public static capture(Landroid/view/ViewGroup;)V
    .locals 6

    if-eqz p0, :cond_4

    const/4 v0, 0x0

    .line 44
    :try_start_0
    sget-boolean v1, Laurabuyfix/BuySnapshot;->sCapturing:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 46
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_3

    .line 47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    .line 51
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 52
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 53
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 54
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v2, :cond_3

    if-gtz v1, :cond_2

    goto :goto_0

    .line 56
    :cond_2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const/4 v4, 0x1

    .line 57
    sput-boolean v4, Laurabuyfix/BuySnapshot;->sCapturing:Z

    .line 58
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v0, v0, v2, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Laurabuyfix/BuySnapshot$1;

    invoke-direct {v1, p0, v3}, Laurabuyfix/BuySnapshot$1;-><init>(Landroid/app/Activity;Landroid/graphics/Bitmap;)V

    new-instance p0, Landroid/os/Handler;

    .line 74
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 58
    invoke-static {v4, v5, v3, v1, p0}, Landroid/view/PixelCopy;->request(Landroid/view/Window;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 76
    :catchall_0
    sput-boolean v0, Laurabuyfix/BuySnapshot;->sCapturing:Z

    :cond_4
    :goto_1
    return-void
.end method

.method public static makeMask(Landroid/app/Activity;IZ)Landroid/view/View;
    .locals 2

    .line 26
    :try_start_0
    sget-object v0, Laurabuyfix/BuySnapshot;->sShot:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 27
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    sget-boolean v1, Laurabuyfix/BuySnapshot;->sShotDark:Z

    if-ne v1, p2, :cond_0

    .line 28
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 29
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 30
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 31
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    .line 36
    :catchall_0
    :cond_0
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-object p2
.end method
