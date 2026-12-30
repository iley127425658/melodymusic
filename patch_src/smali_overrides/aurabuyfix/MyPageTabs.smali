.class public final Laurabuyfix/MyPageTabs;
.super Ljava/lang/Object;
.source "MyPageTabs.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraMyPageTabs"

.field private static final VALID:[Ljava/lang/String;

.field private static volatile sLastOh:Ljava/lang/Object;

.field private static volatile sState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "qq"

    const-string v1, "kugou"

    const-string v2, "netease"

    .line 15
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laurabuyfix/MyPageTabs;->VALID:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ohSource(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "I"

    .line 21
    invoke-static {p0, v0}, Laurabuyfix/FavLib;->fieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 22
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/MyPageTabs;->valid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    const-string p0, "qq"

    return-object p0
.end method

.method public static select(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    .line 66
    :try_start_0
    invoke-static {p1}, Laurabuyfix/MyPageTabs;->valid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    .line 67
    :cond_1
    invoke-static {}, Laurabuyfix/MyPageTabs;->state()Ljava/lang/Object;

    move-result-object p0

    .line 68
    :goto_0
    invoke-static {p0, p1}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "AuraMyPageTabs"

    const-string v0, "select err"

    .line 70
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method public static selected(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 47
    invoke-static {p1}, Laurabuyfix/MyPageTabs;->ohSource(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 49
    :try_start_0
    invoke-static {}, Laurabuyfix/MyPageTabs;->state()Ljava/lang/Object;

    move-result-object v0

    .line 50
    sget-object v1, Laurabuyfix/MyPageTabs;->sLastOh:Ljava/lang/Object;

    if-eq v1, p1, :cond_0

    .line 51
    sput-object p1, Laurabuyfix/MyPageTabs;->sLastOh:Ljava/lang/Object;

    .line 52
    invoke-static {v0, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    :cond_0
    invoke-static {v0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 55
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Laurabuyfix/MyPageTabs;->valid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 56
    :cond_1
    invoke-static {v0, p0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AuraMyPageTabs"

    const-string v1, "selected err"

    .line 58
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-object p0
.end method

.method public static state()Ljava/lang/Object;
    .locals 2

    .line 35
    sget-object v0, Laurabuyfix/MyPageTabs;->sState:Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 36
    const-class v0, Laurabuyfix/MyPageTabs;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Laurabuyfix/MyPageTabs;->sState:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    :try_start_1
    const-string v1, "qq"

    .line 38
    invoke-static {v1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Laurabuyfix/MyPageTabs;->sState:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :catchall_0
    :cond_0
    :try_start_2
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    .line 42
    :cond_1
    :goto_0
    sget-object v0, Laurabuyfix/MyPageTabs;->sState:Ljava/lang/Object;

    return-object v0
.end method

.method private static valid(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    move v1, v0

    .line 29
    :goto_0
    sget-object v2, Laurabuyfix/MyPageTabs;->VALID:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method
