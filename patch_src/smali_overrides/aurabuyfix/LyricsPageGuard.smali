.class public final Laurabuyfix/LyricsPageGuard;
.super Ljava/lang/Object;
.source "LyricsPageGuard.java"


# static fields
.field private static sHitRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastResult:Z

.field private static sLastScanMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findLyric(Landroid/view/View;Landroid/view/View;[I)Landroid/view/View;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const/4 v1, 0x0

    .line 72
    aget v2, p2, v1

    const/16 v3, 0x1770

    if-le v2, v3, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 73
    aput v2, p2, v1

    .line 74
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_4

    .line 75
    check-cast p0, Landroid/view/ViewGroup;

    .line 76
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_5

    .line 78
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 80
    :cond_1
    invoke-static {v3, p1}, Laurabuyfix/LyricsPageGuard;->isLyricShown(Landroid/view/View;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    .line 81
    :cond_2
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_3

    .line 82
    invoke-static {v3, p1, p2}, Laurabuyfix/LyricsPageGuard;->findLyric(Landroid/view/View;Landroid/view/View;[I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    return-object v3

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 87
    :cond_4
    invoke-static {p0, p1}, Laurabuyfix/LyricsPageGuard;->isLyricShown(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_5

    return-object p0

    :cond_5
    :goto_2
    return-object v0
.end method

.method private static getTopParent(Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 50
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 51
    move-object p0, v0

    check-cast p0, Landroid/view/View;

    .line 52
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method private static isLyricShown(Landroid/view/View;Landroid/view/View;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 59
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hi5"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    if-eq p0, p1, :cond_8

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 61
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 62
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_4

    return v0

    .line 63
    :cond_4

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v3

    if-eqz v3, :goto_1

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/16 v4, 0x190

    if-lt v3, v4, :goto_1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 65
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 66
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    const/4 v3, 0x1

    if-lez v1, :cond_7

    if-gtz p1, :cond_5

    goto :goto_0

    :cond_5
    int-to-float v2, v2

    int-to-float v1, v1

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v4

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_6

    int-to-float p0, p0

    int-to-float p1, p1

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr p1, v1

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_6

    move v0, v3

    :cond_6
    return v0

    :cond_7
    :goto_0
    const/16 p1, 0x1f4

    if-le v2, p1, :cond_8

    const/16 p1, 0x258

    if-le p0, p1, :cond_8

    move v0, v3

    :cond_8
    :goto_1
    return v0
.end method

.method public static declared-synchronized shouldHide(Landroid/view/View;)Z
    .locals 11

    const-class v0, Laurabuyfix/LyricsPageGuard;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 16
    monitor-exit v0

    return v1

    .line 18
    :cond_0
    :try_start_0
    sget-object v2, Laurabuyfix/LyricsPageGuard;->sHitRef:Ljava/lang/ref/WeakReference;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object v2, v3

    :goto_0
    const/4 v4, 0x1

    if-eqz v2, :cond_2

    .line 19
    invoke-static {v2, p0}, Laurabuyfix/LyricsPageGuard;->isLyricShown(Landroid/view/View;Landroid/view/View;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    .line 20
    monitor-exit v0

    return v4

    .line 22
    :cond_2
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 23
    sget-wide v7, Laurabuyfix/LyricsPageGuard;->sLastScanMs:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0x96

    cmp-long v2, v7, v9

    if-gez v2, :cond_3

    .line 24
    sget-boolean p0, Laurabuyfix/LyricsPageGuard;->sLastResult:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    .line 26
    :cond_3
    :try_start_2
    sput-wide v5, Laurabuyfix/LyricsPageGuard;->sLastScanMs:J

    .line 27
    sput-object v3, Laurabuyfix/LyricsPageGuard;->sHitRef:Ljava/lang/ref/WeakReference;

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_4

    .line 29
    invoke-static {p0}, Laurabuyfix/LyricsPageGuard;->getTopParent(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    :cond_4
    if-nez v2, :cond_5

    .line 31
    sput-boolean v1, Laurabuyfix/LyricsPageGuard;->sLastResult:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 32
    monitor-exit v0

    return v1

    .line 34
    :cond_5
    :try_start_3
    new-array v3, v4, [I

    invoke-static {v2, p0, v3}, Laurabuyfix/LyricsPageGuard;->findLyric(Landroid/view/View;Landroid/view/View;[I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 36
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Laurabuyfix/LyricsPageGuard;->sHitRef:Ljava/lang/ref/WeakReference;

    .line 37
    sput-boolean v4, Laurabuyfix/LyricsPageGuard;->sLastResult:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 38
    monitor-exit v0

    return v4

    .line 40
    :cond_6
    :try_start_4
    sput-boolean v1, Laurabuyfix/LyricsPageGuard;->sLastResult:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 41
    monitor-exit v0

    return v1

    .line 43
    :catchall_0
    monitor-exit v0

    return v1
.end method
