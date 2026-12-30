.class public final Laurabuyfix/VizCoverOnlyGate;
.super Ljava/lang/Object;
.source "VizCoverOnlyGate.java"


# static fields
.field private static sLastHidden:Z

.field private static sLastScanMs:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findLyricCanvas(Landroid/view/View;[I)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_7e

    .line 39
    aget v1, p1, v0

    const/16 v2, 0x1770

    if-le v1, v2, :cond_b

    goto/16 :goto_7e

    :cond_b
    const/4 v3, 0x1

    add-int/2addr v1, v3

    .line 40
    aput v1, p1, v0

    .line 42
    const-string v1, "hi5"

    if-eqz p0, :cond_1e

    :try_start_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1e

    .line 47
    :catchall_1e
    :cond_1e
    :try_start_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_5d

    .line 49
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 50
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v4, 0x3cf5c28f    # 0.03f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_5d

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 52
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 53
    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_5d

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1
    :try_end_58
    .catchall {:try_start_1e .. :try_end_58} :catchall_5d

    const/16 v4, 0x190

    if-lt v1, v4, :cond_5d

    return v3

    .line 58
    :catchall_5d
    :cond_5d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7e

    .line 59
    check-cast p0, Landroid/view/ViewGroup;

    .line 61
    :try_start_63
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    move v4, v0

    :goto_68
    if-ge v4, v1, :cond_7e

    .line 62
    aget v5, p1, v0

    if-gt v5, v2, :cond_7e

    .line 63
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_7b

    .line 64
    invoke-static {v5, p1}, Laurabuyfix/VizCoverOnlyGate;->findLyricCanvas(Landroid/view/View;[I)Z

    move-result v5
    :try_end_78
    .catchall {:try_start_63 .. :try_end_78} :catchall_7e

    if-eqz v5, :cond_7b

    return v3

    :cond_7b
    add-int/lit8 v4, v4, 0x1

    goto :goto_68

    :catchall_7e
    :cond_7e
    :goto_7e
    return v0
.end method

.method public static shouldDraw(Landroid/view/View;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 19
    :cond_4
    :try_start_4
    invoke-static {p0}, Laurabuyfix/LyricsPageGuard;->shouldHide(Landroid/view/View;)Z

    move-result v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_b

    if-eqz v1, :cond_b

    return v0

    :catchall_b
    :cond_b
    const/4 v1, 0x1

    .line 22
    :try_start_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 23
    sget-wide v4, Laurabuyfix/VizCoverOnlyGate;->sLastScanMs:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_24

    const-wide/16 v6, 0x78

    cmp-long v4, v4, v6

    if-gez v4, :cond_24

    .line 25
    sget-boolean p0, Laurabuyfix/VizCoverOnlyGate;->sLastHidden:Z

    xor-int/2addr p0, v1

    return p0

    .line 27
    :cond_24
    sput-wide v2, Laurabuyfix/VizCoverOnlyGate;->sLastScanMs:J

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object p0, v2

    .line 30
    :goto_2e
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p0, v0}, Laurabuyfix/VizCoverOnlyGate;->findLyricCanvas(Landroid/view/View;[I)Z

    move-result p0

    .line 31
    sput-boolean p0, Laurabuyfix/VizCoverOnlyGate;->sLastHidden:Z
    :try_end_38
    .catchall {:try_start_c .. :try_end_38} :catchall_3a

    xor-int/2addr p0, v1

    return p0

    :catchall_3a
    return v1
.end method
