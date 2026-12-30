.class public final Laurabuyfix/PlaylistLoadGuard;
.super Ljava/lang/Object;
.source "PlaylistLoadGuard.java"


# static fields
.field private static volatile sTx0A:Ljava/lang/reflect/Method;

.field private static volatile sXw0J:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method public static allowZ3(Ljava/lang/Object;)Z
    .locals 5

    .line 30
    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 31
    return v0

    .line 33
    :cond_0
    :try_start_0
    sget-object v1, Laurabuyfix/PlaylistLoadGuard;->sTx0A:Ljava/lang/reflect/Method;

    .line 34
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 35
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "a"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 36
    sput-object v1, Laurabuyfix/PlaylistLoadGuard;->sTx0A:Ljava/lang/reflect/Method;

    .line 38
    :cond_1
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 39
    if-nez p0, :cond_2

    .line 40
    return v0

    .line 44
    :cond_2
    invoke-static {p0}, Laurabuyfix/PlaylistLoadGuard;->isLocalLike(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 45
    return v2

    .line 48
    :cond_3
    sget-object v1, Laurabuyfix/PlaylistLoadGuard;->sXw0J:Ljava/lang/reflect/Method;

    .line 49
    if-nez v1, :cond_4

    .line 50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "j"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 51
    sput-object v1, Laurabuyfix/PlaylistLoadGuard;->sXw0J:Ljava/lang/reflect/Method;

    .line 53
    :cond_4
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 54
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_6

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_0

    .line 60
    :cond_5
    invoke-static {}, Laurabuyfix/PlaylistLoadGuard;->isExplicitUserRefresh()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 56
    :cond_6
    :goto_0
    return v0

    .line 61
    :catchall_0
    move-exception p0

    .line 63
    return v0
.end method

.method private static isExplicitUserRefresh()Z
    .locals 6

    .line 84
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    .line 85
    array-length v2, v1

    const/16 v3, 0x28

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 86
    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 87
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    .line 88
    const-string v5, "s71"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "hw0"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "u50"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 89
    :cond_1
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 93
    :cond_2
    goto :goto_2

    .line 92
    :catchall_0
    move-exception v1

    .line 94
    :goto_2
    return v0
.end method

.method private static isLocalLike(Ljava/lang/Object;)Z
    .locals 3

    .line 69
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 70
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 71
    if-nez p0, :cond_0

    .line 72
    return v0

    .line 74
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "g"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 75
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 76
    const-string v1, "like_local"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 77
    :catchall_0
    move-exception p0

    .line 78
    return v0
.end method
