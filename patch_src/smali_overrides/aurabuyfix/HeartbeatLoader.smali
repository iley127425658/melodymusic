.class public final Laurabuyfix/HeartbeatLoader;
.super Ljava/lang/Object;
.source "HeartbeatLoader.java"


# static fields
.field private static final GROUP_KEY:I = 0x5a6b7c11

.field private static volatile sToArgb:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;)I
    .locals 0

    .line 10
    invoke-static {p0}, Laurabuyfix/HeartbeatLoader;->themeTint(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static render(Ljava/lang/Object;)V
    .locals 2

    .line 18
    if-nez p0, :cond_0

    .line 19
    return-void

    .line 22
    :cond_0
    const v0, 0x5a6b7c11

    :try_start_0
    new-instance v1, Laurabuyfix/HeartbeatLoader$1;

    invoke-direct {v1, p0}, Laurabuyfix/HeartbeatLoader$1;-><init>(Ljava/lang/Object;)V

    invoke-static {p0, v0, v1}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p0

    .line 46
    :goto_0
    return-void
.end method

.method private static themeTint(Ljava/lang/Object;)I
    .locals 8

    .line 50
    :try_start_0
    const-string v0, "so5"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 51
    const-string v1, "yz0"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 52
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "k"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    const-string v3, "a"

    .line 53
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v2, v6

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 54
    if-eqz p0, :cond_1

    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "y"

    new-array v2, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 56
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 57
    sget-object p0, Laurabuyfix/HeartbeatLoader;->sToArgb:Ljava/lang/reflect/Method;

    if-nez p0, :cond_0

    .line 58
    const-string p0, "v45"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v2, "a0"

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {p0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/HeartbeatLoader;->sToArgb:Ljava/lang/reflect/Method;

    .line 60
    :cond_0
    sget-object p0, Laurabuyfix/HeartbeatLoader;->sToArgb:Ljava/lang/reflect/Method;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    invoke-virtual {p0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 63
    :cond_1
    goto :goto_0

    .line 62
    :catchall_0
    move-exception p0

    .line 64
    :goto_0
    const p0, -0xdfdbd4

    return p0
.end method
