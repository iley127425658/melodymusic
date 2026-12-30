.class public final Laurabuyfix/AuraPanelUi;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/AuraPanelUi$RowContent;,
        Laurabuyfix/AuraPanelUi$ChoiceCb;,
        Laurabuyfix/AuraPanelUi$SwitchCb;
    }
.end annotation


# static fields
.field private static ctorJ21:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static mComposerK:Ljava/lang/reflect/Method;

.field private static mH21c:Ljava/lang/reflect/Method;

.field private static mH21f:Ljava/lang/reflect/Method;

.field private static mPf2d:Ljava/lang/reflect/Method;

.field private static sB70Local:Ljava/lang/Object;

.field private static sReflTried:Z

.field private static sUnit:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/AuraPanelUi;->sUnit:Ljava/lang/Object;

    .line 23
    sput-object v0, Laurabuyfix/AuraPanelUi;->mH21c:Ljava/lang/reflect/Method;

    .line 24
    sput-object v0, Laurabuyfix/AuraPanelUi;->mH21f:Ljava/lang/reflect/Method;

    .line 25
    sput-object v0, Laurabuyfix/AuraPanelUi;->mPf2d:Ljava/lang/reflect/Method;

    .line 26
    sput-object v0, Laurabuyfix/AuraPanelUi;->mComposerK:Ljava/lang/reflect/Method;

    .line 27
    sput-object v0, Laurabuyfix/AuraPanelUi;->sB70Local:Ljava/lang/Object;

    .line 28
    sput-object v0, Laurabuyfix/AuraPanelUi;->ctorJ21:Ljava/lang/reflect/Constructor;

    .line 29
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/AuraPanelUi;->sReflTried:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 20
    invoke-static {}, Laurabuyfix/AuraPanelUi;->safeUnit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 20
    invoke-static {}, Laurabuyfix/AuraPanelUi;->ensureRefl()V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/reflect/Method;
    .locals 1

    .line 20
    sget-object v0, Laurabuyfix/AuraPanelUi;->mH21c:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/reflect/Method;
    .locals 1

    .line 20
    sget-object v0, Laurabuyfix/AuraPanelUi;->mH21f:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/reflect/Method;
    .locals 1

    .line 20
    sget-object v0, Laurabuyfix/AuraPanelUi;->mComposerK:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/Object;
    .locals 1

    .line 20
    sget-object v0, Laurabuyfix/AuraPanelUi;->sB70Local:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/reflect/Method;
    .locals 1

    .line 20
    sget-object v0, Laurabuyfix/AuraPanelUi;->mPf2d:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public static addChoice(Ljava/lang/Object;ILjava/lang/String;[Ljava/lang/String;ILaurabuyfix/AuraPanelUi$ChoiceCb;)V
    .locals 7

    .line 231
    if-eqz p0, :cond_1

    if-eqz p3, :cond_1

    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_1

    .line 233
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraPanelUi;->ensureRefl()V

    .line 234
    new-instance v0, Laurabuyfix/AuraPanelUi$5;

    move-object v1, v0

    move-object v2, p3

    move v3, p4

    move-object v4, p0

    move-object v5, p5

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Laurabuyfix/AuraPanelUi$5;-><init>([Ljava/lang/String;ILjava/lang/Object;Laurabuyfix/AuraPanelUi$ChoiceCb;Ljava/lang/String;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 290
    goto :goto_0

    .line 288
    :catchall_0
    move-exception p0

    .line 289
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 291
    :goto_0
    return-void

    .line 231
    :cond_1
    :goto_1
    return-void
.end method

.method public static addSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/AuraPanelUi$SwitchCb;)V
    .locals 7

    .line 180
    if-nez p0, :cond_0

    return-void

    .line 182
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraPanelUi;->ensureRefl()V

    .line 183
    new-instance v6, Laurabuyfix/AuraPanelUi$4;

    move-object v0, v6

    move-object v1, p0

    move v2, p4

    move-object v3, p5

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Laurabuyfix/AuraPanelUi$4;-><init>(Ljava/lang/Object;ZLaurabuyfix/AuraPanelUi$SwitchCb;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1, v6}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 223
    goto :goto_0

    .line 221
    :catchall_0
    move-exception p0

    .line 222
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 224
    :goto_0
    return-void
.end method

.method private static cd2Proxy(Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;
    .locals 4

    .line 86
    const-class v0, Laurabuyfix/CRef;

    .line 87
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    .line 88
    const-string v2, "cd2"

    invoke-static {v2}, Laurabuyfix/AuraPanelUi;->tryCls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Laurabuyfix/AuraPanelUi$1;

    invoke-direct {v2, p0}, Laurabuyfix/AuraPanelUi$1;-><init>(Laurabuyfix/AuraPanelUi$RowContent;)V

    .line 86
    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static clamp(III)I
    .locals 0

    .line 294
    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private static declared-synchronized ensureRefl()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-class v1, Laurabuyfix/AuraPanelUi;

    monitor-enter v1

    .line 47
    :try_start_0
    sget-boolean v0, Laurabuyfix/AuraPanelUi;->sReflTried:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    .line 48
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Laurabuyfix/AuraPanelUi;->sReflTried:Z

    .line 49
    const-string v2, "yd2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 50
    const-string v3, "cd2"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 51
    const-string v4, "nc2"

    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 52
    const-string v5, "kf4"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 53
    const-string v6, "j21"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x3

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v0

    const-string v9, "xc2"

    invoke-static {v9}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const/4 v11, 0x2

    aput-object v9, v8, v11

    invoke-virtual {v6, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    sput-object v6, Laurabuyfix/AuraPanelUi;->ctorJ21:Ljava/lang/reflect/Constructor;

    .line 55
    const-string v6, "h21"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v8, "c"

    const/4 v9, 0x4

    new-array v12, v9, [Ljava/lang/Class;

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v10

    aput-object v3, v12, v0

    aput-object v2, v12, v11

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v12, v7

    invoke-virtual {v6, v8, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraPanelUi;->mH21c:Ljava/lang/reflect/Method;

    .line 56
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 58
    const-string v3, "h21"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v6, "f"

    const/16 v8, 0x8

    new-array v12, v8, [Ljava/lang/Class;

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v10

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v0

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v11

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v7

    aput-object v4, v12, v9

    const/4 v13, 0x5

    aput-object v2, v12, v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v15, 0x6

    aput-object v14, v12, v15

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x7

    aput-object v14, v12, v16

    invoke-virtual {v3, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraPanelUi;->mH21f:Ljava/lang/reflect/Method;

    .line 60
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 62
    const-string v3, "pf2"

    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v6, "d"

    const/16 v12, 0xc

    new-array v12, v12, [Ljava/lang/Class;

    const-class v14, Ljava/lang/String;

    aput-object v14, v12, v10

    const-class v14, Ljava/util/List;

    aput-object v14, v12, v0

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v14, v12, v11

    aput-object v5, v12, v7

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v12, v9

    const-string v5, "b70"

    .line 63
    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v12, v13

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v12, v15

    const-class v5, Ljava/util/Set;

    aput-object v5, v12, v16

    aput-object v4, v12, v8

    const/16 v4, 0x9

    aput-object v2, v12, v4

    const/16 v4, 0xa

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v12, v4

    const/16 v4, 0xb

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v12, v4

    .line 62
    invoke-virtual {v3, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/AuraPanelUi;->mPf2d:Ljava/lang/reflect/Method;

    .line 65
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 67
    const-string v3, "k"

    new-array v4, v0, [Ljava/lang/Class;

    const-string v5, "so5"

    invoke-static {v5}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v10

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/AuraPanelUi;->mComposerK:Ljava/lang/reflect/Method;

    .line 68
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 69
    const-string v0, "h21"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "a"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPanelUi;->sB70Local:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    monitor-exit v1

    return-void

    .line 46
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;
    .locals 6

    .line 127
    :try_start_0
    invoke-static {}, Laurabuyfix/AuraPanelUi;->ensureRefl()V

    .line 128
    const v0, 0x13579bdf

    xor-int/2addr v0, p0

    .line 129
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 130
    new-instance v3, Laurabuyfix/AuraPanelUi$2;

    invoke-direct {v3, p2}, Laurabuyfix/AuraPanelUi$2;-><init>(Laurabuyfix/AuraPanelUi$RowContent;)V

    invoke-static {v3}, Laurabuyfix/AuraPanelUi;->cd2Proxy(Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;

    move-result-object p2

    .line 137
    const-class v3, Laurabuyfix/CRef;

    .line 138
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Class;

    const-string v4, "cd2"

    .line 139
    invoke-static {v4}, Laurabuyfix/AuraPanelUi;->tryCls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    new-instance v4, Laurabuyfix/AuraPanelUi$3;

    invoke-direct {v4, p1, v2}, Laurabuyfix/AuraPanelUi$3;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    invoke-static {v3, v1, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 167
    invoke-static {v0, p2}, Laurabuyfix/AuraPanelUi;->newJ21(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    aput-object p2, v2, v5

    .line 168
    invoke-static {p0, p1}, Laurabuyfix/AuraPanelUi;->newJ21(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 169
    :catchall_0
    move-exception p0

    .line 170
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 171
    const/4 p0, 0x0

    return-object p0
.end method

.method private static newJ21(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 81
    invoke-static {}, Laurabuyfix/AuraPanelUi;->ensureRefl()V

    .line 82
    sget-object v0, Laurabuyfix/AuraPanelUi;->ctorJ21:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const/4 p0, 0x2

    aput-object p1, v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static safeUnit()Ljava/lang/Object;
    .locals 1

    .line 74
    :try_start_0
    sget-object v0, Laurabuyfix/AuraPanelUi;->sUnit:Ljava/lang/Object;

    if-nez v0, :cond_0

    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/AuraPanelUi;->sUnit:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    :cond_0
    goto :goto_0

    .line 75
    :catchall_0
    move-exception v0

    .line 77
    :goto_0
    sget-object v0, Laurabuyfix/AuraPanelUi;->sUnit:Ljava/lang/Object;

    return-object v0
.end method

.method private static tryCls(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 116
    :try_start_0
    invoke-static {p0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 117
    :catchall_0
    move-exception p0

    .line 118
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
