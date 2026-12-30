.class public final Laurabuyfix/SfxSettingsPage;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/SfxSettingsPage$ItemBody;
    }
.end annotation


# static fields
.field private static cJ21:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static clsCd2:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static leoCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static leoFieldJ:Ljava/lang/reflect/Field;

.field private static leoMethodB:Ljava/lang/reflect/Method;

.field private static mCls:Ljava/lang/reflect/Method;

.field private static mH21C:Ljava/lang/reflect/Method;

.field private static mH21D:Ljava/lang/reflect/Method;

.field private static mH21F:Ljava/lang/reflect/Method;

.field private static mM0:Ljava/lang/reflect/Method;

.field private static mMutableState:Ljava/lang/reflect/Method;

.field private static mSn7I:Ljava/lang/reflect/Method;

.field private static mStGet:Ljava/lang/reflect/Method;

.field private static mStSet:Ljava/lang/reflect/Method;

.field private static sAmbTickState:Ljava/lang/Object;

.field private static final sAx1Fields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static sFlowField:Ljava/lang/reflect/Field;

.field private static sFlowGetValue:Ljava/lang/reflect/Method;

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

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/SfxSettingsPage;->sAx1Fields:Ljava/util/Map;

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/SfxSettingsPage;->sStates:Ljava/util/Map;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/SfxSettingsPage;->sLastToggleMs:Ljava/util/Map;

    const/4 v0, 0x0

    .line 36
    sput-object v0, Laurabuyfix/SfxSettingsPage;->sAmbTickState:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-static {p0, p1}, Laurabuyfix/SfxSettingsPage;->renderCard(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 17
    invoke-static {p0, p1}, Laurabuyfix/SfxSettingsPage;->logErr(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1000()Ljava/util/Map;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->sLastToggleMs:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/lang/Class;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->leoCls:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/lang/reflect/Field;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->leoFieldJ:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->leoMethodB:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1400()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21F:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1500([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 17
    invoke-static {p0}, Laurabuyfix/SfxSettingsPage;->findComposer([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-static {p0, p1}, Laurabuyfix/SfxSettingsPage;->renderRows(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21C:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mSn7I:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/Object;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->sAmbTickState:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$502(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 17
    sput-object p0, Laurabuyfix/SfxSettingsPage;->sAmbTickState:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$600()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mMutableState:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mStGet:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mStSet:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$900()Ljava/lang/reflect/Method;
    .locals 1

    .line 17
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21D:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public static appendItems(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 121
    :cond_0
    :try_start_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->initRefl()V

    .line 122
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mM0:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    sget-object v0, Laurabuyfix/SfxSettingsPage;->mSn7I:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21F:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21D:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    sget-object v0, Laurabuyfix/SfxSettingsPage;->clsCd2:Ljava/lang/Class;

    if-nez v0, :cond_1

    goto :goto_0

    .line 124
    :cond_1
    new-instance v0, Laurabuyfix/SfxSettingsPage$1;

    invoke-direct {v0, p1}, Laurabuyfix/SfxSettingsPage$1;-><init>(Ljava/lang/Object;)V

    const p1, 0x5a11001

    invoke-static {p1, v0}, Laurabuyfix/SfxSettingsPage;->makeJ21(ILaurabuyfix/SfxSettingsPage$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 133
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mM0:Ljava/lang/reflect/Method;

    const-string v1, "melody_sfx_sound_ambient_card"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v1, p1, v2}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 135
    const-string p1, "append"

    invoke-static {p1, p0}, Laurabuyfix/SfxSettingsPage;->logErr(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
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

    .line 115
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mCls:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0
.end method

.method private static findComposer([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 336
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 337
    aget-object v2, p0, v1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "yd2"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    aget-object p0, p0, v1

    return-object p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 339
    :cond_2
    array-length v1, p0

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    aget-object v0, p0, v2

    :cond_3
    return-object v0
.end method

.method private static getOrCreateState(Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    sget-object v0, Laurabuyfix/SfxSettingsPage;->sStates:Ljava/util/Map;

    monitor-enter v0

    .line 245
    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 247
    sget-object v1, Laurabuyfix/SfxSettingsPage;->mMutableState:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 248
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    .line 251
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static declared-synchronized initRefl()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Laurabuyfix/SfxSettingsPage;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Laurabuyfix/SfxSettingsPage;->cJ21:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 40
    :cond_0
    :try_start_1
    const-string v1, "aurabuyfix.CRef"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 41
    const-string v2, "cls"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SfxSettingsPage;->mCls:Ljava/lang/reflect/Method;

    .line 42
    const-string v2, "mutableState"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SfxSettingsPage;->mMutableState:Ljava/lang/reflect/Method;

    .line 43
    const-string v2, "stGet"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/SfxSettingsPage;->mStGet:Ljava/lang/reflect/Method;

    .line 44
    const-string v2, "stSet"

    const-class v3, Ljava/lang/Object;

    const-class v4, Ljava/lang/Object;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->mStSet:Ljava/lang/reflect/Method;

    .line 45
    sget-object v1, Laurabuyfix/SfxSettingsPage;->mCls:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 46
    sget-object v1, Laurabuyfix/SfxSettingsPage;->mMutableState:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 47
    sget-object v1, Laurabuyfix/SfxSettingsPage;->mStGet:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 48
    sget-object v1, Laurabuyfix/SfxSettingsPage;->mStSet:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 50
    const-string v1, "cd2"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->clsCd2:Ljava/lang/Class;

    .line 51
    const-string v1, "xc2"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 52
    const-string v3, "j21"

    invoke-static {v3}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 53
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->cJ21:Ljava/lang/reflect/Constructor;

    .line 54
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 56
    const-string v1, "rg3"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 57
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    .line 58
    :goto_0
    array-length v5, v1

    const/4 v6, 0x4

    const/4 v7, 0x3

    if-ge v4, v5, :cond_2

    .line 59
    aget-object v5, v1, v4

    .line 60
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 61
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "m0"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v9

    if-eqz v9, :cond_1

    array-length v9, v8

    if-ne v9, v6, :cond_1

    aget-object v9, v8, v3

    .line 62
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "rg3"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    aget-object v8, v8, v7

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v8, v9, :cond_1

    .line 63
    sput-object v5, Laurabuyfix/SfxSettingsPage;->mM0:Ljava/lang/reflect/Method;

    .line 64
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 69
    :cond_2
    :goto_1
    const-string v1, "sn7"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    move v4, v3

    .line 71
    :goto_2
    array-length v5, v1

    const/4 v8, 0x2

    if-ge v4, v5, :cond_4

    .line 72
    aget-object v5, v1, v4

    .line 73
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 74
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "i"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_3

    array-length v10, v9

    if-ne v10, v7, :cond_3

    aget-object v10, v9, v3

    .line 75
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "j21"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    aget-object v10, v9, v2

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "yd2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    aget-object v9, v9, v8

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_3

    .line 76
    sput-object v5, Laurabuyfix/SfxSettingsPage;->mSn7I:Ljava/lang/reflect/Method;

    .line 77
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_3

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 82
    :cond_4
    :goto_3
    const-string v1, "h21"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 83
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    move v4, v3

    .line 84
    :goto_4
    array-length v5, v1

    if-ge v4, v5, :cond_9

    .line 85
    aget-object v5, v1, v4

    .line 86
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 87
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_8

    array-length v10, v9

    const/16 v11, 0x8

    if-eq v10, v11, :cond_5

    goto/16 :goto_5

    .line 88
    :cond_5
    aget-object v10, v9, v3

    const-class v11, Ljava/lang/String;

    if-ne v10, v11, :cond_8

    aget-object v10, v9, v2

    const-class v11, Ljava/lang/String;

    if-ne v10, v11, :cond_8

    aget-object v10, v9, v8

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_8

    const/4 v10, 0x6

    aget-object v10, v9, v10

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_8

    const/4 v10, 0x7

    aget-object v10, v9, v10

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v10, v11, :cond_6

    goto :goto_5

    .line 90
    :cond_6
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "f"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    aget-object v10, v9, v7

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_7

    aget-object v10, v9, v6

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "nc2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 91
    sput-object v5, Laurabuyfix/SfxSettingsPage;->mH21F:Ljava/lang/reflect/Method;

    .line 92
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_5

    .line 93
    :cond_7
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "d"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    aget-object v10, v9, v7

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "bd2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    aget-object v9, v9, v6

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "lc2"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 94
    sput-object v5, Laurabuyfix/SfxSettingsPage;->mH21D:Ljava/lang/reflect/Method;

    .line 95
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    :cond_8
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4

    :cond_9
    move v4, v3

    .line 98
    :goto_6
    array-length v5, v1

    if-ge v4, v5, :cond_b

    .line 99
    aget-object v5, v1, v4

    .line 100
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 101
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "c"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_a

    array-length v10, v9

    if-ne v10, v6, :cond_a

    aget-object v10, v9, v3

    const-class v11, Ljava/lang/String;

    if-ne v10, v11, :cond_a

    aget-object v10, v9, v2

    .line 102
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "cd2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    aget-object v10, v9, v8

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "yd2"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    aget-object v9, v9, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_a

    .line 103
    sput-object v5, Laurabuyfix/SfxSettingsPage;->mH21C:Ljava/lang/reflect/Method;

    .line 104
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    goto :goto_7

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 109
    :cond_b
    :goto_7
    const-string v1, "eo"

    invoke-static {v1}, Laurabuyfix/SfxSettingsPage;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->leoCls:Ljava/lang/Class;

    .line 110
    const-string v2, "b"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->leoMethodB:Ljava/lang/reflect/Method;

    .line 111
    sget-object v1, Laurabuyfix/SfxSettingsPage;->leoCls:Ljava/lang/Class;

    const-string v2, "j"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Laurabuyfix/SfxSettingsPage;->leoFieldJ:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static logErr(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 5

    const-string v0, "sfx_"

    .line 344
    :try_start_0
    const-string v1, "aurabuyfix.StartupGuard"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 345
    const-string v2, "logHookError"

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/Throwable;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 346
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v1, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static makeJ21(ILaurabuyfix/SfxSettingsPage$ItemBody;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 314
    new-instance v0, Laurabuyfix/SfxSettingsPage$7;

    invoke-direct {v0, p1}, Laurabuyfix/SfxSettingsPage$7;-><init>(Laurabuyfix/SfxSettingsPage$ItemBody;)V

    .line 330
    sget-object p1, Laurabuyfix/SfxSettingsPage;->clsCd2:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    sget-object v1, Laurabuyfix/SfxSettingsPage;->clsCd2:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v1, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 331
    sget-object v0, Laurabuyfix/SfxSettingsPage;->cJ21:Ljava/lang/reflect/Constructor;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static readAx1Bool(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 3

    .line 299
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SfxSettingsPage;->readAx1Value(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    return p2

    .line 301
    :cond_0
    sget-object v0, Laurabuyfix/SfxSettingsPage;->sAx1Fields:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    if-nez v1, :cond_1

    .line 303
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 304
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 305
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    :cond_1
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return p2
.end method

.method private static readAx1Value(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    const/4 v0, 0x0

    .line 256
    :try_start_0
    invoke-static {p0}, Laurabuyfix/SfxSettingsPage;->sFlowObjUsable(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 257
    sget-object v1, Laurabuyfix/SfxSettingsPage;->sFlowGetValue:Ljava/lang/reflect/Method;

    sget-object v2, Laurabuyfix/SfxSettingsPage;->sFlowField:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 259
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 260
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_6

    .line 261
    aget-object v4, v1, v3

    .line 262
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->isPrimitive()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_3

    :cond_1
    const/4 v5, 0x1

    .line 263
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 264
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 265
    instance-of v7, v6, Ljava/lang/String;

    if-nez v7, :cond_5

    instance-of v7, v6, Ljava/lang/Boolean;

    if-nez v7, :cond_5

    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_2

    goto :goto_3

    .line 266
    :cond_2
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v7

    move v8, v2

    .line 267
    :goto_1
    array-length v9, v7

    if-ge v8, v9, :cond_5

    .line 268
    aget-object v9, v7, v8

    .line 269
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "getValue"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    array-length v10, v10

    if-nez v10, :cond_4

    .line 270
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v10

    sget-object v11, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_3

    goto :goto_2

    .line 271
    :cond_3
    invoke-virtual {v9, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 272
    const-string v11, "ax1"

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 273
    sput-object v4, Laurabuyfix/SfxSettingsPage;->sFlowField:Ljava/lang/reflect/Field;

    .line 274
    sput-object v9, Laurabuyfix/SfxSettingsPage;->sFlowGetValue:Ljava/lang/reflect/Method;

    .line 275
    invoke-virtual {v9, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v10

    :cond_4
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_6
    return-object v0
.end method

.method private static renderCard(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    new-instance v0, Laurabuyfix/SfxSettingsPage$2;

    invoke-direct {v0, p1}, Laurabuyfix/SfxSettingsPage$2;-><init>(Ljava/lang/Object;)V

    const p1, 0x5a11002

    invoke-static {p1, v0}, Laurabuyfix/SfxSettingsPage;->makeJ21(ILaurabuyfix/SfxSettingsPage$ItemBody;)Ljava/lang/Object;

    move-result-object p1

    .line 149
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mH21C:Ljava/lang/reflect/Method;

    const v1, 0x5a11003

    if-eqz v0, :cond_0

    .line 150
    new-instance v0, Laurabuyfix/SfxSettingsPage$3;

    invoke-direct {v0, p1, p0}, Laurabuyfix/SfxSettingsPage$3;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    goto :goto_0

    .line 156
    :cond_0
    new-instance v0, Laurabuyfix/SfxSettingsPage$4;

    invoke-direct {v0, p1, p0}, Laurabuyfix/SfxSettingsPage$4;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    :goto_0
    return-void
.end method

.method private static renderRows(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 166
    new-instance v0, Laurabuyfix/SfxSettingsPage$5;

    invoke-direct {v0, p0}, Laurabuyfix/SfxSettingsPage$5;-><init>(Ljava/lang/Object;)V

    const v1, 0x5a11010

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    const v7, 0x5a11011

    const/4 v8, 0x0

    .line 197
    const-string v2, "fade"

    const-string v3, "\u97f3\u9891\u6de1\u5165\u6de1\u51fa"

    const-string v4, "\u64ad\u653e\u4e0e\u6682\u505c\u65f6\u5e73\u6ed1\u8c03\u6574\u97f3\u91cf"

    const-string v5, "g"

    const/16 v6, 0xb

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Laurabuyfix/SfxSettingsPage;->renderToggle(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const v7, 0x5a11012

    .line 198
    const-string v2, "loud"

    const-string v3, "\u6b4c\u66f2\u54cd\u5ea6\u7edf\u4e00"

    const-string v4, "\u81ea\u52a8\u5e73\u8861\u4e0d\u540c\u6b4c\u66f2\u7684\u54cd\u5ea6\uff0c\u907f\u514d\u5207\u6b4c\u65f6\u97f3\u91cf\u5ffd\u5927\u5ffd\u5c0f"

    const-string v5, "i"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Laurabuyfix/SfxSettingsPage;->renderToggle(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const v7, 0x5a11013

    .line 199
    const-string v2, "clip"

    const-string v3, "\u9632\u7206\u97f3\u524a\u6ce2\u4fdd\u62a4"

    const-string v4, "\u5e73\u6ed1\u6291\u5236\u9ad8\u54cd\u5ea6\u97f3\u8f68\u7684\u771f\u5cf0\u503c\u524a\u6ce2\u4e0e\u7206\u97f3"

    const-string v5, "k"

    const/4 v6, 0x1

    invoke-static/range {v0 .. v8}, Laurabuyfix/SfxSettingsPage;->renderToggle(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    return-void
.end method

.method private static renderToggle(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v2, p2

    move-object v4, p1

    move-object v0, p5

    move/from16 v1, p8

    .line 205
    invoke-static {p1, p5, v1}, Laurabuyfix/SfxSettingsPage;->readAx1Bool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v0

    .line 206
    invoke-static {p2, v0}, Laurabuyfix/SfxSettingsPage;->getOrCreateState(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v1

    .line 209
    sget-object v3, Laurabuyfix/SfxSettingsPage;->sLastToggleMs:Ljava/util/Map;

    invoke-interface {v3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-nez v3, :cond_0

    const-wide v5, 0x7fffffffffffffffL

    goto :goto_0

    .line 210
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    :goto_0
    const-wide/16 v7, 0x258

    cmp-long v3, v5, v7

    const/4 v5, 0x0

    if-lez v3, :cond_1

    .line 212
    sget-object v3, Laurabuyfix/SfxSettingsPage;->mStGet:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 213
    instance-of v6, v3, Ljava/lang/Boolean;

    if-eqz v6, :cond_1

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eq v3, v0, :cond_1

    .line 214
    sget-object v3, Laurabuyfix/SfxSettingsPage;->mStSet:Ljava/lang/reflect/Method;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    :cond_1
    sget-object v0, Laurabuyfix/SfxSettingsPage;->mStGet:Ljava/lang/reflect/Method;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 219
    new-instance v9, Laurabuyfix/SfxSettingsPage$6;

    move-object v0, v9

    move-object v2, p2

    move/from16 v3, p6

    move-object v4, p1

    move-object v5, p3

    move-object v6, p4

    move-object v8, p0

    invoke-direct/range {v0 .. v8}, Laurabuyfix/SfxSettingsPage$6;-><init>(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;)V

    move-object v0, p0

    move/from16 v1, p7

    invoke-static {p0, v1, v9}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void
.end method

.method private static sFlowObjUsable(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    .line 286
    :try_start_0
    sget-object v1, Laurabuyfix/SfxSettingsPage;->sFlowField:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_2

    sget-object v2, Laurabuyfix/SfxSettingsPage;->sFlowGetValue:Ljava/lang/reflect/Method;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 287
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 288
    sget-object v1, Laurabuyfix/SfxSettingsPage;->sFlowField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 290
    :cond_1
    sget-object v1, Laurabuyfix/SfxSettingsPage;->sFlowGetValue:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 291
    const-string v1, "ax1"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    move v0, v2

    :catchall_0
    :cond_2
    :goto_0
    return v0
.end method
