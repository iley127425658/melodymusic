.class public final Laurabuyfix/HomeRefresh;
.super Ljava/lang/Object;
.source "HomeRefresh.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/HomeRefresh$Holder;
    }
.end annotation


# static fields
.field private static final CONTENT_KEY:I = 0x46f10002

.field private static final GROUP_KEY:I = 0x46f10001

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "AuraHomeRefresh"

.field private static checked:Z

.field private static fLp5a:Ljava/lang/reflect/Field;

.field private static mCk2RotUnused:Ljava/lang/reflect/Method;

.field private static mI70D:Ljava/lang/reflect/Method;

.field private static mRm2e0:Ljava/lang/reflect/Method;

.field private static mTp5a:Ljava/lang/reflect/Method;

.field private static mTp5e:Ljava/lang/reflect/Method;

.field private static ready:Z

.field private static volatile sLastV50:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/HomeRefresh;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 20
    sput-boolean v0, Laurabuyfix/HomeRefresh;->checked:Z

    .line 21
    sput-boolean v0, Laurabuyfix/HomeRefresh;->ready:Z

    const/4 v0, 0x0

    .line 28
    sput-object v0, Laurabuyfix/HomeRefresh;->sLastV50:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0

    .line 14
    invoke-static {p0}, Laurabuyfix/HomeRefresh;->startRefresh(Laurabuyfix/HomeRefresh$Holder;)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/HomeRefresh;->mI70D:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static/range {p0 .. p5}, Laurabuyfix/HomeRefresh;->renderInner(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;)V
    .locals 0

    .line 14
    invoke-static {p0}, Laurabuyfix/HomeRefresh;->refreshAllNativeSections(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/HomeRefresh;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static callOriginal(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V
    .locals 13

    const-string v0, "lc2"

    .line 57
    :try_start_0
    sget-object v1, Laurabuyfix/HomeRefresh;->mI70D:Ljava/lang/reflect/Method;

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x7

    const/4 v9, 0x0

    if-nez v1, :cond_0

    const-string v1, "i70"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v10, "D"

    new-array v11, v8, [Ljava/lang/Class;

    const-string v12, "v50"

    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v9

    const-string v12, "i35"

    invoke-static {v12}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v7

    .line 58
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v6

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v5

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aput-object v0, v11, v4

    const-string v0, "yd2"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aput-object v0, v11, v3

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v11, v2

    .line 57
    invoke-virtual {v1, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/HomeRefresh;->mI70D:Ljava/lang/reflect/Method;

    .line 59
    :cond_0
    sget-object v0, Laurabuyfix/HomeRefresh;->mI70D:Ljava/lang/reflect/Method;

    new-array v1, v8, [Ljava/lang/Object;

    aput-object p0, v1, v9

    aput-object p1, v1, v7

    aput-object p2, v1, v6

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v1, v5

    aput-object p4, v1, v4

    aput-object p5, v1, v3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "AuraHomeRefresh"

    const-string v2, "fallback i70.D err"

    .line 61
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static getV50()Ljava/lang/Object;
    .locals 1

    .line 29
    sget-object v0, Laurabuyfix/HomeRefresh;->sLastV50:Ljava/lang/Object;

    return-object v0
.end method

.method private static invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 232
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 233
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 235
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const/4 p3, 0x0

    new-array v0, p3, [Ljava/lang/Class;

    invoke-virtual {p2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array p3, p3, [Ljava/lang/Object;

    .line 236
    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 239
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "native refresh "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " skipped: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AuraHomeRefresh"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static locStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 159
    :try_start_0
    sget-object v0, Laurabuyfix/HomeRefresh;->mRm2e0:Ljava/lang/reflect/Method;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 160
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    return-object p1
.end method

.method private static declared-synchronized preflight()V
    .locals 14

    const-class v0, Laurabuyfix/HomeRefresh;

    monitor-enter v0

    .line 32
    :try_start_0
    sget-boolean v1, Laurabuyfix/HomeRefresh;->checked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 33
    :try_start_1
    sput-boolean v1, Laurabuyfix/HomeRefresh;->checked:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v2, 0x0

    :try_start_2
    const-string v3, "tp5"

    .line 35
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    const/16 v5, 0xd

    new-array v5, v5, [Ljava/lang/Class;

    .line 36
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    const-string v6, "lc2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v1

    const-string v6, "kf4"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const-string v6, "aq5"

    .line 37
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x3

    aput-object v6, v5, v8

    const-string v6, "g35"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v9, 0x4

    aput-object v6, v5, v9

    const-string v6, "a12"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v10, 0x5

    aput-object v6, v5, v10

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x6

    aput-object v6, v5, v11

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x7

    aput-object v6, v5, v12

    const-class v6, Ljava/util/List;

    const/16 v13, 0x8

    aput-object v6, v5, v13

    const-string v6, "v27"

    .line 38
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/16 v13, 0x9

    aput-object v6, v5, v13

    const-string v6, "j21"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/16 v13, 0xa

    aput-object v6, v5, v13

    const-string v6, "yd2"

    .line 39
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/16 v13, 0xb

    aput-object v6, v5, v13

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v13, 0xc

    aput-object v6, v5, v13

    .line 36
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/HomeRefresh;->mTp5a:Ljava/lang/reflect/Method;

    const-string v4, "e"

    new-array v5, v1, [Ljava/lang/Class;

    const-string v6, "yd2"

    .line 40
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/HomeRefresh;->mTp5e:Ljava/lang/reflect/Method;

    const-string v3, "i70"

    .line 41
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "D"

    new-array v5, v12, [Ljava/lang/Class;

    const-string v6, "v50"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    const-string v6, "i35"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v1

    const-string v6, "lc2"

    .line 42
    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    const-string v6, "lc2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v9

    const-string v6, "yd2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v10

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v11

    .line 41
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/HomeRefresh;->mI70D:Ljava/lang/reflect/Method;

    const-string v3, "rm2"

    .line 43
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "e0"

    new-array v5, v7, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/HomeRefresh;->mRm2e0:Ljava/lang/reflect/Method;

    const-string v3, "lp5"

    .line 44
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Laurabuyfix/HomeRefresh;->fLp5a:Ljava/lang/reflect/Field;

    const-string v3, "h21"

    .line 45
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "d"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    const-string v3, "yz0"

    .line 46
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    const-string v3, "xz0"

    .line 47
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "A"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 48
    sput-boolean v1, Laurabuyfix/HomeRefresh;->ready:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    const-string v3, "AuraHomeRefresh"

    const-string v4, "preflight failed, fallback to direct i70.D"

    .line 50
    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    sput-boolean v2, Laurabuyfix/HomeRefresh;->ready:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 53
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static refreshAllNativeSections(Ljava/lang/Object;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 245
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "b4"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/HomeRefresh;->invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    const-string v0, "k4"

    const/4 v1, 0x0

    .line 246
    invoke-static {p0, v0, v1, v1}, Laurabuyfix/HomeRefresh;->invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 247
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "l4"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/HomeRefresh;->invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 248
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "m4"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/HomeRefresh;->invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 249
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "c4"

    invoke-static {p0, v2, v0, v1}, Laurabuyfix/HomeRefresh;->invokeV50NoArg(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method public static render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;I)V
    .locals 7

    if-eqz p0, :cond_0

    .line 99
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p6

    const-string v0, "v50"

    invoke-virtual {p6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_0

    sput-object p0, Laurabuyfix/HomeRefresh;->sLastV50:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    :catchall_0
    :cond_0
    :try_start_1
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p6

    invoke-static {p6}, Laurabuyfix/AuraUiKit;->registerApp(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 105
    :catchall_1
    invoke-static {}, Laurabuyfix/HomeRefresh;->preflight()V

    .line 106
    sget-boolean p6, Laurabuyfix/HomeRefresh;->ready:Z

    if-nez p6, :cond_1

    .line 107
    invoke-static/range {p0 .. p5}, Laurabuyfix/HomeRefresh;->callOriginal(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 111
    :cond_1
    :try_start_2
    new-instance p6, Laurabuyfix/HomeRefresh$1;

    move-object v0, p6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Laurabuyfix/HomeRefresh$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V

    const p0, 0x46f10001

    invoke-static {p5, p0, p6}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p0

    const-string p1, "AuraHomeRefresh"

    const-string p2, "render group err"

    .line 117
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static renderInner(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;FLjava/lang/Object;Ljava/lang/Object;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v11, p5

    const/4 v0, 0x1

    new-array v0, v0, [Laurabuyfix/HomeRefresh$Holder;

    .line 123
    new-instance v1, Laurabuyfix/HomeRefresh$2;

    invoke-direct {v1, v0}, Laurabuyfix/HomeRefresh$2;-><init>([Laurabuyfix/HomeRefresh$Holder;)V

    invoke-static {v11, v1}, Laurabuyfix/CRef;->remember(Ljava/lang/Object;Laurabuyfix/CRef$Factory;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/HomeRefresh$Holder;

    move-object/from16 v1, p0

    .line 130
    iput-object v1, v0, Laurabuyfix/HomeRefresh$Holder;->app:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v0, Laurabuyfix/HomeRefresh$Holder;->pad:Ljava/lang/Object;

    move-object/from16 v1, p2

    iput-object v1, v0, Laurabuyfix/HomeRefresh$Holder;->lc2a:Ljava/lang/Object;

    move/from16 v1, p3

    iput v1, v0, Laurabuyfix/HomeRefresh$Holder;->f:F

    move-object/from16 v1, p4

    iput-object v1, v0, Laurabuyfix/HomeRefresh$Holder;->lc2b:Ljava/lang/Object;

    iput-object v11, v0, Laurabuyfix/HomeRefresh$Holder;->lastComposer:Ljava/lang/Object;

    .line 131
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    invoke-static {v2}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x46f10002

    .line 132
    iget-object v3, v0, Laurabuyfix/HomeRefresh$Holder;->contentProxy:Ljava/lang/Object;

    invoke-static {v2, v3, v11}, Laurabuyfix/CRef;->j21(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    .line 133
    sget-object v2, Laurabuyfix/HomeRefresh;->mTp5e:Ljava/lang/reflect/Method;

    filled-new-array/range {p5 .. p5}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v2, "h21"

    const-string v4, "d"

    .line 134
    invoke-static {v11, v2, v4}, Laurabuyfix/CRef;->local(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v2, "yz0"

    const-string v4, "a"

    .line 135
    invoke-static {v11, v2, v4}, Laurabuyfix/CRef;->local(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 136
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    const-string v8, "A"

    invoke-static {v4, v8, v7}, Laurabuyfix/CRef;->findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v7, v6, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 137
    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 138
    sget-object v2, Laurabuyfix/HomeRefresh;->fLp5a:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const-string v2, "pull_to_refresh"

    const-string v4, "\u4e0b\u62c9\u5237\u65b0"

    .line 140
    invoke-static {v2, v4}, Laurabuyfix/HomeRefresh;->locStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "release_to_refresh"

    const-string v12, "\u677e\u5f00\u5237\u65b0"

    .line 141
    invoke-static {v4, v12}, Laurabuyfix/HomeRefresh;->locStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v12, "refreshing"

    const-string v14, "\u6b63\u5728\u5237\u65b0\u2026"

    .line 142
    invoke-static {v12, v14}, Laurabuyfix/HomeRefresh;->locStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v14, "refresh_completed"

    const-string v15, "\u5237\u65b0\u5b8c\u6210"

    .line 143
    invoke-static {v14, v15}, Laurabuyfix/HomeRefresh;->locStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 144
    new-instance v15, Ljava/util/ArrayList;

    filled-new-array {v2, v4, v12, v14}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v15, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 145
    invoke-static {v2}, Laurabuyfix/CRef;->fillMaxS(F)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "i35"

    .line 149
    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v13, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v12, v14, v13, v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/high16 v12, 0x430c0000    # 140.0f

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    filled-new-array {v6, v12, v6, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 151
    sget-object v13, Laurabuyfix/HomeRefresh;->mTp5a:Ljava/lang/reflect/Method;

    .line 152
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v6, v0, Laurabuyfix/HomeRefresh$Holder;->onRefresh:Ljava/lang/Object;

    .line 153
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move-object v0, v1

    move-object v1, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v15

    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 151
    invoke-virtual {v13, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static startRefreshOrig(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 7

    .line 167
    :try_start_0
    iget-object v0, p0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 168
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-object v0, p0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 170
    iget v0, p0, Laurabuyfix/HomeRefresh$Holder;->gen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Laurabuyfix/HomeRefresh$Holder;->gen:I

    const-string v0, "qqrec"

    .line 172
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "loading"

    .line 173
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 174
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 176
    sget-object v3, Laurabuyfix/HomeRefresh;->MAIN:Landroid/os/Handler;

    new-instance v4, Laurabuyfix/HomeRefresh$3;

    invoke-direct {v4, p0}, Laurabuyfix/HomeRefresh$3;-><init>(Laurabuyfix/HomeRefresh$Holder;)V

    const-wide/16 v5, 0x3e80

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 187
    new-instance v4, Laurabuyfix/HomeRefresh$4;

    invoke-direct {v4, p0}, Laurabuyfix/HomeRefresh$4;-><init>(Laurabuyfix/HomeRefresh$Holder;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 194
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Laurabuyfix/HomeRefresh$5;

    invoke-direct {v4, v0, p0, v2}, Laurabuyfix/HomeRefresh$5;-><init>(Ljava/lang/Class;Laurabuyfix/HomeRefresh$Holder;Ljava/lang/reflect/Field;)V

    const-string v0, "AuraHomeRefreshFetch"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 219
    invoke-virtual {v3, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 220
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "AuraHomeRefresh"

    const-string v2, "startRefresh err"

    .line 222
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 223
    :try_start_1
    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder;->refreshing:Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method

.method private static startRefresh(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0
    invoke-static {}, Laurabuyfix/PageReqCache;->onManualRefresh()V
    invoke-static {p0}, Laurabuyfix/HomeRefresh;->startRefreshOrig(Laurabuyfix/HomeRefresh$Holder;)V
    return-void
.end method

