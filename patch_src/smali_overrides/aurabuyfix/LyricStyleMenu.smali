.class public final Laurabuyfix/LyricStyleMenu;
.super Ljava/lang/Object;
.source "LyricStyleMenu.java"


# static fields
.field private static final NAMES:[Ljava/lang/String;

.field private static mRg3Item:Ljava/lang/reflect/Method;

.field private static sItemJ21:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 10
    const-string v0, "\u9ed8\u8ba4\uff08\u539f\u751f\u9010\u5b57\uff09"

    const-string v1, "\u7eaf\u51c0\u6e10\u53d8\u5361\u62c9 OK"

    const-string v2, "\u9010\u5b57\u5f39\u6027\u8dc3\u52a8"

    const-string v3, "\u67d4\u5149\u547c\u5438\u6655\u67d3"

    const-string v4, "\u6d41\u5149\u63a0\u5f71\uff08\u5f53\u524d\u53e5\uff09"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricStyleMenu;->NAMES:[Ljava/lang/String;

    .line 18
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/LyricStyleMenu;->sItemJ21:Ljava/lang/Object;

    .line 19
    sput-object v0, Laurabuyfix/LyricStyleMenu;->mRg3Item:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 9
    sget-object v0, Laurabuyfix/LyricStyleMenu;->NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method public static append(Ljava/lang/Object;)V
    .locals 4

    .line 26
    if-nez p0, :cond_0

    return-void

    .line 27
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/LyricStyleMenu;->ensureInit()V

    .line 28
    sget-object v0, Laurabuyfix/LyricStyleMenu;->mRg3Item:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    sget-object v1, Laurabuyfix/LyricStyleMenu;->sItemJ21:Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 29
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    const/4 v3, 0x0

    aput-object v3, v2, p0

    const/4 p0, 0x2

    aput-object v1, v2, p0

    const/4 p0, 0x3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, p0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    :cond_1
    goto :goto_0

    .line 31
    :catchall_0
    move-exception p0

    .line 32
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 34
    :goto_0
    return-void
.end method

.method private static declared-synchronized ensureInit()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-class v0, Laurabuyfix/LyricStyleMenu;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Laurabuyfix/LyricStyleMenu;->sItemJ21:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 38
    :cond_0
    :try_start_1
    const-string v1, "rg3"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 39
    const-string v2, "m0"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-class v4, Ljava/lang/Object;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    const-string v6, "cd2"

    invoke-static {v6}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v3, v4

    const/4 v4, 0x3

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleMenu;->mRg3Item:Ljava/lang/reflect/Method;

    .line 40
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 42
    const v1, 0x4c7951a1    # 6.5357444E7f

    const-string v2, "\u6b4c\u8bcd\u6837\u5f0f"

    new-instance v3, Laurabuyfix/LyricStyleMenu$1;

    invoke-direct {v3}, Laurabuyfix/LyricStyleMenu$1;-><init>()V

    invoke-static {v1, v2, v3}, Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/LyricStyleMenu;->sItemJ21:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    monitor-exit v0

    return-void

    .line 36
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
