.class public final Laurabuyfix/ArtFxOpt;
.super Ljava/lang/Object;
.source "ArtFxOpt.java"


# static fields
.field private static inited:Z = false

.field private static mFull:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static init()V
    .registers 6

    .line 13
    sget-boolean v0, Laurabuyfix/ArtFxOpt;->inited:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 14
    sput-boolean v0, Laurabuyfix/ArtFxOpt;->inited:Z

    .line 16
    :try_start_8
    const-string v1, "aurabuyfix.ArtFx"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "staggerRowFull"

    const-class v3, Ljava/lang/Object;

    const-class v4, Ljava/lang/Object;

    const-class v5, Ljava/lang/Object;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Laurabuyfix/ArtFxOpt;->mFull:Ljava/lang/reflect/Method;

    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_23

    :catchall_23
    return-void
.end method

.method public static staggerRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 22
    invoke-static {}, Laurabuyfix/ArtFxOpt;->init()V

    .line 23
    invoke-static {}, Laurabuyfix/MotionFx;->isFull()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 25
    :try_start_9
    sget-object v0, Laurabuyfix/ArtFxOpt;->mFull:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_16

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_16

    :catchall_16
    :cond_16
    return-object p0
.end method
