.class public final Laurabuyfix/RefreshSpin;
.super Ljava/lang/Object;
.source "RefreshSpin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/RefreshSpin$SpinObj;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Laurabuyfix/RefreshSpin$SpinObj;",
            ">;"
        }
    .end annotation
.end field

.field private static mCk2D:Ljava/lang/reflect/Method;

.field private static mLc2a:Ljava/lang/reflect/Method;

.field private static mT97z:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/RefreshSpin;->MAIN:Landroid/os/Handler;

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/RefreshSpin;->MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/RefreshSpin;->mCk2D:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$002(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;
    .locals 0

    .line 17
    sput-object p0, Laurabuyfix/RefreshSpin;->mCk2D:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic access$102(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;
    .locals 0

    .line 17
    sput-object p0, Laurabuyfix/RefreshSpin;->mT97z:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic access$200()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/RefreshSpin;->mLc2a:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;
    .locals 0

    .line 17
    sput-object p0, Laurabuyfix/RefreshSpin;->mLc2a:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic access$300(Laurabuyfix/RefreshSpin$SpinObj;)V
    .locals 0

    .line 17
    invoke-static {p0}, Laurabuyfix/RefreshSpin;->startSpin(Laurabuyfix/RefreshSpin$SpinObj;)V

    return-void
.end method

.method public static clickOf(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 29
    :try_start_0
    check-cast p0, [Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    const/4 v0, 0x1

    aget-object p0, p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static hook(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x0

    if-nez p2, :cond_0

    :try_start_0
    const-string p2, ""

    goto :goto_0

    .line 71
    :cond_0
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v1, "\u5237\u65b0"

    .line 72
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    const-string v1, "refresh"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u5237\u65b0"

    .line 73
    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x8

    if-gt v1, v4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v3

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v2

    :goto_2
    if-nez v1, :cond_3

    return-object v0

    .line 75
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "@"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p0, :cond_4

    move v4, v3

    goto :goto_3

    :cond_4
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    :goto_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 76
    sget-object v4, Laurabuyfix/RefreshSpin;->MAP:Ljava/util/Map;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    :try_start_1
    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v5

    const/16 v6, 0x40

    if-le v5, v6, :cond_5

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 78
    :cond_5
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laurabuyfix/RefreshSpin$SpinObj;

    if-nez v5, :cond_6

    .line 79
    new-instance v5, Laurabuyfix/RefreshSpin$SpinObj;

    invoke-direct {v5, p2}, Laurabuyfix/RefreshSpin$SpinObj;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :cond_6
    iput-object p1, v5, Laurabuyfix/RefreshSpin$SpinObj;->origOnClick:Ljava/lang/Object;

    .line 81
    iget-object p1, v5, Laurabuyfix/RefreshSpin$SpinObj;->wrappedMod:Ljava/lang/Object;

    const/4 p2, 0x2

    if-eqz p1, :cond_7

    iget-object p1, v5, Laurabuyfix/RefreshSpin$SpinObj;->lastOrigMod:Ljava/lang/Object;

    if-eq p1, p0, :cond_9

    .line 82
    :cond_7
    iput-object p0, v5, Laurabuyfix/RefreshSpin$SpinObj;->lastOrigMod:Ljava/lang/Object;

    .line 83
    sget-object p1, Laurabuyfix/RefreshSpin;->mT97z:Ljava/lang/reflect/Method;

    new-array v1, p2, [Ljava/lang/Object;

    if-eqz p0, :cond_8

    goto :goto_4

    :cond_8
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object p0

    :goto_4
    aput-object p0, v1, v3

    iget-object p0, v5, Laurabuyfix/RefreshSpin$SpinObj;->rotBlock:Ljava/lang/Object;

    aput-object p0, v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v5, Laurabuyfix/RefreshSpin$SpinObj;->wrappedMod:Ljava/lang/Object;

    :cond_9
    new-array p0, p2, [Ljava/lang/Object;

    .line 85
    iget-object p1, v5, Laurabuyfix/RefreshSpin$SpinObj;->wrappedMod:Ljava/lang/Object;

    aput-object p1, p0, v3

    iget-object p1, v5, Laurabuyfix/RefreshSpin$SpinObj;->wrappedClick:Ljava/lang/Object;

    aput-object p1, p0, v2

    monitor-exit v4

    return-object p0

    :catchall_0
    move-exception p0

    .line 86
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-object v0
.end method

.method public static modOf(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 25
    :try_start_0
    check-cast p0, [Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static startSpin(Laurabuyfix/RefreshSpin$SpinObj;)V
    .locals 2

    .line 93
    new-instance v0, Laurabuyfix/RefreshSpin$1;

    invoke-direct {v0, p0}, Laurabuyfix/RefreshSpin$1;-><init>(Laurabuyfix/RefreshSpin$SpinObj;)V

    .line 128
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 129
    :cond_0
    sget-object p0, Laurabuyfix/RefreshSpin;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
