.class public final Laurabuyfix/LyricFetchOpt;
.super Ljava/lang/Object;
.source "LyricFetchOpt.java"


# static fields
.field private static fBodyA:Ljava/lang/reflect/Field; = null

.field private static fCodeB:Ljava/lang/reflect/Field; = null

.field private static inited:Z = false

.field private static mARaw:Ljava/lang/reflect/Method; = null

.field private static sNegInit:Z = false

.field private static sNegResult:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static callRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 74
    :try_start_0
    sget-object v0, Laurabuyfix/LyricFetchOpt;->mARaw:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_f

    if-eqz p0, :cond_f

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    return-object p0

    :catchall_f
    :cond_f
    if-eqz p0, :cond_2e

    .line 77
    :try_start_11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "aRaw"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 78
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 79
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2d
    .catchall {:try_start_11 .. :try_end_2d} :catchall_2e

    return-object p0

    .line 82
    :catchall_2e
    :cond_2e
    invoke-static {}, Laurabuyfix/LyricFetchOpt;->negResult()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static fetch(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 7

    .line 42
    invoke-static {p0}, Laurabuyfix/LyricFetchOpt;->init(Ljava/lang/Object;)V

    if-eqz p0, :cond_81

    if-nez p1, :cond_9

    goto/16 :goto_81

    .line 45
    :cond_9
    :try_start_9
    invoke-static {p1}, Laurabuyfix/LyricHttpCache;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_10

    if-eqz v0, :cond_10

    goto :goto_1d

    .line 46
    :catchall_10
    :cond_10
    invoke-static {p1}, Laurabuyfix/LyricDiskCache;->isNeg(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 47
    invoke-static {}, Laurabuyfix/LyricFetchOpt;->negResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1d

    return-object v0

    .line 50
    :cond_1d
    :goto_1d
    invoke-static {p0, p1}, Laurabuyfix/LyricFetchOpt;->callRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 51
    sget-object v0, Laurabuyfix/LyricFetchOpt;->fBodyA:Ljava/lang/reflect/Field;

    if-nez v0, :cond_33

    if-eqz p0, :cond_33

    .line 52
    :try_start_27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricFetchOpt;->fBodyA:Ljava/lang/reflect/Field;
    :try_end_33
    .catchall {:try_start_27 .. :try_end_33} :catchall_33

    :catchall_33
    :cond_33
    const/16 v0, 0xc8

    const/4 v1, 0x0

    if-eqz p0, :cond_60

    .line 57
    :try_start_38
    sget-object v2, Laurabuyfix/LyricFetchOpt;->fBodyA:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_60

    .line 58
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 59
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_47

    check-cast v2, Ljava/lang/String;

    move-object v1, v2

    .line 60
    :cond_47
    sget-object v2, Laurabuyfix/LyricFetchOpt;->fCodeB:Ljava/lang/reflect/Field;
    :try_end_49
    .catchall {:try_start_38 .. :try_end_49} :catchall_80

    if-nez v2, :cond_57

    .line 61
    :try_start_4b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Laurabuyfix/LyricFetchOpt;->fCodeB:Ljava/lang/reflect/Field;
    :try_end_57
    .catchall {:try_start_4b .. :try_end_57} :catchall_57

    .line 63
    :catchall_57
    :cond_57
    :try_start_57
    sget-object v2, Laurabuyfix/LyricFetchOpt;->fCodeB:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_60

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    goto :goto_61

    :cond_60
    move v2, v0

    :goto_61
    if-eqz v1, :cond_7d

    .line 65
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x18

    if-lt v3, v4, :cond_7d

    invoke-static {v1}, Laurabuyfix/LyricDiskCache;->isCacheable(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7d

    if-eqz v2, :cond_79

    if-lt v2, v0, :cond_7d

    const/16 v0, 0x190

    if-ge v2, v0, :cond_7d

    .line 67
    :cond_79
    invoke-static {p1}, Laurabuyfix/LyricDiskCache;->clearNeg(Ljava/lang/String;)V

    goto :goto_80

    .line 68
    :cond_7d
    invoke-static {p1}, Laurabuyfix/LyricDiskCache;->markNeg(Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_57 .. :try_end_80} :catchall_80

    :catchall_80
    :goto_80
    return-object p0

    .line 43
    :cond_81
    :goto_81
    invoke-static {p0, p1}, Laurabuyfix/LyricFetchOpt;->callRaw(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static init(Ljava/lang/Object;)V
    .registers 3

    .line 17
    sget-boolean v0, Laurabuyfix/LyricFetchOpt;->inited:Z

    if-eqz v0, :cond_9

    sget-object v0, Laurabuyfix/LyricFetchOpt;->mARaw:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_9

    return-void

    .line 19
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "aRaw"

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/LyricFetchOpt;->mARaw:Ljava/lang/reflect/Method;

    const/4 v0, 0x1

    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 21
    sput-boolean v0, Laurabuyfix/LyricFetchOpt;->inited:Z
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_21

    .line 24
    :catchall_21
    :try_start_21
    const-string p0, "is2"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 25
    const-string v0, "a"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricFetchOpt;->fBodyA:Ljava/lang/reflect/Field;

    .line 26
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Laurabuyfix/LyricFetchOpt;->fCodeB:Ljava/lang/reflect/Field;
    :try_end_37
    .catchall {:try_start_21 .. :try_end_37} :catchall_37

    :catchall_37
    return-void
.end method

.method private static negResult()Ljava/lang/Object;
    .registers 3

    .line 31
    sget-boolean v0, Laurabuyfix/LyricFetchOpt;->sNegInit:Z

    if-nez v0, :cond_41

    const/4 v0, 0x1

    .line 32
    sput-boolean v0, Laurabuyfix/LyricFetchOpt;->sNegInit:Z

    .line 33
    :try_start_7
    const-string v0, "ei7"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricFetchOpt;->sNegResult:Ljava/lang/Object;
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1a

    .line 34
    :catchall_1a
    sget-object v0, Laurabuyfix/LyricFetchOpt;->sNegResult:Ljava/lang/Object;

    if-nez v0, :cond_41

    .line 35
    :try_start_1e
    const-string v0, "is2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Laurabuyfix/LyricFetchOpt;->sNegResult:Ljava/lang/Object;
    :try_end_41
    .catchall {:try_start_1e .. :try_end_41} :catchall_41

    .line 38
    :catchall_41
    :cond_41
    sget-object v0, Laurabuyfix/LyricFetchOpt;->sNegResult:Ljava/lang/Object;

    return-object v0
.end method
