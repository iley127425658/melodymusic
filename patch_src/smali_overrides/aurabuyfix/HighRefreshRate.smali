.class public final Laurabuyfix/HighRefreshRate;
.super Ljava/lang/Object;
.source "HighRefreshRate.java"


# static fields
.field public static final PREF_KEY:Ljava/lang/String; = "high_refresh_rate_enabled"

.field private static volatile lastApplied:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTo(Landroid/app/Activity;)V
    .locals 14

    if-nez p0, :cond_0

    return-void

    .line 30
    :cond_0
    invoke-static {}, Laurabuyfix/HighRefreshRate;->enabled()Z

    move-result v0

    .line 31
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 32
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v0, :cond_3

    .line 34
    sget-boolean p0, Laurabuyfix/HighRefreshRate;->lastApplied:Z

    if-nez p0, :cond_1

    iget p0, v2, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    cmpl-float p0, p0, v3

    if-nez p0, :cond_1

    iget p0, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-eqz p0, :cond_2

    .line 35
    :cond_1
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 36
    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 37
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 38
    sput-boolean v4, Laurabuyfix/HighRefreshRate;->lastApplied:Z

    :cond_2
    return-void

    .line 43
    :cond_3
    :try_start_0
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    if-eqz p0, :cond_4

    .line 44
    invoke-virtual {p0, v4}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_5

    return-void

    .line 46
    :cond_5
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 48
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v6

    goto :goto_1

    .line 50
    :cond_6
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 51
    invoke-virtual {p0, v5}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 52
    iget v6, v5, Landroid/graphics/Point;->x:I

    iget v5, v5, Landroid/graphics/Point;->y:I

    move v13, v6

    move v6, v5

    move v5, v13

    .line 57
    :goto_1
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    array-length v7, p0

    const/4 v8, 0x0

    move v9, v4

    :goto_2
    if-ge v9, v7, :cond_9

    aget-object v10, p0, v9

    .line 58
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v11

    if-ne v11, v5, :cond_8

    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v11

    if-eq v11, v6, :cond_7

    goto :goto_3

    .line 59
    :cond_7
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v11

    const/high16 v12, 0x42700000    # 60.0f

    cmpl-float v11, v11, v12

    if-ltz v11, :cond_8

    invoke-virtual {v10}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v11

    const/high16 v12, 0x43700000    # 240.0f

    cmpg-float v11, v11, v12

    if-gtz v11, :cond_8

    invoke-virtual {v10}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v11

    cmpl-float v11, v11, v3

    if-lez v11, :cond_8

    .line 60
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    move-object v8, v10

    :cond_8
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_9
    if-eqz v8, :cond_b

    .line 66
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p0

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    if-eqz v0, :cond_a

    .line 67
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p0

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v0, v3

    cmpg-float p0, p0, v0

    if-gez p0, :cond_a

    .line 68
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getModeId()I

    move-result p0

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    goto :goto_4

    .line 70
    :cond_a
    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 73
    :cond_b
    :goto_4
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 74
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v0, 0x23

    const/4 v2, 0x1

    if-lt p0, v0, :cond_c

    .line 76
    :try_start_1
    invoke-virtual {v1, v2}, Landroid/view/Window;->setFrameRateBoostOnTouchEnabled(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    :catchall_0
    :cond_c
    :try_start_2
    sput-boolean v2, Laurabuyfix/HighRefreshRate;->lastApplied:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method public static enabled()Z
    .locals 2

    .line 19
    const-string v0, "high_refresh_rate_enabled"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/HubEnv;->prefBool(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static setEnabled(Z)V
    .locals 1

    .line 23
    const-string v0, "high_refresh_rate_enabled"

    invoke-static {v0, p0}, Laurabuyfix/HubEnv;->putBool(Ljava/lang/String;Z)V

    .line 24
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 25
    invoke-static {p0}, Laurabuyfix/HighRefreshRate;->applyTo(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
