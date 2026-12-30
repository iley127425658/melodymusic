.class public final Laurabuyfix/NativeRow;
.super Ljava/lang/Object;
.source "NativeRow.java"


# static fields
.field private static inited:Z = false

.field private static mCF0:Ljava/lang/reflect/Method;

.field private static mH21D:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/reflect/Method;
    .registers 1

    .line 6
    sget-object v0, Laurabuyfix/NativeRow;->mCF0:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/reflect/Method;
    .registers 1

    .line 6
    sget-object v0, Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method private static init()V
    .registers 9

    .line 14
    sget-boolean v0, Laurabuyfix/NativeRow;->inited:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 15
    sput-boolean v0, Laurabuyfix/NativeRow;->inited:Z

    .line 17
    :try_start_8
    const-string v1, "aurabuyfix.UpstreamHubClean"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_30

    const/4 v2, 0x0

    .line 19
    :try_start_f
    const-string v3, "initRefl"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 20
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 21
    invoke-virtual {v3, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_1b

    .line 23
    :catchall_1b
    :try_start_1b
    const-string v3, "mH21D"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 24
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 26
    instance-of v2, v1, Ljava/lang/reflect/Method;

    if-eqz v2, :cond_30

    check-cast v1, Ljava/lang/reflect/Method;

    sput-object v1, Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;
    :try_end_30
    .catchall {:try_start_1b .. :try_end_30} :catchall_30

    .line 28
    :catchall_30
    :cond_30
    sget-object v1, Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;

    if-nez v1, :cond_84

    .line 30
    :try_start_34
    const-string v1, "h21"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_41
    if-ge v4, v2, :cond_84

    aget-object v5, v1, v4

    .line 31
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 32
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "d"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_81

    array-length v7, v6

    const/16 v8, 0x8

    if-ne v7, v8, :cond_81

    aget-object v7, v6, v3

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_81

    aget-object v7, v6, v0

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_81

    const/4 v7, 0x2

    aget-object v7, v6, v7

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_81

    const/4 v7, 0x6

    aget-object v7, v6, v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_81

    const/4 v7, 0x7

    aget-object v6, v6, v7

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_81

    .line 34
    invoke-virtual {v5, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 35
    sput-object v5, Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;
    :try_end_80
    .catchall {:try_start_34 .. :try_end_80} :catchall_84

    goto :goto_84

    :cond_81
    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 42
    :catchall_84
    :cond_84
    :goto_84
    :try_start_84
    const-string v1, "aurabuyfix.CRef"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "f0"

    const-string v3, "aurabuyfix.CRef$Cb0"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/NativeRow;->mCF0:Ljava/lang/reflect/Method;

    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_9f
    .catchall {:try_start_84 .. :try_end_9f} :catchall_9f

    :catchall_9f
    return-void
.end method

.method public static row(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 6

    if-nez p0, :cond_3

    return-void

    .line 49
    :cond_3
    invoke-static {}, Laurabuyfix/NativeRow;->init()V

    .line 50
    sget-object v0, Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;

    if-nez v0, :cond_b

    return-void

    .line 52
    :cond_b
    :try_start_b
    new-instance v0, Laurabuyfix/NativeRow$1;

    invoke-direct {v0, p4, p2, p3, p0}, Laurabuyfix/NativeRow$1;-><init>(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, p1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_13

    :catchall_13
    return-void
.end method
