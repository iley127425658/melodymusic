.class public final Laurabuyfix/PlayerMode;
.super Ljava/lang/Object;
.source "PlayerMode.java"


# static fields
.field private static volatile sLyrics:Z = false

.field private static volatile sQueue:Z = false

.field private static volatile sUpdatedMs:J

.field private static volatile sVizView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sVm:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachVizView(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/PlayerMode;->sVizView:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public static isCover()Z
    .locals 1

    .line 39
    sget-boolean v0, Laurabuyfix/PlayerMode;->sLyrics:Z

    if-nez v0, :cond_0

    sget-boolean v0, Laurabuyfix/PlayerMode;->sQueue:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static update(ZZLjava/lang/Object;)V
    .locals 3

    .line 17
    invoke-static {}, Laurabuyfix/PlayerMode;->isCover()Z

    move-result v0

    .line 18
    sput-boolean p0, Laurabuyfix/PlayerMode;->sLyrics:Z

    .line 19
    sput-boolean p1, Laurabuyfix/PlayerMode;->sQueue:Z

    .line 20
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Laurabuyfix/PlayerMode;->sUpdatedMs:J

    if-eqz p2, :cond_0

    .line 22
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Laurabuyfix/PlayerMode;->sVm:Ljava/lang/ref/WeakReference;

    :cond_0
    if-nez p0, :cond_1

    if-nez p1, :cond_1

    if-nez v0, :cond_1

    .line 26
    sget-object p0, Laurabuyfix/PlayerMode;->sVizView:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_1

    .line 28
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_1

    .line 30
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {}, Laurabuyfix/ModelIdleGuard;->ensureStarted()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 35
    :catchall_1
    :try_start_2
    invoke-static {}, Laurabuyfix/MemGuard;->ensureInit()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method

.method public static vm()Ljava/lang/Object;
    .locals 1

    .line 47
    sget-object v0, Laurabuyfix/PlayerMode;->sVm:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
