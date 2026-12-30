.class public final Laurabuyfix/IntroDotsOpt;
.super Ljava/lang/Object;
.source "IntroDotsOpt.java"


# static fields
.field private static final M_FIRST_SUNG:Ljava/lang/reflect/Method;

.field private static final M_RESOLVE_INK:Ljava/lang/reflect/Method;

.field private static sFirstAtMs:J = 0x0L

.field private static sFirstVal:I = 0x0

.field private static sInkAtMs:J = -0x4000000000000000L

.field private static sInkInit:Z = false

.field private static sInkVal:I = -0x1

.field private static sList:Ljava/util/List; = null

.field private static sListSize:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x0

    .line 27
    :try_start_0
    const-string v1, "aurabuyfix.IntroDots"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 28
    const-string v2, "firstSungStartMs"

    const-class v3, Ljava/util/List;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    .line 29
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 30
    const-string v4, "resolveInkColor"

    const-class v5, Ljava/lang/Object;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 31
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-object v1, v0

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-object v1, v0

    :goto_0
    move-object v2, v0

    move-object v0, v1

    .line 33
    :goto_1
    sput-object v2, Laurabuyfix/IntroDotsOpt;->M_FIRST_SUNG:Ljava/lang/reflect/Method;

    .line 34
    sput-object v0, Laurabuyfix/IntroDotsOpt;->M_RESOLVE_INK:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static firstSungCached(Ljava/util/List;)I
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 38
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 40
    sget-object v3, Laurabuyfix/IntroDotsOpt;->sList:Ljava/util/List;

    if-ne p0, v3, :cond_1

    sget v3, Laurabuyfix/IntroDotsOpt;->sListSize:I

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_1

    sget-wide v3, Laurabuyfix/IntroDotsOpt;->sFirstAtMs:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3e8

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    .line 41
    sget p0, Laurabuyfix/IntroDotsOpt;->sFirstVal:I

    return p0

    .line 44
    :cond_1
    :try_start_0
    sget-object v3, Laurabuyfix/IntroDotsOpt;->M_FIRST_SUNG:Ljava/lang/reflect/Method;

    if-nez v3, :cond_2

    return v0

    .line 45
    :cond_2
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 46
    sput-object p0, Laurabuyfix/IntroDotsOpt;->sList:Ljava/util/List;

    .line 47
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sput p0, Laurabuyfix/IntroDotsOpt;->sListSize:I

    .line 48
    sput v3, Laurabuyfix/IntroDotsOpt;->sFirstVal:I

    .line 49
    sput-wide v1, Laurabuyfix/IntroDotsOpt;->sFirstAtMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    :cond_3
    :goto_0
    return v0
.end method

.method public static inkColorCached(Ljava/lang/Object;)I
    .locals 6

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 58
    sget-boolean v2, Laurabuyfix/IntroDotsOpt;->sInkInit:Z

    if-eqz v2, :cond_0

    sget-wide v2, Laurabuyfix/IntroDotsOpt;->sInkAtMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 59
    sget p0, Laurabuyfix/IntroDotsOpt;->sInkVal:I

    return p0

    :cond_0
    const/4 v2, -0x1

    .line 62
    :try_start_0
    sget-object v3, Laurabuyfix/IntroDotsOpt;->M_RESOLVE_INK:Ljava/lang/reflect/Method;

    if-nez v3, :cond_1

    return v2

    .line 63
    :cond_1
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v4, 0x0

    invoke-virtual {v3, v4, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 64
    sput p0, Laurabuyfix/IntroDotsOpt;->sInkVal:I

    .line 65
    sput-wide v0, Laurabuyfix/IntroDotsOpt;->sInkAtMs:J

    const/4 v0, 0x1

    .line 66
    sput-boolean v0, Laurabuyfix/IntroDotsOpt;->sInkInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v2
.end method
