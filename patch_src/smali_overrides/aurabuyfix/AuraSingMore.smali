.class public final Laurabuyfix/AuraSingMore;
.super Ljava/lang/Object;
.source "AuraSingMore.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AuraSingModeUI"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applyUzLevel(Ljava/lang/Object;F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 42
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 43
    new-instance v0, Laurabuyfix/AuraSingMore$1;

    invoke-direct {v0, p0, p1}, Laurabuyfix/AuraSingMore$1;-><init>(Ljava/lang/Object;F)V

    .line 56
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 58
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 62
    :catchall_0
    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static readModeInComposition()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static renderGlassBar(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public static setModeAndLevel(Ljava/lang/Object;IF)Ljava/lang/Object;
    .locals 2

    const-string p1, "setVocalRatio level="

    :try_start_0
    const-string v0, "AuraSingModeUI"

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    :catchall_0
    invoke-static {p0, p2}, Laurabuyfix/AuraSingMore;->applyUzLevel(Ljava/lang/Object;F)V

    .line 37
    :try_start_1
    invoke-static {}, Laurabuyfix/SingCapsuleUi;->showSquareNow()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 38
    :catchall_1
    :try_start_2
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static transformMoreList(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    return-object p0
.end method
