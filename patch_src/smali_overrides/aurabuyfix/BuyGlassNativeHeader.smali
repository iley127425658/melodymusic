.class public final Laurabuyfix/BuyGlassNativeHeader;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;,
        Laurabuyfix/BuyGlassNativeHeader$TabCb;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)I
    .locals 0

    .line 18
    invoke-static {p0}, Laurabuyfix/BuyGlassNativeHeader;->statusBarDp(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;F)I
    .locals 0

    .line 18
    invoke-static {p0, p1}, Laurabuyfix/BuyGlassNativeHeader;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static create(Landroid/app/Activity;Landroid/webkit/WebView;Z)Landroid/widget/FrameLayout;
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-static {p0, p1, p2, p1, v0}, Laurabuyfix/BuyGlassNativeHeader;->create(Landroid/app/Activity;Landroid/webkit/WebView;ZLandroid/view/View;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/app/Activity;Landroid/webkit/WebView;ZLandroid/view/View;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;
    .locals 6

    if-eqz p3, :cond_0

    move-object v1, p3

    goto :goto_0

    :cond_0
    move-object v1, p1

    .line 46
    :goto_0
    new-instance v4, Laurabuyfix/BuyGlassNativeHeader$1;

    invoke-direct {v4, p1}, Laurabuyfix/BuyGlassNativeHeader$1;-><init>(Landroid/webkit/WebView;)V

    const/4 v5, 0x0

    move-object v0, p0

    move v2, p2

    move-object v3, p4

    invoke-static/range {v0 .. v5}, Laurabuyfix/BuyGlassNativeHeader;->createCtl(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    move-result-object p0

    return-object p0
.end method

.method public static createCtl(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;
    .locals 8

    .line 195
    new-instance v7, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;-><init>(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)V

    return-object v7
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static statusBarDp(Landroid/content/Context;)I
    .locals 4

    .line 27
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    if-lez v0, :cond_0

    int-to-float v0, v0

    .line 30
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    const/16 p0, 0x1c

    return p0
.end method

.method public static syncPage(Landroid/widget/FrameLayout;Landroid/webkit/WebView;)V
    .locals 3

    const-string v0, "(function(){try{if(window.__auraSetTopPad)window.__auraSetTopPad("

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 200
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMinimumHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/BuyGlassNativeHeader;->topPadCssDp(Landroid/content/Context;)I

    move-result p0

    .line 202
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ");}catch(e){}})()"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static topPadCssDp(Landroid/content/Context;)I
    .locals 0

    .line 37
    invoke-static {p0}, Laurabuyfix/BuyGlassNativeHeader;->statusBarDp(Landroid/content/Context;)I

    move-result p0

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 p0, p0, 0x3a

    add-int/lit8 p0, p0, 0x2c

    add-int/lit8 p0, p0, 0xa

    return p0
.end method
