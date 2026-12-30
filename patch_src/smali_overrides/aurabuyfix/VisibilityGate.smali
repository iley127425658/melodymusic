.class public final Laurabuyfix/VisibilityGate;
.super Ljava/lang/Object;
.source "VisibilityGate.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static mPowerGuardBg:Ljava/lang/reflect/Method; = null

.field private static sApp:Landroid/app/Application; = null

.field private static volatile sAppFg:Z = true

.field private static sInited:Z = false

.field private static final sListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Runnable;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sRect:Landroid/graphics/Rect;

.field private static volatile sScreenOn:Z = true

.field private static volatile sStartedActivities:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Laurabuyfix/VisibilityGate;->sRect:Landroid/graphics/Rect;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/VisibilityGate;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Laurabuyfix/VisibilityGate;->sScreenOn:Z

    return p0
.end method

.method static synthetic access$100()V
    .registers 0

    .line 20
    invoke-static {}, Laurabuyfix/VisibilityGate;->notifyListeners()V

    return-void
.end method

.method static synthetic access$200()I
    .registers 1

    .line 20
    sget v0, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$202(I)I
    .registers 1

    .line 20
    sput p0, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    return p0
.end method

.method static synthetic access$208()I
    .registers 2

    .line 20
    sget v0, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$210()I
    .registers 2

    .line 20
    sget v0, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 20
    sput-boolean p0, Laurabuyfix/VisibilityGate;->sAppFg:Z

    return p0
.end method

.method static synthetic access$400()Ljava/util/List;
    .registers 1

    .line 20
    sget-object v0, Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;

    return-object v0
.end method

.method public static addListener(Ljava/lang/Runnable;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 117
    :cond_3
    sget-object v0, Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;

    monitor-enter v0

    :try_start_6
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public static allowAmbientMotion()Z
    .registers 3

    .line 84
    :try_start_0
    sget-boolean v0, Laurabuyfix/VisibilityGate;->sScreenOn:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 85
    :cond_6
    sget-boolean v0, Laurabuyfix/VisibilityGate;->sAppFg:Z

    if-nez v0, :cond_f

    sget v0, Laurabuyfix/VisibilityGate;->sStartedActivities:I

    if-gtz v0, :cond_f

    return v1

    .line 86
    :cond_f
    sget-object v0, Laurabuyfix/VisibilityGate;->sApp:Landroid/app/Application;

    if-eqz v0, :cond_24

    .line 88
    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_24

    .line 89
    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_24

    return v1

    .line 91
    :cond_24
    sget-object v0, Laurabuyfix/VisibilityGate;->mPowerGuardBg:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3a

    const/4 v2, 0x0

    .line 92
    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 93
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_3a

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_3a

    if-eqz v0, :cond_3a

    return v1

    :catchall_3a
    :cond_3a
    const/4 v0, 0x1

    return v0
.end method

.method public static allowForAmbientView(Landroid/view/View;)Z
    .registers 1

    .line 100
    invoke-static {}, Laurabuyfix/VisibilityGate;->allowAmbientMotion()Z

    move-result p0

    return p0
.end method

.method public static init(Landroid/app/Application;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    .line 35
    :cond_3
    sput-object p0, Laurabuyfix/VisibilityGate;->sApp:Landroid/app/Application;

    .line 36
    sget-boolean v0, Laurabuyfix/VisibilityGate;->sInited:Z

    if-eqz v0, :cond_a

    return-void

    :cond_a
    const/4 v0, 0x1

    .line 37
    sput-boolean v0, Laurabuyfix/VisibilityGate;->sInited:Z

    .line 39
    :try_start_d
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 40
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 41
    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 42
    const-string v2, "android.intent.action.USER_PRESENT"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 43
    new-instance v2, Laurabuyfix/VisibilityGate$1;

    invoke-direct {v2}, Laurabuyfix/VisibilityGate$1;-><init>()V

    invoke-virtual {p0, v2, v1}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_29

    .line 53
    :catchall_29
    :try_start_29
    new-instance v1, Laurabuyfix/VisibilityGate$2;

    invoke-direct {v1}, Laurabuyfix/VisibilityGate$2;-><init>()V

    invoke-virtual {p0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_31

    .line 76
    :catchall_31
    :try_start_31
    const-string p0, "aurabuyfix.PowerGuard"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 77
    const-string v1, "isBackgroundOrLocked"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Laurabuyfix/VisibilityGate;->mPowerGuardBg:Ljava/lang/reflect/Method;

    .line 78
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_43
    .catchall {:try_start_31 .. :try_end_43} :catchall_43

    :catchall_43
    return-void
.end method

.method public static isViewVisible(Landroid/view/View;)Z
    .registers 5

    .line 104
    invoke-static {}, Laurabuyfix/VisibilityGate;->allowAmbientMotion()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_47

    if-nez p0, :cond_a

    goto :goto_47

    :cond_a
    const/4 v0, 0x1

    .line 106
    :try_start_b
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_45

    .line 107
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_2a

    return v1

    .line 108
    :cond_2a
    sget-object v2, Laurabuyfix/VisibilityGate;->sRect:Landroid/graphics/Rect;

    monitor-enter v2
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_46

    .line 109
    :try_start_2d
    invoke-virtual {p0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p0

    if-eqz p0, :cond_40

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p0

    if-lez p0, :cond_40

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-lez p0, :cond_40

    move v1, v0

    :cond_40
    monitor-exit v2

    return v1

    :catchall_42
    move-exception p0

    .line 110
    monitor-exit v2
    :try_end_44
    .catchall {:try_start_2d .. :try_end_44} :catchall_42

    :try_start_44
    throw p0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_46

    :cond_45
    :goto_45
    return v1

    :catchall_46
    return v0

    :cond_47
    :goto_47
    return v1
.end method

.method private static notifyListeners()V
    .registers 2

    .line 131
    sget-object v0, Laurabuyfix/VisibilityGate;->MAIN:Landroid/os/Handler;

    new-instance v1, Laurabuyfix/VisibilityGate$3;

    invoke-direct {v1}, Laurabuyfix/VisibilityGate$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static removeListener(Ljava/lang/Runnable;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 122
    :cond_3
    sget-object v0, Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;

    monitor-enter v0

    .line 123
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-ltz v1, :cond_26

    .line 124
    sget-object v2, Laurabuyfix/VisibilityGate;->sListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    if-eqz v3, :cond_20

    if-ne v3, p0, :cond_23

    .line 125
    :cond_20
    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_23
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 127
    :cond_26
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_6 .. :try_end_2a} :catchall_28

    throw p0
.end method
