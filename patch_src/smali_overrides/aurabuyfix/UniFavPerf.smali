.class public final Laurabuyfix/UniFavPerf;
.super Ljava/lang/Object;
.source "UniFavPerf.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/UniFavPerf$Entry;
    }
.end annotation


# static fields
.field private static final BOOL_PARAM:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final CLASSES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final K_FIELD_ANY:I = 0x2

.field private static final K_FIELD_PUB:I = 0x1

.field private static final K_METH:I = 0x3

.field private static final MASK:I = 0x7f

.field private static final N:I = 0x80

.field private static final NO_PARAMS:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sArr:[Laurabuyfix/UniFavPerf$Entry;

.field private static final sCounter:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x80

    .line 17
    new-array v0, v0, [Laurabuyfix/UniFavPerf$Entry;

    sput-object v0, Laurabuyfix/UniFavPerf;->sArr:[Laurabuyfix/UniFavPerf$Entry;

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Laurabuyfix/UniFavPerf;->sCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    .line 24
    new-array v0, v0, [Ljava/lang/Class;

    sput-object v0, Laurabuyfix/UniFavPerf;->NO_PARAMS:[Ljava/lang/Class;

    .line 25
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Laurabuyfix/UniFavPerf;->BOOL_PARAM:[Ljava/lang/Class;

    .line 26
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Laurabuyfix/UniFavPerf;->CLASSES:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static callBool(Ljava/lang/Object;Ljava/lang/String;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 122
    sget-object v0, Laurabuyfix/UniFavPerf;->BOOL_PARAM:[Ljava/lang/Class;

    const/4 v1, 0x3

    invoke-static {v1, v2, p1, v0}, Laurabuyfix/UniFavPerf;->find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 125
    iget-object p1, v1, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    check-cast p1, Ljava/lang/reflect/Method;

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {v2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v0, 0x1

    .line 128
    :try_start_0
    invoke-virtual {v6, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    :catchall_0
    new-instance v7, Laurabuyfix/UniFavPerf$Entry;

    const/4 v1, 0x3

    sget-object v4, Laurabuyfix/UniFavPerf;->BOOL_PARAM:[Ljava/lang/Class;

    move-object v0, v7

    move-object v3, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Laurabuyfix/UniFavPerf$Entry;-><init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v7}, Laurabuyfix/UniFavPerf;->put(Laurabuyfix/UniFavPerf$Entry;)V

    move-object p1, v6

    .line 131
    :goto_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 108
    sget-object v0, Laurabuyfix/UniFavPerf;->NO_PARAMS:[Ljava/lang/Class;

    const/4 v1, 0x3

    invoke-static {v1, v2, p1, v0}, Laurabuyfix/UniFavPerf;->find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 111
    iget-object p1, v1, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    check-cast p1, Ljava/lang/reflect/Method;

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v0, 0x1

    .line 114
    :try_start_0
    invoke-virtual {v6, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    :catchall_0
    new-instance v7, Laurabuyfix/UniFavPerf$Entry;

    const/4 v1, 0x3

    sget-object v4, Laurabuyfix/UniFavPerf;->NO_PARAMS:[Ljava/lang/Class;

    move-object v0, v7

    move-object v3, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Laurabuyfix/UniFavPerf$Entry;-><init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v7}, Laurabuyfix/UniFavPerf;->put(Laurabuyfix/UniFavPerf$Entry;)V

    move-object p1, v6

    :goto_0
    const/4 v0, 0x0

    .line 117
    move-object v1, v0

    check-cast v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static classFor(Ljava/lang/String;)Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 145
    sget-object v0, Laurabuyfix/UniFavPerf;->CLASSES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    return-object v1

    .line 147
    :cond_0
    const-class v1, Laurabuyfix/UniFavPerf;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 148
    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    if-eqz p0, :cond_1

    move-object v1, p0

    :cond_1
    return-object v1
.end method

.method public static fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 90
    invoke-static {v0, v2, p1, v1}, Laurabuyfix/UniFavPerf;->find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    iget-object p1, v0, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    check-cast p1, Ljava/lang/reflect/Field;

    goto :goto_2

    .line 96
    :cond_0
    :try_start_0
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v6, v0

    goto :goto_1

    .line 98
    :catch_0
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    goto :goto_0

    .line 101
    :goto_1
    new-instance v7, Laurabuyfix/UniFavPerf$Entry;

    const/4 v1, 0x2

    const/4 v4, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Laurabuyfix/UniFavPerf$Entry;-><init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v7}, Laurabuyfix/UniFavPerf;->put(Laurabuyfix/UniFavPerf$Entry;)V

    move-object p1, v6

    .line 103
    :goto_2
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static fieldGet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 77
    invoke-static {v0, v2, p1, v1}, Laurabuyfix/UniFavPerf;->find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    iget-object p1, v0, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    check-cast p1, Ljava/lang/reflect/Field;

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 83
    new-instance v7, Laurabuyfix/UniFavPerf$Entry;

    const/4 v1, 0x1

    const/4 v4, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Laurabuyfix/UniFavPerf$Entry;-><init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v7}, Laurabuyfix/UniFavPerf;->put(Laurabuyfix/UniFavPerf$Entry;)V

    move-object p1, v6

    .line 85
    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Laurabuyfix/UniFavPerf$Entry;"
        }
    .end annotation

    .line 45
    sget-object v0, Laurabuyfix/UniFavPerf;->sArr:[Laurabuyfix/UniFavPerf$Entry;

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move v2, v1

    goto :goto_0

    .line 46
    :cond_0
    array-length v2, p3

    :goto_0
    move v3, v1

    .line 47
    :goto_1
    array-length v4, v0

    if-ge v3, v4, :cond_7

    .line 48
    aget-object v4, v0, v3

    if-eqz v4, :cond_6

    .line 49
    iget v5, v4, Laurabuyfix/UniFavPerf$Entry;->kind:I

    if-ne v5, p0, :cond_6

    iget-object v5, v4, Laurabuyfix/UniFavPerf$Entry;->cls:Ljava/lang/Class;

    if-eq v5, p1, :cond_1

    goto :goto_3

    .line 50
    :cond_1
    iget-object v5, v4, Laurabuyfix/UniFavPerf$Entry;->name:Ljava/lang/String;

    if-eq v5, p2, :cond_2

    iget-object v5, v4, Laurabuyfix/UniFavPerf$Entry;->name:Ljava/lang/String;

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    const/4 v5, 0x3

    if-ne p0, v5, :cond_5

    .line 52
    iget-object v5, v4, Laurabuyfix/UniFavPerf$Entry;->params:[Ljava/lang/Class;

    array-length v5, v5

    if-eq v5, v2, :cond_3

    goto :goto_3

    :cond_3
    move v5, v1

    :goto_2
    if-ge v5, v2, :cond_5

    .line 55
    iget-object v6, v4, Laurabuyfix/UniFavPerf$Entry;->params:[Ljava/lang/Class;

    aget-object v6, v6, v5

    aget-object v7, p3, v5

    if-eq v6, v7, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    return-object v4

    :cond_6
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p2, :cond_0

    .line 136
    sget-object p2, Laurabuyfix/UniFavPerf;->NO_PARAMS:[Ljava/lang/Class;

    :cond_0
    const/4 v0, 0x3

    .line 137
    invoke-static {v0, p0, p1, p2}, Laurabuyfix/UniFavPerf;->find(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Laurabuyfix/UniFavPerf$Entry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 138
    iget-object p0, v0, Laurabuyfix/UniFavPerf$Entry;->member:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Method;

    return-object p0

    .line 139
    :cond_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 140
    new-instance v7, Laurabuyfix/UniFavPerf$Entry;

    invoke-virtual {p2}, [Ljava/lang/Class;->clone()Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, [Ljava/lang/Class;

    const/4 v1, 0x3

    move-object v0, v7

    move-object v2, p0

    move-object v3, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Laurabuyfix/UniFavPerf$Entry;-><init>(ILjava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v7}, Laurabuyfix/UniFavPerf;->put(Laurabuyfix/UniFavPerf$Entry;)V

    return-object v6
.end method

.method private static put(Laurabuyfix/UniFavPerf$Entry;)V
    .locals 5

    .line 65
    const-class v0, Laurabuyfix/UniFavPerf;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Laurabuyfix/UniFavPerf;->sArr:[Laurabuyfix/UniFavPerf$Entry;

    const/16 v2, 0x80

    .line 67
    new-array v3, v2, [Laurabuyfix/UniFavPerf$Entry;

    const/4 v4, 0x0

    .line 68
    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    sget-object v1, Laurabuyfix/UniFavPerf;->sCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    .line 70
    aput-object p0, v3, v1

    .line 71
    sput-object v3, Laurabuyfix/UniFavPerf;->sArr:[Laurabuyfix/UniFavPerf$Entry;

    .line 72
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
