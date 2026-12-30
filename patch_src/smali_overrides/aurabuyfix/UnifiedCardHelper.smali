.class public final Laurabuyfix/UnifiedCardHelper;
.super Ljava/lang/Object;
.source "UnifiedCardHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraUnifiedHomeCard"

.field private static fHf4b:Ljava/lang/reflect/Field;

.field private static mBh6s:Ljava/lang/reflect/Method;

.field private static mI70E:Ljava/lang/reflect/Method;

.field private static prepared:Z

.field private static sNk6Ctor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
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

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 19
    invoke-static {p0, p1, p2}, Laurabuyfix/UnifiedCardHelper;->playNative(Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

.method private static fallback(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    const-string v0, "k"

    const-string v1, "j"

    const-string v2, "i"

    .line 78
    :try_start_0
    invoke-static {p0, v2}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/UnifiedCardHelper;->intOf(Ljava/lang/Object;)I

    move-result v3

    const-string v4, "nt0"

    .line 79
    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v8

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 80
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v1, v4}, Laurabuyfix/UnifiedCardHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 81
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {v3, v0, p0}, Laurabuyfix/UnifiedCardHelper;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 82
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Object;

    aput-object v1, v0, v8

    const-class v1, Ljava/lang/Object;

    aput-object v1, v0, v5

    const-class v1, Ljava/lang/Object;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-class v1, Ljava/lang/Object;

    const/4 v4, 0x3

    aput-object v1, v0, v4

    invoke-static {p0, v2, v0}, Laurabuyfix/CRef;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p1

    .line 83
    invoke-virtual {p0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string p1, "AuraUnifiedHomeCard"

    const-string p2, "native nt0 fallback err"

    .line 85
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static intOf(Ljava/lang/Object;)I
    .locals 1

    .line 146
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static longOf(Ljava/lang/Object;)J
    .locals 2

    .line 145
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method private static nn(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 144
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static playNative(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 6

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    .line 127
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v2, "k3"

    new-array v1, v1, [Ljava/lang/Class;

    const-string v3, "pr0"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v1, v0

    invoke-static {p2, v2, v1}, Laurabuyfix/CRef;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 129
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v2, "i3"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-string v5, "bk0"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-static {p2, v2, v4}, Laurabuyfix/CRef;->meth(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p1, v2, v0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p1, v2, v1

    .line 130
    invoke-virtual {p2, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "AuraUnifiedHomeCard"

    const-string p2, "playNative err"

    .line 133
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method

.method private static declared-synchronized prepare()V
    .locals 11

    const-class v0, Laurabuyfix/UnifiedCardHelper;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-boolean v1, Laurabuyfix/UnifiedCardHelper;->prepared:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 30
    :try_start_1
    sput-boolean v1, Laurabuyfix/UnifiedCardHelper;->prepared:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v2, "nk6"

    .line 32
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x18

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v1

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x3

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x4

    aput-object v4, v3, v8

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x5

    aput-object v4, v3, v9

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x6

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/4 v10, 0x7

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x8

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x9

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/16 v10, 0xa

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v10, 0xb

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v10, 0xc

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0xd

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v10, 0xe

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/16 v10, 0xf

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x10

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x11

    aput-object v4, v3, v10

    const-class v4, Ljava/util/List;

    const/16 v10, 0x12

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v10, 0x13

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x14

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x15

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v10, 0x16

    aput-object v4, v3, v10

    const-class v4, Ljava/lang/String;

    const/16 v10, 0x17

    aput-object v4, v3, v10

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    sput-object v2, Laurabuyfix/UnifiedCardHelper;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    const-string v2, "i70"

    .line 37
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "E"

    new-array v4, v9, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v4, v5

    const-string v9, "lc2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v4, v1

    const-string v9, "yd2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v4, v6

    const-string v9, "kf4"

    .line 38
    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v4, v7

    const-string v7, "nk6"

    invoke-static {v7}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v4, v8

    .line 37
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/UnifiedCardHelper;->mI70E:Ljava/lang/reflect/Method;

    const-string v2, "bh6"

    .line 39
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "s"

    new-array v4, v6, [Ljava/lang/Class;

    const-string v6, "kf4"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v4, v5

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/UnifiedCardHelper;->mBh6s:Ljava/lang/reflect/Method;

    const-string v1, "hf4"

    .line 40
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/UnifiedCardHelper;->fHf4b:Ljava/lang/reflect/Field;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    const-string v2, "AuraUnifiedHomeCard"

    const-string v3, "prepare err"

    .line 42
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 44
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 50
    :try_start_0
    invoke-static {}, Laurabuyfix/UnifiedCardHelper;->prepare()V

    const-string v0, "i"

    .line 51
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/UnifiedCardHelper;->intOf(Ljava/lang/Object;)I

    move-result v0

    const-string v1, "j"

    .line 52
    invoke-static {p0, v1}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const-string v2, "k"

    .line 53
    invoke-static {p0, v2}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 54
    move-object v3, p2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-eqz v1, :cond_1

    if-ltz v3, :cond_1

    .line 55
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 57
    invoke-static {v1, v0}, Laurabuyfix/UnifiedCardHelper;->toNk6(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 58
    sget-object v4, Laurabuyfix/UnifiedCardHelper;->mI70E:Ljava/lang/reflect/Method;

    if-eqz v4, :cond_2

    sget-object v4, Laurabuyfix/UnifiedCardHelper;->mBh6s:Ljava/lang/reflect/Method;

    if-eqz v4, :cond_2

    sget-object v4, Laurabuyfix/UnifiedCardHelper;->fHf4b:Ljava/lang/reflect/Field;

    if-eqz v4, :cond_2

    .line 59
    new-instance v4, Laurabuyfix/UnifiedCardHelper$1;

    invoke-direct {v4, v2, v1, v0}, Laurabuyfix/UnifiedCardHelper$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    sget-object v1, Laurabuyfix/UnifiedCardHelper;->mBh6s:Ljava/lang/reflect/Method;

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/Object;

    sget-object v5, Laurabuyfix/UnifiedCardHelper;->fHf4b:Ljava/lang/reflect/Field;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    const/high16 v5, 0x43080000    # 136.0f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v8, 0x1

    aput-object v5, v4, v8

    invoke-virtual {v1, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 66
    sget-object v4, Laurabuyfix/UnifiedCardHelper;->mI70E:Ljava/lang/reflect/Method;

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v9, 0x38

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v5, v7

    aput-object v0, v5, v8

    aput-object p3, v5, v2

    const/4 v0, 0x3

    aput-object v1, v5, v0

    const/4 v0, 0x4

    aput-object v3, v5, v0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 55
    :cond_1
    :goto_0
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/UnifiedCardHelper;->fallback(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    const-string v1, "AuraUnifiedHomeCard"

    const-string v2, "QQ-style card err, fallback to native nt0"

    .line 70
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 72
    :cond_2
    invoke-static {p0, p1, p2, p3, p4}, Laurabuyfix/UnifiedCardHelper;->fallback(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 139
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 140
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static toNk6(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 34
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 91
    sget-object v2, Laurabuyfix/UnifiedCardHelper;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    if-nez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v2, "bk0"

    .line 94
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "d"

    const-string v4, "a"

    const-string v5, "c"

    const-string v6, "e"

    const-string v7, "b"

    if-eqz v2, :cond_2

    .line 95
    invoke-static {v0, v7}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-static {v0, v6}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 97
    invoke-static {v0, v5}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "k"

    .line 98
    invoke-static {v0, v6}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 99
    invoke-static {v0, v4}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Laurabuyfix/UnifiedCardHelper;->longOf(Ljava/lang/Object;)J

    move-result-wide v7

    .line 100
    invoke-static {v0, v3}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/UnifiedCardHelper;->longOf(Ljava/lang/Object;)J

    move-result-wide v3

    .line 101
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    const-string v9, ""

    if-nez v0, :cond_1

    const-string v6, "netease"

    :cond_1
    :goto_0
    move-object v11, v1

    move-object v12, v2

    move-object/from16 v18, v5

    move-object/from16 v30, v6

    move-object v13, v9

    goto :goto_1

    :cond_2
    const-string v2, "pr0"

    .line 102
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 103
    invoke-static {v0, v7}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-static {v0, v5}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 105
    invoke-static {v0, v3}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 106
    invoke-static {v0, v6}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/UnifiedCardHelper;->nn(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 107
    invoke-static {v0, v4}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Laurabuyfix/UnifiedCardHelper;->longOf(Ljava/lang/Object;)J

    move-result-wide v7

    const-string v3, "f"

    .line 108
    invoke-static {v0, v3}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/UnifiedCardHelper;->longOf(Ljava/lang/Object;)J

    move-result-wide v3

    const-string v6, "kugou"

    goto :goto_0

    .line 113
    :goto_1
    sget-object v0, Laurabuyfix/UnifiedCardHelper;->sNk6Ctor:Ljava/lang/reflect/Constructor;

    .line 114
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-wide/16 v1, 0x0

    .line 115
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const-string v17, ""

    const/16 v19, 0x0

    .line 116
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    sget-object v22, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v23, 0x0

    .line 117
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    const/16 v26, 0x0

    const/16 v27, 0x0

    new-instance v1, Ljava/util/ArrayList;

    move-object/from16 v28, v1

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const/16 v31, 0x0

    sget-object v32, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v33, ""

    filled-new-array/range {v10 .. v33}, [Ljava/lang/Object;

    move-result-object v1

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_3
    :goto_2
    return-object v1
.end method
