.class public final LSearchLock;
.super Ljava/lang/Object;
.source "SearchLock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LSearchLock$Chain;
    }
.end annotation


# static fields
.field private static final SOURCES:[Ljava/lang/String;

.field private static ctorVw0:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static fVw0Count:Ljava/lang/reflect/Field;

.field private static fVw0List:Ljava/lang/reflect/Field;

.field private static fVw0More:Ljava/lang/reflect/Field;

.field private static mSearchI:Ljava/lang/reflect/Method;

.field private static mThrowOnFailure:Ljava/lang/reflect/Method;

.field private static sC66Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sLlu6Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile sReflReady:Z

.field private static volatile sSuspendedObj:Ljava/lang/Object;

.field private static sUl2Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sV50Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sVw0Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sY91Cls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 15
    const-string v0, "qq"

    const-string v1, "kugou"

    const-string v2, "netease"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, LSearchLock;->SOURCES:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    sput-boolean v0, LSearchLock;->sReflReady:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->SOURCES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->mSearchI:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/Object;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->sSuspendedObj:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->mThrowOnFailure:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/Class;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/reflect/Field;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->fVw0List:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/reflect/Field;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->fVw0Count:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/reflect/Field;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->fVw0More:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/reflect/Constructor;
    .locals 1

    .line 14
    sget-object v0, LSearchLock;->ctorVw0:Ljava/lang/reflect/Constructor;

    return-object v0
.end method

.method public static canonical(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    const-string p0, "all"

    return-object p0
.end method

.method public static hideRow()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static hideRow(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method private static declared-synchronized initRefl()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, LSearchLock;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-boolean v1, LSearchLock;->sReflReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 40
    :cond_0
    :try_start_1
    const-string v1, "v50"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sV50Cls:Ljava/lang/Class;

    .line 41
    const-string v1, "c66"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sC66Cls:Ljava/lang/Class;

    .line 42
    const-string v1, "lu6"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sLlu6Cls:Ljava/lang/Class;

    .line 43
    const-string v1, "vw0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    .line 44
    const-string v1, "y91"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sY91Cls:Ljava/lang/Class;

    .line 45
    const-string v1, "ul2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, LSearchLock;->sUl2Cls:Ljava/lang/Class;

    .line 46
    sget-object v1, LSearchLock;->sV50Cls:Ljava/lang/Class;

    const-string v8, "i"

    const-class v3, Ljava/lang/String;

    sget-object v4, LSearchLock;->sC66Cls:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    sget-object v7, LSearchLock;->sLlu6Cls:Ljava/lang/Class;

    move-object v2, v1

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, LSearchLock;->mSearchI:Ljava/lang/reflect/Method;

    .line 47
    sget-object v1, LSearchLock;->sUl2Cls:Ljava/lang/Class;

    const-string v2, "O0"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, LSearchLock;->mThrowOnFailure:Ljava/lang/reflect/Method;

    .line 48
    sget-object v1, LSearchLock;->sY91Cls:Ljava/lang/Class;

    const-string v2, "i"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, LSearchLock;->sSuspendedObj:Ljava/lang/Object;

    .line 49
    sget-object v1, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    const-class v2, Ljava/util/List;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v5, Ljava/lang/Integer;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    sput-object v1, LSearchLock;->ctorVw0:Ljava/lang/reflect/Constructor;

    .line 50
    sget-object v1, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, LSearchLock;->fVw0List:Ljava/lang/reflect/Field;

    .line 51
    sget-object v1, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    const-string v2, "b"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, LSearchLock;->fVw0Count:Ljava/lang/reflect/Field;

    .line 52
    sget-object v1, LSearchLock;->sVw0Cls:Ljava/lang/Class;

    const-string v2, "c"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, LSearchLock;->fVw0More:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 53
    sput-boolean v1, LSearchLock;->sReflReady:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static intercept(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 62
    const-string v0, "all"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v0, 0x0

    if-nez p4, :cond_0

    return-object v0

    :cond_0
    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-nez p5, :cond_1

    goto :goto_0

    .line 65
    :cond_1
    :try_start_0
    invoke-static {}, LSearchLock;->initRefl()V

    .line 66
    new-instance p4, LSearchLock$Chain;

    move-object v6, p5

    check-cast v6, Lm81;

    move-object v1, p4

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, LSearchLock$Chain;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ILm81;)V

    .line 67
    sget-object p0, LSearchLock$Chain;->START:Ljava/lang/Object;

    invoke-virtual {p4, p0}, LSearchLock$Chain;->o(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 69
    :catchall_0
    :try_start_1
    sget-object p0, LSearchLock;->ctorVw0:Ljava/lang/reflect/Constructor;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p3, p2, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static source()Ljava/lang/String;
    .locals 1

    .line 27
    const-string v0, "all"

    return-object v0
.end method
