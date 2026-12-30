.class public final Laurabuyfix/FavTabMotion;
.super Ljava/lang/Object;
.source "FavTabMotion.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraFavTabMotion"

.field private static mFadeIn:Ljava/lang/reflect/Method;

.field private static mFadeOut:Ljava/lang/reflect/Method;

.field private static mTogether:Ljava/lang/reflect/Method;

.field private static mTween:Ljava/lang/reflect/Method;

.field private static volatile sFallback:Ljava/lang/Object;

.field private static volatile sSpecProxy:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 14
    invoke-static {}, Laurabuyfix/FavTabMotion;->buildTransform()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static buildTransform()Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 52
    sget-object v0, Laurabuyfix/FavTabMotion;->mFadeIn:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    invoke-static {}, Laurabuyfix/FavTabMotion;->prepare()V

    .line 53
    :cond_0
    sget-object v0, Laurabuyfix/FavTabMotion;->mTween:Ljava/lang/reflect/Method;

    const/16 v1, 0x96

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    filled-new-array {v1, v4, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    sget-object v1, Laurabuyfix/FavTabMotion;->mTween:Ljava/lang/reflect/Method;

    const/16 v3, 0x6e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 55
    sget-object v2, Laurabuyfix/FavTabMotion;->mFadeIn:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v0, v5, v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 56
    sget-object v2, Laurabuyfix/FavTabMotion;->mFadeOut:Ljava/lang/reflect/Method;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v3, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 57
    sget-object v2, Laurabuyfix/FavTabMotion;->mTogether:Ljava/lang/reflect/Method;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static favTabTransitionSpecOrig()Ljava/lang/Object;
    .locals 5

    const-string v0, "transition spec init failed, fallback to native: "

    .line 25
    sget-object v1, Laurabuyfix/FavTabMotion;->sSpecProxy:Ljava/lang/Object;

    if-eqz v1, :cond_0

    return-object v1

    .line 27
    :cond_0
    const-class v1, Laurabuyfix/FavTabMotion;

    monitor-enter v1

    .line 28
    :try_start_0
    sget-object v2, Laurabuyfix/FavTabMotion;->sSpecProxy:Ljava/lang/Object;

    if-eqz v2, :cond_1

    sget-object v0, Laurabuyfix/FavTabMotion;->sSpecProxy:Ljava/lang/Object;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object v0

    .line 30
    :cond_1
    :try_start_1
    invoke-static {}, Laurabuyfix/FavTabMotion;->prepare()V

    .line 31
    new-instance v2, Laurabuyfix/FavTabMotion$1;

    invoke-direct {v2}, Laurabuyfix/FavTabMotion$1;-><init>()V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/FavTabMotion;->sSpecProxy:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 41
    sget-object v0, Laurabuyfix/FavTabMotion;->sSpecProxy:Ljava/lang/Object;

    return-object v0

    :catchall_0
    move-exception v2

    :try_start_3
    const-string v3, "AuraFavTabMotion"

    .line 37
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-static {}, Laurabuyfix/FavTabMotion;->nativeFallback()Ljava/lang/Object;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :catchall_1
    move-exception v0

    .line 40
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method private static nativeFallback()Ljava/lang/Object;
    .locals 6

    .line 61
    sget-object v0, Laurabuyfix/FavTabMotion;->sFallback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "jl0"

    .line 64
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const/16 v3, 0x1a

    .line 65
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 66
    sput-object v0, Laurabuyfix/FavTabMotion;->sFallback:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method private static prepare()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "le0"

    .line 45
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v2, "rv1"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "t0"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavTabMotion;->mTween:Ljava/lang/reflect/Method;

    const-string v0, "dz1"

    .line 46
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "v42"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "d"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/FavTabMotion;->mFadeIn:Ljava/lang/reflect/Method;

    .line 47
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "z97"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "e"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavTabMotion;->mFadeOut:Ljava/lang/reflect/Method;

    const-string v0, "h05"

    .line 48
    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "jz1"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "x02"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "h0"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/FavTabMotion;->mTogether:Ljava/lang/reflect/Method;

    return-void
.end method

.method public static favTabTransitionSpec()Ljava/lang/Object;
    .locals 1
    invoke-static {}, Laurabuyfix/MotionSeamless;->favTabSpec()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

