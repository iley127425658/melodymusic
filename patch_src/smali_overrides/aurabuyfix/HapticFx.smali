.class public final Laurabuyfix/HapticFx;
.super Ljava/lang/Object;
.source "HapticFx.java"


# static fields
.field private static volatile sLastHapticMs:J

.field private static volatile sVibrator:Ljava/lang/Object;

.field private static volatile sVibratorInit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    const-wide/16 v0, 0x0

    sput-wide v0, Laurabuyfix/HapticFx;->sLastHapticMs:J

    .line 24
    const/4 v0, 0x0

    sput-object v0, Laurabuyfix/HapticFx;->sVibrator:Ljava/lang/Object;

    .line 25
    const/4 v0, 0x0

    sput-boolean v0, Laurabuyfix/HapticFx;->sVibratorInit:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static doVibrate()V
    .locals 5

    .line 57
    nop

    .line 58
    :try_start_0
    sget-object v0, Laurabuyfix/HapticFx;->sVibrator:Ljava/lang/Object;

    instance-of v0, v0, Landroid/os/Vibrator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 59
    sget-object v0, Laurabuyfix/HapticFx;->sVibrator:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/os/Vibrator;

    goto :goto_0

    .line 60
    :cond_0
    sget-boolean v0, Laurabuyfix/HapticFx;->sVibratorInit:Z

    if-nez v0, :cond_1

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Laurabuyfix/HapticFx;->sVibratorInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 63
    :try_start_1
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 64
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    instance-of v2, v0, Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 66
    check-cast v0, Landroid/content/Context;

    const-string v2, "vibrator"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 67
    instance-of v2, v0, Landroid/os/Vibrator;

    if-eqz v2, :cond_1

    .line 68
    check-cast v0, Landroid/os/Vibrator;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 69
    :try_start_2
    sput-object v0, Laurabuyfix/HapticFx;->sVibrator:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 72
    :catchall_0
    move-exception v1

    move-object v1, v0

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 74
    :cond_1
    :goto_0
    if-nez v1, :cond_2

    return-void

    .line 76
    :cond_2
    const-wide/16 v2, 0xa

    :try_start_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v0, v4, :cond_3

    .line 77
    const/4 v0, 0x2

    invoke-static {v0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_1

    .line 79
    :cond_3
    invoke-virtual {v1, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 83
    :goto_1
    goto :goto_2

    .line 81
    :catchall_2
    move-exception v0

    .line 82
    :try_start_4
    invoke-virtual {v1, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    goto :goto_2

    .line 84
    :catchall_4
    move-exception v0

    :goto_2
    nop

    .line 85
    return-void
.end method

.method public static tick()V
    .locals 7

    .line 46
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 47
    const-class v2, Laurabuyfix/HapticFx;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 48
    :try_start_1
    sget-wide v3, Laurabuyfix/HapticFx;->sLastHapticMs:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x28

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    monitor-exit v2

    return-void

    .line 49
    :cond_0
    sput-wide v0, Laurabuyfix/HapticFx;->sLastHapticMs:J

    .line 50
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    :try_start_2
    invoke-static {}, Laurabuyfix/HapticFx;->doVibrate()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 50
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 52
    :catchall_1
    move-exception v0

    :goto_0
    nop

    .line 53
    return-void
.end method

.method public static tickView(Ljava/lang/Object;)V
    .locals 7

    .line 29
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 30
    const-class v2, Laurabuyfix/HapticFx;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 31
    :try_start_1
    sget-wide v3, Laurabuyfix/HapticFx;->sLastHapticMs:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x28

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    monitor-exit v2

    return-void

    .line 32
    :cond_0
    sput-wide v0, Laurabuyfix/HapticFx;->sLastHapticMs:J

    .line 33
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 34
    const/4 v0, 0x0

    .line 35
    :try_start_2
    instance-of v1, p0, Landroid/view/View;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_1

    .line 37
    :try_start_3
    check-cast p0, Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 38
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 40
    :cond_1
    :goto_1
    if-nez v0, :cond_2

    :try_start_4
    invoke-static {}, Laurabuyfix/HapticFx;->doVibrate()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    .line 33
    :catchall_1
    move-exception p0

    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 41
    :catchall_2
    move-exception p0

    :cond_2
    :goto_2
    nop

    .line 42
    return-void
.end method

.method public static wrap(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 89
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 90
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 91
    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 92
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    .line 93
    if-eqz v1, :cond_6

    array-length v2, v1

    if-nez v2, :cond_2

    goto :goto_2

    .line 94
    :cond_2
    nop

    .line 95
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    .line 96
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v5, v5

    if-lez v5, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    .line 95
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 98
    :cond_4
    :goto_1
    if-nez v3, :cond_5

    return-object p0

    .line 99
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    new-instance v2, Laurabuyfix/HapticFx$1;

    invoke-direct {v2, p0}, Laurabuyfix/HapticFx$1;-><init>(Ljava/lang/Object;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 93
    :cond_6
    :goto_2
    return-object p0

    .line 120
    :catchall_0
    move-exception v0

    .line 121
    return-object p0
.end method
