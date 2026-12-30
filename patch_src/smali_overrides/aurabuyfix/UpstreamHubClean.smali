.class public final Laurabuyfix/UpstreamHubClean;
.super Ljava/lang/Object;
.source "UpstreamHubClean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/UpstreamHubClean$ItemBody;,
        Laurabuyfix/UpstreamHubClean$Writer;,
        Laurabuyfix/UpstreamHubClean$ValReader;
    }
.end annotation


# static fields
.field private static cJ21:Ljava/lang/reflect/Constructor; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsCd2:Ljava/lang/Class; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static mCls:Ljava/lang/reflect/Method; = null

.field private static mH21C:Ljava/lang/reflect/Method; = null

.field private static mH21D:Ljava/lang/reflect/Method; = null

.field private static mH21F:Ljava/lang/reflect/Method; = null

.field private static mMutableState:Ljava/lang/reflect/Method; = null

.field private static mSn7I:Ljava/lang/reflect/Method; = null

.field private static mStGet:Ljava/lang/reflect/Method; = null

.field private static mStSet:Ljava/lang/reflect/Method; = null

.field private static sInitOk:Z = false

.field private static sInitTried:Z = false

.field private static final sLastToggleMs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/UpstreamHubClean;->sStates:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/UpstreamHubClean;->sLastToggleMs:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static MemGuardEnsure()V
    .locals 3

    .line 361
    :try_start_0
    const-string v0, "aurabuyfix.MemGuard"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "ensureInit"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static ModelIdleGuardEnsure()V
    .locals 3

    .line 357
    :try_start_0
    const-string v0, "aurabuyfix.ModelIdleGuard"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "ensureStarted"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderGroupPlayQueue(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0, p1, p2, p3}, Laurabuyfix/UpstreamHubClean;->renderGroup(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V

    return-void
.end method

.method static synthetic access$1000()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mH21F:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mH21D:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1200([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->findComposer([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300()Ljava/lang/Object;
    .locals 1

    .line 14
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->safeUnit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderGroupLyrics(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderGroupSourceLogin(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderGroupVisual(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderGroupMix(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mSn7I:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mH21C:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/reflect/Method;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mStSet:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$900()Ljava/util/Map;
    .locals 1

    .line 14
    sget-object v0, Laurabuyfix/UpstreamHubClean;->sLastToggleMs:Ljava/util/Map;

    return-object v0
.end method

.method private static choiceRow(Ljava/lang/Object;ILjava/lang/String;ILjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 216
    invoke-static {p2, p3}, Laurabuyfix/HubEnv;->prefInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_1

    .line 217
    array-length p5, p5

    if-lt v0, p5, :cond_0

    goto :goto_0

    :cond_0
    move v5, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v5, p3

    .line 218
    :goto_1
    new-instance v6, Laurabuyfix/UpstreamHubClean$10;

    invoke-direct {v6, p2}, Laurabuyfix/UpstreamHubClean$10;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    move v2, p1

    move-object v3, p4

    move-object v4, p6

    invoke-static/range {v1 .. v6}, Laurabuyfix/AuraPanelUi;->addChoice(Ljava/lang/Object;ILjava/lang/String;[Ljava/lang/String;ILaurabuyfix/AuraPanelUi$ChoiceCb;)V

    return-void
.end method

.method private static clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 309
    new-instance v0, Laurabuyfix/UpstreamHubClean$16;

    invoke-direct {v0, p4, p2, p3, p0}, Laurabuyfix/UpstreamHubClean$16;-><init>(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void
.end method

.method private static cls(Ljava/lang/String;)Ljava/lang/Class;
    .locals 2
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
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mCls:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0
.end method

.method private static findComposer([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 350
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    .line 351
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "yd2"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 353
    :cond_2
    array-length v1, p0

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    aget-object v0, p0, v2

    :cond_3
    return-object v0
.end method

.method private static declared-synchronized initRefl()V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Laurabuyfix/UpstreamHubClean;

    monitor-enter v0

    .line 30
    :try_start_0
    sget-boolean v1, Laurabuyfix/UpstreamHubClean;->sInitTried:Z

    if-eqz v1, :cond_0

    sget-boolean v2, Laurabuyfix/UpstreamHubClean;->sInitOk:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-eqz v1, :cond_2

    .line 31
    :try_start_1
    sget-boolean v1, Laurabuyfix/UpstreamHubClean;->sInitOk:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "upstream_clean_init_failed_once"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 32
    sput-boolean v1, Laurabuyfix/UpstreamHubClean;->sInitTried:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v2, 0x0

    .line 34
    :try_start_2
    const-string v3, "aurabuyfix.CRef"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 35
    const-string v4, "cls"

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/UpstreamHubClean;->mCls:Ljava/lang/reflect/Method;

    .line 36
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 37
    const-string v4, "mutableState"

    const-class v5, Ljava/lang/Object;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/UpstreamHubClean;->mMutableState:Ljava/lang/reflect/Method;

    .line 38
    const-string v4, "stGet"

    const-class v5, Ljava/lang/Object;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Laurabuyfix/UpstreamHubClean;->mStGet:Ljava/lang/reflect/Method;

    .line 39
    const-string v4, "stSet"

    const-class v5, Ljava/lang/Object;

    const-class v6, Ljava/lang/Object;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Laurabuyfix/UpstreamHubClean;->mStSet:Ljava/lang/reflect/Method;

    .line 40
    sget-object v3, Laurabuyfix/UpstreamHubClean;->mMutableState:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 41
    sget-object v3, Laurabuyfix/UpstreamHubClean;->mStGet:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 42
    sget-object v3, Laurabuyfix/UpstreamHubClean;->mStSet:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 44
    const-string v3, "cd2"

    invoke-static {v3}, Laurabuyfix/UpstreamHubClean;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Laurabuyfix/UpstreamHubClean;->clsCd2:Ljava/lang/Class;

    .line 45
    const-string v3, "xc2"

    invoke-static {v3}, Laurabuyfix/UpstreamHubClean;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 46
    const-string v4, "j21"

    invoke-static {v4}, Laurabuyfix/UpstreamHubClean;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 47
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    sput-object v3, Laurabuyfix/UpstreamHubClean;->cJ21:Ljava/lang/reflect/Constructor;

    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 50
    const-string v3, "sn7"

    invoke-static {v3}, Laurabuyfix/UpstreamHubClean;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 51
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_1
    const/4 v6, 0x2

    const/4 v7, 0x3

    if-ge v5, v4, :cond_4

    aget-object v8, v3, v5

    .line 52
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 53
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "i"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_3

    array-length v10, v9

    if-ne v10, v7, :cond_3

    aget-object v10, v9, v2

    .line 54
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "j21"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    aget-object v9, v9, v6

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_3

    .line 55
    sput-object v8, Laurabuyfix/UpstreamHubClean;->mSn7I:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 59
    :cond_4
    :goto_2
    const-string v3, "h21"

    invoke-static {v3}, Laurabuyfix/UpstreamHubClean;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 60
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_3
    if-ge v5, v4, :cond_9

    aget-object v8, v3, v5

    .line 61
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v9

    if-nez v9, :cond_5

    goto/16 :goto_4

    .line 62
    :cond_5
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 63
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "c"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v11, 0x4

    if-eqz v10, :cond_6

    array-length v10, v9

    if-ne v10, v11, :cond_6

    aget-object v10, v9, v2

    const-class v12, Ljava/lang/String;

    if-ne v10, v12, :cond_6

    aget-object v10, v9, v1

    .line 64
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v12, "cd2"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    aget-object v10, v9, v6

    .line 65
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v12, "yd2"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    aget-object v10, v9, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v12, :cond_6

    .line 66
    sput-object v8, Laurabuyfix/UpstreamHubClean;->mH21C:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto/16 :goto_4

    .line 67
    :cond_6
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v12, "f"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v12, 0x7

    const/4 v13, 0x6

    const/16 v14, 0x8

    if-eqz v10, :cond_7

    array-length v10, v9

    if-ne v10, v14, :cond_7

    aget-object v10, v9, v2

    const-class v15, Ljava/lang/String;

    if-ne v10, v15, :cond_7

    aget-object v10, v9, v1

    const-class v15, Ljava/lang/String;

    if-ne v10, v15, :cond_7

    aget-object v10, v9, v6

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v10, v15, :cond_7

    aget-object v10, v9, v7

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v10, v15, :cond_7

    aget-object v10, v9, v11

    .line 69
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v15, "nc2"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    aget-object v10, v9, v13

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v15, :cond_7

    aget-object v10, v9, v12

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v15, :cond_7

    .line 71
    sput-object v8, Laurabuyfix/UpstreamHubClean;->mH21F:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_4

    .line 72
    :cond_7
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v15, "d"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    array-length v10, v9

    if-ne v10, v14, :cond_8

    aget-object v10, v9, v2

    const-class v14, Ljava/lang/String;

    if-ne v10, v14, :cond_8

    aget-object v10, v9, v1

    const-class v14, Ljava/lang/String;

    if-ne v10, v14, :cond_8

    aget-object v10, v9, v6

    sget-object v14, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v10, v14, :cond_8

    aget-object v10, v9, v7

    .line 74
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v14, "bd2"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    aget-object v10, v9, v11

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "lc2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    aget-object v10, v9, v13

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_8

    aget-object v9, v9, v12

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_8

    .line 76
    sput-object v8, Laurabuyfix/UpstreamHubClean;->mH21D:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    :cond_8
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3

    .line 79
    :cond_9
    sget-object v3, Laurabuyfix/UpstreamHubClean;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_a

    sget-object v3, Laurabuyfix/UpstreamHubClean;->mH21D:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_a

    sget-object v3, Laurabuyfix/UpstreamHubClean;->mSn7I:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_a

    .line 82
    sput-boolean v1, Laurabuyfix/UpstreamHubClean;->sInitOk:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    monitor-exit v0

    return-void

    .line 80
    :cond_a
    :try_start_3
    new-instance v1, Ljava/lang/Exception;

    const-string v3, "missing native methods"

    invoke-direct {v1, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v1

    .line 84
    :try_start_4
    sput-boolean v2, Laurabuyfix/UpstreamHubClean;->sInitOk:Z

    .line 85
    new-instance v2, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init err: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static makeJ21(ILaurabuyfix/UpstreamHubClean$ItemBody;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 324
    new-instance v0, Laurabuyfix/UpstreamHubClean$17;

    invoke-direct {v0, p1}, Laurabuyfix/UpstreamHubClean$17;-><init>(Laurabuyfix/UpstreamHubClean$ItemBody;)V

    .line 340
    sget-object p1, Laurabuyfix/UpstreamHubClean;->clsCd2:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    sget-object v1, Laurabuyfix/UpstreamHubClean;->clsCd2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v1, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 341
    sget-object v0, Laurabuyfix/UpstreamHubClean;->cJ21:Ljava/lang/reflect/Constructor;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 96
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->initRefl()V

    .line 97
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->ModelIdleGuardEnsure()V

    .line 98
    invoke-static {}, Laurabuyfix/UpstreamHubClean;->MemGuardEnsure()V

    .line 99
    invoke-static {}, Laurabuyfix/LoginHealth;->startSampling()V

    .line 100
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mH21C:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 101
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderFlatRows(Ljava/lang/Object;)V

    return-void

    .line 104
    :cond_1
    new-instance v0, Laurabuyfix/UpstreamHubClean$1;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$1;-><init>()V

    const v1, 0x5b22000

    invoke-static {v1, v0}, Laurabuyfix/UpstreamHubClean;->makeJ21(ILaurabuyfix/UpstreamHubClean$ItemBody;)Ljava/lang/Object;

    move-result-object v0

    .line 123
    new-instance v1, Laurabuyfix/UpstreamHubClean$2;

    invoke-direct {v1, v0, p0}, Laurabuyfix/UpstreamHubClean$2;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v0, 0x5b22999

    invoke-static {p0, v0, v1}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 129
    :catchall_0
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderFlatFallbackQuiet(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static renderFlatFallbackQuiet(Ljava/lang/Object;)V
    .locals 0

    .line 135
    :try_start_0
    invoke-static {p0}, Laurabuyfix/UpstreamHubClean;->renderFlatRows(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static renderFlatRows(Ljava/lang/Object;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 140
    const-string v5, "\u9884\u53d6\u4e0b\u9996\u97f3\u9891\u4e0e\u5c01\u9762\uff0c\u8fde\u7eed\u5feb\u5207\u81ea\u52a8\u4e22\u5f03\u8fc7\u671f\u4efb\u52a1"

    const/4 v6, 0x0

    const v1, 0x5b30001

    const-string v2, "cut_prefetch_enabled"

    const/4 v3, 0x1

    const-string v4, "\u5207\u6b4c\u9884\u70ed\u4e0e\u961f\u5217\u52a0\u901f"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v12, "\u5f00\u542f\u5361\u62c9 OK \u5f0f\u9010\u5b57\u9ad8\u4eae"

    const/4 v13, 0x0

    const v8, 0x5b30002

    const-string v9, "ai_word_lyrics_enabled"

    const/4 v10, 0x0

    const-string v11, "\u9010\u5b57\u6b4c\u8bcd"

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v5, "\u6b4c\u66f2\u524d\u594f\u65e0\u4eba\u58f0\u65f6\u5728\u6b4c\u8bcd\u4f4d\u7f6e\u663e\u793a\u52a8\u6001\u7701\u7565\u53f7"

    const v1, 0x5b30003

    const-string v2, "intro_wait_dots"

    const/4 v3, 0x0

    const-string v4, "\u524d\u594f\u7b49\u5f85\u7701\u7565\u53f7"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v12, "\u589e\u5f3a\u9177\u72d7\u6982\u5ff5\u7248\u6b4c\u5355\u94fe\u63a5\u89e3\u6790"

    const v8, 0x5b30004

    const-string v9, "kugou_fix_enabled"

    const-string v11, "\u9177\u72d7\u94fe\u63a5\u4fee\u590d"

    invoke-static/range {v7 .. v13}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v3

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->hasToken()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->statusText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u4e0a\u62a5\u542c\u6b4c\u8bb0\u5f55\u5230 ListenBrainz"

    :goto_0
    move-object v5, v0

    const/4 v6, 0x0

    const v1, 0x5b30005

    const-string v2, "listenbrainz_enabled_mirror"

    const-string v4, "ListenBrainz \u542c\u6b4c\u4e0a\u62a5"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v12, "\u5f00\u542f\u540e\u63d0\u5347\u5217\u8868\u4e0e\u52a8\u753b\u6d41\u7545\u5ea6\uff08\u9700\u91cd\u8fdb\u9875\u9762\uff09"

    const-string v13, "UpstreamHub$6"

    const v8, 0x5b30006

    const-string v9, "high_refresh_rate_enabled"

    const/4 v10, 0x0

    const-string v11, "\u5f3a\u5236\u9ad8\u5237\u65b0\u7387"

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v5, "\u4fee\u590d\u64ad\u653e\u9875\u5c55\u5f00\u65f6\u80cc\u666f\u4eae\u5ea6\u8df3\u53d8"

    const v1, 0x5b30007

    const-string v2, "seamless_dim_fix"

    const/4 v3, 0x1

    const-string v4, "\u4e00\u955c\u538b\u6697\u5e73\u6ed1\u8fc7\u6e21"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v12, "\u4f18\u5316 114 BPM \u8282\u62cd\u5148\u9a8c\u3001\u589e\u76ca\u8f6f\u819d\u4fdd\u62a4\u4e0e\u5c3e\u7a97\u5bf9\u9f50"

    const/4 v13, 0x0

    const v8, 0x5b30008

    const-string v9, "auramix_v3_enabled"

    const/4 v10, 0x1

    const-string v11, "\u667a\u80fd\u6df7\u97f3\u589e\u5f3a\u7b97\u6cd5"

    invoke-static/range {v7 .. v13}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v5, "\u6291\u5236\u54cd\u5ea6\u8865\u507f\u5e26\u6765\u7684\u7a81\u589e\u97f3\u91cf\u4e0e\u5cf0\u503c\u6bdb\u523a"

    const v1, 0x5b30009

    const-string v2, "auramix_v3_gain"

    const-string v4, "\u6df7\u97f3\u54cd\u5ea6\u5e73\u6ed1\u4fdd\u62a4"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    new-instance v0, Laurabuyfix/UpstreamHubClean$3;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$3;-><init>()V

    const v1, 0x5b30012

    const-string v2, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    const-string v3, "\u73af\u5883\u58f0\u4e0e\u80cc\u666f\u97f3"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 152
    new-instance v0, Laurabuyfix/UpstreamHubClean$4;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$4;-><init>()V

    const v1, 0x5b30013

    const-string v2, "\u4e09\u5e73\u53f0\u767b\u5f55\u72b6\u6001"

    const-string v3, "QQ \u97f3\u4e50 / \u9177\u72d7\u6982\u5ff5\u7248 / \u7f51\u6613\u4e91\u97f3\u4e50"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 155
    new-instance v0, Laurabuyfix/UpstreamHubClean$5;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$5;-><init>()V

    const v1, 0x5b30014

    const-string v2, "\u767b\u5f55\u5065\u5eb7\u4e0e\u5f02\u5e38\u8bb0\u5f55"

    const-string v3, "\u67e5\u770b\u767b\u5f55\u72b6\u6001\u53d8\u5316\u4e0e\u5931\u6548\u573a\u666f\u8bb0\u5f55"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static renderGroup(Ljava/lang/Object;ILjava/lang/String;Laurabuyfix/UpstreamHubClean$ItemBody;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 161
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mH21C:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    add-int/lit8 v0, p1, 0x32

    .line 162
    invoke-static {v0, p3}, Laurabuyfix/UpstreamHubClean;->makeJ21(ILaurabuyfix/UpstreamHubClean$ItemBody;)Ljava/lang/Object;

    move-result-object p3

    .line 164
    new-instance v0, Laurabuyfix/UpstreamHubClean$6;

    invoke-direct {v0, p2, p3, p0}, Laurabuyfix/UpstreamHubClean$6;-><init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    goto :goto_0

    .line 170
    :cond_0
    invoke-interface {p3, p0}, Laurabuyfix/UpstreamHubClean$ItemBody;->run(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static renderGroupLyrics(Ljava/lang/Object;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 180
    const-string v5, "\u5f00\u542f\u5361\u62c9 OK \u5f0f\u9010\u5b57\u9ad8\u4eae"

    const/4 v6, 0x0

    const v1, 0x5b22201

    const-string v2, "ai_word_lyrics_enabled"

    const/4 v3, 0x0

    const-string v4, "\u9010\u5b57\u6b4c\u8bcd"

    move-object v0, p0

    nop

    .line 181
    const-string v12, "\u524d\u594f\u65e0\u4eba\u58f0\u65f6\u5728\u6b4c\u8bcd\u4f4d\u7f6e\u663e\u793a\u52a8\u6001\u7701\u7565\u53f7"

    const/4 v13, 0x0

    const v8, 0x5b22202

    const-string v9, "intro_wait_dots"

    const/4 v10, 0x0

    const-string v11, "\u524d\u594f\u7b49\u5f85\u7701\u7565\u53f7"

    move-object v7, p0

    nop

    .line 182
    new-instance v0, Laurabuyfix/UpstreamHubClean$7;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$7;-><init>()V

    const v1, 0x5b22203

    const-string v2, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    const-string v3, "\u73af\u5883\u58f0\u4e0e\u80cc\u666f\u97f3\u6df7\u97f3"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static renderGroupMix(Ljava/lang/Object;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 205
    const-string v5, "114 BPM \u8282\u62cd\u5148\u9a8c\u3001\u589e\u76ca\u8f6f\u819d\u4e0e\u5c3e\u7a97\u7f51\u683c\u5bf9\u9f50"

    const/4 v6, 0x0

    const v1, 0x5b22501

    const-string v2, "auramix_v3_enabled"

    const/4 v3, 0x1

    const-string v4, "\u667a\u80fd\u6df7\u97f3\u589e\u5f3a\u7b97\u6cd5"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v12, "\u9650\u5236\u8865\u507f\u589e\u76ca\u4e0a\u9650\u5e76\u5e73\u6ed1\u97f3\u91cf\u5fae\u8c03"

    const/4 v13, 0x0

    const v8, 0x5b22502

    const-string v9, "auramix_v3_gain"

    const/4 v10, 0x1

    const-string v11, "\u6df7\u97f3\u54cd\u5ea6\u5e73\u6ed1\u4fdd\u62a4"

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string v5, "\u7b49\u529f\u7387\u66f2\u7ebf\u878d\u5408\u4e0e BPM \u81ea\u9002\u5e94\u6df7\u97f3\uff0c\u5dee\u5f02\u5927\u65f6\u5e73\u6ed1\u9000\u5316"

    const v1, 0x5b22503

    const-string v2, "mix_xfade_enabled"

    const-string v4, "\u81ea\u7136\u4ea4\u53c9\u6de1\u5316\u589e\u5f3a"

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v0, "\u77ed"

    const-string v1, "\u6807\u51c6"

    const-string v2, "\u957f"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v9

    const v4, 0x5b22504

    const-string v5, "mix_xfade_duration"

    const/4 v6, 0x1

    const-string v7, "\u6df7\u97f3\u8fc7\u6e21\u65f6\u957f"

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Laurabuyfix/UpstreamHubClean;->choiceRow(Ljava/lang/Object;ILjava/lang/String;ILjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 210
    const-string v0, "\u67d4\u548c"

    const-string v1, "\u9c9c\u660e"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const v3, 0x5b22505

    const-string v4, "mix_xfade_strength"

    const/4 v5, 0x0

    const-string v6, "\u6df7\u97f3\u6de1\u5316\u5f3a\u5ea6"

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Laurabuyfix/UpstreamHubClean;->choiceRow(Ljava/lang/Object;ILjava/lang/String;ILjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private static renderGroupPlayQueue(Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 175
    const-string v5, "\u9884\u53d6\u4e0b\u9996\u97f3\u9891\u4e0e\u5c01\u9762\uff0c\u8fde\u7eed\u5feb\u5207\u81ea\u52a8\u4e22\u5f03\u8fc7\u671f\u4efb\u52a1"

    const/4 v6, 0x0

    const v1, 0x5b22101

    const-string v2, "cut_prefetch_enabled"

    const/4 v3, 0x1

    const-string v4, "\u5207\u6b4c\u9884\u70ed\u4e0e\u961f\u5217\u52a0\u901f"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v0, "\u542f\u52a8\u81ea\u52a8\u7eed\u64ad"

    const-string v1, "\u975e\u624b\u52a8\u6682\u505c\u7684\u60c5\u51b5\u4e0b\uff0c\u4e0b\u6b21\u6253\u5f00\u81ea\u52a8\u6062\u590d\u64ad\u653e\u4e0e\u8fdb\u5ea6"

    const v2, 0x5b22102

    const-string v3, "auto_resume_on_start"

    invoke-static {p0, v2, v3, v0, v1}, Laurabuyfix/UpstreamHubClean;->toggleModSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static renderGroupSourceLogin(Ljava/lang/Object;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 188
    const-string v5, "\u589e\u5f3a\u9177\u72d7\u6982\u5ff5\u7248\u5206\u4eab\u94fe\u63a5\u89e3\u6790"

    const/4 v6, 0x0

    const v1, 0x5b22301

    const-string v2, "kugou_fix_enabled"

    const/4 v3, 0x0

    const-string v4, "\u9177\u72d7\u94fe\u63a5\u4fee\u590d"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->enabled()Z

    move-result v10

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->hasToken()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/ListenBrainzHub;->statusText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u4e0a\u62a5\u542c\u6b4c\u8bb0\u5f55\u5230 ListenBrainz"

    :goto_0
    move-object v12, v0

    const/4 v13, 0x0

    const v8, 0x5b22302

    const-string v9, "listenbrainz_enabled_mirror"

    const-string v11, "ListenBrainz \u542c\u6b4c\u4e0a\u62a5"

    move-object v7, p0

    nop

    .line 190
    new-instance v0, Laurabuyfix/UpstreamHubClean$8;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$8;-><init>()V

    const v1, 0x5b22303

    const-string v2, "\u4e09\u5e73\u53f0\u767b\u5f55\u72b6\u6001"

    const-string v3, "QQ \u97f3\u4e50 / \u9177\u72d7\u6982\u5ff5\u7248 / \u7f51\u6613\u4e91\u97f3\u4e50\u767b\u5f55\u7ba1\u7406"

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 193
    new-instance v0, Laurabuyfix/UpstreamHubClean$9;

    invoke-direct {v0}, Laurabuyfix/UpstreamHubClean$9;-><init>()V

    const v1, 0x5b22304

    const-string v2, "\u767b\u5f55\u5065\u5eb7\u4e0e\u5f02\u5e38\u8bb0\u5f55"

    const-string v3, "\u767b\u5f55\u6301\u4e45\u72b6\u6001\u91c7\u6837\u3001\u5931\u6548\u8bb0\u5f55\u4e0e\u5f02\u5e38\u63d0\u793a\u6d4b\u8bd5"

    nop

    return-void
.end method

.method private static renderGroupVisual(Ljava/lang/Object;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 199
    const-string v5, "\u5f00\u542f\u540e\u5217\u8868\u4e0e\u52a8\u753b\u66f4\u6d41\u7545\uff08\u5207\u6362\u540e\u91cd\u8fdb\u8bbe\u7f6e\u751f\u6548\uff09"

    const-string v6, "UpstreamHub$6"

    const v1, 0x5b22401

    const-string v2, "high_refresh_rate_enabled"

    const/4 v3, 0x0

    const-string v4, "\u5f3a\u5236\u9ad8\u5237\u65b0\u7387"

    move-object v0, p0

    nop

    .line 200
    const-string v12, "\u80cc\u666f\u538b\u6697\u968f\u5c55\u5f00\u8fdb\u5ea6\u5e73\u6ed1\u6e10\u663e\uff0c\u5173\u95ed\u5219\u6062\u590d\u7ebf\u6027\u8fc7\u6e21"

    const/4 v13, 0x0

    const v8, 0x5b22402

    const-string v9, "seamless_dim_fix"

    const/4 v10, 0x1

    const-string v11, "\u4e00\u955c\u538b\u6697\u5e73\u6ed1\u8fc7\u6e21"

    move-object v7, p0

    nop

    .line 201
    const-string v5, "\u5207\u5230\u540e\u53f0\u6216\u9501\u5c4f\u65f6\u6682\u505c\u52a8\u6001\u5c01\u9762\u4e0e\u9640\u87ba\u4eea\u91c7\u6837\uff0c\u667a\u80fd\u6536\u62e2\u5c01\u9762\u7f13\u5b58"

    const/4 v6, 0x0

    const v1, 0x5b22403

    const-string v2, "bg_power_adapt_enabled"

    const/4 v3, 0x1

    const-string v4, "\u540e\u53f0\u529f\u8017\u4e0e\u5185\u5b58\u81ea\u9002\u5e94"

    nop


    .line 203
    new-instance v0, Laurabuyfix/IconSwitch$RowClick;

    invoke-direct {v0}, Laurabuyfix/IconSwitch$RowClick;-><init>()V

    const v1, 0x5b22404

    const-string v2, "\u684c\u9762\u56fe\u6807"

    invoke-static {}, Laurabuyfix/IconSwitch;->summary()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v1, v2, v3, v0}, Laurabuyfix/UpstreamHubClean;->clickRow(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static/range {p0 .. p0}, Laurabuyfix/MotionFxSettings;->renderRow(Ljava/lang/Object;)V
    return-void
.end method

.method private static safeUnit()Ljava/lang/Object;
    .locals 1

    .line 345
    :try_start_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static toggleHub(Ljava/lang/Object;ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 227
    new-instance v5, Laurabuyfix/UpstreamHubClean$11;

    invoke-direct {v5, p2, p6}, Laurabuyfix/UpstreamHubClean$11;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Laurabuyfix/UpstreamHubClean$12;

    invoke-direct {v6, p2}, Laurabuyfix/UpstreamHubClean$12;-><init>(Ljava/lang/String;)V

    move-object v0, p0

    move v1, p1

    move-object v2, p4

    move-object v3, p5

    move v4, p3

    invoke-static/range {v0 .. v6}, Laurabuyfix/UpstreamHubClean;->toggleInternal(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/UpstreamHubClean$Writer;Laurabuyfix/UpstreamHubClean$ValReader;)V

    return-void
.end method

.method private static toggleInternal(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/UpstreamHubClean$Writer;Laurabuyfix/UpstreamHubClean$ValReader;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 271
    sget-object v0, Laurabuyfix/UpstreamHubClean;->sStates:Ljava/util/Map;

    monitor-enter v0

    .line 272
    :try_start_0
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 274
    sget-object v1, Laurabuyfix/UpstreamHubClean;->mMutableState:Ljava/lang/reflect/Method;

    invoke-interface {p6, p4}, Laurabuyfix/UpstreamHubClean$ValReader;->read(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 275
    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    move-object v3, v1

    .line 278
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 279
    sget-object v0, Laurabuyfix/UpstreamHubClean;->sLastToggleMs:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-nez v0, :cond_1

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_0

    .line 280
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long v0, v4, v0

    :goto_0
    const-wide/16 v4, 0x258

    cmp-long v0, v0, v4

    if-lez v0, :cond_2

    .line 282
    sget-object v0, Laurabuyfix/UpstreamHubClean;->mStGet:Ljava/lang/reflect/Method;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 283
    invoke-interface {p6, p4}, Laurabuyfix/UpstreamHubClean$ValReader;->read(Z)Z

    move-result p4

    .line 284
    instance-of p6, v0, Ljava/lang/Boolean;

    if-eqz p6, :cond_2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p6

    if-eq p6, p4, :cond_2

    .line 285
    sget-object p6, Laurabuyfix/UpstreamHubClean;->mStSet:Ljava/lang/reflect/Method;

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    filled-new-array {v3, p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p6, v2, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    :cond_2
    sget-object p4, Laurabuyfix/UpstreamHubClean;->mStGet:Ljava/lang/reflect/Method;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object p6

    invoke-virtual {p4, v2, p6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 290
    new-instance p4, Laurabuyfix/UpstreamHubClean$15;

    move-object v1, p4

    move-object v2, v3

    move-object v3, p2

    move-object v4, p5

    move-object v5, p2

    move-object v6, p3

    move-object v8, p0

    invoke-direct/range {v1 .. v8}, Laurabuyfix/UpstreamHubClean$15;-><init>(Ljava/lang/Object;Ljava/lang/String;Laurabuyfix/UpstreamHubClean$Writer;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;)V

    invoke-static {p0, p1, p4}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void

    :catchall_0
    move-exception p0

    .line 278
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static toggleModSwitch(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 253
    :try_start_0
    const-string v0, "auto_resume_on_start"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/ModSwitches;->isAutoResume()Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/ModSwitches;->isHideHomeCard()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    move v5, v0

    .line 254
    new-instance v6, Laurabuyfix/UpstreamHubClean$13;

    invoke-direct {v6, p2}, Laurabuyfix/UpstreamHubClean$13;-><init>(Ljava/lang/String;)V

    new-instance v7, Laurabuyfix/UpstreamHubClean$14;

    invoke-direct {v7, p2}, Laurabuyfix/UpstreamHubClean$14;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    move v2, p1

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v1 .. v7}, Laurabuyfix/UpstreamHubClean;->toggleInternal(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;ZLaurabuyfix/UpstreamHubClean$Writer;Laurabuyfix/UpstreamHubClean$ValReader;)V

    return-void
.end method
