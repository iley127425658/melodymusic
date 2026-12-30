.class public final Laurabuyfix/ReportNav;
.super Ljava/lang/Object;
.source "ReportNav.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field public static final ROUTE:Ljava/lang/String; = "aura_listen_report"

.field private static final TAG:Ljava/lang/String; = "AuraReportNav"

.field private static sLastOpenAt:J

.field private static volatile sNavRef:Ljava/lang/ref/WeakReference;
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
    .locals 2

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ReportNav;->MAIN:Landroid/os/Handler;

    const-wide/16 v0, 0x0

    .line 16
    sput-wide v0, Laurabuyfix/ReportNav;->sLastOpenAt:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 11
    invoke-static {}, Laurabuyfix/ReportNav;->openNow()V

    return-void
.end method

.method public static cancelPending()V
    .locals 0

    return-void
.end method

.method private static findOneArgB(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    const-string v0, "b"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    new-array v3, v2, [Ljava/lang/Class;

    .line 64
    const-class v4, Ljava/lang/Object;

    aput-object v4, v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_1

    .line 67
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v4, p0

    :goto_1
    if-ge v1, v4, :cond_1

    aget-object v5, p0, v1

    .line 68
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v6, v2, :cond_0

    move-object v3, v5

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    :goto_2
    if-eqz v3, :cond_2

    .line 73
    :try_start_2
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_2
    return-object v3
.end method

.method public static open()V
    .locals 2

    .line 28
    sget-object v0, Laurabuyfix/ReportNav;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/ReportNav$1;

    invoke-direct {v1}, Laurabuyfix/ReportNav$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static openNow()V
    .locals 7

    const-string v0, "AuraReportNav"

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 44
    sget-wide v3, Laurabuyfix/ReportNav;->sLastOpenAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x2bc

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 45
    :cond_0
    sput-wide v1, Laurabuyfix/ReportNav;->sLastOpenAt:J

    .line 47
    :try_start_0
    sget-object v1, Laurabuyfix/ReportNav;->sNavRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    sget-object v1, Laurabuyfix/ReportNav;->sNavRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    .line 49
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/ReportNav;->findOneArgB(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "aura_listen_report"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 51
    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "navigated to aura_listen_report"

    .line 52
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const-string v1, "nav lambda not available yet"

    .line 56
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "open err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public static requestOpen()V
    .locals 0

    .line 35
    invoke-static {}, Laurabuyfix/ReportNav;->open()V

    return-void
.end method

.method public static setNav(Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 22
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/ReportNav;->sNavRef:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method
